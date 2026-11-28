; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c"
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
  %last_index = alloca i32, align 4
  %i = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %last_index, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 -1, i32* %last_index, align 4, !dbg !29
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
  %call2 = call i32 @is_palindrome(i32 %6), !dbg !47
  %tobool = icmp ne i32 %call2, 0, !dbg !47
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !48

if.then3:                                         ; preds = %for.body
  %7 = load i32, i32* %i, align 4, !dbg !49
  %8 = add i32 %7, 107408816
  %9 = sub i32 %8, 1
  %10 = sub i32 %9, 107408816
  %sub = sub nsw i32 %7, 1, !dbg !51
  store i32 %10, i32* %last_index, align 4, !dbg !52
  br label %if.end4, !dbg !53

if.end4:                                          ; preds = %if.then3, %for.body
  br label %for.inc, !dbg !54

for.inc:                                          ; preds = %if.end4
  %11 = load i32, i32* %i, align 4, !dbg !55
  %12 = sub i32 %11, 1786488192
  %13 = add i32 %12, 1
  %14 = add i32 %13, 1786488192
  %inc = add nsw i32 %11, 1, !dbg !55
  store i32 %14, i32* %i, align 4, !dbg !55
  br label %for.cond, !dbg !56, !llvm.loop !57

for.end:                                          ; preds = %for.cond
  %15 = load i32, i32* %last_index, align 4, !dbg !59
  store i32 %15, i32* @result, align 4, !dbg !60
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !61
  store i32 0, i32* %retval, align 4, !dbg !62
  br label %return, !dbg !62

return:                                           ; preds = %for.end, %if.then
  %16 = load i32, i32* %retval, align 4, !dbg !63
  ret i32 %16, !dbg !63
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @is_palindrome(i32 %n) #0 !dbg !64 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %original = alloca i32, align 4
  %reversed = alloca i32, align 4
  %digit = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !67, metadata !DIExpression()), !dbg !68
  %0 = load i32, i32* %n.addr, align 4, !dbg !69
  %cmp = icmp slt i32 %0, 0, !dbg !71
  br i1 %cmp, label %if.then, label %if.end, !dbg !72

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !73
  br label %return, !dbg !73

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %original, metadata !75, metadata !DIExpression()), !dbg !76
  %1 = load i32, i32* %n.addr, align 4, !dbg !77
  store i32 %1, i32* %original, align 4, !dbg !76
  call void @llvm.dbg.declare(metadata i32* %reversed, metadata !78, metadata !DIExpression()), !dbg !79
  store i32 0, i32* %reversed, align 4, !dbg !79
  br label %while.cond, !dbg !80

while.cond:                                       ; preds = %while.body, %if.end
  %2 = load i32, i32* %n.addr, align 4, !dbg !81
  %cmp1 = icmp sgt i32 %2, 0, !dbg !82
  br i1 %cmp1, label %while.body, label %while.end, !dbg !80

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !83, metadata !DIExpression()), !dbg !85
  %3 = load i32, i32* %n.addr, align 4, !dbg !86
  %rem = srem i32 %3, 10, !dbg !87
  store i32 %rem, i32* %digit, align 4, !dbg !85
  %4 = load i32, i32* %reversed, align 4, !dbg !88
  %mul = mul nsw i32 %4, 10, !dbg !89
  %5 = load i32, i32* %digit, align 4, !dbg !90
  %6 = add i32 %mul, 1283701717
  %7 = add i32 %6, %5
  %8 = sub i32 %7, 1283701717
  %add = add nsw i32 %mul, %5, !dbg !91
  store i32 %8, i32* %reversed, align 4, !dbg !92
  %9 = load i32, i32* %n.addr, align 4, !dbg !93
  %div = sdiv i32 %9, 10, !dbg !93
  store i32 %div, i32* %n.addr, align 4, !dbg !93
  br label %while.cond, !dbg !80, !llvm.loop !94

while.end:                                        ; preds = %while.cond
  %10 = load i32, i32* %original, align 4, !dbg !96
  %11 = load i32, i32* %reversed, align 4, !dbg !97
  %cmp2 = icmp eq i32 %10, %11, !dbg !98
  %conv = zext i1 %cmp2 to i32, !dbg !98
  store i32 %conv, i32* %retval, align 4, !dbg !99
  br label %return, !dbg !99

return:                                           ; preds = %while.end, %if.then
  %12 = load i32, i32* %retval, align 4, !dbg !100
  ret i32 %12, !dbg !100
}

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/last_palindrome_index.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 43, type: !13, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 43, type: !7)
!19 = !DILocation(line: 43, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 43, type: !15)
!21 = !DILocation(line: 43, column: 26, scope: !12)
!22 = !DILocation(line: 44, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 44, column: 9)
!24 = !DILocation(line: 44, column: 14, scope: !23)
!25 = !DILocation(line: 44, column: 9, scope: !12)
!26 = !DILocation(line: 45, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 44, column: 20)
!28 = !DILocalVariable(name: "last_index", scope: !12, file: !6, line: 48, type: !7)
!29 = !DILocation(line: 48, column: 9, scope: !12)
!30 = !DILocalVariable(name: "i", scope: !31, file: !6, line: 50, type: !7)
!31 = distinct !DILexicalBlock(scope: !12, file: !6, line: 50, column: 5)
!32 = !DILocation(line: 50, column: 14, scope: !31)
!33 = !DILocation(line: 50, column: 10, scope: !31)
!34 = !DILocation(line: 50, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !31, file: !6, line: 50, column: 5)
!36 = !DILocation(line: 50, column: 25, scope: !35)
!37 = !DILocation(line: 50, column: 23, scope: !35)
!38 = !DILocation(line: 50, column: 5, scope: !31)
!39 = !DILocalVariable(name: "value", scope: !40, file: !6, line: 51, type: !7)
!40 = distinct !DILexicalBlock(scope: !35, file: !6, line: 50, column: 36)
!41 = !DILocation(line: 51, column: 13, scope: !40)
!42 = !DILocation(line: 51, column: 26, scope: !40)
!43 = !DILocation(line: 51, column: 31, scope: !40)
!44 = !DILocation(line: 51, column: 21, scope: !40)
!45 = !DILocation(line: 52, column: 27, scope: !46)
!46 = distinct !DILexicalBlock(scope: !40, file: !6, line: 52, column: 13)
!47 = !DILocation(line: 52, column: 13, scope: !46)
!48 = !DILocation(line: 52, column: 13, scope: !40)
!49 = !DILocation(line: 53, column: 26, scope: !50)
!50 = distinct !DILexicalBlock(scope: !46, file: !6, line: 52, column: 35)
!51 = !DILocation(line: 53, column: 28, scope: !50)
!52 = !DILocation(line: 53, column: 24, scope: !50)
!53 = !DILocation(line: 54, column: 9, scope: !50)
!54 = !DILocation(line: 55, column: 5, scope: !40)
!55 = !DILocation(line: 50, column: 31, scope: !35)
!56 = !DILocation(line: 50, column: 5, scope: !35)
!57 = distinct !{!57, !38, !58}
!58 = !DILocation(line: 55, column: 5, scope: !31)
!59 = !DILocation(line: 58, column: 14, scope: !12)
!60 = !DILocation(line: 58, column: 12, scope: !12)
!61 = !DILocation(line: 60, column: 5, scope: !12)
!62 = !DILocation(line: 62, column: 5, scope: !12)
!63 = !DILocation(line: 63, column: 1, scope: !12)
!64 = distinct !DISubprogram(name: "is_palindrome", scope: !6, file: !6, line: 29, type: !65, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!65 = !DISubroutineType(types: !66)
!66 = !{!7, !7}
!67 = !DILocalVariable(name: "n", arg: 1, scope: !64, file: !6, line: 29, type: !7)
!68 = !DILocation(line: 29, column: 30, scope: !64)
!69 = !DILocation(line: 30, column: 9, scope: !70)
!70 = distinct !DILexicalBlock(scope: !64, file: !6, line: 30, column: 9)
!71 = !DILocation(line: 30, column: 11, scope: !70)
!72 = !DILocation(line: 30, column: 9, scope: !64)
!73 = !DILocation(line: 31, column: 9, scope: !74)
!74 = distinct !DILexicalBlock(scope: !70, file: !6, line: 30, column: 16)
!75 = !DILocalVariable(name: "original", scope: !64, file: !6, line: 33, type: !7)
!76 = !DILocation(line: 33, column: 9, scope: !64)
!77 = !DILocation(line: 33, column: 20, scope: !64)
!78 = !DILocalVariable(name: "reversed", scope: !64, file: !6, line: 34, type: !7)
!79 = !DILocation(line: 34, column: 9, scope: !64)
!80 = !DILocation(line: 35, column: 5, scope: !64)
!81 = !DILocation(line: 35, column: 12, scope: !64)
!82 = !DILocation(line: 35, column: 14, scope: !64)
!83 = !DILocalVariable(name: "digit", scope: !84, file: !6, line: 36, type: !7)
!84 = distinct !DILexicalBlock(scope: !64, file: !6, line: 35, column: 19)
!85 = !DILocation(line: 36, column: 13, scope: !84)
!86 = !DILocation(line: 36, column: 21, scope: !84)
!87 = !DILocation(line: 36, column: 23, scope: !84)
!88 = !DILocation(line: 37, column: 20, scope: !84)
!89 = !DILocation(line: 37, column: 29, scope: !84)
!90 = !DILocation(line: 37, column: 36, scope: !84)
!91 = !DILocation(line: 37, column: 34, scope: !84)
!92 = !DILocation(line: 37, column: 18, scope: !84)
!93 = !DILocation(line: 38, column: 11, scope: !84)
!94 = distinct !{!94, !80, !95}
!95 = !DILocation(line: 39, column: 5, scope: !64)
!96 = !DILocation(line: 40, column: 12, scope: !64)
!97 = !DILocation(line: 40, column: 24, scope: !64)
!98 = !DILocation(line: 40, column: 21, scope: !64)
!99 = !DILocation(line: 40, column: 5, scope: !64)
!100 = !DILocation(line: 41, column: 1, scope: !64)

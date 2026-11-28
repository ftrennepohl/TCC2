; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/palindromic_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/palindromic_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_palindromic(i32 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %original = alloca i32, align 4
  %reversed = alloca i32, align 4
  %digit = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp slt i32 %0, 0, !dbg !19
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !21
  br label %return, !dbg !21

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %original, metadata !23, metadata !DIExpression()), !dbg !24
  %1 = load i32, i32* %n.addr, align 4, !dbg !25
  store i32 %1, i32* %original, align 4, !dbg !24
  call void @llvm.dbg.declare(metadata i32* %reversed, metadata !26, metadata !DIExpression()), !dbg !27
  store i32 0, i32* %reversed, align 4, !dbg !27
  br label %while.cond, !dbg !28

while.cond:                                       ; preds = %while.body, %if.end
  %2 = load i32, i32* %n.addr, align 4, !dbg !29
  %cmp1 = icmp sgt i32 %2, 0, !dbg !30
  br i1 %cmp1, label %while.body, label %while.end, !dbg !28

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !31, metadata !DIExpression()), !dbg !33
  %3 = load i32, i32* %n.addr, align 4, !dbg !34
  %rem = srem i32 %3, 10, !dbg !35
  store i32 %rem, i32* %digit, align 4, !dbg !33
  %4 = load i32, i32* %reversed, align 4, !dbg !36
  %mul = mul nsw i32 %4, 10, !dbg !37
  %5 = load i32, i32* %digit, align 4, !dbg !38
  %6 = sub i32 0, %5
  %7 = sub i32 %mul, %6
  %add = add nsw i32 %mul, %5, !dbg !39
  store i32 %7, i32* %reversed, align 4, !dbg !40
  %8 = load i32, i32* %n.addr, align 4, !dbg !41
  %div = sdiv i32 %8, 10, !dbg !42
  store i32 %div, i32* %n.addr, align 4, !dbg !43
  br label %while.cond, !dbg !28, !llvm.loop !44

while.end:                                        ; preds = %while.cond
  %9 = load i32, i32* %original, align 4, !dbg !46
  %10 = load i32, i32* %reversed, align 4, !dbg !47
  %cmp2 = icmp eq i32 %9, %10, !dbg !48
  %conv = zext i1 %cmp2 to i32, !dbg !48
  store i32 %conv, i32* %retval, align 4, !dbg !49
  br label %return, !dbg !49

return:                                           ; preds = %while.end, %if.then
  %11 = load i32, i32* %retval, align 4, !dbg !50
  ret i32 %11, !dbg !50
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !51 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %palindromic_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !57, metadata !DIExpression()), !dbg !58
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !59, metadata !DIExpression()), !dbg !60
  %0 = load i32, i32* %argc.addr, align 4, !dbg !61
  %cmp = icmp sle i32 %0, 1, !dbg !63
  br i1 %cmp, label %if.then, label %if.end, !dbg !64

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !65
  br label %return, !dbg !65

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %palindromic_count, metadata !67, metadata !DIExpression()), !dbg !68
  store i32 0, i32* %palindromic_count, align 4, !dbg !68
  call void @llvm.dbg.declare(metadata i32* %i, metadata !69, metadata !DIExpression()), !dbg !71
  store i32 1, i32* %i, align 4, !dbg !71
  br label %for.cond, !dbg !72

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !73
  %2 = load i32, i32* %argc.addr, align 4, !dbg !75
  %cmp1 = icmp slt i32 %1, %2, !dbg !76
  br i1 %cmp1, label %for.body, label %for.end, !dbg !77

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !78, metadata !DIExpression()), !dbg !80
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !81
  %4 = load i32, i32* %i, align 4, !dbg !82
  %idxprom = sext i32 %4 to i64, !dbg !81
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !81
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !81
  %call = call i32 @atoi(i8* %5), !dbg !83
  store i32 %call, i32* %value, align 4, !dbg !80
  %6 = load i32, i32* %value, align 4, !dbg !84
  %call2 = call i32 @is_palindromic(i32 %6), !dbg !86
  %tobool = icmp ne i32 %call2, 0, !dbg !86
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !87

if.then3:                                         ; preds = %for.body
  %7 = load i32, i32* %palindromic_count, align 4, !dbg !88
  %8 = sub i32 0, %7
  %9 = sub i32 0, 1
  %10 = add i32 %8, %9
  %11 = sub i32 0, %10
  %inc = add nsw i32 %7, 1, !dbg !88
  store i32 %11, i32* %palindromic_count, align 4, !dbg !88
  br label %if.end4, !dbg !90

if.end4:                                          ; preds = %if.then3, %for.body
  br label %for.inc, !dbg !91

for.inc:                                          ; preds = %if.end4
  %12 = load i32, i32* %i, align 4, !dbg !92
  %13 = add i32 %12, 1824939209
  %14 = add i32 %13, 1
  %15 = sub i32 %14, 1824939209
  %inc5 = add nsw i32 %12, 1, !dbg !92
  store i32 %15, i32* %i, align 4, !dbg !92
  br label %for.cond, !dbg !93, !llvm.loop !94

for.end:                                          ; preds = %for.cond
  %16 = load i32, i32* %palindromic_count, align 4, !dbg !96
  store i32 %16, i32* @result, align 4, !dbg !97
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !98
  store i32 0, i32* %retval, align 4, !dbg !99
  br label %return, !dbg !99

return:                                           ; preds = %for.end, %if.then
  %17 = load i32, i32* %retval, align 4, !dbg !100
  ret i32 %17, !dbg !100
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/palindromic_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/palindromic_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_palindromic", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!16 = !DILocation(line: 26, column: 24, scope: !12)
!17 = !DILocation(line: 27, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!19 = !DILocation(line: 27, column: 11, scope: !18)
!20 = !DILocation(line: 27, column: 9, scope: !12)
!21 = !DILocation(line: 28, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 27, column: 16)
!23 = !DILocalVariable(name: "original", scope: !12, file: !6, line: 30, type: !7)
!24 = !DILocation(line: 30, column: 9, scope: !12)
!25 = !DILocation(line: 30, column: 20, scope: !12)
!26 = !DILocalVariable(name: "reversed", scope: !12, file: !6, line: 31, type: !7)
!27 = !DILocation(line: 31, column: 9, scope: !12)
!28 = !DILocation(line: 33, column: 5, scope: !12)
!29 = !DILocation(line: 33, column: 12, scope: !12)
!30 = !DILocation(line: 33, column: 14, scope: !12)
!31 = !DILocalVariable(name: "digit", scope: !32, file: !6, line: 34, type: !7)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 19)
!33 = !DILocation(line: 34, column: 13, scope: !32)
!34 = !DILocation(line: 34, column: 21, scope: !32)
!35 = !DILocation(line: 34, column: 23, scope: !32)
!36 = !DILocation(line: 35, column: 20, scope: !32)
!37 = !DILocation(line: 35, column: 29, scope: !32)
!38 = !DILocation(line: 35, column: 36, scope: !32)
!39 = !DILocation(line: 35, column: 34, scope: !32)
!40 = !DILocation(line: 35, column: 18, scope: !32)
!41 = !DILocation(line: 36, column: 13, scope: !32)
!42 = !DILocation(line: 36, column: 15, scope: !32)
!43 = !DILocation(line: 36, column: 11, scope: !32)
!44 = distinct !{!44, !28, !45}
!45 = !DILocation(line: 37, column: 5, scope: !12)
!46 = !DILocation(line: 39, column: 12, scope: !12)
!47 = !DILocation(line: 39, column: 24, scope: !12)
!48 = !DILocation(line: 39, column: 21, scope: !12)
!49 = !DILocation(line: 39, column: 5, scope: !12)
!50 = !DILocation(line: 40, column: 1, scope: !12)
!51 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !52, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!52 = !DISubroutineType(types: !53)
!53 = !{!7, !7, !54}
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 64)
!56 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!57 = !DILocalVariable(name: "argc", arg: 1, scope: !51, file: !6, line: 42, type: !7)
!58 = !DILocation(line: 42, column: 14, scope: !51)
!59 = !DILocalVariable(name: "argv", arg: 2, scope: !51, file: !6, line: 42, type: !54)
!60 = !DILocation(line: 42, column: 26, scope: !51)
!61 = !DILocation(line: 43, column: 9, scope: !62)
!62 = distinct !DILexicalBlock(scope: !51, file: !6, line: 43, column: 9)
!63 = !DILocation(line: 43, column: 14, scope: !62)
!64 = !DILocation(line: 43, column: 9, scope: !51)
!65 = !DILocation(line: 44, column: 9, scope: !66)
!66 = distinct !DILexicalBlock(scope: !62, file: !6, line: 43, column: 20)
!67 = !DILocalVariable(name: "palindromic_count", scope: !51, file: !6, line: 47, type: !7)
!68 = !DILocation(line: 47, column: 9, scope: !51)
!69 = !DILocalVariable(name: "i", scope: !70, file: !6, line: 49, type: !7)
!70 = distinct !DILexicalBlock(scope: !51, file: !6, line: 49, column: 5)
!71 = !DILocation(line: 49, column: 14, scope: !70)
!72 = !DILocation(line: 49, column: 10, scope: !70)
!73 = !DILocation(line: 49, column: 21, scope: !74)
!74 = distinct !DILexicalBlock(scope: !70, file: !6, line: 49, column: 5)
!75 = !DILocation(line: 49, column: 25, scope: !74)
!76 = !DILocation(line: 49, column: 23, scope: !74)
!77 = !DILocation(line: 49, column: 5, scope: !70)
!78 = !DILocalVariable(name: "value", scope: !79, file: !6, line: 50, type: !7)
!79 = distinct !DILexicalBlock(scope: !74, file: !6, line: 49, column: 36)
!80 = !DILocation(line: 50, column: 13, scope: !79)
!81 = !DILocation(line: 50, column: 26, scope: !79)
!82 = !DILocation(line: 50, column: 31, scope: !79)
!83 = !DILocation(line: 50, column: 21, scope: !79)
!84 = !DILocation(line: 51, column: 28, scope: !85)
!85 = distinct !DILexicalBlock(scope: !79, file: !6, line: 51, column: 13)
!86 = !DILocation(line: 51, column: 13, scope: !85)
!87 = !DILocation(line: 51, column: 13, scope: !79)
!88 = !DILocation(line: 52, column: 30, scope: !89)
!89 = distinct !DILexicalBlock(scope: !85, file: !6, line: 51, column: 36)
!90 = !DILocation(line: 53, column: 9, scope: !89)
!91 = !DILocation(line: 54, column: 5, scope: !79)
!92 = !DILocation(line: 49, column: 31, scope: !74)
!93 = !DILocation(line: 49, column: 5, scope: !74)
!94 = distinct !{!94, !77, !95}
!95 = !DILocation(line: 54, column: 5, scope: !70)
!96 = !DILocation(line: 56, column: 14, scope: !51)
!97 = !DILocation(line: 56, column: 12, scope: !51)
!98 = !DILocation(line: 58, column: 5, scope: !51)
!99 = !DILocation(line: 60, column: 5, scope: !51)
!100 = !DILocation(line: 61, column: 1, scope: !51)

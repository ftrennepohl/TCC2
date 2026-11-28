; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c"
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
  %max_len = alloca i32, align 4
  %current_len = alloca i32, align 4
  %prev1 = alloca i32, align 4
  %prev2 = alloca i32, align 4
  %diff = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %new_diff = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  %cmp = icmp sle i32 %0, 2, !dbg !24
  br i1 %cmp, label %if.then, label %if.end, !dbg !25

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %return, !dbg !26

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %max_len, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 2, i32* %max_len, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %current_len, metadata !30, metadata !DIExpression()), !dbg !31
  store i32 2, i32* %current_len, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32* %prev1, metadata !32, metadata !DIExpression()), !dbg !33
  %1 = load i8**, i8*** %argv.addr, align 8, !dbg !34
  %arrayidx = getelementptr inbounds i8*, i8** %1, i64 1, !dbg !34
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !34
  %call = call i32 @atoi(i8* %2), !dbg !35
  store i32 %call, i32* %prev1, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %prev2, metadata !36, metadata !DIExpression()), !dbg !37
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !38
  %arrayidx1 = getelementptr inbounds i8*, i8** %3, i64 2, !dbg !38
  %4 = load i8*, i8** %arrayidx1, align 8, !dbg !38
  %call2 = call i32 @atoi(i8* %4), !dbg !39
  store i32 %call2, i32* %prev2, align 4, !dbg !37
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !40, metadata !DIExpression()), !dbg !41
  %5 = load i32, i32* %prev2, align 4, !dbg !42
  %6 = load i32, i32* %prev1, align 4, !dbg !43
  %7 = sub i32 0, %6
  %8 = add i32 %5, %7
  %sub = sub nsw i32 %5, %6, !dbg !44
  store i32 %8, i32* %diff, align 4, !dbg !41
  call void @llvm.dbg.declare(metadata i32* %i, metadata !45, metadata !DIExpression()), !dbg !47
  store i32 3, i32* %i, align 4, !dbg !47
  br label %for.cond, !dbg !48

for.cond:                                         ; preds = %for.inc, %if.end
  %9 = load i32, i32* %i, align 4, !dbg !49
  %10 = load i32, i32* %argc.addr, align 4, !dbg !51
  %cmp3 = icmp slt i32 %9, %10, !dbg !52
  br i1 %cmp3, label %for.body, label %for.end, !dbg !53

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !54, metadata !DIExpression()), !dbg !56
  %11 = load i8**, i8*** %argv.addr, align 8, !dbg !57
  %12 = load i32, i32* %i, align 4, !dbg !58
  %idxprom = sext i32 %12 to i64, !dbg !57
  %arrayidx4 = getelementptr inbounds i8*, i8** %11, i64 %idxprom, !dbg !57
  %13 = load i8*, i8** %arrayidx4, align 8, !dbg !57
  %call5 = call i32 @atoi(i8* %13), !dbg !59
  store i32 %call5, i32* %value, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata i32* %new_diff, metadata !60, metadata !DIExpression()), !dbg !61
  %14 = load i32, i32* %value, align 4, !dbg !62
  %15 = load i32, i32* %prev2, align 4, !dbg !63
  %16 = add i32 %14, 452331908
  %17 = sub i32 %16, %15
  %18 = sub i32 %17, 452331908
  %sub6 = sub nsw i32 %14, %15, !dbg !64
  store i32 %18, i32* %new_diff, align 4, !dbg !61
  %19 = load i32, i32* %new_diff, align 4, !dbg !65
  %20 = load i32, i32* %diff, align 4, !dbg !67
  %cmp7 = icmp eq i32 %19, %20, !dbg !68
  br i1 %cmp7, label %if.then8, label %if.else, !dbg !69

if.then8:                                         ; preds = %for.body
  %21 = load i32, i32* %current_len, align 4, !dbg !70
  %22 = add i32 %21, -1430030700
  %23 = add i32 %22, 1
  %24 = sub i32 %23, -1430030700
  %inc = add nsw i32 %21, 1, !dbg !70
  store i32 %24, i32* %current_len, align 4, !dbg !70
  br label %if.end12, !dbg !72

if.else:                                          ; preds = %for.body
  %25 = load i32, i32* %current_len, align 4, !dbg !73
  %26 = load i32, i32* %max_len, align 4, !dbg !76
  %cmp9 = icmp sgt i32 %25, %26, !dbg !77
  br i1 %cmp9, label %if.then10, label %if.end11, !dbg !78

if.then10:                                        ; preds = %if.else
  %27 = load i32, i32* %current_len, align 4, !dbg !79
  store i32 %27, i32* %max_len, align 4, !dbg !81
  br label %if.end11, !dbg !82

if.end11:                                         ; preds = %if.then10, %if.else
  store i32 2, i32* %current_len, align 4, !dbg !83
  %28 = load i32, i32* %new_diff, align 4, !dbg !84
  store i32 %28, i32* %diff, align 4, !dbg !85
  br label %if.end12

if.end12:                                         ; preds = %if.end11, %if.then8
  %29 = load i32, i32* %prev2, align 4, !dbg !86
  store i32 %29, i32* %prev1, align 4, !dbg !87
  %30 = load i32, i32* %value, align 4, !dbg !88
  store i32 %30, i32* %prev2, align 4, !dbg !89
  br label %for.inc, !dbg !90

for.inc:                                          ; preds = %if.end12
  %31 = load i32, i32* %i, align 4, !dbg !91
  %32 = add i32 %31, 2049221336
  %33 = add i32 %32, 1
  %34 = sub i32 %33, 2049221336
  %inc13 = add nsw i32 %31, 1, !dbg !91
  store i32 %34, i32* %i, align 4, !dbg !91
  br label %for.cond, !dbg !92, !llvm.loop !93

for.end:                                          ; preds = %for.cond
  %35 = load i32, i32* %current_len, align 4, !dbg !95
  %36 = load i32, i32* %max_len, align 4, !dbg !97
  %cmp14 = icmp sgt i32 %35, %36, !dbg !98
  br i1 %cmp14, label %if.then15, label %if.end16, !dbg !99

if.then15:                                        ; preds = %for.end
  %37 = load i32, i32* %current_len, align 4, !dbg !100
  store i32 %37, i32* %max_len, align 4, !dbg !102
  br label %if.end16, !dbg !103

if.end16:                                         ; preds = %if.then15, %for.end
  %38 = load i32, i32* %max_len, align 4, !dbg !104
  store i32 %38, i32* @result, align 4, !dbg !105
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !106
  store i32 0, i32* %retval, align 4, !dbg !107
  br label %return, !dbg !107

return:                                           ; preds = %if.end16, %if.then
  %39 = load i32, i32* %retval, align 4, !dbg !108
  ret i32 %39, !dbg !108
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 24, type: !13, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 24, type: !7)
!19 = !DILocation(line: 24, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 24, type: !15)
!21 = !DILocation(line: 24, column: 26, scope: !12)
!22 = !DILocation(line: 25, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 25, column: 9)
!24 = !DILocation(line: 25, column: 14, scope: !23)
!25 = !DILocation(line: 25, column: 9, scope: !12)
!26 = !DILocation(line: 26, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 25, column: 20)
!28 = !DILocalVariable(name: "max_len", scope: !12, file: !6, line: 29, type: !7)
!29 = !DILocation(line: 29, column: 9, scope: !12)
!30 = !DILocalVariable(name: "current_len", scope: !12, file: !6, line: 30, type: !7)
!31 = !DILocation(line: 30, column: 9, scope: !12)
!32 = !DILocalVariable(name: "prev1", scope: !12, file: !6, line: 32, type: !7)
!33 = !DILocation(line: 32, column: 9, scope: !12)
!34 = !DILocation(line: 32, column: 22, scope: !12)
!35 = !DILocation(line: 32, column: 17, scope: !12)
!36 = !DILocalVariable(name: "prev2", scope: !12, file: !6, line: 33, type: !7)
!37 = !DILocation(line: 33, column: 9, scope: !12)
!38 = !DILocation(line: 33, column: 22, scope: !12)
!39 = !DILocation(line: 33, column: 17, scope: !12)
!40 = !DILocalVariable(name: "diff", scope: !12, file: !6, line: 34, type: !7)
!41 = !DILocation(line: 34, column: 9, scope: !12)
!42 = !DILocation(line: 34, column: 16, scope: !12)
!43 = !DILocation(line: 34, column: 24, scope: !12)
!44 = !DILocation(line: 34, column: 22, scope: !12)
!45 = !DILocalVariable(name: "i", scope: !46, file: !6, line: 36, type: !7)
!46 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 5)
!47 = !DILocation(line: 36, column: 14, scope: !46)
!48 = !DILocation(line: 36, column: 10, scope: !46)
!49 = !DILocation(line: 36, column: 21, scope: !50)
!50 = distinct !DILexicalBlock(scope: !46, file: !6, line: 36, column: 5)
!51 = !DILocation(line: 36, column: 25, scope: !50)
!52 = !DILocation(line: 36, column: 23, scope: !50)
!53 = !DILocation(line: 36, column: 5, scope: !46)
!54 = !DILocalVariable(name: "value", scope: !55, file: !6, line: 37, type: !7)
!55 = distinct !DILexicalBlock(scope: !50, file: !6, line: 36, column: 36)
!56 = !DILocation(line: 37, column: 13, scope: !55)
!57 = !DILocation(line: 37, column: 26, scope: !55)
!58 = !DILocation(line: 37, column: 31, scope: !55)
!59 = !DILocation(line: 37, column: 21, scope: !55)
!60 = !DILocalVariable(name: "new_diff", scope: !55, file: !6, line: 38, type: !7)
!61 = !DILocation(line: 38, column: 13, scope: !55)
!62 = !DILocation(line: 38, column: 24, scope: !55)
!63 = !DILocation(line: 38, column: 32, scope: !55)
!64 = !DILocation(line: 38, column: 30, scope: !55)
!65 = !DILocation(line: 40, column: 13, scope: !66)
!66 = distinct !DILexicalBlock(scope: !55, file: !6, line: 40, column: 13)
!67 = !DILocation(line: 40, column: 25, scope: !66)
!68 = !DILocation(line: 40, column: 22, scope: !66)
!69 = !DILocation(line: 40, column: 13, scope: !55)
!70 = !DILocation(line: 41, column: 24, scope: !71)
!71 = distinct !DILexicalBlock(scope: !66, file: !6, line: 40, column: 31)
!72 = !DILocation(line: 42, column: 9, scope: !71)
!73 = !DILocation(line: 43, column: 17, scope: !74)
!74 = distinct !DILexicalBlock(scope: !75, file: !6, line: 43, column: 17)
!75 = distinct !DILexicalBlock(scope: !66, file: !6, line: 42, column: 16)
!76 = !DILocation(line: 43, column: 31, scope: !74)
!77 = !DILocation(line: 43, column: 29, scope: !74)
!78 = !DILocation(line: 43, column: 17, scope: !75)
!79 = !DILocation(line: 44, column: 27, scope: !80)
!80 = distinct !DILexicalBlock(scope: !74, file: !6, line: 43, column: 40)
!81 = !DILocation(line: 44, column: 25, scope: !80)
!82 = !DILocation(line: 45, column: 13, scope: !80)
!83 = !DILocation(line: 46, column: 25, scope: !75)
!84 = !DILocation(line: 47, column: 20, scope: !75)
!85 = !DILocation(line: 47, column: 18, scope: !75)
!86 = !DILocation(line: 50, column: 17, scope: !55)
!87 = !DILocation(line: 50, column: 15, scope: !55)
!88 = !DILocation(line: 51, column: 17, scope: !55)
!89 = !DILocation(line: 51, column: 15, scope: !55)
!90 = !DILocation(line: 52, column: 5, scope: !55)
!91 = !DILocation(line: 36, column: 31, scope: !50)
!92 = !DILocation(line: 36, column: 5, scope: !50)
!93 = distinct !{!93, !53, !94}
!94 = !DILocation(line: 52, column: 5, scope: !46)
!95 = !DILocation(line: 54, column: 9, scope: !96)
!96 = distinct !DILexicalBlock(scope: !12, file: !6, line: 54, column: 9)
!97 = !DILocation(line: 54, column: 23, scope: !96)
!98 = !DILocation(line: 54, column: 21, scope: !96)
!99 = !DILocation(line: 54, column: 9, scope: !12)
!100 = !DILocation(line: 55, column: 19, scope: !101)
!101 = distinct !DILexicalBlock(scope: !96, file: !6, line: 54, column: 32)
!102 = !DILocation(line: 55, column: 17, scope: !101)
!103 = !DILocation(line: 56, column: 5, scope: !101)
!104 = !DILocation(line: 58, column: 14, scope: !12)
!105 = !DILocation(line: 58, column: 12, scope: !12)
!106 = !DILocation(line: 60, column: 5, scope: !12)
!107 = !DILocation(line: 62, column: 5, scope: !12)
!108 = !DILocation(line: 63, column: 1, scope: !12)

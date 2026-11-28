; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %values = alloca i32*, align 8
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  %val = alloca i32, align 4
  %mean = alloca i32, align 4
  %squared_diff_sum = alloca i32, align 4
  %i9 = alloca i32, align 4
  %diff = alloca i32, align 4
  %variance = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  %cmp = icmp sle i32 %0, 1, !dbg !26
  br i1 %cmp, label %if.then, label %if.end, !dbg !27

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !28
  br label %return, !dbg !28

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %1 = load i32, i32* %argc.addr, align 4, !dbg !32
  %2 = add i32 %1, 313086271
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, 313086271
  %sub = sub nsw i32 %1, 1, !dbg !33
  store i32 %4, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %values, metadata !34, metadata !DIExpression()), !dbg !35
  %5 = load i32, i32* %n, align 4, !dbg !36
  %conv = sext i32 %5 to i64, !dbg !36
  %mul = mul i64 %conv, 4, !dbg !37
  %call = call i8* @malloc(i64 %mul), !dbg !38
  %6 = bitcast i8* %call to i32*, !dbg !39
  store i32* %6, i32** %values, align 8, !dbg !35
  %7 = load i32*, i32** %values, align 8, !dbg !40
  %tobool = icmp ne i32* %7, null, !dbg !40
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !42

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !43
  br label %return, !dbg !43

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !45, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %sum, align 4, !dbg !46
  call void @llvm.dbg.declare(metadata i32* %i, metadata !47, metadata !DIExpression()), !dbg !49
  store i32 0, i32* %i, align 4, !dbg !49
  br label %for.cond, !dbg !50

for.cond:                                         ; preds = %for.inc, %if.end2
  %8 = load i32, i32* %i, align 4, !dbg !51
  %9 = load i32, i32* %n, align 4, !dbg !53
  %cmp3 = icmp slt i32 %8, %9, !dbg !54
  br i1 %cmp3, label %for.body, label %for.end, !dbg !55

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %val, metadata !56, metadata !DIExpression()), !dbg !58
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !59
  %11 = load i32, i32* %i, align 4, !dbg !60
  %12 = sub i32 0, %11
  %13 = sub i32 0, 1
  %14 = add i32 %12, %13
  %15 = sub i32 0, %14
  %add = add nsw i32 %11, 1, !dbg !61
  %idxprom = sext i32 %15 to i64, !dbg !59
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !59
  %16 = load i8*, i8** %arrayidx, align 8, !dbg !59
  %call5 = call i32 @atoi(i8* %16), !dbg !62
  store i32 %call5, i32* %val, align 4, !dbg !58
  %17 = load i32, i32* %val, align 4, !dbg !63
  %18 = load i32*, i32** %values, align 8, !dbg !64
  %19 = load i32, i32* %i, align 4, !dbg !65
  %idxprom6 = sext i32 %19 to i64, !dbg !64
  %arrayidx7 = getelementptr inbounds i32, i32* %18, i64 %idxprom6, !dbg !64
  store i32 %17, i32* %arrayidx7, align 4, !dbg !66
  %20 = load i32, i32* %val, align 4, !dbg !67
  %21 = load i32, i32* %sum, align 4, !dbg !68
  %22 = sub i32 0, %20
  %23 = sub i32 %21, %22
  %add8 = add nsw i32 %21, %20, !dbg !68
  store i32 %23, i32* %sum, align 4, !dbg !68
  br label %for.inc, !dbg !69

for.inc:                                          ; preds = %for.body
  %24 = load i32, i32* %i, align 4, !dbg !70
  %25 = sub i32 %24, 188288726
  %26 = add i32 %25, 1
  %27 = add i32 %26, 188288726
  %inc = add nsw i32 %24, 1, !dbg !70
  store i32 %27, i32* %i, align 4, !dbg !70
  br label %for.cond, !dbg !71, !llvm.loop !72

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !74, metadata !DIExpression()), !dbg !75
  %28 = load i32, i32* %sum, align 4, !dbg !76
  %29 = load i32, i32* %n, align 4, !dbg !77
  %div = sdiv i32 %28, %29, !dbg !78
  store i32 %div, i32* %mean, align 4, !dbg !75
  call void @llvm.dbg.declare(metadata i32* %squared_diff_sum, metadata !79, metadata !DIExpression()), !dbg !80
  store i32 0, i32* %squared_diff_sum, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata i32* %i9, metadata !81, metadata !DIExpression()), !dbg !83
  store i32 0, i32* %i9, align 4, !dbg !83
  br label %for.cond10, !dbg !84

for.cond10:                                       ; preds = %for.inc19, %for.end
  %30 = load i32, i32* %i9, align 4, !dbg !85
  %31 = load i32, i32* %n, align 4, !dbg !87
  %cmp11 = icmp slt i32 %30, %31, !dbg !88
  br i1 %cmp11, label %for.body13, label %for.end21, !dbg !89

for.body13:                                       ; preds = %for.cond10
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !90, metadata !DIExpression()), !dbg !92
  %32 = load i32*, i32** %values, align 8, !dbg !93
  %33 = load i32, i32* %i9, align 4, !dbg !94
  %idxprom14 = sext i32 %33 to i64, !dbg !93
  %arrayidx15 = getelementptr inbounds i32, i32* %32, i64 %idxprom14, !dbg !93
  %34 = load i32, i32* %arrayidx15, align 4, !dbg !93
  %35 = load i32, i32* %mean, align 4, !dbg !95
  %36 = add i32 %34, 962966822
  %37 = sub i32 %36, %35
  %38 = sub i32 %37, 962966822
  %sub16 = sub nsw i32 %34, %35, !dbg !96
  store i32 %38, i32* %diff, align 4, !dbg !92
  %39 = load i32, i32* %diff, align 4, !dbg !97
  %40 = load i32, i32* %diff, align 4, !dbg !98
  %mul17 = mul nsw i32 %39, %40, !dbg !99
  %41 = load i32, i32* %squared_diff_sum, align 4, !dbg !100
  %42 = sub i32 0, %41
  %43 = sub i32 0, %mul17
  %44 = add i32 %42, %43
  %45 = sub i32 0, %44
  %add18 = add nsw i32 %41, %mul17, !dbg !100
  store i32 %45, i32* %squared_diff_sum, align 4, !dbg !100
  br label %for.inc19, !dbg !101

for.inc19:                                        ; preds = %for.body13
  %46 = load i32, i32* %i9, align 4, !dbg !102
  %47 = sub i32 %46, 1274432382
  %48 = add i32 %47, 1
  %49 = add i32 %48, 1274432382
  %inc20 = add nsw i32 %46, 1, !dbg !102
  store i32 %49, i32* %i9, align 4, !dbg !102
  br label %for.cond10, !dbg !103, !llvm.loop !104

for.end21:                                        ; preds = %for.cond10
  call void @llvm.dbg.declare(metadata i32* %variance, metadata !106, metadata !DIExpression()), !dbg !107
  %50 = load i32, i32* %squared_diff_sum, align 4, !dbg !108
  %51 = load i32, i32* %n, align 4, !dbg !109
  %div22 = sdiv i32 %50, %51, !dbg !110
  store i32 %div22, i32* %variance, align 4, !dbg !107
  %52 = load i32, i32* %variance, align 4, !dbg !111
  store i32 %52, i32* @result, align 4, !dbg !112
  %53 = load i32*, i32** %values, align 8, !dbg !113
  %54 = bitcast i32* %53 to i8*, !dbg !113
  call void @free(i8* %54), !dbg !114
  %call23 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !115
  store i32 0, i32* %retval, align 4, !dbg !116
  br label %return, !dbg !116

return:                                           ; preds = %for.end21, %if.then1, %if.then
  %55 = load i32, i32* %retval, align 4, !dbg !117
  ret i32 %55, !dbg !117
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/variance.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 24, type: !7)
!21 = !DILocation(line: 24, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 24, type: !17)
!23 = !DILocation(line: 24, column: 26, scope: !14)
!24 = !DILocation(line: 25, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 25, column: 9)
!26 = !DILocation(line: 25, column: 14, scope: !25)
!27 = !DILocation(line: 25, column: 9, scope: !14)
!28 = !DILocation(line: 26, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !25, file: !9, line: 25, column: 20)
!30 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 29, type: !7)
!31 = !DILocation(line: 29, column: 9, scope: !14)
!32 = !DILocation(line: 29, column: 13, scope: !14)
!33 = !DILocation(line: 29, column: 18, scope: !14)
!34 = !DILocalVariable(name: "values", scope: !14, file: !9, line: 30, type: !6)
!35 = !DILocation(line: 30, column: 10, scope: !14)
!36 = !DILocation(line: 30, column: 33, scope: !14)
!37 = !DILocation(line: 30, column: 35, scope: !14)
!38 = !DILocation(line: 30, column: 26, scope: !14)
!39 = !DILocation(line: 30, column: 19, scope: !14)
!40 = !DILocation(line: 31, column: 10, scope: !41)
!41 = distinct !DILexicalBlock(scope: !14, file: !9, line: 31, column: 9)
!42 = !DILocation(line: 31, column: 9, scope: !14)
!43 = !DILocation(line: 32, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !41, file: !9, line: 31, column: 18)
!45 = !DILocalVariable(name: "sum", scope: !14, file: !9, line: 35, type: !7)
!46 = !DILocation(line: 35, column: 9, scope: !14)
!47 = !DILocalVariable(name: "i", scope: !48, file: !9, line: 36, type: !7)
!48 = distinct !DILexicalBlock(scope: !14, file: !9, line: 36, column: 5)
!49 = !DILocation(line: 36, column: 14, scope: !48)
!50 = !DILocation(line: 36, column: 10, scope: !48)
!51 = !DILocation(line: 36, column: 21, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !9, line: 36, column: 5)
!53 = !DILocation(line: 36, column: 25, scope: !52)
!54 = !DILocation(line: 36, column: 23, scope: !52)
!55 = !DILocation(line: 36, column: 5, scope: !48)
!56 = !DILocalVariable(name: "val", scope: !57, file: !9, line: 37, type: !7)
!57 = distinct !DILexicalBlock(scope: !52, file: !9, line: 36, column: 33)
!58 = !DILocation(line: 37, column: 13, scope: !57)
!59 = !DILocation(line: 37, column: 24, scope: !57)
!60 = !DILocation(line: 37, column: 29, scope: !57)
!61 = !DILocation(line: 37, column: 31, scope: !57)
!62 = !DILocation(line: 37, column: 19, scope: !57)
!63 = !DILocation(line: 38, column: 21, scope: !57)
!64 = !DILocation(line: 38, column: 9, scope: !57)
!65 = !DILocation(line: 38, column: 16, scope: !57)
!66 = !DILocation(line: 38, column: 19, scope: !57)
!67 = !DILocation(line: 39, column: 16, scope: !57)
!68 = !DILocation(line: 39, column: 13, scope: !57)
!69 = !DILocation(line: 40, column: 5, scope: !57)
!70 = !DILocation(line: 36, column: 28, scope: !52)
!71 = !DILocation(line: 36, column: 5, scope: !52)
!72 = distinct !{!72, !55, !73}
!73 = !DILocation(line: 40, column: 5, scope: !48)
!74 = !DILocalVariable(name: "mean", scope: !14, file: !9, line: 42, type: !7)
!75 = !DILocation(line: 42, column: 9, scope: !14)
!76 = !DILocation(line: 42, column: 16, scope: !14)
!77 = !DILocation(line: 42, column: 22, scope: !14)
!78 = !DILocation(line: 42, column: 20, scope: !14)
!79 = !DILocalVariable(name: "squared_diff_sum", scope: !14, file: !9, line: 44, type: !7)
!80 = !DILocation(line: 44, column: 9, scope: !14)
!81 = !DILocalVariable(name: "i", scope: !82, file: !9, line: 45, type: !7)
!82 = distinct !DILexicalBlock(scope: !14, file: !9, line: 45, column: 5)
!83 = !DILocation(line: 45, column: 14, scope: !82)
!84 = !DILocation(line: 45, column: 10, scope: !82)
!85 = !DILocation(line: 45, column: 21, scope: !86)
!86 = distinct !DILexicalBlock(scope: !82, file: !9, line: 45, column: 5)
!87 = !DILocation(line: 45, column: 25, scope: !86)
!88 = !DILocation(line: 45, column: 23, scope: !86)
!89 = !DILocation(line: 45, column: 5, scope: !82)
!90 = !DILocalVariable(name: "diff", scope: !91, file: !9, line: 46, type: !7)
!91 = distinct !DILexicalBlock(scope: !86, file: !9, line: 45, column: 33)
!92 = !DILocation(line: 46, column: 13, scope: !91)
!93 = !DILocation(line: 46, column: 20, scope: !91)
!94 = !DILocation(line: 46, column: 27, scope: !91)
!95 = !DILocation(line: 46, column: 32, scope: !91)
!96 = !DILocation(line: 46, column: 30, scope: !91)
!97 = !DILocation(line: 47, column: 29, scope: !91)
!98 = !DILocation(line: 47, column: 36, scope: !91)
!99 = !DILocation(line: 47, column: 34, scope: !91)
!100 = !DILocation(line: 47, column: 26, scope: !91)
!101 = !DILocation(line: 48, column: 5, scope: !91)
!102 = !DILocation(line: 45, column: 28, scope: !86)
!103 = !DILocation(line: 45, column: 5, scope: !86)
!104 = distinct !{!104, !89, !105}
!105 = !DILocation(line: 48, column: 5, scope: !82)
!106 = !DILocalVariable(name: "variance", scope: !14, file: !9, line: 50, type: !7)
!107 = !DILocation(line: 50, column: 9, scope: !14)
!108 = !DILocation(line: 50, column: 20, scope: !14)
!109 = !DILocation(line: 50, column: 39, scope: !14)
!110 = !DILocation(line: 50, column: 37, scope: !14)
!111 = !DILocation(line: 52, column: 14, scope: !14)
!112 = !DILocation(line: 52, column: 12, scope: !14)
!113 = !DILocation(line: 54, column: 10, scope: !14)
!114 = !DILocation(line: 54, column: 5, scope: !14)
!115 = !DILocation(line: 56, column: 5, scope: !14)
!116 = !DILocation(line: 58, column: 5, scope: !14)
!117 = !DILocation(line: 59, column: 1, scope: !14)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isqrt(i32 %n) #0 !dbg !14 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %x = alloca i32, align 4
  %y = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !17, metadata !DIExpression()), !dbg !18
  %0 = load i32, i32* %n.addr, align 4, !dbg !19
  %cmp = icmp sle i32 %0, 0, !dbg !21
  br i1 %cmp, label %if.then, label %if.end, !dbg !22

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !23
  br label %return, !dbg !23

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %x, metadata !24, metadata !DIExpression()), !dbg !25
  %1 = load i32, i32* %n.addr, align 4, !dbg !26
  store i32 %1, i32* %x, align 4, !dbg !25
  call void @llvm.dbg.declare(metadata i32* %y, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i32, i32* %x, align 4, !dbg !29
  %3 = add i32 %2, -1260963798
  %4 = add i32 %3, 1
  %5 = sub i32 %4, -1260963798
  %add = add nsw i32 %2, 1, !dbg !30
  %div = sdiv i32 %5, 2, !dbg !31
  store i32 %div, i32* %y, align 4, !dbg !28
  br label %while.cond, !dbg !32

while.cond:                                       ; preds = %while.body, %if.end
  %6 = load i32, i32* %y, align 4, !dbg !33
  %7 = load i32, i32* %x, align 4, !dbg !34
  %cmp1 = icmp slt i32 %6, %7, !dbg !35
  br i1 %cmp1, label %while.body, label %while.end, !dbg !32

while.body:                                       ; preds = %while.cond
  %8 = load i32, i32* %y, align 4, !dbg !36
  store i32 %8, i32* %x, align 4, !dbg !38
  %9 = load i32, i32* %x, align 4, !dbg !39
  %10 = load i32, i32* %n.addr, align 4, !dbg !40
  %11 = load i32, i32* %x, align 4, !dbg !41
  %div2 = sdiv i32 %10, %11, !dbg !42
  %12 = add i32 %9, -51758657
  %13 = add i32 %12, %div2
  %14 = sub i32 %13, -51758657
  %add3 = add nsw i32 %9, %div2, !dbg !43
  %div4 = sdiv i32 %14, 2, !dbg !44
  store i32 %div4, i32* %y, align 4, !dbg !45
  br label %while.cond, !dbg !32, !llvm.loop !46

while.end:                                        ; preds = %while.cond
  %15 = load i32, i32* %x, align 4, !dbg !48
  store i32 %15, i32* %retval, align 4, !dbg !49
  br label %return, !dbg !49

return:                                           ; preds = %while.end, %if.then
  %16 = load i32, i32* %retval, align 4, !dbg !50
  ret i32 %16, !dbg !50
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !51 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  %val = alloca i32, align 4
  %mean = alloca i32, align 4
  %squared_diff_sum = alloca i32, align 4
  %i9 = alloca i32, align 4
  %diff = alloca i32, align 4
  %variance = alloca i32, align 4
  %stddev = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %n, metadata !67, metadata !DIExpression()), !dbg !68
  %1 = load i32, i32* %argc.addr, align 4, !dbg !69
  %2 = sub i32 0, 1
  %3 = add i32 %1, %2
  %sub = sub nsw i32 %1, 1, !dbg !70
  store i32 %3, i32* %n, align 4, !dbg !68
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !71, metadata !DIExpression()), !dbg !72
  %4 = load i32, i32* %n, align 4, !dbg !73
  %conv = sext i32 %4 to i64, !dbg !73
  %mul = mul i64 %conv, 4, !dbg !74
  %call = call i8* @malloc(i64 %mul), !dbg !75
  %5 = bitcast i8* %call to i32*, !dbg !76
  store i32* %5, i32** %arr, align 8, !dbg !72
  %6 = load i32*, i32** %arr, align 8, !dbg !77
  %tobool = icmp ne i32* %6, null, !dbg !77
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !79

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !80
  br label %return, !dbg !80

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !82, metadata !DIExpression()), !dbg !83
  store i32 0, i32* %sum, align 4, !dbg !83
  call void @llvm.dbg.declare(metadata i32* %i, metadata !84, metadata !DIExpression()), !dbg !86
  store i32 0, i32* %i, align 4, !dbg !86
  br label %for.cond, !dbg !87

for.cond:                                         ; preds = %for.inc, %if.end2
  %7 = load i32, i32* %i, align 4, !dbg !88
  %8 = load i32, i32* %n, align 4, !dbg !90
  %cmp3 = icmp slt i32 %7, %8, !dbg !91
  br i1 %cmp3, label %for.body, label %for.end, !dbg !92

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %val, metadata !93, metadata !DIExpression()), !dbg !95
  %9 = load i8**, i8*** %argv.addr, align 8, !dbg !96
  %10 = load i32, i32* %i, align 4, !dbg !97
  %11 = add i32 %10, -17568361
  %12 = add i32 %11, 1
  %13 = sub i32 %12, -17568361
  %add = add nsw i32 %10, 1, !dbg !98
  %idxprom = sext i32 %13 to i64, !dbg !96
  %arrayidx = getelementptr inbounds i8*, i8** %9, i64 %idxprom, !dbg !96
  %14 = load i8*, i8** %arrayidx, align 8, !dbg !96
  %call5 = call i32 @atoi(i8* %14), !dbg !99
  store i32 %call5, i32* %val, align 4, !dbg !95
  %15 = load i32, i32* %val, align 4, !dbg !100
  %16 = load i32*, i32** %arr, align 8, !dbg !101
  %17 = load i32, i32* %i, align 4, !dbg !102
  %idxprom6 = sext i32 %17 to i64, !dbg !101
  %arrayidx7 = getelementptr inbounds i32, i32* %16, i64 %idxprom6, !dbg !101
  store i32 %15, i32* %arrayidx7, align 4, !dbg !103
  %18 = load i32, i32* %val, align 4, !dbg !104
  %19 = load i32, i32* %sum, align 4, !dbg !105
  %20 = sub i32 0, %19
  %21 = sub i32 0, %18
  %22 = add i32 %20, %21
  %23 = sub i32 0, %22
  %add8 = add nsw i32 %19, %18, !dbg !105
  store i32 %23, i32* %sum, align 4, !dbg !105
  br label %for.inc, !dbg !106

for.inc:                                          ; preds = %for.body
  %24 = load i32, i32* %i, align 4, !dbg !107
  %25 = add i32 %24, -608427937
  %26 = add i32 %25, 1
  %27 = sub i32 %26, -608427937
  %inc = add nsw i32 %24, 1, !dbg !107
  store i32 %27, i32* %i, align 4, !dbg !107
  br label %for.cond, !dbg !108, !llvm.loop !109

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !111, metadata !DIExpression()), !dbg !112
  %28 = load i32, i32* %sum, align 4, !dbg !113
  %29 = load i32, i32* %n, align 4, !dbg !114
  %div = sdiv i32 %28, %29, !dbg !115
  store i32 %div, i32* %mean, align 4, !dbg !112
  call void @llvm.dbg.declare(metadata i32* %squared_diff_sum, metadata !116, metadata !DIExpression()), !dbg !117
  store i32 0, i32* %squared_diff_sum, align 4, !dbg !117
  call void @llvm.dbg.declare(metadata i32* %i9, metadata !118, metadata !DIExpression()), !dbg !120
  store i32 0, i32* %i9, align 4, !dbg !120
  br label %for.cond10, !dbg !121

for.cond10:                                       ; preds = %for.inc19, %for.end
  %30 = load i32, i32* %i9, align 4, !dbg !122
  %31 = load i32, i32* %n, align 4, !dbg !124
  %cmp11 = icmp slt i32 %30, %31, !dbg !125
  br i1 %cmp11, label %for.body13, label %for.end21, !dbg !126

for.body13:                                       ; preds = %for.cond10
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !127, metadata !DIExpression()), !dbg !129
  %32 = load i32*, i32** %arr, align 8, !dbg !130
  %33 = load i32, i32* %i9, align 4, !dbg !131
  %idxprom14 = sext i32 %33 to i64, !dbg !130
  %arrayidx15 = getelementptr inbounds i32, i32* %32, i64 %idxprom14, !dbg !130
  %34 = load i32, i32* %arrayidx15, align 4, !dbg !130
  %35 = load i32, i32* %mean, align 4, !dbg !132
  %36 = sub i32 %34, -404049448
  %37 = sub i32 %36, %35
  %38 = add i32 %37, -404049448
  %sub16 = sub nsw i32 %34, %35, !dbg !133
  store i32 %38, i32* %diff, align 4, !dbg !129
  %39 = load i32, i32* %diff, align 4, !dbg !134
  %40 = load i32, i32* %diff, align 4, !dbg !135
  %mul17 = mul nsw i32 %39, %40, !dbg !136
  %41 = load i32, i32* %squared_diff_sum, align 4, !dbg !137
  %42 = sub i32 0, %41
  %43 = sub i32 0, %mul17
  %44 = add i32 %42, %43
  %45 = sub i32 0, %44
  %add18 = add nsw i32 %41, %mul17, !dbg !137
  store i32 %45, i32* %squared_diff_sum, align 4, !dbg !137
  br label %for.inc19, !dbg !138

for.inc19:                                        ; preds = %for.body13
  %46 = load i32, i32* %i9, align 4, !dbg !139
  %47 = sub i32 0, 1
  %48 = sub i32 %46, %47
  %inc20 = add nsw i32 %46, 1, !dbg !139
  store i32 %48, i32* %i9, align 4, !dbg !139
  br label %for.cond10, !dbg !140, !llvm.loop !141

for.end21:                                        ; preds = %for.cond10
  call void @llvm.dbg.declare(metadata i32* %variance, metadata !143, metadata !DIExpression()), !dbg !144
  %49 = load i32, i32* %squared_diff_sum, align 4, !dbg !145
  %50 = load i32, i32* %n, align 4, !dbg !146
  %div22 = sdiv i32 %49, %50, !dbg !147
  store i32 %div22, i32* %variance, align 4, !dbg !144
  call void @llvm.dbg.declare(metadata i32* %stddev, metadata !148, metadata !DIExpression()), !dbg !149
  %51 = load i32, i32* %variance, align 4, !dbg !150
  %call23 = call i32 @isqrt(i32 %51), !dbg !151
  store i32 %call23, i32* %stddev, align 4, !dbg !149
  %52 = load i32, i32* %stddev, align 4, !dbg !152
  store i32 %52, i32* @result, align 4, !dbg !153
  %53 = load i32*, i32** %arr, align 8, !dbg !154
  %54 = bitcast i32* %53 to i8*, !dbg !154
  call void @free(i8* %54), !dbg !155
  %call24 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !156
  store i32 0, i32* %retval, align 4, !dbg !157
  br label %return, !dbg !157

return:                                           ; preds = %for.end21, %if.then1, %if.then
  %55 = load i32, i32* %retval, align 4, !dbg !158
  ret i32 %55, !dbg !158
}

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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/stddev.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "isqrt", scope: !9, file: !9, line: 26, type: !15, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7}
!17 = !DILocalVariable(name: "n", arg: 1, scope: !14, file: !9, line: 26, type: !7)
!18 = !DILocation(line: 26, column: 15, scope: !14)
!19 = !DILocation(line: 27, column: 9, scope: !20)
!20 = distinct !DILexicalBlock(scope: !14, file: !9, line: 27, column: 9)
!21 = !DILocation(line: 27, column: 11, scope: !20)
!22 = !DILocation(line: 27, column: 9, scope: !14)
!23 = !DILocation(line: 27, column: 17, scope: !20)
!24 = !DILocalVariable(name: "x", scope: !14, file: !9, line: 28, type: !7)
!25 = !DILocation(line: 28, column: 9, scope: !14)
!26 = !DILocation(line: 28, column: 13, scope: !14)
!27 = !DILocalVariable(name: "y", scope: !14, file: !9, line: 29, type: !7)
!28 = !DILocation(line: 29, column: 9, scope: !14)
!29 = !DILocation(line: 29, column: 14, scope: !14)
!30 = !DILocation(line: 29, column: 16, scope: !14)
!31 = !DILocation(line: 29, column: 21, scope: !14)
!32 = !DILocation(line: 30, column: 5, scope: !14)
!33 = !DILocation(line: 30, column: 12, scope: !14)
!34 = !DILocation(line: 30, column: 16, scope: !14)
!35 = !DILocation(line: 30, column: 14, scope: !14)
!36 = !DILocation(line: 31, column: 13, scope: !37)
!37 = distinct !DILexicalBlock(scope: !14, file: !9, line: 30, column: 19)
!38 = !DILocation(line: 31, column: 11, scope: !37)
!39 = !DILocation(line: 32, column: 14, scope: !37)
!40 = !DILocation(line: 32, column: 18, scope: !37)
!41 = !DILocation(line: 32, column: 22, scope: !37)
!42 = !DILocation(line: 32, column: 20, scope: !37)
!43 = !DILocation(line: 32, column: 16, scope: !37)
!44 = !DILocation(line: 32, column: 25, scope: !37)
!45 = !DILocation(line: 32, column: 11, scope: !37)
!46 = distinct !{!46, !32, !47}
!47 = !DILocation(line: 33, column: 5, scope: !14)
!48 = !DILocation(line: 34, column: 12, scope: !14)
!49 = !DILocation(line: 34, column: 5, scope: !14)
!50 = !DILocation(line: 35, column: 1, scope: !14)
!51 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 37, type: !52, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!52 = !DISubroutineType(types: !53)
!53 = !{!7, !7, !54}
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 64)
!56 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!57 = !DILocalVariable(name: "argc", arg: 1, scope: !51, file: !9, line: 37, type: !7)
!58 = !DILocation(line: 37, column: 14, scope: !51)
!59 = !DILocalVariable(name: "argv", arg: 2, scope: !51, file: !9, line: 37, type: !54)
!60 = !DILocation(line: 37, column: 26, scope: !51)
!61 = !DILocation(line: 38, column: 9, scope: !62)
!62 = distinct !DILexicalBlock(scope: !51, file: !9, line: 38, column: 9)
!63 = !DILocation(line: 38, column: 14, scope: !62)
!64 = !DILocation(line: 38, column: 9, scope: !51)
!65 = !DILocation(line: 39, column: 9, scope: !66)
!66 = distinct !DILexicalBlock(scope: !62, file: !9, line: 38, column: 20)
!67 = !DILocalVariable(name: "n", scope: !51, file: !9, line: 42, type: !7)
!68 = !DILocation(line: 42, column: 9, scope: !51)
!69 = !DILocation(line: 42, column: 13, scope: !51)
!70 = !DILocation(line: 42, column: 18, scope: !51)
!71 = !DILocalVariable(name: "arr", scope: !51, file: !9, line: 43, type: !6)
!72 = !DILocation(line: 43, column: 10, scope: !51)
!73 = !DILocation(line: 43, column: 30, scope: !51)
!74 = !DILocation(line: 43, column: 32, scope: !51)
!75 = !DILocation(line: 43, column: 23, scope: !51)
!76 = !DILocation(line: 43, column: 16, scope: !51)
!77 = !DILocation(line: 44, column: 10, scope: !78)
!78 = distinct !DILexicalBlock(scope: !51, file: !9, line: 44, column: 9)
!79 = !DILocation(line: 44, column: 9, scope: !51)
!80 = !DILocation(line: 45, column: 9, scope: !81)
!81 = distinct !DILexicalBlock(scope: !78, file: !9, line: 44, column: 15)
!82 = !DILocalVariable(name: "sum", scope: !51, file: !9, line: 48, type: !7)
!83 = !DILocation(line: 48, column: 9, scope: !51)
!84 = !DILocalVariable(name: "i", scope: !85, file: !9, line: 49, type: !7)
!85 = distinct !DILexicalBlock(scope: !51, file: !9, line: 49, column: 5)
!86 = !DILocation(line: 49, column: 14, scope: !85)
!87 = !DILocation(line: 49, column: 10, scope: !85)
!88 = !DILocation(line: 49, column: 21, scope: !89)
!89 = distinct !DILexicalBlock(scope: !85, file: !9, line: 49, column: 5)
!90 = !DILocation(line: 49, column: 25, scope: !89)
!91 = !DILocation(line: 49, column: 23, scope: !89)
!92 = !DILocation(line: 49, column: 5, scope: !85)
!93 = !DILocalVariable(name: "val", scope: !94, file: !9, line: 50, type: !7)
!94 = distinct !DILexicalBlock(scope: !89, file: !9, line: 49, column: 33)
!95 = !DILocation(line: 50, column: 13, scope: !94)
!96 = !DILocation(line: 50, column: 24, scope: !94)
!97 = !DILocation(line: 50, column: 29, scope: !94)
!98 = !DILocation(line: 50, column: 31, scope: !94)
!99 = !DILocation(line: 50, column: 19, scope: !94)
!100 = !DILocation(line: 51, column: 18, scope: !94)
!101 = !DILocation(line: 51, column: 9, scope: !94)
!102 = !DILocation(line: 51, column: 13, scope: !94)
!103 = !DILocation(line: 51, column: 16, scope: !94)
!104 = !DILocation(line: 52, column: 16, scope: !94)
!105 = !DILocation(line: 52, column: 13, scope: !94)
!106 = !DILocation(line: 53, column: 5, scope: !94)
!107 = !DILocation(line: 49, column: 28, scope: !89)
!108 = !DILocation(line: 49, column: 5, scope: !89)
!109 = distinct !{!109, !92, !110}
!110 = !DILocation(line: 53, column: 5, scope: !85)
!111 = !DILocalVariable(name: "mean", scope: !51, file: !9, line: 55, type: !7)
!112 = !DILocation(line: 55, column: 9, scope: !51)
!113 = !DILocation(line: 55, column: 16, scope: !51)
!114 = !DILocation(line: 55, column: 22, scope: !51)
!115 = !DILocation(line: 55, column: 20, scope: !51)
!116 = !DILocalVariable(name: "squared_diff_sum", scope: !51, file: !9, line: 57, type: !7)
!117 = !DILocation(line: 57, column: 9, scope: !51)
!118 = !DILocalVariable(name: "i", scope: !119, file: !9, line: 58, type: !7)
!119 = distinct !DILexicalBlock(scope: !51, file: !9, line: 58, column: 5)
!120 = !DILocation(line: 58, column: 14, scope: !119)
!121 = !DILocation(line: 58, column: 10, scope: !119)
!122 = !DILocation(line: 58, column: 21, scope: !123)
!123 = distinct !DILexicalBlock(scope: !119, file: !9, line: 58, column: 5)
!124 = !DILocation(line: 58, column: 25, scope: !123)
!125 = !DILocation(line: 58, column: 23, scope: !123)
!126 = !DILocation(line: 58, column: 5, scope: !119)
!127 = !DILocalVariable(name: "diff", scope: !128, file: !9, line: 59, type: !7)
!128 = distinct !DILexicalBlock(scope: !123, file: !9, line: 58, column: 33)
!129 = !DILocation(line: 59, column: 13, scope: !128)
!130 = !DILocation(line: 59, column: 20, scope: !128)
!131 = !DILocation(line: 59, column: 24, scope: !128)
!132 = !DILocation(line: 59, column: 29, scope: !128)
!133 = !DILocation(line: 59, column: 27, scope: !128)
!134 = !DILocation(line: 60, column: 29, scope: !128)
!135 = !DILocation(line: 60, column: 36, scope: !128)
!136 = !DILocation(line: 60, column: 34, scope: !128)
!137 = !DILocation(line: 60, column: 26, scope: !128)
!138 = !DILocation(line: 61, column: 5, scope: !128)
!139 = !DILocation(line: 58, column: 28, scope: !123)
!140 = !DILocation(line: 58, column: 5, scope: !123)
!141 = distinct !{!141, !126, !142}
!142 = !DILocation(line: 61, column: 5, scope: !119)
!143 = !DILocalVariable(name: "variance", scope: !51, file: !9, line: 63, type: !7)
!144 = !DILocation(line: 63, column: 9, scope: !51)
!145 = !DILocation(line: 63, column: 20, scope: !51)
!146 = !DILocation(line: 63, column: 39, scope: !51)
!147 = !DILocation(line: 63, column: 37, scope: !51)
!148 = !DILocalVariable(name: "stddev", scope: !51, file: !9, line: 64, type: !7)
!149 = !DILocation(line: 64, column: 9, scope: !51)
!150 = !DILocation(line: 64, column: 24, scope: !51)
!151 = !DILocation(line: 64, column: 18, scope: !51)
!152 = !DILocation(line: 66, column: 14, scope: !51)
!153 = !DILocation(line: 66, column: 12, scope: !51)
!154 = !DILocation(line: 68, column: 10, scope: !51)
!155 = !DILocation(line: 68, column: 5, scope: !51)
!156 = !DILocation(line: 70, column: 5, scope: !51)
!157 = !DILocation(line: 72, column: 5, scope: !51)
!158 = !DILocation(line: 73, column: 1, scope: !51)

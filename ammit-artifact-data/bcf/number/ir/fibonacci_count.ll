; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/fibonacci_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/fibonacci_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0
@x.3 = common global i32 0
@y.4 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_perfect_square(i32 %n) #0 !dbg !14 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !17, metadata !DIExpression()), !dbg !18
  %0 = load i32, i32* %n.addr, align 4, !dbg !19
  %cmp = icmp slt i32 %0, 0, !dbg !21
  br i1 %cmp, label %if.then, label %if.end, !dbg !22

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !23
  br label %return, !dbg !23

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !25, metadata !DIExpression()), !dbg !27
  store i32 0, i32* %i, align 4, !dbg !27
  br label %for.cond, !dbg !28

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !29
  %2 = load i32, i32* %i, align 4, !dbg !31
  %mul = mul nsw i32 %1, %2, !dbg !32
  %3 = load i32, i32* %n.addr, align 4, !dbg !33
  %cmp1 = icmp sle i32 %mul, %3, !dbg !34
  br i1 %cmp1, label %for.body, label %for.end, !dbg !35

for.body:                                         ; preds = %for.cond
  %4 = load i32, i32* %i, align 4, !dbg !36
  %5 = load i32, i32* %i, align 4, !dbg !39
  %mul2 = mul nsw i32 %4, %5, !dbg !40
  %6 = load i32, i32* %n.addr, align 4, !dbg !41
  %cmp3 = icmp eq i32 %mul2, %6, !dbg !42
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !43

if.then4:                                         ; preds = %for.body
  %7 = load i32, i32* @x
  %8 = load i32, i32* @y
  %9 = sub i32 %7, 1
  %10 = mul i32 %7, %9
  %11 = urem i32 %10, 2
  %12 = icmp eq i32 %11, 0
  %13 = icmp slt i32 %8, 10
  %14 = or i1 %12, %13
  br i1 %14, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then4, %originalBBalteredBB
  store i32 1, i32* %retval, align 4, !dbg !44
  %15 = load i32, i32* @x
  %16 = load i32, i32* @y
  %17 = sub i32 %15, 1
  %18 = mul i32 %15, %17
  %19 = urem i32 %18, 2
  %20 = icmp eq i32 %19, 0
  %21 = icmp slt i32 %16, 10
  %22 = or i1 %20, %21
  br i1 %22, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %return, !dbg !44

if.end5:                                          ; preds = %for.body
  %23 = load i32, i32* @x
  %24 = load i32, i32* @y
  %25 = sub i32 %23, 1
  %26 = mul i32 %23, %25
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %24, 10
  %30 = or i1 %28, %29
  br i1 %30, label %originalBB6, label %originalBB6alteredBB

originalBB6:                                      ; preds = %if.end5, %originalBB6alteredBB
  %31 = load i32, i32* @x
  %32 = load i32, i32* @y
  %33 = sub i32 %31, 1
  %34 = mul i32 %31, %33
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %32, 10
  %38 = or i1 %36, %37
  br i1 %38, label %originalBBpart28, label %originalBB6alteredBB

originalBBpart28:                                 ; preds = %originalBB6
  br label %for.inc, !dbg !46

for.inc:                                          ; preds = %originalBBpart28
  %39 = load i32, i32* %i, align 4, !dbg !47
  %inc = add nsw i32 %39, 1, !dbg !47
  store i32 %inc, i32* %i, align 4, !dbg !47
  br label %for.cond, !dbg !48, !llvm.loop !49

for.end:                                          ; preds = %for.cond
  store i32 0, i32* %retval, align 4, !dbg !51
  br label %return, !dbg !51

return:                                           ; preds = %for.end, %originalBBpart2, %if.then
  %40 = load i32, i32* %retval, align 4, !dbg !52
  ret i32 %40, !dbg !52

originalBBalteredBB:                              ; preds = %originalBB, %if.then4
  store i32 1, i32* %retval, align 4, !dbg !44
  br label %originalBB

originalBB6alteredBB:                             ; preds = %originalBB6, %if.end5
  br label %originalBB6
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_fibonacci(i32 %n) #0 !dbg !53 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %x = alloca i64, align 8
  %test1 = alloca i64, align 8
  %test2 = alloca i64, align 8
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !54, metadata !DIExpression()), !dbg !55
  %0 = load i32, i32* %n.addr, align 4, !dbg !56
  %cmp = icmp slt i32 %0, 0, !dbg !58
  br i1 %cmp, label %if.then, label %if.end, !dbg !59

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !60
  br label %return, !dbg !60

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i64* %x, metadata !62, metadata !DIExpression()), !dbg !63
  %1 = load i32, i32* %n.addr, align 4, !dbg !64
  %conv = sext i32 %1 to i64, !dbg !65
  store i64 %conv, i64* %x, align 8, !dbg !63
  call void @llvm.dbg.declare(metadata i64* %test1, metadata !66, metadata !DIExpression()), !dbg !67
  %2 = load i64, i64* %x, align 8, !dbg !68
  %mul = mul nsw i64 5, %2, !dbg !69
  %3 = load i64, i64* %x, align 8, !dbg !70
  %mul1 = mul nsw i64 %mul, %3, !dbg !71
  %add = add nsw i64 %mul1, 4, !dbg !72
  store i64 %add, i64* %test1, align 8, !dbg !67
  call void @llvm.dbg.declare(metadata i64* %test2, metadata !73, metadata !DIExpression()), !dbg !74
  %4 = load i64, i64* %x, align 8, !dbg !75
  %mul2 = mul nsw i64 5, %4, !dbg !76
  %5 = load i64, i64* %x, align 8, !dbg !77
  %mul3 = mul nsw i64 %mul2, %5, !dbg !78
  %sub = sub nsw i64 %mul3, 4, !dbg !79
  store i64 %sub, i64* %test2, align 8, !dbg !74
  %6 = load i64, i64* %test1, align 8, !dbg !80
  %conv4 = trunc i64 %6 to i32, !dbg !81
  %call = call i32 @is_perfect_square(i32 %conv4), !dbg !82
  %tobool = icmp ne i32 %call, 0, !dbg !82
  br i1 %tobool, label %lor.end, label %lor.rhs, !dbg !83

lor.rhs:                                          ; preds = %if.end
  %7 = load i32, i32* @x.1
  %8 = load i32, i32* @y.2
  %9 = sub i32 %7, 1
  %10 = mul i32 %7, %9
  %11 = urem i32 %10, 2
  %12 = icmp eq i32 %11, 0
  %13 = icmp slt i32 %8, 10
  %14 = or i1 %12, %13
  br i1 %14, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %lor.rhs, %originalBBalteredBB
  %15 = load i64, i64* %test2, align 8, !dbg !84
  %conv5 = trunc i64 %15 to i32, !dbg !85
  %call6 = call i32 @is_perfect_square(i32 %conv5), !dbg !86
  %tobool7 = icmp ne i32 %call6, 0, !dbg !83
  %16 = load i32, i32* @x.1
  %17 = load i32, i32* @y.2
  %18 = sub i32 %16, 1
  %19 = mul i32 %16, %18
  %20 = urem i32 %19, 2
  %21 = icmp eq i32 %20, 0
  %22 = icmp slt i32 %17, 10
  %23 = or i1 %21, %22
  br i1 %23, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %lor.end, !dbg !83

lor.end:                                          ; preds = %originalBBpart2, %if.end
  %24 = phi i1 [ true, %if.end ], [ %tobool7, %originalBBpart2 ]
  %lor.ext = zext i1 %24 to i32, !dbg !83
  store i32 %lor.ext, i32* %retval, align 4, !dbg !87
  br label %return, !dbg !87

return:                                           ; preds = %lor.end, %if.then
  %25 = load i32, i32* %retval, align 4, !dbg !88
  ret i32 %25, !dbg !88

originalBBalteredBB:                              ; preds = %originalBB, %lor.rhs
  %26 = load i64, i64* %test2, align 8, !dbg !84
  %conv5alteredBB = trunc i64 %26 to i32, !dbg !85
  %call6alteredBB = call i32 @is_perfect_square(i32 %conv5alteredBB), !dbg !86
  %tobool7alteredBB = icmp ne i32 %call6alteredBB, 0, !dbg !83
  br label %originalBB
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !89 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %fibonacci_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !95, metadata !DIExpression()), !dbg !96
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !97, metadata !DIExpression()), !dbg !98
  %0 = load i32, i32* %argc.addr, align 4, !dbg !99
  %cmp = icmp sle i32 %0, 1, !dbg !101
  br i1 %cmp, label %if.then, label %if.end, !dbg !102

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !103
  br label %return, !dbg !103

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %fibonacci_count, metadata !105, metadata !DIExpression()), !dbg !106
  store i32 0, i32* %fibonacci_count, align 4, !dbg !106
  call void @llvm.dbg.declare(metadata i32* %i, metadata !107, metadata !DIExpression()), !dbg !109
  store i32 1, i32* %i, align 4, !dbg !109
  br label %for.cond, !dbg !110

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !111
  %2 = load i32, i32* %argc.addr, align 4, !dbg !113
  %cmp1 = icmp slt i32 %1, %2, !dbg !114
  br i1 %cmp1, label %for.body, label %for.end, !dbg !115

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !116, metadata !DIExpression()), !dbg !118
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !119
  %4 = load i32, i32* %i, align 4, !dbg !120
  %idxprom = sext i32 %4 to i64, !dbg !119
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !119
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !119
  %call = call i32 @atoi(i8* %5), !dbg !121
  store i32 %call, i32* %value, align 4, !dbg !118
  %6 = load i32, i32* %value, align 4, !dbg !122
  %call2 = call i32 @is_fibonacci(i32 %6), !dbg !124
  %tobool = icmp ne i32 %call2, 0, !dbg !124
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !125

if.then3:                                         ; preds = %for.body
  %7 = load i32, i32* %fibonacci_count, align 4, !dbg !126
  %inc = add nsw i32 %7, 1, !dbg !126
  store i32 %inc, i32* %fibonacci_count, align 4, !dbg !126
  br label %if.end4, !dbg !128

if.end4:                                          ; preds = %if.then3, %for.body
  br label %for.inc, !dbg !129

for.inc:                                          ; preds = %if.end4
  %8 = load i32, i32* %i, align 4, !dbg !130
  %inc5 = add nsw i32 %8, 1, !dbg !130
  store i32 %inc5, i32* %i, align 4, !dbg !130
  br label %for.cond, !dbg !131, !llvm.loop !132

for.end:                                          ; preds = %for.cond
  %9 = load i32, i32* %fibonacci_count, align 4, !dbg !134
  store i32 %9, i32* @result, align 4, !dbg !135
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !136
  store i32 0, i32* %retval, align 4, !dbg !137
  br label %return, !dbg !137

return:                                           ; preds = %for.end, %if.then
  %10 = load i32, i32* @x.3
  %11 = load i32, i32* @y.4
  %12 = sub i32 %10, 1
  %13 = mul i32 %10, %12
  %14 = urem i32 %13, 2
  %15 = icmp eq i32 %14, 0
  %16 = icmp slt i32 %11, 10
  %17 = or i1 %15, %16
  br i1 %17, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %return, %originalBBalteredBB
  %18 = load i32, i32* %retval, align 4, !dbg !138
  %19 = load i32, i32* @x.3
  %20 = load i32, i32* @y.4
  %21 = sub i32 %19, 1
  %22 = mul i32 %19, %21
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %20, 10
  %26 = or i1 %24, %25
  br i1 %26, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  ret i32 %18, !dbg !138

originalBBalteredBB:                              ; preds = %originalBB, %return
  %27 = load i32, i32* %retval, align 4, !dbg !138
  br label %originalBB
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/fibonacci_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/number/fibonacci_count.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "is_perfect_square", scope: !9, file: !9, line: 26, type: !15, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7}
!17 = !DILocalVariable(name: "n", arg: 1, scope: !14, file: !9, line: 26, type: !7)
!18 = !DILocation(line: 26, column: 27, scope: !14)
!19 = !DILocation(line: 27, column: 9, scope: !20)
!20 = distinct !DILexicalBlock(scope: !14, file: !9, line: 27, column: 9)
!21 = !DILocation(line: 27, column: 11, scope: !20)
!22 = !DILocation(line: 27, column: 9, scope: !14)
!23 = !DILocation(line: 28, column: 9, scope: !24)
!24 = distinct !DILexicalBlock(scope: !20, file: !9, line: 27, column: 16)
!25 = !DILocalVariable(name: "i", scope: !26, file: !9, line: 30, type: !7)
!26 = distinct !DILexicalBlock(scope: !14, file: !9, line: 30, column: 5)
!27 = !DILocation(line: 30, column: 14, scope: !26)
!28 = !DILocation(line: 30, column: 10, scope: !26)
!29 = !DILocation(line: 30, column: 21, scope: !30)
!30 = distinct !DILexicalBlock(scope: !26, file: !9, line: 30, column: 5)
!31 = !DILocation(line: 30, column: 25, scope: !30)
!32 = !DILocation(line: 30, column: 23, scope: !30)
!33 = !DILocation(line: 30, column: 30, scope: !30)
!34 = !DILocation(line: 30, column: 27, scope: !30)
!35 = !DILocation(line: 30, column: 5, scope: !26)
!36 = !DILocation(line: 31, column: 13, scope: !37)
!37 = distinct !DILexicalBlock(scope: !38, file: !9, line: 31, column: 13)
!38 = distinct !DILexicalBlock(scope: !30, file: !9, line: 30, column: 38)
!39 = !DILocation(line: 31, column: 17, scope: !37)
!40 = !DILocation(line: 31, column: 15, scope: !37)
!41 = !DILocation(line: 31, column: 22, scope: !37)
!42 = !DILocation(line: 31, column: 19, scope: !37)
!43 = !DILocation(line: 31, column: 13, scope: !38)
!44 = !DILocation(line: 32, column: 13, scope: !45)
!45 = distinct !DILexicalBlock(scope: !37, file: !9, line: 31, column: 25)
!46 = !DILocation(line: 34, column: 5, scope: !38)
!47 = !DILocation(line: 30, column: 34, scope: !30)
!48 = !DILocation(line: 30, column: 5, scope: !30)
!49 = distinct !{!49, !35, !50}
!50 = !DILocation(line: 34, column: 5, scope: !26)
!51 = !DILocation(line: 35, column: 5, scope: !14)
!52 = !DILocation(line: 36, column: 1, scope: !14)
!53 = distinct !DISubprogram(name: "is_fibonacci", scope: !9, file: !9, line: 40, type: !15, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!54 = !DILocalVariable(name: "n", arg: 1, scope: !53, file: !9, line: 40, type: !7)
!55 = !DILocation(line: 40, column: 22, scope: !53)
!56 = !DILocation(line: 41, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !53, file: !9, line: 41, column: 9)
!58 = !DILocation(line: 41, column: 11, scope: !57)
!59 = !DILocation(line: 41, column: 9, scope: !53)
!60 = !DILocation(line: 42, column: 9, scope: !61)
!61 = distinct !DILexicalBlock(scope: !57, file: !9, line: 41, column: 16)
!62 = !DILocalVariable(name: "x", scope: !53, file: !9, line: 44, type: !6)
!63 = !DILocation(line: 44, column: 15, scope: !53)
!64 = !DILocation(line: 44, column: 30, scope: !53)
!65 = !DILocation(line: 44, column: 19, scope: !53)
!66 = !DILocalVariable(name: "test1", scope: !53, file: !9, line: 45, type: !6)
!67 = !DILocation(line: 45, column: 15, scope: !53)
!68 = !DILocation(line: 45, column: 27, scope: !53)
!69 = !DILocation(line: 45, column: 25, scope: !53)
!70 = !DILocation(line: 45, column: 31, scope: !53)
!71 = !DILocation(line: 45, column: 29, scope: !53)
!72 = !DILocation(line: 45, column: 33, scope: !53)
!73 = !DILocalVariable(name: "test2", scope: !53, file: !9, line: 46, type: !6)
!74 = !DILocation(line: 46, column: 15, scope: !53)
!75 = !DILocation(line: 46, column: 27, scope: !53)
!76 = !DILocation(line: 46, column: 25, scope: !53)
!77 = !DILocation(line: 46, column: 31, scope: !53)
!78 = !DILocation(line: 46, column: 29, scope: !53)
!79 = !DILocation(line: 46, column: 33, scope: !53)
!80 = !DILocation(line: 47, column: 35, scope: !53)
!81 = !DILocation(line: 47, column: 30, scope: !53)
!82 = !DILocation(line: 47, column: 12, scope: !53)
!83 = !DILocation(line: 47, column: 42, scope: !53)
!84 = !DILocation(line: 47, column: 68, scope: !53)
!85 = !DILocation(line: 47, column: 63, scope: !53)
!86 = !DILocation(line: 47, column: 45, scope: !53)
!87 = !DILocation(line: 47, column: 5, scope: !53)
!88 = !DILocation(line: 48, column: 1, scope: !53)
!89 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 50, type: !90, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!90 = !DISubroutineType(types: !91)
!91 = !{!7, !7, !92}
!92 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 64)
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 64)
!94 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!95 = !DILocalVariable(name: "argc", arg: 1, scope: !89, file: !9, line: 50, type: !7)
!96 = !DILocation(line: 50, column: 14, scope: !89)
!97 = !DILocalVariable(name: "argv", arg: 2, scope: !89, file: !9, line: 50, type: !92)
!98 = !DILocation(line: 50, column: 26, scope: !89)
!99 = !DILocation(line: 51, column: 9, scope: !100)
!100 = distinct !DILexicalBlock(scope: !89, file: !9, line: 51, column: 9)
!101 = !DILocation(line: 51, column: 14, scope: !100)
!102 = !DILocation(line: 51, column: 9, scope: !89)
!103 = !DILocation(line: 52, column: 9, scope: !104)
!104 = distinct !DILexicalBlock(scope: !100, file: !9, line: 51, column: 20)
!105 = !DILocalVariable(name: "fibonacci_count", scope: !89, file: !9, line: 55, type: !7)
!106 = !DILocation(line: 55, column: 9, scope: !89)
!107 = !DILocalVariable(name: "i", scope: !108, file: !9, line: 57, type: !7)
!108 = distinct !DILexicalBlock(scope: !89, file: !9, line: 57, column: 5)
!109 = !DILocation(line: 57, column: 14, scope: !108)
!110 = !DILocation(line: 57, column: 10, scope: !108)
!111 = !DILocation(line: 57, column: 21, scope: !112)
!112 = distinct !DILexicalBlock(scope: !108, file: !9, line: 57, column: 5)
!113 = !DILocation(line: 57, column: 25, scope: !112)
!114 = !DILocation(line: 57, column: 23, scope: !112)
!115 = !DILocation(line: 57, column: 5, scope: !108)
!116 = !DILocalVariable(name: "value", scope: !117, file: !9, line: 58, type: !7)
!117 = distinct !DILexicalBlock(scope: !112, file: !9, line: 57, column: 36)
!118 = !DILocation(line: 58, column: 13, scope: !117)
!119 = !DILocation(line: 58, column: 26, scope: !117)
!120 = !DILocation(line: 58, column: 31, scope: !117)
!121 = !DILocation(line: 58, column: 21, scope: !117)
!122 = !DILocation(line: 59, column: 26, scope: !123)
!123 = distinct !DILexicalBlock(scope: !117, file: !9, line: 59, column: 13)
!124 = !DILocation(line: 59, column: 13, scope: !123)
!125 = !DILocation(line: 59, column: 13, scope: !117)
!126 = !DILocation(line: 60, column: 28, scope: !127)
!127 = distinct !DILexicalBlock(scope: !123, file: !9, line: 59, column: 34)
!128 = !DILocation(line: 61, column: 9, scope: !127)
!129 = !DILocation(line: 62, column: 5, scope: !117)
!130 = !DILocation(line: 57, column: 31, scope: !112)
!131 = !DILocation(line: 57, column: 5, scope: !112)
!132 = distinct !{!132, !115, !133}
!133 = !DILocation(line: 62, column: 5, scope: !108)
!134 = !DILocation(line: 64, column: 14, scope: !89)
!135 = !DILocation(line: 64, column: 12, scope: !89)
!136 = !DILocation(line: 66, column: 5, scope: !89)
!137 = !DILocation(line: 68, column: 5, scope: !89)
!138 = !DILocation(line: 69, column: 1, scope: !89)

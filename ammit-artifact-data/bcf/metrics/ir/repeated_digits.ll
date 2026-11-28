; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/repeated_digits.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/repeated_digits.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @has_repeated_digits(i32 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %seen = alloca [10 x i32], align 16
  %i = alloca i32, align 4
  %digit = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp slt i32 %0, 0, !dbg !19
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

if.then:                                          ; preds = %entry
  %1 = load i32, i32* %n.addr, align 4, !dbg !21
  %sub = sub nsw i32 0, %1, !dbg !23
  store i32 %sub, i32* %n.addr, align 4, !dbg !24
  br label %if.end, !dbg !25

if.end:                                           ; preds = %if.then, %entry
  call void @llvm.dbg.declare(metadata [10 x i32]* %seen, metadata !26, metadata !DIExpression()), !dbg !30
  call void @llvm.dbg.declare(metadata i32* %i, metadata !31, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %i, align 4, !dbg !33
  br label %for.cond, !dbg !34

for.cond:                                         ; preds = %for.inc, %if.end
  %2 = load i32, i32* %i, align 4, !dbg !35
  %cmp1 = icmp slt i32 %2, 10, !dbg !37
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %for.cond
  %3 = load i32, i32* %i, align 4, !dbg !39
  %idxprom = sext i32 %3 to i64, !dbg !41
  %arrayidx = getelementptr inbounds [10 x i32], [10 x i32]* %seen, i64 0, i64 %idxprom, !dbg !41
  store i32 0, i32* %arrayidx, align 4, !dbg !42
  br label %for.inc, !dbg !43

for.inc:                                          ; preds = %for.body
  %4 = load i32, i32* %i, align 4, !dbg !44
  %inc = add nsw i32 %4, 1, !dbg !44
  store i32 %inc, i32* %i, align 4, !dbg !44
  br label %for.cond, !dbg !45, !llvm.loop !46

for.end:                                          ; preds = %for.cond
  %5 = load i32, i32* @x
  %6 = load i32, i32* @y
  %7 = sub i32 %5, 1
  %8 = mul i32 %5, %7
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %6, 10
  %12 = or i1 %10, %11
  br i1 %12, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.end, %originalBBalteredBB
  %13 = load i32, i32* @x
  %14 = load i32, i32* @y
  %15 = sub i32 %13, 1
  %16 = mul i32 %13, %15
  %17 = urem i32 %16, 2
  %18 = icmp eq i32 %17, 0
  %19 = icmp slt i32 %14, 10
  %20 = or i1 %18, %19
  br i1 %20, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %while.cond, !dbg !48

while.cond:                                       ; preds = %originalBBpart225, %originalBBpart2
  %21 = load i32, i32* @x
  %22 = load i32, i32* @y
  %23 = sub i32 %21, 1
  %24 = mul i32 %21, %23
  %25 = urem i32 %24, 2
  %26 = icmp eq i32 %25, 0
  %27 = icmp slt i32 %22, 10
  %28 = or i1 %26, %27
  br i1 %28, label %originalBB9, label %originalBB9alteredBB

originalBB9:                                      ; preds = %while.cond, %originalBB9alteredBB
  %29 = load i32, i32* %n.addr, align 4, !dbg !49
  %cmp2 = icmp sgt i32 %29, 0, !dbg !50
  %30 = load i32, i32* @x
  %31 = load i32, i32* @y
  %32 = sub i32 %30, 1
  %33 = mul i32 %30, %32
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %31, 10
  %37 = or i1 %35, %36
  br i1 %37, label %originalBBpart211, label %originalBB9alteredBB

originalBBpart211:                                ; preds = %originalBB9
  br i1 %cmp2, label %while.body, label %while.end, !dbg !48

while.body:                                       ; preds = %originalBBpart211
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !51, metadata !DIExpression()), !dbg !53
  %38 = load i32, i32* %n.addr, align 4, !dbg !54
  %rem = srem i32 %38, 10, !dbg !55
  store i32 %rem, i32* %digit, align 4, !dbg !53
  %39 = load i32, i32* %digit, align 4, !dbg !56
  %idxprom3 = sext i32 %39 to i64, !dbg !58
  %arrayidx4 = getelementptr inbounds [10 x i32], [10 x i32]* %seen, i64 0, i64 %idxprom3, !dbg !58
  %40 = load i32, i32* %arrayidx4, align 4, !dbg !58
  %tobool = icmp ne i32 %40, 0, !dbg !58
  br i1 %tobool, label %if.then5, label %if.end6, !dbg !59

if.then5:                                         ; preds = %while.body
  store i32 1, i32* %retval, align 4, !dbg !60
  br label %return, !dbg !60

if.end6:                                          ; preds = %while.body
  %41 = load i32, i32* @x
  %42 = load i32, i32* @y
  %43 = sub i32 %41, 1
  %44 = mul i32 %41, %43
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %42, 10
  %48 = or i1 %46, %47
  br i1 %48, label %originalBB13, label %originalBB13alteredBB

originalBB13:                                     ; preds = %if.end6, %originalBB13alteredBB
  %49 = load i32, i32* %digit, align 4, !dbg !62
  %idxprom7 = sext i32 %49 to i64, !dbg !63
  %arrayidx8 = getelementptr inbounds [10 x i32], [10 x i32]* %seen, i64 0, i64 %idxprom7, !dbg !63
  store i32 1, i32* %arrayidx8, align 4, !dbg !64
  %50 = load i32, i32* %n.addr, align 4, !dbg !65
  %div = sdiv i32 %50, 10, !dbg !65
  store i32 %div, i32* %n.addr, align 4, !dbg !65
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart225, label %originalBB13alteredBB

originalBBpart225:                                ; preds = %originalBB13
  br label %while.cond, !dbg !48, !llvm.loop !66

while.end:                                        ; preds = %originalBBpart211
  store i32 0, i32* %retval, align 4, !dbg !68
  br label %return, !dbg !68

return:                                           ; preds = %while.end, %if.then5
  %59 = load i32, i32* %retval, align 4, !dbg !69
  ret i32 %59, !dbg !69

originalBBalteredBB:                              ; preds = %originalBB, %for.end
  br label %originalBB

originalBB9alteredBB:                             ; preds = %originalBB9, %while.cond
  %60 = load i32, i32* %n.addr, align 4, !dbg !49
  %cmp2alteredBB = icmp sgt i32 %60, 0, !dbg !50
  br label %originalBB9

originalBB13alteredBB:                            ; preds = %originalBB13, %if.end6
  %61 = load i32, i32* %digit, align 4, !dbg !62
  %idxprom7alteredBB = sext i32 %61 to i64, !dbg !63
  %arrayidx8alteredBB = getelementptr inbounds [10 x i32], [10 x i32]* %seen, i64 0, i64 %idxprom7alteredBB, !dbg !63
  store i32 1, i32* %arrayidx8alteredBB, align 4, !dbg !64
  %62 = load i32, i32* %n.addr, align 4, !dbg !65
  %_ = sub i32 %62, 10
  %gen = mul i32 %_, 10
  %_14 = sub i32 %62, 10
  %gen15 = mul i32 %_14, 10
  %_16 = sub i32 %62, 10
  %gen17 = mul i32 %_16, 10
  %_18 = sub i32 0, %62
  %gen19 = add i32 %_18, 10
  %_20 = sub i32 %62, 10
  %gen21 = mul i32 %_20, 10
  %_22 = shl i32 %62, 10
  %_23 = shl i32 %62, 10
  %divalteredBB = sdiv i32 %62, 10, !dbg !65
  store i32 %divalteredBB, i32* %n.addr, align 4, !dbg !65
  br label %originalBB13
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !70 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %count, metadata !86, metadata !DIExpression()), !dbg !87
  %1 = load i32, i32* @x.1
  %2 = load i32, i32* @y.2
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end, %originalBBalteredBB
  store i32 0, i32* %count, align 4, !dbg !87
  call void @llvm.dbg.declare(metadata i32* %i, metadata !88, metadata !DIExpression()), !dbg !90
  store i32 1, i32* %i, align 4, !dbg !90
  %9 = load i32, i32* @x.1
  %10 = load i32, i32* @y.2
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %for.cond, !dbg !91

for.cond:                                         ; preds = %for.inc, %originalBBpart2
  %17 = load i32, i32* %i, align 4, !dbg !92
  %18 = load i32, i32* %argc.addr, align 4, !dbg !94
  %cmp1 = icmp slt i32 %17, %18, !dbg !95
  br i1 %cmp1, label %for.body, label %for.end, !dbg !96

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !97, metadata !DIExpression()), !dbg !99
  %19 = load i8**, i8*** %argv.addr, align 8, !dbg !100
  %20 = load i32, i32* %i, align 4, !dbg !101
  %idxprom = sext i32 %20 to i64, !dbg !100
  %arrayidx = getelementptr inbounds i8*, i8** %19, i64 %idxprom, !dbg !100
  %21 = load i8*, i8** %arrayidx, align 8, !dbg !100
  %call = call i32 @atoi(i8* %21), !dbg !102
  store i32 %call, i32* %value, align 4, !dbg !99
  %22 = load i32, i32* %value, align 4, !dbg !103
  %call2 = call i32 @has_repeated_digits(i32 %22), !dbg !105
  %tobool = icmp ne i32 %call2, 0, !dbg !105
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !106

if.then3:                                         ; preds = %for.body
  %23 = load i32, i32* %count, align 4, !dbg !107
  %inc = add nsw i32 %23, 1, !dbg !107
  store i32 %inc, i32* %count, align 4, !dbg !107
  br label %if.end4, !dbg !109

if.end4:                                          ; preds = %if.then3, %for.body
  %24 = load i32, i32* @x.1
  %25 = load i32, i32* @y.2
  %26 = sub i32 %24, 1
  %27 = mul i32 %24, %26
  %28 = urem i32 %27, 2
  %29 = icmp eq i32 %28, 0
  %30 = icmp slt i32 %25, 10
  %31 = or i1 %29, %30
  br i1 %31, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %if.end4, %originalBB7alteredBB
  %32 = load i32, i32* @x.1
  %33 = load i32, i32* @y.2
  %34 = sub i32 %32, 1
  %35 = mul i32 %32, %34
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %33, 10
  %39 = or i1 %37, %38
  br i1 %39, label %originalBBpart29, label %originalBB7alteredBB

originalBBpart29:                                 ; preds = %originalBB7
  br label %for.inc, !dbg !110

for.inc:                                          ; preds = %originalBBpart29
  %40 = load i32, i32* %i, align 4, !dbg !111
  %inc5 = add nsw i32 %40, 1, !dbg !111
  store i32 %inc5, i32* %i, align 4, !dbg !111
  br label %for.cond, !dbg !112, !llvm.loop !113

for.end:                                          ; preds = %for.cond
  %41 = load i32, i32* @x.1
  %42 = load i32, i32* @y.2
  %43 = sub i32 %41, 1
  %44 = mul i32 %41, %43
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %42, 10
  %48 = or i1 %46, %47
  br i1 %48, label %originalBB11, label %originalBB11alteredBB

originalBB11:                                     ; preds = %for.end, %originalBB11alteredBB
  %49 = load i32, i32* %count, align 4, !dbg !115
  store i32 %49, i32* @result, align 4, !dbg !116
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !117
  store i32 0, i32* %retval, align 4, !dbg !118
  %50 = load i32, i32* @x.1
  %51 = load i32, i32* @y.2
  %52 = sub i32 %50, 1
  %53 = mul i32 %50, %52
  %54 = urem i32 %53, 2
  %55 = icmp eq i32 %54, 0
  %56 = icmp slt i32 %51, 10
  %57 = or i1 %55, %56
  br i1 %57, label %originalBBpart213, label %originalBB11alteredBB

originalBBpart213:                                ; preds = %originalBB11
  br label %return, !dbg !118

return:                                           ; preds = %originalBBpart213, %if.then
  %58 = load i32, i32* %retval, align 4, !dbg !119
  ret i32 %58, !dbg !119

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  store i32 0, i32* %count, align 4, !dbg !87
  call void @llvm.dbg.declare(metadata !4, metadata !120, metadata !DIExpression()), !dbg !90
  store i32 1, i32* %i, align 4, !dbg !90
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %if.end4
  br label %originalBB7

originalBB11alteredBB:                            ; preds = %originalBB11, %for.end
  %59 = load i32, i32* %count, align 4, !dbg !115
  store i32 %59, i32* @result, align 4, !dbg !116
  %call6alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !117
  store i32 0, i32* %retval, align 4, !dbg !118
  br label %originalBB11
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/repeated_digits.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/repeated_digits.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "has_repeated_digits", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 29, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 23, column: 9, scope: !12)
!21 = !DILocation(line: 24, column: 14, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 16)
!23 = !DILocation(line: 24, column: 13, scope: !22)
!24 = !DILocation(line: 24, column: 11, scope: !22)
!25 = !DILocation(line: 25, column: 5, scope: !22)
!26 = !DILocalVariable(name: "seen", scope: !12, file: !6, line: 26, type: !27)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 320, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 10)
!30 = !DILocation(line: 26, column: 9, scope: !12)
!31 = !DILocalVariable(name: "i", scope: !32, file: !6, line: 27, type: !7)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 5)
!33 = !DILocation(line: 27, column: 14, scope: !32)
!34 = !DILocation(line: 27, column: 10, scope: !32)
!35 = !DILocation(line: 27, column: 21, scope: !36)
!36 = distinct !DILexicalBlock(scope: !32, file: !6, line: 27, column: 5)
!37 = !DILocation(line: 27, column: 23, scope: !36)
!38 = !DILocation(line: 27, column: 5, scope: !32)
!39 = !DILocation(line: 28, column: 14, scope: !40)
!40 = distinct !DILexicalBlock(scope: !36, file: !6, line: 27, column: 34)
!41 = !DILocation(line: 28, column: 9, scope: !40)
!42 = !DILocation(line: 28, column: 17, scope: !40)
!43 = !DILocation(line: 29, column: 5, scope: !40)
!44 = !DILocation(line: 27, column: 30, scope: !36)
!45 = !DILocation(line: 27, column: 5, scope: !36)
!46 = distinct !{!46, !38, !47}
!47 = !DILocation(line: 29, column: 5, scope: !32)
!48 = !DILocation(line: 30, column: 5, scope: !12)
!49 = !DILocation(line: 30, column: 12, scope: !12)
!50 = !DILocation(line: 30, column: 14, scope: !12)
!51 = !DILocalVariable(name: "digit", scope: !52, file: !6, line: 31, type: !7)
!52 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 19)
!53 = !DILocation(line: 31, column: 13, scope: !52)
!54 = !DILocation(line: 31, column: 21, scope: !52)
!55 = !DILocation(line: 31, column: 23, scope: !52)
!56 = !DILocation(line: 32, column: 18, scope: !57)
!57 = distinct !DILexicalBlock(scope: !52, file: !6, line: 32, column: 13)
!58 = !DILocation(line: 32, column: 13, scope: !57)
!59 = !DILocation(line: 32, column: 13, scope: !52)
!60 = !DILocation(line: 33, column: 13, scope: !61)
!61 = distinct !DILexicalBlock(scope: !57, file: !6, line: 32, column: 26)
!62 = !DILocation(line: 35, column: 14, scope: !52)
!63 = !DILocation(line: 35, column: 9, scope: !52)
!64 = !DILocation(line: 35, column: 21, scope: !52)
!65 = !DILocation(line: 36, column: 11, scope: !52)
!66 = distinct !{!66, !48, !67}
!67 = !DILocation(line: 37, column: 5, scope: !12)
!68 = !DILocation(line: 38, column: 5, scope: !12)
!69 = !DILocation(line: 39, column: 1, scope: !12)
!70 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !71, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!71 = !DISubroutineType(types: !72)
!72 = !{!7, !7, !73}
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!74 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 64)
!75 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!76 = !DILocalVariable(name: "argc", arg: 1, scope: !70, file: !6, line: 41, type: !7)
!77 = !DILocation(line: 41, column: 14, scope: !70)
!78 = !DILocalVariable(name: "argv", arg: 2, scope: !70, file: !6, line: 41, type: !73)
!79 = !DILocation(line: 41, column: 26, scope: !70)
!80 = !DILocation(line: 42, column: 9, scope: !81)
!81 = distinct !DILexicalBlock(scope: !70, file: !6, line: 42, column: 9)
!82 = !DILocation(line: 42, column: 14, scope: !81)
!83 = !DILocation(line: 42, column: 9, scope: !70)
!84 = !DILocation(line: 43, column: 9, scope: !85)
!85 = distinct !DILexicalBlock(scope: !81, file: !6, line: 42, column: 20)
!86 = !DILocalVariable(name: "count", scope: !70, file: !6, line: 46, type: !7)
!87 = !DILocation(line: 46, column: 9, scope: !70)
!88 = !DILocalVariable(name: "i", scope: !89, file: !6, line: 48, type: !7)
!89 = distinct !DILexicalBlock(scope: !70, file: !6, line: 48, column: 5)
!90 = !DILocation(line: 48, column: 14, scope: !89)
!91 = !DILocation(line: 48, column: 10, scope: !89)
!92 = !DILocation(line: 48, column: 21, scope: !93)
!93 = distinct !DILexicalBlock(scope: !89, file: !6, line: 48, column: 5)
!94 = !DILocation(line: 48, column: 25, scope: !93)
!95 = !DILocation(line: 48, column: 23, scope: !93)
!96 = !DILocation(line: 48, column: 5, scope: !89)
!97 = !DILocalVariable(name: "value", scope: !98, file: !6, line: 49, type: !7)
!98 = distinct !DILexicalBlock(scope: !93, file: !6, line: 48, column: 36)
!99 = !DILocation(line: 49, column: 13, scope: !98)
!100 = !DILocation(line: 49, column: 26, scope: !98)
!101 = !DILocation(line: 49, column: 31, scope: !98)
!102 = !DILocation(line: 49, column: 21, scope: !98)
!103 = !DILocation(line: 50, column: 33, scope: !104)
!104 = distinct !DILexicalBlock(scope: !98, file: !6, line: 50, column: 13)
!105 = !DILocation(line: 50, column: 13, scope: !104)
!106 = !DILocation(line: 50, column: 13, scope: !98)
!107 = !DILocation(line: 51, column: 18, scope: !108)
!108 = distinct !DILexicalBlock(scope: !104, file: !6, line: 50, column: 41)
!109 = !DILocation(line: 52, column: 9, scope: !108)
!110 = !DILocation(line: 53, column: 5, scope: !98)
!111 = !DILocation(line: 48, column: 31, scope: !93)
!112 = !DILocation(line: 48, column: 5, scope: !93)
!113 = distinct !{!113, !96, !114}
!114 = !DILocation(line: 53, column: 5, scope: !89)
!115 = !DILocation(line: 56, column: 14, scope: !70)
!116 = !DILocation(line: 56, column: 12, scope: !70)
!117 = !DILocation(line: 58, column: 5, scope: !70)
!118 = !DILocation(line: 60, column: 5, scope: !70)
!119 = !DILocation(line: 61, column: 1, scope: !70)
!120 = !DILocalVariable(name: "i", scope: !121, file: !6, line: 48, type: !7)
!121 = distinct !DILexicalBlock(scope: !122, file: !6, line: 48, column: 5)
!122 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !71, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !123, retainedNodes: !4)
!123 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !124, splitDebugInlining: false, nameTableKind: None)
!124 = !{!125}
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(name: "result", scope: !123, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)

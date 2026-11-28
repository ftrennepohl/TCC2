; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/even_digit_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/even_digit_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digit_sum_is_even(i32 %n) #0 !dbg !12 {
entry:
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, 1
  %3 = mul i32 %0, %2
  %4 = urem i32 %3, 2
  %5 = icmp eq i32 %4, 0
  %6 = icmp slt i32 %1, 10
  %7 = or i1 %5, %6
  br i1 %7, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %entry, %originalBBalteredBB
  %n.addr = alloca i32, align 4
  %sum = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %8 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp slt i32 %8, 0, !dbg !19
  %9 = load i32, i32* @x
  %10 = load i32, i32* @y
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

if.then:                                          ; preds = %originalBBpart2
  %17 = load i32, i32* %n.addr, align 4, !dbg !21
  %sub = sub nsw i32 0, %17, !dbg !23
  store i32 %sub, i32* %n.addr, align 4, !dbg !24
  br label %if.end, !dbg !25

if.end:                                           ; preds = %if.then, %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !26, metadata !DIExpression()), !dbg !27
  %18 = load i32, i32* @x
  %19 = load i32, i32* @y
  %20 = sub i32 %18, 1
  %21 = mul i32 %18, %20
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %19, 10
  %25 = or i1 %23, %24
  br i1 %25, label %originalBB4, label %originalBB4alteredBB

originalBB4:                                      ; preds = %if.end, %originalBB4alteredBB
  store i32 0, i32* %sum, align 4, !dbg !27
  %26 = load i32, i32* @x
  %27 = load i32, i32* @y
  %28 = sub i32 %26, 1
  %29 = mul i32 %26, %28
  %30 = urem i32 %29, 2
  %31 = icmp eq i32 %30, 0
  %32 = icmp slt i32 %27, 10
  %33 = or i1 %31, %32
  br i1 %33, label %originalBBpart26, label %originalBB4alteredBB

originalBBpart26:                                 ; preds = %originalBB4
  br label %while.cond, !dbg !28

while.cond:                                       ; preds = %originalBBpart227, %originalBBpart26
  %34 = load i32, i32* %n.addr, align 4, !dbg !29
  %cmp1 = icmp sgt i32 %34, 0, !dbg !30
  br i1 %cmp1, label %while.body, label %while.end, !dbg !28

while.body:                                       ; preds = %while.cond
  %35 = load i32, i32* @x
  %36 = load i32, i32* @y
  %37 = sub i32 %35, 1
  %38 = mul i32 %35, %37
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %36, 10
  %42 = or i1 %40, %41
  br i1 %42, label %originalBB8, label %originalBB8alteredBB

originalBB8:                                      ; preds = %while.body, %originalBB8alteredBB
  %43 = load i32, i32* %n.addr, align 4, !dbg !31
  %rem = srem i32 %43, 10, !dbg !33
  %44 = load i32, i32* %sum, align 4, !dbg !34
  %add = add nsw i32 %44, %rem, !dbg !34
  store i32 %add, i32* %sum, align 4, !dbg !34
  %45 = load i32, i32* %n.addr, align 4, !dbg !35
  %div = sdiv i32 %45, 10, !dbg !35
  store i32 %div, i32* %n.addr, align 4, !dbg !35
  %46 = load i32, i32* @x
  %47 = load i32, i32* @y
  %48 = sub i32 %46, 1
  %49 = mul i32 %46, %48
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %47, 10
  %53 = or i1 %51, %52
  br i1 %53, label %originalBBpart227, label %originalBB8alteredBB

originalBBpart227:                                ; preds = %originalBB8
  br label %while.cond, !dbg !28, !llvm.loop !36

while.end:                                        ; preds = %while.cond
  %54 = load i32, i32* %sum, align 4, !dbg !38
  %rem2 = srem i32 %54, 2, !dbg !39
  %cmp3 = icmp eq i32 %rem2, 0, !dbg !40
  %conv = zext i1 %cmp3 to i32, !dbg !40
  ret i32 %conv, !dbg !41

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %n.addralteredBB = alloca i32, align 4
  %sumalteredBB = alloca i32, align 4
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !42, metadata !DIExpression()), !dbg !16
  %55 = load i32, i32* %n.addralteredBB, align 4, !dbg !17
  %cmpalteredBB = icmp slt i32 %55, 0, !dbg !19
  br label %originalBB

originalBB4alteredBB:                             ; preds = %originalBB4, %if.end
  store i32 0, i32* %sum, align 4, !dbg !27
  br label %originalBB4

originalBB8alteredBB:                             ; preds = %originalBB8, %while.body
  %56 = load i32, i32* %n.addr, align 4, !dbg !31
  %_ = sub i32 0, %56
  %gen = add i32 %_, 10
  %_9 = sub i32 0, %56
  %gen10 = add i32 %_9, 10
  %remalteredBB = srem i32 %56, 10, !dbg !33
  %57 = load i32, i32* %sum, align 4, !dbg !34
  %_11 = sub i32 %57, %remalteredBB
  %gen12 = mul i32 %_11, %remalteredBB
  %_13 = sub i32 0, %57
  %gen14 = add i32 %_13, %remalteredBB
  %addalteredBB = add nsw i32 %57, %remalteredBB, !dbg !34
  store i32 %addalteredBB, i32* %sum, align 4, !dbg !34
  %58 = load i32, i32* %n.addr, align 4, !dbg !35
  %_15 = sub i32 %58, 10
  %gen16 = mul i32 %_15, 10
  %_17 = sub i32 0, %58
  %gen18 = add i32 %_17, 10
  %_19 = shl i32 %58, 10
  %_20 = shl i32 %58, 10
  %_21 = shl i32 %58, 10
  %_22 = sub i32 0, %58
  %gen23 = add i32 %_22, 10
  %_24 = sub i32 %58, 10
  %gen25 = mul i32 %_24, 10
  %divalteredBB = sdiv i32 %58, 10, !dbg !35
  store i32 %divalteredBB, i32* %n.addr, align 4, !dbg !35
  br label %originalBB8
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !48 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !54, metadata !DIExpression()), !dbg !55
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !56, metadata !DIExpression()), !dbg !57
  %0 = load i32, i32* %argc.addr, align 4, !dbg !58
  %cmp = icmp sle i32 %0, 1, !dbg !60
  br i1 %cmp, label %if.then, label %if.end, !dbg !61

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !62
  br label %return, !dbg !62

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !64, metadata !DIExpression()), !dbg !65
  store i32 0, i32* %count, align 4, !dbg !65
  call void @llvm.dbg.declare(metadata i32* %i, metadata !66, metadata !DIExpression()), !dbg !68
  store i32 1, i32* %i, align 4, !dbg !68
  br label %for.cond, !dbg !69

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !70
  %2 = load i32, i32* %argc.addr, align 4, !dbg !72
  %cmp1 = icmp slt i32 %1, %2, !dbg !73
  br i1 %cmp1, label %for.body, label %for.end, !dbg !74

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !75, metadata !DIExpression()), !dbg !77
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !78
  %4 = load i32, i32* %i, align 4, !dbg !79
  %idxprom = sext i32 %4 to i64, !dbg !78
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !78
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !78
  %call = call i32 @atoi(i8* %5), !dbg !80
  store i32 %call, i32* %value, align 4, !dbg !77
  %6 = load i32, i32* %value, align 4, !dbg !81
  %call2 = call i32 @digit_sum_is_even(i32 %6), !dbg !83
  %tobool = icmp ne i32 %call2, 0, !dbg !83
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !84

if.then3:                                         ; preds = %for.body
  %7 = load i32, i32* %count, align 4, !dbg !85
  %inc = add nsw i32 %7, 1, !dbg !85
  store i32 %inc, i32* %count, align 4, !dbg !85
  br label %if.end4, !dbg !87

if.end4:                                          ; preds = %if.then3, %for.body
  %8 = load i32, i32* @x.1
  %9 = load i32, i32* @y.2
  %10 = sub i32 %8, 1
  %11 = mul i32 %8, %10
  %12 = urem i32 %11, 2
  %13 = icmp eq i32 %12, 0
  %14 = icmp slt i32 %9, 10
  %15 = or i1 %13, %14
  br i1 %15, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end4, %originalBBalteredBB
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
  br label %for.inc, !dbg !88

for.inc:                                          ; preds = %originalBBpart2
  %24 = load i32, i32* %i, align 4, !dbg !89
  %inc5 = add nsw i32 %24, 1, !dbg !89
  store i32 %inc5, i32* %i, align 4, !dbg !89
  br label %for.cond, !dbg !90, !llvm.loop !91

for.end:                                          ; preds = %for.cond
  %25 = load i32, i32* @x.1
  %26 = load i32, i32* @y.2
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %for.end, %originalBB7alteredBB
  %33 = load i32, i32* %count, align 4, !dbg !93
  store i32 %33, i32* @result, align 4, !dbg !94
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !95
  store i32 0, i32* %retval, align 4, !dbg !96
  %34 = load i32, i32* @x.1
  %35 = load i32, i32* @y.2
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart29, label %originalBB7alteredBB

originalBBpart29:                                 ; preds = %originalBB7
  br label %return, !dbg !96

return:                                           ; preds = %originalBBpart29, %if.then
  %42 = load i32, i32* %retval, align 4, !dbg !97
  ret i32 %42, !dbg !97

originalBBalteredBB:                              ; preds = %originalBB, %if.end4
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %for.end
  %43 = load i32, i32* %count, align 4, !dbg !93
  store i32 %43, i32* @result, align 4, !dbg !94
  %call6alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !95
  store i32 0, i32* %retval, align 4, !dbg !96
  br label %originalBB7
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/even_digit_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/even_digit_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "digit_sum_is_even", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 27, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 23, column: 9, scope: !12)
!21 = !DILocation(line: 24, column: 14, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 16)
!23 = !DILocation(line: 24, column: 13, scope: !22)
!24 = !DILocation(line: 24, column: 11, scope: !22)
!25 = !DILocation(line: 25, column: 5, scope: !22)
!26 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 26, type: !7)
!27 = !DILocation(line: 26, column: 9, scope: !12)
!28 = !DILocation(line: 27, column: 5, scope: !12)
!29 = !DILocation(line: 27, column: 12, scope: !12)
!30 = !DILocation(line: 27, column: 14, scope: !12)
!31 = !DILocation(line: 28, column: 16, scope: !32)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 19)
!33 = !DILocation(line: 28, column: 18, scope: !32)
!34 = !DILocation(line: 28, column: 13, scope: !32)
!35 = !DILocation(line: 29, column: 11, scope: !32)
!36 = distinct !{!36, !28, !37}
!37 = !DILocation(line: 30, column: 5, scope: !12)
!38 = !DILocation(line: 31, column: 13, scope: !12)
!39 = !DILocation(line: 31, column: 17, scope: !12)
!40 = !DILocation(line: 31, column: 21, scope: !12)
!41 = !DILocation(line: 31, column: 5, scope: !12)
!42 = !DILocalVariable(name: "n", arg: 1, scope: !43, file: !6, line: 22, type: !7)
!43 = distinct !DISubprogram(name: "digit_sum_is_even", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !44, retainedNodes: !4)
!44 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !45, splitDebugInlining: false, nameTableKind: None)
!45 = !{!46}
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(name: "result", scope: !44, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!48 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 34, type: !49, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!49 = !DISubroutineType(types: !50)
!50 = !{!7, !7, !51}
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!53 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!54 = !DILocalVariable(name: "argc", arg: 1, scope: !48, file: !6, line: 34, type: !7)
!55 = !DILocation(line: 34, column: 14, scope: !48)
!56 = !DILocalVariable(name: "argv", arg: 2, scope: !48, file: !6, line: 34, type: !51)
!57 = !DILocation(line: 34, column: 26, scope: !48)
!58 = !DILocation(line: 35, column: 9, scope: !59)
!59 = distinct !DILexicalBlock(scope: !48, file: !6, line: 35, column: 9)
!60 = !DILocation(line: 35, column: 14, scope: !59)
!61 = !DILocation(line: 35, column: 9, scope: !48)
!62 = !DILocation(line: 36, column: 9, scope: !63)
!63 = distinct !DILexicalBlock(scope: !59, file: !6, line: 35, column: 20)
!64 = !DILocalVariable(name: "count", scope: !48, file: !6, line: 39, type: !7)
!65 = !DILocation(line: 39, column: 9, scope: !48)
!66 = !DILocalVariable(name: "i", scope: !67, file: !6, line: 41, type: !7)
!67 = distinct !DILexicalBlock(scope: !48, file: !6, line: 41, column: 5)
!68 = !DILocation(line: 41, column: 14, scope: !67)
!69 = !DILocation(line: 41, column: 10, scope: !67)
!70 = !DILocation(line: 41, column: 21, scope: !71)
!71 = distinct !DILexicalBlock(scope: !67, file: !6, line: 41, column: 5)
!72 = !DILocation(line: 41, column: 25, scope: !71)
!73 = !DILocation(line: 41, column: 23, scope: !71)
!74 = !DILocation(line: 41, column: 5, scope: !67)
!75 = !DILocalVariable(name: "value", scope: !76, file: !6, line: 42, type: !7)
!76 = distinct !DILexicalBlock(scope: !71, file: !6, line: 41, column: 36)
!77 = !DILocation(line: 42, column: 13, scope: !76)
!78 = !DILocation(line: 42, column: 26, scope: !76)
!79 = !DILocation(line: 42, column: 31, scope: !76)
!80 = !DILocation(line: 42, column: 21, scope: !76)
!81 = !DILocation(line: 43, column: 31, scope: !82)
!82 = distinct !DILexicalBlock(scope: !76, file: !6, line: 43, column: 13)
!83 = !DILocation(line: 43, column: 13, scope: !82)
!84 = !DILocation(line: 43, column: 13, scope: !76)
!85 = !DILocation(line: 44, column: 18, scope: !86)
!86 = distinct !DILexicalBlock(scope: !82, file: !6, line: 43, column: 39)
!87 = !DILocation(line: 45, column: 9, scope: !86)
!88 = !DILocation(line: 46, column: 5, scope: !76)
!89 = !DILocation(line: 41, column: 31, scope: !71)
!90 = !DILocation(line: 41, column: 5, scope: !71)
!91 = distinct !{!91, !74, !92}
!92 = !DILocation(line: 46, column: 5, scope: !67)
!93 = !DILocation(line: 49, column: 14, scope: !48)
!94 = !DILocation(line: 49, column: 12, scope: !48)
!95 = !DILocation(line: 51, column: 5, scope: !48)
!96 = !DILocation(line: 53, column: 5, scope: !48)
!97 = !DILocation(line: 54, column: 1, scope: !48)

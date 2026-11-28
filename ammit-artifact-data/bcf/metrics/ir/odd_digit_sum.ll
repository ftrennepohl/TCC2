; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/odd_digit_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/odd_digit_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digit_sum_is_odd(i32 %n) #0 !dbg !12 {
entry:
  %n.addr = alloca i32, align 4
  %sum = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !26, metadata !DIExpression()), !dbg !27
  store i32 0, i32* %sum, align 4, !dbg !27
  br label %while.cond, !dbg !28

while.cond:                                       ; preds = %originalBBpart228, %if.end
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, 1
  %5 = mul i32 %2, %4
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  %8 = icmp slt i32 %3, 10
  %9 = or i1 %7, %8
  br i1 %9, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %while.cond, %originalBBalteredBB
  %10 = load i32, i32* %n.addr, align 4, !dbg !29
  %cmp1 = icmp sgt i32 %10, 0, !dbg !30
  %11 = load i32, i32* @x
  %12 = load i32, i32* @y
  %13 = sub i32 %11, 1
  %14 = mul i32 %11, %13
  %15 = urem i32 %14, 2
  %16 = icmp eq i32 %15, 0
  %17 = icmp slt i32 %12, 10
  %18 = or i1 %16, %17
  br i1 %18, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp1, label %while.body, label %while.end, !dbg !28

while.body:                                       ; preds = %originalBBpart2
  %19 = load i32, i32* @x
  %20 = load i32, i32* @y
  %21 = sub i32 %19, 1
  %22 = mul i32 %19, %21
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %20, 10
  %26 = or i1 %24, %25
  br i1 %26, label %originalBB4, label %originalBB4alteredBB

originalBB4:                                      ; preds = %while.body, %originalBB4alteredBB
  %27 = load i32, i32* %n.addr, align 4, !dbg !31
  %rem = srem i32 %27, 10, !dbg !33
  %28 = load i32, i32* %sum, align 4, !dbg !34
  %add = add nsw i32 %28, %rem, !dbg !34
  store i32 %add, i32* %sum, align 4, !dbg !34
  %29 = load i32, i32* %n.addr, align 4, !dbg !35
  %div = sdiv i32 %29, 10, !dbg !35
  store i32 %div, i32* %n.addr, align 4, !dbg !35
  %30 = load i32, i32* @x
  %31 = load i32, i32* @y
  %32 = sub i32 %30, 1
  %33 = mul i32 %30, %32
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %31, 10
  %37 = or i1 %35, %36
  br i1 %37, label %originalBBpart228, label %originalBB4alteredBB

originalBBpart228:                                ; preds = %originalBB4
  br label %while.cond, !dbg !28, !llvm.loop !36

while.end:                                        ; preds = %originalBBpart2
  %38 = load i32, i32* %sum, align 4, !dbg !38
  %rem2 = srem i32 %38, 2, !dbg !39
  %cmp3 = icmp eq i32 %rem2, 1, !dbg !40
  %conv = zext i1 %cmp3 to i32, !dbg !40
  ret i32 %conv, !dbg !41

originalBBalteredBB:                              ; preds = %originalBB, %while.cond
  %39 = load i32, i32* %n.addr, align 4, !dbg !29
  %cmp1alteredBB = icmp sgt i32 %39, 0, !dbg !30
  br label %originalBB

originalBB4alteredBB:                             ; preds = %originalBB4, %while.body
  %40 = load i32, i32* %n.addr, align 4, !dbg !31
  %_ = sub i32 %40, 10
  %gen = mul i32 %_, 10
  %_5 = sub i32 0, %40
  %gen6 = add i32 %_5, 10
  %_7 = sub i32 %40, 10
  %gen8 = mul i32 %_7, 10
  %_9 = shl i32 %40, 10
  %_10 = sub i32 %40, 10
  %gen11 = mul i32 %_10, 10
  %_12 = shl i32 %40, 10
  %_13 = shl i32 %40, 10
  %remalteredBB = srem i32 %40, 10, !dbg !33
  %41 = load i32, i32* %sum, align 4, !dbg !34
  %_14 = sub i32 0, %41
  %gen15 = add i32 %_14, %remalteredBB
  %_16 = sub i32 %41, %remalteredBB
  %gen17 = mul i32 %_16, %remalteredBB
  %_18 = shl i32 %41, %remalteredBB
  %addalteredBB = add nsw i32 %41, %remalteredBB, !dbg !34
  store i32 %addalteredBB, i32* %sum, align 4, !dbg !34
  %42 = load i32, i32* %n.addr, align 4, !dbg !35
  %_19 = sub i32 %42, 10
  %gen20 = mul i32 %_19, 10
  %_21 = sub i32 %42, 10
  %gen22 = mul i32 %_21, 10
  %_23 = sub i32 0, %42
  %gen24 = add i32 %_23, 10
  %_25 = sub i32 %42, 10
  %gen26 = mul i32 %_25, 10
  %divalteredBB = sdiv i32 %42, 10, !dbg !35
  store i32 %divalteredBB, i32* %n.addr, align 4, !dbg !35
  br label %originalBB4
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !42 {
entry:
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = sub i32 %0, 1
  %3 = mul i32 %0, %2
  %4 = urem i32 %3, 2
  %5 = icmp eq i32 %4, 0
  %6 = icmp slt i32 %1, 10
  %7 = or i1 %5, %6
  br i1 %7, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %entry, %originalBBalteredBB
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !48, metadata !DIExpression()), !dbg !49
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !50, metadata !DIExpression()), !dbg !51
  %8 = load i32, i32* %argc.addr, align 4, !dbg !52
  %cmp = icmp sle i32 %8, 1, !dbg !54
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !55

if.then:                                          ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !56
  br label %return, !dbg !56

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %count, metadata !58, metadata !DIExpression()), !dbg !59
  store i32 0, i32* %count, align 4, !dbg !59
  call void @llvm.dbg.declare(metadata i32* %i, metadata !60, metadata !DIExpression()), !dbg !62
  store i32 1, i32* %i, align 4, !dbg !62
  br label %for.cond, !dbg !63

for.cond:                                         ; preds = %for.inc, %if.end
  %17 = load i32, i32* %i, align 4, !dbg !64
  %18 = load i32, i32* %argc.addr, align 4, !dbg !66
  %cmp1 = icmp slt i32 %17, %18, !dbg !67
  br i1 %cmp1, label %for.body, label %for.end, !dbg !68

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !69, metadata !DIExpression()), !dbg !71
  %19 = load i8**, i8*** %argv.addr, align 8, !dbg !72
  %20 = load i32, i32* %i, align 4, !dbg !73
  %idxprom = sext i32 %20 to i64, !dbg !72
  %arrayidx = getelementptr inbounds i8*, i8** %19, i64 %idxprom, !dbg !72
  %21 = load i8*, i8** %arrayidx, align 8, !dbg !72
  %call = call i32 @atoi(i8* %21), !dbg !74
  store i32 %call, i32* %value, align 4, !dbg !71
  %22 = load i32, i32* %value, align 4, !dbg !75
  %call2 = call i32 @digit_sum_is_odd(i32 %22), !dbg !77
  %tobool = icmp ne i32 %call2, 0, !dbg !77
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !78

if.then3:                                         ; preds = %for.body
  %23 = load i32, i32* @x.1
  %24 = load i32, i32* @y.2
  %25 = sub i32 %23, 1
  %26 = mul i32 %23, %25
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %24, 10
  %30 = or i1 %28, %29
  br i1 %30, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %if.then3, %originalBB7alteredBB
  %31 = load i32, i32* %count, align 4, !dbg !79
  %inc = add nsw i32 %31, 1, !dbg !79
  store i32 %inc, i32* %count, align 4, !dbg !79
  %32 = load i32, i32* @x.1
  %33 = load i32, i32* @y.2
  %34 = sub i32 %32, 1
  %35 = mul i32 %32, %34
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %33, 10
  %39 = or i1 %37, %38
  br i1 %39, label %originalBBpart213, label %originalBB7alteredBB

originalBBpart213:                                ; preds = %originalBB7
  br label %if.end4, !dbg !81

if.end4:                                          ; preds = %originalBBpart213, %for.body
  br label %for.inc, !dbg !82

for.inc:                                          ; preds = %if.end4
  %40 = load i32, i32* %i, align 4, !dbg !83
  %inc5 = add nsw i32 %40, 1, !dbg !83
  store i32 %inc5, i32* %i, align 4, !dbg !83
  br label %for.cond, !dbg !84, !llvm.loop !85

for.end:                                          ; preds = %for.cond
  %41 = load i32, i32* %count, align 4, !dbg !87
  store i32 %41, i32* @result, align 4, !dbg !88
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !89
  store i32 0, i32* %retval, align 4, !dbg !90
  br label %return, !dbg !90

return:                                           ; preds = %for.end, %if.then
  %42 = load i32, i32* @x.1
  %43 = load i32, i32* @y.2
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBB15, label %originalBB15alteredBB

originalBB15:                                     ; preds = %return, %originalBB15alteredBB
  %50 = load i32, i32* %retval, align 4, !dbg !91
  %51 = load i32, i32* @x.1
  %52 = load i32, i32* @y.2
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart217, label %originalBB15alteredBB

originalBBpart217:                                ; preds = %originalBB15
  ret i32 %50, !dbg !91

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !92, metadata !DIExpression()), !dbg !49
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !98, metadata !DIExpression()), !dbg !51
  %59 = load i32, i32* %argc.addralteredBB, align 4, !dbg !52
  %cmpalteredBB = icmp sle i32 %59, 1, !dbg !54
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %if.then3
  %60 = load i32, i32* %count, align 4, !dbg !79
  %_ = shl i32 %60, 1
  %_8 = shl i32 %60, 1
  %_9 = sub i32 0, %60
  %gen = add i32 %_9, 1
  %_10 = sub i32 %60, 1
  %gen11 = mul i32 %_10, 1
  %incalteredBB = add nsw i32 %60, 1, !dbg !79
  store i32 %incalteredBB, i32* %count, align 4, !dbg !79
  br label %originalBB7

originalBB15alteredBB:                            ; preds = %originalBB15, %return
  %61 = load i32, i32* %retval, align 4, !dbg !91
  br label %originalBB15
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/odd_digit_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/odd_digit_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "digit_sum_is_odd", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 26, scope: !12)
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
!42 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 34, type: !43, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!43 = !DISubroutineType(types: !44)
!44 = !{!7, !7, !45}
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!47 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!48 = !DILocalVariable(name: "argc", arg: 1, scope: !42, file: !6, line: 34, type: !7)
!49 = !DILocation(line: 34, column: 14, scope: !42)
!50 = !DILocalVariable(name: "argv", arg: 2, scope: !42, file: !6, line: 34, type: !45)
!51 = !DILocation(line: 34, column: 26, scope: !42)
!52 = !DILocation(line: 35, column: 9, scope: !53)
!53 = distinct !DILexicalBlock(scope: !42, file: !6, line: 35, column: 9)
!54 = !DILocation(line: 35, column: 14, scope: !53)
!55 = !DILocation(line: 35, column: 9, scope: !42)
!56 = !DILocation(line: 36, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !53, file: !6, line: 35, column: 20)
!58 = !DILocalVariable(name: "count", scope: !42, file: !6, line: 39, type: !7)
!59 = !DILocation(line: 39, column: 9, scope: !42)
!60 = !DILocalVariable(name: "i", scope: !61, file: !6, line: 41, type: !7)
!61 = distinct !DILexicalBlock(scope: !42, file: !6, line: 41, column: 5)
!62 = !DILocation(line: 41, column: 14, scope: !61)
!63 = !DILocation(line: 41, column: 10, scope: !61)
!64 = !DILocation(line: 41, column: 21, scope: !65)
!65 = distinct !DILexicalBlock(scope: !61, file: !6, line: 41, column: 5)
!66 = !DILocation(line: 41, column: 25, scope: !65)
!67 = !DILocation(line: 41, column: 23, scope: !65)
!68 = !DILocation(line: 41, column: 5, scope: !61)
!69 = !DILocalVariable(name: "value", scope: !70, file: !6, line: 42, type: !7)
!70 = distinct !DILexicalBlock(scope: !65, file: !6, line: 41, column: 36)
!71 = !DILocation(line: 42, column: 13, scope: !70)
!72 = !DILocation(line: 42, column: 26, scope: !70)
!73 = !DILocation(line: 42, column: 31, scope: !70)
!74 = !DILocation(line: 42, column: 21, scope: !70)
!75 = !DILocation(line: 43, column: 30, scope: !76)
!76 = distinct !DILexicalBlock(scope: !70, file: !6, line: 43, column: 13)
!77 = !DILocation(line: 43, column: 13, scope: !76)
!78 = !DILocation(line: 43, column: 13, scope: !70)
!79 = !DILocation(line: 44, column: 18, scope: !80)
!80 = distinct !DILexicalBlock(scope: !76, file: !6, line: 43, column: 38)
!81 = !DILocation(line: 45, column: 9, scope: !80)
!82 = !DILocation(line: 46, column: 5, scope: !70)
!83 = !DILocation(line: 41, column: 31, scope: !65)
!84 = !DILocation(line: 41, column: 5, scope: !65)
!85 = distinct !{!85, !68, !86}
!86 = !DILocation(line: 46, column: 5, scope: !61)
!87 = !DILocation(line: 49, column: 14, scope: !42)
!88 = !DILocation(line: 49, column: 12, scope: !42)
!89 = !DILocation(line: 51, column: 5, scope: !42)
!90 = !DILocation(line: 53, column: 5, scope: !42)
!91 = !DILocation(line: 54, column: 1, scope: !42)
!92 = !DILocalVariable(name: "argc", arg: 1, scope: !93, file: !6, line: 34, type: !7)
!93 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 34, type: !43, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !94, retainedNodes: !4)
!94 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !95, splitDebugInlining: false, nameTableKind: None)
!95 = !{!96}
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(name: "result", scope: !94, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!98 = !DILocalVariable(name: "argv", arg: 2, scope: !93, file: !6, line: 34, type: !45)

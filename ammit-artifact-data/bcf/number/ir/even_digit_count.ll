; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/even_digit_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/even_digit_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digit_count(i32 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp eq i32 %0, 0, !dbg !19
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !21
  br label %return, !dbg !21

if.end:                                           ; preds = %entry
  %1 = load i32, i32* %n.addr, align 4, !dbg !23
  %cmp1 = icmp slt i32 %1, 0, !dbg !25
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !26

if.then2:                                         ; preds = %if.end
  %2 = load i32, i32* %n.addr, align 4, !dbg !27
  %sub = sub nsw i32 0, %2, !dbg !29
  store i32 %sub, i32* %n.addr, align 4, !dbg !30
  br label %if.end3, !dbg !31

if.end3:                                          ; preds = %if.then2, %if.end
  call void @llvm.dbg.declare(metadata i32* %count, metadata !32, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %count, align 4, !dbg !33
  br label %while.cond, !dbg !34

while.cond:                                       ; preds = %originalBBpart2, %if.end3
  %3 = load i32, i32* %n.addr, align 4, !dbg !35
  %cmp4 = icmp sgt i32 %3, 0, !dbg !36
  br i1 %cmp4, label %while.body, label %while.end, !dbg !34

while.body:                                       ; preds = %while.cond
  %4 = load i32, i32* @x
  %5 = load i32, i32* @y
  %6 = sub i32 %4, 1
  %7 = mul i32 %4, %6
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %5, 10
  %11 = or i1 %9, %10
  br i1 %11, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %while.body, %originalBBalteredBB
  %12 = load i32, i32* %n.addr, align 4, !dbg !37
  %div = sdiv i32 %12, 10, !dbg !39
  store i32 %div, i32* %n.addr, align 4, !dbg !40
  %13 = load i32, i32* %count, align 4, !dbg !41
  %inc = add nsw i32 %13, 1, !dbg !41
  store i32 %inc, i32* %count, align 4, !dbg !41
  %14 = load i32, i32* @x
  %15 = load i32, i32* @y
  %16 = sub i32 %14, 1
  %17 = mul i32 %14, %16
  %18 = urem i32 %17, 2
  %19 = icmp eq i32 %18, 0
  %20 = icmp slt i32 %15, 10
  %21 = or i1 %19, %20
  br i1 %21, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %while.cond, !dbg !34, !llvm.loop !42

while.end:                                        ; preds = %while.cond
  %22 = load i32, i32* %count, align 4, !dbg !44
  store i32 %22, i32* %retval, align 4, !dbg !45
  br label %return, !dbg !45

return:                                           ; preds = %while.end, %if.then
  %23 = load i32, i32* %retval, align 4, !dbg !46
  ret i32 %23, !dbg !46

originalBBalteredBB:                              ; preds = %originalBB, %while.body
  %24 = load i32, i32* %n.addr, align 4, !dbg !37
  %_ = shl i32 %24, 10
  %_5 = sub i32 %24, 10
  %gen = mul i32 %_5, 10
  %divalteredBB = sdiv i32 %24, 10, !dbg !39
  store i32 %divalteredBB, i32* %n.addr, align 4, !dbg !40
  %25 = load i32, i32* %count, align 4, !dbg !41
  %_6 = sub i32 0, %25
  %gen7 = add i32 %_6, 1
  %_8 = shl i32 %25, 1
  %_9 = sub i32 0, %25
  %gen10 = add i32 %_9, 1
  %_11 = sub i32 %25, 1
  %gen12 = mul i32 %_11, 1
  %_13 = sub i32 0, %25
  %gen14 = add i32 %_13, 1
  %incalteredBB = add nsw i32 %25, 1, !dbg !41
  store i32 %incalteredBB, i32* %count, align 4, !dbg !41
  br label %originalBB
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !47 {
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
  %even_digit_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %digits = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !53, metadata !DIExpression()), !dbg !54
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !55, metadata !DIExpression()), !dbg !56
  %8 = load i32, i32* %argc.addr, align 4, !dbg !57
  %cmp = icmp sle i32 %8, 1, !dbg !59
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !60

if.then:                                          ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !61
  br label %return, !dbg !61

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %even_digit_count, metadata !63, metadata !DIExpression()), !dbg !64
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB8, label %originalBB8alteredBB

originalBB8:                                      ; preds = %if.end, %originalBB8alteredBB
  store i32 0, i32* %even_digit_count, align 4, !dbg !64
  call void @llvm.dbg.declare(metadata i32* %i, metadata !65, metadata !DIExpression()), !dbg !67
  store i32 1, i32* %i, align 4, !dbg !67
  %25 = load i32, i32* @x.1
  %26 = load i32, i32* @y.2
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart210, label %originalBB8alteredBB

originalBBpart210:                                ; preds = %originalBB8
  br label %for.cond, !dbg !68

for.cond:                                         ; preds = %for.inc, %originalBBpart210
  %33 = load i32, i32* @x.1
  %34 = load i32, i32* @y.2
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %for.cond, %originalBB12alteredBB
  %41 = load i32, i32* %i, align 4, !dbg !69
  %42 = load i32, i32* %argc.addr, align 4, !dbg !71
  %cmp1 = icmp slt i32 %41, %42, !dbg !72
  %43 = load i32, i32* @x.1
  %44 = load i32, i32* @y.2
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBBpart214, label %originalBB12alteredBB

originalBBpart214:                                ; preds = %originalBB12
  br i1 %cmp1, label %for.body, label %for.end, !dbg !73

for.body:                                         ; preds = %originalBBpart214
  call void @llvm.dbg.declare(metadata i32* %value, metadata !74, metadata !DIExpression()), !dbg !76
  %51 = load i32, i32* @x.1
  %52 = load i32, i32* @y.2
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBB16, label %originalBB16alteredBB

originalBB16:                                     ; preds = %for.body, %originalBB16alteredBB
  %59 = load i8**, i8*** %argv.addr, align 8, !dbg !77
  %60 = load i32, i32* %i, align 4, !dbg !78
  %idxprom = sext i32 %60 to i64, !dbg !77
  %arrayidx = getelementptr inbounds i8*, i8** %59, i64 %idxprom, !dbg !77
  %61 = load i8*, i8** %arrayidx, align 8, !dbg !77
  %call = call i32 @atoi(i8* %61), !dbg !79
  store i32 %call, i32* %value, align 4, !dbg !76
  call void @llvm.dbg.declare(metadata i32* %digits, metadata !80, metadata !DIExpression()), !dbg !81
  %62 = load i32, i32* %value, align 4, !dbg !82
  %call2 = call i32 @digit_count(i32 %62), !dbg !83
  store i32 %call2, i32* %digits, align 4, !dbg !81
  %63 = load i32, i32* %digits, align 4, !dbg !84
  %rem = srem i32 %63, 2, !dbg !86
  %cmp3 = icmp eq i32 %rem, 0, !dbg !87
  %64 = load i32, i32* @x.1
  %65 = load i32, i32* @y.2
  %66 = sub i32 %64, 1
  %67 = mul i32 %64, %66
  %68 = urem i32 %67, 2
  %69 = icmp eq i32 %68, 0
  %70 = icmp slt i32 %65, 10
  %71 = or i1 %69, %70
  br i1 %71, label %originalBBpart227, label %originalBB16alteredBB

originalBBpart227:                                ; preds = %originalBB16
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !88

if.then4:                                         ; preds = %originalBBpart227
  %72 = load i32, i32* %even_digit_count, align 4, !dbg !89
  %inc = add nsw i32 %72, 1, !dbg !89
  store i32 %inc, i32* %even_digit_count, align 4, !dbg !89
  br label %if.end5, !dbg !91

if.end5:                                          ; preds = %if.then4, %originalBBpart227
  br label %for.inc, !dbg !92

for.inc:                                          ; preds = %if.end5
  %73 = load i32, i32* %i, align 4, !dbg !93
  %inc6 = add nsw i32 %73, 1, !dbg !93
  store i32 %inc6, i32* %i, align 4, !dbg !93
  br label %for.cond, !dbg !94, !llvm.loop !95

for.end:                                          ; preds = %originalBBpart214
  %74 = load i32, i32* @x.1
  %75 = load i32, i32* @y.2
  %76 = sub i32 %74, 1
  %77 = mul i32 %74, %76
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %75, 10
  %81 = or i1 %79, %80
  br i1 %81, label %originalBB29, label %originalBB29alteredBB

originalBB29:                                     ; preds = %for.end, %originalBB29alteredBB
  %82 = load i32, i32* %even_digit_count, align 4, !dbg !97
  store i32 %82, i32* @result, align 4, !dbg !98
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !99
  store i32 0, i32* %retval, align 4, !dbg !100
  %83 = load i32, i32* @x.1
  %84 = load i32, i32* @y.2
  %85 = sub i32 %83, 1
  %86 = mul i32 %83, %85
  %87 = urem i32 %86, 2
  %88 = icmp eq i32 %87, 0
  %89 = icmp slt i32 %84, 10
  %90 = or i1 %88, %89
  br i1 %90, label %originalBBpart231, label %originalBB29alteredBB

originalBBpart231:                                ; preds = %originalBB29
  br label %return, !dbg !100

return:                                           ; preds = %originalBBpart231, %if.then
  %91 = load i32, i32* %retval, align 4, !dbg !101
  ret i32 %91, !dbg !101

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %even_digit_countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  %digitsalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !102, metadata !DIExpression()), !dbg !54
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !108, metadata !DIExpression()), !dbg !56
  %92 = load i32, i32* %argc.addralteredBB, align 4, !dbg !57
  %cmpalteredBB = icmp sle i32 %92, 1, !dbg !59
  br label %originalBB

originalBB8alteredBB:                             ; preds = %originalBB8, %if.end
  store i32 0, i32* %even_digit_count, align 4, !dbg !64
  call void @llvm.dbg.declare(metadata !4, metadata !109, metadata !DIExpression()), !dbg !67
  store i32 1, i32* %i, align 4, !dbg !67
  br label %originalBB8

originalBB12alteredBB:                            ; preds = %originalBB12, %for.cond
  %93 = load i32, i32* %i, align 4, !dbg !69
  %94 = load i32, i32* %argc.addr, align 4, !dbg !71
  %cmp1alteredBB = icmp slt i32 %93, %94, !dbg !72
  br label %originalBB12

originalBB16alteredBB:                            ; preds = %originalBB16, %for.body
  %95 = load i8**, i8*** %argv.addr, align 8, !dbg !77
  %96 = load i32, i32* %i, align 4, !dbg !78
  %idxpromalteredBB = sext i32 %96 to i64, !dbg !77
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %95, i64 %idxpromalteredBB, !dbg !77
  %97 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !77
  %callalteredBB = call i32 @atoi(i8* %97), !dbg !79
  store i32 %callalteredBB, i32* %value, align 4, !dbg !76
  call void @llvm.dbg.declare(metadata !4, metadata !116, metadata !DIExpression()), !dbg !81
  %98 = load i32, i32* %value, align 4, !dbg !82
  %call2alteredBB = call i32 @digit_count(i32 %98), !dbg !83
  store i32 %call2alteredBB, i32* %digits, align 4, !dbg !81
  %99 = load i32, i32* %digits, align 4, !dbg !84
  %_ = shl i32 %99, 2
  %_17 = sub i32 0, %99
  %gen = add i32 %_17, 2
  %_18 = sub i32 %99, 2
  %gen19 = mul i32 %_18, 2
  %_20 = sub i32 %99, 2
  %gen21 = mul i32 %_20, 2
  %_22 = shl i32 %99, 2
  %_23 = shl i32 %99, 2
  %_24 = sub i32 0, %99
  %gen25 = add i32 %_24, 2
  %remalteredBB = srem i32 %99, 2, !dbg !86
  %cmp3alteredBB = icmp eq i32 %remalteredBB, 0, !dbg !87
  br label %originalBB16

originalBB29alteredBB:                            ; preds = %originalBB29, %for.end
  %100 = load i32, i32* %even_digit_count, align 4, !dbg !97
  store i32 %100, i32* @result, align 4, !dbg !98
  %call7alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !99
  store i32 0, i32* %retval, align 4, !dbg !100
  br label %originalBB29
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/even_digit_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/even_digit_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "digit_count", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 23, type: !7)
!16 = !DILocation(line: 23, column: 21, scope: !12)
!17 = !DILocation(line: 24, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 24, column: 9)
!19 = !DILocation(line: 24, column: 11, scope: !18)
!20 = !DILocation(line: 24, column: 9, scope: !12)
!21 = !DILocation(line: 25, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 24, column: 17)
!23 = !DILocation(line: 27, column: 9, scope: !24)
!24 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!25 = !DILocation(line: 27, column: 11, scope: !24)
!26 = !DILocation(line: 27, column: 9, scope: !12)
!27 = !DILocation(line: 28, column: 14, scope: !28)
!28 = distinct !DILexicalBlock(scope: !24, file: !6, line: 27, column: 16)
!29 = !DILocation(line: 28, column: 13, scope: !28)
!30 = !DILocation(line: 28, column: 11, scope: !28)
!31 = !DILocation(line: 29, column: 5, scope: !28)
!32 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 30, type: !7)
!33 = !DILocation(line: 30, column: 9, scope: !12)
!34 = !DILocation(line: 31, column: 5, scope: !12)
!35 = !DILocation(line: 31, column: 12, scope: !12)
!36 = !DILocation(line: 31, column: 14, scope: !12)
!37 = !DILocation(line: 32, column: 13, scope: !38)
!38 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 19)
!39 = !DILocation(line: 32, column: 15, scope: !38)
!40 = !DILocation(line: 32, column: 11, scope: !38)
!41 = !DILocation(line: 33, column: 14, scope: !38)
!42 = distinct !{!42, !34, !43}
!43 = !DILocation(line: 34, column: 5, scope: !12)
!44 = !DILocation(line: 35, column: 12, scope: !12)
!45 = !DILocation(line: 35, column: 5, scope: !12)
!46 = !DILocation(line: 36, column: 1, scope: !12)
!47 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 38, type: !48, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!48 = !DISubroutineType(types: !49)
!49 = !{!7, !7, !50}
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!52 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!53 = !DILocalVariable(name: "argc", arg: 1, scope: !47, file: !6, line: 38, type: !7)
!54 = !DILocation(line: 38, column: 14, scope: !47)
!55 = !DILocalVariable(name: "argv", arg: 2, scope: !47, file: !6, line: 38, type: !50)
!56 = !DILocation(line: 38, column: 26, scope: !47)
!57 = !DILocation(line: 39, column: 9, scope: !58)
!58 = distinct !DILexicalBlock(scope: !47, file: !6, line: 39, column: 9)
!59 = !DILocation(line: 39, column: 14, scope: !58)
!60 = !DILocation(line: 39, column: 9, scope: !47)
!61 = !DILocation(line: 40, column: 9, scope: !62)
!62 = distinct !DILexicalBlock(scope: !58, file: !6, line: 39, column: 20)
!63 = !DILocalVariable(name: "even_digit_count", scope: !47, file: !6, line: 43, type: !7)
!64 = !DILocation(line: 43, column: 9, scope: !47)
!65 = !DILocalVariable(name: "i", scope: !66, file: !6, line: 45, type: !7)
!66 = distinct !DILexicalBlock(scope: !47, file: !6, line: 45, column: 5)
!67 = !DILocation(line: 45, column: 14, scope: !66)
!68 = !DILocation(line: 45, column: 10, scope: !66)
!69 = !DILocation(line: 45, column: 21, scope: !70)
!70 = distinct !DILexicalBlock(scope: !66, file: !6, line: 45, column: 5)
!71 = !DILocation(line: 45, column: 25, scope: !70)
!72 = !DILocation(line: 45, column: 23, scope: !70)
!73 = !DILocation(line: 45, column: 5, scope: !66)
!74 = !DILocalVariable(name: "value", scope: !75, file: !6, line: 46, type: !7)
!75 = distinct !DILexicalBlock(scope: !70, file: !6, line: 45, column: 36)
!76 = !DILocation(line: 46, column: 13, scope: !75)
!77 = !DILocation(line: 46, column: 26, scope: !75)
!78 = !DILocation(line: 46, column: 31, scope: !75)
!79 = !DILocation(line: 46, column: 21, scope: !75)
!80 = !DILocalVariable(name: "digits", scope: !75, file: !6, line: 47, type: !7)
!81 = !DILocation(line: 47, column: 13, scope: !75)
!82 = !DILocation(line: 47, column: 34, scope: !75)
!83 = !DILocation(line: 47, column: 22, scope: !75)
!84 = !DILocation(line: 48, column: 13, scope: !85)
!85 = distinct !DILexicalBlock(scope: !75, file: !6, line: 48, column: 13)
!86 = !DILocation(line: 48, column: 20, scope: !85)
!87 = !DILocation(line: 48, column: 24, scope: !85)
!88 = !DILocation(line: 48, column: 13, scope: !75)
!89 = !DILocation(line: 49, column: 29, scope: !90)
!90 = distinct !DILexicalBlock(scope: !85, file: !6, line: 48, column: 30)
!91 = !DILocation(line: 50, column: 9, scope: !90)
!92 = !DILocation(line: 51, column: 5, scope: !75)
!93 = !DILocation(line: 45, column: 31, scope: !70)
!94 = !DILocation(line: 45, column: 5, scope: !70)
!95 = distinct !{!95, !73, !96}
!96 = !DILocation(line: 51, column: 5, scope: !66)
!97 = !DILocation(line: 53, column: 14, scope: !47)
!98 = !DILocation(line: 53, column: 12, scope: !47)
!99 = !DILocation(line: 55, column: 5, scope: !47)
!100 = !DILocation(line: 57, column: 5, scope: !47)
!101 = !DILocation(line: 58, column: 1, scope: !47)
!102 = !DILocalVariable(name: "argc", arg: 1, scope: !103, file: !6, line: 38, type: !7)
!103 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 38, type: !48, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !104, retainedNodes: !4)
!104 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !105, splitDebugInlining: false, nameTableKind: None)
!105 = !{!106}
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(name: "result", scope: !104, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!108 = !DILocalVariable(name: "argv", arg: 2, scope: !103, file: !6, line: 38, type: !50)
!109 = !DILocalVariable(name: "i", scope: !110, file: !6, line: 45, type: !7)
!110 = distinct !DILexicalBlock(scope: !111, file: !6, line: 45, column: 5)
!111 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 38, type: !48, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !112, retainedNodes: !4)
!112 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !113, splitDebugInlining: false, nameTableKind: None)
!113 = !{!114}
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(name: "result", scope: !112, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!116 = !DILocalVariable(name: "digits", scope: !117, file: !6, line: 47, type: !7)
!117 = distinct !DILexicalBlock(scope: !118, file: !6, line: 45, column: 36)
!118 = distinct !DILexicalBlock(scope: !119, file: !6, line: 45, column: 5)
!119 = distinct !DILexicalBlock(scope: !120, file: !6, line: 45, column: 5)
!120 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 38, type: !48, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !121, retainedNodes: !4)
!121 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !122, splitDebugInlining: false, nameTableKind: None)
!122 = !{!123}
!123 = !DIGlobalVariableExpression(var: !124, expr: !DIExpression())
!124 = distinct !DIGlobalVariable(name: "result", scope: !121, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)

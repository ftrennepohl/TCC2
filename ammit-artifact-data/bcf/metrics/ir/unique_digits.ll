; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique_digits.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique_digits.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @has_unique_digits(i32 %n) #0 !dbg !12 {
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
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %seen = alloca [10 x i32], align 16
  %i = alloca i32, align 4
  %digit = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata [10 x i32]* %seen, metadata !26, metadata !DIExpression()), !dbg !30
  call void @llvm.dbg.declare(metadata i32* %i, metadata !31, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %i, align 4, !dbg !33
  br label %for.cond, !dbg !34

for.cond:                                         ; preds = %for.inc, %if.end
  %18 = load i32, i32* %i, align 4, !dbg !35
  %cmp1 = icmp slt i32 %18, 10, !dbg !37
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %for.cond
  %19 = load i32, i32* %i, align 4, !dbg !39
  %idxprom = sext i32 %19 to i64, !dbg !41
  %arrayidx = getelementptr inbounds [10 x i32], [10 x i32]* %seen, i64 0, i64 %idxprom, !dbg !41
  store i32 0, i32* %arrayidx, align 4, !dbg !42
  br label %for.inc, !dbg !43

for.inc:                                          ; preds = %for.body
  %20 = load i32, i32* %i, align 4, !dbg !44
  %inc = add nsw i32 %20, 1, !dbg !44
  store i32 %inc, i32* %i, align 4, !dbg !44
  br label %for.cond, !dbg !45, !llvm.loop !46

for.end:                                          ; preds = %for.cond
  br label %while.cond, !dbg !48

while.cond:                                       ; preds = %originalBBpart216, %for.end
  %21 = load i32, i32* %n.addr, align 4, !dbg !49
  %cmp2 = icmp sgt i32 %21, 0, !dbg !50
  br i1 %cmp2, label %while.body, label %while.end, !dbg !48

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !51, metadata !DIExpression()), !dbg !53
  %22 = load i32, i32* %n.addr, align 4, !dbg !54
  %rem = srem i32 %22, 10, !dbg !55
  store i32 %rem, i32* %digit, align 4, !dbg !53
  %23 = load i32, i32* %digit, align 4, !dbg !56
  %idxprom3 = sext i32 %23 to i64, !dbg !58
  %arrayidx4 = getelementptr inbounds [10 x i32], [10 x i32]* %seen, i64 0, i64 %idxprom3, !dbg !58
  %24 = load i32, i32* %arrayidx4, align 4, !dbg !58
  %tobool = icmp ne i32 %24, 0, !dbg !58
  br i1 %tobool, label %if.then5, label %if.end6, !dbg !59

if.then5:                                         ; preds = %while.body
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBB9, label %originalBB9alteredBB

originalBB9:                                      ; preds = %if.then5, %originalBB9alteredBB
  store i32 0, i32* %retval, align 4, !dbg !60
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBBpart211, label %originalBB9alteredBB

originalBBpart211:                                ; preds = %originalBB9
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
  br i1 %58, label %originalBBpart216, label %originalBB13alteredBB

originalBBpart216:                                ; preds = %originalBB13
  br label %while.cond, !dbg !48, !llvm.loop !66

while.end:                                        ; preds = %while.cond
  %59 = load i32, i32* @x
  %60 = load i32, i32* @y
  %61 = sub i32 %59, 1
  %62 = mul i32 %59, %61
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %60, 10
  %66 = or i1 %64, %65
  br i1 %66, label %originalBB18, label %originalBB18alteredBB

originalBB18:                                     ; preds = %while.end, %originalBB18alteredBB
  store i32 1, i32* %retval, align 4, !dbg !68
  %67 = load i32, i32* @x
  %68 = load i32, i32* @y
  %69 = sub i32 %67, 1
  %70 = mul i32 %67, %69
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %68, 10
  %74 = or i1 %72, %73
  br i1 %74, label %originalBBpart220, label %originalBB18alteredBB

originalBBpart220:                                ; preds = %originalBB18
  br label %return, !dbg !68

return:                                           ; preds = %originalBBpart220, %originalBBpart211
  %75 = load i32, i32* %retval, align 4, !dbg !69
  ret i32 %75, !dbg !69

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %n.addralteredBB = alloca i32, align 4
  %seenalteredBB = alloca [10 x i32], align 16
  %ialteredBB = alloca i32, align 4
  %digitalteredBB = alloca i32, align 4
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !70, metadata !DIExpression()), !dbg !16
  %76 = load i32, i32* %n.addralteredBB, align 4, !dbg !17
  %cmpalteredBB = icmp slt i32 %76, 0, !dbg !19
  br label %originalBB

originalBB9alteredBB:                             ; preds = %originalBB9, %if.then5
  store i32 0, i32* %retval, align 4, !dbg !60
  br label %originalBB9

originalBB13alteredBB:                            ; preds = %originalBB13, %if.end6
  %77 = load i32, i32* %digit, align 4, !dbg !62
  %idxprom7alteredBB = sext i32 %77 to i64, !dbg !63
  %arrayidx8alteredBB = getelementptr inbounds [10 x i32], [10 x i32]* %seen, i64 0, i64 %idxprom7alteredBB, !dbg !63
  store i32 1, i32* %arrayidx8alteredBB, align 4, !dbg !64
  %78 = load i32, i32* %n.addr, align 4, !dbg !65
  %_ = sub i32 %78, 10
  %gen = mul i32 %_, 10
  %_14 = shl i32 %78, 10
  %divalteredBB = sdiv i32 %78, 10, !dbg !65
  store i32 %divalteredBB, i32* %n.addr, align 4, !dbg !65
  br label %originalBB13

originalBB18alteredBB:                            ; preds = %originalBB18, %while.end
  store i32 1, i32* %retval, align 4, !dbg !68
  br label %originalBB18
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !76 {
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
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !82, metadata !DIExpression()), !dbg !83
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !84, metadata !DIExpression()), !dbg !85
  %8 = load i32, i32* %argc.addr, align 4, !dbg !86
  %cmp = icmp sle i32 %8, 1, !dbg !88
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !89

if.then:                                          ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !90
  br label %return, !dbg !90

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %count, metadata !92, metadata !DIExpression()), !dbg !93
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %if.end, %originalBB7alteredBB
  store i32 0, i32* %count, align 4, !dbg !93
  call void @llvm.dbg.declare(metadata i32* %i, metadata !94, metadata !DIExpression()), !dbg !96
  store i32 1, i32* %i, align 4, !dbg !96
  %25 = load i32, i32* @x.1
  %26 = load i32, i32* @y.2
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart29, label %originalBB7alteredBB

originalBBpart29:                                 ; preds = %originalBB7
  br label %for.cond, !dbg !97

for.cond:                                         ; preds = %for.inc, %originalBBpart29
  %33 = load i32, i32* %i, align 4, !dbg !98
  %34 = load i32, i32* %argc.addr, align 4, !dbg !100
  %cmp1 = icmp slt i32 %33, %34, !dbg !101
  br i1 %cmp1, label %for.body, label %for.end, !dbg !102

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !103, metadata !DIExpression()), !dbg !105
  %35 = load i8**, i8*** %argv.addr, align 8, !dbg !106
  %36 = load i32, i32* %i, align 4, !dbg !107
  %idxprom = sext i32 %36 to i64, !dbg !106
  %arrayidx = getelementptr inbounds i8*, i8** %35, i64 %idxprom, !dbg !106
  %37 = load i8*, i8** %arrayidx, align 8, !dbg !106
  %call = call i32 @atoi(i8* %37), !dbg !108
  store i32 %call, i32* %value, align 4, !dbg !105
  %38 = load i32, i32* %value, align 4, !dbg !109
  %call2 = call i32 @has_unique_digits(i32 %38), !dbg !111
  %tobool = icmp ne i32 %call2, 0, !dbg !111
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !112

if.then3:                                         ; preds = %for.body
  %39 = load i32, i32* %count, align 4, !dbg !113
  %inc = add nsw i32 %39, 1, !dbg !113
  store i32 %inc, i32* %count, align 4, !dbg !113
  br label %if.end4, !dbg !115

if.end4:                                          ; preds = %if.then3, %for.body
  br label %for.inc, !dbg !116

for.inc:                                          ; preds = %if.end4
  %40 = load i32, i32* %i, align 4, !dbg !117
  %inc5 = add nsw i32 %40, 1, !dbg !117
  store i32 %inc5, i32* %i, align 4, !dbg !117
  br label %for.cond, !dbg !118, !llvm.loop !119

for.end:                                          ; preds = %for.cond
  %41 = load i32, i32* %count, align 4, !dbg !121
  store i32 %41, i32* @result, align 4, !dbg !122
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !123
  store i32 0, i32* %retval, align 4, !dbg !124
  br label %return, !dbg !124

return:                                           ; preds = %for.end, %if.then
  %42 = load i32, i32* @x.1
  %43 = load i32, i32* @y.2
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBB11, label %originalBB11alteredBB

originalBB11:                                     ; preds = %return, %originalBB11alteredBB
  %50 = load i32, i32* %retval, align 4, !dbg !125
  %51 = load i32, i32* @x.1
  %52 = load i32, i32* @y.2
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart213, label %originalBB11alteredBB

originalBBpart213:                                ; preds = %originalBB11
  ret i32 %50, !dbg !125

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !126, metadata !DIExpression()), !dbg !83
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !132, metadata !DIExpression()), !dbg !85
  %59 = load i32, i32* %argc.addralteredBB, align 4, !dbg !86
  %cmpalteredBB = icmp sle i32 %59, 1, !dbg !88
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %if.end
  store i32 0, i32* %count, align 4, !dbg !93
  call void @llvm.dbg.declare(metadata !4, metadata !133, metadata !DIExpression()), !dbg !96
  store i32 1, i32* %i, align 4, !dbg !96
  br label %originalBB7

originalBB11alteredBB:                            ; preds = %originalBB11, %return
  %60 = load i32, i32* %retval, align 4, !dbg !125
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique_digits.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/unique_digits.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "has_unique_digits", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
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
!70 = !DILocalVariable(name: "n", arg: 1, scope: !71, file: !6, line: 22, type: !7)
!71 = distinct !DISubprogram(name: "has_unique_digits", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !72, retainedNodes: !4)
!72 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !73, splitDebugInlining: false, nameTableKind: None)
!73 = !{!74}
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "result", scope: !72, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!76 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !77, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!77 = !DISubroutineType(types: !78)
!78 = !{!7, !7, !79}
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64)
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 64)
!81 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!82 = !DILocalVariable(name: "argc", arg: 1, scope: !76, file: !6, line: 41, type: !7)
!83 = !DILocation(line: 41, column: 14, scope: !76)
!84 = !DILocalVariable(name: "argv", arg: 2, scope: !76, file: !6, line: 41, type: !79)
!85 = !DILocation(line: 41, column: 26, scope: !76)
!86 = !DILocation(line: 42, column: 9, scope: !87)
!87 = distinct !DILexicalBlock(scope: !76, file: !6, line: 42, column: 9)
!88 = !DILocation(line: 42, column: 14, scope: !87)
!89 = !DILocation(line: 42, column: 9, scope: !76)
!90 = !DILocation(line: 43, column: 9, scope: !91)
!91 = distinct !DILexicalBlock(scope: !87, file: !6, line: 42, column: 20)
!92 = !DILocalVariable(name: "count", scope: !76, file: !6, line: 46, type: !7)
!93 = !DILocation(line: 46, column: 9, scope: !76)
!94 = !DILocalVariable(name: "i", scope: !95, file: !6, line: 48, type: !7)
!95 = distinct !DILexicalBlock(scope: !76, file: !6, line: 48, column: 5)
!96 = !DILocation(line: 48, column: 14, scope: !95)
!97 = !DILocation(line: 48, column: 10, scope: !95)
!98 = !DILocation(line: 48, column: 21, scope: !99)
!99 = distinct !DILexicalBlock(scope: !95, file: !6, line: 48, column: 5)
!100 = !DILocation(line: 48, column: 25, scope: !99)
!101 = !DILocation(line: 48, column: 23, scope: !99)
!102 = !DILocation(line: 48, column: 5, scope: !95)
!103 = !DILocalVariable(name: "value", scope: !104, file: !6, line: 49, type: !7)
!104 = distinct !DILexicalBlock(scope: !99, file: !6, line: 48, column: 36)
!105 = !DILocation(line: 49, column: 13, scope: !104)
!106 = !DILocation(line: 49, column: 26, scope: !104)
!107 = !DILocation(line: 49, column: 31, scope: !104)
!108 = !DILocation(line: 49, column: 21, scope: !104)
!109 = !DILocation(line: 50, column: 31, scope: !110)
!110 = distinct !DILexicalBlock(scope: !104, file: !6, line: 50, column: 13)
!111 = !DILocation(line: 50, column: 13, scope: !110)
!112 = !DILocation(line: 50, column: 13, scope: !104)
!113 = !DILocation(line: 51, column: 18, scope: !114)
!114 = distinct !DILexicalBlock(scope: !110, file: !6, line: 50, column: 39)
!115 = !DILocation(line: 52, column: 9, scope: !114)
!116 = !DILocation(line: 53, column: 5, scope: !104)
!117 = !DILocation(line: 48, column: 31, scope: !99)
!118 = !DILocation(line: 48, column: 5, scope: !99)
!119 = distinct !{!119, !102, !120}
!120 = !DILocation(line: 53, column: 5, scope: !95)
!121 = !DILocation(line: 56, column: 14, scope: !76)
!122 = !DILocation(line: 56, column: 12, scope: !76)
!123 = !DILocation(line: 58, column: 5, scope: !76)
!124 = !DILocation(line: 60, column: 5, scope: !76)
!125 = !DILocation(line: 61, column: 1, scope: !76)
!126 = !DILocalVariable(name: "argc", arg: 1, scope: !127, file: !6, line: 41, type: !7)
!127 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !77, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !128, retainedNodes: !4)
!128 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !129, splitDebugInlining: false, nameTableKind: None)
!129 = !{!130}
!130 = !DIGlobalVariableExpression(var: !131, expr: !DIExpression())
!131 = distinct !DIGlobalVariable(name: "result", scope: !128, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!132 = !DILocalVariable(name: "argv", arg: 2, scope: !127, file: !6, line: 41, type: !79)
!133 = !DILocalVariable(name: "i", scope: !134, file: !6, line: 48, type: !7)
!134 = distinct !DILexicalBlock(scope: !135, file: !6, line: 48, column: 5)
!135 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !77, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !136, retainedNodes: !4)
!136 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !137, splitDebugInlining: false, nameTableKind: None)
!137 = !{!138}
!138 = !DIGlobalVariableExpression(var: !139, expr: !DIExpression())
!139 = distinct !DIGlobalVariable(name: "result", scope: !136, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)

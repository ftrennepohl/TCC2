; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c"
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
define dso_local i32 @is_perfect_square(i64 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i64, align 8
  %i = alloca i64, align 8
  store i64 %n, i64* %n.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %n.addr, metadata !16, metadata !DIExpression()), !dbg !17
  %0 = load i64, i64* %n.addr, align 8, !dbg !18
  %cmp = icmp slt i64 %0, 0, !dbg !20
  br i1 %cmp, label %if.then, label %if.end, !dbg !21

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !22
  br label %return, !dbg !22

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i64* %i, metadata !24, metadata !DIExpression()), !dbg !25
  %1 = load i32, i32* @x
  %2 = load i32, i32* @y
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end, %originalBBalteredBB
  store i64 0, i64* %i, align 8, !dbg !25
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
  br label %while.cond, !dbg !26

while.cond:                                       ; preds = %if.end5, %originalBBpart2
  %17 = load i64, i64* %i, align 8, !dbg !27
  %18 = load i64, i64* %i, align 8, !dbg !28
  %mul = mul nsw i64 %17, %18, !dbg !29
  %19 = load i64, i64* %n.addr, align 8, !dbg !30
  %cmp1 = icmp sle i64 %mul, %19, !dbg !31
  br i1 %cmp1, label %while.body, label %while.end, !dbg !26

while.body:                                       ; preds = %while.cond
  %20 = load i32, i32* @x
  %21 = load i32, i32* @y
  %22 = sub i32 %20, 1
  %23 = mul i32 %20, %22
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %21, 10
  %27 = or i1 %25, %26
  br i1 %27, label %originalBB6, label %originalBB6alteredBB

originalBB6:                                      ; preds = %while.body, %originalBB6alteredBB
  %28 = load i64, i64* %i, align 8, !dbg !32
  %29 = load i64, i64* %i, align 8, !dbg !35
  %mul2 = mul nsw i64 %28, %29, !dbg !36
  %30 = load i64, i64* %n.addr, align 8, !dbg !37
  %cmp3 = icmp eq i64 %mul2, %30, !dbg !38
  %31 = load i32, i32* @x
  %32 = load i32, i32* @y
  %33 = sub i32 %31, 1
  %34 = mul i32 %31, %33
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %32, 10
  %38 = or i1 %36, %37
  br i1 %38, label %originalBBpart210, label %originalBB6alteredBB

originalBBpart210:                                ; preds = %originalBB6
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !39

if.then4:                                         ; preds = %originalBBpart210
  store i32 1, i32* %retval, align 4, !dbg !40
  br label %return, !dbg !40

if.end5:                                          ; preds = %originalBBpart210
  %39 = load i64, i64* %i, align 8, !dbg !42
  %inc = add nsw i64 %39, 1, !dbg !42
  store i64 %inc, i64* %i, align 8, !dbg !42
  br label %while.cond, !dbg !26, !llvm.loop !43

while.end:                                        ; preds = %while.cond
  store i32 0, i32* %retval, align 4, !dbg !45
  br label %return, !dbg !45

return:                                           ; preds = %while.end, %if.then4, %if.then
  %40 = load i32, i32* @x
  %41 = load i32, i32* @y
  %42 = sub i32 %40, 1
  %43 = mul i32 %40, %42
  %44 = urem i32 %43, 2
  %45 = icmp eq i32 %44, 0
  %46 = icmp slt i32 %41, 10
  %47 = or i1 %45, %46
  br i1 %47, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %return, %originalBB12alteredBB
  %48 = load i32, i32* %retval, align 4, !dbg !46
  %49 = load i32, i32* @x
  %50 = load i32, i32* @y
  %51 = sub i32 %49, 1
  %52 = mul i32 %49, %51
  %53 = urem i32 %52, 2
  %54 = icmp eq i32 %53, 0
  %55 = icmp slt i32 %50, 10
  %56 = or i1 %54, %55
  br i1 %56, label %originalBBpart214, label %originalBB12alteredBB

originalBBpart214:                                ; preds = %originalBB12
  ret i32 %48, !dbg !46

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  store i64 0, i64* %i, align 8, !dbg !25
  br label %originalBB

originalBB6alteredBB:                             ; preds = %originalBB6, %while.body
  %57 = load i64, i64* %i, align 8, !dbg !32
  %58 = load i64, i64* %i, align 8, !dbg !35
  %_ = sub i64 0, %57
  %gen = add i64 %_, %58
  %_7 = sub i64 0, %57
  %gen8 = add i64 %_7, %58
  %mul2alteredBB = mul nsw i64 %57, %58, !dbg !36
  %59 = load i64, i64* %n.addr, align 8, !dbg !37
  %cmp3alteredBB = icmp eq i64 %mul2alteredBB, %59, !dbg !38
  br label %originalBB6

originalBB12alteredBB:                            ; preds = %originalBB12, %return
  %60 = load i32, i32* %retval, align 4, !dbg !46
  br label %originalBB12
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_triangular(i32 %x) #0 !dbg !47 {
entry:
  %retval = alloca i32, align 4
  %x.addr = alloca i32, align 4
  %val = alloca i64, align 8
  store i32 %x, i32* %x.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %x.addr, metadata !50, metadata !DIExpression()), !dbg !51
  %0 = load i32, i32* %x.addr, align 4, !dbg !52
  %cmp = icmp slt i32 %0, 1, !dbg !54
  br i1 %cmp, label %if.then, label %if.end, !dbg !55

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !56
  br label %return, !dbg !56

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i64* %val, metadata !58, metadata !DIExpression()), !dbg !59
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
  %9 = load i32, i32* %x.addr, align 4, !dbg !60
  %conv = sext i32 %9 to i64, !dbg !60
  %mul = mul nsw i64 8, %conv, !dbg !61
  %add = add nsw i64 %mul, 1, !dbg !62
  store i64 %add, i64* %val, align 8, !dbg !59
  %10 = load i64, i64* %val, align 8, !dbg !63
  %call = call i32 @is_perfect_square(i64 %10), !dbg !64
  store i32 %call, i32* %retval, align 4, !dbg !65
  %11 = load i32, i32* @x.1
  %12 = load i32, i32* @y.2
  %13 = sub i32 %11, 1
  %14 = mul i32 %11, %13
  %15 = urem i32 %14, 2
  %16 = icmp eq i32 %15, 0
  %17 = icmp slt i32 %12, 10
  %18 = or i1 %16, %17
  br i1 %18, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %return, !dbg !65

return:                                           ; preds = %originalBBpart2, %if.then
  %19 = load i32, i32* %retval, align 4, !dbg !66
  ret i32 %19, !dbg !66

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %20 = load i32, i32* %x.addr, align 4, !dbg !60
  %convalteredBB = sext i32 %20 to i64, !dbg !60
  %_ = sub i64 0, 8
  %gen = add i64 %_, %convalteredBB
  %_1 = sub i64 0, 8
  %gen2 = add i64 %_1, %convalteredBB
  %_3 = sub i64 8, %convalteredBB
  %gen4 = mul i64 %_3, %convalteredBB
  %_5 = sub i64 8, %convalteredBB
  %gen6 = mul i64 %_5, %convalteredBB
  %_7 = sub i64 0, 8
  %gen8 = add i64 %_7, %convalteredBB
  %mulalteredBB = mul nsw i64 8, %convalteredBB, !dbg !61
  %_9 = sub i64 %mulalteredBB, 1
  %gen10 = mul i64 %_9, 1
  %_11 = shl i64 %mulalteredBB, 1
  %addalteredBB = add nsw i64 %mulalteredBB, 1, !dbg !62
  store i64 %addalteredBB, i64* %val, align 8, !dbg !59
  %21 = load i64, i64* %val, align 8, !dbg !63
  %callalteredBB = call i32 @is_perfect_square(i64 %21), !dbg !64
  store i32 %callalteredBB, i32* %retval, align 4, !dbg !65
  br label %originalBB
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !67 {
entry:
  %0 = load i32, i32* @x.3
  %1 = load i32, i32* @y.4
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
  %triangular_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !73, metadata !DIExpression()), !dbg !74
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !75, metadata !DIExpression()), !dbg !76
  %8 = load i32, i32* %argc.addr, align 4, !dbg !77
  %cmp = icmp sle i32 %8, 1, !dbg !79
  %9 = load i32, i32* @x.3
  %10 = load i32, i32* @y.4
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp, label %if.then, label %if.end, !dbg !80

if.then:                                          ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !81
  br label %return, !dbg !81

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %triangular_count, metadata !83, metadata !DIExpression()), !dbg !84
  %17 = load i32, i32* @x.3
  %18 = load i32, i32* @y.4
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %if.end, %originalBB7alteredBB
  store i32 0, i32* %triangular_count, align 4, !dbg !84
  call void @llvm.dbg.declare(metadata i32* %i, metadata !85, metadata !DIExpression()), !dbg !87
  store i32 1, i32* %i, align 4, !dbg !87
  %25 = load i32, i32* @x.3
  %26 = load i32, i32* @y.4
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart29, label %originalBB7alteredBB

originalBBpart29:                                 ; preds = %originalBB7
  br label %for.cond, !dbg !88

for.cond:                                         ; preds = %originalBBpart219, %originalBBpart29
  %33 = load i32, i32* @x.3
  %34 = load i32, i32* @y.4
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBB11, label %originalBB11alteredBB

originalBB11:                                     ; preds = %for.cond, %originalBB11alteredBB
  %41 = load i32, i32* %i, align 4, !dbg !89
  %42 = load i32, i32* %argc.addr, align 4, !dbg !91
  %cmp1 = icmp slt i32 %41, %42, !dbg !92
  %43 = load i32, i32* @x.3
  %44 = load i32, i32* @y.4
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBBpart213, label %originalBB11alteredBB

originalBBpart213:                                ; preds = %originalBB11
  br i1 %cmp1, label %for.body, label %for.end, !dbg !93

for.body:                                         ; preds = %originalBBpart213
  call void @llvm.dbg.declare(metadata i32* %value, metadata !94, metadata !DIExpression()), !dbg !96
  %51 = load i8**, i8*** %argv.addr, align 8, !dbg !97
  %52 = load i32, i32* %i, align 4, !dbg !98
  %idxprom = sext i32 %52 to i64, !dbg !97
  %arrayidx = getelementptr inbounds i8*, i8** %51, i64 %idxprom, !dbg !97
  %53 = load i8*, i8** %arrayidx, align 8, !dbg !97
  %call = call i32 @atoi(i8* %53), !dbg !99
  store i32 %call, i32* %value, align 4, !dbg !96
  %54 = load i32, i32* %value, align 4, !dbg !100
  %call2 = call i32 @is_triangular(i32 %54), !dbg !102
  %tobool = icmp ne i32 %call2, 0, !dbg !102
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !103

if.then3:                                         ; preds = %for.body
  %55 = load i32, i32* %triangular_count, align 4, !dbg !104
  %inc = add nsw i32 %55, 1, !dbg !104
  store i32 %inc, i32* %triangular_count, align 4, !dbg !104
  br label %if.end4, !dbg !106

if.end4:                                          ; preds = %if.then3, %for.body
  br label %for.inc, !dbg !107

for.inc:                                          ; preds = %if.end4
  %56 = load i32, i32* @x.3
  %57 = load i32, i32* @y.4
  %58 = sub i32 %56, 1
  %59 = mul i32 %56, %58
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %57, 10
  %63 = or i1 %61, %62
  br i1 %63, label %originalBB15, label %originalBB15alteredBB

originalBB15:                                     ; preds = %for.inc, %originalBB15alteredBB
  %64 = load i32, i32* %i, align 4, !dbg !108
  %inc5 = add nsw i32 %64, 1, !dbg !108
  store i32 %inc5, i32* %i, align 4, !dbg !108
  %65 = load i32, i32* @x.3
  %66 = load i32, i32* @y.4
  %67 = sub i32 %65, 1
  %68 = mul i32 %65, %67
  %69 = urem i32 %68, 2
  %70 = icmp eq i32 %69, 0
  %71 = icmp slt i32 %66, 10
  %72 = or i1 %70, %71
  br i1 %72, label %originalBBpart219, label %originalBB15alteredBB

originalBBpart219:                                ; preds = %originalBB15
  br label %for.cond, !dbg !109, !llvm.loop !110

for.end:                                          ; preds = %originalBBpart213
  %73 = load i32, i32* %triangular_count, align 4, !dbg !112
  store i32 %73, i32* @result, align 4, !dbg !113
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !114
  store i32 0, i32* %retval, align 4, !dbg !115
  br label %return, !dbg !115

return:                                           ; preds = %for.end, %if.then
  %74 = load i32, i32* %retval, align 4, !dbg !116
  ret i32 %74, !dbg !116

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %triangular_countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !117, metadata !DIExpression()), !dbg !74
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !123, metadata !DIExpression()), !dbg !76
  %75 = load i32, i32* %argc.addralteredBB, align 4, !dbg !77
  %cmpalteredBB = icmp sle i32 %75, 1, !dbg !79
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %if.end
  store i32 0, i32* %triangular_count, align 4, !dbg !84
  call void @llvm.dbg.declare(metadata !4, metadata !124, metadata !DIExpression()), !dbg !87
  store i32 1, i32* %i, align 4, !dbg !87
  br label %originalBB7

originalBB11alteredBB:                            ; preds = %originalBB11, %for.cond
  %76 = load i32, i32* %i, align 4, !dbg !89
  %77 = load i32, i32* %argc.addr, align 4, !dbg !91
  %cmp1alteredBB = icmp slt i32 %76, %77, !dbg !92
  br label %originalBB11

originalBB15alteredBB:                            ; preds = %originalBB15, %for.inc
  %78 = load i32, i32* %i, align 4, !dbg !108
  %_ = shl i32 %78, 1
  %_16 = shl i32 %78, 1
  %_17 = sub i32 0, %78
  %gen = add i32 %_17, 1
  %inc5alteredBB = add nsw i32 %78, 1, !dbg !108
  store i32 %inc5alteredBB, i32* %i, align 4, !dbg !108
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/triangular_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_perfect_square", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !15}
!15 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!16 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 25, type: !15)
!17 = !DILocation(line: 25, column: 33, scope: !12)
!18 = !DILocation(line: 26, column: 9, scope: !19)
!19 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!20 = !DILocation(line: 26, column: 11, scope: !19)
!21 = !DILocation(line: 26, column: 9, scope: !12)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !19, file: !6, line: 26, column: 16)
!24 = !DILocalVariable(name: "i", scope: !12, file: !6, line: 29, type: !15)
!25 = !DILocation(line: 29, column: 15, scope: !12)
!26 = !DILocation(line: 30, column: 5, scope: !12)
!27 = !DILocation(line: 30, column: 12, scope: !12)
!28 = !DILocation(line: 30, column: 16, scope: !12)
!29 = !DILocation(line: 30, column: 14, scope: !12)
!30 = !DILocation(line: 30, column: 21, scope: !12)
!31 = !DILocation(line: 30, column: 18, scope: !12)
!32 = !DILocation(line: 31, column: 13, scope: !33)
!33 = distinct !DILexicalBlock(scope: !34, file: !6, line: 31, column: 13)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 24)
!35 = !DILocation(line: 31, column: 17, scope: !33)
!36 = !DILocation(line: 31, column: 15, scope: !33)
!37 = !DILocation(line: 31, column: 22, scope: !33)
!38 = !DILocation(line: 31, column: 19, scope: !33)
!39 = !DILocation(line: 31, column: 13, scope: !34)
!40 = !DILocation(line: 32, column: 13, scope: !41)
!41 = distinct !DILexicalBlock(scope: !33, file: !6, line: 31, column: 25)
!42 = !DILocation(line: 34, column: 10, scope: !34)
!43 = distinct !{!43, !26, !44}
!44 = !DILocation(line: 35, column: 5, scope: !12)
!45 = !DILocation(line: 36, column: 5, scope: !12)
!46 = !DILocation(line: 37, column: 1, scope: !12)
!47 = distinct !DISubprogram(name: "is_triangular", scope: !6, file: !6, line: 41, type: !48, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!48 = !DISubroutineType(types: !49)
!49 = !{!7, !7}
!50 = !DILocalVariable(name: "x", arg: 1, scope: !47, file: !6, line: 41, type: !7)
!51 = !DILocation(line: 41, column: 23, scope: !47)
!52 = !DILocation(line: 42, column: 9, scope: !53)
!53 = distinct !DILexicalBlock(scope: !47, file: !6, line: 42, column: 9)
!54 = !DILocation(line: 42, column: 11, scope: !53)
!55 = !DILocation(line: 42, column: 9, scope: !47)
!56 = !DILocation(line: 43, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !53, file: !6, line: 42, column: 16)
!58 = !DILocalVariable(name: "val", scope: !47, file: !6, line: 45, type: !15)
!59 = !DILocation(line: 45, column: 15, scope: !47)
!60 = !DILocation(line: 45, column: 27, scope: !47)
!61 = !DILocation(line: 45, column: 25, scope: !47)
!62 = !DILocation(line: 45, column: 29, scope: !47)
!63 = !DILocation(line: 46, column: 30, scope: !47)
!64 = !DILocation(line: 46, column: 12, scope: !47)
!65 = !DILocation(line: 46, column: 5, scope: !47)
!66 = !DILocation(line: 47, column: 1, scope: !47)
!67 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 49, type: !68, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!68 = !DISubroutineType(types: !69)
!69 = !{!7, !7, !70}
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 64)
!72 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!73 = !DILocalVariable(name: "argc", arg: 1, scope: !67, file: !6, line: 49, type: !7)
!74 = !DILocation(line: 49, column: 14, scope: !67)
!75 = !DILocalVariable(name: "argv", arg: 2, scope: !67, file: !6, line: 49, type: !70)
!76 = !DILocation(line: 49, column: 26, scope: !67)
!77 = !DILocation(line: 50, column: 9, scope: !78)
!78 = distinct !DILexicalBlock(scope: !67, file: !6, line: 50, column: 9)
!79 = !DILocation(line: 50, column: 14, scope: !78)
!80 = !DILocation(line: 50, column: 9, scope: !67)
!81 = !DILocation(line: 51, column: 9, scope: !82)
!82 = distinct !DILexicalBlock(scope: !78, file: !6, line: 50, column: 20)
!83 = !DILocalVariable(name: "triangular_count", scope: !67, file: !6, line: 54, type: !7)
!84 = !DILocation(line: 54, column: 9, scope: !67)
!85 = !DILocalVariable(name: "i", scope: !86, file: !6, line: 56, type: !7)
!86 = distinct !DILexicalBlock(scope: !67, file: !6, line: 56, column: 5)
!87 = !DILocation(line: 56, column: 14, scope: !86)
!88 = !DILocation(line: 56, column: 10, scope: !86)
!89 = !DILocation(line: 56, column: 21, scope: !90)
!90 = distinct !DILexicalBlock(scope: !86, file: !6, line: 56, column: 5)
!91 = !DILocation(line: 56, column: 25, scope: !90)
!92 = !DILocation(line: 56, column: 23, scope: !90)
!93 = !DILocation(line: 56, column: 5, scope: !86)
!94 = !DILocalVariable(name: "value", scope: !95, file: !6, line: 57, type: !7)
!95 = distinct !DILexicalBlock(scope: !90, file: !6, line: 56, column: 36)
!96 = !DILocation(line: 57, column: 13, scope: !95)
!97 = !DILocation(line: 57, column: 26, scope: !95)
!98 = !DILocation(line: 57, column: 31, scope: !95)
!99 = !DILocation(line: 57, column: 21, scope: !95)
!100 = !DILocation(line: 58, column: 27, scope: !101)
!101 = distinct !DILexicalBlock(scope: !95, file: !6, line: 58, column: 13)
!102 = !DILocation(line: 58, column: 13, scope: !101)
!103 = !DILocation(line: 58, column: 13, scope: !95)
!104 = !DILocation(line: 59, column: 29, scope: !105)
!105 = distinct !DILexicalBlock(scope: !101, file: !6, line: 58, column: 35)
!106 = !DILocation(line: 60, column: 9, scope: !105)
!107 = !DILocation(line: 61, column: 5, scope: !95)
!108 = !DILocation(line: 56, column: 31, scope: !90)
!109 = !DILocation(line: 56, column: 5, scope: !90)
!110 = distinct !{!110, !93, !111}
!111 = !DILocation(line: 61, column: 5, scope: !86)
!112 = !DILocation(line: 63, column: 14, scope: !67)
!113 = !DILocation(line: 63, column: 12, scope: !67)
!114 = !DILocation(line: 65, column: 5, scope: !67)
!115 = !DILocation(line: 67, column: 5, scope: !67)
!116 = !DILocation(line: 68, column: 1, scope: !67)
!117 = !DILocalVariable(name: "argc", arg: 1, scope: !118, file: !6, line: 49, type: !7)
!118 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 49, type: !68, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !119, retainedNodes: !4)
!119 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !120, splitDebugInlining: false, nameTableKind: None)
!120 = !{!121}
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(name: "result", scope: !119, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!123 = !DILocalVariable(name: "argv", arg: 2, scope: !118, file: !6, line: 49, type: !70)
!124 = !DILocalVariable(name: "i", scope: !125, file: !6, line: 56, type: !7)
!125 = distinct !DILexicalBlock(scope: !126, file: !6, line: 56, column: 5)
!126 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 49, type: !68, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !127, retainedNodes: !4)
!127 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !128, splitDebugInlining: false, nameTableKind: None)
!128 = !{!129}
!129 = !DIGlobalVariableExpression(var: !130, expr: !DIExpression())
!130 = distinct !DIGlobalVariable(name: "result", scope: !127, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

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
  %add = add nsw i32 %2, 1, !dbg !30
  %div = sdiv i32 %add, 2, !dbg !31
  store i32 %div, i32* %y, align 4, !dbg !28
  br label %while.cond, !dbg !32

while.cond:                                       ; preds = %originalBBpart2, %if.end
  %3 = load i32, i32* %y, align 4, !dbg !33
  %4 = load i32, i32* %x, align 4, !dbg !34
  %cmp1 = icmp slt i32 %3, %4, !dbg !35
  br i1 %cmp1, label %while.body, label %while.end, !dbg !32

while.body:                                       ; preds = %while.cond
  %5 = load i32, i32* @x
  %6 = load i32, i32* @y
  %7 = sub i32 %5, 1
  %8 = mul i32 %5, %7
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %6, 10
  %12 = or i1 %10, %11
  br i1 %12, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %while.body, %originalBBalteredBB
  %13 = load i32, i32* %y, align 4, !dbg !36
  store i32 %13, i32* %x, align 4, !dbg !38
  %14 = load i32, i32* %x, align 4, !dbg !39
  %15 = load i32, i32* %n.addr, align 4, !dbg !40
  %16 = load i32, i32* %x, align 4, !dbg !41
  %div2 = sdiv i32 %15, %16, !dbg !42
  %add3 = add nsw i32 %14, %div2, !dbg !43
  %div4 = sdiv i32 %add3, 2, !dbg !44
  store i32 %div4, i32* %y, align 4, !dbg !45
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %while.cond, !dbg !32, !llvm.loop !46

while.end:                                        ; preds = %while.cond
  %25 = load i32, i32* %x, align 4, !dbg !48
  store i32 %25, i32* %retval, align 4, !dbg !49
  br label %return, !dbg !49

return:                                           ; preds = %while.end, %if.then
  %26 = load i32, i32* %retval, align 4, !dbg !50
  ret i32 %26, !dbg !50

originalBBalteredBB:                              ; preds = %originalBB, %while.body
  %27 = load i32, i32* %y, align 4, !dbg !36
  store i32 %27, i32* %x, align 4, !dbg !38
  %28 = load i32, i32* %x, align 4, !dbg !39
  %29 = load i32, i32* %n.addr, align 4, !dbg !40
  %30 = load i32, i32* %x, align 4, !dbg !41
  %_ = sub i32 0, %29
  %gen = add i32 %_, %30
  %_5 = sub i32 0, %29
  %gen6 = add i32 %_5, %30
  %_7 = shl i32 %29, %30
  %_8 = sub i32 %29, %30
  %gen9 = mul i32 %_8, %30
  %_10 = sub i32 %29, %30
  %gen11 = mul i32 %_10, %30
  %_12 = sub i32 0, %29
  %gen13 = add i32 %_12, %30
  %_14 = sub i32 0, %29
  %gen15 = add i32 %_14, %30
  %_16 = shl i32 %29, %30
  %div2alteredBB = sdiv i32 %29, %30, !dbg !42
  %_17 = sub i32 %28, %div2alteredBB
  %gen18 = mul i32 %_17, %div2alteredBB
  %_19 = shl i32 %28, %div2alteredBB
  %add3alteredBB = add nsw i32 %28, %div2alteredBB, !dbg !43
  %_20 = sub i32 0, %add3alteredBB
  %gen21 = add i32 %_20, 2
  %_22 = sub i32 0, %add3alteredBB
  %gen23 = add i32 %_22, 2
  %_24 = sub i32 %add3alteredBB, 2
  %gen25 = mul i32 %_24, 2
  %_26 = sub i32 0, %add3alteredBB
  %gen27 = add i32 %_26, 2
  %_28 = shl i32 %add3alteredBB, 2
  %_29 = sub i32 0, %add3alteredBB
  %gen30 = add i32 %_29, 2
  %_31 = sub i32 0, %add3alteredBB
  %gen32 = add i32 %_31, 2
  %div4alteredBB = sdiv i32 %add3alteredBB, 2, !dbg !44
  store i32 %div4alteredBB, i32* %y, align 4, !dbg !45
  br label %originalBB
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
  %9 = load i32, i32* %argc.addr, align 4, !dbg !69
  %sub = sub nsw i32 %9, 1, !dbg !70
  store i32 %sub, i32* %n, align 4, !dbg !68
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !71, metadata !DIExpression()), !dbg !72
  %10 = load i32, i32* %n, align 4, !dbg !73
  %conv = sext i32 %10 to i64, !dbg !73
  %mul = mul i64 %conv, 4, !dbg !74
  %call = call i8* @malloc(i64 %mul), !dbg !75
  %11 = bitcast i8* %call to i32*, !dbg !76
  store i32* %11, i32** %arr, align 8, !dbg !72
  %12 = load i32*, i32** %arr, align 8, !dbg !77
  %tobool = icmp ne i32* %12, null, !dbg !77
  %13 = load i32, i32* @x.1
  %14 = load i32, i32* @y.2
  %15 = sub i32 %13, 1
  %16 = mul i32 %13, %15
  %17 = urem i32 %16, 2
  %18 = icmp eq i32 %17, 0
  %19 = icmp slt i32 %14, 10
  %20 = or i1 %18, %19
  br i1 %20, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !79

if.then1:                                         ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !80
  br label %return, !dbg !80

if.end2:                                          ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !82, metadata !DIExpression()), !dbg !83
  store i32 0, i32* %sum, align 4, !dbg !83
  call void @llvm.dbg.declare(metadata i32* %i, metadata !84, metadata !DIExpression()), !dbg !86
  store i32 0, i32* %i, align 4, !dbg !86
  br label %for.cond, !dbg !87

for.cond:                                         ; preds = %for.inc, %if.end2
  %21 = load i32, i32* %i, align 4, !dbg !88
  %22 = load i32, i32* %n, align 4, !dbg !90
  %cmp3 = icmp slt i32 %21, %22, !dbg !91
  br i1 %cmp3, label %for.body, label %for.end, !dbg !92

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %val, metadata !93, metadata !DIExpression()), !dbg !95
  %23 = load i8**, i8*** %argv.addr, align 8, !dbg !96
  %24 = load i32, i32* %i, align 4, !dbg !97
  %add = add nsw i32 %24, 1, !dbg !98
  %idxprom = sext i32 %add to i64, !dbg !96
  %arrayidx = getelementptr inbounds i8*, i8** %23, i64 %idxprom, !dbg !96
  %25 = load i8*, i8** %arrayidx, align 8, !dbg !96
  %call5 = call i32 @atoi(i8* %25), !dbg !99
  store i32 %call5, i32* %val, align 4, !dbg !95
  %26 = load i32, i32* %val, align 4, !dbg !100
  %27 = load i32*, i32** %arr, align 8, !dbg !101
  %28 = load i32, i32* %i, align 4, !dbg !102
  %idxprom6 = sext i32 %28 to i64, !dbg !101
  %arrayidx7 = getelementptr inbounds i32, i32* %27, i64 %idxprom6, !dbg !101
  store i32 %26, i32* %arrayidx7, align 4, !dbg !103
  %29 = load i32, i32* %val, align 4, !dbg !104
  %30 = load i32, i32* %sum, align 4, !dbg !105
  %add8 = add nsw i32 %30, %29, !dbg !105
  store i32 %add8, i32* %sum, align 4, !dbg !105
  br label %for.inc, !dbg !106

for.inc:                                          ; preds = %for.body
  %31 = load i32, i32* %i, align 4, !dbg !107
  %inc = add nsw i32 %31, 1, !dbg !107
  store i32 %inc, i32* %i, align 4, !dbg !107
  br label %for.cond, !dbg !108, !llvm.loop !109

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !111, metadata !DIExpression()), !dbg !112
  %32 = load i32, i32* %sum, align 4, !dbg !113
  %33 = load i32, i32* %n, align 4, !dbg !114
  %div = sdiv i32 %32, %33, !dbg !115
  store i32 %div, i32* %mean, align 4, !dbg !112
  call void @llvm.dbg.declare(metadata i32* %squared_diff_sum, metadata !116, metadata !DIExpression()), !dbg !117
  store i32 0, i32* %squared_diff_sum, align 4, !dbg !117
  call void @llvm.dbg.declare(metadata i32* %i9, metadata !118, metadata !DIExpression()), !dbg !120
  store i32 0, i32* %i9, align 4, !dbg !120
  br label %for.cond10, !dbg !121

for.cond10:                                       ; preds = %originalBBpart269, %for.end
  %34 = load i32, i32* %i9, align 4, !dbg !122
  %35 = load i32, i32* %n, align 4, !dbg !124
  %cmp11 = icmp slt i32 %34, %35, !dbg !125
  br i1 %cmp11, label %for.body13, label %for.end21, !dbg !126

for.body13:                                       ; preds = %for.cond10
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !127, metadata !DIExpression()), !dbg !129
  %36 = load i32, i32* @x.1
  %37 = load i32, i32* @y.2
  %38 = sub i32 %36, 1
  %39 = mul i32 %36, %38
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %37, 10
  %43 = or i1 %41, %42
  br i1 %43, label %originalBB38, label %originalBB38alteredBB

originalBB38:                                     ; preds = %for.body13, %originalBB38alteredBB
  %44 = load i32*, i32** %arr, align 8, !dbg !130
  %45 = load i32, i32* %i9, align 4, !dbg !131
  %idxprom14 = sext i32 %45 to i64, !dbg !130
  %arrayidx15 = getelementptr inbounds i32, i32* %44, i64 %idxprom14, !dbg !130
  %46 = load i32, i32* %arrayidx15, align 4, !dbg !130
  %47 = load i32, i32* %mean, align 4, !dbg !132
  %sub16 = sub nsw i32 %46, %47, !dbg !133
  store i32 %sub16, i32* %diff, align 4, !dbg !129
  %48 = load i32, i32* %diff, align 4, !dbg !134
  %49 = load i32, i32* %diff, align 4, !dbg !135
  %mul17 = mul nsw i32 %48, %49, !dbg !136
  %50 = load i32, i32* %squared_diff_sum, align 4, !dbg !137
  %add18 = add nsw i32 %50, %mul17, !dbg !137
  store i32 %add18, i32* %squared_diff_sum, align 4, !dbg !137
  %51 = load i32, i32* @x.1
  %52 = load i32, i32* @y.2
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart257, label %originalBB38alteredBB

originalBBpart257:                                ; preds = %originalBB38
  br label %for.inc19, !dbg !138

for.inc19:                                        ; preds = %originalBBpart257
  %59 = load i32, i32* @x.1
  %60 = load i32, i32* @y.2
  %61 = sub i32 %59, 1
  %62 = mul i32 %59, %61
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %60, 10
  %66 = or i1 %64, %65
  br i1 %66, label %originalBB59, label %originalBB59alteredBB

originalBB59:                                     ; preds = %for.inc19, %originalBB59alteredBB
  %67 = load i32, i32* %i9, align 4, !dbg !139
  %inc20 = add nsw i32 %67, 1, !dbg !139
  store i32 %inc20, i32* %i9, align 4, !dbg !139
  %68 = load i32, i32* @x.1
  %69 = load i32, i32* @y.2
  %70 = sub i32 %68, 1
  %71 = mul i32 %68, %70
  %72 = urem i32 %71, 2
  %73 = icmp eq i32 %72, 0
  %74 = icmp slt i32 %69, 10
  %75 = or i1 %73, %74
  br i1 %75, label %originalBBpart269, label %originalBB59alteredBB

originalBBpart269:                                ; preds = %originalBB59
  br label %for.cond10, !dbg !140, !llvm.loop !141

for.end21:                                        ; preds = %for.cond10
  call void @llvm.dbg.declare(metadata i32* %variance, metadata !143, metadata !DIExpression()), !dbg !144
  %76 = load i32, i32* @x.1
  %77 = load i32, i32* @y.2
  %78 = sub i32 %76, 1
  %79 = mul i32 %76, %78
  %80 = urem i32 %79, 2
  %81 = icmp eq i32 %80, 0
  %82 = icmp slt i32 %77, 10
  %83 = or i1 %81, %82
  br i1 %83, label %originalBB71, label %originalBB71alteredBB

originalBB71:                                     ; preds = %for.end21, %originalBB71alteredBB
  %84 = load i32, i32* %squared_diff_sum, align 4, !dbg !145
  %85 = load i32, i32* %n, align 4, !dbg !146
  %div22 = sdiv i32 %84, %85, !dbg !147
  store i32 %div22, i32* %variance, align 4, !dbg !144
  call void @llvm.dbg.declare(metadata i32* %stddev, metadata !148, metadata !DIExpression()), !dbg !149
  %86 = load i32, i32* %variance, align 4, !dbg !150
  %call23 = call i32 @isqrt(i32 %86), !dbg !151
  store i32 %call23, i32* %stddev, align 4, !dbg !149
  %87 = load i32, i32* %stddev, align 4, !dbg !152
  store i32 %87, i32* @result, align 4, !dbg !153
  %88 = load i32*, i32** %arr, align 8, !dbg !154
  %89 = bitcast i32* %88 to i8*, !dbg !154
  call void @free(i8* %89), !dbg !155
  %call24 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !156
  store i32 0, i32* %retval, align 4, !dbg !157
  %90 = load i32, i32* @x.1
  %91 = load i32, i32* @y.2
  %92 = sub i32 %90, 1
  %93 = mul i32 %90, %92
  %94 = urem i32 %93, 2
  %95 = icmp eq i32 %94, 0
  %96 = icmp slt i32 %91, 10
  %97 = or i1 %95, %96
  br i1 %97, label %originalBBpart284, label %originalBB71alteredBB

originalBBpart284:                                ; preds = %originalBB71
  br label %return, !dbg !157

return:                                           ; preds = %originalBBpart284, %if.then1, %if.then
  %98 = load i32, i32* %retval, align 4, !dbg !158
  ret i32 %98, !dbg !158

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %99 = load i32, i32* %argc.addr, align 4, !dbg !69
  %_ = shl i32 %99, 1
  %_25 = shl i32 %99, 1
  %_26 = sub i32 0, %99
  %gen = add i32 %_26, 1
  %_27 = shl i32 %99, 1
  %_28 = shl i32 %99, 1
  %subalteredBB = sub nsw i32 %99, 1, !dbg !70
  store i32 %subalteredBB, i32* %n, align 4, !dbg !68
  call void @llvm.dbg.declare(metadata !4, metadata !159, metadata !DIExpression()), !dbg !72
  %100 = load i32, i32* %n, align 4, !dbg !73
  %convalteredBB = sext i32 %100 to i64, !dbg !73
  %_29 = sub i64 0, %convalteredBB
  %gen30 = add i64 %_29, 4
  %_31 = shl i64 %convalteredBB, 4
  %_32 = sub i64 %convalteredBB, 4
  %gen33 = mul i64 %_32, 4
  %_34 = sub i64 %convalteredBB, 4
  %gen35 = mul i64 %_34, 4
  %_36 = sub i64 %convalteredBB, 4
  %gen37 = mul i64 %_36, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !74
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !75
  %101 = bitcast i8* %callalteredBB to i32*, !dbg !76
  store i32* %101, i32** %arr, align 8, !dbg !72
  %102 = load i32*, i32** %arr, align 8, !dbg !77
  %toboolalteredBB = icmp ne i32* %102, null, !dbg !77
  br label %originalBB

originalBB38alteredBB:                            ; preds = %originalBB38, %for.body13
  %103 = load i32*, i32** %arr, align 8, !dbg !130
  %104 = load i32, i32* %i9, align 4, !dbg !131
  %idxprom14alteredBB = sext i32 %104 to i64, !dbg !130
  %arrayidx15alteredBB = getelementptr inbounds i32, i32* %103, i64 %idxprom14alteredBB, !dbg !130
  %105 = load i32, i32* %arrayidx15alteredBB, align 4, !dbg !130
  %106 = load i32, i32* %mean, align 4, !dbg !132
  %_39 = shl i32 %105, %106
  %_40 = shl i32 %105, %106
  %sub16alteredBB = sub nsw i32 %105, %106, !dbg !133
  store i32 %sub16alteredBB, i32* %diff, align 4, !dbg !129
  %107 = load i32, i32* %diff, align 4, !dbg !134
  %108 = load i32, i32* %diff, align 4, !dbg !135
  %_41 = shl i32 %107, %108
  %mul17alteredBB = mul nsw i32 %107, %108, !dbg !136
  %109 = load i32, i32* %squared_diff_sum, align 4, !dbg !137
  %_42 = shl i32 %109, %mul17alteredBB
  %_43 = sub i32 %109, %mul17alteredBB
  %gen44 = mul i32 %_43, %mul17alteredBB
  %_45 = sub i32 0, %109
  %gen46 = add i32 %_45, %mul17alteredBB
  %_47 = sub i32 %109, %mul17alteredBB
  %gen48 = mul i32 %_47, %mul17alteredBB
  %_49 = sub i32 %109, %mul17alteredBB
  %gen50 = mul i32 %_49, %mul17alteredBB
  %_51 = shl i32 %109, %mul17alteredBB
  %_52 = shl i32 %109, %mul17alteredBB
  %_53 = sub i32 %109, %mul17alteredBB
  %gen54 = mul i32 %_53, %mul17alteredBB
  %_55 = shl i32 %109, %mul17alteredBB
  %add18alteredBB = add nsw i32 %109, %mul17alteredBB, !dbg !137
  store i32 %add18alteredBB, i32* %squared_diff_sum, align 4, !dbg !137
  br label %originalBB38

originalBB59alteredBB:                            ; preds = %originalBB59, %for.inc19
  %110 = load i32, i32* %i9, align 4, !dbg !139
  %_60 = sub i32 0, %110
  %gen61 = add i32 %_60, 1
  %_62 = shl i32 %110, 1
  %_63 = shl i32 %110, 1
  %_64 = sub i32 %110, 1
  %gen65 = mul i32 %_64, 1
  %_66 = sub i32 %110, 1
  %gen67 = mul i32 %_66, 1
  %inc20alteredBB = add nsw i32 %110, 1, !dbg !139
  store i32 %inc20alteredBB, i32* %i9, align 4, !dbg !139
  br label %originalBB59

originalBB71alteredBB:                            ; preds = %originalBB71, %for.end21
  %111 = load i32, i32* %squared_diff_sum, align 4, !dbg !145
  %112 = load i32, i32* %n, align 4, !dbg !146
  %_72 = sub i32 0, %111
  %gen73 = add i32 %_72, %112
  %_74 = sub i32 0, %111
  %gen75 = add i32 %_74, %112
  %_76 = shl i32 %111, %112
  %_77 = sub i32 %111, %112
  %gen78 = mul i32 %_77, %112
  %_79 = sub i32 %111, %112
  %gen80 = mul i32 %_79, %112
  %_81 = sub i32 %111, %112
  %gen82 = mul i32 %_81, %112
  %div22alteredBB = sdiv i32 %111, %112, !dbg !147
  store i32 %div22alteredBB, i32* %variance, align 4, !dbg !144
  call void @llvm.dbg.declare(metadata !4, metadata !165, metadata !DIExpression()), !dbg !149
  %113 = load i32, i32* %variance, align 4, !dbg !150
  %call23alteredBB = call i32 @isqrt(i32 %113), !dbg !151
  store i32 %call23alteredBB, i32* %stddev, align 4, !dbg !149
  %114 = load i32, i32* %stddev, align 4, !dbg !152
  store i32 %114, i32* @result, align 4, !dbg !153
  %115 = load i32*, i32** %arr, align 8, !dbg !154
  %116 = bitcast i32* %115 to i8*, !dbg !154
  call void @free(i8* %116), !dbg !155
  %call24alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !156
  store i32 0, i32* %retval, align 4, !dbg !157
  br label %originalBB71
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
!159 = !DILocalVariable(name: "arr", scope: !160, file: !9, line: 43, type: !6)
!160 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 37, type: !52, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !161, retainedNodes: !4)
!161 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !162, splitDebugInlining: false, nameTableKind: None)
!162 = !{!163}
!163 = !DIGlobalVariableExpression(var: !164, expr: !DIExpression())
!164 = distinct !DIGlobalVariable(name: "result", scope: !161, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!165 = !DILocalVariable(name: "stddev", scope: !166, file: !9, line: 64, type: !7)
!166 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 37, type: !52, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !167, retainedNodes: !4)
!167 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !168, splitDebugInlining: false, nameTableKind: None)
!168 = !{!169}
!169 = !DIGlobalVariableExpression(var: !170, expr: !DIExpression())
!170 = distinct !DIGlobalVariable(name: "result", scope: !167, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)

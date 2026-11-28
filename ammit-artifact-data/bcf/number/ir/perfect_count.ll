; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_perfect(i32 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp sle i32 %0, 1, !dbg !19
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @x
  %2 = load i32, i32* @y
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then, %originalBBalteredBB
  store i32 0, i32* %retval, align 4, !dbg !21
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
  br label %return, !dbg !21

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !23, metadata !DIExpression()), !dbg !24
  store i32 1, i32* %sum, align 4, !dbg !24
  call void @llvm.dbg.declare(metadata i32* %i, metadata !25, metadata !DIExpression()), !dbg !27
  store i32 2, i32* %i, align 4, !dbg !27
  br label %for.cond, !dbg !28

for.cond:                                         ; preds = %for.inc, %if.end
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB11, label %originalBB11alteredBB

originalBB11:                                     ; preds = %for.cond, %originalBB11alteredBB
  %25 = load i32, i32* %i, align 4, !dbg !29
  %26 = load i32, i32* %i, align 4, !dbg !31
  %mul = mul nsw i32 %25, %26, !dbg !32
  %27 = load i32, i32* %n.addr, align 4, !dbg !33
  %cmp1 = icmp sle i32 %mul, %27, !dbg !34
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 %28, 1
  %31 = mul i32 %28, %30
  %32 = urem i32 %31, 2
  %33 = icmp eq i32 %32, 0
  %34 = icmp slt i32 %29, 10
  %35 = or i1 %33, %34
  br i1 %35, label %originalBBpart220, label %originalBB11alteredBB

originalBBpart220:                                ; preds = %originalBB11
  br i1 %cmp1, label %for.body, label %for.end, !dbg !35

for.body:                                         ; preds = %originalBBpart220
  %36 = load i32, i32* %n.addr, align 4, !dbg !36
  %37 = load i32, i32* %i, align 4, !dbg !39
  %rem = srem i32 %36, %37, !dbg !40
  %cmp2 = icmp eq i32 %rem, 0, !dbg !41
  br i1 %cmp2, label %if.then3, label %if.end9, !dbg !42

if.then3:                                         ; preds = %for.body
  %38 = load i32, i32* @x
  %39 = load i32, i32* @y
  %40 = sub i32 %38, 1
  %41 = mul i32 %38, %40
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %39, 10
  %45 = or i1 %43, %44
  br i1 %45, label %originalBB22, label %originalBB22alteredBB

originalBB22:                                     ; preds = %if.then3, %originalBB22alteredBB
  %46 = load i32, i32* %i, align 4, !dbg !43
  %47 = load i32, i32* %sum, align 4, !dbg !45
  %add = add nsw i32 %47, %46, !dbg !45
  store i32 %add, i32* %sum, align 4, !dbg !45
  %48 = load i32, i32* %i, align 4, !dbg !46
  %49 = load i32, i32* %n.addr, align 4, !dbg !48
  %50 = load i32, i32* %i, align 4, !dbg !49
  %div = sdiv i32 %49, %50, !dbg !50
  %cmp4 = icmp ne i32 %48, %div, !dbg !51
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart235, label %originalBB22alteredBB

originalBBpart235:                                ; preds = %originalBB22
  br i1 %cmp4, label %if.then5, label %if.end8, !dbg !52

if.then5:                                         ; preds = %originalBBpart235
  %59 = load i32, i32* %n.addr, align 4, !dbg !53
  %60 = load i32, i32* %i, align 4, !dbg !55
  %div6 = sdiv i32 %59, %60, !dbg !56
  %61 = load i32, i32* %sum, align 4, !dbg !57
  %add7 = add nsw i32 %61, %div6, !dbg !57
  store i32 %add7, i32* %sum, align 4, !dbg !57
  br label %if.end8, !dbg !58

if.end8:                                          ; preds = %if.then5, %originalBBpart235
  br label %if.end9, !dbg !59

if.end9:                                          ; preds = %if.end8, %for.body
  %62 = load i32, i32* @x
  %63 = load i32, i32* @y
  %64 = sub i32 %62, 1
  %65 = mul i32 %62, %64
  %66 = urem i32 %65, 2
  %67 = icmp eq i32 %66, 0
  %68 = icmp slt i32 %63, 10
  %69 = or i1 %67, %68
  br i1 %69, label %originalBB37, label %originalBB37alteredBB

originalBB37:                                     ; preds = %if.end9, %originalBB37alteredBB
  %70 = load i32, i32* @x
  %71 = load i32, i32* @y
  %72 = sub i32 %70, 1
  %73 = mul i32 %70, %72
  %74 = urem i32 %73, 2
  %75 = icmp eq i32 %74, 0
  %76 = icmp slt i32 %71, 10
  %77 = or i1 %75, %76
  br i1 %77, label %originalBBpart239, label %originalBB37alteredBB

originalBBpart239:                                ; preds = %originalBB37
  br label %for.inc, !dbg !60

for.inc:                                          ; preds = %originalBBpart239
  %78 = load i32, i32* %i, align 4, !dbg !61
  %inc = add nsw i32 %78, 1, !dbg !61
  store i32 %inc, i32* %i, align 4, !dbg !61
  br label %for.cond, !dbg !62, !llvm.loop !63

for.end:                                          ; preds = %originalBBpart220
  %79 = load i32, i32* %sum, align 4, !dbg !65
  %80 = load i32, i32* %n.addr, align 4, !dbg !66
  %cmp10 = icmp eq i32 %79, %80, !dbg !67
  %conv = zext i1 %cmp10 to i32, !dbg !67
  store i32 %conv, i32* %retval, align 4, !dbg !68
  br label %return, !dbg !68

return:                                           ; preds = %for.end, %originalBBpart2
  %81 = load i32, i32* @x
  %82 = load i32, i32* @y
  %83 = sub i32 %81, 1
  %84 = mul i32 %81, %83
  %85 = urem i32 %84, 2
  %86 = icmp eq i32 %85, 0
  %87 = icmp slt i32 %82, 10
  %88 = or i1 %86, %87
  br i1 %88, label %originalBB41, label %originalBB41alteredBB

originalBB41:                                     ; preds = %return, %originalBB41alteredBB
  %89 = load i32, i32* %retval, align 4, !dbg !69
  %90 = load i32, i32* @x
  %91 = load i32, i32* @y
  %92 = sub i32 %90, 1
  %93 = mul i32 %90, %92
  %94 = urem i32 %93, 2
  %95 = icmp eq i32 %94, 0
  %96 = icmp slt i32 %91, 10
  %97 = or i1 %95, %96
  br i1 %97, label %originalBBpart243, label %originalBB41alteredBB

originalBBpart243:                                ; preds = %originalBB41
  ret i32 %89, !dbg !69

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 0, i32* %retval, align 4, !dbg !21
  br label %originalBB

originalBB11alteredBB:                            ; preds = %originalBB11, %for.cond
  %98 = load i32, i32* %i, align 4, !dbg !29
  %99 = load i32, i32* %i, align 4, !dbg !31
  %_ = sub i32 %98, %99
  %gen = mul i32 %_, %99
  %_12 = sub i32 0, %98
  %gen13 = add i32 %_12, %99
  %_14 = sub i32 %98, %99
  %gen15 = mul i32 %_14, %99
  %_16 = shl i32 %98, %99
  %_17 = sub i32 0, %98
  %gen18 = add i32 %_17, %99
  %mulalteredBB = mul nsw i32 %98, %99, !dbg !32
  %100 = load i32, i32* %n.addr, align 4, !dbg !33
  %cmp1alteredBB = icmp sle i32 %mulalteredBB, %100, !dbg !34
  br label %originalBB11

originalBB22alteredBB:                            ; preds = %originalBB22, %if.then3
  %101 = load i32, i32* %i, align 4, !dbg !43
  %102 = load i32, i32* %sum, align 4, !dbg !45
  %_23 = sub i32 0, %102
  %gen24 = add i32 %_23, %101
  %_25 = sub i32 0, %102
  %gen26 = add i32 %_25, %101
  %_27 = shl i32 %102, %101
  %addalteredBB = add nsw i32 %102, %101, !dbg !45
  store i32 %addalteredBB, i32* %sum, align 4, !dbg !45
  %103 = load i32, i32* %i, align 4, !dbg !46
  %104 = load i32, i32* %n.addr, align 4, !dbg !48
  %105 = load i32, i32* %i, align 4, !dbg !49
  %_28 = sub i32 %104, %105
  %gen29 = mul i32 %_28, %105
  %_30 = sub i32 %104, %105
  %gen31 = mul i32 %_30, %105
  %_32 = sub i32 %104, %105
  %gen33 = mul i32 %_32, %105
  %divalteredBB = sdiv i32 %104, %105, !dbg !50
  %cmp4alteredBB = icmp ne i32 %103, %divalteredBB, !dbg !51
  br label %originalBB22

originalBB37alteredBB:                            ; preds = %originalBB37, %if.end9
  br label %originalBB37

originalBB41alteredBB:                            ; preds = %originalBB41, %return
  %106 = load i32, i32* %retval, align 4, !dbg !69
  br label %originalBB41
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !70 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %perfect_count = alloca i32, align 4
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
  %1 = load i32, i32* @x.1
  %2 = load i32, i32* @y.2
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then, %originalBBalteredBB
  store i32 1, i32* %retval, align 4, !dbg !84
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
  br label %return, !dbg !84

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %perfect_count, metadata !86, metadata !DIExpression()), !dbg !87
  store i32 0, i32* %perfect_count, align 4, !dbg !87
  call void @llvm.dbg.declare(metadata i32* %i, metadata !88, metadata !DIExpression()), !dbg !90
  store i32 1, i32* %i, align 4, !dbg !90
  br label %for.cond, !dbg !91

for.cond:                                         ; preds = %originalBBpart213, %if.end
  %17 = load i32, i32* %i, align 4, !dbg !92
  %18 = load i32, i32* %argc.addr, align 4, !dbg !94
  %cmp1 = icmp slt i32 %17, %18, !dbg !95
  br i1 %cmp1, label %for.body, label %for.end, !dbg !96

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !97, metadata !DIExpression()), !dbg !99
  %19 = load i32, i32* @x.1
  %20 = load i32, i32* @y.2
  %21 = sub i32 %19, 1
  %22 = mul i32 %19, %21
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %20, 10
  %26 = or i1 %24, %25
  br i1 %26, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %for.body, %originalBB7alteredBB
  %27 = load i8**, i8*** %argv.addr, align 8, !dbg !100
  %28 = load i32, i32* %i, align 4, !dbg !101
  %idxprom = sext i32 %28 to i64, !dbg !100
  %arrayidx = getelementptr inbounds i8*, i8** %27, i64 %idxprom, !dbg !100
  %29 = load i8*, i8** %arrayidx, align 8, !dbg !100
  %call = call i32 @atoi(i8* %29), !dbg !102
  store i32 %call, i32* %value, align 4, !dbg !99
  %30 = load i32, i32* %value, align 4, !dbg !103
  %call2 = call i32 @is_perfect(i32 %30), !dbg !105
  %tobool = icmp ne i32 %call2, 0, !dbg !105
  %31 = load i32, i32* @x.1
  %32 = load i32, i32* @y.2
  %33 = sub i32 %31, 1
  %34 = mul i32 %31, %33
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %32, 10
  %38 = or i1 %36, %37
  br i1 %38, label %originalBBpart29, label %originalBB7alteredBB

originalBBpart29:                                 ; preds = %originalBB7
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !106

if.then3:                                         ; preds = %originalBBpart29
  %39 = load i32, i32* %perfect_count, align 4, !dbg !107
  %inc = add nsw i32 %39, 1, !dbg !107
  store i32 %inc, i32* %perfect_count, align 4, !dbg !107
  br label %if.end4, !dbg !109

if.end4:                                          ; preds = %if.then3, %originalBBpart29
  br label %for.inc, !dbg !110

for.inc:                                          ; preds = %if.end4
  %40 = load i32, i32* @x.1
  %41 = load i32, i32* @y.2
  %42 = sub i32 %40, 1
  %43 = mul i32 %40, %42
  %44 = urem i32 %43, 2
  %45 = icmp eq i32 %44, 0
  %46 = icmp slt i32 %41, 10
  %47 = or i1 %45, %46
  br i1 %47, label %originalBB11, label %originalBB11alteredBB

originalBB11:                                     ; preds = %for.inc, %originalBB11alteredBB
  %48 = load i32, i32* %i, align 4, !dbg !111
  %inc5 = add nsw i32 %48, 1, !dbg !111
  store i32 %inc5, i32* %i, align 4, !dbg !111
  %49 = load i32, i32* @x.1
  %50 = load i32, i32* @y.2
  %51 = sub i32 %49, 1
  %52 = mul i32 %49, %51
  %53 = urem i32 %52, 2
  %54 = icmp eq i32 %53, 0
  %55 = icmp slt i32 %50, 10
  %56 = or i1 %54, %55
  br i1 %56, label %originalBBpart213, label %originalBB11alteredBB

originalBBpart213:                                ; preds = %originalBB11
  br label %for.cond, !dbg !112, !llvm.loop !113

for.end:                                          ; preds = %for.cond
  %57 = load i32, i32* @x.1
  %58 = load i32, i32* @y.2
  %59 = sub i32 %57, 1
  %60 = mul i32 %57, %59
  %61 = urem i32 %60, 2
  %62 = icmp eq i32 %61, 0
  %63 = icmp slt i32 %58, 10
  %64 = or i1 %62, %63
  br i1 %64, label %originalBB15, label %originalBB15alteredBB

originalBB15:                                     ; preds = %for.end, %originalBB15alteredBB
  %65 = load i32, i32* %perfect_count, align 4, !dbg !115
  store i32 %65, i32* @result, align 4, !dbg !116
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !117
  store i32 0, i32* %retval, align 4, !dbg !118
  %66 = load i32, i32* @x.1
  %67 = load i32, i32* @y.2
  %68 = sub i32 %66, 1
  %69 = mul i32 %66, %68
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %67, 10
  %73 = or i1 %71, %72
  br i1 %73, label %originalBBpart217, label %originalBB15alteredBB

originalBBpart217:                                ; preds = %originalBB15
  br label %return, !dbg !118

return:                                           ; preds = %originalBBpart217, %originalBBpart2
  %74 = load i32, i32* %retval, align 4, !dbg !119
  ret i32 %74, !dbg !119

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !84
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %for.body
  %75 = load i8**, i8*** %argv.addr, align 8, !dbg !100
  %76 = load i32, i32* %i, align 4, !dbg !101
  %idxpromalteredBB = sext i32 %76 to i64, !dbg !100
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %75, i64 %idxpromalteredBB, !dbg !100
  %77 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !100
  %callalteredBB = call i32 @atoi(i8* %77), !dbg !102
  store i32 %callalteredBB, i32* %value, align 4, !dbg !99
  %78 = load i32, i32* %value, align 4, !dbg !103
  %call2alteredBB = call i32 @is_perfect(i32 %78), !dbg !105
  %toboolalteredBB = icmp ne i32 %call2alteredBB, 0, !dbg !105
  br label %originalBB7

originalBB11alteredBB:                            ; preds = %originalBB11, %for.inc
  %79 = load i32, i32* %i, align 4, !dbg !111
  %_ = sub i32 %79, 1
  %gen = mul i32 %_, 1
  %inc5alteredBB = add nsw i32 %79, 1, !dbg !111
  store i32 %inc5alteredBB, i32* %i, align 4, !dbg !111
  br label %originalBB11

originalBB15alteredBB:                            ; preds = %originalBB15, %for.end
  %80 = load i32, i32* %perfect_count, align 4, !dbg !115
  store i32 %80, i32* @result, align 4, !dbg !116
  %call6alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !117
  store i32 0, i32* %retval, align 4, !dbg !118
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/perfect_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_perfect", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!16 = !DILocation(line: 26, column: 20, scope: !12)
!17 = !DILocation(line: 27, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!19 = !DILocation(line: 27, column: 11, scope: !18)
!20 = !DILocation(line: 27, column: 9, scope: !12)
!21 = !DILocation(line: 28, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 27, column: 17)
!23 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 30, type: !7)
!24 = !DILocation(line: 30, column: 9, scope: !12)
!25 = !DILocalVariable(name: "i", scope: !26, file: !6, line: 31, type: !7)
!26 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 5)
!27 = !DILocation(line: 31, column: 14, scope: !26)
!28 = !DILocation(line: 31, column: 10, scope: !26)
!29 = !DILocation(line: 31, column: 21, scope: !30)
!30 = distinct !DILexicalBlock(scope: !26, file: !6, line: 31, column: 5)
!31 = !DILocation(line: 31, column: 25, scope: !30)
!32 = !DILocation(line: 31, column: 23, scope: !30)
!33 = !DILocation(line: 31, column: 30, scope: !30)
!34 = !DILocation(line: 31, column: 27, scope: !30)
!35 = !DILocation(line: 31, column: 5, scope: !26)
!36 = !DILocation(line: 32, column: 13, scope: !37)
!37 = distinct !DILexicalBlock(scope: !38, file: !6, line: 32, column: 13)
!38 = distinct !DILexicalBlock(scope: !30, file: !6, line: 31, column: 38)
!39 = !DILocation(line: 32, column: 17, scope: !37)
!40 = !DILocation(line: 32, column: 15, scope: !37)
!41 = !DILocation(line: 32, column: 19, scope: !37)
!42 = !DILocation(line: 32, column: 13, scope: !38)
!43 = !DILocation(line: 33, column: 20, scope: !44)
!44 = distinct !DILexicalBlock(scope: !37, file: !6, line: 32, column: 25)
!45 = !DILocation(line: 33, column: 17, scope: !44)
!46 = !DILocation(line: 34, column: 17, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !6, line: 34, column: 17)
!48 = !DILocation(line: 34, column: 22, scope: !47)
!49 = !DILocation(line: 34, column: 26, scope: !47)
!50 = !DILocation(line: 34, column: 24, scope: !47)
!51 = !DILocation(line: 34, column: 19, scope: !47)
!52 = !DILocation(line: 34, column: 17, scope: !44)
!53 = !DILocation(line: 35, column: 24, scope: !54)
!54 = distinct !DILexicalBlock(scope: !47, file: !6, line: 34, column: 29)
!55 = !DILocation(line: 35, column: 28, scope: !54)
!56 = !DILocation(line: 35, column: 26, scope: !54)
!57 = !DILocation(line: 35, column: 21, scope: !54)
!58 = !DILocation(line: 36, column: 13, scope: !54)
!59 = !DILocation(line: 37, column: 9, scope: !44)
!60 = !DILocation(line: 38, column: 5, scope: !38)
!61 = !DILocation(line: 31, column: 34, scope: !30)
!62 = !DILocation(line: 31, column: 5, scope: !30)
!63 = distinct !{!63, !35, !64}
!64 = !DILocation(line: 38, column: 5, scope: !26)
!65 = !DILocation(line: 39, column: 12, scope: !12)
!66 = !DILocation(line: 39, column: 19, scope: !12)
!67 = !DILocation(line: 39, column: 16, scope: !12)
!68 = !DILocation(line: 39, column: 5, scope: !12)
!69 = !DILocation(line: 40, column: 1, scope: !12)
!70 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !71, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!71 = !DISubroutineType(types: !72)
!72 = !{!7, !7, !73}
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!74 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 64)
!75 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!76 = !DILocalVariable(name: "argc", arg: 1, scope: !70, file: !6, line: 42, type: !7)
!77 = !DILocation(line: 42, column: 14, scope: !70)
!78 = !DILocalVariable(name: "argv", arg: 2, scope: !70, file: !6, line: 42, type: !73)
!79 = !DILocation(line: 42, column: 26, scope: !70)
!80 = !DILocation(line: 43, column: 9, scope: !81)
!81 = distinct !DILexicalBlock(scope: !70, file: !6, line: 43, column: 9)
!82 = !DILocation(line: 43, column: 14, scope: !81)
!83 = !DILocation(line: 43, column: 9, scope: !70)
!84 = !DILocation(line: 44, column: 9, scope: !85)
!85 = distinct !DILexicalBlock(scope: !81, file: !6, line: 43, column: 20)
!86 = !DILocalVariable(name: "perfect_count", scope: !70, file: !6, line: 47, type: !7)
!87 = !DILocation(line: 47, column: 9, scope: !70)
!88 = !DILocalVariable(name: "i", scope: !89, file: !6, line: 49, type: !7)
!89 = distinct !DILexicalBlock(scope: !70, file: !6, line: 49, column: 5)
!90 = !DILocation(line: 49, column: 14, scope: !89)
!91 = !DILocation(line: 49, column: 10, scope: !89)
!92 = !DILocation(line: 49, column: 21, scope: !93)
!93 = distinct !DILexicalBlock(scope: !89, file: !6, line: 49, column: 5)
!94 = !DILocation(line: 49, column: 25, scope: !93)
!95 = !DILocation(line: 49, column: 23, scope: !93)
!96 = !DILocation(line: 49, column: 5, scope: !89)
!97 = !DILocalVariable(name: "value", scope: !98, file: !6, line: 50, type: !7)
!98 = distinct !DILexicalBlock(scope: !93, file: !6, line: 49, column: 36)
!99 = !DILocation(line: 50, column: 13, scope: !98)
!100 = !DILocation(line: 50, column: 26, scope: !98)
!101 = !DILocation(line: 50, column: 31, scope: !98)
!102 = !DILocation(line: 50, column: 21, scope: !98)
!103 = !DILocation(line: 51, column: 24, scope: !104)
!104 = distinct !DILexicalBlock(scope: !98, file: !6, line: 51, column: 13)
!105 = !DILocation(line: 51, column: 13, scope: !104)
!106 = !DILocation(line: 51, column: 13, scope: !98)
!107 = !DILocation(line: 52, column: 26, scope: !108)
!108 = distinct !DILexicalBlock(scope: !104, file: !6, line: 51, column: 32)
!109 = !DILocation(line: 53, column: 9, scope: !108)
!110 = !DILocation(line: 54, column: 5, scope: !98)
!111 = !DILocation(line: 49, column: 31, scope: !93)
!112 = !DILocation(line: 49, column: 5, scope: !93)
!113 = distinct !{!113, !96, !114}
!114 = !DILocation(line: 54, column: 5, scope: !89)
!115 = !DILocation(line: 56, column: 14, scope: !70)
!116 = !DILocation(line: 56, column: 12, scope: !70)
!117 = !DILocation(line: 58, column: 5, scope: !70)
!118 = !DILocation(line: 60, column: 5, scope: !70)
!119 = !DILocation(line: 61, column: 1, scope: !70)

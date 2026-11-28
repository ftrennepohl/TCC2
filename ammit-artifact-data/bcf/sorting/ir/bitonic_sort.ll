; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bitonic_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bitonic_sort.c"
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
@x.5 = common global i32 0
@y.6 = common global i32 0
@x.7 = common global i32 0
@y.8 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  %cmp = icmp sle i32 %0, 1, !dbg !27
  br i1 %cmp, label %if.then, label %if.end, !dbg !28

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !29
  br label %return, !dbg !29

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %1 = load i32, i32* %argc.addr, align 4, !dbg !32
  %sub = sub nsw i32 %1, 1, !dbg !33
  store i32 %sub, i32* %n, align 4, !dbg !31
  %2 = load i32, i32* %n, align 4, !dbg !34
  %call = call i32 @is_power_of_two(i32 %2), !dbg !36
  %tobool = icmp ne i32 %call, 0, !dbg !36
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !37

if.then1:                                         ; preds = %if.end
  %3 = load i32, i32* @x
  %4 = load i32, i32* @y
  %5 = sub i32 %3, 1
  %6 = mul i32 %3, %5
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  %9 = icmp slt i32 %4, 10
  %10 = or i1 %8, %9
  br i1 %10, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then1, %originalBBalteredBB
  store i32 1, i32* %retval, align 4, !dbg !38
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
  br label %return, !dbg !38

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32** %data, metadata !40, metadata !DIExpression()), !dbg !41
  %19 = load i32, i32* %n, align 4, !dbg !42
  %conv = sext i32 %19 to i64, !dbg !43
  %mul = mul i64 %conv, 4, !dbg !44
  %call3 = call i8* @malloc(i64 %mul), !dbg !45
  %20 = bitcast i8* %call3 to i32*, !dbg !46
  store i32* %20, i32** %data, align 8, !dbg !41
  %21 = load i32*, i32** %data, align 8, !dbg !47
  %tobool4 = icmp ne i32* %21, null, !dbg !47
  br i1 %tobool4, label %if.end6, label %if.then5, !dbg !49

if.then5:                                         ; preds = %if.end2
  store i32 1, i32* %retval, align 4, !dbg !50
  br label %return, !dbg !50

if.end6:                                          ; preds = %if.end2
  call void @llvm.dbg.declare(metadata i32* %i, metadata !51, metadata !DIExpression()), !dbg !53
  store i32 0, i32* %i, align 4, !dbg !53
  br label %for.cond, !dbg !54

for.cond:                                         ; preds = %originalBBpart222, %if.end6
  %22 = load i32, i32* %i, align 4, !dbg !55
  %23 = load i32, i32* %n, align 4, !dbg !57
  %cmp7 = icmp slt i32 %22, %23, !dbg !58
  br i1 %cmp7, label %for.body, label %for.end, !dbg !59

for.body:                                         ; preds = %for.cond
  %24 = load i8**, i8*** %argv.addr, align 8, !dbg !60
  %25 = load i32, i32* %i, align 4, !dbg !62
  %add = add nsw i32 %25, 1, !dbg !63
  %idxprom = sext i32 %add to i64, !dbg !60
  %arrayidx = getelementptr inbounds i8*, i8** %24, i64 %idxprom, !dbg !60
  %26 = load i8*, i8** %arrayidx, align 8, !dbg !60
  %call9 = call i32 @atoi(i8* %26), !dbg !64
  %27 = load i32*, i32** %data, align 8, !dbg !65
  %28 = load i32, i32* %i, align 4, !dbg !66
  %idxprom10 = sext i32 %28 to i64, !dbg !65
  %arrayidx11 = getelementptr inbounds i32, i32* %27, i64 %idxprom10, !dbg !65
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !67
  br label %for.inc, !dbg !68

for.inc:                                          ; preds = %for.body
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 %29, 1
  %32 = mul i32 %29, %31
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %30, 10
  %36 = or i1 %34, %35
  br i1 %36, label %originalBB14, label %originalBB14alteredBB

originalBB14:                                     ; preds = %for.inc, %originalBB14alteredBB
  %37 = load i32, i32* %i, align 4, !dbg !69
  %inc = add nsw i32 %37, 1, !dbg !69
  store i32 %inc, i32* %i, align 4, !dbg !69
  %38 = load i32, i32* @x
  %39 = load i32, i32* @y
  %40 = sub i32 %38, 1
  %41 = mul i32 %38, %40
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %39, 10
  %45 = or i1 %43, %44
  br i1 %45, label %originalBBpart222, label %originalBB14alteredBB

originalBBpart222:                                ; preds = %originalBB14
  br label %for.cond, !dbg !70, !llvm.loop !71

for.end:                                          ; preds = %for.cond
  %46 = load i32, i32* @x
  %47 = load i32, i32* @y
  %48 = sub i32 %46, 1
  %49 = mul i32 %46, %48
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %47, 10
  %53 = or i1 %51, %52
  br i1 %53, label %originalBB24, label %originalBB24alteredBB

originalBB24:                                     ; preds = %for.end, %originalBB24alteredBB
  %54 = load i32*, i32** %data, align 8, !dbg !73
  %55 = load i32, i32* %n, align 4, !dbg !74
  call void @bitonic_sort(i32* %54, i32 0, i32 %55, i32 1), !dbg !75
  %56 = load i32*, i32** %data, align 8, !dbg !76
  %arrayidx12 = getelementptr inbounds i32, i32* %56, i64 0, !dbg !76
  %57 = load i32, i32* %arrayidx12, align 4, !dbg !76
  store i32 %57, i32* @result, align 4, !dbg !77
  %58 = load i32*, i32** %data, align 8, !dbg !78
  %59 = bitcast i32* %58 to i8*, !dbg !78
  call void @free(i8* %59), !dbg !79
  %call13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !80
  store i32 0, i32* %retval, align 4, !dbg !81
  %60 = load i32, i32* @x
  %61 = load i32, i32* @y
  %62 = sub i32 %60, 1
  %63 = mul i32 %60, %62
  %64 = urem i32 %63, 2
  %65 = icmp eq i32 %64, 0
  %66 = icmp slt i32 %61, 10
  %67 = or i1 %65, %66
  br i1 %67, label %originalBBpart226, label %originalBB24alteredBB

originalBBpart226:                                ; preds = %originalBB24
  br label %return, !dbg !81

return:                                           ; preds = %originalBBpart226, %if.then5, %originalBBpart2, %if.then
  %68 = load i32, i32* @x
  %69 = load i32, i32* @y
  %70 = sub i32 %68, 1
  %71 = mul i32 %68, %70
  %72 = urem i32 %71, 2
  %73 = icmp eq i32 %72, 0
  %74 = icmp slt i32 %69, 10
  %75 = or i1 %73, %74
  br i1 %75, label %originalBB28, label %originalBB28alteredBB

originalBB28:                                     ; preds = %return, %originalBB28alteredBB
  %76 = load i32, i32* %retval, align 4, !dbg !82
  %77 = load i32, i32* @x
  %78 = load i32, i32* @y
  %79 = sub i32 %77, 1
  %80 = mul i32 %77, %79
  %81 = urem i32 %80, 2
  %82 = icmp eq i32 %81, 0
  %83 = icmp slt i32 %78, 10
  %84 = or i1 %82, %83
  br i1 %84, label %originalBBpart230, label %originalBB28alteredBB

originalBBpart230:                                ; preds = %originalBB28
  ret i32 %76, !dbg !82

originalBBalteredBB:                              ; preds = %originalBB, %if.then1
  store i32 1, i32* %retval, align 4, !dbg !38
  br label %originalBB

originalBB14alteredBB:                            ; preds = %originalBB14, %for.inc
  %85 = load i32, i32* %i, align 4, !dbg !69
  %_ = sub i32 0, %85
  %gen = add i32 %_, 1
  %_15 = shl i32 %85, 1
  %_16 = shl i32 %85, 1
  %_17 = sub i32 %85, 1
  %gen18 = mul i32 %_17, 1
  %_19 = sub i32 0, %85
  %gen20 = add i32 %_19, 1
  %incalteredBB = add nsw i32 %85, 1, !dbg !69
  store i32 %incalteredBB, i32* %i, align 4, !dbg !69
  br label %originalBB14

originalBB24alteredBB:                            ; preds = %originalBB24, %for.end
  %86 = load i32*, i32** %data, align 8, !dbg !73
  %87 = load i32, i32* %n, align 4, !dbg !74
  call void @bitonic_sort(i32* %86, i32 0, i32 %87, i32 1), !dbg !75
  %88 = load i32*, i32** %data, align 8, !dbg !76
  %arrayidx12alteredBB = getelementptr inbounds i32, i32* %88, i64 0, !dbg !76
  %89 = load i32, i32* %arrayidx12alteredBB, align 4, !dbg !76
  store i32 %89, i32* @result, align 4, !dbg !77
  %90 = load i32*, i32** %data, align 8, !dbg !78
  %91 = bitcast i32* %90 to i8*, !dbg !78
  call void @free(i8* %91), !dbg !79
  %call13alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !80
  store i32 0, i32* %retval, align 4, !dbg !81
  br label %originalBB24

originalBB28alteredBB:                            ; preds = %originalBB28, %return
  %92 = load i32, i32* %retval, align 4, !dbg !82
  br label %originalBB28
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define internal i32 @is_power_of_two(i32 %n) #0 !dbg !83 {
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
  %n.addr = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !86, metadata !DIExpression()), !dbg !87
  %8 = load i32, i32* %n.addr, align 4, !dbg !88
  %cmp = icmp sgt i32 %8, 0, !dbg !89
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
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !90

land.rhs:                                         ; preds = %originalBBpart2
  %17 = load i32, i32* %n.addr, align 4, !dbg !91
  %18 = load i32, i32* %n.addr, align 4, !dbg !92
  %sub = sub nsw i32 %18, 1, !dbg !93
  %and = and i32 %17, %sub, !dbg !94
  %cmp1 = icmp eq i32 %and, 0, !dbg !95
  br label %land.end

land.end:                                         ; preds = %land.rhs, %originalBBpart2
  %19 = phi i1 [ false, %originalBBpart2 ], [ %cmp1, %land.rhs ], !dbg !96
  %20 = load i32, i32* @x.1
  %21 = load i32, i32* @y.2
  %22 = sub i32 %20, 1
  %23 = mul i32 %20, %22
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %21, 10
  %27 = or i1 %25, %26
  br i1 %27, label %originalBB2, label %originalBB2alteredBB

originalBB2:                                      ; preds = %land.end, %originalBB2alteredBB
  %land.ext = zext i1 %19 to i32, !dbg !90
  %28 = load i32, i32* @x.1
  %29 = load i32, i32* @y.2
  %30 = sub i32 %28, 1
  %31 = mul i32 %28, %30
  %32 = urem i32 %31, 2
  %33 = icmp eq i32 %32, 0
  %34 = icmp slt i32 %29, 10
  %35 = or i1 %33, %34
  br i1 %35, label %originalBBpart24, label %originalBB2alteredBB

originalBBpart24:                                 ; preds = %originalBB2
  ret i32 %land.ext, !dbg !97

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %n.addralteredBB = alloca i32, align 4
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !98, metadata !DIExpression()), !dbg !87
  %36 = load i32, i32* %n.addralteredBB, align 4, !dbg !88
  %cmpalteredBB = icmp sgt i32 %36, 0, !dbg !89
  br label %originalBB

originalBB2alteredBB:                             ; preds = %originalBB2, %land.end
  %land.extalteredBB = zext i1 %19 to i32, !dbg !90
  br label %originalBB2
}

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal void @bitonic_sort(i32* %arr, i32 %low, i32 %count, i32 %dir) #0 !dbg !104 {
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
  %arr.addr = alloca i32*, align 8
  %low.addr = alloca i32, align 4
  %count.addr = alloca i32, align 4
  %dir.addr = alloca i32, align 4
  %k = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !107, metadata !DIExpression()), !dbg !108
  store i32 %low, i32* %low.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addr, metadata !109, metadata !DIExpression()), !dbg !110
  store i32 %count, i32* %count.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addr, metadata !111, metadata !DIExpression()), !dbg !112
  store i32 %dir, i32* %dir.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %dir.addr, metadata !113, metadata !DIExpression()), !dbg !114
  %8 = load i32, i32* %count.addr, align 4, !dbg !115
  %cmp = icmp sle i32 %8, 1, !dbg !117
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !118

if.then:                                          ; preds = %originalBBpart2
  br label %return, !dbg !119

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %k, metadata !120, metadata !DIExpression()), !dbg !121
  %17 = load i32, i32* %count.addr, align 4, !dbg !122
  %div = sdiv i32 %17, 2, !dbg !123
  store i32 %div, i32* %k, align 4, !dbg !121
  %18 = load i32*, i32** %arr.addr, align 8, !dbg !124
  %19 = load i32, i32* %low.addr, align 4, !dbg !125
  %20 = load i32, i32* %k, align 4, !dbg !126
  call void @bitonic_sort(i32* %18, i32 %19, i32 %20, i32 1), !dbg !127
  %21 = load i32*, i32** %arr.addr, align 8, !dbg !128
  %22 = load i32, i32* %low.addr, align 4, !dbg !129
  %23 = load i32, i32* %k, align 4, !dbg !130
  %add = add nsw i32 %22, %23, !dbg !131
  %24 = load i32, i32* %k, align 4, !dbg !132
  call void @bitonic_sort(i32* %21, i32 %add, i32 %24, i32 0), !dbg !133
  %25 = load i32*, i32** %arr.addr, align 8, !dbg !134
  %26 = load i32, i32* %low.addr, align 4, !dbg !135
  %27 = load i32, i32* %count.addr, align 4, !dbg !136
  %28 = load i32, i32* %dir.addr, align 4, !dbg !137
  call void @bitonic_merge(i32* %25, i32 %26, i32 %27, i32 %28), !dbg !138
  br label %return, !dbg !139

return:                                           ; preds = %if.end, %if.then
  %29 = load i32, i32* @x.3
  %30 = load i32, i32* @y.4
  %31 = sub i32 %29, 1
  %32 = mul i32 %29, %31
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %30, 10
  %36 = or i1 %34, %35
  br i1 %36, label %originalBB1, label %originalBB1alteredBB

originalBB1:                                      ; preds = %return, %originalBB1alteredBB
  %37 = load i32, i32* @x.3
  %38 = load i32, i32* @y.4
  %39 = sub i32 %37, 1
  %40 = mul i32 %37, %39
  %41 = urem i32 %40, 2
  %42 = icmp eq i32 %41, 0
  %43 = icmp slt i32 %38, 10
  %44 = or i1 %42, %43
  br i1 %44, label %originalBBpart24, label %originalBB1alteredBB

originalBBpart24:                                 ; preds = %originalBB1
  ret void, !dbg !139

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %arr.addralteredBB = alloca i32*, align 8
  %low.addralteredBB = alloca i32, align 4
  %count.addralteredBB = alloca i32, align 4
  %dir.addralteredBB = alloca i32, align 4
  %kalteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !140, metadata !DIExpression()), !dbg !108
  store i32 %low, i32* %low.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addralteredBB, metadata !146, metadata !DIExpression()), !dbg !110
  store i32 %count, i32* %count.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addralteredBB, metadata !147, metadata !DIExpression()), !dbg !112
  store i32 %dir, i32* %dir.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %dir.addralteredBB, metadata !148, metadata !DIExpression()), !dbg !114
  %45 = load i32, i32* %count.addralteredBB, align 4, !dbg !115
  %cmpalteredBB = icmp sle i32 %45, 1, !dbg !117
  br label %originalBB

originalBB1alteredBB:                             ; preds = %originalBB1, %return
  br label %originalBB1
}

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define internal void @bitonic_merge(i32* %arr, i32 %low, i32 %count, i32 %dir) #0 !dbg !149 {
entry:
  %0 = load i32, i32* @x.5
  %1 = load i32, i32* @y.6
  %2 = sub i32 %0, 1
  %3 = mul i32 %0, %2
  %4 = urem i32 %3, 2
  %5 = icmp eq i32 %4, 0
  %6 = icmp slt i32 %1, 10
  %7 = or i1 %5, %6
  br i1 %7, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %entry, %originalBBalteredBB
  %arr.addr = alloca i32*, align 8
  %low.addr = alloca i32, align 4
  %count.addr = alloca i32, align 4
  %dir.addr = alloca i32, align 4
  %k = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !150, metadata !DIExpression()), !dbg !151
  store i32 %low, i32* %low.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addr, metadata !152, metadata !DIExpression()), !dbg !153
  store i32 %count, i32* %count.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addr, metadata !154, metadata !DIExpression()), !dbg !155
  store i32 %dir, i32* %dir.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %dir.addr, metadata !156, metadata !DIExpression()), !dbg !157
  %8 = load i32, i32* %count.addr, align 4, !dbg !158
  %cmp = icmp sle i32 %8, 1, !dbg !160
  %9 = load i32, i32* @x.5
  %10 = load i32, i32* @y.6
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp, label %if.then, label %if.end, !dbg !161

if.then:                                          ; preds = %originalBBpart2
  %17 = load i32, i32* @x.5
  %18 = load i32, i32* @y.6
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB23, label %originalBB23alteredBB

originalBB23:                                     ; preds = %if.then, %originalBB23alteredBB
  %25 = load i32, i32* @x.5
  %26 = load i32, i32* @y.6
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart225, label %originalBB23alteredBB

originalBBpart225:                                ; preds = %originalBB23
  br label %return, !dbg !162

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %k, metadata !163, metadata !DIExpression()), !dbg !164
  %33 = load i32, i32* %count.addr, align 4, !dbg !165
  %div = sdiv i32 %33, 2, !dbg !166
  store i32 %div, i32* %k, align 4, !dbg !164
  call void @llvm.dbg.declare(metadata i32* %i, metadata !167, metadata !DIExpression()), !dbg !169
  %34 = load i32, i32* %low.addr, align 4, !dbg !170
  store i32 %34, i32* %i, align 4, !dbg !169
  br label %for.cond, !dbg !171

for.cond:                                         ; preds = %for.inc, %if.end
  %35 = load i32, i32* %i, align 4, !dbg !172
  %36 = load i32, i32* %low.addr, align 4, !dbg !174
  %37 = load i32, i32* %k, align 4, !dbg !175
  %add = add nsw i32 %36, %37, !dbg !176
  %cmp1 = icmp slt i32 %35, %add, !dbg !177
  br i1 %cmp1, label %for.body, label %for.end, !dbg !178

for.body:                                         ; preds = %for.cond
  %38 = load i32, i32* %dir.addr, align 4, !dbg !179
  %cmp2 = icmp eq i32 %38, 1, !dbg !182
  br i1 %cmp2, label %land.lhs.true, label %lor.lhs.false, !dbg !183

land.lhs.true:                                    ; preds = %for.body
  %39 = load i32, i32* @x.5
  %40 = load i32, i32* @y.6
  %41 = sub i32 %39, 1
  %42 = mul i32 %39, %41
  %43 = urem i32 %42, 2
  %44 = icmp eq i32 %43, 0
  %45 = icmp slt i32 %40, 10
  %46 = or i1 %44, %45
  br i1 %46, label %originalBB27, label %originalBB27alteredBB

originalBB27:                                     ; preds = %land.lhs.true, %originalBB27alteredBB
  %47 = load i32*, i32** %arr.addr, align 8, !dbg !184
  %48 = load i32, i32* %i, align 4, !dbg !185
  %idxprom = sext i32 %48 to i64, !dbg !184
  %arrayidx = getelementptr inbounds i32, i32* %47, i64 %idxprom, !dbg !184
  %49 = load i32, i32* %arrayidx, align 4, !dbg !184
  %50 = load i32*, i32** %arr.addr, align 8, !dbg !186
  %51 = load i32, i32* %i, align 4, !dbg !187
  %52 = load i32, i32* %k, align 4, !dbg !188
  %add3 = add nsw i32 %51, %52, !dbg !189
  %idxprom4 = sext i32 %add3 to i64, !dbg !186
  %arrayidx5 = getelementptr inbounds i32, i32* %50, i64 %idxprom4, !dbg !186
  %53 = load i32, i32* %arrayidx5, align 4, !dbg !186
  %cmp6 = icmp sgt i32 %49, %53, !dbg !190
  %54 = load i32, i32* @x.5
  %55 = load i32, i32* @y.6
  %56 = sub i32 %54, 1
  %57 = mul i32 %54, %56
  %58 = urem i32 %57, 2
  %59 = icmp eq i32 %58, 0
  %60 = icmp slt i32 %55, 10
  %61 = or i1 %59, %60
  br i1 %61, label %originalBBpart231, label %originalBB27alteredBB

originalBBpart231:                                ; preds = %originalBB27
  br i1 %cmp6, label %if.then15, label %lor.lhs.false, !dbg !191

lor.lhs.false:                                    ; preds = %originalBBpart231, %for.body
  %62 = load i32, i32* %dir.addr, align 4, !dbg !192
  %cmp7 = icmp eq i32 %62, 0, !dbg !193
  br i1 %cmp7, label %land.lhs.true8, label %if.end21, !dbg !194

land.lhs.true8:                                   ; preds = %lor.lhs.false
  %63 = load i32*, i32** %arr.addr, align 8, !dbg !195
  %64 = load i32, i32* %i, align 4, !dbg !196
  %idxprom9 = sext i32 %64 to i64, !dbg !195
  %arrayidx10 = getelementptr inbounds i32, i32* %63, i64 %idxprom9, !dbg !195
  %65 = load i32, i32* %arrayidx10, align 4, !dbg !195
  %66 = load i32*, i32** %arr.addr, align 8, !dbg !197
  %67 = load i32, i32* %i, align 4, !dbg !198
  %68 = load i32, i32* %k, align 4, !dbg !199
  %add11 = add nsw i32 %67, %68, !dbg !200
  %idxprom12 = sext i32 %add11 to i64, !dbg !197
  %arrayidx13 = getelementptr inbounds i32, i32* %66, i64 %idxprom12, !dbg !197
  %69 = load i32, i32* %arrayidx13, align 4, !dbg !197
  %cmp14 = icmp slt i32 %65, %69, !dbg !201
  br i1 %cmp14, label %if.then15, label %if.end21, !dbg !202

if.then15:                                        ; preds = %land.lhs.true8, %originalBBpart231
  %70 = load i32*, i32** %arr.addr, align 8, !dbg !203
  %71 = load i32, i32* %i, align 4, !dbg !205
  %idxprom16 = sext i32 %71 to i64, !dbg !203
  %arrayidx17 = getelementptr inbounds i32, i32* %70, i64 %idxprom16, !dbg !203
  %72 = load i32*, i32** %arr.addr, align 8, !dbg !206
  %73 = load i32, i32* %i, align 4, !dbg !207
  %74 = load i32, i32* %k, align 4, !dbg !208
  %add18 = add nsw i32 %73, %74, !dbg !209
  %idxprom19 = sext i32 %add18 to i64, !dbg !206
  %arrayidx20 = getelementptr inbounds i32, i32* %72, i64 %idxprom19, !dbg !206
  call void @swap(i32* %arrayidx17, i32* %arrayidx20), !dbg !210
  br label %if.end21, !dbg !211

if.end21:                                         ; preds = %if.then15, %land.lhs.true8, %lor.lhs.false
  %75 = load i32, i32* @x.5
  %76 = load i32, i32* @y.6
  %77 = sub i32 %75, 1
  %78 = mul i32 %75, %77
  %79 = urem i32 %78, 2
  %80 = icmp eq i32 %79, 0
  %81 = icmp slt i32 %76, 10
  %82 = or i1 %80, %81
  br i1 %82, label %originalBB33, label %originalBB33alteredBB

originalBB33:                                     ; preds = %if.end21, %originalBB33alteredBB
  %83 = load i32, i32* @x.5
  %84 = load i32, i32* @y.6
  %85 = sub i32 %83, 1
  %86 = mul i32 %83, %85
  %87 = urem i32 %86, 2
  %88 = icmp eq i32 %87, 0
  %89 = icmp slt i32 %84, 10
  %90 = or i1 %88, %89
  br i1 %90, label %originalBBpart235, label %originalBB33alteredBB

originalBBpart235:                                ; preds = %originalBB33
  br label %for.inc, !dbg !212

for.inc:                                          ; preds = %originalBBpart235
  %91 = load i32, i32* %i, align 4, !dbg !213
  %inc = add nsw i32 %91, 1, !dbg !213
  store i32 %inc, i32* %i, align 4, !dbg !213
  br label %for.cond, !dbg !214, !llvm.loop !215

for.end:                                          ; preds = %for.cond
  %92 = load i32*, i32** %arr.addr, align 8, !dbg !217
  %93 = load i32, i32* %low.addr, align 4, !dbg !218
  %94 = load i32, i32* %k, align 4, !dbg !219
  %95 = load i32, i32* %dir.addr, align 4, !dbg !220
  call void @bitonic_merge(i32* %92, i32 %93, i32 %94, i32 %95), !dbg !221
  %96 = load i32*, i32** %arr.addr, align 8, !dbg !222
  %97 = load i32, i32* %low.addr, align 4, !dbg !223
  %98 = load i32, i32* %k, align 4, !dbg !224
  %add22 = add nsw i32 %97, %98, !dbg !225
  %99 = load i32, i32* %k, align 4, !dbg !226
  %100 = load i32, i32* %dir.addr, align 4, !dbg !227
  call void @bitonic_merge(i32* %96, i32 %add22, i32 %99, i32 %100), !dbg !228
  br label %return, !dbg !229

return:                                           ; preds = %for.end, %originalBBpart225
  ret void, !dbg !229

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %arr.addralteredBB = alloca i32*, align 8
  %low.addralteredBB = alloca i32, align 4
  %count.addralteredBB = alloca i32, align 4
  %dir.addralteredBB = alloca i32, align 4
  %kalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !230, metadata !DIExpression()), !dbg !151
  store i32 %low, i32* %low.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addralteredBB, metadata !236, metadata !DIExpression()), !dbg !153
  store i32 %count, i32* %count.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addralteredBB, metadata !237, metadata !DIExpression()), !dbg !155
  store i32 %dir, i32* %dir.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %dir.addralteredBB, metadata !238, metadata !DIExpression()), !dbg !157
  %101 = load i32, i32* %count.addralteredBB, align 4, !dbg !158
  %cmpalteredBB = icmp sle i32 %101, 1, !dbg !160
  br label %originalBB

originalBB23alteredBB:                            ; preds = %originalBB23, %if.then
  br label %originalBB23

originalBB27alteredBB:                            ; preds = %originalBB27, %land.lhs.true
  %102 = load i32*, i32** %arr.addr, align 8, !dbg !184
  %103 = load i32, i32* %i, align 4, !dbg !185
  %idxpromalteredBB = sext i32 %103 to i64, !dbg !184
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %102, i64 %idxpromalteredBB, !dbg !184
  %104 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !184
  %105 = load i32*, i32** %arr.addr, align 8, !dbg !186
  %106 = load i32, i32* %i, align 4, !dbg !187
  %107 = load i32, i32* %k, align 4, !dbg !188
  %_ = sub i32 0, %106
  %gen = add i32 %_, %107
  %_28 = sub i32 %106, %107
  %gen29 = mul i32 %_28, %107
  %add3alteredBB = add nsw i32 %106, %107, !dbg !189
  %idxprom4alteredBB = sext i32 %add3alteredBB to i64, !dbg !186
  %arrayidx5alteredBB = getelementptr inbounds i32, i32* %105, i64 %idxprom4alteredBB, !dbg !186
  %108 = load i32, i32* %arrayidx5alteredBB, align 4, !dbg !186
  %cmp6alteredBB = icmp sgt i32 %104, %108, !dbg !190
  br label %originalBB27

originalBB33alteredBB:                            ; preds = %originalBB33, %if.end21
  br label %originalBB33
}

; Function Attrs: noinline nounwind uwtable
define internal void @swap(i32* %a, i32* %b) #0 !dbg !239 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !242, metadata !DIExpression()), !dbg !243
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !244, metadata !DIExpression()), !dbg !245
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !246, metadata !DIExpression()), !dbg !247
  %0 = load i32*, i32** %a.addr, align 8, !dbg !248
  %1 = load i32, i32* %0, align 4, !dbg !249
  store i32 %1, i32* %tmp, align 4, !dbg !247
  %2 = load i32*, i32** %b.addr, align 8, !dbg !250
  %3 = load i32, i32* %2, align 4, !dbg !251
  %4 = load i32*, i32** %a.addr, align 8, !dbg !252
  store i32 %3, i32* %4, align 4, !dbg !253
  %5 = load i32, i32* %tmp, align 4, !dbg !254
  %6 = load i32*, i32** %b.addr, align 8, !dbg !255
  store i32 %5, i32* %6, align 4, !dbg !256
  ret void, !dbg !257
}

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bitonic_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bitonic_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 58, type: !16, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 58, type: !7)
!22 = !DILocation(line: 58, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 58, type: !18)
!24 = !DILocation(line: 58, column: 26, scope: !15)
!25 = !DILocation(line: 59, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 59, column: 9)
!27 = !DILocation(line: 59, column: 14, scope: !26)
!28 = !DILocation(line: 59, column: 9, scope: !15)
!29 = !DILocation(line: 59, column: 20, scope: !26)
!30 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 61, type: !7)
!31 = !DILocation(line: 61, column: 9, scope: !15)
!32 = !DILocation(line: 61, column: 13, scope: !15)
!33 = !DILocation(line: 61, column: 18, scope: !15)
!34 = !DILocation(line: 63, column: 26, scope: !35)
!35 = distinct !DILexicalBlock(scope: !15, file: !10, line: 63, column: 9)
!36 = !DILocation(line: 63, column: 10, scope: !35)
!37 = !DILocation(line: 63, column: 9, scope: !15)
!38 = !DILocation(line: 64, column: 9, scope: !39)
!39 = distinct !DILexicalBlock(scope: !35, file: !10, line: 63, column: 30)
!40 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 67, type: !6)
!41 = !DILocation(line: 67, column: 10, scope: !15)
!42 = !DILocation(line: 67, column: 46, scope: !15)
!43 = !DILocation(line: 67, column: 31, scope: !15)
!44 = !DILocation(line: 67, column: 48, scope: !15)
!45 = !DILocation(line: 67, column: 24, scope: !15)
!46 = !DILocation(line: 67, column: 17, scope: !15)
!47 = !DILocation(line: 68, column: 10, scope: !48)
!48 = distinct !DILexicalBlock(scope: !15, file: !10, line: 68, column: 9)
!49 = !DILocation(line: 68, column: 9, scope: !15)
!50 = !DILocation(line: 68, column: 16, scope: !48)
!51 = !DILocalVariable(name: "i", scope: !52, file: !10, line: 70, type: !7)
!52 = distinct !DILexicalBlock(scope: !15, file: !10, line: 70, column: 5)
!53 = !DILocation(line: 70, column: 14, scope: !52)
!54 = !DILocation(line: 70, column: 10, scope: !52)
!55 = !DILocation(line: 70, column: 21, scope: !56)
!56 = distinct !DILexicalBlock(scope: !52, file: !10, line: 70, column: 5)
!57 = !DILocation(line: 70, column: 25, scope: !56)
!58 = !DILocation(line: 70, column: 23, scope: !56)
!59 = !DILocation(line: 70, column: 5, scope: !52)
!60 = !DILocation(line: 71, column: 24, scope: !61)
!61 = distinct !DILexicalBlock(scope: !56, file: !10, line: 70, column: 33)
!62 = !DILocation(line: 71, column: 29, scope: !61)
!63 = !DILocation(line: 71, column: 31, scope: !61)
!64 = !DILocation(line: 71, column: 19, scope: !61)
!65 = !DILocation(line: 71, column: 9, scope: !61)
!66 = !DILocation(line: 71, column: 14, scope: !61)
!67 = !DILocation(line: 71, column: 17, scope: !61)
!68 = !DILocation(line: 72, column: 5, scope: !61)
!69 = !DILocation(line: 70, column: 29, scope: !56)
!70 = !DILocation(line: 70, column: 5, scope: !56)
!71 = distinct !{!71, !59, !72}
!72 = !DILocation(line: 72, column: 5, scope: !52)
!73 = !DILocation(line: 74, column: 18, scope: !15)
!74 = !DILocation(line: 74, column: 27, scope: !15)
!75 = !DILocation(line: 74, column: 5, scope: !15)
!76 = !DILocation(line: 76, column: 14, scope: !15)
!77 = !DILocation(line: 76, column: 12, scope: !15)
!78 = !DILocation(line: 78, column: 10, scope: !15)
!79 = !DILocation(line: 78, column: 5, scope: !15)
!80 = !DILocation(line: 80, column: 5, scope: !15)
!81 = !DILocation(line: 81, column: 5, scope: !15)
!82 = !DILocation(line: 82, column: 1, scope: !15)
!83 = distinct !DISubprogram(name: "is_power_of_two", scope: !10, file: !10, line: 54, type: !84, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!84 = !DISubroutineType(types: !85)
!85 = !{!7, !7}
!86 = !DILocalVariable(name: "n", arg: 1, scope: !83, file: !10, line: 54, type: !7)
!87 = !DILocation(line: 54, column: 32, scope: !83)
!88 = !DILocation(line: 55, column: 13, scope: !83)
!89 = !DILocation(line: 55, column: 15, scope: !83)
!90 = !DILocation(line: 55, column: 20, scope: !83)
!91 = !DILocation(line: 55, column: 25, scope: !83)
!92 = !DILocation(line: 55, column: 30, scope: !83)
!93 = !DILocation(line: 55, column: 32, scope: !83)
!94 = !DILocation(line: 55, column: 27, scope: !83)
!95 = !DILocation(line: 55, column: 38, scope: !83)
!96 = !DILocation(line: 0, scope: !83)
!97 = !DILocation(line: 55, column: 5, scope: !83)
!98 = !DILocalVariable(name: "n", arg: 1, scope: !99, file: !10, line: 54, type: !7)
!99 = distinct !DISubprogram(name: "is_power_of_two", scope: !10, file: !10, line: 54, type: !84, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !100, retainedNodes: !4)
!100 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !101, splitDebugInlining: false, nameTableKind: None)
!101 = !{!102}
!102 = !DIGlobalVariableExpression(var: !103, expr: !DIExpression())
!103 = distinct !DIGlobalVariable(name: "result", scope: !100, file: !10, line: 16, type: !7, isLocal: false, isDefinition: true)
!104 = distinct !DISubprogram(name: "bitonic_sort", scope: !10, file: !10, line: 44, type: !105, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!105 = !DISubroutineType(types: !106)
!106 = !{null, !6, !7, !7, !7}
!107 = !DILocalVariable(name: "arr", arg: 1, scope: !104, file: !10, line: 44, type: !6)
!108 = !DILocation(line: 44, column: 31, scope: !104)
!109 = !DILocalVariable(name: "low", arg: 2, scope: !104, file: !10, line: 44, type: !7)
!110 = !DILocation(line: 44, column: 40, scope: !104)
!111 = !DILocalVariable(name: "count", arg: 3, scope: !104, file: !10, line: 44, type: !7)
!112 = !DILocation(line: 44, column: 49, scope: !104)
!113 = !DILocalVariable(name: "dir", arg: 4, scope: !104, file: !10, line: 44, type: !7)
!114 = !DILocation(line: 44, column: 60, scope: !104)
!115 = !DILocation(line: 45, column: 9, scope: !116)
!116 = distinct !DILexicalBlock(scope: !104, file: !10, line: 45, column: 9)
!117 = !DILocation(line: 45, column: 15, scope: !116)
!118 = !DILocation(line: 45, column: 9, scope: !104)
!119 = !DILocation(line: 45, column: 21, scope: !116)
!120 = !DILocalVariable(name: "k", scope: !104, file: !10, line: 47, type: !7)
!121 = !DILocation(line: 47, column: 9, scope: !104)
!122 = !DILocation(line: 47, column: 13, scope: !104)
!123 = !DILocation(line: 47, column: 19, scope: !104)
!124 = !DILocation(line: 49, column: 18, scope: !104)
!125 = !DILocation(line: 49, column: 23, scope: !104)
!126 = !DILocation(line: 49, column: 28, scope: !104)
!127 = !DILocation(line: 49, column: 5, scope: !104)
!128 = !DILocation(line: 50, column: 18, scope: !104)
!129 = !DILocation(line: 50, column: 23, scope: !104)
!130 = !DILocation(line: 50, column: 29, scope: !104)
!131 = !DILocation(line: 50, column: 27, scope: !104)
!132 = !DILocation(line: 50, column: 32, scope: !104)
!133 = !DILocation(line: 50, column: 5, scope: !104)
!134 = !DILocation(line: 51, column: 19, scope: !104)
!135 = !DILocation(line: 51, column: 24, scope: !104)
!136 = !DILocation(line: 51, column: 29, scope: !104)
!137 = !DILocation(line: 51, column: 36, scope: !104)
!138 = !DILocation(line: 51, column: 5, scope: !104)
!139 = !DILocation(line: 52, column: 1, scope: !104)
!140 = !DILocalVariable(name: "arr", arg: 1, scope: !141, file: !10, line: 44, type: !6)
!141 = distinct !DISubprogram(name: "bitonic_sort", scope: !10, file: !10, line: 44, type: !105, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !142, retainedNodes: !4)
!142 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !143, splitDebugInlining: false, nameTableKind: None)
!143 = !{!144}
!144 = !DIGlobalVariableExpression(var: !145, expr: !DIExpression())
!145 = distinct !DIGlobalVariable(name: "result", scope: !142, file: !10, line: 16, type: !7, isLocal: false, isDefinition: true)
!146 = !DILocalVariable(name: "low", arg: 2, scope: !141, file: !10, line: 44, type: !7)
!147 = !DILocalVariable(name: "count", arg: 3, scope: !141, file: !10, line: 44, type: !7)
!148 = !DILocalVariable(name: "dir", arg: 4, scope: !141, file: !10, line: 44, type: !7)
!149 = distinct !DISubprogram(name: "bitonic_merge", scope: !10, file: !10, line: 29, type: !105, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!150 = !DILocalVariable(name: "arr", arg: 1, scope: !149, file: !10, line: 29, type: !6)
!151 = !DILocation(line: 29, column: 32, scope: !149)
!152 = !DILocalVariable(name: "low", arg: 2, scope: !149, file: !10, line: 29, type: !7)
!153 = !DILocation(line: 29, column: 41, scope: !149)
!154 = !DILocalVariable(name: "count", arg: 3, scope: !149, file: !10, line: 29, type: !7)
!155 = !DILocation(line: 29, column: 50, scope: !149)
!156 = !DILocalVariable(name: "dir", arg: 4, scope: !149, file: !10, line: 29, type: !7)
!157 = !DILocation(line: 29, column: 61, scope: !149)
!158 = !DILocation(line: 30, column: 9, scope: !159)
!159 = distinct !DILexicalBlock(scope: !149, file: !10, line: 30, column: 9)
!160 = !DILocation(line: 30, column: 15, scope: !159)
!161 = !DILocation(line: 30, column: 9, scope: !149)
!162 = !DILocation(line: 30, column: 21, scope: !159)
!163 = !DILocalVariable(name: "k", scope: !149, file: !10, line: 32, type: !7)
!164 = !DILocation(line: 32, column: 9, scope: !149)
!165 = !DILocation(line: 32, column: 13, scope: !149)
!166 = !DILocation(line: 32, column: 19, scope: !149)
!167 = !DILocalVariable(name: "i", scope: !168, file: !10, line: 33, type: !7)
!168 = distinct !DILexicalBlock(scope: !149, file: !10, line: 33, column: 5)
!169 = !DILocation(line: 33, column: 14, scope: !168)
!170 = !DILocation(line: 33, column: 18, scope: !168)
!171 = !DILocation(line: 33, column: 10, scope: !168)
!172 = !DILocation(line: 33, column: 23, scope: !173)
!173 = distinct !DILexicalBlock(scope: !168, file: !10, line: 33, column: 5)
!174 = !DILocation(line: 33, column: 27, scope: !173)
!175 = !DILocation(line: 33, column: 33, scope: !173)
!176 = !DILocation(line: 33, column: 31, scope: !173)
!177 = !DILocation(line: 33, column: 25, scope: !173)
!178 = !DILocation(line: 33, column: 5, scope: !168)
!179 = !DILocation(line: 34, column: 14, scope: !180)
!180 = distinct !DILexicalBlock(scope: !181, file: !10, line: 34, column: 13)
!181 = distinct !DILexicalBlock(scope: !173, file: !10, line: 33, column: 41)
!182 = !DILocation(line: 34, column: 18, scope: !180)
!183 = !DILocation(line: 34, column: 23, scope: !180)
!184 = !DILocation(line: 34, column: 26, scope: !180)
!185 = !DILocation(line: 34, column: 30, scope: !180)
!186 = !DILocation(line: 34, column: 35, scope: !180)
!187 = !DILocation(line: 34, column: 39, scope: !180)
!188 = !DILocation(line: 34, column: 43, scope: !180)
!189 = !DILocation(line: 34, column: 41, scope: !180)
!190 = !DILocation(line: 34, column: 33, scope: !180)
!191 = !DILocation(line: 34, column: 47, scope: !180)
!192 = !DILocation(line: 35, column: 14, scope: !180)
!193 = !DILocation(line: 35, column: 18, scope: !180)
!194 = !DILocation(line: 35, column: 23, scope: !180)
!195 = !DILocation(line: 35, column: 26, scope: !180)
!196 = !DILocation(line: 35, column: 30, scope: !180)
!197 = !DILocation(line: 35, column: 35, scope: !180)
!198 = !DILocation(line: 35, column: 39, scope: !180)
!199 = !DILocation(line: 35, column: 43, scope: !180)
!200 = !DILocation(line: 35, column: 41, scope: !180)
!201 = !DILocation(line: 35, column: 33, scope: !180)
!202 = !DILocation(line: 34, column: 13, scope: !181)
!203 = !DILocation(line: 36, column: 19, scope: !204)
!204 = distinct !DILexicalBlock(scope: !180, file: !10, line: 35, column: 48)
!205 = !DILocation(line: 36, column: 23, scope: !204)
!206 = !DILocation(line: 36, column: 28, scope: !204)
!207 = !DILocation(line: 36, column: 32, scope: !204)
!208 = !DILocation(line: 36, column: 36, scope: !204)
!209 = !DILocation(line: 36, column: 34, scope: !204)
!210 = !DILocation(line: 36, column: 13, scope: !204)
!211 = !DILocation(line: 37, column: 9, scope: !204)
!212 = !DILocation(line: 38, column: 5, scope: !181)
!213 = !DILocation(line: 33, column: 37, scope: !173)
!214 = !DILocation(line: 33, column: 5, scope: !173)
!215 = distinct !{!215, !178, !216}
!216 = !DILocation(line: 38, column: 5, scope: !168)
!217 = !DILocation(line: 40, column: 19, scope: !149)
!218 = !DILocation(line: 40, column: 24, scope: !149)
!219 = !DILocation(line: 40, column: 29, scope: !149)
!220 = !DILocation(line: 40, column: 32, scope: !149)
!221 = !DILocation(line: 40, column: 5, scope: !149)
!222 = !DILocation(line: 41, column: 19, scope: !149)
!223 = !DILocation(line: 41, column: 24, scope: !149)
!224 = !DILocation(line: 41, column: 30, scope: !149)
!225 = !DILocation(line: 41, column: 28, scope: !149)
!226 = !DILocation(line: 41, column: 33, scope: !149)
!227 = !DILocation(line: 41, column: 36, scope: !149)
!228 = !DILocation(line: 41, column: 5, scope: !149)
!229 = !DILocation(line: 42, column: 1, scope: !149)
!230 = !DILocalVariable(name: "arr", arg: 1, scope: !231, file: !10, line: 29, type: !6)
!231 = distinct !DISubprogram(name: "bitonic_merge", scope: !10, file: !10, line: 29, type: !105, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !232, retainedNodes: !4)
!232 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !233, splitDebugInlining: false, nameTableKind: None)
!233 = !{!234}
!234 = !DIGlobalVariableExpression(var: !235, expr: !DIExpression())
!235 = distinct !DIGlobalVariable(name: "result", scope: !232, file: !10, line: 16, type: !7, isLocal: false, isDefinition: true)
!236 = !DILocalVariable(name: "low", arg: 2, scope: !231, file: !10, line: 29, type: !7)
!237 = !DILocalVariable(name: "count", arg: 3, scope: !231, file: !10, line: 29, type: !7)
!238 = !DILocalVariable(name: "dir", arg: 4, scope: !231, file: !10, line: 29, type: !7)
!239 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 23, type: !240, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!240 = !DISubroutineType(types: !241)
!241 = !{null, !6, !6}
!242 = !DILocalVariable(name: "a", arg: 1, scope: !239, file: !10, line: 23, type: !6)
!243 = !DILocation(line: 23, column: 23, scope: !239)
!244 = !DILocalVariable(name: "b", arg: 2, scope: !239, file: !10, line: 23, type: !6)
!245 = !DILocation(line: 23, column: 31, scope: !239)
!246 = !DILocalVariable(name: "tmp", scope: !239, file: !10, line: 24, type: !7)
!247 = !DILocation(line: 24, column: 9, scope: !239)
!248 = !DILocation(line: 24, column: 16, scope: !239)
!249 = !DILocation(line: 24, column: 15, scope: !239)
!250 = !DILocation(line: 25, column: 11, scope: !239)
!251 = !DILocation(line: 25, column: 10, scope: !239)
!252 = !DILocation(line: 25, column: 6, scope: !239)
!253 = !DILocation(line: 25, column: 8, scope: !239)
!254 = !DILocation(line: 26, column: 10, scope: !239)
!255 = !DILocation(line: 26, column: 6, scope: !239)
!256 = !DILocation(line: 26, column: 8, scope: !239)
!257 = !DILocation(line: 27, column: 1, scope: !239)

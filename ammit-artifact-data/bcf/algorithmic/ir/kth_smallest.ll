; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest.c"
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

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !14 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !21, metadata !DIExpression()), !dbg !22
  %0 = load i32*, i32** %a.addr, align 8, !dbg !23
  %1 = load i32, i32* %0, align 4, !dbg !24
  store i32 %1, i32* %tmp, align 4, !dbg !22
  %2 = load i32*, i32** %b.addr, align 8, !dbg !25
  %3 = load i32, i32* %2, align 4, !dbg !26
  %4 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %3, i32* %4, align 4, !dbg !28
  %5 = load i32, i32* %tmp, align 4, !dbg !29
  %6 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %5, i32* %6, align 4, !dbg !31
  ret void, !dbg !32
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @partition(i32* %arr, i32 %low, i32 %high) #0 !dbg !33 {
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
  %arr.addr = alloca i32*, align 8
  %low.addr = alloca i32, align 4
  %high.addr = alloca i32, align 4
  %pivot = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !36, metadata !DIExpression()), !dbg !37
  store i32 %low, i32* %low.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addr, metadata !38, metadata !DIExpression()), !dbg !39
  store i32 %high, i32* %high.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %high.addr, metadata !40, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.declare(metadata i32* %pivot, metadata !42, metadata !DIExpression()), !dbg !43
  %8 = load i32*, i32** %arr.addr, align 8, !dbg !44
  %9 = load i32, i32* %high.addr, align 4, !dbg !45
  %idxprom = sext i32 %9 to i64, !dbg !44
  %arrayidx = getelementptr inbounds i32, i32* %8, i64 %idxprom, !dbg !44
  %10 = load i32, i32* %arrayidx, align 4, !dbg !44
  store i32 %10, i32* %pivot, align 4, !dbg !43
  call void @llvm.dbg.declare(metadata i32* %i, metadata !46, metadata !DIExpression()), !dbg !47
  %11 = load i32, i32* %low.addr, align 4, !dbg !48
  %sub = sub nsw i32 %11, 1, !dbg !49
  store i32 %sub, i32* %i, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata i32* %j, metadata !50, metadata !DIExpression()), !dbg !52
  %12 = load i32, i32* %low.addr, align 4, !dbg !53
  store i32 %12, i32* %j, align 4, !dbg !52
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
  br label %for.cond, !dbg !54

for.cond:                                         ; preds = %for.inc, %originalBBpart2
  %21 = load i32, i32* %j, align 4, !dbg !55
  %22 = load i32, i32* %high.addr, align 4, !dbg !57
  %cmp = icmp slt i32 %21, %22, !dbg !58
  br i1 %cmp, label %for.body, label %for.end, !dbg !59

for.body:                                         ; preds = %for.cond
  %23 = load i32, i32* @x.1
  %24 = load i32, i32* @y.2
  %25 = sub i32 %23, 1
  %26 = mul i32 %23, %25
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %24, 10
  %30 = or i1 %28, %29
  br i1 %30, label %originalBB17, label %originalBB17alteredBB

originalBB17:                                     ; preds = %for.body, %originalBB17alteredBB
  %31 = load i32*, i32** %arr.addr, align 8, !dbg !60
  %32 = load i32, i32* %j, align 4, !dbg !63
  %idxprom1 = sext i32 %32 to i64, !dbg !60
  %arrayidx2 = getelementptr inbounds i32, i32* %31, i64 %idxprom1, !dbg !60
  %33 = load i32, i32* %arrayidx2, align 4, !dbg !60
  %34 = load i32, i32* %pivot, align 4, !dbg !64
  %cmp3 = icmp sle i32 %33, %34, !dbg !65
  %35 = load i32, i32* @x.1
  %36 = load i32, i32* @y.2
  %37 = sub i32 %35, 1
  %38 = mul i32 %35, %37
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %36, 10
  %42 = or i1 %40, %41
  br i1 %42, label %originalBBpart219, label %originalBB17alteredBB

originalBBpart219:                                ; preds = %originalBB17
  br i1 %cmp3, label %if.then, label %if.end, !dbg !66

if.then:                                          ; preds = %originalBBpart219
  %43 = load i32, i32* %i, align 4, !dbg !67
  %inc = add nsw i32 %43, 1, !dbg !67
  store i32 %inc, i32* %i, align 4, !dbg !67
  %44 = load i32*, i32** %arr.addr, align 8, !dbg !69
  %45 = load i32, i32* %i, align 4, !dbg !70
  %idxprom4 = sext i32 %45 to i64, !dbg !69
  %arrayidx5 = getelementptr inbounds i32, i32* %44, i64 %idxprom4, !dbg !69
  %46 = load i32*, i32** %arr.addr, align 8, !dbg !71
  %47 = load i32, i32* %j, align 4, !dbg !72
  %idxprom6 = sext i32 %47 to i64, !dbg !71
  %arrayidx7 = getelementptr inbounds i32, i32* %46, i64 %idxprom6, !dbg !71
  call void @swap(i32* %arrayidx5, i32* %arrayidx7), !dbg !73
  br label %if.end, !dbg !74

if.end:                                           ; preds = %if.then, %originalBBpart219
  %48 = load i32, i32* @x.1
  %49 = load i32, i32* @y.2
  %50 = sub i32 %48, 1
  %51 = mul i32 %48, %50
  %52 = urem i32 %51, 2
  %53 = icmp eq i32 %52, 0
  %54 = icmp slt i32 %49, 10
  %55 = or i1 %53, %54
  br i1 %55, label %originalBB21, label %originalBB21alteredBB

originalBB21:                                     ; preds = %if.end, %originalBB21alteredBB
  %56 = load i32, i32* @x.1
  %57 = load i32, i32* @y.2
  %58 = sub i32 %56, 1
  %59 = mul i32 %56, %58
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %57, 10
  %63 = or i1 %61, %62
  br i1 %63, label %originalBBpart223, label %originalBB21alteredBB

originalBBpart223:                                ; preds = %originalBB21
  br label %for.inc, !dbg !75

for.inc:                                          ; preds = %originalBBpart223
  %64 = load i32, i32* %j, align 4, !dbg !76
  %inc8 = add nsw i32 %64, 1, !dbg !76
  store i32 %inc8, i32* %j, align 4, !dbg !76
  br label %for.cond, !dbg !77, !llvm.loop !78

for.end:                                          ; preds = %for.cond
  %65 = load i32*, i32** %arr.addr, align 8, !dbg !80
  %66 = load i32, i32* %i, align 4, !dbg !81
  %add = add nsw i32 %66, 1, !dbg !82
  %idxprom9 = sext i32 %add to i64, !dbg !80
  %arrayidx10 = getelementptr inbounds i32, i32* %65, i64 %idxprom9, !dbg !80
  %67 = load i32*, i32** %arr.addr, align 8, !dbg !83
  %68 = load i32, i32* %high.addr, align 4, !dbg !84
  %idxprom11 = sext i32 %68 to i64, !dbg !83
  %arrayidx12 = getelementptr inbounds i32, i32* %67, i64 %idxprom11, !dbg !83
  call void @swap(i32* %arrayidx10, i32* %arrayidx12), !dbg !85
  %69 = load i32, i32* %i, align 4, !dbg !86
  %add13 = add nsw i32 %69, 1, !dbg !87
  ret i32 %add13, !dbg !88

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %arr.addralteredBB = alloca i32*, align 8
  %low.addralteredBB = alloca i32, align 4
  %high.addralteredBB = alloca i32, align 4
  %pivotalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %jalteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !89, metadata !DIExpression()), !dbg !37
  store i32 %low, i32* %low.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addralteredBB, metadata !95, metadata !DIExpression()), !dbg !39
  store i32 %high, i32* %high.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %high.addralteredBB, metadata !96, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.declare(metadata i32* %pivotalteredBB, metadata !97, metadata !DIExpression()), !dbg !43
  %70 = load i32*, i32** %arr.addralteredBB, align 8, !dbg !44
  %71 = load i32, i32* %high.addralteredBB, align 4, !dbg !45
  %idxpromalteredBB = sext i32 %71 to i64, !dbg !44
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %70, i64 %idxpromalteredBB, !dbg !44
  %72 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !44
  store i32 %72, i32* %pivotalteredBB, align 4, !dbg !43
  call void @llvm.dbg.declare(metadata i32* %ialteredBB, metadata !98, metadata !DIExpression()), !dbg !47
  %73 = load i32, i32* %low.addralteredBB, align 4, !dbg !48
  %_ = shl i32 %73, 1
  %_14 = sub i32 %73, 1
  %gen = mul i32 %_14, 1
  %_15 = sub i32 %73, 1
  %gen16 = mul i32 %_15, 1
  %subalteredBB = sub nsw i32 %73, 1, !dbg !49
  store i32 %subalteredBB, i32* %ialteredBB, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata i32* %jalteredBB, metadata !99, metadata !DIExpression()), !dbg !52
  %74 = load i32, i32* %low.addralteredBB, align 4, !dbg !53
  store i32 %74, i32* %jalteredBB, align 4, !dbg !52
  br label %originalBB

originalBB17alteredBB:                            ; preds = %originalBB17, %for.body
  %75 = load i32*, i32** %arr.addr, align 8, !dbg !60
  %76 = load i32, i32* %j, align 4, !dbg !63
  %idxprom1alteredBB = sext i32 %76 to i64, !dbg !60
  %arrayidx2alteredBB = getelementptr inbounds i32, i32* %75, i64 %idxprom1alteredBB, !dbg !60
  %77 = load i32, i32* %arrayidx2alteredBB, align 4, !dbg !60
  %78 = load i32, i32* %pivot, align 4, !dbg !64
  %cmp3alteredBB = icmp sle i32 %77, %78, !dbg !65
  br label %originalBB17

originalBB21alteredBB:                            ; preds = %originalBB21, %if.end
  br label %originalBB21
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @quickselect(i32* %arr, i32 %low, i32 %high, i32 %k) #0 !dbg !101 {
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
  %arr.addr = alloca i32*, align 8
  %low.addr = alloca i32, align 4
  %high.addr = alloca i32, align 4
  %k.addr = alloca i32, align 4
  %pi = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !104, metadata !DIExpression()), !dbg !105
  store i32 %low, i32* %low.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addr, metadata !106, metadata !DIExpression()), !dbg !107
  store i32 %high, i32* %high.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %high.addr, metadata !108, metadata !DIExpression()), !dbg !109
  store i32 %k, i32* %k.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addr, metadata !110, metadata !DIExpression()), !dbg !111
  %8 = load i32, i32* %low.addr, align 4, !dbg !112
  %9 = load i32, i32* %high.addr, align 4, !dbg !114
  %cmp = icmp sle i32 %8, %9, !dbg !115
  %10 = load i32, i32* @x.3
  %11 = load i32, i32* @y.4
  %12 = sub i32 %10, 1
  %13 = mul i32 %10, %12
  %14 = urem i32 %13, 2
  %15 = icmp eq i32 %14, 0
  %16 = icmp slt i32 %11, 10
  %17 = or i1 %15, %16
  br i1 %17, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp, label %if.then, label %if.end, !dbg !116

if.then:                                          ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %pi, metadata !117, metadata !DIExpression()), !dbg !119
  %18 = load i32*, i32** %arr.addr, align 8, !dbg !120
  %19 = load i32, i32* %low.addr, align 4, !dbg !121
  %20 = load i32, i32* %high.addr, align 4, !dbg !122
  %call = call i32 @partition(i32* %18, i32 %19, i32 %20), !dbg !123
  store i32 %call, i32* %pi, align 4, !dbg !119
  %21 = load i32, i32* %pi, align 4, !dbg !124
  %22 = load i32, i32* %k.addr, align 4, !dbg !126
  %cmp1 = icmp eq i32 %21, %22, !dbg !127
  br i1 %cmp1, label %if.then2, label %if.else, !dbg !128

if.then2:                                         ; preds = %if.then
  %23 = load i32, i32* @x.3
  %24 = load i32, i32* @y.4
  %25 = sub i32 %23, 1
  %26 = mul i32 %23, %25
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %24, 10
  %30 = or i1 %28, %29
  br i1 %30, label %originalBB8, label %originalBB8alteredBB

originalBB8:                                      ; preds = %if.then2, %originalBB8alteredBB
  %31 = load i32*, i32** %arr.addr, align 8, !dbg !129
  %32 = load i32, i32* %pi, align 4, !dbg !131
  %idxprom = sext i32 %32 to i64, !dbg !129
  %arrayidx = getelementptr inbounds i32, i32* %31, i64 %idxprom, !dbg !129
  %33 = load i32, i32* %arrayidx, align 4, !dbg !129
  store i32 %33, i32* %retval, align 4, !dbg !132
  %34 = load i32, i32* @x.3
  %35 = load i32, i32* @y.4
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart210, label %originalBB8alteredBB

originalBBpart210:                                ; preds = %originalBB8
  br label %return, !dbg !132

if.else:                                          ; preds = %if.then
  %42 = load i32, i32* @x.3
  %43 = load i32, i32* @y.4
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %if.else, %originalBB12alteredBB
  %50 = load i32, i32* %pi, align 4, !dbg !133
  %51 = load i32, i32* %k.addr, align 4, !dbg !135
  %cmp3 = icmp sgt i32 %50, %51, !dbg !136
  %52 = load i32, i32* @x.3
  %53 = load i32, i32* @y.4
  %54 = sub i32 %52, 1
  %55 = mul i32 %52, %54
  %56 = urem i32 %55, 2
  %57 = icmp eq i32 %56, 0
  %58 = icmp slt i32 %53, 10
  %59 = or i1 %57, %58
  br i1 %59, label %originalBBpart214, label %originalBB12alteredBB

originalBBpart214:                                ; preds = %originalBB12
  br i1 %cmp3, label %if.then4, label %if.else6, !dbg !137

if.then4:                                         ; preds = %originalBBpart214
  %60 = load i32*, i32** %arr.addr, align 8, !dbg !138
  %61 = load i32, i32* %low.addr, align 4, !dbg !140
  %62 = load i32, i32* %pi, align 4, !dbg !141
  %sub = sub nsw i32 %62, 1, !dbg !142
  %63 = load i32, i32* %k.addr, align 4, !dbg !143
  %call5 = call i32 @quickselect(i32* %60, i32 %61, i32 %sub, i32 %63), !dbg !144
  store i32 %call5, i32* %retval, align 4, !dbg !145
  br label %return, !dbg !145

if.else6:                                         ; preds = %originalBBpart214
  %64 = load i32, i32* @x.3
  %65 = load i32, i32* @y.4
  %66 = sub i32 %64, 1
  %67 = mul i32 %64, %66
  %68 = urem i32 %67, 2
  %69 = icmp eq i32 %68, 0
  %70 = icmp slt i32 %65, 10
  %71 = or i1 %69, %70
  br i1 %71, label %originalBB16, label %originalBB16alteredBB

originalBB16:                                     ; preds = %if.else6, %originalBB16alteredBB
  %72 = load i32*, i32** %arr.addr, align 8, !dbg !146
  %73 = load i32, i32* %pi, align 4, !dbg !148
  %add = add nsw i32 %73, 1, !dbg !149
  %74 = load i32, i32* %high.addr, align 4, !dbg !150
  %75 = load i32, i32* %k.addr, align 4, !dbg !151
  %call7 = call i32 @quickselect(i32* %72, i32 %add, i32 %74, i32 %75), !dbg !152
  store i32 %call7, i32* %retval, align 4, !dbg !153
  %76 = load i32, i32* @x.3
  %77 = load i32, i32* @y.4
  %78 = sub i32 %76, 1
  %79 = mul i32 %76, %78
  %80 = urem i32 %79, 2
  %81 = icmp eq i32 %80, 0
  %82 = icmp slt i32 %77, 10
  %83 = or i1 %81, %82
  br i1 %83, label %originalBBpart223, label %originalBB16alteredBB

originalBBpart223:                                ; preds = %originalBB16
  br label %return, !dbg !153

if.end:                                           ; preds = %originalBBpart2
  store i32 -1, i32* %retval, align 4, !dbg !154
  br label %return, !dbg !154

return:                                           ; preds = %if.end, %originalBBpart223, %if.then4, %originalBBpart210
  %84 = load i32, i32* %retval, align 4, !dbg !155
  ret i32 %84, !dbg !155

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %arr.addralteredBB = alloca i32*, align 8
  %low.addralteredBB = alloca i32, align 4
  %high.addralteredBB = alloca i32, align 4
  %k.addralteredBB = alloca i32, align 4
  %pialteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !156, metadata !DIExpression()), !dbg !105
  store i32 %low, i32* %low.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addralteredBB, metadata !162, metadata !DIExpression()), !dbg !107
  store i32 %high, i32* %high.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %high.addralteredBB, metadata !163, metadata !DIExpression()), !dbg !109
  store i32 %k, i32* %k.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addralteredBB, metadata !164, metadata !DIExpression()), !dbg !111
  %85 = load i32, i32* %low.addralteredBB, align 4, !dbg !112
  %86 = load i32, i32* %high.addralteredBB, align 4, !dbg !114
  %cmpalteredBB = icmp sle i32 %85, %86, !dbg !115
  br label %originalBB

originalBB8alteredBB:                             ; preds = %originalBB8, %if.then2
  %87 = load i32*, i32** %arr.addr, align 8, !dbg !129
  %88 = load i32, i32* %pi, align 4, !dbg !131
  %idxpromalteredBB = sext i32 %88 to i64, !dbg !129
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %87, i64 %idxpromalteredBB, !dbg !129
  %89 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !129
  store i32 %89, i32* %retval, align 4, !dbg !132
  br label %originalBB8

originalBB12alteredBB:                            ; preds = %originalBB12, %if.else
  %90 = load i32, i32* %pi, align 4, !dbg !133
  %91 = load i32, i32* %k.addr, align 4, !dbg !135
  %cmp3alteredBB = icmp sgt i32 %90, %91, !dbg !136
  br label %originalBB12

originalBB16alteredBB:                            ; preds = %originalBB16, %if.else6
  %92 = load i32*, i32** %arr.addr, align 8, !dbg !146
  %93 = load i32, i32* %pi, align 4, !dbg !148
  %_ = sub i32 %93, 1
  %gen = mul i32 %_, 1
  %_17 = sub i32 0, %93
  %gen18 = add i32 %_17, 1
  %_19 = sub i32 0, %93
  %gen20 = add i32 %_19, 1
  %_21 = shl i32 %93, 1
  %addalteredBB = add nsw i32 %93, 1, !dbg !149
  %94 = load i32, i32* %high.addr, align 4, !dbg !150
  %95 = load i32, i32* %k.addr, align 4, !dbg !151
  %call7alteredBB = call i32 @quickselect(i32* %92, i32 %addalteredBB, i32 %94, i32 %95), !dbg !152
  store i32 %call7alteredBB, i32* %retval, align 4, !dbg !153
  br label %originalBB16
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !165 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %k = alloca i32, align 4
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %kth = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !171, metadata !DIExpression()), !dbg !172
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !173, metadata !DIExpression()), !dbg !174
  %0 = load i32, i32* %argc.addr, align 4, !dbg !175
  %cmp = icmp sle i32 %0, 2, !dbg !177
  br i1 %cmp, label %if.then, label %if.end, !dbg !178

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !179
  br label %return, !dbg !179

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %k, metadata !181, metadata !DIExpression()), !dbg !182
  %1 = load i8**, i8*** %argv.addr, align 8, !dbg !183
  %arrayidx = getelementptr inbounds i8*, i8** %1, i64 1, !dbg !183
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !183
  %call = call i32 @atoi(i8* %2), !dbg !184
  store i32 %call, i32* %k, align 4, !dbg !182
  call void @llvm.dbg.declare(metadata i32* %n, metadata !185, metadata !DIExpression()), !dbg !186
  %3 = load i32, i32* %argc.addr, align 4, !dbg !187
  %sub = sub nsw i32 %3, 2, !dbg !188
  store i32 %sub, i32* %n, align 4, !dbg !186
  %4 = load i32, i32* %k, align 4, !dbg !189
  %cmp1 = icmp slt i32 %4, 1, !dbg !191
  br i1 %cmp1, label %if.then3, label %lor.lhs.false, !dbg !192

lor.lhs.false:                                    ; preds = %if.end
  %5 = load i32, i32* %k, align 4, !dbg !193
  %6 = load i32, i32* %n, align 4, !dbg !194
  %cmp2 = icmp sgt i32 %5, %6, !dbg !195
  br i1 %cmp2, label %if.then3, label %if.end4, !dbg !196

if.then3:                                         ; preds = %lor.lhs.false, %if.end
  store i32 1, i32* %retval, align 4, !dbg !197
  br label %return, !dbg !197

if.end4:                                          ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !199, metadata !DIExpression()), !dbg !200
  %7 = load i32, i32* %n, align 4, !dbg !201
  %conv = sext i32 %7 to i64, !dbg !201
  %mul = mul i64 %conv, 4, !dbg !202
  %call5 = call i8* @malloc(i64 %mul), !dbg !203
  %8 = bitcast i8* %call5 to i32*, !dbg !204
  store i32* %8, i32** %arr, align 8, !dbg !200
  %9 = load i32*, i32** %arr, align 8, !dbg !205
  %tobool = icmp ne i32* %9, null, !dbg !205
  br i1 %tobool, label %if.end7, label %if.then6, !dbg !207

if.then6:                                         ; preds = %if.end4
  store i32 1, i32* %retval, align 4, !dbg !208
  br label %return, !dbg !208

if.end7:                                          ; preds = %if.end4
  call void @llvm.dbg.declare(metadata i32* %i, metadata !210, metadata !DIExpression()), !dbg !212
  store i32 0, i32* %i, align 4, !dbg !212
  br label %for.cond, !dbg !213

for.cond:                                         ; preds = %for.inc, %if.end7
  %10 = load i32, i32* @x.5
  %11 = load i32, i32* @y.6
  %12 = sub i32 %10, 1
  %13 = mul i32 %10, %12
  %14 = urem i32 %13, 2
  %15 = icmp eq i32 %14, 0
  %16 = icmp slt i32 %11, 10
  %17 = or i1 %15, %16
  br i1 %17, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.cond, %originalBBalteredBB
  %18 = load i32, i32* %i, align 4, !dbg !214
  %19 = load i32, i32* %n, align 4, !dbg !216
  %cmp8 = icmp slt i32 %18, %19, !dbg !217
  %20 = load i32, i32* @x.5
  %21 = load i32, i32* @y.6
  %22 = sub i32 %20, 1
  %23 = mul i32 %20, %22
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %21, 10
  %27 = or i1 %25, %26
  br i1 %27, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp8, label %for.body, label %for.end, !dbg !218

for.body:                                         ; preds = %originalBBpart2
  %28 = load i8**, i8*** %argv.addr, align 8, !dbg !219
  %29 = load i32, i32* %i, align 4, !dbg !221
  %add = add nsw i32 %29, 2, !dbg !222
  %idxprom = sext i32 %add to i64, !dbg !219
  %arrayidx10 = getelementptr inbounds i8*, i8** %28, i64 %idxprom, !dbg !219
  %30 = load i8*, i8** %arrayidx10, align 8, !dbg !219
  %call11 = call i32 @atoi(i8* %30), !dbg !223
  %31 = load i32*, i32** %arr, align 8, !dbg !224
  %32 = load i32, i32* %i, align 4, !dbg !225
  %idxprom12 = sext i32 %32 to i64, !dbg !224
  %arrayidx13 = getelementptr inbounds i32, i32* %31, i64 %idxprom12, !dbg !224
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !226
  br label %for.inc, !dbg !227

for.inc:                                          ; preds = %for.body
  %33 = load i32, i32* %i, align 4, !dbg !228
  %inc = add nsw i32 %33, 1, !dbg !228
  store i32 %inc, i32* %i, align 4, !dbg !228
  br label %for.cond, !dbg !229, !llvm.loop !230

for.end:                                          ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %kth, metadata !232, metadata !DIExpression()), !dbg !233
  %34 = load i32, i32* @x.5
  %35 = load i32, i32* @y.6
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBB18, label %originalBB18alteredBB

originalBB18:                                     ; preds = %for.end, %originalBB18alteredBB
  %42 = load i32*, i32** %arr, align 8, !dbg !234
  %43 = load i32, i32* %n, align 4, !dbg !235
  %sub14 = sub nsw i32 %43, 1, !dbg !236
  %44 = load i32, i32* %k, align 4, !dbg !237
  %sub15 = sub nsw i32 %44, 1, !dbg !238
  %call16 = call i32 @quickselect(i32* %42, i32 0, i32 %sub14, i32 %sub15), !dbg !239
  store i32 %call16, i32* %kth, align 4, !dbg !233
  %45 = load i32, i32* %kth, align 4, !dbg !240
  store i32 %45, i32* @result, align 4, !dbg !241
  %46 = load i32*, i32** %arr, align 8, !dbg !242
  %47 = bitcast i32* %46 to i8*, !dbg !242
  call void @free(i8* %47), !dbg !243
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !244
  store i32 0, i32* %retval, align 4, !dbg !245
  %48 = load i32, i32* @x.5
  %49 = load i32, i32* @y.6
  %50 = sub i32 %48, 1
  %51 = mul i32 %48, %50
  %52 = urem i32 %51, 2
  %53 = icmp eq i32 %52, 0
  %54 = icmp slt i32 %49, 10
  %55 = or i1 %53, %54
  br i1 %55, label %originalBBpart225, label %originalBB18alteredBB

originalBBpart225:                                ; preds = %originalBB18
  br label %return, !dbg !245

return:                                           ; preds = %originalBBpart225, %if.then6, %if.then3, %if.then
  %56 = load i32, i32* %retval, align 4, !dbg !246
  ret i32 %56, !dbg !246

originalBBalteredBB:                              ; preds = %originalBB, %for.cond
  %57 = load i32, i32* %i, align 4, !dbg !214
  %58 = load i32, i32* %n, align 4, !dbg !216
  %cmp8alteredBB = icmp slt i32 %57, %58, !dbg !217
  br label %originalBB

originalBB18alteredBB:                            ; preds = %originalBB18, %for.end
  %59 = load i32*, i32** %arr, align 8, !dbg !234
  %60 = load i32, i32* %n, align 4, !dbg !235
  %_ = sub i32 %60, 1
  %gen = mul i32 %_, 1
  %sub14alteredBB = sub nsw i32 %60, 1, !dbg !236
  %61 = load i32, i32* %k, align 4, !dbg !237
  %_19 = sub i32 %61, 1
  %gen20 = mul i32 %_19, 1
  %_21 = shl i32 %61, 1
  %_22 = sub i32 %61, 1
  %gen23 = mul i32 %_22, 1
  %sub15alteredBB = sub nsw i32 %61, 1, !dbg !238
  %call16alteredBB = call i32 @quickselect(i32* %59, i32 0, i32 %sub14alteredBB, i32 %sub15alteredBB), !dbg !239
  store i32 %call16alteredBB, i32* %kth, align 4, !dbg !233
  %62 = load i32, i32* %kth, align 4, !dbg !240
  store i32 %62, i32* @result, align 4, !dbg !241
  %63 = load i32*, i32** %arr, align 8, !dbg !242
  %64 = bitcast i32* %63 to i8*, !dbg !242
  call void @free(i8* %64), !dbg !243
  %call17alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !244
  store i32 0, i32* %retval, align 4, !dbg !245
  br label %originalBB18
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i8* @malloc(i64) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/kth_smallest.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !6, !6}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 24, type: !6)
!18 = !DILocation(line: 24, column: 16, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 24, type: !6)
!20 = !DILocation(line: 24, column: 24, scope: !14)
!21 = !DILocalVariable(name: "tmp", scope: !14, file: !9, line: 25, type: !7)
!22 = !DILocation(line: 25, column: 9, scope: !14)
!23 = !DILocation(line: 25, column: 16, scope: !14)
!24 = !DILocation(line: 25, column: 15, scope: !14)
!25 = !DILocation(line: 26, column: 11, scope: !14)
!26 = !DILocation(line: 26, column: 10, scope: !14)
!27 = !DILocation(line: 26, column: 6, scope: !14)
!28 = !DILocation(line: 26, column: 8, scope: !14)
!29 = !DILocation(line: 27, column: 10, scope: !14)
!30 = !DILocation(line: 27, column: 6, scope: !14)
!31 = !DILocation(line: 27, column: 8, scope: !14)
!32 = !DILocation(line: 28, column: 1, scope: !14)
!33 = distinct !DISubprogram(name: "partition", scope: !9, file: !9, line: 30, type: !34, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DISubroutineType(types: !35)
!35 = !{!7, !6, !7, !7}
!36 = !DILocalVariable(name: "arr", arg: 1, scope: !33, file: !9, line: 30, type: !6)
!37 = !DILocation(line: 30, column: 19, scope: !33)
!38 = !DILocalVariable(name: "low", arg: 2, scope: !33, file: !9, line: 30, type: !7)
!39 = !DILocation(line: 30, column: 30, scope: !33)
!40 = !DILocalVariable(name: "high", arg: 3, scope: !33, file: !9, line: 30, type: !7)
!41 = !DILocation(line: 30, column: 39, scope: !33)
!42 = !DILocalVariable(name: "pivot", scope: !33, file: !9, line: 31, type: !7)
!43 = !DILocation(line: 31, column: 9, scope: !33)
!44 = !DILocation(line: 31, column: 17, scope: !33)
!45 = !DILocation(line: 31, column: 21, scope: !33)
!46 = !DILocalVariable(name: "i", scope: !33, file: !9, line: 32, type: !7)
!47 = !DILocation(line: 32, column: 9, scope: !33)
!48 = !DILocation(line: 32, column: 13, scope: !33)
!49 = !DILocation(line: 32, column: 17, scope: !33)
!50 = !DILocalVariable(name: "j", scope: !51, file: !9, line: 33, type: !7)
!51 = distinct !DILexicalBlock(scope: !33, file: !9, line: 33, column: 5)
!52 = !DILocation(line: 33, column: 14, scope: !51)
!53 = !DILocation(line: 33, column: 18, scope: !51)
!54 = !DILocation(line: 33, column: 10, scope: !51)
!55 = !DILocation(line: 33, column: 23, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !9, line: 33, column: 5)
!57 = !DILocation(line: 33, column: 27, scope: !56)
!58 = !DILocation(line: 33, column: 25, scope: !56)
!59 = !DILocation(line: 33, column: 5, scope: !51)
!60 = !DILocation(line: 34, column: 13, scope: !61)
!61 = distinct !DILexicalBlock(scope: !62, file: !9, line: 34, column: 13)
!62 = distinct !DILexicalBlock(scope: !56, file: !9, line: 33, column: 38)
!63 = !DILocation(line: 34, column: 17, scope: !61)
!64 = !DILocation(line: 34, column: 23, scope: !61)
!65 = !DILocation(line: 34, column: 20, scope: !61)
!66 = !DILocation(line: 34, column: 13, scope: !62)
!67 = !DILocation(line: 35, column: 14, scope: !68)
!68 = distinct !DILexicalBlock(scope: !61, file: !9, line: 34, column: 30)
!69 = !DILocation(line: 36, column: 19, scope: !68)
!70 = !DILocation(line: 36, column: 23, scope: !68)
!71 = !DILocation(line: 36, column: 28, scope: !68)
!72 = !DILocation(line: 36, column: 32, scope: !68)
!73 = !DILocation(line: 36, column: 13, scope: !68)
!74 = !DILocation(line: 37, column: 9, scope: !68)
!75 = !DILocation(line: 38, column: 5, scope: !62)
!76 = !DILocation(line: 33, column: 33, scope: !56)
!77 = !DILocation(line: 33, column: 5, scope: !56)
!78 = distinct !{!78, !59, !79}
!79 = !DILocation(line: 38, column: 5, scope: !51)
!80 = !DILocation(line: 39, column: 11, scope: !33)
!81 = !DILocation(line: 39, column: 15, scope: !33)
!82 = !DILocation(line: 39, column: 17, scope: !33)
!83 = !DILocation(line: 39, column: 24, scope: !33)
!84 = !DILocation(line: 39, column: 28, scope: !33)
!85 = !DILocation(line: 39, column: 5, scope: !33)
!86 = !DILocation(line: 40, column: 12, scope: !33)
!87 = !DILocation(line: 40, column: 14, scope: !33)
!88 = !DILocation(line: 40, column: 5, scope: !33)
!89 = !DILocalVariable(name: "arr", arg: 1, scope: !90, file: !9, line: 30, type: !6)
!90 = distinct !DISubprogram(name: "partition", scope: !9, file: !9, line: 30, type: !34, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !91, retainedNodes: !4)
!91 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !92, splitDebugInlining: false, nameTableKind: None)
!92 = !{!93}
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(name: "result", scope: !91, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!95 = !DILocalVariable(name: "low", arg: 2, scope: !90, file: !9, line: 30, type: !7)
!96 = !DILocalVariable(name: "high", arg: 3, scope: !90, file: !9, line: 30, type: !7)
!97 = !DILocalVariable(name: "pivot", scope: !90, file: !9, line: 31, type: !7)
!98 = !DILocalVariable(name: "i", scope: !90, file: !9, line: 32, type: !7)
!99 = !DILocalVariable(name: "j", scope: !100, file: !9, line: 33, type: !7)
!100 = distinct !DILexicalBlock(scope: !90, file: !9, line: 33, column: 5)
!101 = distinct !DISubprogram(name: "quickselect", scope: !9, file: !9, line: 43, type: !102, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!102 = !DISubroutineType(types: !103)
!103 = !{!7, !6, !7, !7, !7}
!104 = !DILocalVariable(name: "arr", arg: 1, scope: !101, file: !9, line: 43, type: !6)
!105 = !DILocation(line: 43, column: 21, scope: !101)
!106 = !DILocalVariable(name: "low", arg: 2, scope: !101, file: !9, line: 43, type: !7)
!107 = !DILocation(line: 43, column: 32, scope: !101)
!108 = !DILocalVariable(name: "high", arg: 3, scope: !101, file: !9, line: 43, type: !7)
!109 = !DILocation(line: 43, column: 41, scope: !101)
!110 = !DILocalVariable(name: "k", arg: 4, scope: !101, file: !9, line: 43, type: !7)
!111 = !DILocation(line: 43, column: 51, scope: !101)
!112 = !DILocation(line: 44, column: 9, scope: !113)
!113 = distinct !DILexicalBlock(scope: !101, file: !9, line: 44, column: 9)
!114 = !DILocation(line: 44, column: 16, scope: !113)
!115 = !DILocation(line: 44, column: 13, scope: !113)
!116 = !DILocation(line: 44, column: 9, scope: !101)
!117 = !DILocalVariable(name: "pi", scope: !118, file: !9, line: 45, type: !7)
!118 = distinct !DILexicalBlock(scope: !113, file: !9, line: 44, column: 22)
!119 = !DILocation(line: 45, column: 13, scope: !118)
!120 = !DILocation(line: 45, column: 28, scope: !118)
!121 = !DILocation(line: 45, column: 33, scope: !118)
!122 = !DILocation(line: 45, column: 38, scope: !118)
!123 = !DILocation(line: 45, column: 18, scope: !118)
!124 = !DILocation(line: 46, column: 13, scope: !125)
!125 = distinct !DILexicalBlock(scope: !118, file: !9, line: 46, column: 13)
!126 = !DILocation(line: 46, column: 19, scope: !125)
!127 = !DILocation(line: 46, column: 16, scope: !125)
!128 = !DILocation(line: 46, column: 13, scope: !118)
!129 = !DILocation(line: 47, column: 20, scope: !130)
!130 = distinct !DILexicalBlock(scope: !125, file: !9, line: 46, column: 22)
!131 = !DILocation(line: 47, column: 24, scope: !130)
!132 = !DILocation(line: 47, column: 13, scope: !130)
!133 = !DILocation(line: 48, column: 20, scope: !134)
!134 = distinct !DILexicalBlock(scope: !125, file: !9, line: 48, column: 20)
!135 = !DILocation(line: 48, column: 25, scope: !134)
!136 = !DILocation(line: 48, column: 23, scope: !134)
!137 = !DILocation(line: 48, column: 20, scope: !125)
!138 = !DILocation(line: 49, column: 32, scope: !139)
!139 = distinct !DILexicalBlock(scope: !134, file: !9, line: 48, column: 28)
!140 = !DILocation(line: 49, column: 37, scope: !139)
!141 = !DILocation(line: 49, column: 42, scope: !139)
!142 = !DILocation(line: 49, column: 45, scope: !139)
!143 = !DILocation(line: 49, column: 50, scope: !139)
!144 = !DILocation(line: 49, column: 20, scope: !139)
!145 = !DILocation(line: 49, column: 13, scope: !139)
!146 = !DILocation(line: 51, column: 32, scope: !147)
!147 = distinct !DILexicalBlock(scope: !134, file: !9, line: 50, column: 16)
!148 = !DILocation(line: 51, column: 37, scope: !147)
!149 = !DILocation(line: 51, column: 40, scope: !147)
!150 = !DILocation(line: 51, column: 45, scope: !147)
!151 = !DILocation(line: 51, column: 51, scope: !147)
!152 = !DILocation(line: 51, column: 20, scope: !147)
!153 = !DILocation(line: 51, column: 13, scope: !147)
!154 = !DILocation(line: 54, column: 5, scope: !101)
!155 = !DILocation(line: 55, column: 1, scope: !101)
!156 = !DILocalVariable(name: "arr", arg: 1, scope: !157, file: !9, line: 43, type: !6)
!157 = distinct !DISubprogram(name: "quickselect", scope: !9, file: !9, line: 43, type: !102, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !158, retainedNodes: !4)
!158 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !159, splitDebugInlining: false, nameTableKind: None)
!159 = !{!160}
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(name: "result", scope: !158, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!162 = !DILocalVariable(name: "low", arg: 2, scope: !157, file: !9, line: 43, type: !7)
!163 = !DILocalVariable(name: "high", arg: 3, scope: !157, file: !9, line: 43, type: !7)
!164 = !DILocalVariable(name: "k", arg: 4, scope: !157, file: !9, line: 43, type: !7)
!165 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 57, type: !166, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!166 = !DISubroutineType(types: !167)
!167 = !{!7, !7, !168}
!168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !169, size: 64)
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 64)
!170 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!171 = !DILocalVariable(name: "argc", arg: 1, scope: !165, file: !9, line: 57, type: !7)
!172 = !DILocation(line: 57, column: 14, scope: !165)
!173 = !DILocalVariable(name: "argv", arg: 2, scope: !165, file: !9, line: 57, type: !168)
!174 = !DILocation(line: 57, column: 26, scope: !165)
!175 = !DILocation(line: 58, column: 9, scope: !176)
!176 = distinct !DILexicalBlock(scope: !165, file: !9, line: 58, column: 9)
!177 = !DILocation(line: 58, column: 14, scope: !176)
!178 = !DILocation(line: 58, column: 9, scope: !165)
!179 = !DILocation(line: 59, column: 9, scope: !180)
!180 = distinct !DILexicalBlock(scope: !176, file: !9, line: 58, column: 20)
!181 = !DILocalVariable(name: "k", scope: !165, file: !9, line: 62, type: !7)
!182 = !DILocation(line: 62, column: 9, scope: !165)
!183 = !DILocation(line: 62, column: 18, scope: !165)
!184 = !DILocation(line: 62, column: 13, scope: !165)
!185 = !DILocalVariable(name: "n", scope: !165, file: !9, line: 63, type: !7)
!186 = !DILocation(line: 63, column: 9, scope: !165)
!187 = !DILocation(line: 63, column: 13, scope: !165)
!188 = !DILocation(line: 63, column: 18, scope: !165)
!189 = !DILocation(line: 65, column: 9, scope: !190)
!190 = distinct !DILexicalBlock(scope: !165, file: !9, line: 65, column: 9)
!191 = !DILocation(line: 65, column: 11, scope: !190)
!192 = !DILocation(line: 65, column: 15, scope: !190)
!193 = !DILocation(line: 65, column: 18, scope: !190)
!194 = !DILocation(line: 65, column: 22, scope: !190)
!195 = !DILocation(line: 65, column: 20, scope: !190)
!196 = !DILocation(line: 65, column: 9, scope: !165)
!197 = !DILocation(line: 66, column: 9, scope: !198)
!198 = distinct !DILexicalBlock(scope: !190, file: !9, line: 65, column: 25)
!199 = !DILocalVariable(name: "arr", scope: !165, file: !9, line: 69, type: !6)
!200 = !DILocation(line: 69, column: 10, scope: !165)
!201 = !DILocation(line: 69, column: 30, scope: !165)
!202 = !DILocation(line: 69, column: 32, scope: !165)
!203 = !DILocation(line: 69, column: 23, scope: !165)
!204 = !DILocation(line: 69, column: 16, scope: !165)
!205 = !DILocation(line: 70, column: 10, scope: !206)
!206 = distinct !DILexicalBlock(scope: !165, file: !9, line: 70, column: 9)
!207 = !DILocation(line: 70, column: 9, scope: !165)
!208 = !DILocation(line: 71, column: 9, scope: !209)
!209 = distinct !DILexicalBlock(scope: !206, file: !9, line: 70, column: 15)
!210 = !DILocalVariable(name: "i", scope: !211, file: !9, line: 74, type: !7)
!211 = distinct !DILexicalBlock(scope: !165, file: !9, line: 74, column: 5)
!212 = !DILocation(line: 74, column: 14, scope: !211)
!213 = !DILocation(line: 74, column: 10, scope: !211)
!214 = !DILocation(line: 74, column: 21, scope: !215)
!215 = distinct !DILexicalBlock(scope: !211, file: !9, line: 74, column: 5)
!216 = !DILocation(line: 74, column: 25, scope: !215)
!217 = !DILocation(line: 74, column: 23, scope: !215)
!218 = !DILocation(line: 74, column: 5, scope: !211)
!219 = !DILocation(line: 75, column: 23, scope: !220)
!220 = distinct !DILexicalBlock(scope: !215, file: !9, line: 74, column: 33)
!221 = !DILocation(line: 75, column: 28, scope: !220)
!222 = !DILocation(line: 75, column: 30, scope: !220)
!223 = !DILocation(line: 75, column: 18, scope: !220)
!224 = !DILocation(line: 75, column: 9, scope: !220)
!225 = !DILocation(line: 75, column: 13, scope: !220)
!226 = !DILocation(line: 75, column: 16, scope: !220)
!227 = !DILocation(line: 76, column: 5, scope: !220)
!228 = !DILocation(line: 74, column: 28, scope: !215)
!229 = !DILocation(line: 74, column: 5, scope: !215)
!230 = distinct !{!230, !218, !231}
!231 = !DILocation(line: 76, column: 5, scope: !211)
!232 = !DILocalVariable(name: "kth", scope: !165, file: !9, line: 78, type: !7)
!233 = !DILocation(line: 78, column: 9, scope: !165)
!234 = !DILocation(line: 78, column: 27, scope: !165)
!235 = !DILocation(line: 78, column: 35, scope: !165)
!236 = !DILocation(line: 78, column: 37, scope: !165)
!237 = !DILocation(line: 78, column: 42, scope: !165)
!238 = !DILocation(line: 78, column: 44, scope: !165)
!239 = !DILocation(line: 78, column: 15, scope: !165)
!240 = !DILocation(line: 80, column: 14, scope: !165)
!241 = !DILocation(line: 80, column: 12, scope: !165)
!242 = !DILocation(line: 82, column: 10, scope: !165)
!243 = !DILocation(line: 82, column: 5, scope: !165)
!244 = !DILocation(line: 84, column: 5, scope: !165)
!245 = !DILocation(line: 85, column: 5, scope: !165)
!246 = !DILocation(line: 86, column: 1, scope: !165)

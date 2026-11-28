; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/inversions.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/inversions.c"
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
define dso_local i64 @merge_and_count(i32* %arr, i32* %temp, i32 %left, i32 %mid, i32 %right) #0 !dbg !14 {
entry:
  %arr.addr = alloca i32*, align 8
  %temp.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %mid.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  %k = alloca i32, align 4
  %inv_count = alloca i64, align 8
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i32* %temp, i32** %temp.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !22, metadata !DIExpression()), !dbg !23
  store i32 %mid, i32* %mid.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %mid.addr, metadata !24, metadata !DIExpression()), !dbg !25
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !26, metadata !DIExpression()), !dbg !27
  call void @llvm.dbg.declare(metadata i32* %i, metadata !28, metadata !DIExpression()), !dbg !29
  %0 = load i32, i32* %left.addr, align 4, !dbg !30
  store i32 %0, i32* %i, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %j, metadata !31, metadata !DIExpression()), !dbg !32
  %1 = load i32, i32* %mid.addr, align 4, !dbg !33
  %add = add nsw i32 %1, 1, !dbg !34
  store i32 %add, i32* %j, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %k, metadata !35, metadata !DIExpression()), !dbg !36
  %2 = load i32, i32* %left.addr, align 4, !dbg !37
  store i32 %2, i32* %k, align 4, !dbg !36
  call void @llvm.dbg.declare(metadata i64* %inv_count, metadata !38, metadata !DIExpression()), !dbg !39
  store i64 0, i64* %inv_count, align 8, !dbg !39
  br label %while.cond, !dbg !40

while.cond:                                       ; preds = %if.end, %entry
  %3 = load i32, i32* %i, align 4, !dbg !41
  %4 = load i32, i32* %mid.addr, align 4, !dbg !42
  %cmp = icmp sle i32 %3, %4, !dbg !43
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !44

land.rhs:                                         ; preds = %while.cond
  %5 = load i32, i32* %j, align 4, !dbg !45
  %6 = load i32, i32* %right.addr, align 4, !dbg !46
  %cmp1 = icmp sle i32 %5, %6, !dbg !47
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %7 = phi i1 [ false, %while.cond ], [ %cmp1, %land.rhs ], !dbg !48
  br i1 %7, label %while.body, label %while.end, !dbg !40

while.body:                                       ; preds = %land.end
  %8 = load i32, i32* @x
  %9 = load i32, i32* @y
  %10 = sub i32 %8, 1
  %11 = mul i32 %8, %10
  %12 = urem i32 %11, 2
  %13 = icmp eq i32 %12, 0
  %14 = icmp slt i32 %9, 10
  %15 = or i1 %13, %14
  br i1 %15, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %while.body, %originalBBalteredBB
  %16 = load i32*, i32** %arr.addr, align 8, !dbg !49
  %17 = load i32, i32* %i, align 4, !dbg !52
  %idxprom = sext i32 %17 to i64, !dbg !49
  %arrayidx = getelementptr inbounds i32, i32* %16, i64 %idxprom, !dbg !49
  %18 = load i32, i32* %arrayidx, align 4, !dbg !49
  %19 = load i32*, i32** %arr.addr, align 8, !dbg !53
  %20 = load i32, i32* %j, align 4, !dbg !54
  %idxprom2 = sext i32 %20 to i64, !dbg !53
  %arrayidx3 = getelementptr inbounds i32, i32* %19, i64 %idxprom2, !dbg !53
  %21 = load i32, i32* %arrayidx3, align 4, !dbg !53
  %cmp4 = icmp sle i32 %18, %21, !dbg !55
  %22 = load i32, i32* @x
  %23 = load i32, i32* @y
  %24 = sub i32 %22, 1
  %25 = mul i32 %22, %24
  %26 = urem i32 %25, 2
  %27 = icmp eq i32 %26, 0
  %28 = icmp slt i32 %23, 10
  %29 = or i1 %27, %28
  br i1 %29, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp4, label %if.then, label %if.else, !dbg !56

if.then:                                          ; preds = %originalBBpart2
  %30 = load i32*, i32** %arr.addr, align 8, !dbg !57
  %31 = load i32, i32* %i, align 4, !dbg !59
  %inc = add nsw i32 %31, 1, !dbg !59
  store i32 %inc, i32* %i, align 4, !dbg !59
  %idxprom5 = sext i32 %31 to i64, !dbg !57
  %arrayidx6 = getelementptr inbounds i32, i32* %30, i64 %idxprom5, !dbg !57
  %32 = load i32, i32* %arrayidx6, align 4, !dbg !57
  %33 = load i32*, i32** %temp.addr, align 8, !dbg !60
  %34 = load i32, i32* %k, align 4, !dbg !61
  %inc7 = add nsw i32 %34, 1, !dbg !61
  store i32 %inc7, i32* %k, align 4, !dbg !61
  %idxprom8 = sext i32 %34 to i64, !dbg !60
  %arrayidx9 = getelementptr inbounds i32, i32* %33, i64 %idxprom8, !dbg !60
  store i32 %32, i32* %arrayidx9, align 4, !dbg !62
  br label %if.end, !dbg !63

if.else:                                          ; preds = %originalBBpart2
  %35 = load i32*, i32** %arr.addr, align 8, !dbg !64
  %36 = load i32, i32* %j, align 4, !dbg !66
  %inc10 = add nsw i32 %36, 1, !dbg !66
  store i32 %inc10, i32* %j, align 4, !dbg !66
  %idxprom11 = sext i32 %36 to i64, !dbg !64
  %arrayidx12 = getelementptr inbounds i32, i32* %35, i64 %idxprom11, !dbg !64
  %37 = load i32, i32* %arrayidx12, align 4, !dbg !64
  %38 = load i32*, i32** %temp.addr, align 8, !dbg !67
  %39 = load i32, i32* %k, align 4, !dbg !68
  %inc13 = add nsw i32 %39, 1, !dbg !68
  store i32 %inc13, i32* %k, align 4, !dbg !68
  %idxprom14 = sext i32 %39 to i64, !dbg !67
  %arrayidx15 = getelementptr inbounds i32, i32* %38, i64 %idxprom14, !dbg !67
  store i32 %37, i32* %arrayidx15, align 4, !dbg !69
  %40 = load i32, i32* %mid.addr, align 4, !dbg !70
  %41 = load i32, i32* %i, align 4, !dbg !71
  %sub = sub nsw i32 %40, %41, !dbg !72
  %add16 = add nsw i32 %sub, 1, !dbg !73
  %conv = sext i32 %add16 to i64, !dbg !74
  %42 = load i64, i64* %inv_count, align 8, !dbg !75
  %add17 = add nsw i64 %42, %conv, !dbg !75
  store i64 %add17, i64* %inv_count, align 8, !dbg !75
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond, !dbg !40, !llvm.loop !76

while.end:                                        ; preds = %land.end
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBB47, label %originalBB47alteredBB

originalBB47:                                     ; preds = %while.end, %originalBB47alteredBB
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart249, label %originalBB47alteredBB

originalBBpart249:                                ; preds = %originalBB47
  br label %while.cond18, !dbg !78

while.cond18:                                     ; preds = %while.body21, %originalBBpart249
  %59 = load i32, i32* @x
  %60 = load i32, i32* @y
  %61 = sub i32 %59, 1
  %62 = mul i32 %59, %61
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %60, 10
  %66 = or i1 %64, %65
  br i1 %66, label %originalBB51, label %originalBB51alteredBB

originalBB51:                                     ; preds = %while.cond18, %originalBB51alteredBB
  %67 = load i32, i32* %i, align 4, !dbg !79
  %68 = load i32, i32* %mid.addr, align 4, !dbg !80
  %cmp19 = icmp sle i32 %67, %68, !dbg !81
  %69 = load i32, i32* @x
  %70 = load i32, i32* @y
  %71 = sub i32 %69, 1
  %72 = mul i32 %69, %71
  %73 = urem i32 %72, 2
  %74 = icmp eq i32 %73, 0
  %75 = icmp slt i32 %70, 10
  %76 = or i1 %74, %75
  br i1 %76, label %originalBBpart253, label %originalBB51alteredBB

originalBBpart253:                                ; preds = %originalBB51
  br i1 %cmp19, label %while.body21, label %while.end28, !dbg !78

while.body21:                                     ; preds = %originalBBpart253
  %77 = load i32*, i32** %arr.addr, align 8, !dbg !82
  %78 = load i32, i32* %i, align 4, !dbg !84
  %inc22 = add nsw i32 %78, 1, !dbg !84
  store i32 %inc22, i32* %i, align 4, !dbg !84
  %idxprom23 = sext i32 %78 to i64, !dbg !82
  %arrayidx24 = getelementptr inbounds i32, i32* %77, i64 %idxprom23, !dbg !82
  %79 = load i32, i32* %arrayidx24, align 4, !dbg !82
  %80 = load i32*, i32** %temp.addr, align 8, !dbg !85
  %81 = load i32, i32* %k, align 4, !dbg !86
  %inc25 = add nsw i32 %81, 1, !dbg !86
  store i32 %inc25, i32* %k, align 4, !dbg !86
  %idxprom26 = sext i32 %81 to i64, !dbg !85
  %arrayidx27 = getelementptr inbounds i32, i32* %80, i64 %idxprom26, !dbg !85
  store i32 %79, i32* %arrayidx27, align 4, !dbg !87
  br label %while.cond18, !dbg !78, !llvm.loop !88

while.end28:                                      ; preds = %originalBBpart253
  br label %while.cond29, !dbg !90

while.cond29:                                     ; preds = %while.body32, %while.end28
  %82 = load i32, i32* @x
  %83 = load i32, i32* @y
  %84 = sub i32 %82, 1
  %85 = mul i32 %82, %84
  %86 = urem i32 %85, 2
  %87 = icmp eq i32 %86, 0
  %88 = icmp slt i32 %83, 10
  %89 = or i1 %87, %88
  br i1 %89, label %originalBB55, label %originalBB55alteredBB

originalBB55:                                     ; preds = %while.cond29, %originalBB55alteredBB
  %90 = load i32, i32* %j, align 4, !dbg !91
  %91 = load i32, i32* %right.addr, align 4, !dbg !92
  %cmp30 = icmp sle i32 %90, %91, !dbg !93
  %92 = load i32, i32* @x
  %93 = load i32, i32* @y
  %94 = sub i32 %92, 1
  %95 = mul i32 %92, %94
  %96 = urem i32 %95, 2
  %97 = icmp eq i32 %96, 0
  %98 = icmp slt i32 %93, 10
  %99 = or i1 %97, %98
  br i1 %99, label %originalBBpart257, label %originalBB55alteredBB

originalBBpart257:                                ; preds = %originalBB55
  br i1 %cmp30, label %while.body32, label %while.end39, !dbg !90

while.body32:                                     ; preds = %originalBBpart257
  %100 = load i32*, i32** %arr.addr, align 8, !dbg !94
  %101 = load i32, i32* %j, align 4, !dbg !96
  %inc33 = add nsw i32 %101, 1, !dbg !96
  store i32 %inc33, i32* %j, align 4, !dbg !96
  %idxprom34 = sext i32 %101 to i64, !dbg !94
  %arrayidx35 = getelementptr inbounds i32, i32* %100, i64 %idxprom34, !dbg !94
  %102 = load i32, i32* %arrayidx35, align 4, !dbg !94
  %103 = load i32*, i32** %temp.addr, align 8, !dbg !97
  %104 = load i32, i32* %k, align 4, !dbg !98
  %inc36 = add nsw i32 %104, 1, !dbg !98
  store i32 %inc36, i32* %k, align 4, !dbg !98
  %idxprom37 = sext i32 %104 to i64, !dbg !97
  %arrayidx38 = getelementptr inbounds i32, i32* %103, i64 %idxprom37, !dbg !97
  store i32 %102, i32* %arrayidx38, align 4, !dbg !99
  br label %while.cond29, !dbg !90, !llvm.loop !100

while.end39:                                      ; preds = %originalBBpart257
  %105 = load i32, i32* %left.addr, align 4, !dbg !102
  store i32 %105, i32* %i, align 4, !dbg !104
  br label %for.cond, !dbg !105

for.cond:                                         ; preds = %originalBBpart273, %while.end39
  %106 = load i32, i32* %i, align 4, !dbg !106
  %107 = load i32, i32* %right.addr, align 4, !dbg !108
  %cmp40 = icmp sle i32 %106, %107, !dbg !109
  br i1 %cmp40, label %for.body, label %for.end, !dbg !110

for.body:                                         ; preds = %for.cond
  %108 = load i32*, i32** %temp.addr, align 8, !dbg !111
  %109 = load i32, i32* %i, align 4, !dbg !113
  %idxprom42 = sext i32 %109 to i64, !dbg !111
  %arrayidx43 = getelementptr inbounds i32, i32* %108, i64 %idxprom42, !dbg !111
  %110 = load i32, i32* %arrayidx43, align 4, !dbg !111
  %111 = load i32*, i32** %arr.addr, align 8, !dbg !114
  %112 = load i32, i32* %i, align 4, !dbg !115
  %idxprom44 = sext i32 %112 to i64, !dbg !114
  %arrayidx45 = getelementptr inbounds i32, i32* %111, i64 %idxprom44, !dbg !114
  store i32 %110, i32* %arrayidx45, align 4, !dbg !116
  br label %for.inc, !dbg !117

for.inc:                                          ; preds = %for.body
  %113 = load i32, i32* @x
  %114 = load i32, i32* @y
  %115 = sub i32 %113, 1
  %116 = mul i32 %113, %115
  %117 = urem i32 %116, 2
  %118 = icmp eq i32 %117, 0
  %119 = icmp slt i32 %114, 10
  %120 = or i1 %118, %119
  br i1 %120, label %originalBB59, label %originalBB59alteredBB

originalBB59:                                     ; preds = %for.inc, %originalBB59alteredBB
  %121 = load i32, i32* %i, align 4, !dbg !118
  %inc46 = add nsw i32 %121, 1, !dbg !118
  store i32 %inc46, i32* %i, align 4, !dbg !118
  %122 = load i32, i32* @x
  %123 = load i32, i32* @y
  %124 = sub i32 %122, 1
  %125 = mul i32 %122, %124
  %126 = urem i32 %125, 2
  %127 = icmp eq i32 %126, 0
  %128 = icmp slt i32 %123, 10
  %129 = or i1 %127, %128
  br i1 %129, label %originalBBpart273, label %originalBB59alteredBB

originalBBpart273:                                ; preds = %originalBB59
  br label %for.cond, !dbg !119, !llvm.loop !120

for.end:                                          ; preds = %for.cond
  %130 = load i64, i64* %inv_count, align 8, !dbg !122
  ret i64 %130, !dbg !123

originalBBalteredBB:                              ; preds = %originalBB, %while.body
  %131 = load i32*, i32** %arr.addr, align 8, !dbg !49
  %132 = load i32, i32* %i, align 4, !dbg !52
  %idxpromalteredBB = sext i32 %132 to i64, !dbg !49
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %131, i64 %idxpromalteredBB, !dbg !49
  %133 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !49
  %134 = load i32*, i32** %arr.addr, align 8, !dbg !53
  %135 = load i32, i32* %j, align 4, !dbg !54
  %idxprom2alteredBB = sext i32 %135 to i64, !dbg !53
  %arrayidx3alteredBB = getelementptr inbounds i32, i32* %134, i64 %idxprom2alteredBB, !dbg !53
  %136 = load i32, i32* %arrayidx3alteredBB, align 4, !dbg !53
  %cmp4alteredBB = icmp sle i32 %133, %136, !dbg !55
  br label %originalBB

originalBB47alteredBB:                            ; preds = %originalBB47, %while.end
  br label %originalBB47

originalBB51alteredBB:                            ; preds = %originalBB51, %while.cond18
  %137 = load i32, i32* %i, align 4, !dbg !79
  %138 = load i32, i32* %mid.addr, align 4, !dbg !80
  %cmp19alteredBB = icmp sle i32 %137, %138, !dbg !81
  br label %originalBB51

originalBB55alteredBB:                            ; preds = %originalBB55, %while.cond29
  %139 = load i32, i32* %j, align 4, !dbg !91
  %140 = load i32, i32* %right.addr, align 4, !dbg !92
  %cmp30alteredBB = icmp sle i32 %139, %140, !dbg !93
  br label %originalBB55

originalBB59alteredBB:                            ; preds = %originalBB59, %for.inc
  %141 = load i32, i32* %i, align 4, !dbg !118
  %_ = sub i32 0, %141
  %gen = add i32 %_, 1
  %_60 = shl i32 %141, 1
  %_61 = shl i32 %141, 1
  %_62 = sub i32 %141, 1
  %gen63 = mul i32 %_62, 1
  %_64 = sub i32 %141, 1
  %gen65 = mul i32 %_64, 1
  %_66 = sub i32 %141, 1
  %gen67 = mul i32 %_66, 1
  %_68 = sub i32 0, %141
  %gen69 = add i32 %_68, 1
  %_70 = sub i32 0, %141
  %gen71 = add i32 %_70, 1
  %inc46alteredBB = add nsw i32 %141, 1, !dbg !118
  store i32 %inc46alteredBB, i32* %i, align 4, !dbg !118
  br label %originalBB59
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i64 @merge_sort_and_count(i32* %arr, i32* %temp, i32 %left, i32 %right) #0 !dbg !124 {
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
  %temp.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %inv_count = alloca i64, align 8
  %mid = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !127, metadata !DIExpression()), !dbg !128
  store i32* %temp, i32** %temp.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addr, metadata !129, metadata !DIExpression()), !dbg !130
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !131, metadata !DIExpression()), !dbg !132
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !133, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.declare(metadata i64* %inv_count, metadata !135, metadata !DIExpression()), !dbg !136
  store i64 0, i64* %inv_count, align 8, !dbg !136
  %8 = load i32, i32* %left.addr, align 4, !dbg !137
  %9 = load i32, i32* %right.addr, align 4, !dbg !139
  %cmp = icmp slt i32 %8, %9, !dbg !140
  %10 = load i32, i32* @x.1
  %11 = load i32, i32* @y.2
  %12 = sub i32 %10, 1
  %13 = mul i32 %10, %12
  %14 = urem i32 %13, 2
  %15 = icmp eq i32 %14, 0
  %16 = icmp slt i32 %11, 10
  %17 = or i1 %15, %16
  br i1 %17, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp, label %if.then, label %if.end, !dbg !141

if.then:                                          ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %mid, metadata !142, metadata !DIExpression()), !dbg !144
  %18 = load i32, i32* %left.addr, align 4, !dbg !145
  %19 = load i32, i32* %right.addr, align 4, !dbg !146
  %add = add nsw i32 %18, %19, !dbg !147
  %div = sdiv i32 %add, 2, !dbg !148
  store i32 %div, i32* %mid, align 4, !dbg !144
  %20 = load i32*, i32** %arr.addr, align 8, !dbg !149
  %21 = load i32*, i32** %temp.addr, align 8, !dbg !150
  %22 = load i32, i32* %left.addr, align 4, !dbg !151
  %23 = load i32, i32* %mid, align 4, !dbg !152
  %call = call i64 @merge_sort_and_count(i32* %20, i32* %21, i32 %22, i32 %23), !dbg !153
  %24 = load i64, i64* %inv_count, align 8, !dbg !154
  %add1 = add nsw i64 %24, %call, !dbg !154
  store i64 %add1, i64* %inv_count, align 8, !dbg !154
  %25 = load i32*, i32** %arr.addr, align 8, !dbg !155
  %26 = load i32*, i32** %temp.addr, align 8, !dbg !156
  %27 = load i32, i32* %mid, align 4, !dbg !157
  %add2 = add nsw i32 %27, 1, !dbg !158
  %28 = load i32, i32* %right.addr, align 4, !dbg !159
  %call3 = call i64 @merge_sort_and_count(i32* %25, i32* %26, i32 %add2, i32 %28), !dbg !160
  %29 = load i64, i64* %inv_count, align 8, !dbg !161
  %add4 = add nsw i64 %29, %call3, !dbg !161
  store i64 %add4, i64* %inv_count, align 8, !dbg !161
  %30 = load i32*, i32** %arr.addr, align 8, !dbg !162
  %31 = load i32*, i32** %temp.addr, align 8, !dbg !163
  %32 = load i32, i32* %left.addr, align 4, !dbg !164
  %33 = load i32, i32* %mid, align 4, !dbg !165
  %34 = load i32, i32* %right.addr, align 4, !dbg !166
  %call5 = call i64 @merge_and_count(i32* %30, i32* %31, i32 %32, i32 %33, i32 %34), !dbg !167
  %35 = load i64, i64* %inv_count, align 8, !dbg !168
  %add6 = add nsw i64 %35, %call5, !dbg !168
  store i64 %add6, i64* %inv_count, align 8, !dbg !168
  br label %if.end, !dbg !169

if.end:                                           ; preds = %if.then, %originalBBpart2
  %36 = load i64, i64* %inv_count, align 8, !dbg !170
  ret i64 %36, !dbg !171

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %arr.addralteredBB = alloca i32*, align 8
  %temp.addralteredBB = alloca i32*, align 8
  %left.addralteredBB = alloca i32, align 4
  %right.addralteredBB = alloca i32, align 4
  %inv_countalteredBB = alloca i64, align 8
  %midalteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !172, metadata !DIExpression()), !dbg !128
  store i32* %temp, i32** %temp.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addralteredBB, metadata !178, metadata !DIExpression()), !dbg !130
  store i32 %left, i32* %left.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addralteredBB, metadata !179, metadata !DIExpression()), !dbg !132
  store i32 %right, i32* %right.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addralteredBB, metadata !180, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.declare(metadata i64* %inv_countalteredBB, metadata !181, metadata !DIExpression()), !dbg !136
  store i64 0, i64* %inv_countalteredBB, align 8, !dbg !136
  %37 = load i32, i32* %left.addralteredBB, align 4, !dbg !137
  %38 = load i32, i32* %right.addralteredBB, align 4, !dbg !139
  %cmpalteredBB = icmp slt i32 %37, %38, !dbg !140
  br label %originalBB
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !182 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %temp = alloca i32*, align 8
  %i = alloca i32, align 4
  %inv_count = alloca i64, align 8
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !188, metadata !DIExpression()), !dbg !189
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !190, metadata !DIExpression()), !dbg !191
  %0 = load i32, i32* %argc.addr, align 4, !dbg !192
  %cmp = icmp sle i32 %0, 1, !dbg !194
  br i1 %cmp, label %if.then, label %if.end, !dbg !195

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @x.3
  %2 = load i32, i32* @y.4
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then, %originalBBalteredBB
  store i32 1, i32* %retval, align 4, !dbg !196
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
  br label %return, !dbg !196

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !198, metadata !DIExpression()), !dbg !199
  %17 = load i32, i32* @x.3
  %18 = load i32, i32* @y.4
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB16, label %originalBB16alteredBB

originalBB16:                                     ; preds = %if.end, %originalBB16alteredBB
  %25 = load i32, i32* %argc.addr, align 4, !dbg !200
  %sub = sub nsw i32 %25, 1, !dbg !201
  store i32 %sub, i32* %n, align 4, !dbg !199
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !202, metadata !DIExpression()), !dbg !203
  %26 = load i32, i32* %n, align 4, !dbg !204
  %conv = sext i32 %26 to i64, !dbg !204
  %mul = mul i64 %conv, 4, !dbg !205
  %call = call i8* @malloc(i64 %mul), !dbg !206
  %27 = bitcast i8* %call to i32*, !dbg !207
  store i32* %27, i32** %arr, align 8, !dbg !203
  call void @llvm.dbg.declare(metadata i32** %temp, metadata !208, metadata !DIExpression()), !dbg !209
  %28 = load i32, i32* %n, align 4, !dbg !210
  %conv1 = sext i32 %28 to i64, !dbg !210
  %mul2 = mul i64 %conv1, 4, !dbg !211
  %call3 = call i8* @malloc(i64 %mul2), !dbg !212
  %29 = bitcast i8* %call3 to i32*, !dbg !213
  store i32* %29, i32** %temp, align 8, !dbg !209
  %30 = load i32*, i32** %arr, align 8, !dbg !214
  %tobool = icmp ne i32* %30, null, !dbg !214
  %31 = load i32, i32* @x.3
  %32 = load i32, i32* @y.4
  %33 = sub i32 %31, 1
  %34 = mul i32 %31, %33
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %32, 10
  %38 = or i1 %36, %37
  br i1 %38, label %originalBBpart238, label %originalBB16alteredBB

originalBBpart238:                                ; preds = %originalBB16
  br i1 %tobool, label %lor.lhs.false, label %if.then5, !dbg !216

lor.lhs.false:                                    ; preds = %originalBBpart238
  %39 = load i32, i32* @x.3
  %40 = load i32, i32* @y.4
  %41 = sub i32 %39, 1
  %42 = mul i32 %39, %41
  %43 = urem i32 %42, 2
  %44 = icmp eq i32 %43, 0
  %45 = icmp slt i32 %40, 10
  %46 = or i1 %44, %45
  br i1 %46, label %originalBB40, label %originalBB40alteredBB

originalBB40:                                     ; preds = %lor.lhs.false, %originalBB40alteredBB
  %47 = load i32*, i32** %temp, align 8, !dbg !217
  %tobool4 = icmp ne i32* %47, null, !dbg !217
  %48 = load i32, i32* @x.3
  %49 = load i32, i32* @y.4
  %50 = sub i32 %48, 1
  %51 = mul i32 %48, %50
  %52 = urem i32 %51, 2
  %53 = icmp eq i32 %52, 0
  %54 = icmp slt i32 %49, 10
  %55 = or i1 %53, %54
  br i1 %55, label %originalBBpart242, label %originalBB40alteredBB

originalBBpart242:                                ; preds = %originalBB40
  br i1 %tobool4, label %if.end6, label %if.then5, !dbg !218

if.then5:                                         ; preds = %originalBBpart242, %originalBBpart238
  store i32 1, i32* %retval, align 4, !dbg !219
  br label %return, !dbg !219

if.end6:                                          ; preds = %originalBBpart242
  call void @llvm.dbg.declare(metadata i32* %i, metadata !221, metadata !DIExpression()), !dbg !223
  store i32 0, i32* %i, align 4, !dbg !223
  br label %for.cond, !dbg !224

for.cond:                                         ; preds = %for.inc, %if.end6
  %56 = load i32, i32* %i, align 4, !dbg !225
  %57 = load i32, i32* %n, align 4, !dbg !227
  %cmp7 = icmp slt i32 %56, %57, !dbg !228
  br i1 %cmp7, label %for.body, label %for.end, !dbg !229

for.body:                                         ; preds = %for.cond
  %58 = load i32, i32* @x.3
  %59 = load i32, i32* @y.4
  %60 = sub i32 %58, 1
  %61 = mul i32 %58, %60
  %62 = urem i32 %61, 2
  %63 = icmp eq i32 %62, 0
  %64 = icmp slt i32 %59, 10
  %65 = or i1 %63, %64
  br i1 %65, label %originalBB44, label %originalBB44alteredBB

originalBB44:                                     ; preds = %for.body, %originalBB44alteredBB
  %66 = load i8**, i8*** %argv.addr, align 8, !dbg !230
  %67 = load i32, i32* %i, align 4, !dbg !232
  %add = add nsw i32 %67, 1, !dbg !233
  %idxprom = sext i32 %add to i64, !dbg !230
  %arrayidx = getelementptr inbounds i8*, i8** %66, i64 %idxprom, !dbg !230
  %68 = load i8*, i8** %arrayidx, align 8, !dbg !230
  %call9 = call i32 @atoi(i8* %68), !dbg !234
  %69 = load i32*, i32** %arr, align 8, !dbg !235
  %70 = load i32, i32* %i, align 4, !dbg !236
  %idxprom10 = sext i32 %70 to i64, !dbg !235
  %arrayidx11 = getelementptr inbounds i32, i32* %69, i64 %idxprom10, !dbg !235
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !237
  %71 = load i32, i32* @x.3
  %72 = load i32, i32* @y.4
  %73 = sub i32 %71, 1
  %74 = mul i32 %71, %73
  %75 = urem i32 %74, 2
  %76 = icmp eq i32 %75, 0
  %77 = icmp slt i32 %72, 10
  %78 = or i1 %76, %77
  br i1 %78, label %originalBBpart253, label %originalBB44alteredBB

originalBBpart253:                                ; preds = %originalBB44
  br label %for.inc, !dbg !238

for.inc:                                          ; preds = %originalBBpart253
  %79 = load i32, i32* %i, align 4, !dbg !239
  %inc = add nsw i32 %79, 1, !dbg !239
  store i32 %inc, i32* %i, align 4, !dbg !239
  br label %for.cond, !dbg !240, !llvm.loop !241

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i64* %inv_count, metadata !243, metadata !DIExpression()), !dbg !244
  %80 = load i32*, i32** %arr, align 8, !dbg !245
  %81 = load i32*, i32** %temp, align 8, !dbg !246
  %82 = load i32, i32* %n, align 4, !dbg !247
  %sub12 = sub nsw i32 %82, 1, !dbg !248
  %call13 = call i64 @merge_sort_and_count(i32* %80, i32* %81, i32 0, i32 %sub12), !dbg !249
  store i64 %call13, i64* %inv_count, align 8, !dbg !244
  %83 = load i64, i64* %inv_count, align 8, !dbg !250
  %conv14 = trunc i64 %83 to i32, !dbg !251
  store i32 %conv14, i32* @result, align 4, !dbg !252
  %84 = load i32*, i32** %arr, align 8, !dbg !253
  %85 = bitcast i32* %84 to i8*, !dbg !253
  call void @free(i8* %85), !dbg !254
  %86 = load i32*, i32** %temp, align 8, !dbg !255
  %87 = bitcast i32* %86 to i8*, !dbg !255
  call void @free(i8* %87), !dbg !256
  %call15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !257
  store i32 0, i32* %retval, align 4, !dbg !258
  br label %return, !dbg !258

return:                                           ; preds = %for.end, %if.then5, %originalBBpart2
  %88 = load i32, i32* %retval, align 4, !dbg !259
  ret i32 %88, !dbg !259

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !196
  br label %originalBB

originalBB16alteredBB:                            ; preds = %originalBB16, %if.end
  %89 = load i32, i32* %argc.addr, align 4, !dbg !200
  %_ = sub i32 0, %89
  %gen = add i32 %_, 1
  %_17 = sub i32 %89, 1
  %gen18 = mul i32 %_17, 1
  %_19 = sub i32 0, %89
  %gen20 = add i32 %_19, 1
  %_21 = sub i32 %89, 1
  %gen22 = mul i32 %_21, 1
  %_23 = shl i32 %89, 1
  %subalteredBB = sub nsw i32 %89, 1, !dbg !201
  store i32 %subalteredBB, i32* %n, align 4, !dbg !199
  call void @llvm.dbg.declare(metadata !4, metadata !260, metadata !DIExpression()), !dbg !203
  %90 = load i32, i32* %n, align 4, !dbg !204
  %convalteredBB = sext i32 %90 to i64, !dbg !204
  %_24 = shl i64 %convalteredBB, 4
  %_25 = sub i64 %convalteredBB, 4
  %gen26 = mul i64 %_25, 4
  %_27 = shl i64 %convalteredBB, 4
  %_28 = sub i64 %convalteredBB, 4
  %gen29 = mul i64 %_28, 4
  %_30 = sub i64 0, %convalteredBB
  %gen31 = add i64 %_30, 4
  %_32 = sub i64 0, %convalteredBB
  %gen33 = add i64 %_32, 4
  %_34 = shl i64 %convalteredBB, 4
  %_35 = sub i64 0, %convalteredBB
  %gen36 = add i64 %_35, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !205
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !206
  %91 = bitcast i8* %callalteredBB to i32*, !dbg !207
  store i32* %91, i32** %arr, align 8, !dbg !203
  call void @llvm.dbg.declare(metadata !4, metadata !266, metadata !DIExpression()), !dbg !209
  %92 = load i32, i32* %n, align 4, !dbg !210
  %conv1alteredBB = sext i32 %92 to i64, !dbg !210
  %mul2alteredBB = mul i64 %conv1alteredBB, 4, !dbg !211
  %call3alteredBB = call i8* @malloc(i64 %mul2alteredBB), !dbg !212
  %93 = bitcast i8* %call3alteredBB to i32*, !dbg !213
  store i32* %93, i32** %temp, align 8, !dbg !209
  %94 = load i32*, i32** %arr, align 8, !dbg !214
  %toboolalteredBB = icmp ne i32* %94, null, !dbg !214
  br label %originalBB16

originalBB40alteredBB:                            ; preds = %originalBB40, %lor.lhs.false
  %95 = load i32*, i32** %temp, align 8, !dbg !217
  %tobool4alteredBB = icmp ne i32* %95, null, !dbg !217
  br label %originalBB40

originalBB44alteredBB:                            ; preds = %originalBB44, %for.body
  %96 = load i8**, i8*** %argv.addr, align 8, !dbg !230
  %97 = load i32, i32* %i, align 4, !dbg !232
  %_45 = sub i32 %97, 1
  %gen46 = mul i32 %_45, 1
  %_47 = sub i32 0, %97
  %gen48 = add i32 %_47, 1
  %_49 = sub i32 0, %97
  %gen50 = add i32 %_49, 1
  %_51 = shl i32 %97, 1
  %addalteredBB = add nsw i32 %97, 1, !dbg !233
  %idxpromalteredBB = sext i32 %addalteredBB to i64, !dbg !230
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %96, i64 %idxpromalteredBB, !dbg !230
  %98 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !230
  %call9alteredBB = call i32 @atoi(i8* %98), !dbg !234
  %99 = load i32*, i32** %arr, align 8, !dbg !235
  %100 = load i32, i32* %i, align 4, !dbg !236
  %idxprom10alteredBB = sext i32 %100 to i64, !dbg !235
  %arrayidx11alteredBB = getelementptr inbounds i32, i32* %99, i64 %idxprom10alteredBB, !dbg !235
  store i32 %call9alteredBB, i32* %arrayidx11alteredBB, align 4, !dbg !237
  br label %originalBB44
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/inversions.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/inversions.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "merge_and_count", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!17, !6, !6, !7, !7, !7}
!17 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!18 = !DILocalVariable(name: "arr", arg: 1, scope: !14, file: !9, line: 27, type: !6)
!19 = !DILocation(line: 27, column: 26, scope: !14)
!20 = !DILocalVariable(name: "temp", arg: 2, scope: !14, file: !9, line: 27, type: !6)
!21 = !DILocation(line: 27, column: 37, scope: !14)
!22 = !DILocalVariable(name: "left", arg: 3, scope: !14, file: !9, line: 27, type: !7)
!23 = !DILocation(line: 27, column: 49, scope: !14)
!24 = !DILocalVariable(name: "mid", arg: 4, scope: !14, file: !9, line: 27, type: !7)
!25 = !DILocation(line: 27, column: 59, scope: !14)
!26 = !DILocalVariable(name: "right", arg: 5, scope: !14, file: !9, line: 27, type: !7)
!27 = !DILocation(line: 27, column: 68, scope: !14)
!28 = !DILocalVariable(name: "i", scope: !14, file: !9, line: 28, type: !7)
!29 = !DILocation(line: 28, column: 9, scope: !14)
!30 = !DILocation(line: 28, column: 13, scope: !14)
!31 = !DILocalVariable(name: "j", scope: !14, file: !9, line: 29, type: !7)
!32 = !DILocation(line: 29, column: 9, scope: !14)
!33 = !DILocation(line: 29, column: 13, scope: !14)
!34 = !DILocation(line: 29, column: 17, scope: !14)
!35 = !DILocalVariable(name: "k", scope: !14, file: !9, line: 30, type: !7)
!36 = !DILocation(line: 30, column: 9, scope: !14)
!37 = !DILocation(line: 30, column: 13, scope: !14)
!38 = !DILocalVariable(name: "inv_count", scope: !14, file: !9, line: 31, type: !17)
!39 = !DILocation(line: 31, column: 10, scope: !14)
!40 = !DILocation(line: 33, column: 5, scope: !14)
!41 = !DILocation(line: 33, column: 12, scope: !14)
!42 = !DILocation(line: 33, column: 17, scope: !14)
!43 = !DILocation(line: 33, column: 14, scope: !14)
!44 = !DILocation(line: 33, column: 21, scope: !14)
!45 = !DILocation(line: 33, column: 24, scope: !14)
!46 = !DILocation(line: 33, column: 29, scope: !14)
!47 = !DILocation(line: 33, column: 26, scope: !14)
!48 = !DILocation(line: 0, scope: !14)
!49 = !DILocation(line: 34, column: 13, scope: !50)
!50 = distinct !DILexicalBlock(scope: !51, file: !9, line: 34, column: 13)
!51 = distinct !DILexicalBlock(scope: !14, file: !9, line: 33, column: 36)
!52 = !DILocation(line: 34, column: 17, scope: !50)
!53 = !DILocation(line: 34, column: 23, scope: !50)
!54 = !DILocation(line: 34, column: 27, scope: !50)
!55 = !DILocation(line: 34, column: 20, scope: !50)
!56 = !DILocation(line: 34, column: 13, scope: !51)
!57 = !DILocation(line: 35, column: 25, scope: !58)
!58 = distinct !DILexicalBlock(scope: !50, file: !9, line: 34, column: 31)
!59 = !DILocation(line: 35, column: 30, scope: !58)
!60 = !DILocation(line: 35, column: 13, scope: !58)
!61 = !DILocation(line: 35, column: 19, scope: !58)
!62 = !DILocation(line: 35, column: 23, scope: !58)
!63 = !DILocation(line: 36, column: 9, scope: !58)
!64 = !DILocation(line: 37, column: 25, scope: !65)
!65 = distinct !DILexicalBlock(scope: !50, file: !9, line: 36, column: 16)
!66 = !DILocation(line: 37, column: 30, scope: !65)
!67 = !DILocation(line: 37, column: 13, scope: !65)
!68 = !DILocation(line: 37, column: 19, scope: !65)
!69 = !DILocation(line: 37, column: 23, scope: !65)
!70 = !DILocation(line: 38, column: 27, scope: !65)
!71 = !DILocation(line: 38, column: 33, scope: !65)
!72 = !DILocation(line: 38, column: 31, scope: !65)
!73 = !DILocation(line: 38, column: 35, scope: !65)
!74 = !DILocation(line: 38, column: 26, scope: !65)
!75 = !DILocation(line: 38, column: 23, scope: !65)
!76 = distinct !{!76, !40, !77}
!77 = !DILocation(line: 40, column: 5, scope: !14)
!78 = !DILocation(line: 42, column: 5, scope: !14)
!79 = !DILocation(line: 42, column: 12, scope: !14)
!80 = !DILocation(line: 42, column: 17, scope: !14)
!81 = !DILocation(line: 42, column: 14, scope: !14)
!82 = !DILocation(line: 43, column: 21, scope: !83)
!83 = distinct !DILexicalBlock(scope: !14, file: !9, line: 42, column: 22)
!84 = !DILocation(line: 43, column: 26, scope: !83)
!85 = !DILocation(line: 43, column: 9, scope: !83)
!86 = !DILocation(line: 43, column: 15, scope: !83)
!87 = !DILocation(line: 43, column: 19, scope: !83)
!88 = distinct !{!88, !78, !89}
!89 = !DILocation(line: 44, column: 5, scope: !14)
!90 = !DILocation(line: 45, column: 5, scope: !14)
!91 = !DILocation(line: 45, column: 12, scope: !14)
!92 = !DILocation(line: 45, column: 17, scope: !14)
!93 = !DILocation(line: 45, column: 14, scope: !14)
!94 = !DILocation(line: 46, column: 21, scope: !95)
!95 = distinct !DILexicalBlock(scope: !14, file: !9, line: 45, column: 24)
!96 = !DILocation(line: 46, column: 26, scope: !95)
!97 = !DILocation(line: 46, column: 9, scope: !95)
!98 = !DILocation(line: 46, column: 15, scope: !95)
!99 = !DILocation(line: 46, column: 19, scope: !95)
!100 = distinct !{!100, !90, !101}
!101 = !DILocation(line: 47, column: 5, scope: !14)
!102 = !DILocation(line: 49, column: 14, scope: !103)
!103 = distinct !DILexicalBlock(scope: !14, file: !9, line: 49, column: 5)
!104 = !DILocation(line: 49, column: 12, scope: !103)
!105 = !DILocation(line: 49, column: 10, scope: !103)
!106 = !DILocation(line: 49, column: 20, scope: !107)
!107 = distinct !DILexicalBlock(scope: !103, file: !9, line: 49, column: 5)
!108 = !DILocation(line: 49, column: 25, scope: !107)
!109 = !DILocation(line: 49, column: 22, scope: !107)
!110 = !DILocation(line: 49, column: 5, scope: !103)
!111 = !DILocation(line: 50, column: 18, scope: !112)
!112 = distinct !DILexicalBlock(scope: !107, file: !9, line: 49, column: 37)
!113 = !DILocation(line: 50, column: 23, scope: !112)
!114 = !DILocation(line: 50, column: 9, scope: !112)
!115 = !DILocation(line: 50, column: 13, scope: !112)
!116 = !DILocation(line: 50, column: 16, scope: !112)
!117 = !DILocation(line: 51, column: 5, scope: !112)
!118 = !DILocation(line: 49, column: 33, scope: !107)
!119 = !DILocation(line: 49, column: 5, scope: !107)
!120 = distinct !{!120, !110, !121}
!121 = !DILocation(line: 51, column: 5, scope: !103)
!122 = !DILocation(line: 53, column: 12, scope: !14)
!123 = !DILocation(line: 53, column: 5, scope: !14)
!124 = distinct !DISubprogram(name: "merge_sort_and_count", scope: !9, file: !9, line: 56, type: !125, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!125 = !DISubroutineType(types: !126)
!126 = !{!17, !6, !6, !7, !7}
!127 = !DILocalVariable(name: "arr", arg: 1, scope: !124, file: !9, line: 56, type: !6)
!128 = !DILocation(line: 56, column: 31, scope: !124)
!129 = !DILocalVariable(name: "temp", arg: 2, scope: !124, file: !9, line: 56, type: !6)
!130 = !DILocation(line: 56, column: 42, scope: !124)
!131 = !DILocalVariable(name: "left", arg: 3, scope: !124, file: !9, line: 56, type: !7)
!132 = !DILocation(line: 56, column: 54, scope: !124)
!133 = !DILocalVariable(name: "right", arg: 4, scope: !124, file: !9, line: 56, type: !7)
!134 = !DILocation(line: 56, column: 64, scope: !124)
!135 = !DILocalVariable(name: "inv_count", scope: !124, file: !9, line: 57, type: !17)
!136 = !DILocation(line: 57, column: 10, scope: !124)
!137 = !DILocation(line: 58, column: 9, scope: !138)
!138 = distinct !DILexicalBlock(scope: !124, file: !9, line: 58, column: 9)
!139 = !DILocation(line: 58, column: 16, scope: !138)
!140 = !DILocation(line: 58, column: 14, scope: !138)
!141 = !DILocation(line: 58, column: 9, scope: !124)
!142 = !DILocalVariable(name: "mid", scope: !143, file: !9, line: 59, type: !7)
!143 = distinct !DILexicalBlock(scope: !138, file: !9, line: 58, column: 23)
!144 = !DILocation(line: 59, column: 13, scope: !143)
!145 = !DILocation(line: 59, column: 20, scope: !143)
!146 = !DILocation(line: 59, column: 27, scope: !143)
!147 = !DILocation(line: 59, column: 25, scope: !143)
!148 = !DILocation(line: 59, column: 34, scope: !143)
!149 = !DILocation(line: 61, column: 43, scope: !143)
!150 = !DILocation(line: 61, column: 48, scope: !143)
!151 = !DILocation(line: 61, column: 54, scope: !143)
!152 = !DILocation(line: 61, column: 60, scope: !143)
!153 = !DILocation(line: 61, column: 22, scope: !143)
!154 = !DILocation(line: 61, column: 19, scope: !143)
!155 = !DILocation(line: 62, column: 43, scope: !143)
!156 = !DILocation(line: 62, column: 48, scope: !143)
!157 = !DILocation(line: 62, column: 54, scope: !143)
!158 = !DILocation(line: 62, column: 58, scope: !143)
!159 = !DILocation(line: 62, column: 63, scope: !143)
!160 = !DILocation(line: 62, column: 22, scope: !143)
!161 = !DILocation(line: 62, column: 19, scope: !143)
!162 = !DILocation(line: 63, column: 38, scope: !143)
!163 = !DILocation(line: 63, column: 43, scope: !143)
!164 = !DILocation(line: 63, column: 49, scope: !143)
!165 = !DILocation(line: 63, column: 55, scope: !143)
!166 = !DILocation(line: 63, column: 60, scope: !143)
!167 = !DILocation(line: 63, column: 22, scope: !143)
!168 = !DILocation(line: 63, column: 19, scope: !143)
!169 = !DILocation(line: 64, column: 5, scope: !143)
!170 = !DILocation(line: 65, column: 12, scope: !124)
!171 = !DILocation(line: 65, column: 5, scope: !124)
!172 = !DILocalVariable(name: "arr", arg: 1, scope: !173, file: !9, line: 56, type: !6)
!173 = distinct !DISubprogram(name: "merge_sort_and_count", scope: !9, file: !9, line: 56, type: !125, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !174, retainedNodes: !4)
!174 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !175, splitDebugInlining: false, nameTableKind: None)
!175 = !{!176}
!176 = !DIGlobalVariableExpression(var: !177, expr: !DIExpression())
!177 = distinct !DIGlobalVariable(name: "result", scope: !174, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!178 = !DILocalVariable(name: "temp", arg: 2, scope: !173, file: !9, line: 56, type: !6)
!179 = !DILocalVariable(name: "left", arg: 3, scope: !173, file: !9, line: 56, type: !7)
!180 = !DILocalVariable(name: "right", arg: 4, scope: !173, file: !9, line: 56, type: !7)
!181 = !DILocalVariable(name: "inv_count", scope: !173, file: !9, line: 57, type: !17)
!182 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 68, type: !183, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!183 = !DISubroutineType(types: !184)
!184 = !{!7, !7, !185}
!185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !186, size: 64)
!186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 64)
!187 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!188 = !DILocalVariable(name: "argc", arg: 1, scope: !182, file: !9, line: 68, type: !7)
!189 = !DILocation(line: 68, column: 14, scope: !182)
!190 = !DILocalVariable(name: "argv", arg: 2, scope: !182, file: !9, line: 68, type: !185)
!191 = !DILocation(line: 68, column: 26, scope: !182)
!192 = !DILocation(line: 69, column: 9, scope: !193)
!193 = distinct !DILexicalBlock(scope: !182, file: !9, line: 69, column: 9)
!194 = !DILocation(line: 69, column: 14, scope: !193)
!195 = !DILocation(line: 69, column: 9, scope: !182)
!196 = !DILocation(line: 70, column: 9, scope: !197)
!197 = distinct !DILexicalBlock(scope: !193, file: !9, line: 69, column: 20)
!198 = !DILocalVariable(name: "n", scope: !182, file: !9, line: 73, type: !7)
!199 = !DILocation(line: 73, column: 9, scope: !182)
!200 = !DILocation(line: 73, column: 13, scope: !182)
!201 = !DILocation(line: 73, column: 18, scope: !182)
!202 = !DILocalVariable(name: "arr", scope: !182, file: !9, line: 74, type: !6)
!203 = !DILocation(line: 74, column: 10, scope: !182)
!204 = !DILocation(line: 74, column: 30, scope: !182)
!205 = !DILocation(line: 74, column: 32, scope: !182)
!206 = !DILocation(line: 74, column: 23, scope: !182)
!207 = !DILocation(line: 74, column: 16, scope: !182)
!208 = !DILocalVariable(name: "temp", scope: !182, file: !9, line: 75, type: !6)
!209 = !DILocation(line: 75, column: 10, scope: !182)
!210 = !DILocation(line: 75, column: 31, scope: !182)
!211 = !DILocation(line: 75, column: 33, scope: !182)
!212 = !DILocation(line: 75, column: 24, scope: !182)
!213 = !DILocation(line: 75, column: 17, scope: !182)
!214 = !DILocation(line: 76, column: 10, scope: !215)
!215 = distinct !DILexicalBlock(scope: !182, file: !9, line: 76, column: 9)
!216 = !DILocation(line: 76, column: 14, scope: !215)
!217 = !DILocation(line: 76, column: 18, scope: !215)
!218 = !DILocation(line: 76, column: 9, scope: !182)
!219 = !DILocation(line: 77, column: 9, scope: !220)
!220 = distinct !DILexicalBlock(scope: !215, file: !9, line: 76, column: 24)
!221 = !DILocalVariable(name: "i", scope: !222, file: !9, line: 80, type: !7)
!222 = distinct !DILexicalBlock(scope: !182, file: !9, line: 80, column: 5)
!223 = !DILocation(line: 80, column: 14, scope: !222)
!224 = !DILocation(line: 80, column: 10, scope: !222)
!225 = !DILocation(line: 80, column: 21, scope: !226)
!226 = distinct !DILexicalBlock(scope: !222, file: !9, line: 80, column: 5)
!227 = !DILocation(line: 80, column: 25, scope: !226)
!228 = !DILocation(line: 80, column: 23, scope: !226)
!229 = !DILocation(line: 80, column: 5, scope: !222)
!230 = !DILocation(line: 81, column: 23, scope: !231)
!231 = distinct !DILexicalBlock(scope: !226, file: !9, line: 80, column: 33)
!232 = !DILocation(line: 81, column: 28, scope: !231)
!233 = !DILocation(line: 81, column: 30, scope: !231)
!234 = !DILocation(line: 81, column: 18, scope: !231)
!235 = !DILocation(line: 81, column: 9, scope: !231)
!236 = !DILocation(line: 81, column: 13, scope: !231)
!237 = !DILocation(line: 81, column: 16, scope: !231)
!238 = !DILocation(line: 82, column: 5, scope: !231)
!239 = !DILocation(line: 80, column: 28, scope: !226)
!240 = !DILocation(line: 80, column: 5, scope: !226)
!241 = distinct !{!241, !229, !242}
!242 = !DILocation(line: 82, column: 5, scope: !222)
!243 = !DILocalVariable(name: "inv_count", scope: !182, file: !9, line: 84, type: !17)
!244 = !DILocation(line: 84, column: 10, scope: !182)
!245 = !DILocation(line: 84, column: 43, scope: !182)
!246 = !DILocation(line: 84, column: 48, scope: !182)
!247 = !DILocation(line: 84, column: 57, scope: !182)
!248 = !DILocation(line: 84, column: 59, scope: !182)
!249 = !DILocation(line: 84, column: 22, scope: !182)
!250 = !DILocation(line: 86, column: 19, scope: !182)
!251 = !DILocation(line: 86, column: 14, scope: !182)
!252 = !DILocation(line: 86, column: 12, scope: !182)
!253 = !DILocation(line: 88, column: 10, scope: !182)
!254 = !DILocation(line: 88, column: 5, scope: !182)
!255 = !DILocation(line: 89, column: 10, scope: !182)
!256 = !DILocation(line: 89, column: 5, scope: !182)
!257 = !DILocation(line: 91, column: 5, scope: !182)
!258 = !DILocation(line: 92, column: 5, scope: !182)
!259 = !DILocation(line: 93, column: 1, scope: !182)
!260 = !DILocalVariable(name: "arr", scope: !261, file: !9, line: 74, type: !6)
!261 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 68, type: !183, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !262, retainedNodes: !4)
!262 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !263, splitDebugInlining: false, nameTableKind: None)
!263 = !{!264}
!264 = !DIGlobalVariableExpression(var: !265, expr: !DIExpression())
!265 = distinct !DIGlobalVariable(name: "result", scope: !262, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!266 = !DILocalVariable(name: "temp", scope: !261, file: !9, line: 75, type: !6)

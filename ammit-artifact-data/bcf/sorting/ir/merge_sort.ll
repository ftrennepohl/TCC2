; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c"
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
define dso_local void @merge(i32* %data, i32* %temp, i32 %left, i32 %mid, i32 %right) #0 !dbg !15 {
entry:
  %data.addr = alloca i32*, align 8
  %temp.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %mid.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  %k = alloca i32, align 4
  %l = alloca i32, align 4
  store i32* %data, i32** %data.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %data.addr, metadata !18, metadata !DIExpression()), !dbg !19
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
  store i32 %1, i32* %j, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %k, metadata !34, metadata !DIExpression()), !dbg !35
  %2 = load i32, i32* %left.addr, align 4, !dbg !36
  store i32 %2, i32* %k, align 4, !dbg !35
  br label %while.cond, !dbg !37

while.cond:                                       ; preds = %if.end, %entry
  %3 = load i32, i32* %i, align 4, !dbg !38
  %4 = load i32, i32* %mid.addr, align 4, !dbg !39
  %cmp = icmp slt i32 %3, %4, !dbg !40
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !41

land.rhs:                                         ; preds = %while.cond
  %5 = load i32, i32* %j, align 4, !dbg !42
  %6 = load i32, i32* %right.addr, align 4, !dbg !43
  %cmp1 = icmp slt i32 %5, %6, !dbg !44
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %7 = phi i1 [ false, %while.cond ], [ %cmp1, %land.rhs ], !dbg !45
  br i1 %7, label %while.body, label %while.end, !dbg !37

while.body:                                       ; preds = %land.end
  %8 = load i32*, i32** %data.addr, align 8, !dbg !46
  %9 = load i32, i32* %i, align 4, !dbg !49
  %idxprom = sext i32 %9 to i64, !dbg !46
  %arrayidx = getelementptr inbounds i32, i32* %8, i64 %idxprom, !dbg !46
  %10 = load i32, i32* %arrayidx, align 4, !dbg !46
  %11 = load i32*, i32** %data.addr, align 8, !dbg !50
  %12 = load i32, i32* %j, align 4, !dbg !51
  %idxprom2 = sext i32 %12 to i64, !dbg !50
  %arrayidx3 = getelementptr inbounds i32, i32* %11, i64 %idxprom2, !dbg !50
  %13 = load i32, i32* %arrayidx3, align 4, !dbg !50
  %cmp4 = icmp sle i32 %10, %13, !dbg !52
  br i1 %cmp4, label %if.then, label %if.else, !dbg !53

if.then:                                          ; preds = %while.body
  %14 = load i32*, i32** %data.addr, align 8, !dbg !54
  %15 = load i32, i32* %i, align 4, !dbg !56
  %inc = add nsw i32 %15, 1, !dbg !56
  store i32 %inc, i32* %i, align 4, !dbg !56
  %idxprom5 = sext i32 %15 to i64, !dbg !54
  %arrayidx6 = getelementptr inbounds i32, i32* %14, i64 %idxprom5, !dbg !54
  %16 = load i32, i32* %arrayidx6, align 4, !dbg !54
  %17 = load i32*, i32** %temp.addr, align 8, !dbg !57
  %18 = load i32, i32* %k, align 4, !dbg !58
  %inc7 = add nsw i32 %18, 1, !dbg !58
  store i32 %inc7, i32* %k, align 4, !dbg !58
  %idxprom8 = sext i32 %18 to i64, !dbg !57
  %arrayidx9 = getelementptr inbounds i32, i32* %17, i64 %idxprom8, !dbg !57
  store i32 %16, i32* %arrayidx9, align 4, !dbg !59
  br label %if.end, !dbg !60

if.else:                                          ; preds = %while.body
  %19 = load i32*, i32** %data.addr, align 8, !dbg !61
  %20 = load i32, i32* %j, align 4, !dbg !63
  %inc10 = add nsw i32 %20, 1, !dbg !63
  store i32 %inc10, i32* %j, align 4, !dbg !63
  %idxprom11 = sext i32 %20 to i64, !dbg !61
  %arrayidx12 = getelementptr inbounds i32, i32* %19, i64 %idxprom11, !dbg !61
  %21 = load i32, i32* %arrayidx12, align 4, !dbg !61
  %22 = load i32*, i32** %temp.addr, align 8, !dbg !64
  %23 = load i32, i32* %k, align 4, !dbg !65
  %inc13 = add nsw i32 %23, 1, !dbg !65
  store i32 %inc13, i32* %k, align 4, !dbg !65
  %idxprom14 = sext i32 %23 to i64, !dbg !64
  %arrayidx15 = getelementptr inbounds i32, i32* %22, i64 %idxprom14, !dbg !64
  store i32 %21, i32* %arrayidx15, align 4, !dbg !66
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond, !dbg !37, !llvm.loop !67

while.end:                                        ; preds = %land.end
  %24 = load i32, i32* @x
  %25 = load i32, i32* @y
  %26 = sub i32 %24, 1
  %27 = mul i32 %24, %26
  %28 = urem i32 %27, 2
  %29 = icmp eq i32 %28, 0
  %30 = icmp slt i32 %25, 10
  %31 = or i1 %29, %30
  br i1 %31, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %while.end, %originalBBalteredBB
  %32 = load i32, i32* @x
  %33 = load i32, i32* @y
  %34 = sub i32 %32, 1
  %35 = mul i32 %32, %34
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %33, 10
  %39 = or i1 %37, %38
  br i1 %39, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %while.cond16, !dbg !69

while.cond16:                                     ; preds = %originalBBpart260, %originalBBpart2
  %40 = load i32, i32* %i, align 4, !dbg !70
  %41 = load i32, i32* %mid.addr, align 4, !dbg !71
  %cmp17 = icmp slt i32 %40, %41, !dbg !72
  br i1 %cmp17, label %while.body18, label %while.end25, !dbg !69

while.body18:                                     ; preds = %while.cond16
  %42 = load i32, i32* @x
  %43 = load i32, i32* @y
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBB42, label %originalBB42alteredBB

originalBB42:                                     ; preds = %while.body18, %originalBB42alteredBB
  %50 = load i32*, i32** %data.addr, align 8, !dbg !73
  %51 = load i32, i32* %i, align 4, !dbg !75
  %inc19 = add nsw i32 %51, 1, !dbg !75
  store i32 %inc19, i32* %i, align 4, !dbg !75
  %idxprom20 = sext i32 %51 to i64, !dbg !73
  %arrayidx21 = getelementptr inbounds i32, i32* %50, i64 %idxprom20, !dbg !73
  %52 = load i32, i32* %arrayidx21, align 4, !dbg !73
  %53 = load i32*, i32** %temp.addr, align 8, !dbg !76
  %54 = load i32, i32* %k, align 4, !dbg !77
  %inc22 = add nsw i32 %54, 1, !dbg !77
  store i32 %inc22, i32* %k, align 4, !dbg !77
  %idxprom23 = sext i32 %54 to i64, !dbg !76
  %arrayidx24 = getelementptr inbounds i32, i32* %53, i64 %idxprom23, !dbg !76
  store i32 %52, i32* %arrayidx24, align 4, !dbg !78
  %55 = load i32, i32* @x
  %56 = load i32, i32* @y
  %57 = sub i32 %55, 1
  %58 = mul i32 %55, %57
  %59 = urem i32 %58, 2
  %60 = icmp eq i32 %59, 0
  %61 = icmp slt i32 %56, 10
  %62 = or i1 %60, %61
  br i1 %62, label %originalBBpart260, label %originalBB42alteredBB

originalBBpart260:                                ; preds = %originalBB42
  br label %while.cond16, !dbg !69, !llvm.loop !79

while.end25:                                      ; preds = %while.cond16
  br label %while.cond26, !dbg !81

while.cond26:                                     ; preds = %while.body28, %while.end25
  %63 = load i32, i32* %j, align 4, !dbg !82
  %64 = load i32, i32* %right.addr, align 4, !dbg !83
  %cmp27 = icmp slt i32 %63, %64, !dbg !84
  br i1 %cmp27, label %while.body28, label %while.end35, !dbg !81

while.body28:                                     ; preds = %while.cond26
  %65 = load i32*, i32** %data.addr, align 8, !dbg !85
  %66 = load i32, i32* %j, align 4, !dbg !87
  %inc29 = add nsw i32 %66, 1, !dbg !87
  store i32 %inc29, i32* %j, align 4, !dbg !87
  %idxprom30 = sext i32 %66 to i64, !dbg !85
  %arrayidx31 = getelementptr inbounds i32, i32* %65, i64 %idxprom30, !dbg !85
  %67 = load i32, i32* %arrayidx31, align 4, !dbg !85
  %68 = load i32*, i32** %temp.addr, align 8, !dbg !88
  %69 = load i32, i32* %k, align 4, !dbg !89
  %inc32 = add nsw i32 %69, 1, !dbg !89
  store i32 %inc32, i32* %k, align 4, !dbg !89
  %idxprom33 = sext i32 %69 to i64, !dbg !88
  %arrayidx34 = getelementptr inbounds i32, i32* %68, i64 %idxprom33, !dbg !88
  store i32 %67, i32* %arrayidx34, align 4, !dbg !90
  br label %while.cond26, !dbg !81, !llvm.loop !91

while.end35:                                      ; preds = %while.cond26
  call void @llvm.dbg.declare(metadata i32* %l, metadata !93, metadata !DIExpression()), !dbg !95
  %70 = load i32, i32* %left.addr, align 4, !dbg !96
  store i32 %70, i32* %l, align 4, !dbg !95
  br label %for.cond, !dbg !97

for.cond:                                         ; preds = %for.inc, %while.end35
  %71 = load i32, i32* %l, align 4, !dbg !98
  %72 = load i32, i32* %right.addr, align 4, !dbg !100
  %cmp36 = icmp slt i32 %71, %72, !dbg !101
  br i1 %cmp36, label %for.body, label %for.end, !dbg !102

for.body:                                         ; preds = %for.cond
  %73 = load i32*, i32** %temp.addr, align 8, !dbg !103
  %74 = load i32, i32* %l, align 4, !dbg !105
  %idxprom37 = sext i32 %74 to i64, !dbg !103
  %arrayidx38 = getelementptr inbounds i32, i32* %73, i64 %idxprom37, !dbg !103
  %75 = load i32, i32* %arrayidx38, align 4, !dbg !103
  %76 = load i32*, i32** %data.addr, align 8, !dbg !106
  %77 = load i32, i32* %l, align 4, !dbg !107
  %idxprom39 = sext i32 %77 to i64, !dbg !106
  %arrayidx40 = getelementptr inbounds i32, i32* %76, i64 %idxprom39, !dbg !106
  store i32 %75, i32* %arrayidx40, align 4, !dbg !108
  br label %for.inc, !dbg !109

for.inc:                                          ; preds = %for.body
  %78 = load i32, i32* %l, align 4, !dbg !110
  %inc41 = add nsw i32 %78, 1, !dbg !110
  store i32 %inc41, i32* %l, align 4, !dbg !110
  br label %for.cond, !dbg !111, !llvm.loop !112

for.end:                                          ; preds = %for.cond
  %79 = load i32, i32* @x
  %80 = load i32, i32* @y
  %81 = sub i32 %79, 1
  %82 = mul i32 %79, %81
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %80, 10
  %86 = or i1 %84, %85
  br i1 %86, label %originalBB62, label %originalBB62alteredBB

originalBB62:                                     ; preds = %for.end, %originalBB62alteredBB
  %87 = load i32, i32* @x
  %88 = load i32, i32* @y
  %89 = sub i32 %87, 1
  %90 = mul i32 %87, %89
  %91 = urem i32 %90, 2
  %92 = icmp eq i32 %91, 0
  %93 = icmp slt i32 %88, 10
  %94 = or i1 %92, %93
  br i1 %94, label %originalBBpart264, label %originalBB62alteredBB

originalBBpart264:                                ; preds = %originalBB62
  ret void, !dbg !114

originalBBalteredBB:                              ; preds = %originalBB, %while.end
  br label %originalBB

originalBB42alteredBB:                            ; preds = %originalBB42, %while.body18
  %95 = load i32*, i32** %data.addr, align 8, !dbg !73
  %96 = load i32, i32* %i, align 4, !dbg !75
  %_ = sub i32 0, %96
  %gen = add i32 %_, 1
  %_43 = shl i32 %96, 1
  %_44 = sub i32 %96, 1
  %gen45 = mul i32 %_44, 1
  %_46 = sub i32 %96, 1
  %gen47 = mul i32 %_46, 1
  %_48 = shl i32 %96, 1
  %_49 = shl i32 %96, 1
  %inc19alteredBB = add nsw i32 %96, 1, !dbg !75
  store i32 %inc19alteredBB, i32* %i, align 4, !dbg !75
  %idxprom20alteredBB = sext i32 %96 to i64, !dbg !73
  %arrayidx21alteredBB = getelementptr inbounds i32, i32* %95, i64 %idxprom20alteredBB, !dbg !73
  %97 = load i32, i32* %arrayidx21alteredBB, align 4, !dbg !73
  %98 = load i32*, i32** %temp.addr, align 8, !dbg !76
  %99 = load i32, i32* %k, align 4, !dbg !77
  %_50 = shl i32 %99, 1
  %_51 = sub i32 %99, 1
  %gen52 = mul i32 %_51, 1
  %_53 = sub i32 0, %99
  %gen54 = add i32 %_53, 1
  %_55 = sub i32 %99, 1
  %gen56 = mul i32 %_55, 1
  %_57 = sub i32 %99, 1
  %gen58 = mul i32 %_57, 1
  %inc22alteredBB = add nsw i32 %99, 1, !dbg !77
  store i32 %inc22alteredBB, i32* %k, align 4, !dbg !77
  %idxprom23alteredBB = sext i32 %99 to i64, !dbg !76
  %arrayidx24alteredBB = getelementptr inbounds i32, i32* %98, i64 %idxprom23alteredBB, !dbg !76
  store i32 %97, i32* %arrayidx24alteredBB, align 4, !dbg !78
  br label %originalBB42

originalBB62alteredBB:                            ; preds = %originalBB62, %for.end
  br label %originalBB62
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @merge_sort(i32* %data, i32* %temp, i32 %left, i32 %right) #0 !dbg !115 {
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
  %data.addr = alloca i32*, align 8
  %temp.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %mid = alloca i32, align 4
  store i32* %data, i32** %data.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %data.addr, metadata !118, metadata !DIExpression()), !dbg !119
  store i32* %temp, i32** %temp.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addr, metadata !120, metadata !DIExpression()), !dbg !121
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !122, metadata !DIExpression()), !dbg !123
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !124, metadata !DIExpression()), !dbg !125
  %8 = load i32, i32* %right.addr, align 4, !dbg !126
  %9 = load i32, i32* %left.addr, align 4, !dbg !128
  %sub = sub nsw i32 %8, %9, !dbg !129
  %cmp = icmp sle i32 %sub, 1, !dbg !130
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !131

if.then:                                          ; preds = %originalBBpart2
  br label %return, !dbg !132

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %mid, metadata !133, metadata !DIExpression()), !dbg !134
  %18 = load i32, i32* %left.addr, align 4, !dbg !135
  %19 = load i32, i32* %right.addr, align 4, !dbg !136
  %add = add nsw i32 %18, %19, !dbg !137
  %div = sdiv i32 %add, 2, !dbg !138
  store i32 %div, i32* %mid, align 4, !dbg !134
  %20 = load i32*, i32** %data.addr, align 8, !dbg !139
  %21 = load i32*, i32** %temp.addr, align 8, !dbg !140
  %22 = load i32, i32* %left.addr, align 4, !dbg !141
  %23 = load i32, i32* %mid, align 4, !dbg !142
  call void @merge_sort(i32* %20, i32* %21, i32 %22, i32 %23), !dbg !143
  %24 = load i32*, i32** %data.addr, align 8, !dbg !144
  %25 = load i32*, i32** %temp.addr, align 8, !dbg !145
  %26 = load i32, i32* %mid, align 4, !dbg !146
  %27 = load i32, i32* %right.addr, align 4, !dbg !147
  call void @merge_sort(i32* %24, i32* %25, i32 %26, i32 %27), !dbg !148
  %28 = load i32*, i32** %data.addr, align 8, !dbg !149
  %29 = load i32*, i32** %temp.addr, align 8, !dbg !150
  %30 = load i32, i32* %left.addr, align 4, !dbg !151
  %31 = load i32, i32* %mid, align 4, !dbg !152
  %32 = load i32, i32* %right.addr, align 4, !dbg !153
  call void @merge(i32* %28, i32* %29, i32 %30, i32 %31, i32 %32), !dbg !154
  br label %return, !dbg !155

return:                                           ; preds = %if.end, %if.then
  ret void, !dbg !155

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %data.addralteredBB = alloca i32*, align 8
  %temp.addralteredBB = alloca i32*, align 8
  %left.addralteredBB = alloca i32, align 4
  %right.addralteredBB = alloca i32, align 4
  %midalteredBB = alloca i32, align 4
  store i32* %data, i32** %data.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %data.addralteredBB, metadata !156, metadata !DIExpression()), !dbg !119
  store i32* %temp, i32** %temp.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addralteredBB, metadata !162, metadata !DIExpression()), !dbg !121
  store i32 %left, i32* %left.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addralteredBB, metadata !163, metadata !DIExpression()), !dbg !123
  store i32 %right, i32* %right.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addralteredBB, metadata !164, metadata !DIExpression()), !dbg !125
  %33 = load i32, i32* %right.addralteredBB, align 4, !dbg !126
  %34 = load i32, i32* %left.addralteredBB, align 4, !dbg !128
  %_ = shl i32 %33, %34
  %_1 = sub i32 %33, %34
  %gen = mul i32 %_1, %34
  %_2 = sub i32 0, %33
  %gen3 = add i32 %_2, %34
  %subalteredBB = sub nsw i32 %33, %34, !dbg !129
  %cmpalteredBB = icmp sle i32 %subalteredBB, 1, !dbg !130
  br label %originalBB
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !165 {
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
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %temp = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !171, metadata !DIExpression()), !dbg !172
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !173, metadata !DIExpression()), !dbg !174
  %8 = load i32, i32* %argc.addr, align 4, !dbg !175
  %cmp = icmp sle i32 %8, 1, !dbg !177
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !178

if.then:                                          ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !179
  br label %return, !dbg !179

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %n, metadata !181, metadata !DIExpression()), !dbg !182
  %17 = load i32, i32* %argc.addr, align 4, !dbg !183
  %sub = sub nsw i32 %17, 1, !dbg !184
  store i32 %sub, i32* %n, align 4, !dbg !182
  call void @llvm.dbg.declare(metadata i32** %data, metadata !185, metadata !DIExpression()), !dbg !186
  %18 = load i32, i32* %n, align 4, !dbg !187
  %conv = sext i32 %18 to i64, !dbg !188
  %mul = mul i64 %conv, 4, !dbg !189
  %call = call i8* @malloc(i64 %mul), !dbg !190
  %19 = bitcast i8* %call to i32*, !dbg !191
  store i32* %19, i32** %data, align 8, !dbg !186
  %20 = load i32*, i32** %data, align 8, !dbg !192
  %tobool = icmp ne i32* %20, null, !dbg !192
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !194

if.then1:                                         ; preds = %if.end
  %21 = load i32, i32* @x.3
  %22 = load i32, i32* @y.4
  %23 = sub i32 %21, 1
  %24 = mul i32 %21, %23
  %25 = urem i32 %24, 2
  %26 = icmp eq i32 %25, 0
  %27 = icmp slt i32 %22, 10
  %28 = or i1 %26, %27
  br i1 %28, label %originalBB16, label %originalBB16alteredBB

originalBB16:                                     ; preds = %if.then1, %originalBB16alteredBB
  store i32 1, i32* %retval, align 4, !dbg !195
  %29 = load i32, i32* @x.3
  %30 = load i32, i32* @y.4
  %31 = sub i32 %29, 1
  %32 = mul i32 %29, %31
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %30, 10
  %36 = or i1 %34, %35
  br i1 %36, label %originalBBpart218, label %originalBB16alteredBB

originalBBpart218:                                ; preds = %originalBB16
  br label %return, !dbg !195

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32** %temp, metadata !196, metadata !DIExpression()), !dbg !197
  %37 = load i32, i32* @x.3
  %38 = load i32, i32* @y.4
  %39 = sub i32 %37, 1
  %40 = mul i32 %37, %39
  %41 = urem i32 %40, 2
  %42 = icmp eq i32 %41, 0
  %43 = icmp slt i32 %38, 10
  %44 = or i1 %42, %43
  br i1 %44, label %originalBB20, label %originalBB20alteredBB

originalBB20:                                     ; preds = %if.end2, %originalBB20alteredBB
  %45 = load i32, i32* %n, align 4, !dbg !198
  %conv3 = sext i32 %45 to i64, !dbg !199
  %mul4 = mul i64 %conv3, 4, !dbg !200
  %call5 = call i8* @malloc(i64 %mul4), !dbg !201
  %46 = bitcast i8* %call5 to i32*, !dbg !202
  store i32* %46, i32** %temp, align 8, !dbg !197
  %47 = load i32*, i32** %temp, align 8, !dbg !203
  %tobool6 = icmp ne i32* %47, null, !dbg !203
  %48 = load i32, i32* @x.3
  %49 = load i32, i32* @y.4
  %50 = sub i32 %48, 1
  %51 = mul i32 %48, %50
  %52 = urem i32 %51, 2
  %53 = icmp eq i32 %52, 0
  %54 = icmp slt i32 %49, 10
  %55 = or i1 %53, %54
  br i1 %55, label %originalBBpart230, label %originalBB20alteredBB

originalBBpart230:                                ; preds = %originalBB20
  br i1 %tobool6, label %if.end8, label %if.then7, !dbg !205

if.then7:                                         ; preds = %originalBBpart230
  %56 = load i32, i32* @x.3
  %57 = load i32, i32* @y.4
  %58 = sub i32 %56, 1
  %59 = mul i32 %56, %58
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %57, 10
  %63 = or i1 %61, %62
  br i1 %63, label %originalBB32, label %originalBB32alteredBB

originalBB32:                                     ; preds = %if.then7, %originalBB32alteredBB
  %64 = load i32*, i32** %data, align 8, !dbg !206
  %65 = bitcast i32* %64 to i8*, !dbg !206
  call void @free(i8* %65), !dbg !208
  store i32 1, i32* %retval, align 4, !dbg !209
  %66 = load i32, i32* @x.3
  %67 = load i32, i32* @y.4
  %68 = sub i32 %66, 1
  %69 = mul i32 %66, %68
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %67, 10
  %73 = or i1 %71, %72
  br i1 %73, label %originalBBpart234, label %originalBB32alteredBB

originalBBpart234:                                ; preds = %originalBB32
  br label %return, !dbg !209

if.end8:                                          ; preds = %originalBBpart230
  call void @llvm.dbg.declare(metadata i32* %i, metadata !210, metadata !DIExpression()), !dbg !212
  %74 = load i32, i32* @x.3
  %75 = load i32, i32* @y.4
  %76 = sub i32 %74, 1
  %77 = mul i32 %74, %76
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %75, 10
  %81 = or i1 %79, %80
  br i1 %81, label %originalBB36, label %originalBB36alteredBB

originalBB36:                                     ; preds = %if.end8, %originalBB36alteredBB
  store i32 0, i32* %i, align 4, !dbg !212
  %82 = load i32, i32* @x.3
  %83 = load i32, i32* @y.4
  %84 = sub i32 %82, 1
  %85 = mul i32 %82, %84
  %86 = urem i32 %85, 2
  %87 = icmp eq i32 %86, 0
  %88 = icmp slt i32 %83, 10
  %89 = or i1 %87, %88
  br i1 %89, label %originalBBpart238, label %originalBB36alteredBB

originalBBpart238:                                ; preds = %originalBB36
  br label %for.cond, !dbg !213

for.cond:                                         ; preds = %for.inc, %originalBBpart238
  %90 = load i32, i32* %i, align 4, !dbg !214
  %91 = load i32, i32* %n, align 4, !dbg !216
  %cmp9 = icmp slt i32 %90, %91, !dbg !217
  br i1 %cmp9, label %for.body, label %for.end, !dbg !218

for.body:                                         ; preds = %for.cond
  %92 = load i32, i32* @x.3
  %93 = load i32, i32* @y.4
  %94 = sub i32 %92, 1
  %95 = mul i32 %92, %94
  %96 = urem i32 %95, 2
  %97 = icmp eq i32 %96, 0
  %98 = icmp slt i32 %93, 10
  %99 = or i1 %97, %98
  br i1 %99, label %originalBB40, label %originalBB40alteredBB

originalBB40:                                     ; preds = %for.body, %originalBB40alteredBB
  %100 = load i8**, i8*** %argv.addr, align 8, !dbg !219
  %101 = load i32, i32* %i, align 4, !dbg !221
  %add = add nsw i32 %101, 1, !dbg !222
  %idxprom = sext i32 %add to i64, !dbg !219
  %arrayidx = getelementptr inbounds i8*, i8** %100, i64 %idxprom, !dbg !219
  %102 = load i8*, i8** %arrayidx, align 8, !dbg !219
  %call11 = call i32 @atoi(i8* %102), !dbg !223
  %103 = load i32*, i32** %data, align 8, !dbg !224
  %104 = load i32, i32* %i, align 4, !dbg !225
  %idxprom12 = sext i32 %104 to i64, !dbg !224
  %arrayidx13 = getelementptr inbounds i32, i32* %103, i64 %idxprom12, !dbg !224
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !226
  %105 = load i32, i32* @x.3
  %106 = load i32, i32* @y.4
  %107 = sub i32 %105, 1
  %108 = mul i32 %105, %107
  %109 = urem i32 %108, 2
  %110 = icmp eq i32 %109, 0
  %111 = icmp slt i32 %106, 10
  %112 = or i1 %110, %111
  br i1 %112, label %originalBBpart244, label %originalBB40alteredBB

originalBBpart244:                                ; preds = %originalBB40
  br label %for.inc, !dbg !227

for.inc:                                          ; preds = %originalBBpart244
  %113 = load i32, i32* %i, align 4, !dbg !228
  %inc = add nsw i32 %113, 1, !dbg !228
  store i32 %inc, i32* %i, align 4, !dbg !228
  br label %for.cond, !dbg !229, !llvm.loop !230

for.end:                                          ; preds = %for.cond
  %114 = load i32*, i32** %data, align 8, !dbg !232
  %115 = load i32*, i32** %temp, align 8, !dbg !233
  %116 = load i32, i32* %n, align 4, !dbg !234
  call void @merge_sort(i32* %114, i32* %115, i32 0, i32 %116), !dbg !235
  %117 = load i32*, i32** %data, align 8, !dbg !236
  %arrayidx14 = getelementptr inbounds i32, i32* %117, i64 0, !dbg !236
  %118 = load i32, i32* %arrayidx14, align 4, !dbg !236
  store i32 %118, i32* @result, align 4, !dbg !237
  %119 = load i32*, i32** %temp, align 8, !dbg !238
  %120 = bitcast i32* %119 to i8*, !dbg !238
  call void @free(i8* %120), !dbg !239
  %121 = load i32*, i32** %data, align 8, !dbg !240
  %122 = bitcast i32* %121 to i8*, !dbg !240
  call void @free(i8* %122), !dbg !241
  %call15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !242
  store i32 0, i32* %retval, align 4, !dbg !243
  br label %return, !dbg !243

return:                                           ; preds = %for.end, %originalBBpart234, %originalBBpart218, %if.then
  %123 = load i32, i32* %retval, align 4, !dbg !244
  ret i32 %123, !dbg !244

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %dataalteredBB = alloca i32*, align 8
  %tempalteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !245, metadata !DIExpression()), !dbg !172
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !251, metadata !DIExpression()), !dbg !174
  %124 = load i32, i32* %argc.addralteredBB, align 4, !dbg !175
  %cmpalteredBB = icmp sle i32 %124, 1, !dbg !177
  br label %originalBB

originalBB16alteredBB:                            ; preds = %originalBB16, %if.then1
  store i32 1, i32* %retval, align 4, !dbg !195
  br label %originalBB16

originalBB20alteredBB:                            ; preds = %originalBB20, %if.end2
  %125 = load i32, i32* %n, align 4, !dbg !198
  %conv3alteredBB = sext i32 %125 to i64, !dbg !199
  %_ = sub i64 %conv3alteredBB, 4
  %gen = mul i64 %_, 4
  %_21 = sub i64 0, %conv3alteredBB
  %gen22 = add i64 %_21, 4
  %_23 = sub i64 0, %conv3alteredBB
  %gen24 = add i64 %_23, 4
  %_25 = sub i64 0, %conv3alteredBB
  %gen26 = add i64 %_25, 4
  %_27 = sub i64 %conv3alteredBB, 4
  %gen28 = mul i64 %_27, 4
  %mul4alteredBB = mul i64 %conv3alteredBB, 4, !dbg !200
  %call5alteredBB = call i8* @malloc(i64 %mul4alteredBB), !dbg !201
  %126 = bitcast i8* %call5alteredBB to i32*, !dbg !202
  store i32* %126, i32** %temp, align 8, !dbg !197
  %127 = load i32*, i32** %temp, align 8, !dbg !203
  %tobool6alteredBB = icmp ne i32* %127, null, !dbg !203
  br label %originalBB20

originalBB32alteredBB:                            ; preds = %originalBB32, %if.then7
  %128 = load i32*, i32** %data, align 8, !dbg !206
  %129 = bitcast i32* %128 to i8*, !dbg !206
  call void @free(i8* %129), !dbg !208
  store i32 1, i32* %retval, align 4, !dbg !209
  br label %originalBB32

originalBB36alteredBB:                            ; preds = %originalBB36, %if.end8
  store i32 0, i32* %i, align 4, !dbg !212
  br label %originalBB36

originalBB40alteredBB:                            ; preds = %originalBB40, %for.body
  %130 = load i8**, i8*** %argv.addr, align 8, !dbg !219
  %131 = load i32, i32* %i, align 4, !dbg !221
  %_41 = sub i32 0, %131
  %gen42 = add i32 %_41, 1
  %addalteredBB = add nsw i32 %131, 1, !dbg !222
  %idxpromalteredBB = sext i32 %addalteredBB to i64, !dbg !219
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %130, i64 %idxpromalteredBB, !dbg !219
  %132 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !219
  %call11alteredBB = call i32 @atoi(i8* %132), !dbg !223
  %133 = load i32*, i32** %data, align 8, !dbg !224
  %134 = load i32, i32* %i, align 4, !dbg !225
  %idxprom12alteredBB = sext i32 %134 to i64, !dbg !224
  %arrayidx13alteredBB = getelementptr inbounds i32, i32* %133, i64 %idxprom12alteredBB, !dbg !224
  store i32 %call11alteredBB, i32* %arrayidx13alteredBB, align 4, !dbg !226
  br label %originalBB40
}

declare dso_local i8* @malloc(i64) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/merge_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "merge", scope: !10, file: !10, line: 21, type: !16, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !6, !6, !7, !7, !7}
!18 = !DILocalVariable(name: "data", arg: 1, scope: !15, file: !10, line: 21, type: !6)
!19 = !DILocation(line: 21, column: 17, scope: !15)
!20 = !DILocalVariable(name: "temp", arg: 2, scope: !15, file: !10, line: 21, type: !6)
!21 = !DILocation(line: 21, column: 28, scope: !15)
!22 = !DILocalVariable(name: "left", arg: 3, scope: !15, file: !10, line: 21, type: !7)
!23 = !DILocation(line: 21, column: 38, scope: !15)
!24 = !DILocalVariable(name: "mid", arg: 4, scope: !15, file: !10, line: 21, type: !7)
!25 = !DILocation(line: 21, column: 48, scope: !15)
!26 = !DILocalVariable(name: "right", arg: 5, scope: !15, file: !10, line: 21, type: !7)
!27 = !DILocation(line: 21, column: 57, scope: !15)
!28 = !DILocalVariable(name: "i", scope: !15, file: !10, line: 22, type: !7)
!29 = !DILocation(line: 22, column: 9, scope: !15)
!30 = !DILocation(line: 22, column: 13, scope: !15)
!31 = !DILocalVariable(name: "j", scope: !15, file: !10, line: 23, type: !7)
!32 = !DILocation(line: 23, column: 9, scope: !15)
!33 = !DILocation(line: 23, column: 13, scope: !15)
!34 = !DILocalVariable(name: "k", scope: !15, file: !10, line: 24, type: !7)
!35 = !DILocation(line: 24, column: 9, scope: !15)
!36 = !DILocation(line: 24, column: 13, scope: !15)
!37 = !DILocation(line: 26, column: 5, scope: !15)
!38 = !DILocation(line: 26, column: 12, scope: !15)
!39 = !DILocation(line: 26, column: 16, scope: !15)
!40 = !DILocation(line: 26, column: 14, scope: !15)
!41 = !DILocation(line: 26, column: 20, scope: !15)
!42 = !DILocation(line: 26, column: 23, scope: !15)
!43 = !DILocation(line: 26, column: 27, scope: !15)
!44 = !DILocation(line: 26, column: 25, scope: !15)
!45 = !DILocation(line: 0, scope: !15)
!46 = !DILocation(line: 27, column: 13, scope: !47)
!47 = distinct !DILexicalBlock(scope: !48, file: !10, line: 27, column: 13)
!48 = distinct !DILexicalBlock(scope: !15, file: !10, line: 26, column: 34)
!49 = !DILocation(line: 27, column: 18, scope: !47)
!50 = !DILocation(line: 27, column: 24, scope: !47)
!51 = !DILocation(line: 27, column: 29, scope: !47)
!52 = !DILocation(line: 27, column: 21, scope: !47)
!53 = !DILocation(line: 27, column: 13, scope: !48)
!54 = !DILocation(line: 28, column: 25, scope: !55)
!55 = distinct !DILexicalBlock(scope: !47, file: !10, line: 27, column: 33)
!56 = !DILocation(line: 28, column: 31, scope: !55)
!57 = !DILocation(line: 28, column: 13, scope: !55)
!58 = !DILocation(line: 28, column: 19, scope: !55)
!59 = !DILocation(line: 28, column: 23, scope: !55)
!60 = !DILocation(line: 29, column: 9, scope: !55)
!61 = !DILocation(line: 30, column: 25, scope: !62)
!62 = distinct !DILexicalBlock(scope: !47, file: !10, line: 29, column: 16)
!63 = !DILocation(line: 30, column: 31, scope: !62)
!64 = !DILocation(line: 30, column: 13, scope: !62)
!65 = !DILocation(line: 30, column: 19, scope: !62)
!66 = !DILocation(line: 30, column: 23, scope: !62)
!67 = distinct !{!67, !37, !68}
!68 = !DILocation(line: 32, column: 5, scope: !15)
!69 = !DILocation(line: 34, column: 5, scope: !15)
!70 = !DILocation(line: 34, column: 12, scope: !15)
!71 = !DILocation(line: 34, column: 16, scope: !15)
!72 = !DILocation(line: 34, column: 14, scope: !15)
!73 = !DILocation(line: 35, column: 21, scope: !74)
!74 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 21)
!75 = !DILocation(line: 35, column: 27, scope: !74)
!76 = !DILocation(line: 35, column: 9, scope: !74)
!77 = !DILocation(line: 35, column: 15, scope: !74)
!78 = !DILocation(line: 35, column: 19, scope: !74)
!79 = distinct !{!79, !69, !80}
!80 = !DILocation(line: 36, column: 5, scope: !15)
!81 = !DILocation(line: 38, column: 5, scope: !15)
!82 = !DILocation(line: 38, column: 12, scope: !15)
!83 = !DILocation(line: 38, column: 16, scope: !15)
!84 = !DILocation(line: 38, column: 14, scope: !15)
!85 = !DILocation(line: 39, column: 21, scope: !86)
!86 = distinct !DILexicalBlock(scope: !15, file: !10, line: 38, column: 23)
!87 = !DILocation(line: 39, column: 27, scope: !86)
!88 = !DILocation(line: 39, column: 9, scope: !86)
!89 = !DILocation(line: 39, column: 15, scope: !86)
!90 = !DILocation(line: 39, column: 19, scope: !86)
!91 = distinct !{!91, !81, !92}
!92 = !DILocation(line: 40, column: 5, scope: !15)
!93 = !DILocalVariable(name: "l", scope: !94, file: !10, line: 42, type: !7)
!94 = distinct !DILexicalBlock(scope: !15, file: !10, line: 42, column: 5)
!95 = !DILocation(line: 42, column: 14, scope: !94)
!96 = !DILocation(line: 42, column: 18, scope: !94)
!97 = !DILocation(line: 42, column: 10, scope: !94)
!98 = !DILocation(line: 42, column: 24, scope: !99)
!99 = distinct !DILexicalBlock(scope: !94, file: !10, line: 42, column: 5)
!100 = !DILocation(line: 42, column: 28, scope: !99)
!101 = !DILocation(line: 42, column: 26, scope: !99)
!102 = !DILocation(line: 42, column: 5, scope: !94)
!103 = !DILocation(line: 43, column: 19, scope: !104)
!104 = distinct !DILexicalBlock(scope: !99, file: !10, line: 42, column: 40)
!105 = !DILocation(line: 43, column: 24, scope: !104)
!106 = !DILocation(line: 43, column: 9, scope: !104)
!107 = !DILocation(line: 43, column: 14, scope: !104)
!108 = !DILocation(line: 43, column: 17, scope: !104)
!109 = !DILocation(line: 44, column: 5, scope: !104)
!110 = !DILocation(line: 42, column: 35, scope: !99)
!111 = !DILocation(line: 42, column: 5, scope: !99)
!112 = distinct !{!112, !102, !113}
!113 = !DILocation(line: 44, column: 5, scope: !94)
!114 = !DILocation(line: 45, column: 1, scope: !15)
!115 = distinct !DISubprogram(name: "merge_sort", scope: !10, file: !10, line: 47, type: !116, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!116 = !DISubroutineType(types: !117)
!117 = !{null, !6, !6, !7, !7}
!118 = !DILocalVariable(name: "data", arg: 1, scope: !115, file: !10, line: 47, type: !6)
!119 = !DILocation(line: 47, column: 22, scope: !115)
!120 = !DILocalVariable(name: "temp", arg: 2, scope: !115, file: !10, line: 47, type: !6)
!121 = !DILocation(line: 47, column: 33, scope: !115)
!122 = !DILocalVariable(name: "left", arg: 3, scope: !115, file: !10, line: 47, type: !7)
!123 = !DILocation(line: 47, column: 43, scope: !115)
!124 = !DILocalVariable(name: "right", arg: 4, scope: !115, file: !10, line: 47, type: !7)
!125 = !DILocation(line: 47, column: 53, scope: !115)
!126 = !DILocation(line: 48, column: 9, scope: !127)
!127 = distinct !DILexicalBlock(scope: !115, file: !10, line: 48, column: 9)
!128 = !DILocation(line: 48, column: 17, scope: !127)
!129 = !DILocation(line: 48, column: 15, scope: !127)
!130 = !DILocation(line: 48, column: 22, scope: !127)
!131 = !DILocation(line: 48, column: 9, scope: !115)
!132 = !DILocation(line: 48, column: 28, scope: !127)
!133 = !DILocalVariable(name: "mid", scope: !115, file: !10, line: 50, type: !7)
!134 = !DILocation(line: 50, column: 9, scope: !115)
!135 = !DILocation(line: 50, column: 16, scope: !115)
!136 = !DILocation(line: 50, column: 23, scope: !115)
!137 = !DILocation(line: 50, column: 21, scope: !115)
!138 = !DILocation(line: 50, column: 30, scope: !115)
!139 = !DILocation(line: 51, column: 16, scope: !115)
!140 = !DILocation(line: 51, column: 22, scope: !115)
!141 = !DILocation(line: 51, column: 28, scope: !115)
!142 = !DILocation(line: 51, column: 34, scope: !115)
!143 = !DILocation(line: 51, column: 5, scope: !115)
!144 = !DILocation(line: 52, column: 16, scope: !115)
!145 = !DILocation(line: 52, column: 22, scope: !115)
!146 = !DILocation(line: 52, column: 28, scope: !115)
!147 = !DILocation(line: 52, column: 33, scope: !115)
!148 = !DILocation(line: 52, column: 5, scope: !115)
!149 = !DILocation(line: 53, column: 11, scope: !115)
!150 = !DILocation(line: 53, column: 17, scope: !115)
!151 = !DILocation(line: 53, column: 23, scope: !115)
!152 = !DILocation(line: 53, column: 29, scope: !115)
!153 = !DILocation(line: 53, column: 34, scope: !115)
!154 = !DILocation(line: 53, column: 5, scope: !115)
!155 = !DILocation(line: 54, column: 1, scope: !115)
!156 = !DILocalVariable(name: "data", arg: 1, scope: !157, file: !10, line: 47, type: !6)
!157 = distinct !DISubprogram(name: "merge_sort", scope: !10, file: !10, line: 47, type: !116, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !158, retainedNodes: !4)
!158 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !159, splitDebugInlining: false, nameTableKind: None)
!159 = !{!160}
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(name: "result", scope: !158, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!162 = !DILocalVariable(name: "temp", arg: 2, scope: !157, file: !10, line: 47, type: !6)
!163 = !DILocalVariable(name: "left", arg: 3, scope: !157, file: !10, line: 47, type: !7)
!164 = !DILocalVariable(name: "right", arg: 4, scope: !157, file: !10, line: 47, type: !7)
!165 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 56, type: !166, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!166 = !DISubroutineType(types: !167)
!167 = !{!7, !7, !168}
!168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !169, size: 64)
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 64)
!170 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!171 = !DILocalVariable(name: "argc", arg: 1, scope: !165, file: !10, line: 56, type: !7)
!172 = !DILocation(line: 56, column: 14, scope: !165)
!173 = !DILocalVariable(name: "argv", arg: 2, scope: !165, file: !10, line: 56, type: !168)
!174 = !DILocation(line: 56, column: 26, scope: !165)
!175 = !DILocation(line: 57, column: 9, scope: !176)
!176 = distinct !DILexicalBlock(scope: !165, file: !10, line: 57, column: 9)
!177 = !DILocation(line: 57, column: 14, scope: !176)
!178 = !DILocation(line: 57, column: 9, scope: !165)
!179 = !DILocation(line: 58, column: 9, scope: !180)
!180 = distinct !DILexicalBlock(scope: !176, file: !10, line: 57, column: 20)
!181 = !DILocalVariable(name: "n", scope: !165, file: !10, line: 61, type: !7)
!182 = !DILocation(line: 61, column: 9, scope: !165)
!183 = !DILocation(line: 61, column: 13, scope: !165)
!184 = !DILocation(line: 61, column: 18, scope: !165)
!185 = !DILocalVariable(name: "data", scope: !165, file: !10, line: 63, type: !6)
!186 = !DILocation(line: 63, column: 10, scope: !165)
!187 = !DILocation(line: 63, column: 46, scope: !165)
!188 = !DILocation(line: 63, column: 31, scope: !165)
!189 = !DILocation(line: 63, column: 48, scope: !165)
!190 = !DILocation(line: 63, column: 24, scope: !165)
!191 = !DILocation(line: 63, column: 17, scope: !165)
!192 = !DILocation(line: 64, column: 10, scope: !193)
!193 = distinct !DILexicalBlock(scope: !165, file: !10, line: 64, column: 9)
!194 = !DILocation(line: 64, column: 9, scope: !165)
!195 = !DILocation(line: 64, column: 16, scope: !193)
!196 = !DILocalVariable(name: "temp", scope: !165, file: !10, line: 66, type: !6)
!197 = !DILocation(line: 66, column: 10, scope: !165)
!198 = !DILocation(line: 66, column: 46, scope: !165)
!199 = !DILocation(line: 66, column: 31, scope: !165)
!200 = !DILocation(line: 66, column: 48, scope: !165)
!201 = !DILocation(line: 66, column: 24, scope: !165)
!202 = !DILocation(line: 66, column: 17, scope: !165)
!203 = !DILocation(line: 67, column: 10, scope: !204)
!204 = distinct !DILexicalBlock(scope: !165, file: !10, line: 67, column: 9)
!205 = !DILocation(line: 67, column: 9, scope: !165)
!206 = !DILocation(line: 68, column: 14, scope: !207)
!207 = distinct !DILexicalBlock(scope: !204, file: !10, line: 67, column: 16)
!208 = !DILocation(line: 68, column: 9, scope: !207)
!209 = !DILocation(line: 69, column: 9, scope: !207)
!210 = !DILocalVariable(name: "i", scope: !211, file: !10, line: 72, type: !7)
!211 = distinct !DILexicalBlock(scope: !165, file: !10, line: 72, column: 5)
!212 = !DILocation(line: 72, column: 14, scope: !211)
!213 = !DILocation(line: 72, column: 10, scope: !211)
!214 = !DILocation(line: 72, column: 21, scope: !215)
!215 = distinct !DILexicalBlock(scope: !211, file: !10, line: 72, column: 5)
!216 = !DILocation(line: 72, column: 25, scope: !215)
!217 = !DILocation(line: 72, column: 23, scope: !215)
!218 = !DILocation(line: 72, column: 5, scope: !211)
!219 = !DILocation(line: 73, column: 24, scope: !220)
!220 = distinct !DILexicalBlock(scope: !215, file: !10, line: 72, column: 33)
!221 = !DILocation(line: 73, column: 29, scope: !220)
!222 = !DILocation(line: 73, column: 31, scope: !220)
!223 = !DILocation(line: 73, column: 19, scope: !220)
!224 = !DILocation(line: 73, column: 9, scope: !220)
!225 = !DILocation(line: 73, column: 14, scope: !220)
!226 = !DILocation(line: 73, column: 17, scope: !220)
!227 = !DILocation(line: 74, column: 5, scope: !220)
!228 = !DILocation(line: 72, column: 28, scope: !215)
!229 = !DILocation(line: 72, column: 5, scope: !215)
!230 = distinct !{!230, !218, !231}
!231 = !DILocation(line: 74, column: 5, scope: !211)
!232 = !DILocation(line: 76, column: 16, scope: !165)
!233 = !DILocation(line: 76, column: 22, scope: !165)
!234 = !DILocation(line: 76, column: 31, scope: !165)
!235 = !DILocation(line: 76, column: 5, scope: !165)
!236 = !DILocation(line: 78, column: 14, scope: !165)
!237 = !DILocation(line: 78, column: 12, scope: !165)
!238 = !DILocation(line: 80, column: 10, scope: !165)
!239 = !DILocation(line: 80, column: 5, scope: !165)
!240 = !DILocation(line: 81, column: 10, scope: !165)
!241 = !DILocation(line: 81, column: 5, scope: !165)
!242 = !DILocation(line: 83, column: 5, scope: !165)
!243 = !DILocation(line: 84, column: 5, scope: !165)
!244 = !DILocation(line: 85, column: 1, scope: !165)
!245 = !DILocalVariable(name: "argc", arg: 1, scope: !246, file: !10, line: 56, type: !7)
!246 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 56, type: !166, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !247, retainedNodes: !4)
!247 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !248, splitDebugInlining: false, nameTableKind: None)
!248 = !{!249}
!249 = !DIGlobalVariableExpression(var: !250, expr: !DIExpression())
!250 = distinct !DIGlobalVariable(name: "result", scope: !247, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!251 = !DILocalVariable(name: "argv", arg: 2, scope: !246, file: !10, line: 56, type: !168)

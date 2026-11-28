; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_first_quartile.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_first_quartile.c"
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
  %t = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %t, metadata !21, metadata !DIExpression()), !dbg !22
  %0 = load i32*, i32** %a.addr, align 8, !dbg !23
  %1 = load i32, i32* %0, align 4, !dbg !24
  store i32 %1, i32* %t, align 4, !dbg !22
  %2 = load i32*, i32** %b.addr, align 8, !dbg !25
  %3 = load i32, i32* %2, align 4, !dbg !26
  %4 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %3, i32* %4, align 4, !dbg !28
  %5 = load i32, i32* %t, align 4, !dbg !29
  %6 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %5, i32* %6, align 4, !dbg !31
  ret void, !dbg !32
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @partition(i32* %arr, i32 %left, i32 %right, i32 %pivot_index) #0 !dbg !33 {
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
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %pivot_index.addr = alloca i32, align 4
  %pivot_value = alloca i32, align 4
  %store_index = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !36, metadata !DIExpression()), !dbg !37
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !38, metadata !DIExpression()), !dbg !39
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !40, metadata !DIExpression()), !dbg !41
  store i32 %pivot_index, i32* %pivot_index.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %pivot_index.addr, metadata !42, metadata !DIExpression()), !dbg !43
  call void @llvm.dbg.declare(metadata i32* %pivot_value, metadata !44, metadata !DIExpression()), !dbg !45
  %8 = load i32*, i32** %arr.addr, align 8, !dbg !46
  %9 = load i32, i32* %pivot_index.addr, align 4, !dbg !47
  %idxprom = sext i32 %9 to i64, !dbg !46
  %arrayidx = getelementptr inbounds i32, i32* %8, i64 %idxprom, !dbg !46
  %10 = load i32, i32* %arrayidx, align 4, !dbg !46
  store i32 %10, i32* %pivot_value, align 4, !dbg !45
  %11 = load i32*, i32** %arr.addr, align 8, !dbg !48
  %12 = load i32, i32* %pivot_index.addr, align 4, !dbg !49
  %idxprom1 = sext i32 %12 to i64, !dbg !48
  %arrayidx2 = getelementptr inbounds i32, i32* %11, i64 %idxprom1, !dbg !48
  %13 = load i32*, i32** %arr.addr, align 8, !dbg !50
  %14 = load i32, i32* %right.addr, align 4, !dbg !51
  %idxprom3 = sext i32 %14 to i64, !dbg !50
  %arrayidx4 = getelementptr inbounds i32, i32* %13, i64 %idxprom3, !dbg !50
  call void @swap(i32* %arrayidx2, i32* %arrayidx4), !dbg !52
  call void @llvm.dbg.declare(metadata i32* %store_index, metadata !53, metadata !DIExpression()), !dbg !54
  %15 = load i32, i32* %left.addr, align 4, !dbg !55
  store i32 %15, i32* %store_index, align 4, !dbg !54
  call void @llvm.dbg.declare(metadata i32* %i, metadata !56, metadata !DIExpression()), !dbg !58
  %16 = load i32, i32* %left.addr, align 4, !dbg !59
  store i32 %16, i32* %i, align 4, !dbg !58
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %for.cond, !dbg !60

for.cond:                                         ; preds = %for.inc, %originalBBpart2
  %25 = load i32, i32* @x.1
  %26 = load i32, i32* @y.2
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBB17, label %originalBB17alteredBB

originalBB17:                                     ; preds = %for.cond, %originalBB17alteredBB
  %33 = load i32, i32* %i, align 4, !dbg !61
  %34 = load i32, i32* %right.addr, align 4, !dbg !63
  %cmp = icmp slt i32 %33, %34, !dbg !64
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
  br i1 %cmp, label %for.body, label %for.end, !dbg !65

for.body:                                         ; preds = %originalBBpart219
  %43 = load i32, i32* @x.1
  %44 = load i32, i32* @y.2
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBB21, label %originalBB21alteredBB

originalBB21:                                     ; preds = %for.body, %originalBB21alteredBB
  %51 = load i32*, i32** %arr.addr, align 8, !dbg !66
  %52 = load i32, i32* %i, align 4, !dbg !69
  %idxprom5 = sext i32 %52 to i64, !dbg !66
  %arrayidx6 = getelementptr inbounds i32, i32* %51, i64 %idxprom5, !dbg !66
  %53 = load i32, i32* %arrayidx6, align 4, !dbg !66
  %54 = load i32, i32* %pivot_value, align 4, !dbg !70
  %cmp7 = icmp slt i32 %53, %54, !dbg !71
  %55 = load i32, i32* @x.1
  %56 = load i32, i32* @y.2
  %57 = sub i32 %55, 1
  %58 = mul i32 %55, %57
  %59 = urem i32 %58, 2
  %60 = icmp eq i32 %59, 0
  %61 = icmp slt i32 %56, 10
  %62 = or i1 %60, %61
  br i1 %62, label %originalBBpart223, label %originalBB21alteredBB

originalBBpart223:                                ; preds = %originalBB21
  br i1 %cmp7, label %if.then, label %if.end, !dbg !72

if.then:                                          ; preds = %originalBBpart223
  %63 = load i32*, i32** %arr.addr, align 8, !dbg !73
  %64 = load i32, i32* %store_index, align 4, !dbg !75
  %idxprom8 = sext i32 %64 to i64, !dbg !73
  %arrayidx9 = getelementptr inbounds i32, i32* %63, i64 %idxprom8, !dbg !73
  %65 = load i32*, i32** %arr.addr, align 8, !dbg !76
  %66 = load i32, i32* %i, align 4, !dbg !77
  %idxprom10 = sext i32 %66 to i64, !dbg !76
  %arrayidx11 = getelementptr inbounds i32, i32* %65, i64 %idxprom10, !dbg !76
  call void @swap(i32* %arrayidx9, i32* %arrayidx11), !dbg !78
  %67 = load i32, i32* %store_index, align 4, !dbg !79
  %inc = add nsw i32 %67, 1, !dbg !79
  store i32 %inc, i32* %store_index, align 4, !dbg !79
  br label %if.end, !dbg !80

if.end:                                           ; preds = %if.then, %originalBBpart223
  br label %for.inc, !dbg !81

for.inc:                                          ; preds = %if.end
  %68 = load i32, i32* %i, align 4, !dbg !82
  %inc12 = add nsw i32 %68, 1, !dbg !82
  store i32 %inc12, i32* %i, align 4, !dbg !82
  br label %for.cond, !dbg !83, !llvm.loop !84

for.end:                                          ; preds = %originalBBpart219
  %69 = load i32*, i32** %arr.addr, align 8, !dbg !86
  %70 = load i32, i32* %right.addr, align 4, !dbg !87
  %idxprom13 = sext i32 %70 to i64, !dbg !86
  %arrayidx14 = getelementptr inbounds i32, i32* %69, i64 %idxprom13, !dbg !86
  %71 = load i32*, i32** %arr.addr, align 8, !dbg !88
  %72 = load i32, i32* %store_index, align 4, !dbg !89
  %idxprom15 = sext i32 %72 to i64, !dbg !88
  %arrayidx16 = getelementptr inbounds i32, i32* %71, i64 %idxprom15, !dbg !88
  call void @swap(i32* %arrayidx14, i32* %arrayidx16), !dbg !90
  %73 = load i32, i32* %store_index, align 4, !dbg !91
  ret i32 %73, !dbg !92

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %arr.addralteredBB = alloca i32*, align 8
  %left.addralteredBB = alloca i32, align 4
  %right.addralteredBB = alloca i32, align 4
  %pivot_index.addralteredBB = alloca i32, align 4
  %pivot_valuealteredBB = alloca i32, align 4
  %store_indexalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !93, metadata !DIExpression()), !dbg !37
  store i32 %left, i32* %left.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addralteredBB, metadata !99, metadata !DIExpression()), !dbg !39
  store i32 %right, i32* %right.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addralteredBB, metadata !100, metadata !DIExpression()), !dbg !41
  store i32 %pivot_index, i32* %pivot_index.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %pivot_index.addralteredBB, metadata !101, metadata !DIExpression()), !dbg !43
  call void @llvm.dbg.declare(metadata i32* %pivot_valuealteredBB, metadata !102, metadata !DIExpression()), !dbg !45
  %74 = load i32*, i32** %arr.addralteredBB, align 8, !dbg !46
  %75 = load i32, i32* %pivot_index.addralteredBB, align 4, !dbg !47
  %idxpromalteredBB = sext i32 %75 to i64, !dbg !46
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %74, i64 %idxpromalteredBB, !dbg !46
  %76 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !46
  store i32 %76, i32* %pivot_valuealteredBB, align 4, !dbg !45
  %77 = load i32*, i32** %arr.addralteredBB, align 8, !dbg !48
  %78 = load i32, i32* %pivot_index.addralteredBB, align 4, !dbg !49
  %idxprom1alteredBB = sext i32 %78 to i64, !dbg !48
  %arrayidx2alteredBB = getelementptr inbounds i32, i32* %77, i64 %idxprom1alteredBB, !dbg !48
  %79 = load i32*, i32** %arr.addralteredBB, align 8, !dbg !50
  %80 = load i32, i32* %right.addralteredBB, align 4, !dbg !51
  %idxprom3alteredBB = sext i32 %80 to i64, !dbg !50
  %arrayidx4alteredBB = getelementptr inbounds i32, i32* %79, i64 %idxprom3alteredBB, !dbg !50
  call void @swap(i32* %arrayidx2alteredBB, i32* %arrayidx4alteredBB), !dbg !52
  call void @llvm.dbg.declare(metadata i32* %store_indexalteredBB, metadata !103, metadata !DIExpression()), !dbg !54
  %81 = load i32, i32* %left.addralteredBB, align 4, !dbg !55
  store i32 %81, i32* %store_indexalteredBB, align 4, !dbg !54
  call void @llvm.dbg.declare(metadata i32* %ialteredBB, metadata !104, metadata !DIExpression()), !dbg !58
  %82 = load i32, i32* %left.addralteredBB, align 4, !dbg !59
  store i32 %82, i32* %ialteredBB, align 4, !dbg !58
  br label %originalBB

originalBB17alteredBB:                            ; preds = %originalBB17, %for.cond
  %83 = load i32, i32* %i, align 4, !dbg !61
  %84 = load i32, i32* %right.addr, align 4, !dbg !63
  %cmpalteredBB = icmp slt i32 %83, %84, !dbg !64
  br label %originalBB17

originalBB21alteredBB:                            ; preds = %originalBB21, %for.body
  %85 = load i32*, i32** %arr.addr, align 8, !dbg !66
  %86 = load i32, i32* %i, align 4, !dbg !69
  %idxprom5alteredBB = sext i32 %86 to i64, !dbg !66
  %arrayidx6alteredBB = getelementptr inbounds i32, i32* %85, i64 %idxprom5alteredBB, !dbg !66
  %87 = load i32, i32* %arrayidx6alteredBB, align 4, !dbg !66
  %88 = load i32, i32* %pivot_value, align 4, !dbg !70
  %cmp7alteredBB = icmp slt i32 %87, %88, !dbg !71
  br label %originalBB21
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @quickselect(i32* %arr, i32 %left, i32 %right, i32 %k) #0 !dbg !106 {
entry:
  %retval = alloca i32, align 4
  %arr.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %k.addr = alloca i32, align 4
  %pivot_index = alloca i32, align 4
  %pivot_new_index = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !107, metadata !DIExpression()), !dbg !108
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !109, metadata !DIExpression()), !dbg !110
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !111, metadata !DIExpression()), !dbg !112
  store i32 %k, i32* %k.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addr, metadata !113, metadata !DIExpression()), !dbg !114
  br label %while.cond, !dbg !115

while.cond:                                       ; preds = %if.end7, %entry
  %0 = load i32, i32* %left.addr, align 4, !dbg !116
  %1 = load i32, i32* %right.addr, align 4, !dbg !117
  %cmp = icmp sle i32 %0, %1, !dbg !118
  br i1 %cmp, label %while.body, label %while.end, !dbg !115

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata i32* %pivot_index, metadata !119, metadata !DIExpression()), !dbg !121
  %2 = load i32, i32* %left.addr, align 4, !dbg !122
  %3 = load i32, i32* %right.addr, align 4, !dbg !123
  %4 = load i32, i32* %left.addr, align 4, !dbg !124
  %sub = sub nsw i32 %3, %4, !dbg !125
  %div = sdiv i32 %sub, 2, !dbg !126
  %add = add nsw i32 %2, %div, !dbg !127
  store i32 %add, i32* %pivot_index, align 4, !dbg !121
  call void @llvm.dbg.declare(metadata i32* %pivot_new_index, metadata !128, metadata !DIExpression()), !dbg !129
  %5 = load i32*, i32** %arr.addr, align 8, !dbg !130
  %6 = load i32, i32* %left.addr, align 4, !dbg !131
  %7 = load i32, i32* %right.addr, align 4, !dbg !132
  %8 = load i32, i32* %pivot_index, align 4, !dbg !133
  %call = call i32 @partition(i32* %5, i32 %6, i32 %7, i32 %8), !dbg !134
  store i32 %call, i32* %pivot_new_index, align 4, !dbg !129
  %9 = load i32, i32* %pivot_new_index, align 4, !dbg !135
  %10 = load i32, i32* %k.addr, align 4, !dbg !137
  %cmp1 = icmp eq i32 %9, %10, !dbg !138
  br i1 %cmp1, label %if.then, label %if.else, !dbg !139

if.then:                                          ; preds = %while.body
  %11 = load i32*, i32** %arr.addr, align 8, !dbg !140
  %12 = load i32, i32* %k.addr, align 4, !dbg !142
  %idxprom = sext i32 %12 to i64, !dbg !140
  %arrayidx = getelementptr inbounds i32, i32* %11, i64 %idxprom, !dbg !140
  %13 = load i32, i32* %arrayidx, align 4, !dbg !140
  store i32 %13, i32* %retval, align 4, !dbg !143
  br label %return, !dbg !143

if.else:                                          ; preds = %while.body
  %14 = load i32, i32* %pivot_new_index, align 4, !dbg !144
  %15 = load i32, i32* %k.addr, align 4, !dbg !146
  %cmp2 = icmp slt i32 %14, %15, !dbg !147
  br i1 %cmp2, label %if.then3, label %if.else5, !dbg !148

if.then3:                                         ; preds = %if.else
  %16 = load i32, i32* %pivot_new_index, align 4, !dbg !149
  %add4 = add nsw i32 %16, 1, !dbg !151
  store i32 %add4, i32* %left.addr, align 4, !dbg !152
  br label %if.end, !dbg !153

if.else5:                                         ; preds = %if.else
  %17 = load i32, i32* %pivot_new_index, align 4, !dbg !154
  %sub6 = sub nsw i32 %17, 1, !dbg !156
  store i32 %sub6, i32* %right.addr, align 4, !dbg !157
  br label %if.end

if.end:                                           ; preds = %if.else5, %if.then3
  br label %if.end7

if.end7:                                          ; preds = %if.end
  br label %while.cond, !dbg !115, !llvm.loop !158

while.end:                                        ; preds = %while.cond
  %18 = load i32, i32* @x.3
  %19 = load i32, i32* @y.4
  %20 = sub i32 %18, 1
  %21 = mul i32 %18, %20
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %19, 10
  %25 = or i1 %23, %24
  br i1 %25, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %while.end, %originalBBalteredBB
  %26 = load i32*, i32** %arr.addr, align 8, !dbg !160
  %27 = load i32, i32* %left.addr, align 4, !dbg !161
  %idxprom8 = sext i32 %27 to i64, !dbg !160
  %arrayidx9 = getelementptr inbounds i32, i32* %26, i64 %idxprom8, !dbg !160
  %28 = load i32, i32* %arrayidx9, align 4, !dbg !160
  store i32 %28, i32* %retval, align 4, !dbg !162
  %29 = load i32, i32* @x.3
  %30 = load i32, i32* @y.4
  %31 = sub i32 %29, 1
  %32 = mul i32 %29, %31
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %30, 10
  %36 = or i1 %34, %35
  br i1 %36, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %return, !dbg !162

return:                                           ; preds = %originalBBpart2, %if.then
  %37 = load i32, i32* @x.3
  %38 = load i32, i32* @y.4
  %39 = sub i32 %37, 1
  %40 = mul i32 %37, %39
  %41 = urem i32 %40, 2
  %42 = icmp eq i32 %41, 0
  %43 = icmp slt i32 %38, 10
  %44 = or i1 %42, %43
  br i1 %44, label %originalBB10, label %originalBB10alteredBB

originalBB10:                                     ; preds = %return, %originalBB10alteredBB
  %45 = load i32, i32* %retval, align 4, !dbg !163
  %46 = load i32, i32* @x.3
  %47 = load i32, i32* @y.4
  %48 = sub i32 %46, 1
  %49 = mul i32 %46, %48
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %47, 10
  %53 = or i1 %51, %52
  br i1 %53, label %originalBBpart212, label %originalBB10alteredBB

originalBBpart212:                                ; preds = %originalBB10
  ret i32 %45, !dbg !163

originalBBalteredBB:                              ; preds = %originalBB, %while.end
  %54 = load i32*, i32** %arr.addr, align 8, !dbg !160
  %55 = load i32, i32* %left.addr, align 4, !dbg !161
  %idxprom8alteredBB = sext i32 %55 to i64, !dbg !160
  %arrayidx9alteredBB = getelementptr inbounds i32, i32* %54, i64 %idxprom8alteredBB, !dbg !160
  %56 = load i32, i32* %arrayidx9alteredBB, align 4, !dbg !160
  store i32 %56, i32* %retval, align 4, !dbg !162
  br label %originalBB

originalBB10alteredBB:                            ; preds = %originalBB10, %return
  %57 = load i32, i32* %retval, align 4, !dbg !163
  br label %originalBB10
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !164 {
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
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %values = alloca i32*, align 8
  %i = alloca i32, align 4
  %q1_index = alloca i32, align 4
  %q1_value = alloca i32, align 4
  %count_q1 = alloca i32, align 4
  %i11 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !170, metadata !DIExpression()), !dbg !171
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !172, metadata !DIExpression()), !dbg !173
  %8 = load i32, i32* %argc.addr, align 4, !dbg !174
  %cmp = icmp sle i32 %8, 1, !dbg !176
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !177

if.then:                                          ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !178
  br label %return, !dbg !178

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %n, metadata !180, metadata !DIExpression()), !dbg !181
  %17 = load i32, i32* @x.5
  %18 = load i32, i32* @y.6
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB27, label %originalBB27alteredBB

originalBB27:                                     ; preds = %if.end, %originalBB27alteredBB
  %25 = load i32, i32* %argc.addr, align 4, !dbg !182
  %sub = sub nsw i32 %25, 1, !dbg !183
  store i32 %sub, i32* %n, align 4, !dbg !181
  call void @llvm.dbg.declare(metadata i32** %values, metadata !184, metadata !DIExpression()), !dbg !185
  %26 = load i32, i32* %n, align 4, !dbg !186
  %conv = sext i32 %26 to i64, !dbg !186
  %mul = mul i64 %conv, 4, !dbg !187
  %call = call i8* @malloc(i64 %mul), !dbg !188
  %27 = bitcast i8* %call to i32*, !dbg !189
  store i32* %27, i32** %values, align 8, !dbg !185
  %28 = load i32*, i32** %values, align 8, !dbg !190
  %tobool = icmp ne i32* %28, null, !dbg !190
  %29 = load i32, i32* @x.5
  %30 = load i32, i32* @y.6
  %31 = sub i32 %29, 1
  %32 = mul i32 %29, %31
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %30, 10
  %36 = or i1 %34, %35
  br i1 %36, label %originalBBpart241, label %originalBB27alteredBB

originalBBpart241:                                ; preds = %originalBB27
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !192

if.then1:                                         ; preds = %originalBBpart241
  store i32 1, i32* %retval, align 4, !dbg !193
  br label %return, !dbg !193

if.end2:                                          ; preds = %originalBBpart241
  call void @llvm.dbg.declare(metadata i32* %i, metadata !195, metadata !DIExpression()), !dbg !197
  store i32 0, i32* %i, align 4, !dbg !197
  br label %for.cond, !dbg !198

for.cond:                                         ; preds = %for.inc, %if.end2
  %37 = load i32, i32* %i, align 4, !dbg !199
  %38 = load i32, i32* %n, align 4, !dbg !201
  %cmp3 = icmp slt i32 %37, %38, !dbg !202
  br i1 %cmp3, label %for.body, label %for.end, !dbg !203

for.body:                                         ; preds = %for.cond
  %39 = load i32, i32* @x.5
  %40 = load i32, i32* @y.6
  %41 = sub i32 %39, 1
  %42 = mul i32 %39, %41
  %43 = urem i32 %42, 2
  %44 = icmp eq i32 %43, 0
  %45 = icmp slt i32 %40, 10
  %46 = or i1 %44, %45
  br i1 %46, label %originalBB43, label %originalBB43alteredBB

originalBB43:                                     ; preds = %for.body, %originalBB43alteredBB
  %47 = load i8**, i8*** %argv.addr, align 8, !dbg !204
  %48 = load i32, i32* %i, align 4, !dbg !206
  %add = add nsw i32 %48, 1, !dbg !207
  %idxprom = sext i32 %add to i64, !dbg !204
  %arrayidx = getelementptr inbounds i8*, i8** %47, i64 %idxprom, !dbg !204
  %49 = load i8*, i8** %arrayidx, align 8, !dbg !204
  %call5 = call i32 @atoi(i8* %49), !dbg !208
  %50 = load i32*, i32** %values, align 8, !dbg !209
  %51 = load i32, i32* %i, align 4, !dbg !210
  %idxprom6 = sext i32 %51 to i64, !dbg !209
  %arrayidx7 = getelementptr inbounds i32, i32* %50, i64 %idxprom6, !dbg !209
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !211
  %52 = load i32, i32* @x.5
  %53 = load i32, i32* @y.6
  %54 = sub i32 %52, 1
  %55 = mul i32 %52, %54
  %56 = urem i32 %55, 2
  %57 = icmp eq i32 %56, 0
  %58 = icmp slt i32 %53, 10
  %59 = or i1 %57, %58
  br i1 %59, label %originalBBpart253, label %originalBB43alteredBB

originalBBpart253:                                ; preds = %originalBB43
  br label %for.inc, !dbg !212

for.inc:                                          ; preds = %originalBBpart253
  %60 = load i32, i32* %i, align 4, !dbg !213
  %inc = add nsw i32 %60, 1, !dbg !213
  store i32 %inc, i32* %i, align 4, !dbg !213
  br label %for.cond, !dbg !214, !llvm.loop !215

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %q1_index, metadata !217, metadata !DIExpression()), !dbg !218
  %61 = load i32, i32* %n, align 4, !dbg !219
  %sub8 = sub nsw i32 %61, 1, !dbg !220
  %div = sdiv i32 %sub8, 4, !dbg !221
  store i32 %div, i32* %q1_index, align 4, !dbg !218
  call void @llvm.dbg.declare(metadata i32* %q1_value, metadata !222, metadata !DIExpression()), !dbg !223
  %62 = load i32*, i32** %values, align 8, !dbg !224
  %63 = load i32, i32* %n, align 4, !dbg !225
  %sub9 = sub nsw i32 %63, 1, !dbg !226
  %64 = load i32, i32* %q1_index, align 4, !dbg !227
  %call10 = call i32 @quickselect(i32* %62, i32 0, i32 %sub9, i32 %64), !dbg !228
  store i32 %call10, i32* %q1_value, align 4, !dbg !223
  call void @llvm.dbg.declare(metadata i32* %count_q1, metadata !229, metadata !DIExpression()), !dbg !230
  store i32 0, i32* %count_q1, align 4, !dbg !230
  call void @llvm.dbg.declare(metadata i32* %i11, metadata !231, metadata !DIExpression()), !dbg !233
  store i32 0, i32* %i11, align 4, !dbg !233
  br label %for.cond12, !dbg !234

for.cond12:                                       ; preds = %for.inc23, %for.end
  %65 = load i32, i32* @x.5
  %66 = load i32, i32* @y.6
  %67 = sub i32 %65, 1
  %68 = mul i32 %65, %67
  %69 = urem i32 %68, 2
  %70 = icmp eq i32 %69, 0
  %71 = icmp slt i32 %66, 10
  %72 = or i1 %70, %71
  br i1 %72, label %originalBB55, label %originalBB55alteredBB

originalBB55:                                     ; preds = %for.cond12, %originalBB55alteredBB
  %73 = load i32, i32* %i11, align 4, !dbg !235
  %74 = load i32, i32* %n, align 4, !dbg !237
  %cmp13 = icmp slt i32 %73, %74, !dbg !238
  %75 = load i32, i32* @x.5
  %76 = load i32, i32* @y.6
  %77 = sub i32 %75, 1
  %78 = mul i32 %75, %77
  %79 = urem i32 %78, 2
  %80 = icmp eq i32 %79, 0
  %81 = icmp slt i32 %76, 10
  %82 = or i1 %80, %81
  br i1 %82, label %originalBBpart257, label %originalBB55alteredBB

originalBBpart257:                                ; preds = %originalBB55
  br i1 %cmp13, label %for.body15, label %for.end25, !dbg !239

for.body15:                                       ; preds = %originalBBpart257
  %83 = load i32*, i32** %values, align 8, !dbg !240
  %84 = load i32, i32* %i11, align 4, !dbg !243
  %idxprom16 = sext i32 %84 to i64, !dbg !240
  %arrayidx17 = getelementptr inbounds i32, i32* %83, i64 %idxprom16, !dbg !240
  %85 = load i32, i32* %arrayidx17, align 4, !dbg !240
  %86 = load i32, i32* %q1_value, align 4, !dbg !244
  %cmp18 = icmp sle i32 %85, %86, !dbg !245
  br i1 %cmp18, label %if.then20, label %if.end22, !dbg !246

if.then20:                                        ; preds = %for.body15
  %87 = load i32, i32* @x.5
  %88 = load i32, i32* @y.6
  %89 = sub i32 %87, 1
  %90 = mul i32 %87, %89
  %91 = urem i32 %90, 2
  %92 = icmp eq i32 %91, 0
  %93 = icmp slt i32 %88, 10
  %94 = or i1 %92, %93
  br i1 %94, label %originalBB59, label %originalBB59alteredBB

originalBB59:                                     ; preds = %if.then20, %originalBB59alteredBB
  %95 = load i32, i32* %count_q1, align 4, !dbg !247
  %inc21 = add nsw i32 %95, 1, !dbg !247
  store i32 %inc21, i32* %count_q1, align 4, !dbg !247
  %96 = load i32, i32* @x.5
  %97 = load i32, i32* @y.6
  %98 = sub i32 %96, 1
  %99 = mul i32 %96, %98
  %100 = urem i32 %99, 2
  %101 = icmp eq i32 %100, 0
  %102 = icmp slt i32 %97, 10
  %103 = or i1 %101, %102
  br i1 %103, label %originalBBpart265, label %originalBB59alteredBB

originalBBpart265:                                ; preds = %originalBB59
  br label %if.end22, !dbg !249

if.end22:                                         ; preds = %originalBBpart265, %for.body15
  br label %for.inc23, !dbg !250

for.inc23:                                        ; preds = %if.end22
  %104 = load i32, i32* %i11, align 4, !dbg !251
  %inc24 = add nsw i32 %104, 1, !dbg !251
  store i32 %inc24, i32* %i11, align 4, !dbg !251
  br label %for.cond12, !dbg !252, !llvm.loop !253

for.end25:                                        ; preds = %originalBBpart257
  %105 = load i32, i32* %count_q1, align 4, !dbg !255
  store i32 %105, i32* @result, align 4, !dbg !256
  %106 = load i32*, i32** %values, align 8, !dbg !257
  %107 = bitcast i32* %106 to i8*, !dbg !257
  call void @free(i8* %107), !dbg !258
  %call26 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !259
  store i32 0, i32* %retval, align 4, !dbg !260
  br label %return, !dbg !260

return:                                           ; preds = %for.end25, %if.then1, %if.then
  %108 = load i32, i32* %retval, align 4, !dbg !261
  ret i32 %108, !dbg !261

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %valuesalteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  %q1_indexalteredBB = alloca i32, align 4
  %q1_valuealteredBB = alloca i32, align 4
  %count_q1alteredBB = alloca i32, align 4
  %i11alteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !262, metadata !DIExpression()), !dbg !171
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !268, metadata !DIExpression()), !dbg !173
  %109 = load i32, i32* %argc.addralteredBB, align 4, !dbg !174
  %cmpalteredBB = icmp sle i32 %109, 1, !dbg !176
  br label %originalBB

originalBB27alteredBB:                            ; preds = %originalBB27, %if.end
  %110 = load i32, i32* %argc.addr, align 4, !dbg !182
  %subalteredBB = sub nsw i32 %110, 1, !dbg !183
  store i32 %subalteredBB, i32* %n, align 4, !dbg !181
  call void @llvm.dbg.declare(metadata !4, metadata !269, metadata !DIExpression()), !dbg !185
  %111 = load i32, i32* %n, align 4, !dbg !186
  %convalteredBB = sext i32 %111 to i64, !dbg !186
  %_ = sub i64 %convalteredBB, 4
  %gen = mul i64 %_, 4
  %_28 = sub i64 0, %convalteredBB
  %gen29 = add i64 %_28, 4
  %_30 = sub i64 %convalteredBB, 4
  %gen31 = mul i64 %_30, 4
  %_32 = sub i64 0, %convalteredBB
  %gen33 = add i64 %_32, 4
  %_34 = sub i64 %convalteredBB, 4
  %gen35 = mul i64 %_34, 4
  %_36 = sub i64 %convalteredBB, 4
  %gen37 = mul i64 %_36, 4
  %_38 = shl i64 %convalteredBB, 4
  %_39 = shl i64 %convalteredBB, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !187
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !188
  %112 = bitcast i8* %callalteredBB to i32*, !dbg !189
  store i32* %112, i32** %values, align 8, !dbg !185
  %113 = load i32*, i32** %values, align 8, !dbg !190
  %toboolalteredBB = icmp ne i32* %113, null, !dbg !190
  br label %originalBB27

originalBB43alteredBB:                            ; preds = %originalBB43, %for.body
  %114 = load i8**, i8*** %argv.addr, align 8, !dbg !204
  %115 = load i32, i32* %i, align 4, !dbg !206
  %_44 = sub i32 %115, 1
  %gen45 = mul i32 %_44, 1
  %_46 = shl i32 %115, 1
  %_47 = shl i32 %115, 1
  %_48 = sub i32 0, %115
  %gen49 = add i32 %_48, 1
  %_50 = shl i32 %115, 1
  %_51 = shl i32 %115, 1
  %addalteredBB = add nsw i32 %115, 1, !dbg !207
  %idxpromalteredBB = sext i32 %addalteredBB to i64, !dbg !204
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %114, i64 %idxpromalteredBB, !dbg !204
  %116 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !204
  %call5alteredBB = call i32 @atoi(i8* %116), !dbg !208
  %117 = load i32*, i32** %values, align 8, !dbg !209
  %118 = load i32, i32* %i, align 4, !dbg !210
  %idxprom6alteredBB = sext i32 %118 to i64, !dbg !209
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %117, i64 %idxprom6alteredBB, !dbg !209
  store i32 %call5alteredBB, i32* %arrayidx7alteredBB, align 4, !dbg !211
  br label %originalBB43

originalBB55alteredBB:                            ; preds = %originalBB55, %for.cond12
  %119 = load i32, i32* %i11, align 4, !dbg !235
  %120 = load i32, i32* %n, align 4, !dbg !237
  %cmp13alteredBB = icmp slt i32 %119, %120, !dbg !238
  br label %originalBB55

originalBB59alteredBB:                            ; preds = %originalBB59, %if.then20
  %121 = load i32, i32* %count_q1, align 4, !dbg !247
  %_60 = sub i32 %121, 1
  %gen61 = mul i32 %_60, 1
  %_62 = sub i32 %121, 1
  %gen63 = mul i32 %_62, 1
  %inc21alteredBB = add nsw i32 %121, 1, !dbg !247
  store i32 %inc21alteredBB, i32* %count_q1, align 4, !dbg !247
  br label %originalBB59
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_first_quartile.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/count_first_quartile.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !6, !6}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 25, type: !6)
!18 = !DILocation(line: 25, column: 16, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 25, type: !6)
!20 = !DILocation(line: 25, column: 24, scope: !14)
!21 = !DILocalVariable(name: "t", scope: !14, file: !9, line: 26, type: !7)
!22 = !DILocation(line: 26, column: 9, scope: !14)
!23 = !DILocation(line: 26, column: 14, scope: !14)
!24 = !DILocation(line: 26, column: 13, scope: !14)
!25 = !DILocation(line: 26, column: 23, scope: !14)
!26 = !DILocation(line: 26, column: 22, scope: !14)
!27 = !DILocation(line: 26, column: 18, scope: !14)
!28 = !DILocation(line: 26, column: 20, scope: !14)
!29 = !DILocation(line: 26, column: 31, scope: !14)
!30 = !DILocation(line: 26, column: 27, scope: !14)
!31 = !DILocation(line: 26, column: 29, scope: !14)
!32 = !DILocation(line: 27, column: 1, scope: !14)
!33 = distinct !DISubprogram(name: "partition", scope: !9, file: !9, line: 29, type: !34, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DISubroutineType(types: !35)
!35 = !{!7, !6, !7, !7, !7}
!36 = !DILocalVariable(name: "arr", arg: 1, scope: !33, file: !9, line: 29, type: !6)
!37 = !DILocation(line: 29, column: 19, scope: !33)
!38 = !DILocalVariable(name: "left", arg: 2, scope: !33, file: !9, line: 29, type: !7)
!39 = !DILocation(line: 29, column: 30, scope: !33)
!40 = !DILocalVariable(name: "right", arg: 3, scope: !33, file: !9, line: 29, type: !7)
!41 = !DILocation(line: 29, column: 40, scope: !33)
!42 = !DILocalVariable(name: "pivot_index", arg: 4, scope: !33, file: !9, line: 29, type: !7)
!43 = !DILocation(line: 29, column: 51, scope: !33)
!44 = !DILocalVariable(name: "pivot_value", scope: !33, file: !9, line: 30, type: !7)
!45 = !DILocation(line: 30, column: 9, scope: !33)
!46 = !DILocation(line: 30, column: 23, scope: !33)
!47 = !DILocation(line: 30, column: 27, scope: !33)
!48 = !DILocation(line: 31, column: 11, scope: !33)
!49 = !DILocation(line: 31, column: 15, scope: !33)
!50 = !DILocation(line: 31, column: 30, scope: !33)
!51 = !DILocation(line: 31, column: 34, scope: !33)
!52 = !DILocation(line: 31, column: 5, scope: !33)
!53 = !DILocalVariable(name: "store_index", scope: !33, file: !9, line: 32, type: !7)
!54 = !DILocation(line: 32, column: 9, scope: !33)
!55 = !DILocation(line: 32, column: 23, scope: !33)
!56 = !DILocalVariable(name: "i", scope: !57, file: !9, line: 33, type: !7)
!57 = distinct !DILexicalBlock(scope: !33, file: !9, line: 33, column: 5)
!58 = !DILocation(line: 33, column: 14, scope: !57)
!59 = !DILocation(line: 33, column: 18, scope: !57)
!60 = !DILocation(line: 33, column: 10, scope: !57)
!61 = !DILocation(line: 33, column: 24, scope: !62)
!62 = distinct !DILexicalBlock(scope: !57, file: !9, line: 33, column: 5)
!63 = !DILocation(line: 33, column: 28, scope: !62)
!64 = !DILocation(line: 33, column: 26, scope: !62)
!65 = !DILocation(line: 33, column: 5, scope: !57)
!66 = !DILocation(line: 34, column: 13, scope: !67)
!67 = distinct !DILexicalBlock(scope: !68, file: !9, line: 34, column: 13)
!68 = distinct !DILexicalBlock(scope: !62, file: !9, line: 33, column: 40)
!69 = !DILocation(line: 34, column: 17, scope: !67)
!70 = !DILocation(line: 34, column: 22, scope: !67)
!71 = !DILocation(line: 34, column: 20, scope: !67)
!72 = !DILocation(line: 34, column: 13, scope: !68)
!73 = !DILocation(line: 35, column: 19, scope: !74)
!74 = distinct !DILexicalBlock(scope: !67, file: !9, line: 34, column: 35)
!75 = !DILocation(line: 35, column: 23, scope: !74)
!76 = !DILocation(line: 35, column: 38, scope: !74)
!77 = !DILocation(line: 35, column: 42, scope: !74)
!78 = !DILocation(line: 35, column: 13, scope: !74)
!79 = !DILocation(line: 36, column: 24, scope: !74)
!80 = !DILocation(line: 37, column: 9, scope: !74)
!81 = !DILocation(line: 38, column: 5, scope: !68)
!82 = !DILocation(line: 33, column: 35, scope: !62)
!83 = !DILocation(line: 33, column: 5, scope: !62)
!84 = distinct !{!84, !65, !85}
!85 = !DILocation(line: 38, column: 5, scope: !57)
!86 = !DILocation(line: 39, column: 11, scope: !33)
!87 = !DILocation(line: 39, column: 15, scope: !33)
!88 = !DILocation(line: 39, column: 24, scope: !33)
!89 = !DILocation(line: 39, column: 28, scope: !33)
!90 = !DILocation(line: 39, column: 5, scope: !33)
!91 = !DILocation(line: 40, column: 12, scope: !33)
!92 = !DILocation(line: 40, column: 5, scope: !33)
!93 = !DILocalVariable(name: "arr", arg: 1, scope: !94, file: !9, line: 29, type: !6)
!94 = distinct !DISubprogram(name: "partition", scope: !9, file: !9, line: 29, type: !34, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !95, retainedNodes: !4)
!95 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !96, splitDebugInlining: false, nameTableKind: None)
!96 = !{!97}
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(name: "result", scope: !95, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!99 = !DILocalVariable(name: "left", arg: 2, scope: !94, file: !9, line: 29, type: !7)
!100 = !DILocalVariable(name: "right", arg: 3, scope: !94, file: !9, line: 29, type: !7)
!101 = !DILocalVariable(name: "pivot_index", arg: 4, scope: !94, file: !9, line: 29, type: !7)
!102 = !DILocalVariable(name: "pivot_value", scope: !94, file: !9, line: 30, type: !7)
!103 = !DILocalVariable(name: "store_index", scope: !94, file: !9, line: 32, type: !7)
!104 = !DILocalVariable(name: "i", scope: !105, file: !9, line: 33, type: !7)
!105 = distinct !DILexicalBlock(scope: !94, file: !9, line: 33, column: 5)
!106 = distinct !DISubprogram(name: "quickselect", scope: !9, file: !9, line: 43, type: !34, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!107 = !DILocalVariable(name: "arr", arg: 1, scope: !106, file: !9, line: 43, type: !6)
!108 = !DILocation(line: 43, column: 21, scope: !106)
!109 = !DILocalVariable(name: "left", arg: 2, scope: !106, file: !9, line: 43, type: !7)
!110 = !DILocation(line: 43, column: 32, scope: !106)
!111 = !DILocalVariable(name: "right", arg: 3, scope: !106, file: !9, line: 43, type: !7)
!112 = !DILocation(line: 43, column: 42, scope: !106)
!113 = !DILocalVariable(name: "k", arg: 4, scope: !106, file: !9, line: 43, type: !7)
!114 = !DILocation(line: 43, column: 53, scope: !106)
!115 = !DILocation(line: 44, column: 5, scope: !106)
!116 = !DILocation(line: 44, column: 12, scope: !106)
!117 = !DILocation(line: 44, column: 20, scope: !106)
!118 = !DILocation(line: 44, column: 17, scope: !106)
!119 = !DILocalVariable(name: "pivot_index", scope: !120, file: !9, line: 45, type: !7)
!120 = distinct !DILexicalBlock(scope: !106, file: !9, line: 44, column: 27)
!121 = !DILocation(line: 45, column: 13, scope: !120)
!122 = !DILocation(line: 45, column: 27, scope: !120)
!123 = !DILocation(line: 45, column: 35, scope: !120)
!124 = !DILocation(line: 45, column: 43, scope: !120)
!125 = !DILocation(line: 45, column: 41, scope: !120)
!126 = !DILocation(line: 45, column: 49, scope: !120)
!127 = !DILocation(line: 45, column: 32, scope: !120)
!128 = !DILocalVariable(name: "pivot_new_index", scope: !120, file: !9, line: 46, type: !7)
!129 = !DILocation(line: 46, column: 13, scope: !120)
!130 = !DILocation(line: 46, column: 41, scope: !120)
!131 = !DILocation(line: 46, column: 46, scope: !120)
!132 = !DILocation(line: 46, column: 52, scope: !120)
!133 = !DILocation(line: 46, column: 59, scope: !120)
!134 = !DILocation(line: 46, column: 31, scope: !120)
!135 = !DILocation(line: 47, column: 13, scope: !136)
!136 = distinct !DILexicalBlock(scope: !120, file: !9, line: 47, column: 13)
!137 = !DILocation(line: 47, column: 32, scope: !136)
!138 = !DILocation(line: 47, column: 29, scope: !136)
!139 = !DILocation(line: 47, column: 13, scope: !120)
!140 = !DILocation(line: 48, column: 20, scope: !141)
!141 = distinct !DILexicalBlock(scope: !136, file: !9, line: 47, column: 35)
!142 = !DILocation(line: 48, column: 24, scope: !141)
!143 = !DILocation(line: 48, column: 13, scope: !141)
!144 = !DILocation(line: 49, column: 20, scope: !145)
!145 = distinct !DILexicalBlock(scope: !136, file: !9, line: 49, column: 20)
!146 = !DILocation(line: 49, column: 38, scope: !145)
!147 = !DILocation(line: 49, column: 36, scope: !145)
!148 = !DILocation(line: 49, column: 20, scope: !136)
!149 = !DILocation(line: 50, column: 20, scope: !150)
!150 = distinct !DILexicalBlock(scope: !145, file: !9, line: 49, column: 41)
!151 = !DILocation(line: 50, column: 36, scope: !150)
!152 = !DILocation(line: 50, column: 18, scope: !150)
!153 = !DILocation(line: 51, column: 9, scope: !150)
!154 = !DILocation(line: 52, column: 21, scope: !155)
!155 = distinct !DILexicalBlock(scope: !145, file: !9, line: 51, column: 16)
!156 = !DILocation(line: 52, column: 37, scope: !155)
!157 = !DILocation(line: 52, column: 19, scope: !155)
!158 = distinct !{!158, !115, !159}
!159 = !DILocation(line: 54, column: 5, scope: !106)
!160 = !DILocation(line: 55, column: 12, scope: !106)
!161 = !DILocation(line: 55, column: 16, scope: !106)
!162 = !DILocation(line: 55, column: 5, scope: !106)
!163 = !DILocation(line: 56, column: 1, scope: !106)
!164 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 58, type: !165, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!165 = !DISubroutineType(types: !166)
!166 = !{!7, !7, !167}
!167 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !168, size: 64)
!168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !169, size: 64)
!169 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!170 = !DILocalVariable(name: "argc", arg: 1, scope: !164, file: !9, line: 58, type: !7)
!171 = !DILocation(line: 58, column: 14, scope: !164)
!172 = !DILocalVariable(name: "argv", arg: 2, scope: !164, file: !9, line: 58, type: !167)
!173 = !DILocation(line: 58, column: 26, scope: !164)
!174 = !DILocation(line: 59, column: 9, scope: !175)
!175 = distinct !DILexicalBlock(scope: !164, file: !9, line: 59, column: 9)
!176 = !DILocation(line: 59, column: 14, scope: !175)
!177 = !DILocation(line: 59, column: 9, scope: !164)
!178 = !DILocation(line: 60, column: 9, scope: !179)
!179 = distinct !DILexicalBlock(scope: !175, file: !9, line: 59, column: 20)
!180 = !DILocalVariable(name: "n", scope: !164, file: !9, line: 63, type: !7)
!181 = !DILocation(line: 63, column: 9, scope: !164)
!182 = !DILocation(line: 63, column: 13, scope: !164)
!183 = !DILocation(line: 63, column: 18, scope: !164)
!184 = !DILocalVariable(name: "values", scope: !164, file: !9, line: 64, type: !6)
!185 = !DILocation(line: 64, column: 10, scope: !164)
!186 = !DILocation(line: 64, column: 33, scope: !164)
!187 = !DILocation(line: 64, column: 35, scope: !164)
!188 = !DILocation(line: 64, column: 26, scope: !164)
!189 = !DILocation(line: 64, column: 19, scope: !164)
!190 = !DILocation(line: 65, column: 10, scope: !191)
!191 = distinct !DILexicalBlock(scope: !164, file: !9, line: 65, column: 9)
!192 = !DILocation(line: 65, column: 9, scope: !164)
!193 = !DILocation(line: 66, column: 9, scope: !194)
!194 = distinct !DILexicalBlock(scope: !191, file: !9, line: 65, column: 18)
!195 = !DILocalVariable(name: "i", scope: !196, file: !9, line: 69, type: !7)
!196 = distinct !DILexicalBlock(scope: !164, file: !9, line: 69, column: 5)
!197 = !DILocation(line: 69, column: 14, scope: !196)
!198 = !DILocation(line: 69, column: 10, scope: !196)
!199 = !DILocation(line: 69, column: 21, scope: !200)
!200 = distinct !DILexicalBlock(scope: !196, file: !9, line: 69, column: 5)
!201 = !DILocation(line: 69, column: 25, scope: !200)
!202 = !DILocation(line: 69, column: 23, scope: !200)
!203 = !DILocation(line: 69, column: 5, scope: !196)
!204 = !DILocation(line: 70, column: 26, scope: !205)
!205 = distinct !DILexicalBlock(scope: !200, file: !9, line: 69, column: 33)
!206 = !DILocation(line: 70, column: 31, scope: !205)
!207 = !DILocation(line: 70, column: 33, scope: !205)
!208 = !DILocation(line: 70, column: 21, scope: !205)
!209 = !DILocation(line: 70, column: 9, scope: !205)
!210 = !DILocation(line: 70, column: 16, scope: !205)
!211 = !DILocation(line: 70, column: 19, scope: !205)
!212 = !DILocation(line: 71, column: 5, scope: !205)
!213 = !DILocation(line: 69, column: 28, scope: !200)
!214 = !DILocation(line: 69, column: 5, scope: !200)
!215 = distinct !{!215, !203, !216}
!216 = !DILocation(line: 71, column: 5, scope: !196)
!217 = !DILocalVariable(name: "q1_index", scope: !164, file: !9, line: 73, type: !7)
!218 = !DILocation(line: 73, column: 9, scope: !164)
!219 = !DILocation(line: 73, column: 21, scope: !164)
!220 = !DILocation(line: 73, column: 23, scope: !164)
!221 = !DILocation(line: 73, column: 28, scope: !164)
!222 = !DILocalVariable(name: "q1_value", scope: !164, file: !9, line: 74, type: !7)
!223 = !DILocation(line: 74, column: 9, scope: !164)
!224 = !DILocation(line: 74, column: 32, scope: !164)
!225 = !DILocation(line: 74, column: 43, scope: !164)
!226 = !DILocation(line: 74, column: 45, scope: !164)
!227 = !DILocation(line: 74, column: 50, scope: !164)
!228 = !DILocation(line: 74, column: 20, scope: !164)
!229 = !DILocalVariable(name: "count_q1", scope: !164, file: !9, line: 76, type: !7)
!230 = !DILocation(line: 76, column: 9, scope: !164)
!231 = !DILocalVariable(name: "i", scope: !232, file: !9, line: 77, type: !7)
!232 = distinct !DILexicalBlock(scope: !164, file: !9, line: 77, column: 5)
!233 = !DILocation(line: 77, column: 14, scope: !232)
!234 = !DILocation(line: 77, column: 10, scope: !232)
!235 = !DILocation(line: 77, column: 21, scope: !236)
!236 = distinct !DILexicalBlock(scope: !232, file: !9, line: 77, column: 5)
!237 = !DILocation(line: 77, column: 25, scope: !236)
!238 = !DILocation(line: 77, column: 23, scope: !236)
!239 = !DILocation(line: 77, column: 5, scope: !232)
!240 = !DILocation(line: 78, column: 13, scope: !241)
!241 = distinct !DILexicalBlock(scope: !242, file: !9, line: 78, column: 13)
!242 = distinct !DILexicalBlock(scope: !236, file: !9, line: 77, column: 33)
!243 = !DILocation(line: 78, column: 20, scope: !241)
!244 = !DILocation(line: 78, column: 26, scope: !241)
!245 = !DILocation(line: 78, column: 23, scope: !241)
!246 = !DILocation(line: 78, column: 13, scope: !242)
!247 = !DILocation(line: 79, column: 21, scope: !248)
!248 = distinct !DILexicalBlock(scope: !241, file: !9, line: 78, column: 36)
!249 = !DILocation(line: 80, column: 9, scope: !248)
!250 = !DILocation(line: 81, column: 5, scope: !242)
!251 = !DILocation(line: 77, column: 28, scope: !236)
!252 = !DILocation(line: 77, column: 5, scope: !236)
!253 = distinct !{!253, !239, !254}
!254 = !DILocation(line: 81, column: 5, scope: !232)
!255 = !DILocation(line: 83, column: 14, scope: !164)
!256 = !DILocation(line: 83, column: 12, scope: !164)
!257 = !DILocation(line: 85, column: 10, scope: !164)
!258 = !DILocation(line: 85, column: 5, scope: !164)
!259 = !DILocation(line: 87, column: 5, scope: !164)
!260 = !DILocation(line: 89, column: 5, scope: !164)
!261 = !DILocation(line: 90, column: 1, scope: !164)
!262 = !DILocalVariable(name: "argc", arg: 1, scope: !263, file: !9, line: 58, type: !7)
!263 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 58, type: !165, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !264, retainedNodes: !4)
!264 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !265, splitDebugInlining: false, nameTableKind: None)
!265 = !{!266}
!266 = !DIGlobalVariableExpression(var: !267, expr: !DIExpression())
!267 = distinct !DIGlobalVariable(name: "result", scope: !264, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!268 = !DILocalVariable(name: "argv", arg: 2, scope: !263, file: !9, line: 58, type: !167)
!269 = !DILocalVariable(name: "values", scope: !270, file: !9, line: 64, type: !6)
!270 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 58, type: !165, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !271, retainedNodes: !4)
!271 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !272, splitDebugInlining: false, nameTableKind: None)
!272 = !{!273}
!273 = !DIGlobalVariableExpression(var: !274, expr: !DIExpression())
!274 = distinct !DIGlobalVariable(name: "result", scope: !271, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)

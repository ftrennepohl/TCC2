; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_third_quartile.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_third_quartile.c"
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
  %25 = load i32, i32* %i, align 4, !dbg !61
  %26 = load i32, i32* %right.addr, align 4, !dbg !63
  %cmp = icmp slt i32 %25, %26, !dbg !64
  br i1 %cmp, label %for.body, label %for.end, !dbg !65

for.body:                                         ; preds = %for.cond
  %27 = load i32, i32* @x.1
  %28 = load i32, i32* @y.2
  %29 = sub i32 %27, 1
  %30 = mul i32 %27, %29
  %31 = urem i32 %30, 2
  %32 = icmp eq i32 %31, 0
  %33 = icmp slt i32 %28, 10
  %34 = or i1 %32, %33
  br i1 %34, label %originalBB17, label %originalBB17alteredBB

originalBB17:                                     ; preds = %for.body, %originalBB17alteredBB
  %35 = load i32*, i32** %arr.addr, align 8, !dbg !66
  %36 = load i32, i32* %i, align 4, !dbg !69
  %idxprom5 = sext i32 %36 to i64, !dbg !66
  %arrayidx6 = getelementptr inbounds i32, i32* %35, i64 %idxprom5, !dbg !66
  %37 = load i32, i32* %arrayidx6, align 4, !dbg !66
  %38 = load i32, i32* %pivot_value, align 4, !dbg !70
  %cmp7 = icmp slt i32 %37, %38, !dbg !71
  %39 = load i32, i32* @x.1
  %40 = load i32, i32* @y.2
  %41 = sub i32 %39, 1
  %42 = mul i32 %39, %41
  %43 = urem i32 %42, 2
  %44 = icmp eq i32 %43, 0
  %45 = icmp slt i32 %40, 10
  %46 = or i1 %44, %45
  br i1 %46, label %originalBBpart219, label %originalBB17alteredBB

originalBBpart219:                                ; preds = %originalBB17
  br i1 %cmp7, label %if.then, label %if.end, !dbg !72

if.then:                                          ; preds = %originalBBpart219
  %47 = load i32*, i32** %arr.addr, align 8, !dbg !73
  %48 = load i32, i32* %store_index, align 4, !dbg !75
  %idxprom8 = sext i32 %48 to i64, !dbg !73
  %arrayidx9 = getelementptr inbounds i32, i32* %47, i64 %idxprom8, !dbg !73
  %49 = load i32*, i32** %arr.addr, align 8, !dbg !76
  %50 = load i32, i32* %i, align 4, !dbg !77
  %idxprom10 = sext i32 %50 to i64, !dbg !76
  %arrayidx11 = getelementptr inbounds i32, i32* %49, i64 %idxprom10, !dbg !76
  call void @swap(i32* %arrayidx9, i32* %arrayidx11), !dbg !78
  %51 = load i32, i32* %store_index, align 4, !dbg !79
  %inc = add nsw i32 %51, 1, !dbg !79
  store i32 %inc, i32* %store_index, align 4, !dbg !79
  br label %if.end, !dbg !80

if.end:                                           ; preds = %if.then, %originalBBpart219
  br label %for.inc, !dbg !81

for.inc:                                          ; preds = %if.end
  %52 = load i32, i32* %i, align 4, !dbg !82
  %inc12 = add nsw i32 %52, 1, !dbg !82
  store i32 %inc12, i32* %i, align 4, !dbg !82
  br label %for.cond, !dbg !83, !llvm.loop !84

for.end:                                          ; preds = %for.cond
  %53 = load i32*, i32** %arr.addr, align 8, !dbg !86
  %54 = load i32, i32* %right.addr, align 4, !dbg !87
  %idxprom13 = sext i32 %54 to i64, !dbg !86
  %arrayidx14 = getelementptr inbounds i32, i32* %53, i64 %idxprom13, !dbg !86
  %55 = load i32*, i32** %arr.addr, align 8, !dbg !88
  %56 = load i32, i32* %store_index, align 4, !dbg !89
  %idxprom15 = sext i32 %56 to i64, !dbg !88
  %arrayidx16 = getelementptr inbounds i32, i32* %55, i64 %idxprom15, !dbg !88
  call void @swap(i32* %arrayidx14, i32* %arrayidx16), !dbg !90
  %57 = load i32, i32* %store_index, align 4, !dbg !91
  ret i32 %57, !dbg !92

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
  %58 = load i32*, i32** %arr.addralteredBB, align 8, !dbg !46
  %59 = load i32, i32* %pivot_index.addralteredBB, align 4, !dbg !47
  %idxpromalteredBB = sext i32 %59 to i64, !dbg !46
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %58, i64 %idxpromalteredBB, !dbg !46
  %60 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !46
  store i32 %60, i32* %pivot_valuealteredBB, align 4, !dbg !45
  %61 = load i32*, i32** %arr.addralteredBB, align 8, !dbg !48
  %62 = load i32, i32* %pivot_index.addralteredBB, align 4, !dbg !49
  %idxprom1alteredBB = sext i32 %62 to i64, !dbg !48
  %arrayidx2alteredBB = getelementptr inbounds i32, i32* %61, i64 %idxprom1alteredBB, !dbg !48
  %63 = load i32*, i32** %arr.addralteredBB, align 8, !dbg !50
  %64 = load i32, i32* %right.addralteredBB, align 4, !dbg !51
  %idxprom3alteredBB = sext i32 %64 to i64, !dbg !50
  %arrayidx4alteredBB = getelementptr inbounds i32, i32* %63, i64 %idxprom3alteredBB, !dbg !50
  call void @swap(i32* %arrayidx2alteredBB, i32* %arrayidx4alteredBB), !dbg !52
  call void @llvm.dbg.declare(metadata i32* %store_indexalteredBB, metadata !103, metadata !DIExpression()), !dbg !54
  %65 = load i32, i32* %left.addralteredBB, align 4, !dbg !55
  store i32 %65, i32* %store_indexalteredBB, align 4, !dbg !54
  call void @llvm.dbg.declare(metadata i32* %ialteredBB, metadata !104, metadata !DIExpression()), !dbg !58
  %66 = load i32, i32* %left.addralteredBB, align 4, !dbg !59
  store i32 %66, i32* %ialteredBB, align 4, !dbg !58
  br label %originalBB

originalBB17alteredBB:                            ; preds = %originalBB17, %for.body
  %67 = load i32*, i32** %arr.addr, align 8, !dbg !66
  %68 = load i32, i32* %i, align 4, !dbg !69
  %idxprom5alteredBB = sext i32 %68 to i64, !dbg !66
  %arrayidx6alteredBB = getelementptr inbounds i32, i32* %67, i64 %idxprom5alteredBB, !dbg !66
  %69 = load i32, i32* %arrayidx6alteredBB, align 4, !dbg !66
  %70 = load i32, i32* %pivot_value, align 4, !dbg !70
  %cmp7alteredBB = icmp slt i32 %69, %70, !dbg !71
  br label %originalBB17
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @quickselect(i32* %arr, i32 %left, i32 %right, i32 %k) #0 !dbg !106 {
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
  %8 = load i32, i32* @x.3
  %9 = load i32, i32* @y.4
  %10 = sub i32 %8, 1
  %11 = mul i32 %8, %10
  %12 = urem i32 %11, 2
  %13 = icmp eq i32 %12, 0
  %14 = icmp slt i32 %9, 10
  %15 = or i1 %13, %14
  br i1 %15, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %while.cond, !dbg !115

while.cond:                                       ; preds = %if.end7, %originalBBpart2
  %16 = load i32, i32* @x.3
  %17 = load i32, i32* @y.4
  %18 = sub i32 %16, 1
  %19 = mul i32 %16, %18
  %20 = urem i32 %19, 2
  %21 = icmp eq i32 %20, 0
  %22 = icmp slt i32 %17, 10
  %23 = or i1 %21, %22
  br i1 %23, label %originalBB10, label %originalBB10alteredBB

originalBB10:                                     ; preds = %while.cond, %originalBB10alteredBB
  %24 = load i32, i32* %left.addr, align 4, !dbg !116
  %25 = load i32, i32* %right.addr, align 4, !dbg !117
  %cmp = icmp sle i32 %24, %25, !dbg !118
  %26 = load i32, i32* @x.3
  %27 = load i32, i32* @y.4
  %28 = sub i32 %26, 1
  %29 = mul i32 %26, %28
  %30 = urem i32 %29, 2
  %31 = icmp eq i32 %30, 0
  %32 = icmp slt i32 %27, 10
  %33 = or i1 %31, %32
  br i1 %33, label %originalBBpart212, label %originalBB10alteredBB

originalBBpart212:                                ; preds = %originalBB10
  br i1 %cmp, label %while.body, label %while.end, !dbg !115

while.body:                                       ; preds = %originalBBpart212
  call void @llvm.dbg.declare(metadata i32* %pivot_index, metadata !119, metadata !DIExpression()), !dbg !121
  %34 = load i32, i32* @x.3
  %35 = load i32, i32* @y.4
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBB14, label %originalBB14alteredBB

originalBB14:                                     ; preds = %while.body, %originalBB14alteredBB
  %42 = load i32, i32* %left.addr, align 4, !dbg !122
  %43 = load i32, i32* %right.addr, align 4, !dbg !123
  %44 = load i32, i32* %left.addr, align 4, !dbg !124
  %sub = sub nsw i32 %43, %44, !dbg !125
  %div = sdiv i32 %sub, 2, !dbg !126
  %add = add nsw i32 %42, %div, !dbg !127
  store i32 %add, i32* %pivot_index, align 4, !dbg !121
  call void @llvm.dbg.declare(metadata i32* %pivot_new_index, metadata !128, metadata !DIExpression()), !dbg !129
  %45 = load i32*, i32** %arr.addr, align 8, !dbg !130
  %46 = load i32, i32* %left.addr, align 4, !dbg !131
  %47 = load i32, i32* %right.addr, align 4, !dbg !132
  %48 = load i32, i32* %pivot_index, align 4, !dbg !133
  %call = call i32 @partition(i32* %45, i32 %46, i32 %47, i32 %48), !dbg !134
  store i32 %call, i32* %pivot_new_index, align 4, !dbg !129
  %49 = load i32, i32* %pivot_new_index, align 4, !dbg !135
  %50 = load i32, i32* %k.addr, align 4, !dbg !137
  %cmp1 = icmp eq i32 %49, %50, !dbg !138
  %51 = load i32, i32* @x.3
  %52 = load i32, i32* @y.4
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart230, label %originalBB14alteredBB

originalBBpart230:                                ; preds = %originalBB14
  br i1 %cmp1, label %if.then, label %if.else, !dbg !139

if.then:                                          ; preds = %originalBBpart230
  %59 = load i32*, i32** %arr.addr, align 8, !dbg !140
  %60 = load i32, i32* %k.addr, align 4, !dbg !142
  %idxprom = sext i32 %60 to i64, !dbg !140
  %arrayidx = getelementptr inbounds i32, i32* %59, i64 %idxprom, !dbg !140
  %61 = load i32, i32* %arrayidx, align 4, !dbg !140
  store i32 %61, i32* %retval, align 4, !dbg !143
  br label %return, !dbg !143

if.else:                                          ; preds = %originalBBpart230
  %62 = load i32, i32* @x.3
  %63 = load i32, i32* @y.4
  %64 = sub i32 %62, 1
  %65 = mul i32 %62, %64
  %66 = urem i32 %65, 2
  %67 = icmp eq i32 %66, 0
  %68 = icmp slt i32 %63, 10
  %69 = or i1 %67, %68
  br i1 %69, label %originalBB32, label %originalBB32alteredBB

originalBB32:                                     ; preds = %if.else, %originalBB32alteredBB
  %70 = load i32, i32* %pivot_new_index, align 4, !dbg !144
  %71 = load i32, i32* %k.addr, align 4, !dbg !146
  %cmp2 = icmp slt i32 %70, %71, !dbg !147
  %72 = load i32, i32* @x.3
  %73 = load i32, i32* @y.4
  %74 = sub i32 %72, 1
  %75 = mul i32 %72, %74
  %76 = urem i32 %75, 2
  %77 = icmp eq i32 %76, 0
  %78 = icmp slt i32 %73, 10
  %79 = or i1 %77, %78
  br i1 %79, label %originalBBpart234, label %originalBB32alteredBB

originalBBpart234:                                ; preds = %originalBB32
  br i1 %cmp2, label %if.then3, label %if.else5, !dbg !148

if.then3:                                         ; preds = %originalBBpart234
  %80 = load i32, i32* @x.3
  %81 = load i32, i32* @y.4
  %82 = sub i32 %80, 1
  %83 = mul i32 %80, %82
  %84 = urem i32 %83, 2
  %85 = icmp eq i32 %84, 0
  %86 = icmp slt i32 %81, 10
  %87 = or i1 %85, %86
  br i1 %87, label %originalBB36, label %originalBB36alteredBB

originalBB36:                                     ; preds = %if.then3, %originalBB36alteredBB
  %88 = load i32, i32* %pivot_new_index, align 4, !dbg !149
  %add4 = add nsw i32 %88, 1, !dbg !151
  store i32 %add4, i32* %left.addr, align 4, !dbg !152
  %89 = load i32, i32* @x.3
  %90 = load i32, i32* @y.4
  %91 = sub i32 %89, 1
  %92 = mul i32 %89, %91
  %93 = urem i32 %92, 2
  %94 = icmp eq i32 %93, 0
  %95 = icmp slt i32 %90, 10
  %96 = or i1 %94, %95
  br i1 %96, label %originalBBpart250, label %originalBB36alteredBB

originalBBpart250:                                ; preds = %originalBB36
  br label %if.end, !dbg !153

if.else5:                                         ; preds = %originalBBpart234
  %97 = load i32, i32* %pivot_new_index, align 4, !dbg !154
  %sub6 = sub nsw i32 %97, 1, !dbg !156
  store i32 %sub6, i32* %right.addr, align 4, !dbg !157
  br label %if.end

if.end:                                           ; preds = %if.else5, %originalBBpart250
  br label %if.end7

if.end7:                                          ; preds = %if.end
  br label %while.cond, !dbg !115, !llvm.loop !158

while.end:                                        ; preds = %originalBBpart212
  %98 = load i32, i32* @x.3
  %99 = load i32, i32* @y.4
  %100 = sub i32 %98, 1
  %101 = mul i32 %98, %100
  %102 = urem i32 %101, 2
  %103 = icmp eq i32 %102, 0
  %104 = icmp slt i32 %99, 10
  %105 = or i1 %103, %104
  br i1 %105, label %originalBB52, label %originalBB52alteredBB

originalBB52:                                     ; preds = %while.end, %originalBB52alteredBB
  %106 = load i32*, i32** %arr.addr, align 8, !dbg !160
  %107 = load i32, i32* %left.addr, align 4, !dbg !161
  %idxprom8 = sext i32 %107 to i64, !dbg !160
  %arrayidx9 = getelementptr inbounds i32, i32* %106, i64 %idxprom8, !dbg !160
  %108 = load i32, i32* %arrayidx9, align 4, !dbg !160
  store i32 %108, i32* %retval, align 4, !dbg !162
  %109 = load i32, i32* @x.3
  %110 = load i32, i32* @y.4
  %111 = sub i32 %109, 1
  %112 = mul i32 %109, %111
  %113 = urem i32 %112, 2
  %114 = icmp eq i32 %113, 0
  %115 = icmp slt i32 %110, 10
  %116 = or i1 %114, %115
  br i1 %116, label %originalBBpart254, label %originalBB52alteredBB

originalBBpart254:                                ; preds = %originalBB52
  br label %return, !dbg !162

return:                                           ; preds = %originalBBpart254, %if.then
  %117 = load i32, i32* %retval, align 4, !dbg !163
  ret i32 %117, !dbg !163

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %arr.addralteredBB = alloca i32*, align 8
  %left.addralteredBB = alloca i32, align 4
  %right.addralteredBB = alloca i32, align 4
  %k.addralteredBB = alloca i32, align 4
  %pivot_indexalteredBB = alloca i32, align 4
  %pivot_new_indexalteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !164, metadata !DIExpression()), !dbg !108
  store i32 %left, i32* %left.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addralteredBB, metadata !170, metadata !DIExpression()), !dbg !110
  store i32 %right, i32* %right.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addralteredBB, metadata !171, metadata !DIExpression()), !dbg !112
  store i32 %k, i32* %k.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addralteredBB, metadata !172, metadata !DIExpression()), !dbg !114
  br label %originalBB

originalBB10alteredBB:                            ; preds = %originalBB10, %while.cond
  %118 = load i32, i32* %left.addr, align 4, !dbg !116
  %119 = load i32, i32* %right.addr, align 4, !dbg !117
  %cmpalteredBB = icmp sle i32 %118, %119, !dbg !118
  br label %originalBB10

originalBB14alteredBB:                            ; preds = %originalBB14, %while.body
  %120 = load i32, i32* %left.addr, align 4, !dbg !122
  %121 = load i32, i32* %right.addr, align 4, !dbg !123
  %122 = load i32, i32* %left.addr, align 4, !dbg !124
  %_ = shl i32 %121, %122
  %_15 = sub i32 %121, %122
  %gen = mul i32 %_15, %122
  %_16 = sub i32 %121, %122
  %gen17 = mul i32 %_16, %122
  %_18 = sub i32 0, %121
  %gen19 = add i32 %_18, %122
  %_20 = shl i32 %121, %122
  %_21 = shl i32 %121, %122
  %subalteredBB = sub nsw i32 %121, %122, !dbg !125
  %_22 = shl i32 %subalteredBB, 2
  %_23 = shl i32 %subalteredBB, 2
  %_24 = sub i32 %subalteredBB, 2
  %gen25 = mul i32 %_24, 2
  %divalteredBB = sdiv i32 %subalteredBB, 2, !dbg !126
  %_26 = sub i32 0, %120
  %gen27 = add i32 %_26, %divalteredBB
  %_28 = shl i32 %120, %divalteredBB
  %addalteredBB = add nsw i32 %120, %divalteredBB, !dbg !127
  store i32 %addalteredBB, i32* %pivot_index, align 4, !dbg !121
  call void @llvm.dbg.declare(metadata !4, metadata !173, metadata !DIExpression()), !dbg !129
  %123 = load i32*, i32** %arr.addr, align 8, !dbg !130
  %124 = load i32, i32* %left.addr, align 4, !dbg !131
  %125 = load i32, i32* %right.addr, align 4, !dbg !132
  %126 = load i32, i32* %pivot_index, align 4, !dbg !133
  %callalteredBB = call i32 @partition(i32* %123, i32 %124, i32 %125, i32 %126), !dbg !134
  store i32 %callalteredBB, i32* %pivot_new_index, align 4, !dbg !129
  %127 = load i32, i32* %pivot_new_index, align 4, !dbg !135
  %128 = load i32, i32* %k.addr, align 4, !dbg !137
  %cmp1alteredBB = icmp eq i32 %127, %128, !dbg !138
  br label %originalBB14

originalBB32alteredBB:                            ; preds = %originalBB32, %if.else
  %129 = load i32, i32* %pivot_new_index, align 4, !dbg !144
  %130 = load i32, i32* %k.addr, align 4, !dbg !146
  %cmp2alteredBB = icmp slt i32 %129, %130, !dbg !147
  br label %originalBB32

originalBB36alteredBB:                            ; preds = %originalBB36, %if.then3
  %131 = load i32, i32* %pivot_new_index, align 4, !dbg !149
  %_37 = sub i32 %131, 1
  %gen38 = mul i32 %_37, 1
  %_39 = sub i32 0, %131
  %gen40 = add i32 %_39, 1
  %_41 = shl i32 %131, 1
  %_42 = sub i32 %131, 1
  %gen43 = mul i32 %_42, 1
  %_44 = sub i32 0, %131
  %gen45 = add i32 %_44, 1
  %_46 = shl i32 %131, 1
  %_47 = sub i32 0, %131
  %gen48 = add i32 %_47, 1
  %add4alteredBB = add nsw i32 %131, 1, !dbg !151
  store i32 %add4alteredBB, i32* %left.addr, align 4, !dbg !152
  br label %originalBB36

originalBB52alteredBB:                            ; preds = %originalBB52, %while.end
  %132 = load i32*, i32** %arr.addr, align 8, !dbg !160
  %133 = load i32, i32* %left.addr, align 4, !dbg !161
  %idxprom8alteredBB = sext i32 %133 to i64, !dbg !160
  %arrayidx9alteredBB = getelementptr inbounds i32, i32* %132, i64 %idxprom8alteredBB, !dbg !160
  %134 = load i32, i32* %arrayidx9alteredBB, align 4, !dbg !160
  store i32 %134, i32* %retval, align 4, !dbg !162
  br label %originalBB52
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !180 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %values = alloca i32*, align 8
  %i = alloca i32, align 4
  %median_index = alloca i32, align 4
  %q3_index = alloca i32, align 4
  %median = alloca i32, align 4
  %q3 = alloca i32, align 4
  %count_q3 = alloca i32, align 4
  %i16 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !186, metadata !DIExpression()), !dbg !187
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !188, metadata !DIExpression()), !dbg !189
  %0 = load i32, i32* %argc.addr, align 4, !dbg !190
  %cmp = icmp sle i32 %0, 1, !dbg !192
  br i1 %cmp, label %if.then, label %if.end, !dbg !193

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !194
  br label %return, !dbg !194

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !196, metadata !DIExpression()), !dbg !197
  %1 = load i32, i32* %argc.addr, align 4, !dbg !198
  %sub = sub nsw i32 %1, 1, !dbg !199
  store i32 %sub, i32* %n, align 4, !dbg !197
  call void @llvm.dbg.declare(metadata i32** %values, metadata !200, metadata !DIExpression()), !dbg !201
  %2 = load i32, i32* %n, align 4, !dbg !202
  %conv = sext i32 %2 to i64, !dbg !202
  %mul = mul i64 %conv, 4, !dbg !203
  %call = call i8* @malloc(i64 %mul), !dbg !204
  %3 = bitcast i8* %call to i32*, !dbg !205
  store i32* %3, i32** %values, align 8, !dbg !201
  %4 = load i32*, i32** %values, align 8, !dbg !206
  %tobool = icmp ne i32* %4, null, !dbg !206
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !208

if.then1:                                         ; preds = %if.end
  %5 = load i32, i32* @x.5
  %6 = load i32, i32* @y.6
  %7 = sub i32 %5, 1
  %8 = mul i32 %5, %7
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %6, 10
  %12 = or i1 %10, %11
  br i1 %12, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then1, %originalBBalteredBB
  store i32 1, i32* %retval, align 4, !dbg !209
  %13 = load i32, i32* @x.5
  %14 = load i32, i32* @y.6
  %15 = sub i32 %13, 1
  %16 = mul i32 %13, %15
  %17 = urem i32 %16, 2
  %18 = icmp eq i32 %17, 0
  %19 = icmp slt i32 %14, 10
  %20 = or i1 %18, %19
  br i1 %20, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %return, !dbg !209

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !211, metadata !DIExpression()), !dbg !213
  store i32 0, i32* %i, align 4, !dbg !213
  br label %for.cond, !dbg !214

for.cond:                                         ; preds = %for.inc, %if.end2
  %21 = load i32, i32* @x.5
  %22 = load i32, i32* @y.6
  %23 = sub i32 %21, 1
  %24 = mul i32 %21, %23
  %25 = urem i32 %24, 2
  %26 = icmp eq i32 %25, 0
  %27 = icmp slt i32 %22, 10
  %28 = or i1 %26, %27
  br i1 %28, label %originalBB36, label %originalBB36alteredBB

originalBB36:                                     ; preds = %for.cond, %originalBB36alteredBB
  %29 = load i32, i32* %i, align 4, !dbg !215
  %30 = load i32, i32* %n, align 4, !dbg !217
  %cmp3 = icmp slt i32 %29, %30, !dbg !218
  %31 = load i32, i32* @x.5
  %32 = load i32, i32* @y.6
  %33 = sub i32 %31, 1
  %34 = mul i32 %31, %33
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %32, 10
  %38 = or i1 %36, %37
  br i1 %38, label %originalBBpart238, label %originalBB36alteredBB

originalBBpart238:                                ; preds = %originalBB36
  br i1 %cmp3, label %for.body, label %for.end, !dbg !219

for.body:                                         ; preds = %originalBBpart238
  %39 = load i8**, i8*** %argv.addr, align 8, !dbg !220
  %40 = load i32, i32* %i, align 4, !dbg !222
  %add = add nsw i32 %40, 1, !dbg !223
  %idxprom = sext i32 %add to i64, !dbg !220
  %arrayidx = getelementptr inbounds i8*, i8** %39, i64 %idxprom, !dbg !220
  %41 = load i8*, i8** %arrayidx, align 8, !dbg !220
  %call5 = call i32 @atoi(i8* %41), !dbg !224
  %42 = load i32*, i32** %values, align 8, !dbg !225
  %43 = load i32, i32* %i, align 4, !dbg !226
  %idxprom6 = sext i32 %43 to i64, !dbg !225
  %arrayidx7 = getelementptr inbounds i32, i32* %42, i64 %idxprom6, !dbg !225
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !227
  br label %for.inc, !dbg !228

for.inc:                                          ; preds = %for.body
  %44 = load i32, i32* %i, align 4, !dbg !229
  %inc = add nsw i32 %44, 1, !dbg !229
  store i32 %inc, i32* %i, align 4, !dbg !229
  br label %for.cond, !dbg !230, !llvm.loop !231

for.end:                                          ; preds = %originalBBpart238
  call void @llvm.dbg.declare(metadata i32* %median_index, metadata !233, metadata !DIExpression()), !dbg !234
  %45 = load i32, i32* %n, align 4, !dbg !235
  %sub8 = sub nsw i32 %45, 1, !dbg !236
  %div = sdiv i32 %sub8, 2, !dbg !237
  store i32 %div, i32* %median_index, align 4, !dbg !234
  call void @llvm.dbg.declare(metadata i32* %q3_index, metadata !238, metadata !DIExpression()), !dbg !239
  %46 = load i32, i32* %n, align 4, !dbg !240
  %sub9 = sub nsw i32 %46, 1, !dbg !241
  %mul10 = mul nsw i32 3, %sub9, !dbg !242
  %div11 = sdiv i32 %mul10, 4, !dbg !243
  store i32 %div11, i32* %q3_index, align 4, !dbg !239
  call void @llvm.dbg.declare(metadata i32* %median, metadata !244, metadata !DIExpression()), !dbg !245
  %47 = load i32*, i32** %values, align 8, !dbg !246
  %48 = load i32, i32* %n, align 4, !dbg !247
  %sub12 = sub nsw i32 %48, 1, !dbg !248
  %49 = load i32, i32* %median_index, align 4, !dbg !249
  %call13 = call i32 @quickselect(i32* %47, i32 0, i32 %sub12, i32 %49), !dbg !250
  store i32 %call13, i32* %median, align 4, !dbg !245
  call void @llvm.dbg.declare(metadata i32* %q3, metadata !251, metadata !DIExpression()), !dbg !252
  %50 = load i32*, i32** %values, align 8, !dbg !253
  %51 = load i32, i32* %n, align 4, !dbg !254
  %sub14 = sub nsw i32 %51, 1, !dbg !255
  %52 = load i32, i32* %q3_index, align 4, !dbg !256
  %call15 = call i32 @quickselect(i32* %50, i32 0, i32 %sub14, i32 %52), !dbg !257
  store i32 %call15, i32* %q3, align 4, !dbg !252
  call void @llvm.dbg.declare(metadata i32* %count_q3, metadata !258, metadata !DIExpression()), !dbg !259
  store i32 0, i32* %count_q3, align 4, !dbg !259
  call void @llvm.dbg.declare(metadata i32* %i16, metadata !260, metadata !DIExpression()), !dbg !262
  store i32 0, i32* %i16, align 4, !dbg !262
  br label %for.cond17, !dbg !263

for.cond17:                                       ; preds = %for.inc32, %for.end
  %53 = load i32, i32* @x.5
  %54 = load i32, i32* @y.6
  %55 = sub i32 %53, 1
  %56 = mul i32 %53, %55
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %54, 10
  %60 = or i1 %58, %59
  br i1 %60, label %originalBB40, label %originalBB40alteredBB

originalBB40:                                     ; preds = %for.cond17, %originalBB40alteredBB
  %61 = load i32, i32* %i16, align 4, !dbg !264
  %62 = load i32, i32* %n, align 4, !dbg !266
  %cmp18 = icmp slt i32 %61, %62, !dbg !267
  %63 = load i32, i32* @x.5
  %64 = load i32, i32* @y.6
  %65 = sub i32 %63, 1
  %66 = mul i32 %63, %65
  %67 = urem i32 %66, 2
  %68 = icmp eq i32 %67, 0
  %69 = icmp slt i32 %64, 10
  %70 = or i1 %68, %69
  br i1 %70, label %originalBBpart242, label %originalBB40alteredBB

originalBBpart242:                                ; preds = %originalBB40
  br i1 %cmp18, label %for.body20, label %for.end34, !dbg !268

for.body20:                                       ; preds = %originalBBpart242
  %71 = load i32*, i32** %values, align 8, !dbg !269
  %72 = load i32, i32* %i16, align 4, !dbg !272
  %idxprom21 = sext i32 %72 to i64, !dbg !269
  %arrayidx22 = getelementptr inbounds i32, i32* %71, i64 %idxprom21, !dbg !269
  %73 = load i32, i32* %arrayidx22, align 4, !dbg !269
  %74 = load i32, i32* %median, align 4, !dbg !273
  %cmp23 = icmp sgt i32 %73, %74, !dbg !274
  br i1 %cmp23, label %land.lhs.true, label %if.end31, !dbg !275

land.lhs.true:                                    ; preds = %for.body20
  %75 = load i32*, i32** %values, align 8, !dbg !276
  %76 = load i32, i32* %i16, align 4, !dbg !277
  %idxprom25 = sext i32 %76 to i64, !dbg !276
  %arrayidx26 = getelementptr inbounds i32, i32* %75, i64 %idxprom25, !dbg !276
  %77 = load i32, i32* %arrayidx26, align 4, !dbg !276
  %78 = load i32, i32* %q3, align 4, !dbg !278
  %cmp27 = icmp sle i32 %77, %78, !dbg !279
  br i1 %cmp27, label %if.then29, label %if.end31, !dbg !280

if.then29:                                        ; preds = %land.lhs.true
  %79 = load i32, i32* @x.5
  %80 = load i32, i32* @y.6
  %81 = sub i32 %79, 1
  %82 = mul i32 %79, %81
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %80, 10
  %86 = or i1 %84, %85
  br i1 %86, label %originalBB44, label %originalBB44alteredBB

originalBB44:                                     ; preds = %if.then29, %originalBB44alteredBB
  %87 = load i32, i32* %count_q3, align 4, !dbg !281
  %inc30 = add nsw i32 %87, 1, !dbg !281
  store i32 %inc30, i32* %count_q3, align 4, !dbg !281
  %88 = load i32, i32* @x.5
  %89 = load i32, i32* @y.6
  %90 = sub i32 %88, 1
  %91 = mul i32 %88, %90
  %92 = urem i32 %91, 2
  %93 = icmp eq i32 %92, 0
  %94 = icmp slt i32 %89, 10
  %95 = or i1 %93, %94
  br i1 %95, label %originalBBpart247, label %originalBB44alteredBB

originalBBpart247:                                ; preds = %originalBB44
  br label %if.end31, !dbg !283

if.end31:                                         ; preds = %originalBBpart247, %land.lhs.true, %for.body20
  br label %for.inc32, !dbg !284

for.inc32:                                        ; preds = %if.end31
  %96 = load i32, i32* %i16, align 4, !dbg !285
  %inc33 = add nsw i32 %96, 1, !dbg !285
  store i32 %inc33, i32* %i16, align 4, !dbg !285
  br label %for.cond17, !dbg !286, !llvm.loop !287

for.end34:                                        ; preds = %originalBBpart242
  %97 = load i32, i32* %count_q3, align 4, !dbg !289
  store i32 %97, i32* @result, align 4, !dbg !290
  %98 = load i32*, i32** %values, align 8, !dbg !291
  %99 = bitcast i32* %98 to i8*, !dbg !291
  call void @free(i8* %99), !dbg !292
  %call35 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !293
  store i32 0, i32* %retval, align 4, !dbg !294
  br label %return, !dbg !294

return:                                           ; preds = %for.end34, %originalBBpart2, %if.then
  %100 = load i32, i32* @x.5
  %101 = load i32, i32* @y.6
  %102 = sub i32 %100, 1
  %103 = mul i32 %100, %102
  %104 = urem i32 %103, 2
  %105 = icmp eq i32 %104, 0
  %106 = icmp slt i32 %101, 10
  %107 = or i1 %105, %106
  br i1 %107, label %originalBB49, label %originalBB49alteredBB

originalBB49:                                     ; preds = %return, %originalBB49alteredBB
  %108 = load i32, i32* %retval, align 4, !dbg !295
  %109 = load i32, i32* @x.5
  %110 = load i32, i32* @y.6
  %111 = sub i32 %109, 1
  %112 = mul i32 %109, %111
  %113 = urem i32 %112, 2
  %114 = icmp eq i32 %113, 0
  %115 = icmp slt i32 %110, 10
  %116 = or i1 %114, %115
  br i1 %116, label %originalBBpart251, label %originalBB49alteredBB

originalBBpart251:                                ; preds = %originalBB49
  ret i32 %108, !dbg !295

originalBBalteredBB:                              ; preds = %originalBB, %if.then1
  store i32 1, i32* %retval, align 4, !dbg !209
  br label %originalBB

originalBB36alteredBB:                            ; preds = %originalBB36, %for.cond
  %117 = load i32, i32* %i, align 4, !dbg !215
  %118 = load i32, i32* %n, align 4, !dbg !217
  %cmp3alteredBB = icmp slt i32 %117, %118, !dbg !218
  br label %originalBB36

originalBB40alteredBB:                            ; preds = %originalBB40, %for.cond17
  %119 = load i32, i32* %i16, align 4, !dbg !264
  %120 = load i32, i32* %n, align 4, !dbg !266
  %cmp18alteredBB = icmp slt i32 %119, %120, !dbg !267
  br label %originalBB40

originalBB44alteredBB:                            ; preds = %originalBB44, %if.then29
  %121 = load i32, i32* %count_q3, align 4, !dbg !281
  %_ = sub i32 %121, 1
  %gen = mul i32 %_, 1
  %_45 = shl i32 %121, 1
  %inc30alteredBB = add nsw i32 %121, 1, !dbg !281
  store i32 %inc30alteredBB, i32* %count_q3, align 4, !dbg !281
  br label %originalBB44

originalBB49alteredBB:                            ; preds = %originalBB49, %return
  %122 = load i32, i32* %retval, align 4, !dbg !295
  br label %originalBB49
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_third_quartile.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/count_third_quartile.c", directory: "/CC-Artifact")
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
!164 = !DILocalVariable(name: "arr", arg: 1, scope: !165, file: !9, line: 43, type: !6)
!165 = distinct !DISubprogram(name: "quickselect", scope: !9, file: !9, line: 43, type: !34, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !166, retainedNodes: !4)
!166 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !167, splitDebugInlining: false, nameTableKind: None)
!167 = !{!168}
!168 = !DIGlobalVariableExpression(var: !169, expr: !DIExpression())
!169 = distinct !DIGlobalVariable(name: "result", scope: !166, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!170 = !DILocalVariable(name: "left", arg: 2, scope: !165, file: !9, line: 43, type: !7)
!171 = !DILocalVariable(name: "right", arg: 3, scope: !165, file: !9, line: 43, type: !7)
!172 = !DILocalVariable(name: "k", arg: 4, scope: !165, file: !9, line: 43, type: !7)
!173 = !DILocalVariable(name: "pivot_new_index", scope: !174, file: !9, line: 46, type: !7)
!174 = distinct !DILexicalBlock(scope: !175, file: !9, line: 44, column: 27)
!175 = distinct !DISubprogram(name: "quickselect", scope: !9, file: !9, line: 43, type: !34, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !176, retainedNodes: !4)
!176 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !177, splitDebugInlining: false, nameTableKind: None)
!177 = !{!178}
!178 = !DIGlobalVariableExpression(var: !179, expr: !DIExpression())
!179 = distinct !DIGlobalVariable(name: "result", scope: !176, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!180 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 58, type: !181, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!181 = !DISubroutineType(types: !182)
!182 = !{!7, !7, !183}
!183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !184, size: 64)
!184 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !185, size: 64)
!185 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!186 = !DILocalVariable(name: "argc", arg: 1, scope: !180, file: !9, line: 58, type: !7)
!187 = !DILocation(line: 58, column: 14, scope: !180)
!188 = !DILocalVariable(name: "argv", arg: 2, scope: !180, file: !9, line: 58, type: !183)
!189 = !DILocation(line: 58, column: 26, scope: !180)
!190 = !DILocation(line: 59, column: 9, scope: !191)
!191 = distinct !DILexicalBlock(scope: !180, file: !9, line: 59, column: 9)
!192 = !DILocation(line: 59, column: 14, scope: !191)
!193 = !DILocation(line: 59, column: 9, scope: !180)
!194 = !DILocation(line: 60, column: 9, scope: !195)
!195 = distinct !DILexicalBlock(scope: !191, file: !9, line: 59, column: 20)
!196 = !DILocalVariable(name: "n", scope: !180, file: !9, line: 63, type: !7)
!197 = !DILocation(line: 63, column: 9, scope: !180)
!198 = !DILocation(line: 63, column: 13, scope: !180)
!199 = !DILocation(line: 63, column: 18, scope: !180)
!200 = !DILocalVariable(name: "values", scope: !180, file: !9, line: 64, type: !6)
!201 = !DILocation(line: 64, column: 10, scope: !180)
!202 = !DILocation(line: 64, column: 33, scope: !180)
!203 = !DILocation(line: 64, column: 35, scope: !180)
!204 = !DILocation(line: 64, column: 26, scope: !180)
!205 = !DILocation(line: 64, column: 19, scope: !180)
!206 = !DILocation(line: 65, column: 10, scope: !207)
!207 = distinct !DILexicalBlock(scope: !180, file: !9, line: 65, column: 9)
!208 = !DILocation(line: 65, column: 9, scope: !180)
!209 = !DILocation(line: 66, column: 9, scope: !210)
!210 = distinct !DILexicalBlock(scope: !207, file: !9, line: 65, column: 18)
!211 = !DILocalVariable(name: "i", scope: !212, file: !9, line: 69, type: !7)
!212 = distinct !DILexicalBlock(scope: !180, file: !9, line: 69, column: 5)
!213 = !DILocation(line: 69, column: 14, scope: !212)
!214 = !DILocation(line: 69, column: 10, scope: !212)
!215 = !DILocation(line: 69, column: 21, scope: !216)
!216 = distinct !DILexicalBlock(scope: !212, file: !9, line: 69, column: 5)
!217 = !DILocation(line: 69, column: 25, scope: !216)
!218 = !DILocation(line: 69, column: 23, scope: !216)
!219 = !DILocation(line: 69, column: 5, scope: !212)
!220 = !DILocation(line: 70, column: 26, scope: !221)
!221 = distinct !DILexicalBlock(scope: !216, file: !9, line: 69, column: 33)
!222 = !DILocation(line: 70, column: 31, scope: !221)
!223 = !DILocation(line: 70, column: 33, scope: !221)
!224 = !DILocation(line: 70, column: 21, scope: !221)
!225 = !DILocation(line: 70, column: 9, scope: !221)
!226 = !DILocation(line: 70, column: 16, scope: !221)
!227 = !DILocation(line: 70, column: 19, scope: !221)
!228 = !DILocation(line: 71, column: 5, scope: !221)
!229 = !DILocation(line: 69, column: 28, scope: !216)
!230 = !DILocation(line: 69, column: 5, scope: !216)
!231 = distinct !{!231, !219, !232}
!232 = !DILocation(line: 71, column: 5, scope: !212)
!233 = !DILocalVariable(name: "median_index", scope: !180, file: !9, line: 73, type: !7)
!234 = !DILocation(line: 73, column: 9, scope: !180)
!235 = !DILocation(line: 73, column: 25, scope: !180)
!236 = !DILocation(line: 73, column: 27, scope: !180)
!237 = !DILocation(line: 73, column: 32, scope: !180)
!238 = !DILocalVariable(name: "q3_index", scope: !180, file: !9, line: 74, type: !7)
!239 = !DILocation(line: 74, column: 9, scope: !180)
!240 = !DILocation(line: 74, column: 25, scope: !180)
!241 = !DILocation(line: 74, column: 27, scope: !180)
!242 = !DILocation(line: 74, column: 22, scope: !180)
!243 = !DILocation(line: 74, column: 32, scope: !180)
!244 = !DILocalVariable(name: "median", scope: !180, file: !9, line: 76, type: !7)
!245 = !DILocation(line: 76, column: 9, scope: !180)
!246 = !DILocation(line: 76, column: 30, scope: !180)
!247 = !DILocation(line: 76, column: 41, scope: !180)
!248 = !DILocation(line: 76, column: 43, scope: !180)
!249 = !DILocation(line: 76, column: 48, scope: !180)
!250 = !DILocation(line: 76, column: 18, scope: !180)
!251 = !DILocalVariable(name: "q3", scope: !180, file: !9, line: 77, type: !7)
!252 = !DILocation(line: 77, column: 9, scope: !180)
!253 = !DILocation(line: 77, column: 26, scope: !180)
!254 = !DILocation(line: 77, column: 37, scope: !180)
!255 = !DILocation(line: 77, column: 39, scope: !180)
!256 = !DILocation(line: 77, column: 44, scope: !180)
!257 = !DILocation(line: 77, column: 14, scope: !180)
!258 = !DILocalVariable(name: "count_q3", scope: !180, file: !9, line: 79, type: !7)
!259 = !DILocation(line: 79, column: 9, scope: !180)
!260 = !DILocalVariable(name: "i", scope: !261, file: !9, line: 80, type: !7)
!261 = distinct !DILexicalBlock(scope: !180, file: !9, line: 80, column: 5)
!262 = !DILocation(line: 80, column: 14, scope: !261)
!263 = !DILocation(line: 80, column: 10, scope: !261)
!264 = !DILocation(line: 80, column: 21, scope: !265)
!265 = distinct !DILexicalBlock(scope: !261, file: !9, line: 80, column: 5)
!266 = !DILocation(line: 80, column: 25, scope: !265)
!267 = !DILocation(line: 80, column: 23, scope: !265)
!268 = !DILocation(line: 80, column: 5, scope: !261)
!269 = !DILocation(line: 81, column: 13, scope: !270)
!270 = distinct !DILexicalBlock(scope: !271, file: !9, line: 81, column: 13)
!271 = distinct !DILexicalBlock(scope: !265, file: !9, line: 80, column: 33)
!272 = !DILocation(line: 81, column: 20, scope: !270)
!273 = !DILocation(line: 81, column: 25, scope: !270)
!274 = !DILocation(line: 81, column: 23, scope: !270)
!275 = !DILocation(line: 81, column: 32, scope: !270)
!276 = !DILocation(line: 81, column: 35, scope: !270)
!277 = !DILocation(line: 81, column: 42, scope: !270)
!278 = !DILocation(line: 81, column: 48, scope: !270)
!279 = !DILocation(line: 81, column: 45, scope: !270)
!280 = !DILocation(line: 81, column: 13, scope: !271)
!281 = !DILocation(line: 82, column: 21, scope: !282)
!282 = distinct !DILexicalBlock(scope: !270, file: !9, line: 81, column: 52)
!283 = !DILocation(line: 83, column: 9, scope: !282)
!284 = !DILocation(line: 84, column: 5, scope: !271)
!285 = !DILocation(line: 80, column: 28, scope: !265)
!286 = !DILocation(line: 80, column: 5, scope: !265)
!287 = distinct !{!287, !268, !288}
!288 = !DILocation(line: 84, column: 5, scope: !261)
!289 = !DILocation(line: 86, column: 14, scope: !180)
!290 = !DILocation(line: 86, column: 12, scope: !180)
!291 = !DILocation(line: 88, column: 10, scope: !180)
!292 = !DILocation(line: 88, column: 5, scope: !180)
!293 = !DILocation(line: 90, column: 5, scope: !180)
!294 = !DILocation(line: 92, column: 5, scope: !180)
!295 = !DILocation(line: 93, column: 1, scope: !180)

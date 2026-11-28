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
  %0 = load i32*, i32** %arr.addr, align 8, !dbg !46
  %1 = load i32, i32* %pivot_index.addr, align 4, !dbg !47
  %idxprom = sext i32 %1 to i64, !dbg !46
  %arrayidx = getelementptr inbounds i32, i32* %0, i64 %idxprom, !dbg !46
  %2 = load i32, i32* %arrayidx, align 4, !dbg !46
  store i32 %2, i32* %pivot_value, align 4, !dbg !45
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !48
  %4 = load i32, i32* %pivot_index.addr, align 4, !dbg !49
  %idxprom1 = sext i32 %4 to i64, !dbg !48
  %arrayidx2 = getelementptr inbounds i32, i32* %3, i64 %idxprom1, !dbg !48
  %5 = load i32*, i32** %arr.addr, align 8, !dbg !50
  %6 = load i32, i32* %right.addr, align 4, !dbg !51
  %idxprom3 = sext i32 %6 to i64, !dbg !50
  %arrayidx4 = getelementptr inbounds i32, i32* %5, i64 %idxprom3, !dbg !50
  call void @swap(i32* %arrayidx2, i32* %arrayidx4), !dbg !52
  call void @llvm.dbg.declare(metadata i32* %store_index, metadata !53, metadata !DIExpression()), !dbg !54
  %7 = load i32, i32* %left.addr, align 4, !dbg !55
  store i32 %7, i32* %store_index, align 4, !dbg !54
  call void @llvm.dbg.declare(metadata i32* %i, metadata !56, metadata !DIExpression()), !dbg !58
  %8 = load i32, i32* %left.addr, align 4, !dbg !59
  store i32 %8, i32* %i, align 4, !dbg !58
  %switchVar = alloca i32
  store i32 977363532, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar20 = load i32, i32* %switchVar
  switch i32 %switchVar20, label %switchDefault [
    i32 977363532, label %for.cond
    i32 -2015758022, label %for.body
    i32 1501296294, label %if.then
    i32 -1322155910, label %if.end
    i32 1581272452, label %for.inc
    i32 -1016237172, label %originalBB
    i32 1018606973, label %originalBBpart2
    i32 -1749806019, label %for.end
    i32 1613800126, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %9 = load i32, i32* %i, align 4, !dbg !60
  %10 = load i32, i32* %right.addr, align 4, !dbg !62
  %cmp = icmp slt i32 %9, %10, !dbg !63
  %11 = select i1 %cmp, i32 -2015758022, i32 -1749806019
  store i32 %11, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %12 = load i32*, i32** %arr.addr, align 8, !dbg !64
  %13 = load i32, i32* %i, align 4, !dbg !67
  %idxprom5 = sext i32 %13 to i64, !dbg !64
  %arrayidx6 = getelementptr inbounds i32, i32* %12, i64 %idxprom5, !dbg !64
  %14 = load i32, i32* %arrayidx6, align 4, !dbg !64
  %15 = load i32, i32* %pivot_value, align 4, !dbg !68
  %cmp7 = icmp slt i32 %14, %15, !dbg !69
  %16 = select i1 %cmp7, i32 1501296294, i32 -1322155910
  store i32 %16, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %17 = load i32*, i32** %arr.addr, align 8, !dbg !70
  %18 = load i32, i32* %store_index, align 4, !dbg !72
  %idxprom8 = sext i32 %18 to i64, !dbg !70
  %arrayidx9 = getelementptr inbounds i32, i32* %17, i64 %idxprom8, !dbg !70
  %19 = load i32*, i32** %arr.addr, align 8, !dbg !73
  %20 = load i32, i32* %i, align 4, !dbg !74
  %idxprom10 = sext i32 %20 to i64, !dbg !73
  %arrayidx11 = getelementptr inbounds i32, i32* %19, i64 %idxprom10, !dbg !73
  call void @swap(i32* %arrayidx9, i32* %arrayidx11), !dbg !75
  %21 = load i32, i32* %store_index, align 4, !dbg !76
  %22 = sub i32 0, %21
  %23 = sub i32 0, 1
  %24 = add i32 %22, %23
  %25 = sub i32 0, %24
  %inc = add nsw i32 %21, 1, !dbg !76
  store i32 %25, i32* %store_index, align 4, !dbg !76
  store i32 -1322155910, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 1581272452, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %26 = load i32, i32* @x.1
  %27 = load i32, i32* @y.2
  %28 = add i32 %26, 1986287944
  %29 = sub i32 %28, 1
  %30 = sub i32 %29, 1986287944
  %31 = sub i32 %26, 1
  %32 = mul i32 %26, %30
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %27, 10
  %36 = and i1 %34, %35
  %37 = xor i1 %34, %35
  %38 = or i1 %36, %37
  %39 = or i1 %34, %35
  %40 = select i1 %38, i32 -1016237172, i32 1613800126
  store i32 %40, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %41 = load i32, i32* %i, align 4, !dbg !77
  %42 = sub i32 %41, -28303043
  %43 = add i32 %42, 1
  %44 = add i32 %43, -28303043
  %inc12 = add nsw i32 %41, 1, !dbg !77
  store i32 %44, i32* %i, align 4, !dbg !77
  %45 = load i32, i32* @x.1
  %46 = load i32, i32* @y.2
  %47 = add i32 %45, -593392921
  %48 = sub i32 %47, 1
  %49 = sub i32 %48, -593392921
  %50 = sub i32 %45, 1
  %51 = mul i32 %45, %49
  %52 = urem i32 %51, 2
  %53 = icmp eq i32 %52, 0
  %54 = icmp slt i32 %46, 10
  %55 = and i1 %53, %54
  %56 = xor i1 %53, %54
  %57 = or i1 %55, %56
  %58 = or i1 %53, %54
  %59 = select i1 %57, i32 1018606973, i32 1613800126
  store i32 %59, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 977363532, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %60 = load i32*, i32** %arr.addr, align 8, !dbg !78
  %61 = load i32, i32* %right.addr, align 4, !dbg !79
  %idxprom13 = sext i32 %61 to i64, !dbg !78
  %arrayidx14 = getelementptr inbounds i32, i32* %60, i64 %idxprom13, !dbg !78
  %62 = load i32*, i32** %arr.addr, align 8, !dbg !80
  %63 = load i32, i32* %store_index, align 4, !dbg !81
  %idxprom15 = sext i32 %63 to i64, !dbg !80
  %arrayidx16 = getelementptr inbounds i32, i32* %62, i64 %idxprom15, !dbg !80
  call void @swap(i32* %arrayidx14, i32* %arrayidx16), !dbg !82
  %64 = load i32, i32* %store_index, align 4, !dbg !83
  ret i32 %64, !dbg !84

originalBBalteredBB:                              ; preds = %loopEntry
  %65 = load i32, i32* %i, align 4, !dbg !77
  %_ = shl i32 %65, 1
  %_17 = shl i32 %65, 1
  %_18 = shl i32 %65, 1
  %66 = sub i32 %65, -244194737
  %67 = sub i32 %66, 1
  %68 = add i32 %67, -244194737
  %_19 = sub i32 %65, 1
  %gen = mul i32 %68, 1
  %69 = sub i32 %65, -1818477671
  %70 = add i32 %69, 1
  %71 = add i32 %70, -1818477671
  %inc12alteredBB = add nsw i32 %65, 1, !dbg !77
  store i32 %71, i32* %i, align 4, !dbg !77
  store i32 -1016237172, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBBpart2, %originalBB, %for.inc, %if.end, %if.then, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @quickselect(i32* %arr, i32 %left, i32 %right, i32 %k) #0 !dbg !85 {
entry:
  %cmp.reg2mem = alloca i1
  %retval = alloca i32, align 4
  %arr.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %k.addr = alloca i32, align 4
  %pivot_index = alloca i32, align 4
  %pivot_new_index = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !86, metadata !DIExpression()), !dbg !87
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !88, metadata !DIExpression()), !dbg !89
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !90, metadata !DIExpression()), !dbg !91
  store i32 %k, i32* %k.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addr, metadata !92, metadata !DIExpression()), !dbg !93
  %switchVar = alloca i32
  store i32 -1026040942, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar10 = load i32, i32* %switchVar
  switch i32 %switchVar10, label %switchDefault [
    i32 -1026040942, label %while.cond
    i32 1820157235, label %originalBB
    i32 982354276, label %originalBBpart2
    i32 323316545, label %while.body
    i32 838282630, label %if.then
    i32 -1520664702, label %if.else
    i32 1679964071, label %if.then3
    i32 1783488040, label %if.else5
    i32 189894526, label %if.end
    i32 -194360675, label %if.end7
    i32 680407382, label %while.end
    i32 -404547287, label %return
    i32 -1876542243, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32, i32* @x.3
  %1 = load i32, i32* @y.4
  %2 = add i32 %0, -1423171050
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -1423171050
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  %9 = icmp slt i32 %1, 10
  %10 = and i1 %8, %9
  %11 = xor i1 %8, %9
  %12 = or i1 %10, %11
  %13 = or i1 %8, %9
  %14 = select i1 %12, i32 1820157235, i32 -1876542243
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %15 = load i32, i32* %left.addr, align 4, !dbg !94
  %16 = load i32, i32* %right.addr, align 4, !dbg !95
  %cmp = icmp sle i32 %15, %16, !dbg !96
  store i1 %cmp, i1* %cmp.reg2mem
  %17 = load i32, i32* @x.3
  %18 = load i32, i32* @y.4
  %19 = add i32 %17, -1853095410
  %20 = sub i32 %19, 1
  %21 = sub i32 %20, -1853095410
  %22 = sub i32 %17, 1
  %23 = mul i32 %17, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %18, 10
  %27 = and i1 %25, %26
  %28 = xor i1 %25, %26
  %29 = or i1 %27, %28
  %30 = or i1 %25, %26
  %31 = select i1 %29, i32 982354276, i32 -1876542243
  store i32 %31, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %32 = select i1 %cmp.reload, i32 323316545, i32 680407382
  store i32 %32, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %pivot_index, metadata !97, metadata !DIExpression()), !dbg !99
  %33 = load i32, i32* %left.addr, align 4, !dbg !100
  %34 = load i32, i32* %right.addr, align 4, !dbg !101
  %35 = load i32, i32* %left.addr, align 4, !dbg !102
  %36 = sub i32 %34, 2048703434
  %37 = sub i32 %36, %35
  %38 = add i32 %37, 2048703434
  %sub = sub nsw i32 %34, %35, !dbg !103
  %div = sdiv i32 %38, 2, !dbg !104
  %39 = add i32 %33, -1985683281
  %40 = add i32 %39, %div
  %41 = sub i32 %40, -1985683281
  %add = add nsw i32 %33, %div, !dbg !105
  store i32 %41, i32* %pivot_index, align 4, !dbg !99
  call void @llvm.dbg.declare(metadata i32* %pivot_new_index, metadata !106, metadata !DIExpression()), !dbg !107
  %42 = load i32*, i32** %arr.addr, align 8, !dbg !108
  %43 = load i32, i32* %left.addr, align 4, !dbg !109
  %44 = load i32, i32* %right.addr, align 4, !dbg !110
  %45 = load i32, i32* %pivot_index, align 4, !dbg !111
  %call = call i32 @partition(i32* %42, i32 %43, i32 %44, i32 %45), !dbg !112
  store i32 %call, i32* %pivot_new_index, align 4, !dbg !107
  %46 = load i32, i32* %pivot_new_index, align 4, !dbg !113
  %47 = load i32, i32* %k.addr, align 4, !dbg !115
  %cmp1 = icmp eq i32 %46, %47, !dbg !116
  %48 = select i1 %cmp1, i32 838282630, i32 -1520664702
  store i32 %48, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %49 = load i32*, i32** %arr.addr, align 8, !dbg !117
  %50 = load i32, i32* %k.addr, align 4, !dbg !119
  %idxprom = sext i32 %50 to i64, !dbg !117
  %arrayidx = getelementptr inbounds i32, i32* %49, i64 %idxprom, !dbg !117
  %51 = load i32, i32* %arrayidx, align 4, !dbg !117
  store i32 %51, i32* %retval, align 4, !dbg !120
  store i32 -404547287, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %52 = load i32, i32* %pivot_new_index, align 4, !dbg !121
  %53 = load i32, i32* %k.addr, align 4, !dbg !123
  %cmp2 = icmp slt i32 %52, %53, !dbg !124
  %54 = select i1 %cmp2, i32 1679964071, i32 1783488040
  store i32 %54, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %55 = load i32, i32* %pivot_new_index, align 4, !dbg !125
  %56 = sub i32 0, 1
  %57 = sub i32 %55, %56
  %add4 = add nsw i32 %55, 1, !dbg !127
  store i32 %57, i32* %left.addr, align 4, !dbg !128
  store i32 189894526, i32* %switchVar
  br label %loopEnd

if.else5:                                         ; preds = %loopEntry
  %58 = load i32, i32* %pivot_new_index, align 4, !dbg !129
  %59 = sub i32 0, 1
  %60 = add i32 %58, %59
  %sub6 = sub nsw i32 %58, 1, !dbg !131
  store i32 %60, i32* %right.addr, align 4, !dbg !132
  store i32 189894526, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 -194360675, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  store i32 -1026040942, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %61 = load i32*, i32** %arr.addr, align 8, !dbg !133
  %62 = load i32, i32* %left.addr, align 4, !dbg !134
  %idxprom8 = sext i32 %62 to i64, !dbg !133
  %arrayidx9 = getelementptr inbounds i32, i32* %61, i64 %idxprom8, !dbg !133
  %63 = load i32, i32* %arrayidx9, align 4, !dbg !133
  store i32 %63, i32* %retval, align 4, !dbg !135
  store i32 -404547287, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %64 = load i32, i32* %retval, align 4, !dbg !136
  ret i32 %64, !dbg !136

originalBBalteredBB:                              ; preds = %loopEntry
  %65 = load i32, i32* %left.addr, align 4, !dbg !94
  %66 = load i32, i32* %right.addr, align 4, !dbg !95
  %cmpalteredBB = icmp sle i32 %65, %66, !dbg !96
  store i32 1820157235, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %while.end, %if.end7, %if.end, %if.else5, %if.then3, %if.else, %if.then, %while.body, %originalBBpart2, %originalBB, %while.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !137 {
entry:
  %.reg2mem = alloca i32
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
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !143, metadata !DIExpression()), !dbg !144
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !145, metadata !DIExpression()), !dbg !146
  %0 = load i32, i32* %argc.addr, align 4, !dbg !147
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -969037047, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar47 = load i32, i32* %switchVar
  switch i32 %switchVar47, label %switchDefault [
    i32 -969037047, label %first
    i32 -2084721501, label %if.then
    i32 376625202, label %if.end
    i32 -530496338, label %if.then1
    i32 956737077, label %if.end2
    i32 -473749118, label %for.cond
    i32 1972984507, label %for.body
    i32 1696555684, label %for.inc
    i32 -64866188, label %for.end
    i32 625481935, label %originalBB
    i32 462603216, label %originalBBpart2
    i32 -1656430322, label %for.cond12
    i32 1534141180, label %for.body15
    i32 -877130793, label %if.then20
    i32 1910055387, label %originalBB43
    i32 -1585029938, label %originalBBpart245
    i32 -1178512685, label %if.end22
    i32 1817184515, label %for.inc23
    i32 -1328487806, label %for.end25
    i32 -2048282963, label %return
    i32 859389427, label %originalBBalteredBB
    i32 1877098150, label %originalBB43alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !149
  %1 = select i1 %cmp, i32 -2084721501, i32 376625202
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !150
  store i32 -2048282963, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !152, metadata !DIExpression()), !dbg !153
  %2 = load i32, i32* %argc.addr, align 4, !dbg !154
  %3 = sub i32 0, 1
  %4 = add i32 %2, %3
  %sub = sub nsw i32 %2, 1, !dbg !155
  store i32 %4, i32* %n, align 4, !dbg !153
  call void @llvm.dbg.declare(metadata i32** %values, metadata !156, metadata !DIExpression()), !dbg !157
  %5 = load i32, i32* %n, align 4, !dbg !158
  %conv = sext i32 %5 to i64, !dbg !158
  %mul = mul i64 %conv, 4, !dbg !159
  %call = call i8* @malloc(i64 %mul), !dbg !160
  %6 = bitcast i8* %call to i32*, !dbg !161
  store i32* %6, i32** %values, align 8, !dbg !157
  %7 = load i32*, i32** %values, align 8, !dbg !162
  %tobool = icmp ne i32* %7, null, !dbg !162
  %8 = select i1 %tobool, i32 956737077, i32 -530496338
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !164
  store i32 -2048282963, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !166, metadata !DIExpression()), !dbg !168
  store i32 0, i32* %i, align 4, !dbg !168
  store i32 -473749118, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %9 = load i32, i32* %i, align 4, !dbg !169
  %10 = load i32, i32* %n, align 4, !dbg !171
  %cmp3 = icmp slt i32 %9, %10, !dbg !172
  %11 = select i1 %cmp3, i32 1972984507, i32 -64866188
  store i32 %11, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %12 = load i8**, i8*** %argv.addr, align 8, !dbg !173
  %13 = load i32, i32* %i, align 4, !dbg !175
  %14 = sub i32 %13, -255656126
  %15 = add i32 %14, 1
  %16 = add i32 %15, -255656126
  %add = add nsw i32 %13, 1, !dbg !176
  %idxprom = sext i32 %16 to i64, !dbg !173
  %arrayidx = getelementptr inbounds i8*, i8** %12, i64 %idxprom, !dbg !173
  %17 = load i8*, i8** %arrayidx, align 8, !dbg !173
  %call5 = call i32 @atoi(i8* %17), !dbg !177
  %18 = load i32*, i32** %values, align 8, !dbg !178
  %19 = load i32, i32* %i, align 4, !dbg !179
  %idxprom6 = sext i32 %19 to i64, !dbg !178
  %arrayidx7 = getelementptr inbounds i32, i32* %18, i64 %idxprom6, !dbg !178
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !180
  store i32 1696555684, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %20 = load i32, i32* %i, align 4, !dbg !181
  %21 = sub i32 0, %20
  %22 = sub i32 0, 1
  %23 = add i32 %21, %22
  %24 = sub i32 0, %23
  %inc = add nsw i32 %20, 1, !dbg !181
  store i32 %24, i32* %i, align 4, !dbg !181
  store i32 -473749118, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %q1_index, metadata !182, metadata !DIExpression()), !dbg !183
  %25 = load i32, i32* @x.5
  %26 = load i32, i32* @y.6
  %27 = sub i32 %25, 362585516
  %28 = sub i32 %27, 1
  %29 = add i32 %28, 362585516
  %30 = sub i32 %25, 1
  %31 = mul i32 %25, %29
  %32 = urem i32 %31, 2
  %33 = icmp eq i32 %32, 0
  %34 = icmp slt i32 %26, 10
  %35 = and i1 %33, %34
  %36 = xor i1 %33, %34
  %37 = or i1 %35, %36
  %38 = or i1 %33, %34
  %39 = select i1 %37, i32 625481935, i32 859389427
  store i32 %39, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %40 = load i32, i32* %n, align 4, !dbg !184
  %41 = add i32 %40, 1801873799
  %42 = sub i32 %41, 1
  %43 = sub i32 %42, 1801873799
  %sub8 = sub nsw i32 %40, 1, !dbg !185
  %div = sdiv i32 %43, 4, !dbg !186
  store i32 %div, i32* %q1_index, align 4, !dbg !183
  call void @llvm.dbg.declare(metadata i32* %q1_value, metadata !187, metadata !DIExpression()), !dbg !188
  %44 = load i32*, i32** %values, align 8, !dbg !189
  %45 = load i32, i32* %n, align 4, !dbg !190
  %46 = sub i32 0, 1
  %47 = add i32 %45, %46
  %sub9 = sub nsw i32 %45, 1, !dbg !191
  %48 = load i32, i32* %q1_index, align 4, !dbg !192
  %call10 = call i32 @quickselect(i32* %44, i32 0, i32 %47, i32 %48), !dbg !193
  store i32 %call10, i32* %q1_value, align 4, !dbg !188
  call void @llvm.dbg.declare(metadata i32* %count_q1, metadata !194, metadata !DIExpression()), !dbg !195
  store i32 0, i32* %count_q1, align 4, !dbg !195
  call void @llvm.dbg.declare(metadata i32* %i11, metadata !196, metadata !DIExpression()), !dbg !198
  store i32 0, i32* %i11, align 4, !dbg !198
  %49 = load i32, i32* @x.5
  %50 = load i32, i32* @y.6
  %51 = sub i32 %49, -1699799382
  %52 = sub i32 %51, 1
  %53 = add i32 %52, -1699799382
  %54 = sub i32 %49, 1
  %55 = mul i32 %49, %53
  %56 = urem i32 %55, 2
  %57 = icmp eq i32 %56, 0
  %58 = icmp slt i32 %50, 10
  %59 = xor i1 %57, true
  %60 = xor i1 %58, true
  %61 = xor i1 false, true
  %62 = and i1 %59, false
  %63 = and i1 %57, %61
  %64 = and i1 %60, false
  %65 = and i1 %58, %61
  %66 = or i1 %62, %63
  %67 = or i1 %64, %65
  %68 = xor i1 %66, %67
  %69 = or i1 %59, %60
  %70 = xor i1 %69, true
  %71 = or i1 false, %61
  %72 = and i1 %70, %71
  %73 = or i1 %68, %72
  %74 = or i1 %57, %58
  %75 = select i1 %73, i32 462603216, i32 859389427
  store i32 %75, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1656430322, i32* %switchVar
  br label %loopEnd

for.cond12:                                       ; preds = %loopEntry
  %76 = load i32, i32* %i11, align 4, !dbg !199
  %77 = load i32, i32* %n, align 4, !dbg !201
  %cmp13 = icmp slt i32 %76, %77, !dbg !202
  %78 = select i1 %cmp13, i32 1534141180, i32 -1328487806
  store i32 %78, i32* %switchVar
  br label %loopEnd

for.body15:                                       ; preds = %loopEntry
  %79 = load i32*, i32** %values, align 8, !dbg !203
  %80 = load i32, i32* %i11, align 4, !dbg !206
  %idxprom16 = sext i32 %80 to i64, !dbg !203
  %arrayidx17 = getelementptr inbounds i32, i32* %79, i64 %idxprom16, !dbg !203
  %81 = load i32, i32* %arrayidx17, align 4, !dbg !203
  %82 = load i32, i32* %q1_value, align 4, !dbg !207
  %cmp18 = icmp sle i32 %81, %82, !dbg !208
  %83 = select i1 %cmp18, i32 -877130793, i32 -1178512685
  store i32 %83, i32* %switchVar
  br label %loopEnd

if.then20:                                        ; preds = %loopEntry
  %84 = load i32, i32* @x.5
  %85 = load i32, i32* @y.6
  %86 = sub i32 0, 1
  %87 = add i32 %84, %86
  %88 = sub i32 %84, 1
  %89 = mul i32 %84, %87
  %90 = urem i32 %89, 2
  %91 = icmp eq i32 %90, 0
  %92 = icmp slt i32 %85, 10
  %93 = and i1 %91, %92
  %94 = xor i1 %91, %92
  %95 = or i1 %93, %94
  %96 = or i1 %91, %92
  %97 = select i1 %95, i32 1910055387, i32 1877098150
  store i32 %97, i32* %switchVar
  br label %loopEnd

originalBB43:                                     ; preds = %loopEntry
  %98 = load i32, i32* %count_q1, align 4, !dbg !209
  %99 = sub i32 %98, -354983227
  %100 = add i32 %99, 1
  %101 = add i32 %100, -354983227
  %inc21 = add nsw i32 %98, 1, !dbg !209
  store i32 %101, i32* %count_q1, align 4, !dbg !209
  %102 = load i32, i32* @x.5
  %103 = load i32, i32* @y.6
  %104 = sub i32 0, 1
  %105 = add i32 %102, %104
  %106 = sub i32 %102, 1
  %107 = mul i32 %102, %105
  %108 = urem i32 %107, 2
  %109 = icmp eq i32 %108, 0
  %110 = icmp slt i32 %103, 10
  %111 = xor i1 %109, true
  %112 = xor i1 %110, true
  %113 = xor i1 true, true
  %114 = and i1 %111, true
  %115 = and i1 %109, %113
  %116 = and i1 %112, true
  %117 = and i1 %110, %113
  %118 = or i1 %114, %115
  %119 = or i1 %116, %117
  %120 = xor i1 %118, %119
  %121 = or i1 %111, %112
  %122 = xor i1 %121, true
  %123 = or i1 true, %113
  %124 = and i1 %122, %123
  %125 = or i1 %120, %124
  %126 = or i1 %109, %110
  %127 = select i1 %125, i32 -1585029938, i32 1877098150
  store i32 %127, i32* %switchVar
  br label %loopEnd

originalBBpart245:                                ; preds = %loopEntry
  store i32 -1178512685, i32* %switchVar
  br label %loopEnd

if.end22:                                         ; preds = %loopEntry
  store i32 1817184515, i32* %switchVar
  br label %loopEnd

for.inc23:                                        ; preds = %loopEntry
  %128 = load i32, i32* %i11, align 4, !dbg !211
  %129 = sub i32 0, 1
  %130 = sub i32 %128, %129
  %inc24 = add nsw i32 %128, 1, !dbg !211
  store i32 %130, i32* %i11, align 4, !dbg !211
  store i32 -1656430322, i32* %switchVar
  br label %loopEnd

for.end25:                                        ; preds = %loopEntry
  %131 = load i32, i32* %count_q1, align 4, !dbg !212
  store i32 %131, i32* @result, align 4, !dbg !213
  %132 = load i32*, i32** %values, align 8, !dbg !214
  %133 = bitcast i32* %132 to i8*, !dbg !214
  call void @free(i8* %133), !dbg !215
  %call26 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !216
  store i32 0, i32* %retval, align 4, !dbg !217
  store i32 -2048282963, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %134 = load i32, i32* %retval, align 4, !dbg !218
  ret i32 %134, !dbg !218

originalBBalteredBB:                              ; preds = %loopEntry
  %135 = load i32, i32* %n, align 4, !dbg !184
  %136 = sub i32 0, %135
  %137 = add i32 0, %136
  %_ = sub i32 0, %135
  %138 = sub i32 0, %137
  %139 = sub i32 0, 1
  %140 = add i32 %138, %139
  %141 = sub i32 0, %140
  %gen = add i32 %137, 1
  %142 = sub i32 %135, -894495022
  %143 = sub i32 %142, 1
  %144 = add i32 %143, -894495022
  %_27 = sub i32 %135, 1
  %gen28 = mul i32 %144, 1
  %145 = add i32 %135, -1136051470
  %146 = sub i32 %145, 1
  %147 = sub i32 %146, -1136051470
  %sub8alteredBB = sub nsw i32 %135, 1, !dbg !185
  %148 = add i32 %147, -453989443
  %149 = sub i32 %148, 4
  %150 = sub i32 %149, -453989443
  %_29 = sub i32 %147, 4
  %gen30 = mul i32 %150, 4
  %_31 = shl i32 %147, 4
  %151 = sub i32 0, 4
  %152 = add i32 %147, %151
  %_32 = sub i32 %147, 4
  %gen33 = mul i32 %152, 4
  %153 = sub i32 0, 1499318264
  %154 = sub i32 %153, %147
  %155 = add i32 %154, 1499318264
  %_34 = sub i32 0, %147
  %156 = sub i32 %155, -1397907753
  %157 = add i32 %156, 4
  %158 = add i32 %157, -1397907753
  %gen35 = add i32 %155, 4
  %159 = add i32 %147, -1174367429
  %160 = sub i32 %159, 4
  %161 = sub i32 %160, -1174367429
  %_36 = sub i32 %147, 4
  %gen37 = mul i32 %161, 4
  %_38 = shl i32 %147, 4
  %_39 = shl i32 %147, 4
  %162 = sub i32 %147, -1484907582
  %163 = sub i32 %162, 4
  %164 = add i32 %163, -1484907582
  %_40 = sub i32 %147, 4
  %gen41 = mul i32 %164, 4
  %divalteredBB = sdiv i32 %147, 4, !dbg !186
  store i32 %divalteredBB, i32* %q1_index, align 4, !dbg !183
  call void @llvm.dbg.declare(metadata !4, metadata !219, metadata !DIExpression()), !dbg !188
  %165 = load i32*, i32** %values, align 8, !dbg !189
  %166 = load i32, i32* %n, align 4, !dbg !190
  %_42 = shl i32 %166, 1
  %167 = sub i32 0, 1
  %168 = add i32 %166, %167
  %sub9alteredBB = sub nsw i32 %166, 1, !dbg !191
  %169 = load i32, i32* %q1_index, align 4, !dbg !192
  %call10alteredBB = call i32 @quickselect(i32* %165, i32 0, i32 %168, i32 %169), !dbg !193
  store i32 %call10alteredBB, i32* %q1_value, align 4, !dbg !188
  call void @llvm.dbg.declare(metadata !4, metadata !225, metadata !DIExpression()), !dbg !195
  store i32 0, i32* %count_q1, align 4, !dbg !195
  call void @llvm.dbg.declare(metadata !4, metadata !226, metadata !DIExpression()), !dbg !198
  store i32 0, i32* %i11, align 4, !dbg !198
  store i32 625481935, i32* %switchVar
  br label %loopEnd

originalBB43alteredBB:                            ; preds = %loopEntry
  %170 = load i32, i32* %count_q1, align 4, !dbg !209
  %171 = sub i32 0, %170
  %172 = sub i32 0, 1
  %173 = add i32 %171, %172
  %174 = sub i32 0, %173
  %inc21alteredBB = add nsw i32 %170, 1, !dbg !209
  store i32 %174, i32* %count_q1, align 4, !dbg !209
  store i32 1910055387, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB43alteredBB, %originalBBalteredBB, %for.end25, %for.inc23, %if.end22, %originalBBpart245, %originalBB43, %if.then20, %for.body15, %for.cond12, %originalBBpart2, %originalBB, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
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
!60 = !DILocation(line: 33, column: 24, scope: !61)
!61 = distinct !DILexicalBlock(scope: !57, file: !9, line: 33, column: 5)
!62 = !DILocation(line: 33, column: 28, scope: !61)
!63 = !DILocation(line: 33, column: 26, scope: !61)
!64 = !DILocation(line: 34, column: 13, scope: !65)
!65 = distinct !DILexicalBlock(scope: !66, file: !9, line: 34, column: 13)
!66 = distinct !DILexicalBlock(scope: !61, file: !9, line: 33, column: 40)
!67 = !DILocation(line: 34, column: 17, scope: !65)
!68 = !DILocation(line: 34, column: 22, scope: !65)
!69 = !DILocation(line: 34, column: 20, scope: !65)
!70 = !DILocation(line: 35, column: 19, scope: !71)
!71 = distinct !DILexicalBlock(scope: !65, file: !9, line: 34, column: 35)
!72 = !DILocation(line: 35, column: 23, scope: !71)
!73 = !DILocation(line: 35, column: 38, scope: !71)
!74 = !DILocation(line: 35, column: 42, scope: !71)
!75 = !DILocation(line: 35, column: 13, scope: !71)
!76 = !DILocation(line: 36, column: 24, scope: !71)
!77 = !DILocation(line: 33, column: 35, scope: !61)
!78 = !DILocation(line: 39, column: 11, scope: !33)
!79 = !DILocation(line: 39, column: 15, scope: !33)
!80 = !DILocation(line: 39, column: 24, scope: !33)
!81 = !DILocation(line: 39, column: 28, scope: !33)
!82 = !DILocation(line: 39, column: 5, scope: !33)
!83 = !DILocation(line: 40, column: 12, scope: !33)
!84 = !DILocation(line: 40, column: 5, scope: !33)
!85 = distinct !DISubprogram(name: "quickselect", scope: !9, file: !9, line: 43, type: !34, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!86 = !DILocalVariable(name: "arr", arg: 1, scope: !85, file: !9, line: 43, type: !6)
!87 = !DILocation(line: 43, column: 21, scope: !85)
!88 = !DILocalVariable(name: "left", arg: 2, scope: !85, file: !9, line: 43, type: !7)
!89 = !DILocation(line: 43, column: 32, scope: !85)
!90 = !DILocalVariable(name: "right", arg: 3, scope: !85, file: !9, line: 43, type: !7)
!91 = !DILocation(line: 43, column: 42, scope: !85)
!92 = !DILocalVariable(name: "k", arg: 4, scope: !85, file: !9, line: 43, type: !7)
!93 = !DILocation(line: 43, column: 53, scope: !85)
!94 = !DILocation(line: 44, column: 12, scope: !85)
!95 = !DILocation(line: 44, column: 20, scope: !85)
!96 = !DILocation(line: 44, column: 17, scope: !85)
!97 = !DILocalVariable(name: "pivot_index", scope: !98, file: !9, line: 45, type: !7)
!98 = distinct !DILexicalBlock(scope: !85, file: !9, line: 44, column: 27)
!99 = !DILocation(line: 45, column: 13, scope: !98)
!100 = !DILocation(line: 45, column: 27, scope: !98)
!101 = !DILocation(line: 45, column: 35, scope: !98)
!102 = !DILocation(line: 45, column: 43, scope: !98)
!103 = !DILocation(line: 45, column: 41, scope: !98)
!104 = !DILocation(line: 45, column: 49, scope: !98)
!105 = !DILocation(line: 45, column: 32, scope: !98)
!106 = !DILocalVariable(name: "pivot_new_index", scope: !98, file: !9, line: 46, type: !7)
!107 = !DILocation(line: 46, column: 13, scope: !98)
!108 = !DILocation(line: 46, column: 41, scope: !98)
!109 = !DILocation(line: 46, column: 46, scope: !98)
!110 = !DILocation(line: 46, column: 52, scope: !98)
!111 = !DILocation(line: 46, column: 59, scope: !98)
!112 = !DILocation(line: 46, column: 31, scope: !98)
!113 = !DILocation(line: 47, column: 13, scope: !114)
!114 = distinct !DILexicalBlock(scope: !98, file: !9, line: 47, column: 13)
!115 = !DILocation(line: 47, column: 32, scope: !114)
!116 = !DILocation(line: 47, column: 29, scope: !114)
!117 = !DILocation(line: 48, column: 20, scope: !118)
!118 = distinct !DILexicalBlock(scope: !114, file: !9, line: 47, column: 35)
!119 = !DILocation(line: 48, column: 24, scope: !118)
!120 = !DILocation(line: 48, column: 13, scope: !118)
!121 = !DILocation(line: 49, column: 20, scope: !122)
!122 = distinct !DILexicalBlock(scope: !114, file: !9, line: 49, column: 20)
!123 = !DILocation(line: 49, column: 38, scope: !122)
!124 = !DILocation(line: 49, column: 36, scope: !122)
!125 = !DILocation(line: 50, column: 20, scope: !126)
!126 = distinct !DILexicalBlock(scope: !122, file: !9, line: 49, column: 41)
!127 = !DILocation(line: 50, column: 36, scope: !126)
!128 = !DILocation(line: 50, column: 18, scope: !126)
!129 = !DILocation(line: 52, column: 21, scope: !130)
!130 = distinct !DILexicalBlock(scope: !122, file: !9, line: 51, column: 16)
!131 = !DILocation(line: 52, column: 37, scope: !130)
!132 = !DILocation(line: 52, column: 19, scope: !130)
!133 = !DILocation(line: 55, column: 12, scope: !85)
!134 = !DILocation(line: 55, column: 16, scope: !85)
!135 = !DILocation(line: 55, column: 5, scope: !85)
!136 = !DILocation(line: 56, column: 1, scope: !85)
!137 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 58, type: !138, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!138 = !DISubroutineType(types: !139)
!139 = !{!7, !7, !140}
!140 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 64)
!141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !142, size: 64)
!142 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!143 = !DILocalVariable(name: "argc", arg: 1, scope: !137, file: !9, line: 58, type: !7)
!144 = !DILocation(line: 58, column: 14, scope: !137)
!145 = !DILocalVariable(name: "argv", arg: 2, scope: !137, file: !9, line: 58, type: !140)
!146 = !DILocation(line: 58, column: 26, scope: !137)
!147 = !DILocation(line: 59, column: 9, scope: !148)
!148 = distinct !DILexicalBlock(scope: !137, file: !9, line: 59, column: 9)
!149 = !DILocation(line: 59, column: 14, scope: !148)
!150 = !DILocation(line: 60, column: 9, scope: !151)
!151 = distinct !DILexicalBlock(scope: !148, file: !9, line: 59, column: 20)
!152 = !DILocalVariable(name: "n", scope: !137, file: !9, line: 63, type: !7)
!153 = !DILocation(line: 63, column: 9, scope: !137)
!154 = !DILocation(line: 63, column: 13, scope: !137)
!155 = !DILocation(line: 63, column: 18, scope: !137)
!156 = !DILocalVariable(name: "values", scope: !137, file: !9, line: 64, type: !6)
!157 = !DILocation(line: 64, column: 10, scope: !137)
!158 = !DILocation(line: 64, column: 33, scope: !137)
!159 = !DILocation(line: 64, column: 35, scope: !137)
!160 = !DILocation(line: 64, column: 26, scope: !137)
!161 = !DILocation(line: 64, column: 19, scope: !137)
!162 = !DILocation(line: 65, column: 10, scope: !163)
!163 = distinct !DILexicalBlock(scope: !137, file: !9, line: 65, column: 9)
!164 = !DILocation(line: 66, column: 9, scope: !165)
!165 = distinct !DILexicalBlock(scope: !163, file: !9, line: 65, column: 18)
!166 = !DILocalVariable(name: "i", scope: !167, file: !9, line: 69, type: !7)
!167 = distinct !DILexicalBlock(scope: !137, file: !9, line: 69, column: 5)
!168 = !DILocation(line: 69, column: 14, scope: !167)
!169 = !DILocation(line: 69, column: 21, scope: !170)
!170 = distinct !DILexicalBlock(scope: !167, file: !9, line: 69, column: 5)
!171 = !DILocation(line: 69, column: 25, scope: !170)
!172 = !DILocation(line: 69, column: 23, scope: !170)
!173 = !DILocation(line: 70, column: 26, scope: !174)
!174 = distinct !DILexicalBlock(scope: !170, file: !9, line: 69, column: 33)
!175 = !DILocation(line: 70, column: 31, scope: !174)
!176 = !DILocation(line: 70, column: 33, scope: !174)
!177 = !DILocation(line: 70, column: 21, scope: !174)
!178 = !DILocation(line: 70, column: 9, scope: !174)
!179 = !DILocation(line: 70, column: 16, scope: !174)
!180 = !DILocation(line: 70, column: 19, scope: !174)
!181 = !DILocation(line: 69, column: 28, scope: !170)
!182 = !DILocalVariable(name: "q1_index", scope: !137, file: !9, line: 73, type: !7)
!183 = !DILocation(line: 73, column: 9, scope: !137)
!184 = !DILocation(line: 73, column: 21, scope: !137)
!185 = !DILocation(line: 73, column: 23, scope: !137)
!186 = !DILocation(line: 73, column: 28, scope: !137)
!187 = !DILocalVariable(name: "q1_value", scope: !137, file: !9, line: 74, type: !7)
!188 = !DILocation(line: 74, column: 9, scope: !137)
!189 = !DILocation(line: 74, column: 32, scope: !137)
!190 = !DILocation(line: 74, column: 43, scope: !137)
!191 = !DILocation(line: 74, column: 45, scope: !137)
!192 = !DILocation(line: 74, column: 50, scope: !137)
!193 = !DILocation(line: 74, column: 20, scope: !137)
!194 = !DILocalVariable(name: "count_q1", scope: !137, file: !9, line: 76, type: !7)
!195 = !DILocation(line: 76, column: 9, scope: !137)
!196 = !DILocalVariable(name: "i", scope: !197, file: !9, line: 77, type: !7)
!197 = distinct !DILexicalBlock(scope: !137, file: !9, line: 77, column: 5)
!198 = !DILocation(line: 77, column: 14, scope: !197)
!199 = !DILocation(line: 77, column: 21, scope: !200)
!200 = distinct !DILexicalBlock(scope: !197, file: !9, line: 77, column: 5)
!201 = !DILocation(line: 77, column: 25, scope: !200)
!202 = !DILocation(line: 77, column: 23, scope: !200)
!203 = !DILocation(line: 78, column: 13, scope: !204)
!204 = distinct !DILexicalBlock(scope: !205, file: !9, line: 78, column: 13)
!205 = distinct !DILexicalBlock(scope: !200, file: !9, line: 77, column: 33)
!206 = !DILocation(line: 78, column: 20, scope: !204)
!207 = !DILocation(line: 78, column: 26, scope: !204)
!208 = !DILocation(line: 78, column: 23, scope: !204)
!209 = !DILocation(line: 79, column: 21, scope: !210)
!210 = distinct !DILexicalBlock(scope: !204, file: !9, line: 78, column: 36)
!211 = !DILocation(line: 77, column: 28, scope: !200)
!212 = !DILocation(line: 83, column: 14, scope: !137)
!213 = !DILocation(line: 83, column: 12, scope: !137)
!214 = !DILocation(line: 85, column: 10, scope: !137)
!215 = !DILocation(line: 85, column: 5, scope: !137)
!216 = !DILocation(line: 87, column: 5, scope: !137)
!217 = !DILocation(line: 89, column: 5, scope: !137)
!218 = !DILocation(line: 90, column: 1, scope: !137)
!219 = !DILocalVariable(name: "q1_value", scope: !220, file: !9, line: 74, type: !7)
!220 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 58, type: !138, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !221, retainedNodes: !4)
!221 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !222, splitDebugInlining: false, nameTableKind: None)
!222 = !{!223}
!223 = !DIGlobalVariableExpression(var: !224, expr: !DIExpression())
!224 = distinct !DIGlobalVariable(name: "result", scope: !221, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!225 = !DILocalVariable(name: "count_q1", scope: !220, file: !9, line: 76, type: !7)
!226 = !DILocalVariable(name: "i", scope: !227, file: !9, line: 77, type: !7)
!227 = distinct !DILexicalBlock(scope: !220, file: !9, line: 77, column: 5)

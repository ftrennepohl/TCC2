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
  %.reg2mem2 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = add i32 %0, -143998007
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -143998007
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem2
  %switchVar = alloca i32
  store i32 -1719959630, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -1719959630, label %first
    i32 1460966992, label %originalBB
    i32 -306273324, label %originalBBpart2
    i32 -1805396986, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload3 = load volatile i1, i1* %.reg2mem2
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload3, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, true
  %16 = and i1 %.reload3, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload3
  %26 = select i1 %24, i32 1460966992, i32 -1805396986
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !21, metadata !DIExpression()), !dbg !22
  %27 = load i32*, i32** %a.addr, align 8, !dbg !23
  %28 = load i32, i32* %27, align 4, !dbg !24
  store i32 %28, i32* %tmp, align 4, !dbg !22
  %29 = load i32*, i32** %b.addr, align 8, !dbg !25
  %30 = load i32, i32* %29, align 4, !dbg !26
  %31 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %30, i32* %31, align 4, !dbg !28
  %32 = load i32, i32* %tmp, align 4, !dbg !29
  %33 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %32, i32* %33, align 4, !dbg !31
  %34 = load i32, i32* @x
  %35 = load i32, i32* @y
  %36 = sub i32 0, 1
  %37 = add i32 %34, %36
  %38 = sub i32 %34, 1
  %39 = mul i32 %34, %37
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %35, 10
  %43 = xor i1 %41, true
  %44 = xor i1 %42, true
  %45 = xor i1 false, true
  %46 = and i1 %43, false
  %47 = and i1 %41, %45
  %48 = and i1 %44, false
  %49 = and i1 %42, %45
  %50 = or i1 %46, %47
  %51 = or i1 %48, %49
  %52 = xor i1 %50, %51
  %53 = or i1 %43, %44
  %54 = xor i1 %53, true
  %55 = or i1 false, %45
  %56 = and i1 %54, %55
  %57 = or i1 %52, %56
  %58 = or i1 %41, %42
  %59 = select i1 %57, i32 -306273324, i32 -1805396986
  store i32 %59, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  ret void, !dbg !32

originalBBalteredBB:                              ; preds = %loopEntry
  %a.addralteredBB = alloca i32*, align 8
  %b.addralteredBB = alloca i32*, align 8
  %tmpalteredBB = alloca i32, align 4
  store i32* %a, i32** %a.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addralteredBB, metadata !33, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addralteredBB, metadata !39, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmpalteredBB, metadata !40, metadata !DIExpression()), !dbg !22
  %60 = load i32*, i32** %a.addralteredBB, align 8, !dbg !23
  %61 = load i32, i32* %60, align 4, !dbg !24
  store i32 %61, i32* %tmpalteredBB, align 4, !dbg !22
  %62 = load i32*, i32** %b.addralteredBB, align 8, !dbg !25
  %63 = load i32, i32* %62, align 4, !dbg !26
  %64 = load i32*, i32** %a.addralteredBB, align 8, !dbg !27
  store i32 %63, i32* %64, align 4, !dbg !28
  %65 = load i32, i32* %tmpalteredBB, align 4, !dbg !29
  %66 = load i32*, i32** %b.addralteredBB, align 8, !dbg !30
  store i32 %65, i32* %66, align 4, !dbg !31
  store i32 1460966992, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @partition(i32* %arr, i32 %low, i32 %high) #0 !dbg !41 {
entry:
  %arr.addr = alloca i32*, align 8
  %low.addr = alloca i32, align 4
  %high.addr = alloca i32, align 4
  %pivot = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !44, metadata !DIExpression()), !dbg !45
  store i32 %low, i32* %low.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addr, metadata !46, metadata !DIExpression()), !dbg !47
  store i32 %high, i32* %high.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %high.addr, metadata !48, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.declare(metadata i32* %pivot, metadata !50, metadata !DIExpression()), !dbg !51
  %0 = load i32*, i32** %arr.addr, align 8, !dbg !52
  %1 = load i32, i32* %high.addr, align 4, !dbg !53
  %idxprom = sext i32 %1 to i64, !dbg !52
  %arrayidx = getelementptr inbounds i32, i32* %0, i64 %idxprom, !dbg !52
  %2 = load i32, i32* %arrayidx, align 4, !dbg !52
  store i32 %2, i32* %pivot, align 4, !dbg !51
  call void @llvm.dbg.declare(metadata i32* %i, metadata !54, metadata !DIExpression()), !dbg !55
  %3 = load i32, i32* %low.addr, align 4, !dbg !56
  %4 = sub i32 %3, 1281878810
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 1281878810
  %sub = sub nsw i32 %3, 1, !dbg !57
  store i32 %6, i32* %i, align 4, !dbg !55
  call void @llvm.dbg.declare(metadata i32* %j, metadata !58, metadata !DIExpression()), !dbg !60
  %7 = load i32, i32* %low.addr, align 4, !dbg !61
  store i32 %7, i32* %j, align 4, !dbg !60
  %switchVar = alloca i32
  store i32 -930765735, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar14 = load i32, i32* %switchVar
  switch i32 %switchVar14, label %switchDefault [
    i32 -930765735, label %for.cond
    i32 38090176, label %for.body
    i32 91980971, label %if.then
    i32 -871162139, label %if.end
    i32 -237648489, label %for.inc
    i32 771857764, label %for.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %8 = load i32, i32* %j, align 4, !dbg !62
  %9 = load i32, i32* %high.addr, align 4, !dbg !64
  %cmp = icmp slt i32 %8, %9, !dbg !65
  %10 = select i1 %cmp, i32 38090176, i32 771857764
  store i32 %10, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %11 = load i32*, i32** %arr.addr, align 8, !dbg !66
  %12 = load i32, i32* %j, align 4, !dbg !69
  %idxprom1 = sext i32 %12 to i64, !dbg !66
  %arrayidx2 = getelementptr inbounds i32, i32* %11, i64 %idxprom1, !dbg !66
  %13 = load i32, i32* %arrayidx2, align 4, !dbg !66
  %14 = load i32, i32* %pivot, align 4, !dbg !70
  %cmp3 = icmp sle i32 %13, %14, !dbg !71
  %15 = select i1 %cmp3, i32 91980971, i32 -871162139
  store i32 %15, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %16 = load i32, i32* %i, align 4, !dbg !72
  %17 = sub i32 0, 1
  %18 = sub i32 %16, %17
  %inc = add nsw i32 %16, 1, !dbg !72
  store i32 %18, i32* %i, align 4, !dbg !72
  %19 = load i32*, i32** %arr.addr, align 8, !dbg !74
  %20 = load i32, i32* %i, align 4, !dbg !75
  %idxprom4 = sext i32 %20 to i64, !dbg !74
  %arrayidx5 = getelementptr inbounds i32, i32* %19, i64 %idxprom4, !dbg !74
  %21 = load i32*, i32** %arr.addr, align 8, !dbg !76
  %22 = load i32, i32* %j, align 4, !dbg !77
  %idxprom6 = sext i32 %22 to i64, !dbg !76
  %arrayidx7 = getelementptr inbounds i32, i32* %21, i64 %idxprom6, !dbg !76
  call void @swap(i32* %arrayidx5, i32* %arrayidx7), !dbg !78
  store i32 -871162139, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 -237648489, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %23 = load i32, i32* %j, align 4, !dbg !79
  %24 = sub i32 %23, 1802719368
  %25 = add i32 %24, 1
  %26 = add i32 %25, 1802719368
  %inc8 = add nsw i32 %23, 1, !dbg !79
  store i32 %26, i32* %j, align 4, !dbg !79
  store i32 -930765735, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %27 = load i32*, i32** %arr.addr, align 8, !dbg !80
  %28 = load i32, i32* %i, align 4, !dbg !81
  %29 = sub i32 0, 1
  %30 = sub i32 %28, %29
  %add = add nsw i32 %28, 1, !dbg !82
  %idxprom9 = sext i32 %30 to i64, !dbg !80
  %arrayidx10 = getelementptr inbounds i32, i32* %27, i64 %idxprom9, !dbg !80
  %31 = load i32*, i32** %arr.addr, align 8, !dbg !83
  %32 = load i32, i32* %high.addr, align 4, !dbg !84
  %idxprom11 = sext i32 %32 to i64, !dbg !83
  %arrayidx12 = getelementptr inbounds i32, i32* %31, i64 %idxprom11, !dbg !83
  call void @swap(i32* %arrayidx10, i32* %arrayidx12), !dbg !85
  %33 = load i32, i32* %i, align 4, !dbg !86
  %34 = sub i32 0, %33
  %35 = sub i32 0, 1
  %36 = add i32 %34, %35
  %37 = sub i32 0, %36
  %add13 = add nsw i32 %33, 1, !dbg !87
  ret i32 %37, !dbg !88

loopEnd:                                          ; preds = %for.inc, %if.end, %if.then, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @quickselect(i32* %arr, i32 %low, i32 %high, i32 %k) #0 !dbg !89 {
entry:
  %cmp3.reg2mem = alloca i1
  %.reg2mem13 = alloca i32
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %arr.addr = alloca i32*, align 8
  %low.addr = alloca i32, align 4
  %high.addr = alloca i32, align 4
  %k.addr = alloca i32, align 4
  %pi = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !92, metadata !DIExpression()), !dbg !93
  store i32 %low, i32* %low.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addr, metadata !94, metadata !DIExpression()), !dbg !95
  store i32 %high, i32* %high.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %high.addr, metadata !96, metadata !DIExpression()), !dbg !97
  store i32 %k, i32* %k.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addr, metadata !98, metadata !DIExpression()), !dbg !99
  %0 = load i32, i32* %low.addr, align 4, !dbg !100
  store i32 %0, i32* %.reg2mem
  %1 = load i32, i32* %high.addr, align 4, !dbg !102
  store i32 %1, i32* %.reg2mem13
  %switchVar = alloca i32
  store i32 1487029280, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar12 = load i32, i32* %switchVar
  switch i32 %switchVar12, label %switchDefault [
    i32 1487029280, label %first
    i32 -31635860, label %if.then
    i32 46264857, label %if.then2
    i32 1665532657, label %if.else
    i32 -278643190, label %originalBB
    i32 504378413, label %originalBBpart2
    i32 1629197476, label %if.then4
    i32 401347300, label %if.else6
    i32 -2124728123, label %if.end
    i32 -707708541, label %originalBB8
    i32 -1406019654, label %originalBBpart210
    i32 1273129413, label %return
    i32 191313919, label %originalBBalteredBB
    i32 -343276969, label %originalBB8alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %.reload14 = load volatile i32, i32* %.reg2mem13
  %cmp = icmp sle i32 %.reload, %.reload14, !dbg !103
  %2 = select i1 %cmp, i32 -31635860, i32 -2124728123
  store i32 %2, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %pi, metadata !104, metadata !DIExpression()), !dbg !106
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !107
  %4 = load i32, i32* %low.addr, align 4, !dbg !108
  %5 = load i32, i32* %high.addr, align 4, !dbg !109
  %call = call i32 @partition(i32* %3, i32 %4, i32 %5), !dbg !110
  store i32 %call, i32* %pi, align 4, !dbg !106
  %6 = load i32, i32* %pi, align 4, !dbg !111
  %7 = load i32, i32* %k.addr, align 4, !dbg !113
  %cmp1 = icmp eq i32 %6, %7, !dbg !114
  %8 = select i1 %cmp1, i32 46264857, i32 1665532657
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  %9 = load i32*, i32** %arr.addr, align 8, !dbg !115
  %10 = load i32, i32* %pi, align 4, !dbg !117
  %idxprom = sext i32 %10 to i64, !dbg !115
  %arrayidx = getelementptr inbounds i32, i32* %9, i64 %idxprom, !dbg !115
  %11 = load i32, i32* %arrayidx, align 4, !dbg !115
  store i32 %11, i32* %retval, align 4, !dbg !118
  store i32 1273129413, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %12 = load i32, i32* @x.3
  %13 = load i32, i32* @y.4
  %14 = sub i32 0, 1
  %15 = add i32 %12, %14
  %16 = sub i32 %12, 1
  %17 = mul i32 %12, %15
  %18 = urem i32 %17, 2
  %19 = icmp eq i32 %18, 0
  %20 = icmp slt i32 %13, 10
  %21 = and i1 %19, %20
  %22 = xor i1 %19, %20
  %23 = or i1 %21, %22
  %24 = or i1 %19, %20
  %25 = select i1 %23, i32 -278643190, i32 191313919
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %26 = load i32, i32* %pi, align 4, !dbg !119
  %27 = load i32, i32* %k.addr, align 4, !dbg !121
  %cmp3 = icmp sgt i32 %26, %27, !dbg !122
  store i1 %cmp3, i1* %cmp3.reg2mem
  %28 = load i32, i32* @x.3
  %29 = load i32, i32* @y.4
  %30 = add i32 %28, 1263247629
  %31 = sub i32 %30, 1
  %32 = sub i32 %31, 1263247629
  %33 = sub i32 %28, 1
  %34 = mul i32 %28, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %29, 10
  %38 = and i1 %36, %37
  %39 = xor i1 %36, %37
  %40 = or i1 %38, %39
  %41 = or i1 %36, %37
  %42 = select i1 %40, i32 504378413, i32 191313919
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %43 = select i1 %cmp3.reload, i32 1629197476, i32 401347300
  store i32 %43, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %44 = load i32*, i32** %arr.addr, align 8, !dbg !123
  %45 = load i32, i32* %low.addr, align 4, !dbg !125
  %46 = load i32, i32* %pi, align 4, !dbg !126
  %47 = sub i32 0, 1
  %48 = add i32 %46, %47
  %sub = sub nsw i32 %46, 1, !dbg !127
  %49 = load i32, i32* %k.addr, align 4, !dbg !128
  %call5 = call i32 @quickselect(i32* %44, i32 %45, i32 %48, i32 %49), !dbg !129
  store i32 %call5, i32* %retval, align 4, !dbg !130
  store i32 1273129413, i32* %switchVar
  br label %loopEnd

if.else6:                                         ; preds = %loopEntry
  %50 = load i32*, i32** %arr.addr, align 8, !dbg !131
  %51 = load i32, i32* %pi, align 4, !dbg !133
  %52 = sub i32 %51, 688674170
  %53 = add i32 %52, 1
  %54 = add i32 %53, 688674170
  %add = add nsw i32 %51, 1, !dbg !134
  %55 = load i32, i32* %high.addr, align 4, !dbg !135
  %56 = load i32, i32* %k.addr, align 4, !dbg !136
  %call7 = call i32 @quickselect(i32* %50, i32 %54, i32 %55, i32 %56), !dbg !137
  store i32 %call7, i32* %retval, align 4, !dbg !138
  store i32 1273129413, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %57 = load i32, i32* @x.3
  %58 = load i32, i32* @y.4
  %59 = sub i32 0, 1
  %60 = add i32 %57, %59
  %61 = sub i32 %57, 1
  %62 = mul i32 %57, %60
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %58, 10
  %66 = xor i1 %64, true
  %67 = xor i1 %65, true
  %68 = xor i1 true, true
  %69 = and i1 %66, true
  %70 = and i1 %64, %68
  %71 = and i1 %67, true
  %72 = and i1 %65, %68
  %73 = or i1 %69, %70
  %74 = or i1 %71, %72
  %75 = xor i1 %73, %74
  %76 = or i1 %66, %67
  %77 = xor i1 %76, true
  %78 = or i1 true, %68
  %79 = and i1 %77, %78
  %80 = or i1 %75, %79
  %81 = or i1 %64, %65
  %82 = select i1 %80, i32 -707708541, i32 -343276969
  store i32 %82, i32* %switchVar
  br label %loopEnd

originalBB8:                                      ; preds = %loopEntry
  store i32 -1, i32* %retval, align 4, !dbg !139
  %83 = load i32, i32* @x.3
  %84 = load i32, i32* @y.4
  %85 = sub i32 %83, -974507534
  %86 = sub i32 %85, 1
  %87 = add i32 %86, -974507534
  %88 = sub i32 %83, 1
  %89 = mul i32 %83, %87
  %90 = urem i32 %89, 2
  %91 = icmp eq i32 %90, 0
  %92 = icmp slt i32 %84, 10
  %93 = and i1 %91, %92
  %94 = xor i1 %91, %92
  %95 = or i1 %93, %94
  %96 = or i1 %91, %92
  %97 = select i1 %95, i32 -1406019654, i32 -343276969
  store i32 %97, i32* %switchVar
  br label %loopEnd

originalBBpart210:                                ; preds = %loopEntry
  store i32 1273129413, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %98 = load i32, i32* %retval, align 4, !dbg !140
  ret i32 %98, !dbg !140

originalBBalteredBB:                              ; preds = %loopEntry
  %99 = load i32, i32* %pi, align 4, !dbg !119
  %100 = load i32, i32* %k.addr, align 4, !dbg !121
  %cmp3alteredBB = icmp sgt i32 %99, %100, !dbg !122
  store i32 -278643190, i32* %switchVar
  br label %loopEnd

originalBB8alteredBB:                             ; preds = %loopEntry
  store i32 -1, i32* %retval, align 4, !dbg !139
  store i32 -707708541, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB8alteredBB, %originalBBalteredBB, %originalBBpart210, %originalBB8, %if.end, %if.else6, %if.then4, %originalBBpart2, %originalBB, %if.else, %if.then2, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !141 {
entry:
  %cmp8.reg2mem = alloca i1
  %cmp2.reg2mem = alloca i1
  %.reg2mem = alloca i32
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
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !147, metadata !DIExpression()), !dbg !148
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !149, metadata !DIExpression()), !dbg !150
  %0 = load i32, i32* %argc.addr, align 4, !dbg !151
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1943304510, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar34 = load i32, i32* %switchVar
  switch i32 %switchVar34, label %switchDefault [
    i32 1943304510, label %first
    i32 -1273675021, label %if.then
    i32 -226913224, label %originalBB
    i32 -188704189, label %originalBBpart2
    i32 -2135424498, label %if.end
    i32 389127456, label %lor.lhs.false
    i32 -506421947, label %originalBB18
    i32 -233756793, label %originalBBpart220
    i32 -1430508081, label %if.then3
    i32 -1840912480, label %if.end4
    i32 369534770, label %if.then6
    i32 1582482234, label %if.end7
    i32 1665311780, label %for.cond
    i32 257936089, label %originalBB22
    i32 -928163812, label %originalBBpart224
    i32 -381271153, label %for.body
    i32 1337726234, label %for.inc
    i32 983854594, label %originalBB26
    i32 -1826854701, label %originalBBpart232
    i32 1978398583, label %for.end
    i32 958980738, label %return
    i32 -721294534, label %originalBBalteredBB
    i32 1082716879, label %originalBB18alteredBB
    i32 -859798099, label %originalBB22alteredBB
    i32 -67934009, label %originalBB26alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 2, !dbg !153
  %1 = select i1 %cmp, i32 -1273675021, i32 -2135424498
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x.5
  %3 = load i32, i32* @y.6
  %4 = sub i32 0, 1
  %5 = add i32 %2, %4
  %6 = sub i32 %2, 1
  %7 = mul i32 %2, %5
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %3, 10
  %11 = and i1 %9, %10
  %12 = xor i1 %9, %10
  %13 = or i1 %11, %12
  %14 = or i1 %9, %10
  %15 = select i1 %13, i32 -226913224, i32 -721294534
  store i32 %15, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !154
  %16 = load i32, i32* @x.5
  %17 = load i32, i32* @y.6
  %18 = sub i32 %16, -1470391198
  %19 = sub i32 %18, 1
  %20 = add i32 %19, -1470391198
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = xor i1 %24, true
  %27 = xor i1 %25, true
  %28 = xor i1 false, true
  %29 = and i1 %26, false
  %30 = and i1 %24, %28
  %31 = and i1 %27, false
  %32 = and i1 %25, %28
  %33 = or i1 %29, %30
  %34 = or i1 %31, %32
  %35 = xor i1 %33, %34
  %36 = or i1 %26, %27
  %37 = xor i1 %36, true
  %38 = or i1 false, %28
  %39 = and i1 %37, %38
  %40 = or i1 %35, %39
  %41 = or i1 %24, %25
  %42 = select i1 %40, i32 -188704189, i32 -721294534
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 958980738, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %k, metadata !156, metadata !DIExpression()), !dbg !157
  %43 = load i8**, i8*** %argv.addr, align 8, !dbg !158
  %arrayidx = getelementptr inbounds i8*, i8** %43, i64 1, !dbg !158
  %44 = load i8*, i8** %arrayidx, align 8, !dbg !158
  %call = call i32 @atoi(i8* %44), !dbg !159
  store i32 %call, i32* %k, align 4, !dbg !157
  call void @llvm.dbg.declare(metadata i32* %n, metadata !160, metadata !DIExpression()), !dbg !161
  %45 = load i32, i32* %argc.addr, align 4, !dbg !162
  %46 = add i32 %45, 552515343
  %47 = sub i32 %46, 2
  %48 = sub i32 %47, 552515343
  %sub = sub nsw i32 %45, 2, !dbg !163
  store i32 %48, i32* %n, align 4, !dbg !161
  %49 = load i32, i32* %k, align 4, !dbg !164
  %cmp1 = icmp slt i32 %49, 1, !dbg !166
  %50 = select i1 %cmp1, i32 -1430508081, i32 389127456
  store i32 %50, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %51 = load i32, i32* @x.5
  %52 = load i32, i32* @y.6
  %53 = add i32 %51, 1872017693
  %54 = sub i32 %53, 1
  %55 = sub i32 %54, 1872017693
  %56 = sub i32 %51, 1
  %57 = mul i32 %51, %55
  %58 = urem i32 %57, 2
  %59 = icmp eq i32 %58, 0
  %60 = icmp slt i32 %52, 10
  %61 = and i1 %59, %60
  %62 = xor i1 %59, %60
  %63 = or i1 %61, %62
  %64 = or i1 %59, %60
  %65 = select i1 %63, i32 -506421947, i32 1082716879
  store i32 %65, i32* %switchVar
  br label %loopEnd

originalBB18:                                     ; preds = %loopEntry
  %66 = load i32, i32* %k, align 4, !dbg !167
  %67 = load i32, i32* %n, align 4, !dbg !168
  %cmp2 = icmp sgt i32 %66, %67, !dbg !169
  store i1 %cmp2, i1* %cmp2.reg2mem
  %68 = load i32, i32* @x.5
  %69 = load i32, i32* @y.6
  %70 = sub i32 %68, 319590510
  %71 = sub i32 %70, 1
  %72 = add i32 %71, 319590510
  %73 = sub i32 %68, 1
  %74 = mul i32 %68, %72
  %75 = urem i32 %74, 2
  %76 = icmp eq i32 %75, 0
  %77 = icmp slt i32 %69, 10
  %78 = and i1 %76, %77
  %79 = xor i1 %76, %77
  %80 = or i1 %78, %79
  %81 = or i1 %76, %77
  %82 = select i1 %80, i32 -233756793, i32 1082716879
  store i32 %82, i32* %switchVar
  br label %loopEnd

originalBBpart220:                                ; preds = %loopEntry
  %cmp2.reload = load volatile i1, i1* %cmp2.reg2mem
  %83 = select i1 %cmp2.reload, i32 -1430508081, i32 -1840912480
  store i32 %83, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !170
  store i32 958980738, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !172, metadata !DIExpression()), !dbg !173
  %84 = load i32, i32* %n, align 4, !dbg !174
  %conv = sext i32 %84 to i64, !dbg !174
  %mul = mul i64 %conv, 4, !dbg !175
  %call5 = call i8* @malloc(i64 %mul), !dbg !176
  %85 = bitcast i8* %call5 to i32*, !dbg !177
  store i32* %85, i32** %arr, align 8, !dbg !173
  %86 = load i32*, i32** %arr, align 8, !dbg !178
  %tobool = icmp ne i32* %86, null, !dbg !178
  %87 = select i1 %tobool, i32 1582482234, i32 369534770
  store i32 %87, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !180
  store i32 958980738, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !182, metadata !DIExpression()), !dbg !184
  store i32 0, i32* %i, align 4, !dbg !184
  store i32 1665311780, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %88 = load i32, i32* @x.5
  %89 = load i32, i32* @y.6
  %90 = add i32 %88, -579338466
  %91 = sub i32 %90, 1
  %92 = sub i32 %91, -579338466
  %93 = sub i32 %88, 1
  %94 = mul i32 %88, %92
  %95 = urem i32 %94, 2
  %96 = icmp eq i32 %95, 0
  %97 = icmp slt i32 %89, 10
  %98 = and i1 %96, %97
  %99 = xor i1 %96, %97
  %100 = or i1 %98, %99
  %101 = or i1 %96, %97
  %102 = select i1 %100, i32 257936089, i32 -859798099
  store i32 %102, i32* %switchVar
  br label %loopEnd

originalBB22:                                     ; preds = %loopEntry
  %103 = load i32, i32* %i, align 4, !dbg !185
  %104 = load i32, i32* %n, align 4, !dbg !187
  %cmp8 = icmp slt i32 %103, %104, !dbg !188
  store i1 %cmp8, i1* %cmp8.reg2mem
  %105 = load i32, i32* @x.5
  %106 = load i32, i32* @y.6
  %107 = sub i32 0, 1
  %108 = add i32 %105, %107
  %109 = sub i32 %105, 1
  %110 = mul i32 %105, %108
  %111 = urem i32 %110, 2
  %112 = icmp eq i32 %111, 0
  %113 = icmp slt i32 %106, 10
  %114 = and i1 %112, %113
  %115 = xor i1 %112, %113
  %116 = or i1 %114, %115
  %117 = or i1 %112, %113
  %118 = select i1 %116, i32 -928163812, i32 -859798099
  store i32 %118, i32* %switchVar
  br label %loopEnd

originalBBpart224:                                ; preds = %loopEntry
  %cmp8.reload = load volatile i1, i1* %cmp8.reg2mem
  %119 = select i1 %cmp8.reload, i32 -381271153, i32 1978398583
  store i32 %119, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %120 = load i8**, i8*** %argv.addr, align 8, !dbg !189
  %121 = load i32, i32* %i, align 4, !dbg !191
  %122 = sub i32 0, %121
  %123 = sub i32 0, 2
  %124 = add i32 %122, %123
  %125 = sub i32 0, %124
  %add = add nsw i32 %121, 2, !dbg !192
  %idxprom = sext i32 %125 to i64, !dbg !189
  %arrayidx10 = getelementptr inbounds i8*, i8** %120, i64 %idxprom, !dbg !189
  %126 = load i8*, i8** %arrayidx10, align 8, !dbg !189
  %call11 = call i32 @atoi(i8* %126), !dbg !193
  %127 = load i32*, i32** %arr, align 8, !dbg !194
  %128 = load i32, i32* %i, align 4, !dbg !195
  %idxprom12 = sext i32 %128 to i64, !dbg !194
  %arrayidx13 = getelementptr inbounds i32, i32* %127, i64 %idxprom12, !dbg !194
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !196
  store i32 1337726234, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %129 = load i32, i32* @x.5
  %130 = load i32, i32* @y.6
  %131 = add i32 %129, 577540564
  %132 = sub i32 %131, 1
  %133 = sub i32 %132, 577540564
  %134 = sub i32 %129, 1
  %135 = mul i32 %129, %133
  %136 = urem i32 %135, 2
  %137 = icmp eq i32 %136, 0
  %138 = icmp slt i32 %130, 10
  %139 = xor i1 %137, true
  %140 = xor i1 %138, true
  %141 = xor i1 true, true
  %142 = and i1 %139, true
  %143 = and i1 %137, %141
  %144 = and i1 %140, true
  %145 = and i1 %138, %141
  %146 = or i1 %142, %143
  %147 = or i1 %144, %145
  %148 = xor i1 %146, %147
  %149 = or i1 %139, %140
  %150 = xor i1 %149, true
  %151 = or i1 true, %141
  %152 = and i1 %150, %151
  %153 = or i1 %148, %152
  %154 = or i1 %137, %138
  %155 = select i1 %153, i32 983854594, i32 -67934009
  store i32 %155, i32* %switchVar
  br label %loopEnd

originalBB26:                                     ; preds = %loopEntry
  %156 = load i32, i32* %i, align 4, !dbg !197
  %157 = sub i32 0, 1
  %158 = sub i32 %156, %157
  %inc = add nsw i32 %156, 1, !dbg !197
  store i32 %158, i32* %i, align 4, !dbg !197
  %159 = load i32, i32* @x.5
  %160 = load i32, i32* @y.6
  %161 = add i32 %159, -759129244
  %162 = sub i32 %161, 1
  %163 = sub i32 %162, -759129244
  %164 = sub i32 %159, 1
  %165 = mul i32 %159, %163
  %166 = urem i32 %165, 2
  %167 = icmp eq i32 %166, 0
  %168 = icmp slt i32 %160, 10
  %169 = xor i1 %167, true
  %170 = xor i1 %168, true
  %171 = xor i1 false, true
  %172 = and i1 %169, false
  %173 = and i1 %167, %171
  %174 = and i1 %170, false
  %175 = and i1 %168, %171
  %176 = or i1 %172, %173
  %177 = or i1 %174, %175
  %178 = xor i1 %176, %177
  %179 = or i1 %169, %170
  %180 = xor i1 %179, true
  %181 = or i1 false, %171
  %182 = and i1 %180, %181
  %183 = or i1 %178, %182
  %184 = or i1 %167, %168
  %185 = select i1 %183, i32 -1826854701, i32 -67934009
  store i32 %185, i32* %switchVar
  br label %loopEnd

originalBBpart232:                                ; preds = %loopEntry
  store i32 1665311780, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %kth, metadata !198, metadata !DIExpression()), !dbg !199
  %186 = load i32*, i32** %arr, align 8, !dbg !200
  %187 = load i32, i32* %n, align 4, !dbg !201
  %188 = add i32 %187, 249292883
  %189 = sub i32 %188, 1
  %190 = sub i32 %189, 249292883
  %sub14 = sub nsw i32 %187, 1, !dbg !202
  %191 = load i32, i32* %k, align 4, !dbg !203
  %192 = sub i32 %191, -382472537
  %193 = sub i32 %192, 1
  %194 = add i32 %193, -382472537
  %sub15 = sub nsw i32 %191, 1, !dbg !204
  %call16 = call i32 @quickselect(i32* %186, i32 0, i32 %190, i32 %194), !dbg !205
  store i32 %call16, i32* %kth, align 4, !dbg !199
  %195 = load i32, i32* %kth, align 4, !dbg !206
  store i32 %195, i32* @result, align 4, !dbg !207
  %196 = load i32*, i32** %arr, align 8, !dbg !208
  %197 = bitcast i32* %196 to i8*, !dbg !208
  call void @free(i8* %197), !dbg !209
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !210
  store i32 0, i32* %retval, align 4, !dbg !211
  store i32 958980738, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %198 = load i32, i32* %retval, align 4, !dbg !212
  ret i32 %198, !dbg !212

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !154
  store i32 -226913224, i32* %switchVar
  br label %loopEnd

originalBB18alteredBB:                            ; preds = %loopEntry
  %199 = load i32, i32* %k, align 4, !dbg !167
  %200 = load i32, i32* %n, align 4, !dbg !168
  %cmp2alteredBB = icmp sgt i32 %199, %200, !dbg !169
  store i32 -506421947, i32* %switchVar
  br label %loopEnd

originalBB22alteredBB:                            ; preds = %loopEntry
  %201 = load i32, i32* %i, align 4, !dbg !185
  %202 = load i32, i32* %n, align 4, !dbg !187
  %cmp8alteredBB = icmp slt i32 %201, %202, !dbg !188
  store i32 257936089, i32* %switchVar
  br label %loopEnd

originalBB26alteredBB:                            ; preds = %loopEntry
  %203 = load i32, i32* %i, align 4, !dbg !197
  %204 = add i32 %203, 1870870420
  %205 = sub i32 %204, 1
  %206 = sub i32 %205, 1870870420
  %_ = sub i32 %203, 1
  %gen = mul i32 %206, 1
  %207 = add i32 0, 47401425
  %208 = sub i32 %207, %203
  %209 = sub i32 %208, 47401425
  %_27 = sub i32 0, %203
  %210 = add i32 %209, -1473627456
  %211 = add i32 %210, 1
  %212 = sub i32 %211, -1473627456
  %gen28 = add i32 %209, 1
  %213 = sub i32 %203, -1948772716
  %214 = sub i32 %213, 1
  %215 = add i32 %214, -1948772716
  %_29 = sub i32 %203, 1
  %gen30 = mul i32 %215, 1
  %216 = sub i32 0, %203
  %217 = sub i32 0, 1
  %218 = add i32 %216, %217
  %219 = sub i32 0, %218
  %incalteredBB = add nsw i32 %203, 1, !dbg !197
  store i32 %219, i32* %i, align 4, !dbg !197
  store i32 983854594, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB26alteredBB, %originalBB22alteredBB, %originalBB18alteredBB, %originalBBalteredBB, %for.end, %originalBBpart232, %originalBB26, %for.inc, %for.body, %originalBBpart224, %originalBB22, %for.cond, %if.end7, %if.then6, %if.end4, %if.then3, %originalBBpart220, %originalBB18, %lor.lhs.false, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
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
!33 = !DILocalVariable(name: "a", arg: 1, scope: !34, file: !9, line: 24, type: !6)
!34 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !35, retainedNodes: !4)
!35 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !36, splitDebugInlining: false, nameTableKind: None)
!36 = !{!37}
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "result", scope: !35, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!39 = !DILocalVariable(name: "b", arg: 2, scope: !34, file: !9, line: 24, type: !6)
!40 = !DILocalVariable(name: "tmp", scope: !34, file: !9, line: 25, type: !7)
!41 = distinct !DISubprogram(name: "partition", scope: !9, file: !9, line: 30, type: !42, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!42 = !DISubroutineType(types: !43)
!43 = !{!7, !6, !7, !7}
!44 = !DILocalVariable(name: "arr", arg: 1, scope: !41, file: !9, line: 30, type: !6)
!45 = !DILocation(line: 30, column: 19, scope: !41)
!46 = !DILocalVariable(name: "low", arg: 2, scope: !41, file: !9, line: 30, type: !7)
!47 = !DILocation(line: 30, column: 30, scope: !41)
!48 = !DILocalVariable(name: "high", arg: 3, scope: !41, file: !9, line: 30, type: !7)
!49 = !DILocation(line: 30, column: 39, scope: !41)
!50 = !DILocalVariable(name: "pivot", scope: !41, file: !9, line: 31, type: !7)
!51 = !DILocation(line: 31, column: 9, scope: !41)
!52 = !DILocation(line: 31, column: 17, scope: !41)
!53 = !DILocation(line: 31, column: 21, scope: !41)
!54 = !DILocalVariable(name: "i", scope: !41, file: !9, line: 32, type: !7)
!55 = !DILocation(line: 32, column: 9, scope: !41)
!56 = !DILocation(line: 32, column: 13, scope: !41)
!57 = !DILocation(line: 32, column: 17, scope: !41)
!58 = !DILocalVariable(name: "j", scope: !59, file: !9, line: 33, type: !7)
!59 = distinct !DILexicalBlock(scope: !41, file: !9, line: 33, column: 5)
!60 = !DILocation(line: 33, column: 14, scope: !59)
!61 = !DILocation(line: 33, column: 18, scope: !59)
!62 = !DILocation(line: 33, column: 23, scope: !63)
!63 = distinct !DILexicalBlock(scope: !59, file: !9, line: 33, column: 5)
!64 = !DILocation(line: 33, column: 27, scope: !63)
!65 = !DILocation(line: 33, column: 25, scope: !63)
!66 = !DILocation(line: 34, column: 13, scope: !67)
!67 = distinct !DILexicalBlock(scope: !68, file: !9, line: 34, column: 13)
!68 = distinct !DILexicalBlock(scope: !63, file: !9, line: 33, column: 38)
!69 = !DILocation(line: 34, column: 17, scope: !67)
!70 = !DILocation(line: 34, column: 23, scope: !67)
!71 = !DILocation(line: 34, column: 20, scope: !67)
!72 = !DILocation(line: 35, column: 14, scope: !73)
!73 = distinct !DILexicalBlock(scope: !67, file: !9, line: 34, column: 30)
!74 = !DILocation(line: 36, column: 19, scope: !73)
!75 = !DILocation(line: 36, column: 23, scope: !73)
!76 = !DILocation(line: 36, column: 28, scope: !73)
!77 = !DILocation(line: 36, column: 32, scope: !73)
!78 = !DILocation(line: 36, column: 13, scope: !73)
!79 = !DILocation(line: 33, column: 33, scope: !63)
!80 = !DILocation(line: 39, column: 11, scope: !41)
!81 = !DILocation(line: 39, column: 15, scope: !41)
!82 = !DILocation(line: 39, column: 17, scope: !41)
!83 = !DILocation(line: 39, column: 24, scope: !41)
!84 = !DILocation(line: 39, column: 28, scope: !41)
!85 = !DILocation(line: 39, column: 5, scope: !41)
!86 = !DILocation(line: 40, column: 12, scope: !41)
!87 = !DILocation(line: 40, column: 14, scope: !41)
!88 = !DILocation(line: 40, column: 5, scope: !41)
!89 = distinct !DISubprogram(name: "quickselect", scope: !9, file: !9, line: 43, type: !90, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!90 = !DISubroutineType(types: !91)
!91 = !{!7, !6, !7, !7, !7}
!92 = !DILocalVariable(name: "arr", arg: 1, scope: !89, file: !9, line: 43, type: !6)
!93 = !DILocation(line: 43, column: 21, scope: !89)
!94 = !DILocalVariable(name: "low", arg: 2, scope: !89, file: !9, line: 43, type: !7)
!95 = !DILocation(line: 43, column: 32, scope: !89)
!96 = !DILocalVariable(name: "high", arg: 3, scope: !89, file: !9, line: 43, type: !7)
!97 = !DILocation(line: 43, column: 41, scope: !89)
!98 = !DILocalVariable(name: "k", arg: 4, scope: !89, file: !9, line: 43, type: !7)
!99 = !DILocation(line: 43, column: 51, scope: !89)
!100 = !DILocation(line: 44, column: 9, scope: !101)
!101 = distinct !DILexicalBlock(scope: !89, file: !9, line: 44, column: 9)
!102 = !DILocation(line: 44, column: 16, scope: !101)
!103 = !DILocation(line: 44, column: 13, scope: !101)
!104 = !DILocalVariable(name: "pi", scope: !105, file: !9, line: 45, type: !7)
!105 = distinct !DILexicalBlock(scope: !101, file: !9, line: 44, column: 22)
!106 = !DILocation(line: 45, column: 13, scope: !105)
!107 = !DILocation(line: 45, column: 28, scope: !105)
!108 = !DILocation(line: 45, column: 33, scope: !105)
!109 = !DILocation(line: 45, column: 38, scope: !105)
!110 = !DILocation(line: 45, column: 18, scope: !105)
!111 = !DILocation(line: 46, column: 13, scope: !112)
!112 = distinct !DILexicalBlock(scope: !105, file: !9, line: 46, column: 13)
!113 = !DILocation(line: 46, column: 19, scope: !112)
!114 = !DILocation(line: 46, column: 16, scope: !112)
!115 = !DILocation(line: 47, column: 20, scope: !116)
!116 = distinct !DILexicalBlock(scope: !112, file: !9, line: 46, column: 22)
!117 = !DILocation(line: 47, column: 24, scope: !116)
!118 = !DILocation(line: 47, column: 13, scope: !116)
!119 = !DILocation(line: 48, column: 20, scope: !120)
!120 = distinct !DILexicalBlock(scope: !112, file: !9, line: 48, column: 20)
!121 = !DILocation(line: 48, column: 25, scope: !120)
!122 = !DILocation(line: 48, column: 23, scope: !120)
!123 = !DILocation(line: 49, column: 32, scope: !124)
!124 = distinct !DILexicalBlock(scope: !120, file: !9, line: 48, column: 28)
!125 = !DILocation(line: 49, column: 37, scope: !124)
!126 = !DILocation(line: 49, column: 42, scope: !124)
!127 = !DILocation(line: 49, column: 45, scope: !124)
!128 = !DILocation(line: 49, column: 50, scope: !124)
!129 = !DILocation(line: 49, column: 20, scope: !124)
!130 = !DILocation(line: 49, column: 13, scope: !124)
!131 = !DILocation(line: 51, column: 32, scope: !132)
!132 = distinct !DILexicalBlock(scope: !120, file: !9, line: 50, column: 16)
!133 = !DILocation(line: 51, column: 37, scope: !132)
!134 = !DILocation(line: 51, column: 40, scope: !132)
!135 = !DILocation(line: 51, column: 45, scope: !132)
!136 = !DILocation(line: 51, column: 51, scope: !132)
!137 = !DILocation(line: 51, column: 20, scope: !132)
!138 = !DILocation(line: 51, column: 13, scope: !132)
!139 = !DILocation(line: 54, column: 5, scope: !89)
!140 = !DILocation(line: 55, column: 1, scope: !89)
!141 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 57, type: !142, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!142 = !DISubroutineType(types: !143)
!143 = !{!7, !7, !144}
!144 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !145, size: 64)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !146, size: 64)
!146 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!147 = !DILocalVariable(name: "argc", arg: 1, scope: !141, file: !9, line: 57, type: !7)
!148 = !DILocation(line: 57, column: 14, scope: !141)
!149 = !DILocalVariable(name: "argv", arg: 2, scope: !141, file: !9, line: 57, type: !144)
!150 = !DILocation(line: 57, column: 26, scope: !141)
!151 = !DILocation(line: 58, column: 9, scope: !152)
!152 = distinct !DILexicalBlock(scope: !141, file: !9, line: 58, column: 9)
!153 = !DILocation(line: 58, column: 14, scope: !152)
!154 = !DILocation(line: 59, column: 9, scope: !155)
!155 = distinct !DILexicalBlock(scope: !152, file: !9, line: 58, column: 20)
!156 = !DILocalVariable(name: "k", scope: !141, file: !9, line: 62, type: !7)
!157 = !DILocation(line: 62, column: 9, scope: !141)
!158 = !DILocation(line: 62, column: 18, scope: !141)
!159 = !DILocation(line: 62, column: 13, scope: !141)
!160 = !DILocalVariable(name: "n", scope: !141, file: !9, line: 63, type: !7)
!161 = !DILocation(line: 63, column: 9, scope: !141)
!162 = !DILocation(line: 63, column: 13, scope: !141)
!163 = !DILocation(line: 63, column: 18, scope: !141)
!164 = !DILocation(line: 65, column: 9, scope: !165)
!165 = distinct !DILexicalBlock(scope: !141, file: !9, line: 65, column: 9)
!166 = !DILocation(line: 65, column: 11, scope: !165)
!167 = !DILocation(line: 65, column: 18, scope: !165)
!168 = !DILocation(line: 65, column: 22, scope: !165)
!169 = !DILocation(line: 65, column: 20, scope: !165)
!170 = !DILocation(line: 66, column: 9, scope: !171)
!171 = distinct !DILexicalBlock(scope: !165, file: !9, line: 65, column: 25)
!172 = !DILocalVariable(name: "arr", scope: !141, file: !9, line: 69, type: !6)
!173 = !DILocation(line: 69, column: 10, scope: !141)
!174 = !DILocation(line: 69, column: 30, scope: !141)
!175 = !DILocation(line: 69, column: 32, scope: !141)
!176 = !DILocation(line: 69, column: 23, scope: !141)
!177 = !DILocation(line: 69, column: 16, scope: !141)
!178 = !DILocation(line: 70, column: 10, scope: !179)
!179 = distinct !DILexicalBlock(scope: !141, file: !9, line: 70, column: 9)
!180 = !DILocation(line: 71, column: 9, scope: !181)
!181 = distinct !DILexicalBlock(scope: !179, file: !9, line: 70, column: 15)
!182 = !DILocalVariable(name: "i", scope: !183, file: !9, line: 74, type: !7)
!183 = distinct !DILexicalBlock(scope: !141, file: !9, line: 74, column: 5)
!184 = !DILocation(line: 74, column: 14, scope: !183)
!185 = !DILocation(line: 74, column: 21, scope: !186)
!186 = distinct !DILexicalBlock(scope: !183, file: !9, line: 74, column: 5)
!187 = !DILocation(line: 74, column: 25, scope: !186)
!188 = !DILocation(line: 74, column: 23, scope: !186)
!189 = !DILocation(line: 75, column: 23, scope: !190)
!190 = distinct !DILexicalBlock(scope: !186, file: !9, line: 74, column: 33)
!191 = !DILocation(line: 75, column: 28, scope: !190)
!192 = !DILocation(line: 75, column: 30, scope: !190)
!193 = !DILocation(line: 75, column: 18, scope: !190)
!194 = !DILocation(line: 75, column: 9, scope: !190)
!195 = !DILocation(line: 75, column: 13, scope: !190)
!196 = !DILocation(line: 75, column: 16, scope: !190)
!197 = !DILocation(line: 74, column: 28, scope: !186)
!198 = !DILocalVariable(name: "kth", scope: !141, file: !9, line: 78, type: !7)
!199 = !DILocation(line: 78, column: 9, scope: !141)
!200 = !DILocation(line: 78, column: 27, scope: !141)
!201 = !DILocation(line: 78, column: 35, scope: !141)
!202 = !DILocation(line: 78, column: 37, scope: !141)
!203 = !DILocation(line: 78, column: 42, scope: !141)
!204 = !DILocation(line: 78, column: 44, scope: !141)
!205 = !DILocation(line: 78, column: 15, scope: !141)
!206 = !DILocation(line: 80, column: 14, scope: !141)
!207 = !DILocation(line: 80, column: 12, scope: !141)
!208 = !DILocation(line: 82, column: 10, scope: !141)
!209 = !DILocation(line: 82, column: 5, scope: !141)
!210 = !DILocation(line: 84, column: 5, scope: !141)
!211 = !DILocation(line: 85, column: 5, scope: !141)
!212 = !DILocation(line: 86, column: 1, scope: !141)

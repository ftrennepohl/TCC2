; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c"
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
define dso_local i32 @is_perfect_square(i64 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i64
  %retval = alloca i32, align 4
  %n.addr = alloca i64, align 8
  %i = alloca i64, align 8
  store i64 %n, i64* %n.addr, align 8
  call void @llvm.dbg.declare(metadata i64* %n.addr, metadata !16, metadata !DIExpression()), !dbg !17
  %0 = load i64, i64* %n.addr, align 8, !dbg !18
  store i64 %0, i64* %.reg2mem
  %switchVar = alloca i32
  store i32 1869628361, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar6 = load i32, i32* %switchVar
  switch i32 %switchVar6, label %switchDefault [
    i32 1869628361, label %first
    i32 -160723637, label %if.then
    i32 1068146663, label %if.end
    i32 -330647998, label %originalBB
    i32 1758317250, label %originalBBpart2
    i32 1881555393, label %while.cond
    i32 2010105933, label %while.body
    i32 -764475807, label %if.then4
    i32 751440371, label %if.end5
    i32 811798665, label %while.end
    i32 1513016496, label %return
    i32 -1984446398, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i64, i64* %.reg2mem
  %cmp = icmp slt i64 %.reload, 0, !dbg !20
  %1 = select i1 %cmp, i32 -160723637, i32 1068146663
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !21
  store i32 1513016496, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i64* %i, metadata !23, metadata !DIExpression()), !dbg !24
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, -1378739878
  %5 = sub i32 %4, 1
  %6 = add i32 %5, -1378739878
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 -330647998, i32 -1984446398
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i64 0, i64* %i, align 8, !dbg !24
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 0, 1
  %20 = add i32 %17, %19
  %21 = sub i32 %17, 1
  %22 = mul i32 %17, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %18, 10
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
  %42 = select i1 %40, i32 1758317250, i32 -1984446398
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1881555393, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %43 = load i64, i64* %i, align 8, !dbg !25
  %44 = load i64, i64* %i, align 8, !dbg !26
  %mul = mul nsw i64 %43, %44, !dbg !27
  %45 = load i64, i64* %n.addr, align 8, !dbg !28
  %cmp1 = icmp sle i64 %mul, %45, !dbg !29
  %46 = select i1 %cmp1, i32 2010105933, i32 811798665
  store i32 %46, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %47 = load i64, i64* %i, align 8, !dbg !30
  %48 = load i64, i64* %i, align 8, !dbg !33
  %mul2 = mul nsw i64 %47, %48, !dbg !34
  %49 = load i64, i64* %n.addr, align 8, !dbg !35
  %cmp3 = icmp eq i64 %mul2, %49, !dbg !36
  %50 = select i1 %cmp3, i32 -764475807, i32 751440371
  store i32 %50, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !37
  store i32 1513016496, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  %51 = load i64, i64* %i, align 8, !dbg !39
  %52 = sub i64 0, %51
  %53 = sub i64 0, 1
  %54 = add i64 %52, %53
  %55 = sub i64 0, %54
  %inc = add nsw i64 %51, 1, !dbg !39
  store i64 %55, i64* %i, align 8, !dbg !39
  store i32 1881555393, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !40
  store i32 1513016496, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %56 = load i32, i32* %retval, align 4, !dbg !41
  ret i32 %56, !dbg !41

originalBBalteredBB:                              ; preds = %loopEntry
  store i64 0, i64* %i, align 8, !dbg !24
  store i32 -330647998, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %while.end, %if.end5, %if.then4, %while.body, %while.cond, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_triangular(i32 %x) #0 !dbg !42 {
entry:
  %cmp.reg2mem = alloca i1
  %val.reg2mem = alloca i64*
  %x.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem7 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = sub i32 0, 1
  %3 = add i32 %0, %2
  %4 = sub i32 %0, 1
  %5 = mul i32 %0, %3
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  store i1 %7, i1* %.reg2mem
  %8 = icmp slt i32 %1, 10
  store i1 %8, i1* %.reg2mem7
  %switchVar = alloca i32
  store i32 913950759, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar6 = load i32, i32* %switchVar
  switch i32 %switchVar6, label %switchDefault [
    i32 913950759, label %first
    i32 -68262595, label %originalBB
    i32 -1593097608, label %originalBBpart2
    i32 470812660, label %if.then
    i32 181601499, label %originalBB1
    i32 1405496573, label %originalBBpart24
    i32 1774872528, label %if.end
    i32 -847397459, label %return
    i32 -555051848, label %originalBBalteredBB
    i32 1151915245, label %originalBB1alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload8 = load volatile i1, i1* %.reg2mem7
  %9 = xor i1 %.reload, true
  %10 = xor i1 %.reload8, true
  %11 = xor i1 true, true
  %12 = and i1 %9, true
  %13 = and i1 %.reload, %11
  %14 = and i1 %10, true
  %15 = and i1 %.reload8, %11
  %16 = or i1 %12, %13
  %17 = or i1 %14, %15
  %18 = xor i1 %16, %17
  %19 = or i1 %9, %10
  %20 = xor i1 %19, true
  %21 = or i1 true, %11
  %22 = and i1 %20, %21
  %23 = or i1 %18, %22
  %24 = or i1 %.reload, %.reload8
  %25 = select i1 %23, i32 -68262595, i32 -555051848
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %x.addr = alloca i32, align 4
  store i32* %x.addr, i32** %x.addr.reg2mem
  %val = alloca i64, align 8
  store i64* %val, i64** %val.reg2mem
  %x.addr.reload13 = load volatile i32*, i32** %x.addr.reg2mem
  store i32 %x, i32* %x.addr.reload13, align 4
  call void @llvm.dbg.declare(metadata i32* %x.addr, metadata !45, metadata !DIExpression()), !dbg !46
  %x.addr.reload12 = load volatile i32*, i32** %x.addr.reg2mem
  %26 = load i32, i32* %x.addr.reload12, align 4, !dbg !47
  %cmp = icmp slt i32 %26, 1, !dbg !49
  store i1 %cmp, i1* %cmp.reg2mem
  %27 = load i32, i32* @x.1
  %28 = load i32, i32* @y.2
  %29 = sub i32 %27, 113615659
  %30 = sub i32 %29, 1
  %31 = add i32 %30, 113615659
  %32 = sub i32 %27, 1
  %33 = mul i32 %27, %31
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %28, 10
  %37 = and i1 %35, %36
  %38 = xor i1 %35, %36
  %39 = or i1 %37, %38
  %40 = or i1 %35, %36
  %41 = select i1 %39, i32 -1593097608, i32 -555051848
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %42 = select i1 %cmp.reload, i32 470812660, i32 1774872528
  store i32 %42, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %43 = load i32, i32* @x.1
  %44 = load i32, i32* @y.2
  %45 = sub i32 0, 1
  %46 = add i32 %43, %45
  %47 = sub i32 %43, 1
  %48 = mul i32 %43, %46
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %44, 10
  %52 = xor i1 %50, true
  %53 = xor i1 %51, true
  %54 = xor i1 true, true
  %55 = and i1 %52, true
  %56 = and i1 %50, %54
  %57 = and i1 %53, true
  %58 = and i1 %51, %54
  %59 = or i1 %55, %56
  %60 = or i1 %57, %58
  %61 = xor i1 %59, %60
  %62 = or i1 %52, %53
  %63 = xor i1 %62, true
  %64 = or i1 true, %54
  %65 = and i1 %63, %64
  %66 = or i1 %61, %65
  %67 = or i1 %50, %51
  %68 = select i1 %66, i32 181601499, i32 1151915245
  store i32 %68, i32* %switchVar
  br label %loopEnd

originalBB1:                                      ; preds = %loopEntry
  %retval.reload11 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload11, align 4, !dbg !50
  %69 = load i32, i32* @x.1
  %70 = load i32, i32* @y.2
  %71 = sub i32 0, 1
  %72 = add i32 %69, %71
  %73 = sub i32 %69, 1
  %74 = mul i32 %69, %72
  %75 = urem i32 %74, 2
  %76 = icmp eq i32 %75, 0
  %77 = icmp slt i32 %70, 10
  %78 = and i1 %76, %77
  %79 = xor i1 %76, %77
  %80 = or i1 %78, %79
  %81 = or i1 %76, %77
  %82 = select i1 %80, i32 1405496573, i32 1151915245
  store i32 %82, i32* %switchVar
  br label %loopEnd

originalBBpart24:                                 ; preds = %loopEntry
  store i32 -847397459, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i64* %val, metadata !52, metadata !DIExpression()), !dbg !53
  %x.addr.reload = load volatile i32*, i32** %x.addr.reg2mem
  %83 = load i32, i32* %x.addr.reload, align 4, !dbg !54
  %conv = sext i32 %83 to i64, !dbg !54
  %mul = mul nsw i64 8, %conv, !dbg !55
  %84 = sub i64 0, %mul
  %85 = sub i64 0, 1
  %86 = add i64 %84, %85
  %87 = sub i64 0, %86
  %add = add nsw i64 %mul, 1, !dbg !56
  %val.reload14 = load volatile i64*, i64** %val.reg2mem
  store i64 %87, i64* %val.reload14, align 8, !dbg !53
  %val.reload = load volatile i64*, i64** %val.reg2mem
  %88 = load i64, i64* %val.reload, align 8, !dbg !57
  %call = call i32 @is_perfect_square(i64 %88), !dbg !58
  %retval.reload10 = load volatile i32*, i32** %retval.reg2mem
  store i32 %call, i32* %retval.reload10, align 4, !dbg !59
  store i32 -847397459, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload9 = load volatile i32*, i32** %retval.reg2mem
  %89 = load i32, i32* %retval.reload9, align 4, !dbg !60
  ret i32 %89, !dbg !60

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %x.addralteredBB = alloca i32, align 4
  %valalteredBB = alloca i64, align 8
  store i32 %x, i32* %x.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %x.addralteredBB, metadata !61, metadata !DIExpression()), !dbg !46
  %90 = load i32, i32* %x.addralteredBB, align 4, !dbg !47
  %cmpalteredBB = icmp slt i32 %90, 1, !dbg !49
  store i32 -68262595, i32* %switchVar
  br label %loopEnd

originalBB1alteredBB:                             ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload, align 4, !dbg !50
  store i32 181601499, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB1alteredBB, %originalBBalteredBB, %if.end, %originalBBpart24, %originalBB1, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !67 {
entry:
  %.reg2mem35 = alloca i32
  %tobool.reg2mem = alloca i1
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %triangular_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !73, metadata !DIExpression()), !dbg !74
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !75, metadata !DIExpression()), !dbg !76
  %0 = load i32, i32* %argc.addr, align 4, !dbg !77
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 26228894, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar34 = load i32, i32* %switchVar
  switch i32 %switchVar34, label %switchDefault [
    i32 26228894, label %first
    i32 1279364215, label %if.then
    i32 -888052655, label %originalBB
    i32 -1553754236, label %originalBBpart2
    i32 1411706612, label %if.end
    i32 235068486, label %for.cond
    i32 -112246967, label %originalBB7
    i32 -261272938, label %originalBBpart29
    i32 1058366014, label %for.body
    i32 90362800, label %originalBB11
    i32 -1949766063, label %originalBBpart213
    i32 -273600402, label %if.then3
    i32 -1171457282, label %if.end4
    i32 1316363038, label %for.inc
    i32 -1005453629, label %originalBB15
    i32 1580206871, label %originalBBpart228
    i32 -2009150724, label %for.end
    i32 -542487578, label %return
    i32 -1432950237, label %originalBB30
    i32 -381741957, label %originalBBpart232
    i32 -1464730328, label %originalBBalteredBB
    i32 647383441, label %originalBB7alteredBB
    i32 58797077, label %originalBB11alteredBB
    i32 1178067337, label %originalBB15alteredBB
    i32 825089595, label %originalBB30alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !79
  %1 = select i1 %cmp, i32 1279364215, i32 1411706612
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x.3
  %3 = load i32, i32* @y.4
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
  %15 = select i1 %13, i32 -888052655, i32 -1464730328
  store i32 %15, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !80
  %16 = load i32, i32* @x.3
  %17 = load i32, i32* @y.4
  %18 = sub i32 %16, 1774693719
  %19 = sub i32 %18, 1
  %20 = add i32 %19, 1774693719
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
  %42 = select i1 %40, i32 -1553754236, i32 -1464730328
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -542487578, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %triangular_count, metadata !82, metadata !DIExpression()), !dbg !83
  store i32 0, i32* %triangular_count, align 4, !dbg !83
  call void @llvm.dbg.declare(metadata i32* %i, metadata !84, metadata !DIExpression()), !dbg !86
  store i32 1, i32* %i, align 4, !dbg !86
  store i32 235068486, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %43 = load i32, i32* @x.3
  %44 = load i32, i32* @y.4
  %45 = sub i32 0, 1
  %46 = add i32 %43, %45
  %47 = sub i32 %43, 1
  %48 = mul i32 %43, %46
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %44, 10
  %52 = xor i1 %50, true
  %53 = xor i1 %51, true
  %54 = xor i1 false, true
  %55 = and i1 %52, false
  %56 = and i1 %50, %54
  %57 = and i1 %53, false
  %58 = and i1 %51, %54
  %59 = or i1 %55, %56
  %60 = or i1 %57, %58
  %61 = xor i1 %59, %60
  %62 = or i1 %52, %53
  %63 = xor i1 %62, true
  %64 = or i1 false, %54
  %65 = and i1 %63, %64
  %66 = or i1 %61, %65
  %67 = or i1 %50, %51
  %68 = select i1 %66, i32 -112246967, i32 647383441
  store i32 %68, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %69 = load i32, i32* %i, align 4, !dbg !87
  %70 = load i32, i32* %argc.addr, align 4, !dbg !89
  %cmp1 = icmp slt i32 %69, %70, !dbg !90
  store i1 %cmp1, i1* %cmp1.reg2mem
  %71 = load i32, i32* @x.3
  %72 = load i32, i32* @y.4
  %73 = add i32 %71, 41202496
  %74 = sub i32 %73, 1
  %75 = sub i32 %74, 41202496
  %76 = sub i32 %71, 1
  %77 = mul i32 %71, %75
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %72, 10
  %81 = and i1 %79, %80
  %82 = xor i1 %79, %80
  %83 = or i1 %81, %82
  %84 = or i1 %79, %80
  %85 = select i1 %83, i32 -261272938, i32 647383441
  store i32 %85, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %86 = select i1 %cmp1.reload, i32 1058366014, i32 -2009150724
  store i32 %86, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !91, metadata !DIExpression()), !dbg !93
  %87 = load i32, i32* @x.3
  %88 = load i32, i32* @y.4
  %89 = sub i32 %87, -1815698858
  %90 = sub i32 %89, 1
  %91 = add i32 %90, -1815698858
  %92 = sub i32 %87, 1
  %93 = mul i32 %87, %91
  %94 = urem i32 %93, 2
  %95 = icmp eq i32 %94, 0
  %96 = icmp slt i32 %88, 10
  %97 = and i1 %95, %96
  %98 = xor i1 %95, %96
  %99 = or i1 %97, %98
  %100 = or i1 %95, %96
  %101 = select i1 %99, i32 90362800, i32 58797077
  store i32 %101, i32* %switchVar
  br label %loopEnd

originalBB11:                                     ; preds = %loopEntry
  %102 = load i8**, i8*** %argv.addr, align 8, !dbg !94
  %103 = load i32, i32* %i, align 4, !dbg !95
  %idxprom = sext i32 %103 to i64, !dbg !94
  %arrayidx = getelementptr inbounds i8*, i8** %102, i64 %idxprom, !dbg !94
  %104 = load i8*, i8** %arrayidx, align 8, !dbg !94
  %call = call i32 @atoi(i8* %104), !dbg !96
  store i32 %call, i32* %value, align 4, !dbg !93
  %105 = load i32, i32* %value, align 4, !dbg !97
  %call2 = call i32 @is_triangular(i32 %105), !dbg !99
  %tobool = icmp ne i32 %call2, 0, !dbg !99
  store i1 %tobool, i1* %tobool.reg2mem
  %106 = load i32, i32* @x.3
  %107 = load i32, i32* @y.4
  %108 = sub i32 %106, -1868878287
  %109 = sub i32 %108, 1
  %110 = add i32 %109, -1868878287
  %111 = sub i32 %106, 1
  %112 = mul i32 %106, %110
  %113 = urem i32 %112, 2
  %114 = icmp eq i32 %113, 0
  %115 = icmp slt i32 %107, 10
  %116 = and i1 %114, %115
  %117 = xor i1 %114, %115
  %118 = or i1 %116, %117
  %119 = or i1 %114, %115
  %120 = select i1 %118, i32 -1949766063, i32 58797077
  store i32 %120, i32* %switchVar
  br label %loopEnd

originalBBpart213:                                ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %121 = select i1 %tobool.reload, i32 -273600402, i32 -1171457282
  store i32 %121, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %122 = load i32, i32* %triangular_count, align 4, !dbg !100
  %123 = sub i32 %122, 449743751
  %124 = add i32 %123, 1
  %125 = add i32 %124, 449743751
  %inc = add nsw i32 %122, 1, !dbg !100
  store i32 %125, i32* %triangular_count, align 4, !dbg !100
  store i32 -1171457282, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 1316363038, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %126 = load i32, i32* @x.3
  %127 = load i32, i32* @y.4
  %128 = sub i32 %126, 1318490885
  %129 = sub i32 %128, 1
  %130 = add i32 %129, 1318490885
  %131 = sub i32 %126, 1
  %132 = mul i32 %126, %130
  %133 = urem i32 %132, 2
  %134 = icmp eq i32 %133, 0
  %135 = icmp slt i32 %127, 10
  %136 = and i1 %134, %135
  %137 = xor i1 %134, %135
  %138 = or i1 %136, %137
  %139 = or i1 %134, %135
  %140 = select i1 %138, i32 -1005453629, i32 1178067337
  store i32 %140, i32* %switchVar
  br label %loopEnd

originalBB15:                                     ; preds = %loopEntry
  %141 = load i32, i32* %i, align 4, !dbg !102
  %142 = sub i32 0, 1
  %143 = sub i32 %141, %142
  %inc5 = add nsw i32 %141, 1, !dbg !102
  store i32 %143, i32* %i, align 4, !dbg !102
  %144 = load i32, i32* @x.3
  %145 = load i32, i32* @y.4
  %146 = sub i32 %144, -799676944
  %147 = sub i32 %146, 1
  %148 = add i32 %147, -799676944
  %149 = sub i32 %144, 1
  %150 = mul i32 %144, %148
  %151 = urem i32 %150, 2
  %152 = icmp eq i32 %151, 0
  %153 = icmp slt i32 %145, 10
  %154 = and i1 %152, %153
  %155 = xor i1 %152, %153
  %156 = or i1 %154, %155
  %157 = or i1 %152, %153
  %158 = select i1 %156, i32 1580206871, i32 1178067337
  store i32 %158, i32* %switchVar
  br label %loopEnd

originalBBpart228:                                ; preds = %loopEntry
  store i32 235068486, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %159 = load i32, i32* %triangular_count, align 4, !dbg !103
  store i32 %159, i32* @result, align 4, !dbg !104
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !105
  store i32 0, i32* %retval, align 4, !dbg !106
  store i32 -542487578, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %160 = load i32, i32* @x.3
  %161 = load i32, i32* @y.4
  %162 = sub i32 0, 1
  %163 = add i32 %160, %162
  %164 = sub i32 %160, 1
  %165 = mul i32 %160, %163
  %166 = urem i32 %165, 2
  %167 = icmp eq i32 %166, 0
  %168 = icmp slt i32 %161, 10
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
  %185 = select i1 %183, i32 -1432950237, i32 825089595
  store i32 %185, i32* %switchVar
  br label %loopEnd

originalBB30:                                     ; preds = %loopEntry
  %186 = load i32, i32* %retval, align 4, !dbg !107
  store i32 %186, i32* %.reg2mem35
  %187 = load i32, i32* @x.3
  %188 = load i32, i32* @y.4
  %189 = sub i32 %187, -541938239
  %190 = sub i32 %189, 1
  %191 = add i32 %190, -541938239
  %192 = sub i32 %187, 1
  %193 = mul i32 %187, %191
  %194 = urem i32 %193, 2
  %195 = icmp eq i32 %194, 0
  %196 = icmp slt i32 %188, 10
  %197 = xor i1 %195, true
  %198 = xor i1 %196, true
  %199 = xor i1 true, true
  %200 = and i1 %197, true
  %201 = and i1 %195, %199
  %202 = and i1 %198, true
  %203 = and i1 %196, %199
  %204 = or i1 %200, %201
  %205 = or i1 %202, %203
  %206 = xor i1 %204, %205
  %207 = or i1 %197, %198
  %208 = xor i1 %207, true
  %209 = or i1 true, %199
  %210 = and i1 %208, %209
  %211 = or i1 %206, %210
  %212 = or i1 %195, %196
  %213 = select i1 %211, i32 -381741957, i32 825089595
  store i32 %213, i32* %switchVar
  br label %loopEnd

originalBBpart232:                                ; preds = %loopEntry
  %.reload36 = load volatile i32, i32* %.reg2mem35
  ret i32 %.reload36, !dbg !107

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !80
  store i32 -888052655, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %214 = load i32, i32* %i, align 4, !dbg !87
  %215 = load i32, i32* %argc.addr, align 4, !dbg !89
  %cmp1alteredBB = icmp slt i32 %214, %215, !dbg !90
  store i32 -112246967, i32* %switchVar
  br label %loopEnd

originalBB11alteredBB:                            ; preds = %loopEntry
  %216 = load i8**, i8*** %argv.addr, align 8, !dbg !94
  %217 = load i32, i32* %i, align 4, !dbg !95
  %idxpromalteredBB = sext i32 %217 to i64, !dbg !94
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %216, i64 %idxpromalteredBB, !dbg !94
  %218 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !94
  %callalteredBB = call i32 @atoi(i8* %218), !dbg !96
  store i32 %callalteredBB, i32* %value, align 4, !dbg !93
  %219 = load i32, i32* %value, align 4, !dbg !97
  %call2alteredBB = call i32 @is_triangular(i32 %219), !dbg !99
  %toboolalteredBB = icmp ne i32 %call2alteredBB, 0, !dbg !99
  store i32 90362800, i32* %switchVar
  br label %loopEnd

originalBB15alteredBB:                            ; preds = %loopEntry
  %220 = load i32, i32* %i, align 4, !dbg !102
  %221 = sub i32 %220, 137070360
  %222 = sub i32 %221, 1
  %223 = add i32 %222, 137070360
  %_ = sub i32 %220, 1
  %gen = mul i32 %223, 1
  %224 = add i32 %220, -132401465
  %225 = sub i32 %224, 1
  %226 = sub i32 %225, -132401465
  %_16 = sub i32 %220, 1
  %gen17 = mul i32 %226, 1
  %227 = sub i32 0, %220
  %228 = add i32 0, %227
  %_18 = sub i32 0, %220
  %229 = sub i32 0, %228
  %230 = sub i32 0, 1
  %231 = add i32 %229, %230
  %232 = sub i32 0, %231
  %gen19 = add i32 %228, 1
  %233 = sub i32 0, 641393978
  %234 = sub i32 %233, %220
  %235 = add i32 %234, 641393978
  %_20 = sub i32 0, %220
  %236 = add i32 %235, -1566728802
  %237 = add i32 %236, 1
  %238 = sub i32 %237, -1566728802
  %gen21 = add i32 %235, 1
  %239 = sub i32 0, %220
  %240 = add i32 0, %239
  %_22 = sub i32 0, %220
  %241 = sub i32 %240, 462548922
  %242 = add i32 %241, 1
  %243 = add i32 %242, 462548922
  %gen23 = add i32 %240, 1
  %244 = sub i32 %220, -1355329620
  %245 = sub i32 %244, 1
  %246 = add i32 %245, -1355329620
  %_24 = sub i32 %220, 1
  %gen25 = mul i32 %246, 1
  %_26 = shl i32 %220, 1
  %247 = sub i32 0, 1
  %248 = sub i32 %220, %247
  %inc5alteredBB = add nsw i32 %220, 1, !dbg !102
  store i32 %248, i32* %i, align 4, !dbg !102
  store i32 -1005453629, i32* %switchVar
  br label %loopEnd

originalBB30alteredBB:                            ; preds = %loopEntry
  %249 = load i32, i32* %retval, align 4, !dbg !107
  store i32 -1432950237, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB30alteredBB, %originalBB15alteredBB, %originalBB11alteredBB, %originalBB7alteredBB, %originalBBalteredBB, %originalBB30, %return, %for.end, %originalBBpart228, %originalBB15, %for.inc, %if.end4, %if.then3, %originalBBpart213, %originalBB11, %for.body, %originalBBpart29, %originalBB7, %for.cond, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/triangular_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/triangular_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_perfect_square", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !15}
!15 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!16 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 25, type: !15)
!17 = !DILocation(line: 25, column: 33, scope: !12)
!18 = !DILocation(line: 26, column: 9, scope: !19)
!19 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!20 = !DILocation(line: 26, column: 11, scope: !19)
!21 = !DILocation(line: 27, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !19, file: !6, line: 26, column: 16)
!23 = !DILocalVariable(name: "i", scope: !12, file: !6, line: 29, type: !15)
!24 = !DILocation(line: 29, column: 15, scope: !12)
!25 = !DILocation(line: 30, column: 12, scope: !12)
!26 = !DILocation(line: 30, column: 16, scope: !12)
!27 = !DILocation(line: 30, column: 14, scope: !12)
!28 = !DILocation(line: 30, column: 21, scope: !12)
!29 = !DILocation(line: 30, column: 18, scope: !12)
!30 = !DILocation(line: 31, column: 13, scope: !31)
!31 = distinct !DILexicalBlock(scope: !32, file: !6, line: 31, column: 13)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 24)
!33 = !DILocation(line: 31, column: 17, scope: !31)
!34 = !DILocation(line: 31, column: 15, scope: !31)
!35 = !DILocation(line: 31, column: 22, scope: !31)
!36 = !DILocation(line: 31, column: 19, scope: !31)
!37 = !DILocation(line: 32, column: 13, scope: !38)
!38 = distinct !DILexicalBlock(scope: !31, file: !6, line: 31, column: 25)
!39 = !DILocation(line: 34, column: 10, scope: !32)
!40 = !DILocation(line: 36, column: 5, scope: !12)
!41 = !DILocation(line: 37, column: 1, scope: !12)
!42 = distinct !DISubprogram(name: "is_triangular", scope: !6, file: !6, line: 41, type: !43, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!43 = !DISubroutineType(types: !44)
!44 = !{!7, !7}
!45 = !DILocalVariable(name: "x", arg: 1, scope: !42, file: !6, line: 41, type: !7)
!46 = !DILocation(line: 41, column: 23, scope: !42)
!47 = !DILocation(line: 42, column: 9, scope: !48)
!48 = distinct !DILexicalBlock(scope: !42, file: !6, line: 42, column: 9)
!49 = !DILocation(line: 42, column: 11, scope: !48)
!50 = !DILocation(line: 43, column: 9, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !6, line: 42, column: 16)
!52 = !DILocalVariable(name: "val", scope: !42, file: !6, line: 45, type: !15)
!53 = !DILocation(line: 45, column: 15, scope: !42)
!54 = !DILocation(line: 45, column: 27, scope: !42)
!55 = !DILocation(line: 45, column: 25, scope: !42)
!56 = !DILocation(line: 45, column: 29, scope: !42)
!57 = !DILocation(line: 46, column: 30, scope: !42)
!58 = !DILocation(line: 46, column: 12, scope: !42)
!59 = !DILocation(line: 46, column: 5, scope: !42)
!60 = !DILocation(line: 47, column: 1, scope: !42)
!61 = !DILocalVariable(name: "x", arg: 1, scope: !62, file: !6, line: 41, type: !7)
!62 = distinct !DISubprogram(name: "is_triangular", scope: !6, file: !6, line: 41, type: !43, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !63, retainedNodes: !4)
!63 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !64, splitDebugInlining: false, nameTableKind: None)
!64 = !{!65}
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(name: "result", scope: !63, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!67 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 49, type: !68, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!68 = !DISubroutineType(types: !69)
!69 = !{!7, !7, !70}
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 64)
!72 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!73 = !DILocalVariable(name: "argc", arg: 1, scope: !67, file: !6, line: 49, type: !7)
!74 = !DILocation(line: 49, column: 14, scope: !67)
!75 = !DILocalVariable(name: "argv", arg: 2, scope: !67, file: !6, line: 49, type: !70)
!76 = !DILocation(line: 49, column: 26, scope: !67)
!77 = !DILocation(line: 50, column: 9, scope: !78)
!78 = distinct !DILexicalBlock(scope: !67, file: !6, line: 50, column: 9)
!79 = !DILocation(line: 50, column: 14, scope: !78)
!80 = !DILocation(line: 51, column: 9, scope: !81)
!81 = distinct !DILexicalBlock(scope: !78, file: !6, line: 50, column: 20)
!82 = !DILocalVariable(name: "triangular_count", scope: !67, file: !6, line: 54, type: !7)
!83 = !DILocation(line: 54, column: 9, scope: !67)
!84 = !DILocalVariable(name: "i", scope: !85, file: !6, line: 56, type: !7)
!85 = distinct !DILexicalBlock(scope: !67, file: !6, line: 56, column: 5)
!86 = !DILocation(line: 56, column: 14, scope: !85)
!87 = !DILocation(line: 56, column: 21, scope: !88)
!88 = distinct !DILexicalBlock(scope: !85, file: !6, line: 56, column: 5)
!89 = !DILocation(line: 56, column: 25, scope: !88)
!90 = !DILocation(line: 56, column: 23, scope: !88)
!91 = !DILocalVariable(name: "value", scope: !92, file: !6, line: 57, type: !7)
!92 = distinct !DILexicalBlock(scope: !88, file: !6, line: 56, column: 36)
!93 = !DILocation(line: 57, column: 13, scope: !92)
!94 = !DILocation(line: 57, column: 26, scope: !92)
!95 = !DILocation(line: 57, column: 31, scope: !92)
!96 = !DILocation(line: 57, column: 21, scope: !92)
!97 = !DILocation(line: 58, column: 27, scope: !98)
!98 = distinct !DILexicalBlock(scope: !92, file: !6, line: 58, column: 13)
!99 = !DILocation(line: 58, column: 13, scope: !98)
!100 = !DILocation(line: 59, column: 29, scope: !101)
!101 = distinct !DILexicalBlock(scope: !98, file: !6, line: 58, column: 35)
!102 = !DILocation(line: 56, column: 31, scope: !88)
!103 = !DILocation(line: 63, column: 14, scope: !67)
!104 = !DILocation(line: 63, column: 12, scope: !67)
!105 = !DILocation(line: 65, column: 5, scope: !67)
!106 = !DILocation(line: 67, column: 5, scope: !67)
!107 = !DILocation(line: 68, column: 1, scope: !67)

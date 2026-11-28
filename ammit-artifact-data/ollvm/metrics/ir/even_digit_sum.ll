; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/even_digit_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/even_digit_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digit_sum_is_even(i32 %n) #0 !dbg !12 {
entry:
  %cmp.reg2mem = alloca i1
  %sum.reg2mem = alloca i32*
  %n.addr.reg2mem = alloca i32*
  %.reg2mem5 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = add i32 %0, -2054105685
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -2054105685
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem5
  %switchVar = alloca i32
  store i32 1185124120, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar4 = load i32, i32* %switchVar
  switch i32 %switchVar4, label %switchDefault [
    i32 1185124120, label %first
    i32 -1842763497, label %originalBB
    i32 194756915, label %originalBBpart2
    i32 -1598316886, label %if.then
    i32 195329280, label %if.end
    i32 1667433762, label %while.cond
    i32 648600301, label %while.body
    i32 -877208154, label %while.end
    i32 -531216012, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload6 = load volatile i1, i1* %.reg2mem5
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload6, true
  %12 = xor i1 false, true
  %13 = and i1 %10, false
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, false
  %16 = and i1 %.reload6, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 false, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload6
  %26 = select i1 %24, i32 -1842763497, i32 -531216012
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %n.addr = alloca i32, align 4
  store i32* %n.addr, i32** %n.addr.reg2mem
  %sum = alloca i32, align 4
  store i32* %sum, i32** %sum.reg2mem
  %n.addr.reload13 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %n, i32* %n.addr.reload13, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %n.addr.reload12 = load volatile i32*, i32** %n.addr.reg2mem
  %27 = load i32, i32* %n.addr.reload12, align 4, !dbg !17
  %cmp = icmp slt i32 %27, 0, !dbg !19
  store i1 %cmp, i1* %cmp.reg2mem
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 %28, 2068954551
  %31 = sub i32 %30, 1
  %32 = add i32 %31, 2068954551
  %33 = sub i32 %28, 1
  %34 = mul i32 %28, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %29, 10
  %38 = xor i1 %36, true
  %39 = xor i1 %37, true
  %40 = xor i1 false, true
  %41 = and i1 %38, false
  %42 = and i1 %36, %40
  %43 = and i1 %39, false
  %44 = and i1 %37, %40
  %45 = or i1 %41, %42
  %46 = or i1 %43, %44
  %47 = xor i1 %45, %46
  %48 = or i1 %38, %39
  %49 = xor i1 %48, true
  %50 = or i1 false, %40
  %51 = and i1 %49, %50
  %52 = or i1 %47, %51
  %53 = or i1 %36, %37
  %54 = select i1 %52, i32 194756915, i32 -531216012
  store i32 %54, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %55 = select i1 %cmp.reload, i32 -1598316886, i32 195329280
  store i32 %55, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %n.addr.reload11 = load volatile i32*, i32** %n.addr.reg2mem
  %56 = load i32, i32* %n.addr.reload11, align 4, !dbg !20
  %57 = sub i32 0, %56
  %58 = add i32 0, %57
  %sub = sub nsw i32 0, %56, !dbg !22
  %n.addr.reload10 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %58, i32* %n.addr.reload10, align 4, !dbg !23
  store i32 195329280, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !24, metadata !DIExpression()), !dbg !25
  %sum.reload16 = load volatile i32*, i32** %sum.reg2mem
  store i32 0, i32* %sum.reload16, align 4, !dbg !25
  store i32 1667433762, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %n.addr.reload9 = load volatile i32*, i32** %n.addr.reg2mem
  %59 = load i32, i32* %n.addr.reload9, align 4, !dbg !26
  %cmp1 = icmp sgt i32 %59, 0, !dbg !27
  %60 = select i1 %cmp1, i32 648600301, i32 -877208154
  store i32 %60, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %n.addr.reload8 = load volatile i32*, i32** %n.addr.reg2mem
  %61 = load i32, i32* %n.addr.reload8, align 4, !dbg !28
  %rem = srem i32 %61, 10, !dbg !30
  %sum.reload15 = load volatile i32*, i32** %sum.reg2mem
  %62 = load i32, i32* %sum.reload15, align 4, !dbg !31
  %63 = sub i32 0, %62
  %64 = sub i32 0, %rem
  %65 = add i32 %63, %64
  %66 = sub i32 0, %65
  %add = add nsw i32 %62, %rem, !dbg !31
  %sum.reload14 = load volatile i32*, i32** %sum.reg2mem
  store i32 %66, i32* %sum.reload14, align 4, !dbg !31
  %n.addr.reload7 = load volatile i32*, i32** %n.addr.reg2mem
  %67 = load i32, i32* %n.addr.reload7, align 4, !dbg !32
  %div = sdiv i32 %67, 10, !dbg !32
  %n.addr.reload = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %div, i32* %n.addr.reload, align 4, !dbg !32
  store i32 1667433762, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %sum.reload = load volatile i32*, i32** %sum.reg2mem
  %68 = load i32, i32* %sum.reload, align 4, !dbg !33
  %rem2 = srem i32 %68, 2, !dbg !34
  %cmp3 = icmp eq i32 %rem2, 0, !dbg !35
  %conv = zext i1 %cmp3 to i32, !dbg !35
  ret i32 %conv, !dbg !36

originalBBalteredBB:                              ; preds = %loopEntry
  %n.addralteredBB = alloca i32, align 4
  %sumalteredBB = alloca i32, align 4
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !37, metadata !DIExpression()), !dbg !16
  %69 = load i32, i32* %n.addralteredBB, align 4, !dbg !17
  %cmpalteredBB = icmp slt i32 %69, 0, !dbg !19
  store i32 -1842763497, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %while.body, %while.cond, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !43 {
entry:
  %cmp.reg2mem = alloca i1
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %count.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem12 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = sub i32 %0, -1282026883
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -1282026883
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem12
  %switchVar = alloca i32
  store i32 -253234067, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar11 = load i32, i32* %switchVar
  switch i32 %switchVar11, label %switchDefault [
    i32 -253234067, label %first
    i32 -1877701979, label %originalBB
    i32 969777598, label %originalBBpart2
    i32 -485738043, label %if.then
    i32 -1946800634, label %if.end
    i32 -549315996, label %for.cond
    i32 -297320010, label %for.body
    i32 169024770, label %if.then3
    i32 2007972816, label %if.end4
    i32 -1137563428, label %for.inc
    i32 -741408964, label %for.end
    i32 -1217667075, label %originalBB7
    i32 1689384067, label %originalBBpart29
    i32 -284814761, label %return
    i32 20271771, label %originalBBalteredBB
    i32 -1309947052, label %originalBB7alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload13 = load volatile i1, i1* %.reg2mem12
  %10 = and i1 %.reload, %.reload13
  %11 = xor i1 %.reload, %.reload13
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload13
  %14 = select i1 %12, i32 -1877701979, i32 20271771
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %count = alloca i32, align 4
  store i32* %count, i32** %count.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %retval.reload17 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload17, align 4
  %argc.addr.reload19 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload19, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !49, metadata !DIExpression()), !dbg !50
  %argv.addr.reload20 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload20, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !51, metadata !DIExpression()), !dbg !52
  %argc.addr.reload18 = load volatile i32*, i32** %argc.addr.reg2mem
  %15 = load i32, i32* %argc.addr.reload18, align 4, !dbg !53
  %cmp = icmp sle i32 %15, 1, !dbg !55
  store i1 %cmp, i1* %cmp.reg2mem
  %16 = load i32, i32* @x.1
  %17 = load i32, i32* @y.2
  %18 = sub i32 0, 1
  %19 = add i32 %16, %18
  %20 = sub i32 %16, 1
  %21 = mul i32 %16, %19
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %17, 10
  %25 = and i1 %23, %24
  %26 = xor i1 %23, %24
  %27 = or i1 %25, %26
  %28 = or i1 %23, %24
  %29 = select i1 %27, i32 969777598, i32 20271771
  store i32 %29, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %30 = select i1 %cmp.reload, i32 -485738043, i32 -1946800634
  store i32 %30, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload16 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload16, align 4, !dbg !56
  store i32 -284814761, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !58, metadata !DIExpression()), !dbg !59
  %count.reload24 = load volatile i32*, i32** %count.reg2mem
  store i32 0, i32* %count.reload24, align 4, !dbg !59
  call void @llvm.dbg.declare(metadata i32* %i, metadata !60, metadata !DIExpression()), !dbg !62
  %i.reload28 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload28, align 4, !dbg !62
  store i32 -549315996, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload27 = load volatile i32*, i32** %i.reg2mem
  %31 = load i32, i32* %i.reload27, align 4, !dbg !63
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %32 = load i32, i32* %argc.addr.reload, align 4, !dbg !65
  %cmp1 = icmp slt i32 %31, %32, !dbg !66
  %33 = select i1 %cmp1, i32 -297320010, i32 -741408964
  store i32 %33, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !67, metadata !DIExpression()), !dbg !69
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %34 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !70
  %i.reload26 = load volatile i32*, i32** %i.reg2mem
  %35 = load i32, i32* %i.reload26, align 4, !dbg !71
  %idxprom = sext i32 %35 to i64, !dbg !70
  %arrayidx = getelementptr inbounds i8*, i8** %34, i64 %idxprom, !dbg !70
  %36 = load i8*, i8** %arrayidx, align 8, !dbg !70
  %call = call i32 @atoi(i8* %36), !dbg !72
  %value.reload29 = load volatile i32*, i32** %value.reg2mem
  store i32 %call, i32* %value.reload29, align 4, !dbg !69
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %37 = load i32, i32* %value.reload, align 4, !dbg !73
  %call2 = call i32 @digit_sum_is_even(i32 %37), !dbg !75
  %tobool = icmp ne i32 %call2, 0, !dbg !75
  %38 = select i1 %tobool, i32 169024770, i32 2007972816
  store i32 %38, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %count.reload23 = load volatile i32*, i32** %count.reg2mem
  %39 = load i32, i32* %count.reload23, align 4, !dbg !76
  %40 = sub i32 %39, 998995384
  %41 = add i32 %40, 1
  %42 = add i32 %41, 998995384
  %inc = add nsw i32 %39, 1, !dbg !76
  %count.reload22 = load volatile i32*, i32** %count.reg2mem
  store i32 %42, i32* %count.reload22, align 4, !dbg !76
  store i32 2007972816, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -1137563428, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload25 = load volatile i32*, i32** %i.reg2mem
  %43 = load i32, i32* %i.reload25, align 4, !dbg !78
  %44 = sub i32 0, %43
  %45 = sub i32 0, 1
  %46 = add i32 %44, %45
  %47 = sub i32 0, %46
  %inc5 = add nsw i32 %43, 1, !dbg !78
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %47, i32* %i.reload, align 4, !dbg !78
  store i32 -549315996, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %48 = load i32, i32* @x.1
  %49 = load i32, i32* @y.2
  %50 = add i32 %48, -1879715898
  %51 = sub i32 %50, 1
  %52 = sub i32 %51, -1879715898
  %53 = sub i32 %48, 1
  %54 = mul i32 %48, %52
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %49, 10
  %58 = xor i1 %56, true
  %59 = xor i1 %57, true
  %60 = xor i1 true, true
  %61 = and i1 %58, true
  %62 = and i1 %56, %60
  %63 = and i1 %59, true
  %64 = and i1 %57, %60
  %65 = or i1 %61, %62
  %66 = or i1 %63, %64
  %67 = xor i1 %65, %66
  %68 = or i1 %58, %59
  %69 = xor i1 %68, true
  %70 = or i1 true, %60
  %71 = and i1 %69, %70
  %72 = or i1 %67, %71
  %73 = or i1 %56, %57
  %74 = select i1 %72, i32 -1217667075, i32 -1309947052
  store i32 %74, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %count.reload21 = load volatile i32*, i32** %count.reg2mem
  %75 = load i32, i32* %count.reload21, align 4, !dbg !79
  store i32 %75, i32* @result, align 4, !dbg !80
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !81
  %retval.reload15 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload15, align 4, !dbg !82
  %76 = load i32, i32* @x.1
  %77 = load i32, i32* @y.2
  %78 = sub i32 %76, -1811066621
  %79 = sub i32 %78, 1
  %80 = add i32 %79, -1811066621
  %81 = sub i32 %76, 1
  %82 = mul i32 %76, %80
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %77, 10
  %86 = and i1 %84, %85
  %87 = xor i1 %84, %85
  %88 = or i1 %86, %87
  %89 = or i1 %84, %85
  %90 = select i1 %88, i32 1689384067, i32 -1309947052
  store i32 %90, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  store i32 -284814761, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload14 = load volatile i32*, i32** %retval.reg2mem
  %91 = load i32, i32* %retval.reload14, align 4, !dbg !83
  ret i32 %91, !dbg !83

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !84, metadata !DIExpression()), !dbg !50
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !90, metadata !DIExpression()), !dbg !52
  %92 = load i32, i32* %argc.addralteredBB, align 4, !dbg !53
  %cmpalteredBB = icmp sle i32 %92, 1, !dbg !55
  store i32 -1877701979, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %count.reload = load volatile i32*, i32** %count.reg2mem
  %93 = load i32, i32* %count.reload, align 4, !dbg !79
  store i32 %93, i32* @result, align 4, !dbg !80
  %call6alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !81
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload, align 4, !dbg !82
  store i32 -1217667075, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB7alteredBB, %originalBBalteredBB, %originalBBpart29, %originalBB7, %for.end, %for.inc, %if.end4, %if.then3, %for.body, %for.cond, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/even_digit_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/even_digit_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "digit_sum_is_even", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 27, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 24, column: 14, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 16)
!22 = !DILocation(line: 24, column: 13, scope: !21)
!23 = !DILocation(line: 24, column: 11, scope: !21)
!24 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 26, type: !7)
!25 = !DILocation(line: 26, column: 9, scope: !12)
!26 = !DILocation(line: 27, column: 12, scope: !12)
!27 = !DILocation(line: 27, column: 14, scope: !12)
!28 = !DILocation(line: 28, column: 16, scope: !29)
!29 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 19)
!30 = !DILocation(line: 28, column: 18, scope: !29)
!31 = !DILocation(line: 28, column: 13, scope: !29)
!32 = !DILocation(line: 29, column: 11, scope: !29)
!33 = !DILocation(line: 31, column: 13, scope: !12)
!34 = !DILocation(line: 31, column: 17, scope: !12)
!35 = !DILocation(line: 31, column: 21, scope: !12)
!36 = !DILocation(line: 31, column: 5, scope: !12)
!37 = !DILocalVariable(name: "n", arg: 1, scope: !38, file: !6, line: 22, type: !7)
!38 = distinct !DISubprogram(name: "digit_sum_is_even", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !39, retainedNodes: !4)
!39 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !40, splitDebugInlining: false, nameTableKind: None)
!40 = !{!41}
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(name: "result", scope: !39, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!43 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 34, type: !44, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!44 = !DISubroutineType(types: !45)
!45 = !{!7, !7, !46}
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 64)
!48 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!49 = !DILocalVariable(name: "argc", arg: 1, scope: !43, file: !6, line: 34, type: !7)
!50 = !DILocation(line: 34, column: 14, scope: !43)
!51 = !DILocalVariable(name: "argv", arg: 2, scope: !43, file: !6, line: 34, type: !46)
!52 = !DILocation(line: 34, column: 26, scope: !43)
!53 = !DILocation(line: 35, column: 9, scope: !54)
!54 = distinct !DILexicalBlock(scope: !43, file: !6, line: 35, column: 9)
!55 = !DILocation(line: 35, column: 14, scope: !54)
!56 = !DILocation(line: 36, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !54, file: !6, line: 35, column: 20)
!58 = !DILocalVariable(name: "count", scope: !43, file: !6, line: 39, type: !7)
!59 = !DILocation(line: 39, column: 9, scope: !43)
!60 = !DILocalVariable(name: "i", scope: !61, file: !6, line: 41, type: !7)
!61 = distinct !DILexicalBlock(scope: !43, file: !6, line: 41, column: 5)
!62 = !DILocation(line: 41, column: 14, scope: !61)
!63 = !DILocation(line: 41, column: 21, scope: !64)
!64 = distinct !DILexicalBlock(scope: !61, file: !6, line: 41, column: 5)
!65 = !DILocation(line: 41, column: 25, scope: !64)
!66 = !DILocation(line: 41, column: 23, scope: !64)
!67 = !DILocalVariable(name: "value", scope: !68, file: !6, line: 42, type: !7)
!68 = distinct !DILexicalBlock(scope: !64, file: !6, line: 41, column: 36)
!69 = !DILocation(line: 42, column: 13, scope: !68)
!70 = !DILocation(line: 42, column: 26, scope: !68)
!71 = !DILocation(line: 42, column: 31, scope: !68)
!72 = !DILocation(line: 42, column: 21, scope: !68)
!73 = !DILocation(line: 43, column: 31, scope: !74)
!74 = distinct !DILexicalBlock(scope: !68, file: !6, line: 43, column: 13)
!75 = !DILocation(line: 43, column: 13, scope: !74)
!76 = !DILocation(line: 44, column: 18, scope: !77)
!77 = distinct !DILexicalBlock(scope: !74, file: !6, line: 43, column: 39)
!78 = !DILocation(line: 41, column: 31, scope: !64)
!79 = !DILocation(line: 49, column: 14, scope: !43)
!80 = !DILocation(line: 49, column: 12, scope: !43)
!81 = !DILocation(line: 51, column: 5, scope: !43)
!82 = !DILocation(line: 53, column: 5, scope: !43)
!83 = !DILocation(line: 54, column: 1, scope: !43)
!84 = !DILocalVariable(name: "argc", arg: 1, scope: !85, file: !6, line: 34, type: !7)
!85 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 34, type: !44, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !86, retainedNodes: !4)
!86 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !87, splitDebugInlining: false, nameTableKind: None)
!87 = !{!88}
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(name: "result", scope: !86, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!90 = !DILocalVariable(name: "argv", arg: 2, scope: !85, file: !6, line: 34, type: !46)

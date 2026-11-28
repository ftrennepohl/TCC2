; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/lcm.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/lcm.c"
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
define dso_local i32 @gcd(i32 %a, i32 %b) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %a.addr = alloca i32, align 4
  %b.addr = alloca i32, align 4
  %t = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !15, metadata !DIExpression()), !dbg !16
  store i32 %b, i32* %b.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %b.addr, metadata !17, metadata !DIExpression()), !dbg !18
  %switchVar = alloca i32
  store i32 -1415968060, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar11 = load i32, i32* %switchVar
  switch i32 %switchVar11, label %switchDefault [
    i32 -1415968060, label %while.cond
    i32 -9309420, label %while.body
    i32 1711086204, label %originalBB
    i32 182566456, label %originalBBpart2
    i32 1003136439, label %while.end
    i32 -1419723067, label %originalBB7
    i32 -352638817, label %originalBBpart29
    i32 318277733, label %originalBBalteredBB
    i32 -900365013, label %originalBB7alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32, i32* %b.addr, align 4, !dbg !19
  %cmp = icmp ne i32 %0, 0, !dbg !20
  %1 = select i1 %cmp, i32 -9309420, i32 1003136439
  store i32 %1, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %t, metadata !21, metadata !DIExpression()), !dbg !23
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, 1559136757
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 1559136757
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 1711086204, i32 318277733
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %17 = load i32, i32* %b.addr, align 4, !dbg !24
  store i32 %17, i32* %t, align 4, !dbg !23
  %18 = load i32, i32* %a.addr, align 4, !dbg !25
  %19 = load i32, i32* %b.addr, align 4, !dbg !26
  %rem = srem i32 %18, %19, !dbg !27
  store i32 %rem, i32* %b.addr, align 4, !dbg !28
  %20 = load i32, i32* %t, align 4, !dbg !29
  store i32 %20, i32* %a.addr, align 4, !dbg !30
  %21 = load i32, i32* @x
  %22 = load i32, i32* @y
  %23 = sub i32 0, 1
  %24 = add i32 %21, %23
  %25 = sub i32 %21, 1
  %26 = mul i32 %21, %24
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %22, 10
  %30 = and i1 %28, %29
  %31 = xor i1 %28, %29
  %32 = or i1 %30, %31
  %33 = or i1 %28, %29
  %34 = select i1 %32, i32 182566456, i32 318277733
  store i32 %34, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1415968060, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %35 = load i32, i32* @x
  %36 = load i32, i32* @y
  %37 = sub i32 %35, 315221550
  %38 = sub i32 %37, 1
  %39 = add i32 %38, 315221550
  %40 = sub i32 %35, 1
  %41 = mul i32 %35, %39
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %36, 10
  %45 = xor i1 %43, true
  %46 = xor i1 %44, true
  %47 = xor i1 false, true
  %48 = and i1 %45, false
  %49 = and i1 %43, %47
  %50 = and i1 %46, false
  %51 = and i1 %44, %47
  %52 = or i1 %48, %49
  %53 = or i1 %50, %51
  %54 = xor i1 %52, %53
  %55 = or i1 %45, %46
  %56 = xor i1 %55, true
  %57 = or i1 false, %47
  %58 = and i1 %56, %57
  %59 = or i1 %54, %58
  %60 = or i1 %43, %44
  %61 = select i1 %59, i32 -1419723067, i32 -900365013
  store i32 %61, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %62 = load i32, i32* %a.addr, align 4, !dbg !31
  store i32 %62, i32* %.reg2mem
  %63 = load i32, i32* @x
  %64 = load i32, i32* @y
  %65 = add i32 %63, 440205575
  %66 = sub i32 %65, 1
  %67 = sub i32 %66, 440205575
  %68 = sub i32 %63, 1
  %69 = mul i32 %63, %67
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %64, 10
  %73 = xor i1 %71, true
  %74 = xor i1 %72, true
  %75 = xor i1 false, true
  %76 = and i1 %73, false
  %77 = and i1 %71, %75
  %78 = and i1 %74, false
  %79 = and i1 %72, %75
  %80 = or i1 %76, %77
  %81 = or i1 %78, %79
  %82 = xor i1 %80, %81
  %83 = or i1 %73, %74
  %84 = xor i1 %83, true
  %85 = or i1 false, %75
  %86 = and i1 %84, %85
  %87 = or i1 %82, %86
  %88 = or i1 %71, %72
  %89 = select i1 %87, i32 -352638817, i32 -900365013
  store i32 %89, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  ret i32 %.reload, !dbg !32

originalBBalteredBB:                              ; preds = %loopEntry
  %90 = load i32, i32* %b.addr, align 4, !dbg !24
  store i32 %90, i32* %t, align 4, !dbg !23
  %91 = load i32, i32* %a.addr, align 4, !dbg !25
  %92 = load i32, i32* %b.addr, align 4, !dbg !26
  %_ = shl i32 %91, %92
  %93 = add i32 0, 1823004262
  %94 = sub i32 %93, %91
  %95 = sub i32 %94, 1823004262
  %_1 = sub i32 0, %91
  %96 = sub i32 0, %92
  %97 = sub i32 %95, %96
  %gen = add i32 %95, %92
  %_2 = shl i32 %91, %92
  %98 = add i32 %91, 1838854856
  %99 = sub i32 %98, %92
  %100 = sub i32 %99, 1838854856
  %_3 = sub i32 %91, %92
  %gen4 = mul i32 %100, %92
  %101 = sub i32 0, 2041546351
  %102 = sub i32 %101, %91
  %103 = add i32 %102, 2041546351
  %_5 = sub i32 0, %91
  %104 = sub i32 0, %92
  %105 = sub i32 %103, %104
  %gen6 = add i32 %103, %92
  %remalteredBB = srem i32 %91, %92, !dbg !27
  store i32 %remalteredBB, i32* %b.addr, align 4, !dbg !28
  %106 = load i32, i32* %t, align 4, !dbg !29
  store i32 %106, i32* %a.addr, align 4, !dbg !30
  store i32 1711086204, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %107 = load i32, i32* %a.addr, align 4, !dbg !31
  store i32 -1419723067, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB7alteredBB, %originalBBalteredBB, %originalBB7, %while.end, %originalBBpart2, %originalBB, %while.body, %while.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @lcm(i32 %a, i32 %b) #0 !dbg !33 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %a.addr = alloca i32, align 4
  %b.addr = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !34, metadata !DIExpression()), !dbg !35
  store i32 %b, i32* %b.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %b.addr, metadata !36, metadata !DIExpression()), !dbg !37
  %0 = load i32, i32* %a.addr, align 4, !dbg !38
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -506897762, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar2 = load i32, i32* %switchVar
  switch i32 %switchVar2, label %switchDefault [
    i32 -506897762, label %first
    i32 1968879315, label %lor.lhs.false
    i32 -613470394, label %if.then
    i32 1445824782, label %if.end
    i32 -1015636299, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp eq i32 %.reload, 0, !dbg !40
  %1 = select i1 %cmp, i32 -613470394, i32 1968879315
  store i32 %1, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %2 = load i32, i32* %b.addr, align 4, !dbg !41
  %cmp1 = icmp eq i32 %2, 0, !dbg !42
  %3 = select i1 %cmp1, i32 -613470394, i32 1445824782
  store i32 %3, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !43
  store i32 -1015636299, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %4 = load i32, i32* %a.addr, align 4, !dbg !45
  %5 = load i32, i32* %a.addr, align 4, !dbg !46
  %6 = load i32, i32* %b.addr, align 4, !dbg !47
  %call = call i32 @gcd(i32 %5, i32 %6), !dbg !48
  %div = sdiv i32 %4, %call, !dbg !49
  %7 = load i32, i32* %b.addr, align 4, !dbg !50
  %mul = mul nsw i32 %div, %7, !dbg !51
  store i32 %mul, i32* %retval, align 4, !dbg !52
  store i32 -1015636299, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %8 = load i32, i32* %retval, align 4, !dbg !53
  ret i32 %8, !dbg !53

loopEnd:                                          ; preds = %if.end, %if.then, %lor.lhs.false, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !54 {
entry:
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %l = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !60, metadata !DIExpression()), !dbg !61
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !62, metadata !DIExpression()), !dbg !63
  %0 = load i32, i32* %argc.addr, align 4, !dbg !64
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1238393288, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar10 = load i32, i32* %switchVar
  switch i32 %switchVar10, label %switchDefault [
    i32 1238393288, label %first
    i32 -384929495, label %if.then
    i32 2118406223, label %if.end
    i32 1566670865, label %for.cond
    i32 -1615264703, label %originalBB
    i32 781311768, label %originalBBpart2
    i32 -2041295781, label %for.body
    i32 -659800125, label %originalBB6
    i32 468880106, label %originalBBpart28
    i32 111702641, label %for.inc
    i32 -1562020424, label %for.end
    i32 -1612455218, label %return
    i32 1057980254, label %originalBBalteredBB
    i32 1137776168, label %originalBB6alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !66
  %1 = select i1 %cmp, i32 -384929495, i32 2118406223
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !67
  store i32 -1612455218, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %l, metadata !69, metadata !DIExpression()), !dbg !70
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !71
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !71
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !71
  %call = call i32 @atoi(i8* %3), !dbg !72
  store i32 %call, i32* %l, align 4, !dbg !70
  call void @llvm.dbg.declare(metadata i32* %i, metadata !73, metadata !DIExpression()), !dbg !75
  store i32 2, i32* %i, align 4, !dbg !75
  store i32 1566670865, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %4 = load i32, i32* @x.3
  %5 = load i32, i32* @y.4
  %6 = sub i32 0, 1
  %7 = add i32 %4, %6
  %8 = sub i32 %4, 1
  %9 = mul i32 %4, %7
  %10 = urem i32 %9, 2
  %11 = icmp eq i32 %10, 0
  %12 = icmp slt i32 %5, 10
  %13 = xor i1 %11, true
  %14 = xor i1 %12, true
  %15 = xor i1 true, true
  %16 = and i1 %13, true
  %17 = and i1 %11, %15
  %18 = and i1 %14, true
  %19 = and i1 %12, %15
  %20 = or i1 %16, %17
  %21 = or i1 %18, %19
  %22 = xor i1 %20, %21
  %23 = or i1 %13, %14
  %24 = xor i1 %23, true
  %25 = or i1 true, %15
  %26 = and i1 %24, %25
  %27 = or i1 %22, %26
  %28 = or i1 %11, %12
  %29 = select i1 %27, i32 -1615264703, i32 1057980254
  store i32 %29, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %30 = load i32, i32* %i, align 4, !dbg !76
  %31 = load i32, i32* %argc.addr, align 4, !dbg !78
  %cmp1 = icmp slt i32 %30, %31, !dbg !79
  store i1 %cmp1, i1* %cmp1.reg2mem
  %32 = load i32, i32* @x.3
  %33 = load i32, i32* @y.4
  %34 = sub i32 %32, 823316995
  %35 = sub i32 %34, 1
  %36 = add i32 %35, 823316995
  %37 = sub i32 %32, 1
  %38 = mul i32 %32, %36
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %33, 10
  %42 = xor i1 %40, true
  %43 = xor i1 %41, true
  %44 = xor i1 false, true
  %45 = and i1 %42, false
  %46 = and i1 %40, %44
  %47 = and i1 %43, false
  %48 = and i1 %41, %44
  %49 = or i1 %45, %46
  %50 = or i1 %47, %48
  %51 = xor i1 %49, %50
  %52 = or i1 %42, %43
  %53 = xor i1 %52, true
  %54 = or i1 false, %44
  %55 = and i1 %53, %54
  %56 = or i1 %51, %55
  %57 = or i1 %40, %41
  %58 = select i1 %56, i32 781311768, i32 1057980254
  store i32 %58, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %59 = select i1 %cmp1.reload, i32 -2041295781, i32 -1562020424
  store i32 %59, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %60 = load i32, i32* @x.3
  %61 = load i32, i32* @y.4
  %62 = sub i32 0, 1
  %63 = add i32 %60, %62
  %64 = sub i32 %60, 1
  %65 = mul i32 %60, %63
  %66 = urem i32 %65, 2
  %67 = icmp eq i32 %66, 0
  %68 = icmp slt i32 %61, 10
  %69 = and i1 %67, %68
  %70 = xor i1 %67, %68
  %71 = or i1 %69, %70
  %72 = or i1 %67, %68
  %73 = select i1 %71, i32 -659800125, i32 1137776168
  store i32 %73, i32* %switchVar
  br label %loopEnd

originalBB6:                                      ; preds = %loopEntry
  %74 = load i32, i32* %l, align 4, !dbg !80
  %75 = load i8**, i8*** %argv.addr, align 8, !dbg !82
  %76 = load i32, i32* %i, align 4, !dbg !83
  %idxprom = sext i32 %76 to i64, !dbg !82
  %arrayidx2 = getelementptr inbounds i8*, i8** %75, i64 %idxprom, !dbg !82
  %77 = load i8*, i8** %arrayidx2, align 8, !dbg !82
  %call3 = call i32 @atoi(i8* %77), !dbg !84
  %call4 = call i32 @lcm(i32 %74, i32 %call3), !dbg !85
  store i32 %call4, i32* %l, align 4, !dbg !86
  %78 = load i32, i32* @x.3
  %79 = load i32, i32* @y.4
  %80 = sub i32 0, 1
  %81 = add i32 %78, %80
  %82 = sub i32 %78, 1
  %83 = mul i32 %78, %81
  %84 = urem i32 %83, 2
  %85 = icmp eq i32 %84, 0
  %86 = icmp slt i32 %79, 10
  %87 = and i1 %85, %86
  %88 = xor i1 %85, %86
  %89 = or i1 %87, %88
  %90 = or i1 %85, %86
  %91 = select i1 %89, i32 468880106, i32 1137776168
  store i32 %91, i32* %switchVar
  br label %loopEnd

originalBBpart28:                                 ; preds = %loopEntry
  store i32 111702641, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %92 = load i32, i32* %i, align 4, !dbg !87
  %93 = sub i32 0, %92
  %94 = sub i32 0, 1
  %95 = add i32 %93, %94
  %96 = sub i32 0, %95
  %inc = add nsw i32 %92, 1, !dbg !87
  store i32 %96, i32* %i, align 4, !dbg !87
  store i32 1566670865, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %97 = load i32, i32* %l, align 4, !dbg !88
  store i32 %97, i32* @result, align 4, !dbg !89
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !90
  store i32 0, i32* %retval, align 4, !dbg !91
  store i32 -1612455218, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %98 = load i32, i32* %retval, align 4, !dbg !92
  ret i32 %98, !dbg !92

originalBBalteredBB:                              ; preds = %loopEntry
  %99 = load i32, i32* %i, align 4, !dbg !76
  %100 = load i32, i32* %argc.addr, align 4, !dbg !78
  %cmp1alteredBB = icmp slt i32 %99, %100, !dbg !79
  store i32 -1615264703, i32* %switchVar
  br label %loopEnd

originalBB6alteredBB:                             ; preds = %loopEntry
  %101 = load i32, i32* %l, align 4, !dbg !80
  %102 = load i8**, i8*** %argv.addr, align 8, !dbg !82
  %103 = load i32, i32* %i, align 4, !dbg !83
  %idxpromalteredBB = sext i32 %103 to i64, !dbg !82
  %arrayidx2alteredBB = getelementptr inbounds i8*, i8** %102, i64 %idxpromalteredBB, !dbg !82
  %104 = load i8*, i8** %arrayidx2alteredBB, align 8, !dbg !82
  %call3alteredBB = call i32 @atoi(i8* %104), !dbg !84
  %call4alteredBB = call i32 @lcm(i32 %101, i32 %call3alteredBB), !dbg !85
  store i32 %call4alteredBB, i32* %l, align 4, !dbg !86
  store i32 -659800125, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB6alteredBB, %originalBBalteredBB, %for.end, %for.inc, %originalBBpart28, %originalBB6, %for.body, %originalBBpart2, %originalBB, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/lcm.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/lcm.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "gcd", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !7}
!15 = !DILocalVariable(name: "a", arg: 1, scope: !12, file: !6, line: 25, type: !7)
!16 = !DILocation(line: 25, column: 13, scope: !12)
!17 = !DILocalVariable(name: "b", arg: 2, scope: !12, file: !6, line: 25, type: !7)
!18 = !DILocation(line: 25, column: 20, scope: !12)
!19 = !DILocation(line: 26, column: 12, scope: !12)
!20 = !DILocation(line: 26, column: 14, scope: !12)
!21 = !DILocalVariable(name: "t", scope: !22, file: !6, line: 27, type: !7)
!22 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 20)
!23 = !DILocation(line: 27, column: 13, scope: !22)
!24 = !DILocation(line: 27, column: 17, scope: !22)
!25 = !DILocation(line: 28, column: 13, scope: !22)
!26 = !DILocation(line: 28, column: 17, scope: !22)
!27 = !DILocation(line: 28, column: 15, scope: !22)
!28 = !DILocation(line: 28, column: 11, scope: !22)
!29 = !DILocation(line: 29, column: 13, scope: !22)
!30 = !DILocation(line: 29, column: 11, scope: !22)
!31 = !DILocation(line: 31, column: 12, scope: !12)
!32 = !DILocation(line: 31, column: 5, scope: !12)
!33 = distinct !DISubprogram(name: "lcm", scope: !6, file: !6, line: 34, type: !13, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DILocalVariable(name: "a", arg: 1, scope: !33, file: !6, line: 34, type: !7)
!35 = !DILocation(line: 34, column: 13, scope: !33)
!36 = !DILocalVariable(name: "b", arg: 2, scope: !33, file: !6, line: 34, type: !7)
!37 = !DILocation(line: 34, column: 20, scope: !33)
!38 = !DILocation(line: 35, column: 9, scope: !39)
!39 = distinct !DILexicalBlock(scope: !33, file: !6, line: 35, column: 9)
!40 = !DILocation(line: 35, column: 11, scope: !39)
!41 = !DILocation(line: 35, column: 19, scope: !39)
!42 = !DILocation(line: 35, column: 21, scope: !39)
!43 = !DILocation(line: 36, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !39, file: !6, line: 35, column: 27)
!45 = !DILocation(line: 38, column: 13, scope: !33)
!46 = !DILocation(line: 38, column: 21, scope: !33)
!47 = !DILocation(line: 38, column: 24, scope: !33)
!48 = !DILocation(line: 38, column: 17, scope: !33)
!49 = !DILocation(line: 38, column: 15, scope: !33)
!50 = !DILocation(line: 38, column: 30, scope: !33)
!51 = !DILocation(line: 38, column: 28, scope: !33)
!52 = !DILocation(line: 38, column: 5, scope: !33)
!53 = !DILocation(line: 39, column: 1, scope: !33)
!54 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !55, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!55 = !DISubroutineType(types: !56)
!56 = !{!7, !7, !57}
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!58 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 64)
!59 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!60 = !DILocalVariable(name: "argc", arg: 1, scope: !54, file: !6, line: 41, type: !7)
!61 = !DILocation(line: 41, column: 14, scope: !54)
!62 = !DILocalVariable(name: "argv", arg: 2, scope: !54, file: !6, line: 41, type: !57)
!63 = !DILocation(line: 41, column: 26, scope: !54)
!64 = !DILocation(line: 42, column: 9, scope: !65)
!65 = distinct !DILexicalBlock(scope: !54, file: !6, line: 42, column: 9)
!66 = !DILocation(line: 42, column: 14, scope: !65)
!67 = !DILocation(line: 43, column: 9, scope: !68)
!68 = distinct !DILexicalBlock(scope: !65, file: !6, line: 42, column: 20)
!69 = !DILocalVariable(name: "l", scope: !54, file: !6, line: 46, type: !7)
!70 = !DILocation(line: 46, column: 9, scope: !54)
!71 = !DILocation(line: 46, column: 18, scope: !54)
!72 = !DILocation(line: 46, column: 13, scope: !54)
!73 = !DILocalVariable(name: "i", scope: !74, file: !6, line: 48, type: !7)
!74 = distinct !DILexicalBlock(scope: !54, file: !6, line: 48, column: 5)
!75 = !DILocation(line: 48, column: 14, scope: !74)
!76 = !DILocation(line: 48, column: 21, scope: !77)
!77 = distinct !DILexicalBlock(scope: !74, file: !6, line: 48, column: 5)
!78 = !DILocation(line: 48, column: 25, scope: !77)
!79 = !DILocation(line: 48, column: 23, scope: !77)
!80 = !DILocation(line: 49, column: 17, scope: !81)
!81 = distinct !DILexicalBlock(scope: !77, file: !6, line: 48, column: 36)
!82 = !DILocation(line: 49, column: 25, scope: !81)
!83 = !DILocation(line: 49, column: 30, scope: !81)
!84 = !DILocation(line: 49, column: 20, scope: !81)
!85 = !DILocation(line: 49, column: 13, scope: !81)
!86 = !DILocation(line: 49, column: 11, scope: !81)
!87 = !DILocation(line: 48, column: 31, scope: !77)
!88 = !DILocation(line: 52, column: 14, scope: !54)
!89 = !DILocation(line: 52, column: 12, scope: !54)
!90 = !DILocation(line: 54, column: 5, scope: !54)
!91 = !DILocation(line: 56, column: 5, scope: !54)
!92 = !DILocation(line: 57, column: 1, scope: !54)

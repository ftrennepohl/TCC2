; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bogo_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bogo_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@rand_seed = dso_local global i32 123456789, align 4, !dbg !11
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0
@x.3 = common global i32 0
@y.4 = common global i32 0
@x.5 = common global i32 0
@y.6 = common global i32 0
@x.7 = common global i32 0
@y.8 = common global i32 0
@x.9 = common global i32 0
@y.10 = common global i32 0
@x.11 = common global i32 0
@y.12 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @simple_rand() #0 !dbg !18 {
entry:
  %0 = load i32, i32* @rand_seed, align 4, !dbg !21
  %mul = mul i32 %0, 1103515245, !dbg !22
  %1 = sub i32 0, 12345
  %2 = sub i32 %mul, %1
  %add = add i32 %mul, 12345, !dbg !23
  store i32 %2, i32* @rand_seed, align 4, !dbg !24
  %3 = load i32, i32* @rand_seed, align 4, !dbg !25
  %shr = lshr i32 %3, 16, !dbg !26
  %4 = xor i32 32767, -1
  %5 = xor i32 %shr, %4
  %6 = and i32 %5, %shr
  %and = and i32 %shr, 32767, !dbg !27
  ret i32 %6, !dbg !28
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @simple_srand(i32 %seed) #0 !dbg !29 {
entry:
  %.reg2mem2 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = sub i32 %0, -1721371756
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -1721371756
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem2
  %switchVar = alloca i32
  store i32 -1053442351, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -1053442351, label %first
    i32 -1953651383, label %originalBB
    i32 -44615213, label %originalBBpart2
    i32 381060579, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload3 = load volatile i1, i1* %.reg2mem2
  %10 = and i1 %.reload, %.reload3
  %11 = xor i1 %.reload, %.reload3
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload3
  %14 = select i1 %12, i32 -1953651383, i32 381060579
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %seed.addr = alloca i32, align 4
  store i32 %seed, i32* %seed.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %seed.addr, metadata !32, metadata !DIExpression()), !dbg !33
  %15 = load i32, i32* %seed.addr, align 4, !dbg !34
  store i32 %15, i32* @rand_seed, align 4, !dbg !35
  %16 = load i32, i32* @x.1
  %17 = load i32, i32* @y.2
  %18 = add i32 %16, -626994365
  %19 = sub i32 %18, 1
  %20 = sub i32 %19, -626994365
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = and i1 %24, %25
  %27 = xor i1 %24, %25
  %28 = or i1 %26, %27
  %29 = or i1 %24, %25
  %30 = select i1 %28, i32 -44615213, i32 381060579
  store i32 %30, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  ret void, !dbg !36

originalBBalteredBB:                              ; preds = %loopEntry
  %seed.addralteredBB = alloca i32, align 4
  store i32 %seed, i32* %seed.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %seed.addralteredBB, metadata !37, metadata !DIExpression()), !dbg !33
  %31 = load i32, i32* %seed.addralteredBB, align 4, !dbg !34
  store i32 %31, i32* @rand_seed, align 4, !dbg !35
  store i32 -1953651383, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !45 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %t = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !48, metadata !DIExpression()), !dbg !49
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !50, metadata !DIExpression()), !dbg !51
  call void @llvm.dbg.declare(metadata i32* %t, metadata !52, metadata !DIExpression()), !dbg !53
  %0 = load i32*, i32** %a.addr, align 8, !dbg !54
  %1 = load i32, i32* %0, align 4, !dbg !55
  store i32 %1, i32* %t, align 4, !dbg !53
  %2 = load i32*, i32** %b.addr, align 8, !dbg !56
  %3 = load i32, i32* %2, align 4, !dbg !57
  %4 = load i32*, i32** %a.addr, align 8, !dbg !58
  store i32 %3, i32* %4, align 4, !dbg !59
  %5 = load i32, i32* %t, align 4, !dbg !60
  %6 = load i32*, i32** %b.addr, align 8, !dbg !61
  store i32 %5, i32* %6, align 4, !dbg !62
  ret void, !dbg !63
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_sorted(i32* %arr, i32 %n) #0 !dbg !64 {
entry:
  %retval = alloca i32, align 4
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !67, metadata !DIExpression()), !dbg !68
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !69, metadata !DIExpression()), !dbg !70
  call void @llvm.dbg.declare(metadata i32* %i, metadata !71, metadata !DIExpression()), !dbg !73
  store i32 1, i32* %i, align 4, !dbg !73
  %switchVar = alloca i32
  store i32 1453517324, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar8 = load i32, i32* %switchVar
  switch i32 %switchVar8, label %switchDefault [
    i32 1453517324, label %for.cond
    i32 -1764431652, label %for.body
    i32 1592410916, label %if.then
    i32 -467491991, label %originalBB
    i32 -1789044661, label %originalBBpart2
    i32 -988338195, label %if.end
    i32 -676197599, label %for.inc
    i32 690451887, label %for.end
    i32 -1073332279, label %originalBB4
    i32 412066121, label %originalBBpart26
    i32 -1681202678, label %return
    i32 2125104566, label %originalBBalteredBB
    i32 -2146966833, label %originalBB4alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %0 = load i32, i32* %i, align 4, !dbg !74
  %1 = load i32, i32* %n.addr, align 4, !dbg !76
  %cmp = icmp slt i32 %0, %1, !dbg !77
  %2 = select i1 %cmp, i32 -1764431652, i32 690451887
  store i32 %2, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !78
  %4 = load i32, i32* %i, align 4, !dbg !81
  %5 = sub i32 0, 1
  %6 = add i32 %4, %5
  %sub = sub nsw i32 %4, 1, !dbg !82
  %idxprom = sext i32 %6 to i64, !dbg !78
  %arrayidx = getelementptr inbounds i32, i32* %3, i64 %idxprom, !dbg !78
  %7 = load i32, i32* %arrayidx, align 4, !dbg !78
  %8 = load i32*, i32** %arr.addr, align 8, !dbg !83
  %9 = load i32, i32* %i, align 4, !dbg !84
  %idxprom1 = sext i32 %9 to i64, !dbg !83
  %arrayidx2 = getelementptr inbounds i32, i32* %8, i64 %idxprom1, !dbg !83
  %10 = load i32, i32* %arrayidx2, align 4, !dbg !83
  %cmp3 = icmp sgt i32 %7, %10, !dbg !85
  %11 = select i1 %cmp3, i32 1592410916, i32 -988338195
  store i32 %11, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %12 = load i32, i32* @x.5
  %13 = load i32, i32* @y.6
  %14 = sub i32 %12, -240466332
  %15 = sub i32 %14, 1
  %16 = add i32 %15, -240466332
  %17 = sub i32 %12, 1
  %18 = mul i32 %12, %16
  %19 = urem i32 %18, 2
  %20 = icmp eq i32 %19, 0
  %21 = icmp slt i32 %13, 10
  %22 = and i1 %20, %21
  %23 = xor i1 %20, %21
  %24 = or i1 %22, %23
  %25 = or i1 %20, %21
  %26 = select i1 %24, i32 -467491991, i32 2125104566
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !86
  %27 = load i32, i32* @x.5
  %28 = load i32, i32* @y.6
  %29 = add i32 %27, -1488875498
  %30 = sub i32 %29, 1
  %31 = sub i32 %30, -1488875498
  %32 = sub i32 %27, 1
  %33 = mul i32 %27, %31
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %28, 10
  %37 = xor i1 %35, true
  %38 = xor i1 %36, true
  %39 = xor i1 true, true
  %40 = and i1 %37, true
  %41 = and i1 %35, %39
  %42 = and i1 %38, true
  %43 = and i1 %36, %39
  %44 = or i1 %40, %41
  %45 = or i1 %42, %43
  %46 = xor i1 %44, %45
  %47 = or i1 %37, %38
  %48 = xor i1 %47, true
  %49 = or i1 true, %39
  %50 = and i1 %48, %49
  %51 = or i1 %46, %50
  %52 = or i1 %35, %36
  %53 = select i1 %51, i32 -1789044661, i32 2125104566
  store i32 %53, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1681202678, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 -676197599, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %54 = load i32, i32* %i, align 4, !dbg !87
  %55 = sub i32 0, %54
  %56 = sub i32 0, 1
  %57 = add i32 %55, %56
  %58 = sub i32 0, %57
  %inc = add nsw i32 %54, 1, !dbg !87
  store i32 %58, i32* %i, align 4, !dbg !87
  store i32 1453517324, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %59 = load i32, i32* @x.5
  %60 = load i32, i32* @y.6
  %61 = sub i32 %59, -1520568642
  %62 = sub i32 %61, 1
  %63 = add i32 %62, -1520568642
  %64 = sub i32 %59, 1
  %65 = mul i32 %59, %63
  %66 = urem i32 %65, 2
  %67 = icmp eq i32 %66, 0
  %68 = icmp slt i32 %60, 10
  %69 = xor i1 %67, true
  %70 = xor i1 %68, true
  %71 = xor i1 true, true
  %72 = and i1 %69, true
  %73 = and i1 %67, %71
  %74 = and i1 %70, true
  %75 = and i1 %68, %71
  %76 = or i1 %72, %73
  %77 = or i1 %74, %75
  %78 = xor i1 %76, %77
  %79 = or i1 %69, %70
  %80 = xor i1 %79, true
  %81 = or i1 true, %71
  %82 = and i1 %80, %81
  %83 = or i1 %78, %82
  %84 = or i1 %67, %68
  %85 = select i1 %83, i32 -1073332279, i32 -2146966833
  store i32 %85, i32* %switchVar
  br label %loopEnd

originalBB4:                                      ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !88
  %86 = load i32, i32* @x.5
  %87 = load i32, i32* @y.6
  %88 = sub i32 %86, 2112600732
  %89 = sub i32 %88, 1
  %90 = add i32 %89, 2112600732
  %91 = sub i32 %86, 1
  %92 = mul i32 %86, %90
  %93 = urem i32 %92, 2
  %94 = icmp eq i32 %93, 0
  %95 = icmp slt i32 %87, 10
  %96 = xor i1 %94, true
  %97 = xor i1 %95, true
  %98 = xor i1 false, true
  %99 = and i1 %96, false
  %100 = and i1 %94, %98
  %101 = and i1 %97, false
  %102 = and i1 %95, %98
  %103 = or i1 %99, %100
  %104 = or i1 %101, %102
  %105 = xor i1 %103, %104
  %106 = or i1 %96, %97
  %107 = xor i1 %106, true
  %108 = or i1 false, %98
  %109 = and i1 %107, %108
  %110 = or i1 %105, %109
  %111 = or i1 %94, %95
  %112 = select i1 %110, i32 412066121, i32 -2146966833
  store i32 %112, i32* %switchVar
  br label %loopEnd

originalBBpart26:                                 ; preds = %loopEntry
  store i32 -1681202678, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %113 = load i32, i32* %retval, align 4, !dbg !89
  ret i32 %113, !dbg !89

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !86
  store i32 -467491991, i32* %switchVar
  br label %loopEnd

originalBB4alteredBB:                             ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !88
  store i32 -1073332279, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB4alteredBB, %originalBBalteredBB, %originalBBpart26, %originalBB4, %for.end, %for.inc, %if.end, %originalBBpart2, %originalBB, %if.then, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @shuffle(i32* %arr, i32 %n) #0 !dbg !90 {
entry:
  %cmp.reg2mem = alloca i1
  %j.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %arr.addr.reg2mem = alloca i32**
  %.reg2mem12 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.7
  %1 = load i32, i32* @y.8
  %2 = add i32 %0, -1934227726
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -1934227726
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem12
  %switchVar = alloca i32
  store i32 1487959469, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar11 = load i32, i32* %switchVar
  switch i32 %switchVar11, label %switchDefault [
    i32 1487959469, label %first
    i32 1327626305, label %originalBB
    i32 1560551322, label %originalBBpart2
    i32 -1706388578, label %for.cond
    i32 1364645983, label %originalBB7
    i32 1804283664, label %originalBBpart29
    i32 933221670, label %for.body
    i32 -4339040, label %for.inc
    i32 1758967977, label %for.end
    i32 1767077779, label %originalBBalteredBB
    i32 1785173479, label %originalBB7alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload13 = load volatile i1, i1* %.reg2mem12
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload13, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, true
  %16 = and i1 %.reload13, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload13
  %26 = select i1 %24, i32 1327626305, i32 1767077779
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %arr.addr = alloca i32*, align 8
  store i32** %arr.addr, i32*** %arr.addr.reg2mem
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %j = alloca i32, align 4
  store i32* %j, i32** %j.reg2mem
  %arr.addr.reload15 = load volatile i32**, i32*** %arr.addr.reg2mem
  store i32* %arr, i32** %arr.addr.reload15, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !93, metadata !DIExpression()), !dbg !94
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !95, metadata !DIExpression()), !dbg !96
  call void @llvm.dbg.declare(metadata i32* %i, metadata !97, metadata !DIExpression()), !dbg !99
  %27 = load i32, i32* %n.addr, align 4, !dbg !100
  %28 = add i32 %27, 1937031764
  %29 = sub i32 %28, 1
  %30 = sub i32 %29, 1937031764
  %sub = sub nsw i32 %27, 1, !dbg !101
  %i.reload21 = load volatile i32*, i32** %i.reg2mem
  store i32 %30, i32* %i.reload21, align 4, !dbg !99
  %31 = load i32, i32* @x.7
  %32 = load i32, i32* @y.8
  %33 = sub i32 %31, -617287544
  %34 = sub i32 %33, 1
  %35 = add i32 %34, -617287544
  %36 = sub i32 %31, 1
  %37 = mul i32 %31, %35
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %32, 10
  %41 = xor i1 %39, true
  %42 = xor i1 %40, true
  %43 = xor i1 false, true
  %44 = and i1 %41, false
  %45 = and i1 %39, %43
  %46 = and i1 %42, false
  %47 = and i1 %40, %43
  %48 = or i1 %44, %45
  %49 = or i1 %46, %47
  %50 = xor i1 %48, %49
  %51 = or i1 %41, %42
  %52 = xor i1 %51, true
  %53 = or i1 false, %43
  %54 = and i1 %52, %53
  %55 = or i1 %50, %54
  %56 = or i1 %39, %40
  %57 = select i1 %55, i32 1560551322, i32 1767077779
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1706388578, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %58 = load i32, i32* @x.7
  %59 = load i32, i32* @y.8
  %60 = sub i32 0, 1
  %61 = add i32 %58, %60
  %62 = sub i32 %58, 1
  %63 = mul i32 %58, %61
  %64 = urem i32 %63, 2
  %65 = icmp eq i32 %64, 0
  %66 = icmp slt i32 %59, 10
  %67 = xor i1 %65, true
  %68 = xor i1 %66, true
  %69 = xor i1 true, true
  %70 = and i1 %67, true
  %71 = and i1 %65, %69
  %72 = and i1 %68, true
  %73 = and i1 %66, %69
  %74 = or i1 %70, %71
  %75 = or i1 %72, %73
  %76 = xor i1 %74, %75
  %77 = or i1 %67, %68
  %78 = xor i1 %77, true
  %79 = or i1 true, %69
  %80 = and i1 %78, %79
  %81 = or i1 %76, %80
  %82 = or i1 %65, %66
  %83 = select i1 %81, i32 1364645983, i32 1785173479
  store i32 %83, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %i.reload20 = load volatile i32*, i32** %i.reg2mem
  %84 = load i32, i32* %i.reload20, align 4, !dbg !102
  %cmp = icmp sgt i32 %84, 0, !dbg !104
  store i1 %cmp, i1* %cmp.reg2mem
  %85 = load i32, i32* @x.7
  %86 = load i32, i32* @y.8
  %87 = sub i32 0, 1
  %88 = add i32 %85, %87
  %89 = sub i32 %85, 1
  %90 = mul i32 %85, %88
  %91 = urem i32 %90, 2
  %92 = icmp eq i32 %91, 0
  %93 = icmp slt i32 %86, 10
  %94 = and i1 %92, %93
  %95 = xor i1 %92, %93
  %96 = or i1 %94, %95
  %97 = or i1 %92, %93
  %98 = select i1 %96, i32 1804283664, i32 1785173479
  store i32 %98, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %99 = select i1 %cmp.reload, i32 933221670, i32 1758967977
  store i32 %99, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !105, metadata !DIExpression()), !dbg !107
  %call = call i32 @simple_rand(), !dbg !108
  %i.reload19 = load volatile i32*, i32** %i.reg2mem
  %100 = load i32, i32* %i.reload19, align 4, !dbg !109
  %101 = sub i32 %100, 975437245
  %102 = add i32 %101, 1
  %103 = add i32 %102, 975437245
  %add = add nsw i32 %100, 1, !dbg !110
  %rem = srem i32 %call, %103, !dbg !111
  %j.reload22 = load volatile i32*, i32** %j.reg2mem
  store i32 %rem, i32* %j.reload22, align 4, !dbg !107
  %arr.addr.reload14 = load volatile i32**, i32*** %arr.addr.reg2mem
  %104 = load i32*, i32** %arr.addr.reload14, align 8, !dbg !112
  %i.reload18 = load volatile i32*, i32** %i.reg2mem
  %105 = load i32, i32* %i.reload18, align 4, !dbg !113
  %idxprom = sext i32 %105 to i64, !dbg !112
  %arrayidx = getelementptr inbounds i32, i32* %104, i64 %idxprom, !dbg !112
  %arr.addr.reload = load volatile i32**, i32*** %arr.addr.reg2mem
  %106 = load i32*, i32** %arr.addr.reload, align 8, !dbg !114
  %j.reload = load volatile i32*, i32** %j.reg2mem
  %107 = load i32, i32* %j.reload, align 4, !dbg !115
  %idxprom1 = sext i32 %107 to i64, !dbg !114
  %arrayidx2 = getelementptr inbounds i32, i32* %106, i64 %idxprom1, !dbg !114
  call void @swap(i32* %arrayidx, i32* %arrayidx2), !dbg !116
  store i32 -4339040, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload17 = load volatile i32*, i32** %i.reg2mem
  %108 = load i32, i32* %i.reload17, align 4, !dbg !117
  %109 = add i32 %108, -956042477
  %110 = add i32 %109, -1
  %111 = sub i32 %110, -956042477
  %dec = add nsw i32 %108, -1, !dbg !117
  %i.reload16 = load volatile i32*, i32** %i.reg2mem
  store i32 %111, i32* %i.reload16, align 4, !dbg !117
  store i32 -1706388578, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  ret void, !dbg !118

originalBBalteredBB:                              ; preds = %loopEntry
  %arr.addralteredBB = alloca i32*, align 8
  %n.addralteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %jalteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !119, metadata !DIExpression()), !dbg !94
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !127, metadata !DIExpression()), !dbg !96
  call void @llvm.dbg.declare(metadata i32* %ialteredBB, metadata !128, metadata !DIExpression()), !dbg !99
  %112 = load i32, i32* %n.addralteredBB, align 4, !dbg !100
  %113 = add i32 0, -1830818855
  %114 = sub i32 %113, %112
  %115 = sub i32 %114, -1830818855
  %_ = sub i32 0, %112
  %116 = sub i32 %115, -1092601452
  %117 = add i32 %116, 1
  %118 = add i32 %117, -1092601452
  %gen = add i32 %115, 1
  %119 = sub i32 %112, -1373836911
  %120 = sub i32 %119, 1
  %121 = add i32 %120, -1373836911
  %_3 = sub i32 %112, 1
  %gen4 = mul i32 %121, 1
  %122 = add i32 0, 930156023
  %123 = sub i32 %122, %112
  %124 = sub i32 %123, 930156023
  %_5 = sub i32 0, %112
  %125 = add i32 %124, 882988007
  %126 = add i32 %125, 1
  %127 = sub i32 %126, 882988007
  %gen6 = add i32 %124, 1
  %128 = sub i32 0, 1
  %129 = add i32 %112, %128
  %subalteredBB = sub nsw i32 %112, 1, !dbg !101
  store i32 %129, i32* %ialteredBB, align 4, !dbg !99
  store i32 1327626305, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %130 = load i32, i32* %i.reload, align 4, !dbg !102
  %cmpalteredBB = icmp sgt i32 %130, 0, !dbg !104
  store i32 1364645983, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB7alteredBB, %originalBBalteredBB, %for.inc, %for.body, %originalBBpart29, %originalBB7, %for.cond, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @bogo_sort(i32* %arr, i32 %n) #0 !dbg !130 {
entry:
  %lnot.reg2mem = alloca i1
  %n.addr.reg2mem = alloca i32*
  %arr.addr.reg2mem = alloca i32**
  %.reg2mem10 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.9
  %1 = load i32, i32* @y.10
  %2 = sub i32 0, 1
  %3 = add i32 %0, %2
  %4 = sub i32 %0, 1
  %5 = mul i32 %0, %3
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  store i1 %7, i1* %.reg2mem
  %8 = icmp slt i32 %1, 10
  store i1 %8, i1* %.reg2mem10
  %switchVar = alloca i32
  store i32 2039539967, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar9 = load i32, i32* %switchVar
  switch i32 %switchVar9, label %switchDefault [
    i32 2039539967, label %first
    i32 226714668, label %originalBB
    i32 -769949412, label %originalBBpart2
    i32 2017479249, label %while.cond
    i32 -385109171, label %originalBB1
    i32 -591195247, label %originalBBpart27
    i32 -375195910, label %while.body
    i32 -1337770074, label %while.end
    i32 -223618627, label %originalBBalteredBB
    i32 1848438547, label %originalBB1alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload11 = load volatile i1, i1* %.reg2mem10
  %9 = xor i1 %.reload, true
  %10 = xor i1 %.reload11, true
  %11 = xor i1 true, true
  %12 = and i1 %9, true
  %13 = and i1 %.reload, %11
  %14 = and i1 %10, true
  %15 = and i1 %.reload11, %11
  %16 = or i1 %12, %13
  %17 = or i1 %14, %15
  %18 = xor i1 %16, %17
  %19 = or i1 %9, %10
  %20 = xor i1 %19, true
  %21 = or i1 true, %11
  %22 = and i1 %20, %21
  %23 = or i1 %18, %22
  %24 = or i1 %.reload, %.reload11
  %25 = select i1 %23, i32 226714668, i32 -223618627
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %arr.addr = alloca i32*, align 8
  store i32** %arr.addr, i32*** %arr.addr.reg2mem
  %n.addr = alloca i32, align 4
  store i32* %n.addr, i32** %n.addr.reg2mem
  %arr.addr.reload14 = load volatile i32**, i32*** %arr.addr.reg2mem
  store i32* %arr, i32** %arr.addr.reload14, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !131, metadata !DIExpression()), !dbg !132
  %n.addr.reload17 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %n, i32* %n.addr.reload17, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !133, metadata !DIExpression()), !dbg !134
  %26 = load i32, i32* @x.9
  %27 = load i32, i32* @y.10
  %28 = add i32 %26, -385743052
  %29 = sub i32 %28, 1
  %30 = sub i32 %29, -385743052
  %31 = sub i32 %26, 1
  %32 = mul i32 %26, %30
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %27, 10
  %36 = and i1 %34, %35
  %37 = xor i1 %34, %35
  %38 = or i1 %36, %37
  %39 = or i1 %34, %35
  %40 = select i1 %38, i32 -769949412, i32 -223618627
  store i32 %40, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 2017479249, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %41 = load i32, i32* @x.9
  %42 = load i32, i32* @y.10
  %43 = sub i32 0, 1
  %44 = add i32 %41, %43
  %45 = sub i32 %41, 1
  %46 = mul i32 %41, %44
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %42, 10
  %50 = xor i1 %48, true
  %51 = xor i1 %49, true
  %52 = xor i1 true, true
  %53 = and i1 %50, true
  %54 = and i1 %48, %52
  %55 = and i1 %51, true
  %56 = and i1 %49, %52
  %57 = or i1 %53, %54
  %58 = or i1 %55, %56
  %59 = xor i1 %57, %58
  %60 = or i1 %50, %51
  %61 = xor i1 %60, true
  %62 = or i1 true, %52
  %63 = and i1 %61, %62
  %64 = or i1 %59, %63
  %65 = or i1 %48, %49
  %66 = select i1 %64, i32 -385109171, i32 1848438547
  store i32 %66, i32* %switchVar
  br label %loopEnd

originalBB1:                                      ; preds = %loopEntry
  %arr.addr.reload13 = load volatile i32**, i32*** %arr.addr.reg2mem
  %67 = load i32*, i32** %arr.addr.reload13, align 8, !dbg !135
  %n.addr.reload16 = load volatile i32*, i32** %n.addr.reg2mem
  %68 = load i32, i32* %n.addr.reload16, align 4, !dbg !136
  %call = call i32 @is_sorted(i32* %67, i32 %68), !dbg !137
  %tobool = icmp ne i32 %call, 0, !dbg !138
  %69 = xor i1 %tobool, true
  %70 = and i1 true, %69
  %71 = xor i1 true, true
  %72 = and i1 %tobool, %71
  %73 = or i1 %70, %72
  %lnot = xor i1 %tobool, true, !dbg !138
  store i1 %73, i1* %lnot.reg2mem
  %74 = load i32, i32* @x.9
  %75 = load i32, i32* @y.10
  %76 = sub i32 0, 1
  %77 = add i32 %74, %76
  %78 = sub i32 %74, 1
  %79 = mul i32 %74, %77
  %80 = urem i32 %79, 2
  %81 = icmp eq i32 %80, 0
  %82 = icmp slt i32 %75, 10
  %83 = and i1 %81, %82
  %84 = xor i1 %81, %82
  %85 = or i1 %83, %84
  %86 = or i1 %81, %82
  %87 = select i1 %85, i32 -591195247, i32 1848438547
  store i32 %87, i32* %switchVar
  br label %loopEnd

originalBBpart27:                                 ; preds = %loopEntry
  %lnot.reload = load volatile i1, i1* %lnot.reg2mem
  %88 = select i1 %lnot.reload, i32 -375195910, i32 -1337770074
  store i32 %88, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %arr.addr.reload12 = load volatile i32**, i32*** %arr.addr.reg2mem
  %89 = load i32*, i32** %arr.addr.reload12, align 8, !dbg !139
  %n.addr.reload15 = load volatile i32*, i32** %n.addr.reg2mem
  %90 = load i32, i32* %n.addr.reload15, align 4, !dbg !141
  call void @shuffle(i32* %89, i32 %90), !dbg !142
  store i32 2017479249, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  ret void, !dbg !143

originalBBalteredBB:                              ; preds = %loopEntry
  %arr.addralteredBB = alloca i32*, align 8
  %n.addralteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !144, metadata !DIExpression()), !dbg !132
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !152, metadata !DIExpression()), !dbg !134
  store i32 226714668, i32* %switchVar
  br label %loopEnd

originalBB1alteredBB:                             ; preds = %loopEntry
  %arr.addr.reload = load volatile i32**, i32*** %arr.addr.reg2mem
  %91 = load i32*, i32** %arr.addr.reload, align 8, !dbg !135
  %n.addr.reload = load volatile i32*, i32** %n.addr.reg2mem
  %92 = load i32, i32* %n.addr.reload, align 4, !dbg !136
  %callalteredBB = call i32 @is_sorted(i32* %91, i32 %92), !dbg !137
  %toboolalteredBB = icmp ne i32 %callalteredBB, 0, !dbg !138
  %93 = sub i1 %toboolalteredBB, true
  %94 = sub i1 %93, true
  %95 = add i1 %94, true
  %_ = sub i1 %toboolalteredBB, true
  %gen = mul i1 %95, true
  %96 = sub i1 false, %toboolalteredBB
  %97 = add i1 false, %96
  %_2 = sub i1 false, %toboolalteredBB
  %98 = add i1 %97, false
  %99 = add i1 %98, true
  %100 = sub i1 %99, false
  %gen3 = add i1 %97, true
  %101 = sub i1 false, true
  %102 = add i1 %toboolalteredBB, %101
  %_4 = sub i1 %toboolalteredBB, true
  %gen5 = mul i1 %102, true
  %103 = xor i1 %toboolalteredBB, true
  %104 = and i1 true, %103
  %105 = xor i1 true, true
  %106 = and i1 %toboolalteredBB, %105
  %107 = or i1 %104, %106
  %lnotalteredBB = xor i1 %toboolalteredBB, true, !dbg !138
  store i32 -385109171, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB1alteredBB, %originalBBalteredBB, %while.body, %originalBBpart27, %originalBB1, %while.cond, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !153 {
entry:
  %cmp.reg2mem = alloca i1
  %i.reg2mem = alloca i32*
  %data.reg2mem = alloca i32**
  %n.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem19 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.11
  %1 = load i32, i32* @y.12
  %2 = sub i32 %0, -1314446373
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -1314446373
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem19
  %switchVar = alloca i32
  store i32 -753383162, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar18 = load i32, i32* %switchVar
  switch i32 %switchVar18, label %switchDefault [
    i32 -753383162, label %first
    i32 -1338912525, label %originalBB
    i32 229882421, label %originalBBpart2
    i32 154667589, label %if.then
    i32 233763133, label %if.end
    i32 906407455, label %if.then1
    i32 -1160367313, label %if.end2
    i32 809722473, label %for.cond
    i32 1549799088, label %for.body
    i32 1592180157, label %originalBB10
    i32 -1818962069, label %originalBBpart216
    i32 462467466, label %for.inc
    i32 1640948248, label %for.end
    i32 -85075740, label %return
    i32 -2144113647, label %originalBBalteredBB
    i32 -1044809849, label %originalBB10alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload20 = load volatile i1, i1* %.reg2mem19
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload20, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, true
  %16 = and i1 %.reload20, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload20
  %26 = select i1 %24, i32 -1338912525, i32 -2144113647
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %n = alloca i32, align 4
  store i32* %n, i32** %n.reg2mem
  %data = alloca i32*, align 8
  store i32** %data, i32*** %data.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %retval.reload24 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload24, align 4
  %argc.addr.reload26 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload26, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !159, metadata !DIExpression()), !dbg !160
  %argv.addr.reload28 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload28, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !161, metadata !DIExpression()), !dbg !162
  %argc.addr.reload25 = load volatile i32*, i32** %argc.addr.reg2mem
  %27 = load i32, i32* %argc.addr.reload25, align 4, !dbg !163
  %cmp = icmp sle i32 %27, 1, !dbg !165
  store i1 %cmp, i1* %cmp.reg2mem
  %28 = load i32, i32* @x.11
  %29 = load i32, i32* @y.12
  %30 = sub i32 0, 1
  %31 = add i32 %28, %30
  %32 = sub i32 %28, 1
  %33 = mul i32 %28, %31
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %29, 10
  %37 = and i1 %35, %36
  %38 = xor i1 %35, %36
  %39 = or i1 %37, %38
  %40 = or i1 %35, %36
  %41 = select i1 %39, i32 229882421, i32 -2144113647
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %42 = select i1 %cmp.reload, i32 154667589, i32 233763133
  store i32 %42, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload23 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload23, align 4, !dbg !166
  store i32 -85075740, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !168, metadata !DIExpression()), !dbg !169
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %43 = load i32, i32* %argc.addr.reload, align 4, !dbg !170
  %44 = sub i32 0, 1
  %45 = add i32 %43, %44
  %sub = sub nsw i32 %43, 1, !dbg !171
  %n.reload32 = load volatile i32*, i32** %n.reg2mem
  store i32 %45, i32* %n.reload32, align 4, !dbg !169
  call void @llvm.dbg.declare(metadata i32** %data, metadata !172, metadata !DIExpression()), !dbg !173
  %n.reload31 = load volatile i32*, i32** %n.reg2mem
  %46 = load i32, i32* %n.reload31, align 4, !dbg !174
  %conv = sext i32 %46 to i64, !dbg !175
  %mul = mul i64 %conv, 4, !dbg !176
  %call = call i8* @malloc(i64 %mul), !dbg !177
  %47 = bitcast i8* %call to i32*, !dbg !178
  %data.reload38 = load volatile i32**, i32*** %data.reg2mem
  store i32* %47, i32** %data.reload38, align 8, !dbg !173
  %data.reload37 = load volatile i32**, i32*** %data.reg2mem
  %48 = load i32*, i32** %data.reload37, align 8, !dbg !179
  %tobool = icmp ne i32* %48, null, !dbg !179
  %49 = select i1 %tobool, i32 -1160367313, i32 906407455
  store i32 %49, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %retval.reload22 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload22, align 4, !dbg !181
  store i32 -85075740, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !182, metadata !DIExpression()), !dbg !184
  %i.reload45 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload45, align 4, !dbg !184
  store i32 809722473, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload44 = load volatile i32*, i32** %i.reg2mem
  %50 = load i32, i32* %i.reload44, align 4, !dbg !185
  %n.reload30 = load volatile i32*, i32** %n.reg2mem
  %51 = load i32, i32* %n.reload30, align 4, !dbg !187
  %cmp3 = icmp slt i32 %50, %51, !dbg !188
  %52 = select i1 %cmp3, i32 1549799088, i32 1640948248
  store i32 %52, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %53 = load i32, i32* @x.11
  %54 = load i32, i32* @y.12
  %55 = add i32 %53, 1805543520
  %56 = sub i32 %55, 1
  %57 = sub i32 %56, 1805543520
  %58 = sub i32 %53, 1
  %59 = mul i32 %53, %57
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %54, 10
  %63 = and i1 %61, %62
  %64 = xor i1 %61, %62
  %65 = or i1 %63, %64
  %66 = or i1 %61, %62
  %67 = select i1 %65, i32 1592180157, i32 -1044809849
  store i32 %67, i32* %switchVar
  br label %loopEnd

originalBB10:                                     ; preds = %loopEntry
  %argv.addr.reload27 = load volatile i8***, i8**** %argv.addr.reg2mem
  %68 = load i8**, i8*** %argv.addr.reload27, align 8, !dbg !189
  %i.reload43 = load volatile i32*, i32** %i.reg2mem
  %69 = load i32, i32* %i.reload43, align 4, !dbg !191
  %70 = add i32 %69, 140110775
  %71 = add i32 %70, 1
  %72 = sub i32 %71, 140110775
  %add = add nsw i32 %69, 1, !dbg !192
  %idxprom = sext i32 %72 to i64, !dbg !189
  %arrayidx = getelementptr inbounds i8*, i8** %68, i64 %idxprom, !dbg !189
  %73 = load i8*, i8** %arrayidx, align 8, !dbg !189
  %call5 = call i32 @atoi(i8* %73), !dbg !193
  %data.reload36 = load volatile i32**, i32*** %data.reg2mem
  %74 = load i32*, i32** %data.reload36, align 8, !dbg !194
  %i.reload42 = load volatile i32*, i32** %i.reg2mem
  %75 = load i32, i32* %i.reload42, align 4, !dbg !195
  %idxprom6 = sext i32 %75 to i64, !dbg !194
  %arrayidx7 = getelementptr inbounds i32, i32* %74, i64 %idxprom6, !dbg !194
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !196
  %76 = load i32, i32* @x.11
  %77 = load i32, i32* @y.12
  %78 = sub i32 0, 1
  %79 = add i32 %76, %78
  %80 = sub i32 %76, 1
  %81 = mul i32 %76, %79
  %82 = urem i32 %81, 2
  %83 = icmp eq i32 %82, 0
  %84 = icmp slt i32 %77, 10
  %85 = xor i1 %83, true
  %86 = xor i1 %84, true
  %87 = xor i1 true, true
  %88 = and i1 %85, true
  %89 = and i1 %83, %87
  %90 = and i1 %86, true
  %91 = and i1 %84, %87
  %92 = or i1 %88, %89
  %93 = or i1 %90, %91
  %94 = xor i1 %92, %93
  %95 = or i1 %85, %86
  %96 = xor i1 %95, true
  %97 = or i1 true, %87
  %98 = and i1 %96, %97
  %99 = or i1 %94, %98
  %100 = or i1 %83, %84
  %101 = select i1 %99, i32 -1818962069, i32 -1044809849
  store i32 %101, i32* %switchVar
  br label %loopEnd

originalBBpart216:                                ; preds = %loopEntry
  store i32 462467466, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload41 = load volatile i32*, i32** %i.reg2mem
  %102 = load i32, i32* %i.reload41, align 4, !dbg !197
  %103 = sub i32 0, %102
  %104 = sub i32 0, 1
  %105 = add i32 %103, %104
  %106 = sub i32 0, %105
  %inc = add nsw i32 %102, 1, !dbg !197
  %i.reload40 = load volatile i32*, i32** %i.reg2mem
  store i32 %106, i32* %i.reload40, align 4, !dbg !197
  store i32 809722473, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %n.reload29 = load volatile i32*, i32** %n.reg2mem
  %107 = load i32, i32* %n.reload29, align 4, !dbg !198
  call void @simple_srand(i32 %107), !dbg !199
  %data.reload35 = load volatile i32**, i32*** %data.reg2mem
  %108 = load i32*, i32** %data.reload35, align 8, !dbg !200
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %109 = load i32, i32* %n.reload, align 4, !dbg !201
  call void @bogo_sort(i32* %108, i32 %109), !dbg !202
  %data.reload34 = load volatile i32**, i32*** %data.reg2mem
  %110 = load i32*, i32** %data.reload34, align 8, !dbg !203
  %arrayidx8 = getelementptr inbounds i32, i32* %110, i64 0, !dbg !203
  %111 = load i32, i32* %arrayidx8, align 4, !dbg !203
  store i32 %111, i32* @result, align 4, !dbg !204
  %data.reload33 = load volatile i32**, i32*** %data.reg2mem
  %112 = load i32*, i32** %data.reload33, align 8, !dbg !205
  %113 = bitcast i32* %112 to i8*, !dbg !205
  call void @free(i8* %113), !dbg !206
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !207
  %retval.reload21 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload21, align 4, !dbg !208
  store i32 -85075740, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %114 = load i32, i32* %retval.reload, align 4, !dbg !209
  ret i32 %114, !dbg !209

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %dataalteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !210, metadata !DIExpression()), !dbg !160
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !218, metadata !DIExpression()), !dbg !162
  %115 = load i32, i32* %argc.addralteredBB, align 4, !dbg !163
  %cmpalteredBB = icmp sle i32 %115, 1, !dbg !165
  store i32 -1338912525, i32* %switchVar
  br label %loopEnd

originalBB10alteredBB:                            ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %116 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !189
  %i.reload39 = load volatile i32*, i32** %i.reg2mem
  %117 = load i32, i32* %i.reload39, align 4, !dbg !191
  %_ = shl i32 %117, 1
  %118 = add i32 %117, -1910970
  %119 = sub i32 %118, 1
  %120 = sub i32 %119, -1910970
  %_11 = sub i32 %117, 1
  %gen = mul i32 %120, 1
  %121 = sub i32 0, %117
  %122 = add i32 0, %121
  %_12 = sub i32 0, %117
  %123 = sub i32 0, 1
  %124 = sub i32 %122, %123
  %gen13 = add i32 %122, 1
  %_14 = shl i32 %117, 1
  %125 = add i32 %117, -2043031178
  %126 = add i32 %125, 1
  %127 = sub i32 %126, -2043031178
  %addalteredBB = add nsw i32 %117, 1, !dbg !192
  %idxpromalteredBB = sext i32 %127 to i64, !dbg !189
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %116, i64 %idxpromalteredBB, !dbg !189
  %128 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !189
  %call5alteredBB = call i32 @atoi(i8* %128), !dbg !193
  %data.reload = load volatile i32**, i32*** %data.reg2mem
  %129 = load i32*, i32** %data.reload, align 8, !dbg !194
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %130 = load i32, i32* %i.reload, align 4, !dbg !195
  %idxprom6alteredBB = sext i32 %130 to i64, !dbg !194
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %129, i64 %idxprom6alteredBB, !dbg !194
  store i32 %call5alteredBB, i32* %arrayidx7alteredBB, align 4, !dbg !196
  store i32 1592180157, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB10alteredBB, %originalBBalteredBB, %for.end, %for.inc, %originalBBpart216, %originalBB10, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!llvm.module.flags = !{!14, !15, !16}
!llvm.ident = !{!17}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !13, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !10, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bogo_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!10 = !{!0, !11}
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "rand_seed", scope: !2, file: !13, line: 25, type: !9, isLocal: false, isDefinition: true)
!13 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bogo_sort.c", directory: "/CC-Artifact")
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "simple_rand", scope: !13, file: !13, line: 27, type: !19, scopeLine: 27, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!7}
!21 = !DILocation(line: 28, column: 17, scope: !18)
!22 = !DILocation(line: 28, column: 27, scope: !18)
!23 = !DILocation(line: 28, column: 40, scope: !18)
!24 = !DILocation(line: 28, column: 15, scope: !18)
!25 = !DILocation(line: 29, column: 13, scope: !18)
!26 = !DILocation(line: 29, column: 23, scope: !18)
!27 = !DILocation(line: 29, column: 30, scope: !18)
!28 = !DILocation(line: 29, column: 5, scope: !18)
!29 = distinct !DISubprogram(name: "simple_srand", scope: !13, file: !13, line: 32, type: !30, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!30 = !DISubroutineType(types: !31)
!31 = !{null, !9}
!32 = !DILocalVariable(name: "seed", arg: 1, scope: !29, file: !13, line: 32, type: !9)
!33 = !DILocation(line: 32, column: 32, scope: !29)
!34 = !DILocation(line: 33, column: 17, scope: !29)
!35 = !DILocation(line: 33, column: 15, scope: !29)
!36 = !DILocation(line: 34, column: 1, scope: !29)
!37 = !DILocalVariable(name: "seed", arg: 1, scope: !38, file: !13, line: 32, type: !9)
!38 = distinct !DISubprogram(name: "simple_srand", scope: !13, file: !13, line: 32, type: !30, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !39, retainedNodes: !4)
!39 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !40, splitDebugInlining: false, nameTableKind: None)
!40 = !{!41, !43}
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(name: "result", scope: !39, file: !13, line: 17, type: !7, isLocal: false, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(name: "rand_seed", scope: !39, file: !13, line: 25, type: !9, isLocal: false, isDefinition: true)
!45 = distinct !DISubprogram(name: "swap", scope: !13, file: !13, line: 36, type: !46, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!46 = !DISubroutineType(types: !47)
!47 = !{null, !6, !6}
!48 = !DILocalVariable(name: "a", arg: 1, scope: !45, file: !13, line: 36, type: !6)
!49 = !DILocation(line: 36, column: 16, scope: !45)
!50 = !DILocalVariable(name: "b", arg: 2, scope: !45, file: !13, line: 36, type: !6)
!51 = !DILocation(line: 36, column: 24, scope: !45)
!52 = !DILocalVariable(name: "t", scope: !45, file: !13, line: 37, type: !7)
!53 = !DILocation(line: 37, column: 9, scope: !45)
!54 = !DILocation(line: 37, column: 14, scope: !45)
!55 = !DILocation(line: 37, column: 13, scope: !45)
!56 = !DILocation(line: 38, column: 11, scope: !45)
!57 = !DILocation(line: 38, column: 10, scope: !45)
!58 = !DILocation(line: 38, column: 6, scope: !45)
!59 = !DILocation(line: 38, column: 8, scope: !45)
!60 = !DILocation(line: 39, column: 10, scope: !45)
!61 = !DILocation(line: 39, column: 6, scope: !45)
!62 = !DILocation(line: 39, column: 8, scope: !45)
!63 = !DILocation(line: 40, column: 1, scope: !45)
!64 = distinct !DISubprogram(name: "is_sorted", scope: !13, file: !13, line: 42, type: !65, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!65 = !DISubroutineType(types: !66)
!66 = !{!7, !6, !7}
!67 = !DILocalVariable(name: "arr", arg: 1, scope: !64, file: !13, line: 42, type: !6)
!68 = !DILocation(line: 42, column: 20, scope: !64)
!69 = !DILocalVariable(name: "n", arg: 2, scope: !64, file: !13, line: 42, type: !7)
!70 = !DILocation(line: 42, column: 29, scope: !64)
!71 = !DILocalVariable(name: "i", scope: !72, file: !13, line: 43, type: !7)
!72 = distinct !DILexicalBlock(scope: !64, file: !13, line: 43, column: 5)
!73 = !DILocation(line: 43, column: 14, scope: !72)
!74 = !DILocation(line: 43, column: 21, scope: !75)
!75 = distinct !DILexicalBlock(scope: !72, file: !13, line: 43, column: 5)
!76 = !DILocation(line: 43, column: 25, scope: !75)
!77 = !DILocation(line: 43, column: 23, scope: !75)
!78 = !DILocation(line: 44, column: 13, scope: !79)
!79 = distinct !DILexicalBlock(scope: !80, file: !13, line: 44, column: 13)
!80 = distinct !DILexicalBlock(scope: !75, file: !13, line: 43, column: 33)
!81 = !DILocation(line: 44, column: 17, scope: !79)
!82 = !DILocation(line: 44, column: 19, scope: !79)
!83 = !DILocation(line: 44, column: 26, scope: !79)
!84 = !DILocation(line: 44, column: 30, scope: !79)
!85 = !DILocation(line: 44, column: 24, scope: !79)
!86 = !DILocation(line: 44, column: 34, scope: !79)
!87 = !DILocation(line: 43, column: 28, scope: !75)
!88 = !DILocation(line: 46, column: 5, scope: !64)
!89 = !DILocation(line: 47, column: 1, scope: !64)
!90 = distinct !DISubprogram(name: "shuffle", scope: !13, file: !13, line: 49, type: !91, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!91 = !DISubroutineType(types: !92)
!92 = !{null, !6, !7}
!93 = !DILocalVariable(name: "arr", arg: 1, scope: !90, file: !13, line: 49, type: !6)
!94 = !DILocation(line: 49, column: 19, scope: !90)
!95 = !DILocalVariable(name: "n", arg: 2, scope: !90, file: !13, line: 49, type: !7)
!96 = !DILocation(line: 49, column: 28, scope: !90)
!97 = !DILocalVariable(name: "i", scope: !98, file: !13, line: 50, type: !7)
!98 = distinct !DILexicalBlock(scope: !90, file: !13, line: 50, column: 5)
!99 = !DILocation(line: 50, column: 14, scope: !98)
!100 = !DILocation(line: 50, column: 18, scope: !98)
!101 = !DILocation(line: 50, column: 20, scope: !98)
!102 = !DILocation(line: 50, column: 25, scope: !103)
!103 = distinct !DILexicalBlock(scope: !98, file: !13, line: 50, column: 5)
!104 = !DILocation(line: 50, column: 27, scope: !103)
!105 = !DILocalVariable(name: "j", scope: !106, file: !13, line: 51, type: !7)
!106 = distinct !DILexicalBlock(scope: !103, file: !13, line: 50, column: 37)
!107 = !DILocation(line: 51, column: 13, scope: !106)
!108 = !DILocation(line: 51, column: 17, scope: !106)
!109 = !DILocation(line: 51, column: 34, scope: !106)
!110 = !DILocation(line: 51, column: 36, scope: !106)
!111 = !DILocation(line: 51, column: 31, scope: !106)
!112 = !DILocation(line: 52, column: 15, scope: !106)
!113 = !DILocation(line: 52, column: 19, scope: !106)
!114 = !DILocation(line: 52, column: 24, scope: !106)
!115 = !DILocation(line: 52, column: 28, scope: !106)
!116 = !DILocation(line: 52, column: 9, scope: !106)
!117 = !DILocation(line: 50, column: 32, scope: !103)
!118 = !DILocation(line: 54, column: 1, scope: !90)
!119 = !DILocalVariable(name: "arr", arg: 1, scope: !120, file: !13, line: 49, type: !6)
!120 = distinct !DISubprogram(name: "shuffle", scope: !13, file: !13, line: 49, type: !91, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !121, retainedNodes: !4)
!121 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !122, splitDebugInlining: false, nameTableKind: None)
!122 = !{!123, !125}
!123 = !DIGlobalVariableExpression(var: !124, expr: !DIExpression())
!124 = distinct !DIGlobalVariable(name: "result", scope: !121, file: !13, line: 17, type: !7, isLocal: false, isDefinition: true)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(name: "rand_seed", scope: !121, file: !13, line: 25, type: !9, isLocal: false, isDefinition: true)
!127 = !DILocalVariable(name: "n", arg: 2, scope: !120, file: !13, line: 49, type: !7)
!128 = !DILocalVariable(name: "i", scope: !129, file: !13, line: 50, type: !7)
!129 = distinct !DILexicalBlock(scope: !120, file: !13, line: 50, column: 5)
!130 = distinct !DISubprogram(name: "bogo_sort", scope: !13, file: !13, line: 56, type: !91, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!131 = !DILocalVariable(name: "arr", arg: 1, scope: !130, file: !13, line: 56, type: !6)
!132 = !DILocation(line: 56, column: 21, scope: !130)
!133 = !DILocalVariable(name: "n", arg: 2, scope: !130, file: !13, line: 56, type: !7)
!134 = !DILocation(line: 56, column: 30, scope: !130)
!135 = !DILocation(line: 57, column: 23, scope: !130)
!136 = !DILocation(line: 57, column: 28, scope: !130)
!137 = !DILocation(line: 57, column: 13, scope: !130)
!138 = !DILocation(line: 57, column: 12, scope: !130)
!139 = !DILocation(line: 58, column: 17, scope: !140)
!140 = distinct !DILexicalBlock(scope: !130, file: !13, line: 57, column: 32)
!141 = !DILocation(line: 58, column: 22, scope: !140)
!142 = !DILocation(line: 58, column: 9, scope: !140)
!143 = !DILocation(line: 60, column: 1, scope: !130)
!144 = !DILocalVariable(name: "arr", arg: 1, scope: !145, file: !13, line: 56, type: !6)
!145 = distinct !DISubprogram(name: "bogo_sort", scope: !13, file: !13, line: 56, type: !91, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !146, retainedNodes: !4)
!146 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !147, splitDebugInlining: false, nameTableKind: None)
!147 = !{!148, !150}
!148 = !DIGlobalVariableExpression(var: !149, expr: !DIExpression())
!149 = distinct !DIGlobalVariable(name: "result", scope: !146, file: !13, line: 17, type: !7, isLocal: false, isDefinition: true)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(name: "rand_seed", scope: !146, file: !13, line: 25, type: !9, isLocal: false, isDefinition: true)
!152 = !DILocalVariable(name: "n", arg: 2, scope: !145, file: !13, line: 56, type: !7)
!153 = distinct !DISubprogram(name: "main", scope: !13, file: !13, line: 62, type: !154, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!154 = !DISubroutineType(types: !155)
!155 = !{!7, !7, !156}
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !157, size: 64)
!157 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 64)
!158 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!159 = !DILocalVariable(name: "argc", arg: 1, scope: !153, file: !13, line: 62, type: !7)
!160 = !DILocation(line: 62, column: 14, scope: !153)
!161 = !DILocalVariable(name: "argv", arg: 2, scope: !153, file: !13, line: 62, type: !156)
!162 = !DILocation(line: 62, column: 26, scope: !153)
!163 = !DILocation(line: 63, column: 9, scope: !164)
!164 = distinct !DILexicalBlock(scope: !153, file: !13, line: 63, column: 9)
!165 = !DILocation(line: 63, column: 14, scope: !164)
!166 = !DILocation(line: 64, column: 9, scope: !167)
!167 = distinct !DILexicalBlock(scope: !164, file: !13, line: 63, column: 20)
!168 = !DILocalVariable(name: "n", scope: !153, file: !13, line: 67, type: !7)
!169 = !DILocation(line: 67, column: 9, scope: !153)
!170 = !DILocation(line: 67, column: 13, scope: !153)
!171 = !DILocation(line: 67, column: 18, scope: !153)
!172 = !DILocalVariable(name: "data", scope: !153, file: !13, line: 68, type: !6)
!173 = !DILocation(line: 68, column: 10, scope: !153)
!174 = !DILocation(line: 68, column: 46, scope: !153)
!175 = !DILocation(line: 68, column: 31, scope: !153)
!176 = !DILocation(line: 68, column: 48, scope: !153)
!177 = !DILocation(line: 68, column: 24, scope: !153)
!178 = !DILocation(line: 68, column: 17, scope: !153)
!179 = !DILocation(line: 69, column: 10, scope: !180)
!180 = distinct !DILexicalBlock(scope: !153, file: !13, line: 69, column: 9)
!181 = !DILocation(line: 69, column: 16, scope: !180)
!182 = !DILocalVariable(name: "i", scope: !183, file: !13, line: 71, type: !7)
!183 = distinct !DILexicalBlock(scope: !153, file: !13, line: 71, column: 5)
!184 = !DILocation(line: 71, column: 14, scope: !183)
!185 = !DILocation(line: 71, column: 21, scope: !186)
!186 = distinct !DILexicalBlock(scope: !183, file: !13, line: 71, column: 5)
!187 = !DILocation(line: 71, column: 25, scope: !186)
!188 = !DILocation(line: 71, column: 23, scope: !186)
!189 = !DILocation(line: 72, column: 24, scope: !190)
!190 = distinct !DILexicalBlock(scope: !186, file: !13, line: 71, column: 33)
!191 = !DILocation(line: 72, column: 29, scope: !190)
!192 = !DILocation(line: 72, column: 31, scope: !190)
!193 = !DILocation(line: 72, column: 19, scope: !190)
!194 = !DILocation(line: 72, column: 9, scope: !190)
!195 = !DILocation(line: 72, column: 14, scope: !190)
!196 = !DILocation(line: 72, column: 17, scope: !190)
!197 = !DILocation(line: 71, column: 28, scope: !186)
!198 = !DILocation(line: 75, column: 32, scope: !153)
!199 = !DILocation(line: 75, column: 5, scope: !153)
!200 = !DILocation(line: 77, column: 15, scope: !153)
!201 = !DILocation(line: 77, column: 21, scope: !153)
!202 = !DILocation(line: 77, column: 5, scope: !153)
!203 = !DILocation(line: 79, column: 14, scope: !153)
!204 = !DILocation(line: 79, column: 12, scope: !153)
!205 = !DILocation(line: 81, column: 10, scope: !153)
!206 = !DILocation(line: 81, column: 5, scope: !153)
!207 = !DILocation(line: 83, column: 5, scope: !153)
!208 = !DILocation(line: 84, column: 5, scope: !153)
!209 = !DILocation(line: 85, column: 1, scope: !153)
!210 = !DILocalVariable(name: "argc", arg: 1, scope: !211, file: !13, line: 62, type: !7)
!211 = distinct !DISubprogram(name: "main", scope: !13, file: !13, line: 62, type: !154, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !212, retainedNodes: !4)
!212 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !213, splitDebugInlining: false, nameTableKind: None)
!213 = !{!214, !216}
!214 = !DIGlobalVariableExpression(var: !215, expr: !DIExpression())
!215 = distinct !DIGlobalVariable(name: "result", scope: !212, file: !13, line: 17, type: !7, isLocal: false, isDefinition: true)
!216 = !DIGlobalVariableExpression(var: !217, expr: !DIExpression())
!217 = distinct !DIGlobalVariable(name: "rand_seed", scope: !212, file: !13, line: 25, type: !9, isLocal: false, isDefinition: true)
!218 = !DILocalVariable(name: "argv", arg: 2, scope: !211, file: !13, line: 62, type: !156)

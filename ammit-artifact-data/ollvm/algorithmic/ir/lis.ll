; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lis.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lis.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @max(i32 %a, i32 %b) #0 !dbg !14 {
entry:
  %cmp.reg2mem = alloca i1
  %b.addr.reg2mem = alloca i32*
  %a.addr.reg2mem = alloca i32*
  %.reg2mem2 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 0, 1
  %3 = add i32 %0, %2
  %4 = sub i32 %0, 1
  %5 = mul i32 %0, %3
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  store i1 %7, i1* %.reg2mem
  %8 = icmp slt i32 %1, 10
  store i1 %8, i1* %.reg2mem2
  %switchVar = alloca i32
  store i32 -1311899012, i32* %switchVar
  %cond.reg2mem = alloca i32
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -1311899012, label %first
    i32 1783149760, label %originalBB
    i32 -1839698473, label %originalBBpart2
    i32 -1416647134, label %cond.true
    i32 -443422147, label %cond.false
    i32 -282533397, label %cond.end
    i32 495224227, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload3 = load volatile i1, i1* %.reg2mem2
  %9 = xor i1 %.reload, true
  %10 = xor i1 %.reload3, true
  %11 = xor i1 true, true
  %12 = and i1 %9, true
  %13 = and i1 %.reload, %11
  %14 = and i1 %10, true
  %15 = and i1 %.reload3, %11
  %16 = or i1 %12, %13
  %17 = or i1 %14, %15
  %18 = xor i1 %16, %17
  %19 = or i1 %9, %10
  %20 = xor i1 %19, true
  %21 = or i1 true, %11
  %22 = and i1 %20, %21
  %23 = or i1 %18, %22
  %24 = or i1 %.reload, %.reload3
  %25 = select i1 %23, i32 1783149760, i32 495224227
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %a.addr = alloca i32, align 4
  store i32* %a.addr, i32** %a.addr.reg2mem
  %b.addr = alloca i32, align 4
  store i32* %b.addr, i32** %b.addr.reg2mem
  %a.addr.reload5 = load volatile i32*, i32** %a.addr.reg2mem
  store i32 %a, i32* %a.addr.reload5, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  %b.addr.reload7 = load volatile i32*, i32** %b.addr.reg2mem
  store i32 %b, i32* %b.addr.reload7, align 4
  call void @llvm.dbg.declare(metadata i32* %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  %a.addr.reload4 = load volatile i32*, i32** %a.addr.reg2mem
  %26 = load i32, i32* %a.addr.reload4, align 4, !dbg !21
  %b.addr.reload6 = load volatile i32*, i32** %b.addr.reg2mem
  %27 = load i32, i32* %b.addr.reload6, align 4, !dbg !22
  %cmp = icmp sgt i32 %26, %27, !dbg !23
  store i1 %cmp, i1* %cmp.reg2mem
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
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
  %41 = select i1 %39, i32 -1839698473, i32 495224227
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %42 = select i1 %cmp.reload, i32 -1416647134, i32 -443422147
  store i32 %42, i32* %switchVar
  br label %loopEnd

cond.true:                                        ; preds = %loopEntry
  %a.addr.reload = load volatile i32*, i32** %a.addr.reg2mem
  %43 = load i32, i32* %a.addr.reload, align 4, !dbg !24
  store i32 -282533397, i32* %switchVar
  store i32 %43, i32* %cond.reg2mem
  br label %loopEnd

cond.false:                                       ; preds = %loopEntry
  %b.addr.reload = load volatile i32*, i32** %b.addr.reg2mem
  %44 = load i32, i32* %b.addr.reload, align 4, !dbg !25
  store i32 -282533397, i32* %switchVar
  store i32 %44, i32* %cond.reg2mem
  br label %loopEnd

cond.end:                                         ; preds = %loopEntry
  %cond.reload = load i32, i32* %cond.reg2mem
  ret i32 %cond.reload, !dbg !26

originalBBalteredBB:                              ; preds = %loopEntry
  %a.addralteredBB = alloca i32, align 4
  %b.addralteredBB = alloca i32, align 4
  store i32 %a, i32* %a.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addralteredBB, metadata !27, metadata !DIExpression()), !dbg !18
  store i32 %b, i32* %b.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %b.addralteredBB, metadata !33, metadata !DIExpression()), !dbg !20
  %45 = load i32, i32* %a.addralteredBB, align 4, !dbg !21
  %46 = load i32, i32* %b.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sgt i32 %45, %46, !dbg !23
  store i32 1783149760, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %cond.false, %cond.true, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !34 {
entry:
  %cmp56.reg2mem = alloca i1
  %cmp34.reg2mem = alloca i1
  %cmp20.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %lis = alloca i32*, align 8
  %i = alloca i32, align 4
  %i14 = alloca i32, align 4
  %j = alloca i32, align 4
  %max_len = alloca i32, align 4
  %i49 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !40, metadata !DIExpression()), !dbg !41
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !42, metadata !DIExpression()), !dbg !43
  %0 = load i32, i32* %argc.addr, align 4, !dbg !44
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 823763331, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar104 = load i32, i32* %switchVar
  switch i32 %switchVar104, label %switchDefault [
    i32 823763331, label %first
    i32 1990998709, label %if.then
    i32 -2004632836, label %originalBB
    i32 351804609, label %originalBBpart2
    i32 172679054, label %if.end
    i32 2110273786, label %lor.lhs.false
    i32 -1078287421, label %if.then5
    i32 -1446888964, label %if.end6
    i32 -370475160, label %for.cond
    i32 2089500848, label %for.body
    i32 539091726, label %for.inc
    i32 1556964114, label %for.end
    i32 72348559, label %for.cond15
    i32 512168760, label %for.body18
    i32 363797237, label %for.cond19
    i32 613783418, label %originalBB66
    i32 1950607370, label %originalBBpart268
    i32 -350828265, label %for.body22
    i32 -1323136359, label %land.lhs.true
    i32 1957104221, label %originalBB70
    i32 -78245366, label %originalBBpart279
    i32 834919984, label %if.then36
    i32 -786689048, label %originalBB81
    i32 -1530375558, label %originalBBpart286
    i32 -1537315147, label %if.end42
    i32 1858466230, label %for.inc43
    i32 706822367, label %for.end45
    i32 -685986611, label %for.inc46
    i32 -416300497, label %for.end48
    i32 -688602576, label %for.cond50
    i32 -427629479, label %for.body53
    i32 -1471675455, label %originalBB88
    i32 -261753616, label %originalBBpart290
    i32 -1845072689, label %if.then58
    i32 855551514, label %originalBB92
    i32 -1210875013, label %originalBBpart294
    i32 -1394278763, label %if.end61
    i32 1021355502, label %originalBB96
    i32 1907089972, label %originalBBpart298
    i32 1854094693, label %for.inc62
    i32 1419579543, label %for.end64
    i32 -1757070428, label %originalBB100
    i32 495673975, label %originalBBpart2102
    i32 1129758314, label %return
    i32 581363640, label %originalBBalteredBB
    i32 -84205722, label %originalBB66alteredBB
    i32 1345020547, label %originalBB70alteredBB
    i32 980839262, label %originalBB81alteredBB
    i32 1628962212, label %originalBB88alteredBB
    i32 1543913295, label %originalBB92alteredBB
    i32 1790704386, label %originalBB96alteredBB
    i32 -972845351, label %originalBB100alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !46
  %1 = select i1 %cmp, i32 1990998709, i32 172679054
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
  %4 = sub i32 %2, 2105731532
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 2105731532
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 -2004632836, i32 581363640
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !47
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
  %19 = add i32 %17, 1602466311
  %20 = sub i32 %19, 1
  %21 = sub i32 %20, 1602466311
  %22 = sub i32 %17, 1
  %23 = mul i32 %17, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %18, 10
  %27 = xor i1 %25, true
  %28 = xor i1 %26, true
  %29 = xor i1 true, true
  %30 = and i1 %27, true
  %31 = and i1 %25, %29
  %32 = and i1 %28, true
  %33 = and i1 %26, %29
  %34 = or i1 %30, %31
  %35 = or i1 %32, %33
  %36 = xor i1 %34, %35
  %37 = or i1 %27, %28
  %38 = xor i1 %37, true
  %39 = or i1 true, %29
  %40 = and i1 %38, %39
  %41 = or i1 %36, %40
  %42 = or i1 %25, %26
  %43 = select i1 %41, i32 351804609, i32 581363640
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1129758314, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !49, metadata !DIExpression()), !dbg !50
  %44 = load i32, i32* %argc.addr, align 4, !dbg !51
  %45 = add i32 %44, 1827020078
  %46 = sub i32 %45, 1
  %47 = sub i32 %46, 1827020078
  %sub = sub nsw i32 %44, 1, !dbg !52
  store i32 %47, i32* %n, align 4, !dbg !50
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !53, metadata !DIExpression()), !dbg !54
  %48 = load i32, i32* %n, align 4, !dbg !55
  %conv = sext i32 %48 to i64, !dbg !55
  %mul = mul i64 %conv, 4, !dbg !56
  %call = call i8* @malloc(i64 %mul), !dbg !57
  %49 = bitcast i8* %call to i32*, !dbg !58
  store i32* %49, i32** %arr, align 8, !dbg !54
  call void @llvm.dbg.declare(metadata i32** %lis, metadata !59, metadata !DIExpression()), !dbg !60
  %50 = load i32, i32* %n, align 4, !dbg !61
  %conv1 = sext i32 %50 to i64, !dbg !61
  %mul2 = mul i64 %conv1, 4, !dbg !62
  %call3 = call i8* @malloc(i64 %mul2), !dbg !63
  %51 = bitcast i8* %call3 to i32*, !dbg !64
  store i32* %51, i32** %lis, align 8, !dbg !60
  %52 = load i32*, i32** %arr, align 8, !dbg !65
  %tobool = icmp ne i32* %52, null, !dbg !65
  %53 = select i1 %tobool, i32 2110273786, i32 -1078287421
  store i32 %53, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %54 = load i32*, i32** %lis, align 8, !dbg !67
  %tobool4 = icmp ne i32* %54, null, !dbg !67
  %55 = select i1 %tobool4, i32 -1446888964, i32 -1078287421
  store i32 %55, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !68
  store i32 1129758314, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !70, metadata !DIExpression()), !dbg !72
  store i32 0, i32* %i, align 4, !dbg !72
  store i32 -370475160, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %56 = load i32, i32* %i, align 4, !dbg !73
  %57 = load i32, i32* %n, align 4, !dbg !75
  %cmp7 = icmp slt i32 %56, %57, !dbg !76
  %58 = select i1 %cmp7, i32 2089500848, i32 1556964114
  store i32 %58, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %59 = load i8**, i8*** %argv.addr, align 8, !dbg !77
  %60 = load i32, i32* %i, align 4, !dbg !79
  %61 = sub i32 %60, -1101993110
  %62 = add i32 %61, 1
  %63 = add i32 %62, -1101993110
  %add = add nsw i32 %60, 1, !dbg !80
  %idxprom = sext i32 %63 to i64, !dbg !77
  %arrayidx = getelementptr inbounds i8*, i8** %59, i64 %idxprom, !dbg !77
  %64 = load i8*, i8** %arrayidx, align 8, !dbg !77
  %call9 = call i32 @atoi(i8* %64), !dbg !81
  %65 = load i32*, i32** %arr, align 8, !dbg !82
  %66 = load i32, i32* %i, align 4, !dbg !83
  %idxprom10 = sext i32 %66 to i64, !dbg !82
  %arrayidx11 = getelementptr inbounds i32, i32* %65, i64 %idxprom10, !dbg !82
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !84
  %67 = load i32*, i32** %lis, align 8, !dbg !85
  %68 = load i32, i32* %i, align 4, !dbg !86
  %idxprom12 = sext i32 %68 to i64, !dbg !85
  %arrayidx13 = getelementptr inbounds i32, i32* %67, i64 %idxprom12, !dbg !85
  store i32 1, i32* %arrayidx13, align 4, !dbg !87
  store i32 539091726, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %69 = load i32, i32* %i, align 4, !dbg !88
  %70 = sub i32 %69, 1573616799
  %71 = add i32 %70, 1
  %72 = add i32 %71, 1573616799
  %inc = add nsw i32 %69, 1, !dbg !88
  store i32 %72, i32* %i, align 4, !dbg !88
  store i32 -370475160, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i14, metadata !89, metadata !DIExpression()), !dbg !91
  store i32 1, i32* %i14, align 4, !dbg !91
  store i32 72348559, i32* %switchVar
  br label %loopEnd

for.cond15:                                       ; preds = %loopEntry
  %73 = load i32, i32* %i14, align 4, !dbg !92
  %74 = load i32, i32* %n, align 4, !dbg !94
  %cmp16 = icmp slt i32 %73, %74, !dbg !95
  %75 = select i1 %cmp16, i32 512168760, i32 -416300497
  store i32 %75, i32* %switchVar
  br label %loopEnd

for.body18:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !96, metadata !DIExpression()), !dbg !99
  store i32 0, i32* %j, align 4, !dbg !99
  store i32 363797237, i32* %switchVar
  br label %loopEnd

for.cond19:                                       ; preds = %loopEntry
  %76 = load i32, i32* @x.1
  %77 = load i32, i32* @y.2
  %78 = add i32 %76, -1392212476
  %79 = sub i32 %78, 1
  %80 = sub i32 %79, -1392212476
  %81 = sub i32 %76, 1
  %82 = mul i32 %76, %80
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %77, 10
  %86 = xor i1 %84, true
  %87 = xor i1 %85, true
  %88 = xor i1 true, true
  %89 = and i1 %86, true
  %90 = and i1 %84, %88
  %91 = and i1 %87, true
  %92 = and i1 %85, %88
  %93 = or i1 %89, %90
  %94 = or i1 %91, %92
  %95 = xor i1 %93, %94
  %96 = or i1 %86, %87
  %97 = xor i1 %96, true
  %98 = or i1 true, %88
  %99 = and i1 %97, %98
  %100 = or i1 %95, %99
  %101 = or i1 %84, %85
  %102 = select i1 %100, i32 613783418, i32 -84205722
  store i32 %102, i32* %switchVar
  br label %loopEnd

originalBB66:                                     ; preds = %loopEntry
  %103 = load i32, i32* %j, align 4, !dbg !100
  %104 = load i32, i32* %i14, align 4, !dbg !102
  %cmp20 = icmp slt i32 %103, %104, !dbg !103
  store i1 %cmp20, i1* %cmp20.reg2mem
  %105 = load i32, i32* @x.1
  %106 = load i32, i32* @y.2
  %107 = sub i32 %105, -501596203
  %108 = sub i32 %107, 1
  %109 = add i32 %108, -501596203
  %110 = sub i32 %105, 1
  %111 = mul i32 %105, %109
  %112 = urem i32 %111, 2
  %113 = icmp eq i32 %112, 0
  %114 = icmp slt i32 %106, 10
  %115 = and i1 %113, %114
  %116 = xor i1 %113, %114
  %117 = or i1 %115, %116
  %118 = or i1 %113, %114
  %119 = select i1 %117, i32 1950607370, i32 -84205722
  store i32 %119, i32* %switchVar
  br label %loopEnd

originalBBpart268:                                ; preds = %loopEntry
  %cmp20.reload = load volatile i1, i1* %cmp20.reg2mem
  %120 = select i1 %cmp20.reload, i32 -350828265, i32 706822367
  store i32 %120, i32* %switchVar
  br label %loopEnd

for.body22:                                       ; preds = %loopEntry
  %121 = load i32*, i32** %arr, align 8, !dbg !104
  %122 = load i32, i32* %i14, align 4, !dbg !107
  %idxprom23 = sext i32 %122 to i64, !dbg !104
  %arrayidx24 = getelementptr inbounds i32, i32* %121, i64 %idxprom23, !dbg !104
  %123 = load i32, i32* %arrayidx24, align 4, !dbg !104
  %124 = load i32*, i32** %arr, align 8, !dbg !108
  %125 = load i32, i32* %j, align 4, !dbg !109
  %idxprom25 = sext i32 %125 to i64, !dbg !108
  %arrayidx26 = getelementptr inbounds i32, i32* %124, i64 %idxprom25, !dbg !108
  %126 = load i32, i32* %arrayidx26, align 4, !dbg !108
  %cmp27 = icmp sgt i32 %123, %126, !dbg !110
  %127 = select i1 %cmp27, i32 -1323136359, i32 -1537315147
  store i32 %127, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %128 = load i32, i32* @x.1
  %129 = load i32, i32* @y.2
  %130 = add i32 %128, 1803969173
  %131 = sub i32 %130, 1
  %132 = sub i32 %131, 1803969173
  %133 = sub i32 %128, 1
  %134 = mul i32 %128, %132
  %135 = urem i32 %134, 2
  %136 = icmp eq i32 %135, 0
  %137 = icmp slt i32 %129, 10
  %138 = xor i1 %136, true
  %139 = xor i1 %137, true
  %140 = xor i1 true, true
  %141 = and i1 %138, true
  %142 = and i1 %136, %140
  %143 = and i1 %139, true
  %144 = and i1 %137, %140
  %145 = or i1 %141, %142
  %146 = or i1 %143, %144
  %147 = xor i1 %145, %146
  %148 = or i1 %138, %139
  %149 = xor i1 %148, true
  %150 = or i1 true, %140
  %151 = and i1 %149, %150
  %152 = or i1 %147, %151
  %153 = or i1 %136, %137
  %154 = select i1 %152, i32 1957104221, i32 1345020547
  store i32 %154, i32* %switchVar
  br label %loopEnd

originalBB70:                                     ; preds = %loopEntry
  %155 = load i32*, i32** %lis, align 8, !dbg !111
  %156 = load i32, i32* %i14, align 4, !dbg !112
  %idxprom29 = sext i32 %156 to i64, !dbg !111
  %arrayidx30 = getelementptr inbounds i32, i32* %155, i64 %idxprom29, !dbg !111
  %157 = load i32, i32* %arrayidx30, align 4, !dbg !111
  %158 = load i32*, i32** %lis, align 8, !dbg !113
  %159 = load i32, i32* %j, align 4, !dbg !114
  %idxprom31 = sext i32 %159 to i64, !dbg !113
  %arrayidx32 = getelementptr inbounds i32, i32* %158, i64 %idxprom31, !dbg !113
  %160 = load i32, i32* %arrayidx32, align 4, !dbg !113
  %161 = sub i32 0, %160
  %162 = sub i32 0, 1
  %163 = add i32 %161, %162
  %164 = sub i32 0, %163
  %add33 = add nsw i32 %160, 1, !dbg !115
  %cmp34 = icmp slt i32 %157, %164, !dbg !116
  store i1 %cmp34, i1* %cmp34.reg2mem
  %165 = load i32, i32* @x.1
  %166 = load i32, i32* @y.2
  %167 = sub i32 0, 1
  %168 = add i32 %165, %167
  %169 = sub i32 %165, 1
  %170 = mul i32 %165, %168
  %171 = urem i32 %170, 2
  %172 = icmp eq i32 %171, 0
  %173 = icmp slt i32 %166, 10
  %174 = xor i1 %172, true
  %175 = xor i1 %173, true
  %176 = xor i1 false, true
  %177 = and i1 %174, false
  %178 = and i1 %172, %176
  %179 = and i1 %175, false
  %180 = and i1 %173, %176
  %181 = or i1 %177, %178
  %182 = or i1 %179, %180
  %183 = xor i1 %181, %182
  %184 = or i1 %174, %175
  %185 = xor i1 %184, true
  %186 = or i1 false, %176
  %187 = and i1 %185, %186
  %188 = or i1 %183, %187
  %189 = or i1 %172, %173
  %190 = select i1 %188, i32 -78245366, i32 1345020547
  store i32 %190, i32* %switchVar
  br label %loopEnd

originalBBpart279:                                ; preds = %loopEntry
  %cmp34.reload = load volatile i1, i1* %cmp34.reg2mem
  %191 = select i1 %cmp34.reload, i32 834919984, i32 -1537315147
  store i32 %191, i32* %switchVar
  br label %loopEnd

if.then36:                                        ; preds = %loopEntry
  %192 = load i32, i32* @x.1
  %193 = load i32, i32* @y.2
  %194 = sub i32 %192, 466160578
  %195 = sub i32 %194, 1
  %196 = add i32 %195, 466160578
  %197 = sub i32 %192, 1
  %198 = mul i32 %192, %196
  %199 = urem i32 %198, 2
  %200 = icmp eq i32 %199, 0
  %201 = icmp slt i32 %193, 10
  %202 = and i1 %200, %201
  %203 = xor i1 %200, %201
  %204 = or i1 %202, %203
  %205 = or i1 %200, %201
  %206 = select i1 %204, i32 -786689048, i32 980839262
  store i32 %206, i32* %switchVar
  br label %loopEnd

originalBB81:                                     ; preds = %loopEntry
  %207 = load i32*, i32** %lis, align 8, !dbg !117
  %208 = load i32, i32* %j, align 4, !dbg !119
  %idxprom37 = sext i32 %208 to i64, !dbg !117
  %arrayidx38 = getelementptr inbounds i32, i32* %207, i64 %idxprom37, !dbg !117
  %209 = load i32, i32* %arrayidx38, align 4, !dbg !117
  %210 = sub i32 0, 1
  %211 = sub i32 %209, %210
  %add39 = add nsw i32 %209, 1, !dbg !120
  %212 = load i32*, i32** %lis, align 8, !dbg !121
  %213 = load i32, i32* %i14, align 4, !dbg !122
  %idxprom40 = sext i32 %213 to i64, !dbg !121
  %arrayidx41 = getelementptr inbounds i32, i32* %212, i64 %idxprom40, !dbg !121
  store i32 %211, i32* %arrayidx41, align 4, !dbg !123
  %214 = load i32, i32* @x.1
  %215 = load i32, i32* @y.2
  %216 = sub i32 0, 1
  %217 = add i32 %214, %216
  %218 = sub i32 %214, 1
  %219 = mul i32 %214, %217
  %220 = urem i32 %219, 2
  %221 = icmp eq i32 %220, 0
  %222 = icmp slt i32 %215, 10
  %223 = and i1 %221, %222
  %224 = xor i1 %221, %222
  %225 = or i1 %223, %224
  %226 = or i1 %221, %222
  %227 = select i1 %225, i32 -1530375558, i32 980839262
  store i32 %227, i32* %switchVar
  br label %loopEnd

originalBBpart286:                                ; preds = %loopEntry
  store i32 -1537315147, i32* %switchVar
  br label %loopEnd

if.end42:                                         ; preds = %loopEntry
  store i32 1858466230, i32* %switchVar
  br label %loopEnd

for.inc43:                                        ; preds = %loopEntry
  %228 = load i32, i32* %j, align 4, !dbg !124
  %229 = sub i32 0, %228
  %230 = sub i32 0, 1
  %231 = add i32 %229, %230
  %232 = sub i32 0, %231
  %inc44 = add nsw i32 %228, 1, !dbg !124
  store i32 %232, i32* %j, align 4, !dbg !124
  store i32 363797237, i32* %switchVar
  br label %loopEnd

for.end45:                                        ; preds = %loopEntry
  store i32 -685986611, i32* %switchVar
  br label %loopEnd

for.inc46:                                        ; preds = %loopEntry
  %233 = load i32, i32* %i14, align 4, !dbg !125
  %234 = sub i32 %233, -1418841611
  %235 = add i32 %234, 1
  %236 = add i32 %235, -1418841611
  %inc47 = add nsw i32 %233, 1, !dbg !125
  store i32 %236, i32* %i14, align 4, !dbg !125
  store i32 72348559, i32* %switchVar
  br label %loopEnd

for.end48:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %max_len, metadata !126, metadata !DIExpression()), !dbg !127
  store i32 0, i32* %max_len, align 4, !dbg !127
  call void @llvm.dbg.declare(metadata i32* %i49, metadata !128, metadata !DIExpression()), !dbg !130
  store i32 0, i32* %i49, align 4, !dbg !130
  store i32 -688602576, i32* %switchVar
  br label %loopEnd

for.cond50:                                       ; preds = %loopEntry
  %237 = load i32, i32* %i49, align 4, !dbg !131
  %238 = load i32, i32* %n, align 4, !dbg !133
  %cmp51 = icmp slt i32 %237, %238, !dbg !134
  %239 = select i1 %cmp51, i32 -427629479, i32 1419579543
  store i32 %239, i32* %switchVar
  br label %loopEnd

for.body53:                                       ; preds = %loopEntry
  %240 = load i32, i32* @x.1
  %241 = load i32, i32* @y.2
  %242 = sub i32 %240, 1371700818
  %243 = sub i32 %242, 1
  %244 = add i32 %243, 1371700818
  %245 = sub i32 %240, 1
  %246 = mul i32 %240, %244
  %247 = urem i32 %246, 2
  %248 = icmp eq i32 %247, 0
  %249 = icmp slt i32 %241, 10
  %250 = and i1 %248, %249
  %251 = xor i1 %248, %249
  %252 = or i1 %250, %251
  %253 = or i1 %248, %249
  %254 = select i1 %252, i32 -1471675455, i32 1628962212
  store i32 %254, i32* %switchVar
  br label %loopEnd

originalBB88:                                     ; preds = %loopEntry
  %255 = load i32*, i32** %lis, align 8, !dbg !135
  %256 = load i32, i32* %i49, align 4, !dbg !138
  %idxprom54 = sext i32 %256 to i64, !dbg !135
  %arrayidx55 = getelementptr inbounds i32, i32* %255, i64 %idxprom54, !dbg !135
  %257 = load i32, i32* %arrayidx55, align 4, !dbg !135
  %258 = load i32, i32* %max_len, align 4, !dbg !139
  %cmp56 = icmp sgt i32 %257, %258, !dbg !140
  store i1 %cmp56, i1* %cmp56.reg2mem
  %259 = load i32, i32* @x.1
  %260 = load i32, i32* @y.2
  %261 = sub i32 %259, -1016892471
  %262 = sub i32 %261, 1
  %263 = add i32 %262, -1016892471
  %264 = sub i32 %259, 1
  %265 = mul i32 %259, %263
  %266 = urem i32 %265, 2
  %267 = icmp eq i32 %266, 0
  %268 = icmp slt i32 %260, 10
  %269 = xor i1 %267, true
  %270 = xor i1 %268, true
  %271 = xor i1 true, true
  %272 = and i1 %269, true
  %273 = and i1 %267, %271
  %274 = and i1 %270, true
  %275 = and i1 %268, %271
  %276 = or i1 %272, %273
  %277 = or i1 %274, %275
  %278 = xor i1 %276, %277
  %279 = or i1 %269, %270
  %280 = xor i1 %279, true
  %281 = or i1 true, %271
  %282 = and i1 %280, %281
  %283 = or i1 %278, %282
  %284 = or i1 %267, %268
  %285 = select i1 %283, i32 -261753616, i32 1628962212
  store i32 %285, i32* %switchVar
  br label %loopEnd

originalBBpart290:                                ; preds = %loopEntry
  %cmp56.reload = load volatile i1, i1* %cmp56.reg2mem
  %286 = select i1 %cmp56.reload, i32 -1845072689, i32 -1394278763
  store i32 %286, i32* %switchVar
  br label %loopEnd

if.then58:                                        ; preds = %loopEntry
  %287 = load i32, i32* @x.1
  %288 = load i32, i32* @y.2
  %289 = sub i32 0, 1
  %290 = add i32 %287, %289
  %291 = sub i32 %287, 1
  %292 = mul i32 %287, %290
  %293 = urem i32 %292, 2
  %294 = icmp eq i32 %293, 0
  %295 = icmp slt i32 %288, 10
  %296 = xor i1 %294, true
  %297 = xor i1 %295, true
  %298 = xor i1 true, true
  %299 = and i1 %296, true
  %300 = and i1 %294, %298
  %301 = and i1 %297, true
  %302 = and i1 %295, %298
  %303 = or i1 %299, %300
  %304 = or i1 %301, %302
  %305 = xor i1 %303, %304
  %306 = or i1 %296, %297
  %307 = xor i1 %306, true
  %308 = or i1 true, %298
  %309 = and i1 %307, %308
  %310 = or i1 %305, %309
  %311 = or i1 %294, %295
  %312 = select i1 %310, i32 855551514, i32 1543913295
  store i32 %312, i32* %switchVar
  br label %loopEnd

originalBB92:                                     ; preds = %loopEntry
  %313 = load i32*, i32** %lis, align 8, !dbg !141
  %314 = load i32, i32* %i49, align 4, !dbg !143
  %idxprom59 = sext i32 %314 to i64, !dbg !141
  %arrayidx60 = getelementptr inbounds i32, i32* %313, i64 %idxprom59, !dbg !141
  %315 = load i32, i32* %arrayidx60, align 4, !dbg !141
  store i32 %315, i32* %max_len, align 4, !dbg !144
  %316 = load i32, i32* @x.1
  %317 = load i32, i32* @y.2
  %318 = sub i32 %316, 1077824759
  %319 = sub i32 %318, 1
  %320 = add i32 %319, 1077824759
  %321 = sub i32 %316, 1
  %322 = mul i32 %316, %320
  %323 = urem i32 %322, 2
  %324 = icmp eq i32 %323, 0
  %325 = icmp slt i32 %317, 10
  %326 = and i1 %324, %325
  %327 = xor i1 %324, %325
  %328 = or i1 %326, %327
  %329 = or i1 %324, %325
  %330 = select i1 %328, i32 -1210875013, i32 1543913295
  store i32 %330, i32* %switchVar
  br label %loopEnd

originalBBpart294:                                ; preds = %loopEntry
  store i32 -1394278763, i32* %switchVar
  br label %loopEnd

if.end61:                                         ; preds = %loopEntry
  %331 = load i32, i32* @x.1
  %332 = load i32, i32* @y.2
  %333 = add i32 %331, 964969879
  %334 = sub i32 %333, 1
  %335 = sub i32 %334, 964969879
  %336 = sub i32 %331, 1
  %337 = mul i32 %331, %335
  %338 = urem i32 %337, 2
  %339 = icmp eq i32 %338, 0
  %340 = icmp slt i32 %332, 10
  %341 = xor i1 %339, true
  %342 = xor i1 %340, true
  %343 = xor i1 true, true
  %344 = and i1 %341, true
  %345 = and i1 %339, %343
  %346 = and i1 %342, true
  %347 = and i1 %340, %343
  %348 = or i1 %344, %345
  %349 = or i1 %346, %347
  %350 = xor i1 %348, %349
  %351 = or i1 %341, %342
  %352 = xor i1 %351, true
  %353 = or i1 true, %343
  %354 = and i1 %352, %353
  %355 = or i1 %350, %354
  %356 = or i1 %339, %340
  %357 = select i1 %355, i32 1021355502, i32 1790704386
  store i32 %357, i32* %switchVar
  br label %loopEnd

originalBB96:                                     ; preds = %loopEntry
  %358 = load i32, i32* @x.1
  %359 = load i32, i32* @y.2
  %360 = sub i32 %358, 1010585500
  %361 = sub i32 %360, 1
  %362 = add i32 %361, 1010585500
  %363 = sub i32 %358, 1
  %364 = mul i32 %358, %362
  %365 = urem i32 %364, 2
  %366 = icmp eq i32 %365, 0
  %367 = icmp slt i32 %359, 10
  %368 = and i1 %366, %367
  %369 = xor i1 %366, %367
  %370 = or i1 %368, %369
  %371 = or i1 %366, %367
  %372 = select i1 %370, i32 1907089972, i32 1790704386
  store i32 %372, i32* %switchVar
  br label %loopEnd

originalBBpart298:                                ; preds = %loopEntry
  store i32 1854094693, i32* %switchVar
  br label %loopEnd

for.inc62:                                        ; preds = %loopEntry
  %373 = load i32, i32* %i49, align 4, !dbg !145
  %374 = sub i32 0, 1
  %375 = sub i32 %373, %374
  %inc63 = add nsw i32 %373, 1, !dbg !145
  store i32 %375, i32* %i49, align 4, !dbg !145
  store i32 -688602576, i32* %switchVar
  br label %loopEnd

for.end64:                                        ; preds = %loopEntry
  %376 = load i32, i32* @x.1
  %377 = load i32, i32* @y.2
  %378 = sub i32 0, 1
  %379 = add i32 %376, %378
  %380 = sub i32 %376, 1
  %381 = mul i32 %376, %379
  %382 = urem i32 %381, 2
  %383 = icmp eq i32 %382, 0
  %384 = icmp slt i32 %377, 10
  %385 = and i1 %383, %384
  %386 = xor i1 %383, %384
  %387 = or i1 %385, %386
  %388 = or i1 %383, %384
  %389 = select i1 %387, i32 -1757070428, i32 -972845351
  store i32 %389, i32* %switchVar
  br label %loopEnd

originalBB100:                                    ; preds = %loopEntry
  %390 = load i32, i32* %max_len, align 4, !dbg !146
  store i32 %390, i32* @result, align 4, !dbg !147
  %391 = load i32*, i32** %arr, align 8, !dbg !148
  %392 = bitcast i32* %391 to i8*, !dbg !148
  call void @free(i8* %392), !dbg !149
  %393 = load i32*, i32** %lis, align 8, !dbg !150
  %394 = bitcast i32* %393 to i8*, !dbg !150
  call void @free(i8* %394), !dbg !151
  %call65 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !152
  store i32 0, i32* %retval, align 4, !dbg !153
  %395 = load i32, i32* @x.1
  %396 = load i32, i32* @y.2
  %397 = sub i32 %395, 1902576613
  %398 = sub i32 %397, 1
  %399 = add i32 %398, 1902576613
  %400 = sub i32 %395, 1
  %401 = mul i32 %395, %399
  %402 = urem i32 %401, 2
  %403 = icmp eq i32 %402, 0
  %404 = icmp slt i32 %396, 10
  %405 = xor i1 %403, true
  %406 = xor i1 %404, true
  %407 = xor i1 false, true
  %408 = and i1 %405, false
  %409 = and i1 %403, %407
  %410 = and i1 %406, false
  %411 = and i1 %404, %407
  %412 = or i1 %408, %409
  %413 = or i1 %410, %411
  %414 = xor i1 %412, %413
  %415 = or i1 %405, %406
  %416 = xor i1 %415, true
  %417 = or i1 false, %407
  %418 = and i1 %416, %417
  %419 = or i1 %414, %418
  %420 = or i1 %403, %404
  %421 = select i1 %419, i32 495673975, i32 -972845351
  store i32 %421, i32* %switchVar
  br label %loopEnd

originalBBpart2102:                               ; preds = %loopEntry
  store i32 1129758314, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %422 = load i32, i32* %retval, align 4, !dbg !154
  ret i32 %422, !dbg !154

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !47
  store i32 -2004632836, i32* %switchVar
  br label %loopEnd

originalBB66alteredBB:                            ; preds = %loopEntry
  %423 = load i32, i32* %j, align 4, !dbg !100
  %424 = load i32, i32* %i14, align 4, !dbg !102
  %cmp20alteredBB = icmp slt i32 %423, %424, !dbg !103
  store i32 613783418, i32* %switchVar
  br label %loopEnd

originalBB70alteredBB:                            ; preds = %loopEntry
  %425 = load i32*, i32** %lis, align 8, !dbg !111
  %426 = load i32, i32* %i14, align 4, !dbg !112
  %idxprom29alteredBB = sext i32 %426 to i64, !dbg !111
  %arrayidx30alteredBB = getelementptr inbounds i32, i32* %425, i64 %idxprom29alteredBB, !dbg !111
  %427 = load i32, i32* %arrayidx30alteredBB, align 4, !dbg !111
  %428 = load i32*, i32** %lis, align 8, !dbg !113
  %429 = load i32, i32* %j, align 4, !dbg !114
  %idxprom31alteredBB = sext i32 %429 to i64, !dbg !113
  %arrayidx32alteredBB = getelementptr inbounds i32, i32* %428, i64 %idxprom31alteredBB, !dbg !113
  %430 = load i32, i32* %arrayidx32alteredBB, align 4, !dbg !113
  %_ = shl i32 %430, 1
  %_71 = shl i32 %430, 1
  %431 = sub i32 0, 1
  %432 = add i32 %430, %431
  %_72 = sub i32 %430, 1
  %gen = mul i32 %432, 1
  %433 = sub i32 0, -1452344879
  %434 = sub i32 %433, %430
  %435 = add i32 %434, -1452344879
  %_73 = sub i32 0, %430
  %436 = sub i32 0, %435
  %437 = sub i32 0, 1
  %438 = add i32 %436, %437
  %439 = sub i32 0, %438
  %gen74 = add i32 %435, 1
  %_75 = shl i32 %430, 1
  %440 = add i32 %430, 1275358820
  %441 = sub i32 %440, 1
  %442 = sub i32 %441, 1275358820
  %_76 = sub i32 %430, 1
  %gen77 = mul i32 %442, 1
  %443 = sub i32 0, 1
  %444 = sub i32 %430, %443
  %add33alteredBB = add nsw i32 %430, 1, !dbg !115
  %cmp34alteredBB = icmp slt i32 %427, %444, !dbg !116
  store i32 1957104221, i32* %switchVar
  br label %loopEnd

originalBB81alteredBB:                            ; preds = %loopEntry
  %445 = load i32*, i32** %lis, align 8, !dbg !117
  %446 = load i32, i32* %j, align 4, !dbg !119
  %idxprom37alteredBB = sext i32 %446 to i64, !dbg !117
  %arrayidx38alteredBB = getelementptr inbounds i32, i32* %445, i64 %idxprom37alteredBB, !dbg !117
  %447 = load i32, i32* %arrayidx38alteredBB, align 4, !dbg !117
  %_82 = shl i32 %447, 1
  %448 = add i32 %447, -5060508
  %449 = sub i32 %448, 1
  %450 = sub i32 %449, -5060508
  %_83 = sub i32 %447, 1
  %gen84 = mul i32 %450, 1
  %451 = sub i32 0, %447
  %452 = sub i32 0, 1
  %453 = add i32 %451, %452
  %454 = sub i32 0, %453
  %add39alteredBB = add nsw i32 %447, 1, !dbg !120
  %455 = load i32*, i32** %lis, align 8, !dbg !121
  %456 = load i32, i32* %i14, align 4, !dbg !122
  %idxprom40alteredBB = sext i32 %456 to i64, !dbg !121
  %arrayidx41alteredBB = getelementptr inbounds i32, i32* %455, i64 %idxprom40alteredBB, !dbg !121
  store i32 %454, i32* %arrayidx41alteredBB, align 4, !dbg !123
  store i32 -786689048, i32* %switchVar
  br label %loopEnd

originalBB88alteredBB:                            ; preds = %loopEntry
  %457 = load i32*, i32** %lis, align 8, !dbg !135
  %458 = load i32, i32* %i49, align 4, !dbg !138
  %idxprom54alteredBB = sext i32 %458 to i64, !dbg !135
  %arrayidx55alteredBB = getelementptr inbounds i32, i32* %457, i64 %idxprom54alteredBB, !dbg !135
  %459 = load i32, i32* %arrayidx55alteredBB, align 4, !dbg !135
  %460 = load i32, i32* %max_len, align 4, !dbg !139
  %cmp56alteredBB = icmp sgt i32 %459, %460, !dbg !140
  store i32 -1471675455, i32* %switchVar
  br label %loopEnd

originalBB92alteredBB:                            ; preds = %loopEntry
  %461 = load i32*, i32** %lis, align 8, !dbg !141
  %462 = load i32, i32* %i49, align 4, !dbg !143
  %idxprom59alteredBB = sext i32 %462 to i64, !dbg !141
  %arrayidx60alteredBB = getelementptr inbounds i32, i32* %461, i64 %idxprom59alteredBB, !dbg !141
  %463 = load i32, i32* %arrayidx60alteredBB, align 4, !dbg !141
  store i32 %463, i32* %max_len, align 4, !dbg !144
  store i32 855551514, i32* %switchVar
  br label %loopEnd

originalBB96alteredBB:                            ; preds = %loopEntry
  store i32 1021355502, i32* %switchVar
  br label %loopEnd

originalBB100alteredBB:                           ; preds = %loopEntry
  %464 = load i32, i32* %max_len, align 4, !dbg !146
  store i32 %464, i32* @result, align 4, !dbg !147
  %465 = load i32*, i32** %arr, align 8, !dbg !148
  %466 = bitcast i32* %465 to i8*, !dbg !148
  call void @free(i8* %466), !dbg !149
  %467 = load i32*, i32** %lis, align 8, !dbg !150
  %468 = bitcast i32* %467 to i8*, !dbg !150
  call void @free(i8* %468), !dbg !151
  %call65alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !152
  store i32 0, i32* %retval, align 4, !dbg !153
  store i32 -1757070428, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB100alteredBB, %originalBB96alteredBB, %originalBB92alteredBB, %originalBB88alteredBB, %originalBB81alteredBB, %originalBB70alteredBB, %originalBB66alteredBB, %originalBBalteredBB, %originalBBpart2102, %originalBB100, %for.end64, %for.inc62, %originalBBpart298, %originalBB96, %if.end61, %originalBBpart294, %originalBB92, %if.then58, %originalBBpart290, %originalBB88, %for.body53, %for.cond50, %for.end48, %for.inc46, %for.end45, %for.inc43, %if.end42, %originalBBpart286, %originalBB81, %if.then36, %originalBBpart279, %originalBB70, %land.lhs.true, %for.body22, %originalBBpart268, %originalBB66, %for.cond19, %for.body18, %for.cond15, %for.end, %for.inc, %for.body, %for.cond, %if.end6, %if.then5, %lor.lhs.false, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lis.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/lis.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "max", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !7}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 25, type: !7)
!18 = !DILocation(line: 25, column: 13, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 25, type: !7)
!20 = !DILocation(line: 25, column: 20, scope: !14)
!21 = !DILocation(line: 26, column: 13, scope: !14)
!22 = !DILocation(line: 26, column: 17, scope: !14)
!23 = !DILocation(line: 26, column: 15, scope: !14)
!24 = !DILocation(line: 26, column: 22, scope: !14)
!25 = !DILocation(line: 26, column: 26, scope: !14)
!26 = !DILocation(line: 26, column: 5, scope: !14)
!27 = !DILocalVariable(name: "a", arg: 1, scope: !28, file: !9, line: 25, type: !7)
!28 = distinct !DISubprogram(name: "max", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !29, retainedNodes: !4)
!29 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !30, splitDebugInlining: false, nameTableKind: None)
!30 = !{!31}
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "result", scope: !29, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!33 = !DILocalVariable(name: "b", arg: 2, scope: !28, file: !9, line: 25, type: !7)
!34 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 29, type: !35, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!35 = !DISubroutineType(types: !36)
!36 = !{!7, !7, !37}
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!39 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!40 = !DILocalVariable(name: "argc", arg: 1, scope: !34, file: !9, line: 29, type: !7)
!41 = !DILocation(line: 29, column: 14, scope: !34)
!42 = !DILocalVariable(name: "argv", arg: 2, scope: !34, file: !9, line: 29, type: !37)
!43 = !DILocation(line: 29, column: 26, scope: !34)
!44 = !DILocation(line: 30, column: 9, scope: !45)
!45 = distinct !DILexicalBlock(scope: !34, file: !9, line: 30, column: 9)
!46 = !DILocation(line: 30, column: 14, scope: !45)
!47 = !DILocation(line: 31, column: 9, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !9, line: 30, column: 20)
!49 = !DILocalVariable(name: "n", scope: !34, file: !9, line: 34, type: !7)
!50 = !DILocation(line: 34, column: 9, scope: !34)
!51 = !DILocation(line: 34, column: 13, scope: !34)
!52 = !DILocation(line: 34, column: 18, scope: !34)
!53 = !DILocalVariable(name: "arr", scope: !34, file: !9, line: 35, type: !6)
!54 = !DILocation(line: 35, column: 10, scope: !34)
!55 = !DILocation(line: 35, column: 30, scope: !34)
!56 = !DILocation(line: 35, column: 32, scope: !34)
!57 = !DILocation(line: 35, column: 23, scope: !34)
!58 = !DILocation(line: 35, column: 16, scope: !34)
!59 = !DILocalVariable(name: "lis", scope: !34, file: !9, line: 36, type: !6)
!60 = !DILocation(line: 36, column: 10, scope: !34)
!61 = !DILocation(line: 36, column: 30, scope: !34)
!62 = !DILocation(line: 36, column: 32, scope: !34)
!63 = !DILocation(line: 36, column: 23, scope: !34)
!64 = !DILocation(line: 36, column: 16, scope: !34)
!65 = !DILocation(line: 37, column: 10, scope: !66)
!66 = distinct !DILexicalBlock(scope: !34, file: !9, line: 37, column: 9)
!67 = !DILocation(line: 37, column: 18, scope: !66)
!68 = !DILocation(line: 38, column: 9, scope: !69)
!69 = distinct !DILexicalBlock(scope: !66, file: !9, line: 37, column: 23)
!70 = !DILocalVariable(name: "i", scope: !71, file: !9, line: 41, type: !7)
!71 = distinct !DILexicalBlock(scope: !34, file: !9, line: 41, column: 5)
!72 = !DILocation(line: 41, column: 14, scope: !71)
!73 = !DILocation(line: 41, column: 21, scope: !74)
!74 = distinct !DILexicalBlock(scope: !71, file: !9, line: 41, column: 5)
!75 = !DILocation(line: 41, column: 25, scope: !74)
!76 = !DILocation(line: 41, column: 23, scope: !74)
!77 = !DILocation(line: 42, column: 23, scope: !78)
!78 = distinct !DILexicalBlock(scope: !74, file: !9, line: 41, column: 33)
!79 = !DILocation(line: 42, column: 28, scope: !78)
!80 = !DILocation(line: 42, column: 30, scope: !78)
!81 = !DILocation(line: 42, column: 18, scope: !78)
!82 = !DILocation(line: 42, column: 9, scope: !78)
!83 = !DILocation(line: 42, column: 13, scope: !78)
!84 = !DILocation(line: 42, column: 16, scope: !78)
!85 = !DILocation(line: 43, column: 9, scope: !78)
!86 = !DILocation(line: 43, column: 13, scope: !78)
!87 = !DILocation(line: 43, column: 16, scope: !78)
!88 = !DILocation(line: 41, column: 28, scope: !74)
!89 = !DILocalVariable(name: "i", scope: !90, file: !9, line: 46, type: !7)
!90 = distinct !DILexicalBlock(scope: !34, file: !9, line: 46, column: 5)
!91 = !DILocation(line: 46, column: 14, scope: !90)
!92 = !DILocation(line: 46, column: 21, scope: !93)
!93 = distinct !DILexicalBlock(scope: !90, file: !9, line: 46, column: 5)
!94 = !DILocation(line: 46, column: 25, scope: !93)
!95 = !DILocation(line: 46, column: 23, scope: !93)
!96 = !DILocalVariable(name: "j", scope: !97, file: !9, line: 47, type: !7)
!97 = distinct !DILexicalBlock(scope: !98, file: !9, line: 47, column: 9)
!98 = distinct !DILexicalBlock(scope: !93, file: !9, line: 46, column: 33)
!99 = !DILocation(line: 47, column: 18, scope: !97)
!100 = !DILocation(line: 47, column: 25, scope: !101)
!101 = distinct !DILexicalBlock(scope: !97, file: !9, line: 47, column: 9)
!102 = !DILocation(line: 47, column: 29, scope: !101)
!103 = !DILocation(line: 47, column: 27, scope: !101)
!104 = !DILocation(line: 48, column: 17, scope: !105)
!105 = distinct !DILexicalBlock(scope: !106, file: !9, line: 48, column: 17)
!106 = distinct !DILexicalBlock(scope: !101, file: !9, line: 47, column: 37)
!107 = !DILocation(line: 48, column: 21, scope: !105)
!108 = !DILocation(line: 48, column: 26, scope: !105)
!109 = !DILocation(line: 48, column: 30, scope: !105)
!110 = !DILocation(line: 48, column: 24, scope: !105)
!111 = !DILocation(line: 48, column: 36, scope: !105)
!112 = !DILocation(line: 48, column: 40, scope: !105)
!113 = !DILocation(line: 48, column: 45, scope: !105)
!114 = !DILocation(line: 48, column: 49, scope: !105)
!115 = !DILocation(line: 48, column: 52, scope: !105)
!116 = !DILocation(line: 48, column: 43, scope: !105)
!117 = !DILocation(line: 49, column: 26, scope: !118)
!118 = distinct !DILexicalBlock(scope: !105, file: !9, line: 48, column: 57)
!119 = !DILocation(line: 49, column: 30, scope: !118)
!120 = !DILocation(line: 49, column: 33, scope: !118)
!121 = !DILocation(line: 49, column: 17, scope: !118)
!122 = !DILocation(line: 49, column: 21, scope: !118)
!123 = !DILocation(line: 49, column: 24, scope: !118)
!124 = !DILocation(line: 47, column: 32, scope: !101)
!125 = !DILocation(line: 46, column: 28, scope: !93)
!126 = !DILocalVariable(name: "max_len", scope: !34, file: !9, line: 54, type: !7)
!127 = !DILocation(line: 54, column: 9, scope: !34)
!128 = !DILocalVariable(name: "i", scope: !129, file: !9, line: 55, type: !7)
!129 = distinct !DILexicalBlock(scope: !34, file: !9, line: 55, column: 5)
!130 = !DILocation(line: 55, column: 14, scope: !129)
!131 = !DILocation(line: 55, column: 21, scope: !132)
!132 = distinct !DILexicalBlock(scope: !129, file: !9, line: 55, column: 5)
!133 = !DILocation(line: 55, column: 25, scope: !132)
!134 = !DILocation(line: 55, column: 23, scope: !132)
!135 = !DILocation(line: 56, column: 13, scope: !136)
!136 = distinct !DILexicalBlock(scope: !137, file: !9, line: 56, column: 13)
!137 = distinct !DILexicalBlock(scope: !132, file: !9, line: 55, column: 33)
!138 = !DILocation(line: 56, column: 17, scope: !136)
!139 = !DILocation(line: 56, column: 22, scope: !136)
!140 = !DILocation(line: 56, column: 20, scope: !136)
!141 = !DILocation(line: 57, column: 23, scope: !142)
!142 = distinct !DILexicalBlock(scope: !136, file: !9, line: 56, column: 31)
!143 = !DILocation(line: 57, column: 27, scope: !142)
!144 = !DILocation(line: 57, column: 21, scope: !142)
!145 = !DILocation(line: 55, column: 28, scope: !132)
!146 = !DILocation(line: 61, column: 14, scope: !34)
!147 = !DILocation(line: 61, column: 12, scope: !34)
!148 = !DILocation(line: 63, column: 10, scope: !34)
!149 = !DILocation(line: 63, column: 5, scope: !34)
!150 = !DILocation(line: 64, column: 10, scope: !34)
!151 = !DILocation(line: 64, column: 5, scope: !34)
!152 = !DILocation(line: 66, column: 5, scope: !34)
!153 = !DILocation(line: 67, column: 5, scope: !34)
!154 = !DILocation(line: 68, column: 1, scope: !34)

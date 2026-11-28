; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/quick_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/quick_sort.c"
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
define dso_local void @quick_sort(i32* %arr, i32 %left, i32 %right) #0 !dbg !15 {
entry:
  %cmp1.reg2mem = alloca i1
  %.reg2mem34 = alloca i32
  %.reg2mem = alloca i32
  %arr.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %pivot = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %left.addr, align 4, !dbg !24
  store i32 %0, i32* %.reg2mem
  %1 = load i32, i32* %right.addr, align 4, !dbg !26
  store i32 %1, i32* %.reg2mem34
  %switchVar = alloca i32
  store i32 -266911321, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar33 = load i32, i32* %switchVar
  switch i32 %switchVar33, label %switchDefault [
    i32 -266911321, label %first
    i32 2137305141, label %if.then
    i32 818046530, label %originalBB
    i32 799567765, label %originalBBpart2
    i32 271950844, label %if.end
    i32 740405710, label %while.cond
    i32 974499472, label %originalBB29
    i32 1689503563, label %originalBBpart231
    i32 -1736722923, label %while.body
    i32 1870109580, label %while.cond2
    i32 -1817792917, label %while.body6
    i32 -97984016, label %while.end
    i32 -1724756690, label %while.cond7
    i32 -1322345688, label %while.body11
    i32 -352273480, label %while.end12
    i32 1090643061, label %if.then14
    i32 1415496802, label %if.end21
    i32 1917172914, label %while.end22
    i32 134699480, label %if.then24
    i32 233502581, label %if.end25
    i32 1787800558, label %if.then27
    i32 1340260627, label %if.end28
    i32 -586438822, label %originalBBalteredBB
    i32 1172963419, label %originalBB29alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %.reload35 = load volatile i32, i32* %.reg2mem34
  %cmp = icmp sge i32 %.reload, %.reload35, !dbg !27
  %2 = select i1 %cmp, i32 2137305141, i32 271950844
  store i32 %2, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %3 = load i32, i32* @x
  %4 = load i32, i32* @y
  %5 = add i32 %3, 451761148
  %6 = sub i32 %5, 1
  %7 = sub i32 %6, 451761148
  %8 = sub i32 %3, 1
  %9 = mul i32 %3, %7
  %10 = urem i32 %9, 2
  %11 = icmp eq i32 %10, 0
  %12 = icmp slt i32 %4, 10
  %13 = and i1 %11, %12
  %14 = xor i1 %11, %12
  %15 = or i1 %13, %14
  %16 = or i1 %11, %12
  %17 = select i1 %15, i32 818046530, i32 -586438822
  store i32 %17, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %18 = load i32, i32* @x
  %19 = load i32, i32* @y
  %20 = add i32 %18, 2025550833
  %21 = sub i32 %20, 1
  %22 = sub i32 %21, 2025550833
  %23 = sub i32 %18, 1
  %24 = mul i32 %18, %22
  %25 = urem i32 %24, 2
  %26 = icmp eq i32 %25, 0
  %27 = icmp slt i32 %19, 10
  %28 = xor i1 %26, true
  %29 = xor i1 %27, true
  %30 = xor i1 true, true
  %31 = and i1 %28, true
  %32 = and i1 %26, %30
  %33 = and i1 %29, true
  %34 = and i1 %27, %30
  %35 = or i1 %31, %32
  %36 = or i1 %33, %34
  %37 = xor i1 %35, %36
  %38 = or i1 %28, %29
  %39 = xor i1 %38, true
  %40 = or i1 true, %30
  %41 = and i1 %39, %40
  %42 = or i1 %37, %41
  %43 = or i1 %26, %27
  %44 = select i1 %42, i32 799567765, i32 -586438822
  store i32 %44, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1340260627, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %pivot, metadata !28, metadata !DIExpression()), !dbg !29
  %45 = load i32*, i32** %arr.addr, align 8, !dbg !30
  %46 = load i32, i32* %left.addr, align 4, !dbg !31
  %47 = load i32, i32* %right.addr, align 4, !dbg !32
  %48 = sub i32 0, %47
  %49 = sub i32 %46, %48
  %add = add nsw i32 %46, %47, !dbg !33
  %div = sdiv i32 %49, 2, !dbg !34
  %idxprom = sext i32 %div to i64, !dbg !30
  %arrayidx = getelementptr inbounds i32, i32* %45, i64 %idxprom, !dbg !30
  %50 = load i32, i32* %arrayidx, align 4, !dbg !30
  store i32 %50, i32* %pivot, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !36
  %51 = load i32, i32* %left.addr, align 4, !dbg !37
  store i32 %51, i32* %i, align 4, !dbg !36
  call void @llvm.dbg.declare(metadata i32* %j, metadata !38, metadata !DIExpression()), !dbg !39
  %52 = load i32, i32* %right.addr, align 4, !dbg !40
  store i32 %52, i32* %j, align 4, !dbg !39
  store i32 740405710, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = add i32 %53, 1635141440
  %56 = sub i32 %55, 1
  %57 = sub i32 %56, 1635141440
  %58 = sub i32 %53, 1
  %59 = mul i32 %53, %57
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %54, 10
  %63 = and i1 %61, %62
  %64 = xor i1 %61, %62
  %65 = or i1 %63, %64
  %66 = or i1 %61, %62
  %67 = select i1 %65, i32 974499472, i32 1172963419
  store i32 %67, i32* %switchVar
  br label %loopEnd

originalBB29:                                     ; preds = %loopEntry
  %68 = load i32, i32* %i, align 4, !dbg !41
  %69 = load i32, i32* %j, align 4, !dbg !42
  %cmp1 = icmp sle i32 %68, %69, !dbg !43
  store i1 %cmp1, i1* %cmp1.reg2mem
  %70 = load i32, i32* @x
  %71 = load i32, i32* @y
  %72 = sub i32 %70, -1601741289
  %73 = sub i32 %72, 1
  %74 = add i32 %73, -1601741289
  %75 = sub i32 %70, 1
  %76 = mul i32 %70, %74
  %77 = urem i32 %76, 2
  %78 = icmp eq i32 %77, 0
  %79 = icmp slt i32 %71, 10
  %80 = xor i1 %78, true
  %81 = xor i1 %79, true
  %82 = xor i1 false, true
  %83 = and i1 %80, false
  %84 = and i1 %78, %82
  %85 = and i1 %81, false
  %86 = and i1 %79, %82
  %87 = or i1 %83, %84
  %88 = or i1 %85, %86
  %89 = xor i1 %87, %88
  %90 = or i1 %80, %81
  %91 = xor i1 %90, true
  %92 = or i1 false, %82
  %93 = and i1 %91, %92
  %94 = or i1 %89, %93
  %95 = or i1 %78, %79
  %96 = select i1 %94, i32 1689503563, i32 1172963419
  store i32 %96, i32* %switchVar
  br label %loopEnd

originalBBpart231:                                ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %97 = select i1 %cmp1.reload, i32 -1736722923, i32 1917172914
  store i32 %97, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  store i32 1870109580, i32* %switchVar
  br label %loopEnd

while.cond2:                                      ; preds = %loopEntry
  %98 = load i32*, i32** %arr.addr, align 8, !dbg !44
  %99 = load i32, i32* %i, align 4, !dbg !46
  %idxprom3 = sext i32 %99 to i64, !dbg !44
  %arrayidx4 = getelementptr inbounds i32, i32* %98, i64 %idxprom3, !dbg !44
  %100 = load i32, i32* %arrayidx4, align 4, !dbg !44
  %101 = load i32, i32* %pivot, align 4, !dbg !47
  %cmp5 = icmp slt i32 %100, %101, !dbg !48
  %102 = select i1 %cmp5, i32 -1817792917, i32 -97984016
  store i32 %102, i32* %switchVar
  br label %loopEnd

while.body6:                                      ; preds = %loopEntry
  %103 = load i32, i32* %i, align 4, !dbg !49
  %104 = sub i32 %103, 667953706
  %105 = add i32 %104, 1
  %106 = add i32 %105, 667953706
  %inc = add nsw i32 %103, 1, !dbg !49
  store i32 %106, i32* %i, align 4, !dbg !49
  store i32 1870109580, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 -1724756690, i32* %switchVar
  br label %loopEnd

while.cond7:                                      ; preds = %loopEntry
  %107 = load i32*, i32** %arr.addr, align 8, !dbg !50
  %108 = load i32, i32* %j, align 4, !dbg !51
  %idxprom8 = sext i32 %108 to i64, !dbg !50
  %arrayidx9 = getelementptr inbounds i32, i32* %107, i64 %idxprom8, !dbg !50
  %109 = load i32, i32* %arrayidx9, align 4, !dbg !50
  %110 = load i32, i32* %pivot, align 4, !dbg !52
  %cmp10 = icmp sgt i32 %109, %110, !dbg !53
  %111 = select i1 %cmp10, i32 -1322345688, i32 -352273480
  store i32 %111, i32* %switchVar
  br label %loopEnd

while.body11:                                     ; preds = %loopEntry
  %112 = load i32, i32* %j, align 4, !dbg !54
  %113 = sub i32 0, -1
  %114 = sub i32 %112, %113
  %dec = add nsw i32 %112, -1, !dbg !54
  store i32 %114, i32* %j, align 4, !dbg !54
  store i32 -1724756690, i32* %switchVar
  br label %loopEnd

while.end12:                                      ; preds = %loopEntry
  %115 = load i32, i32* %i, align 4, !dbg !55
  %116 = load i32, i32* %j, align 4, !dbg !57
  %cmp13 = icmp sle i32 %115, %116, !dbg !58
  %117 = select i1 %cmp13, i32 1090643061, i32 1415496802
  store i32 %117, i32* %switchVar
  br label %loopEnd

if.then14:                                        ; preds = %loopEntry
  %118 = load i32*, i32** %arr.addr, align 8, !dbg !59
  %119 = load i32, i32* %i, align 4, !dbg !61
  %idxprom15 = sext i32 %119 to i64, !dbg !59
  %arrayidx16 = getelementptr inbounds i32, i32* %118, i64 %idxprom15, !dbg !59
  %120 = load i32*, i32** %arr.addr, align 8, !dbg !62
  %121 = load i32, i32* %j, align 4, !dbg !63
  %idxprom17 = sext i32 %121 to i64, !dbg !62
  %arrayidx18 = getelementptr inbounds i32, i32* %120, i64 %idxprom17, !dbg !62
  call void @swap(i32* %arrayidx16, i32* %arrayidx18), !dbg !64
  %122 = load i32, i32* %i, align 4, !dbg !65
  %123 = sub i32 0, 1
  %124 = sub i32 %122, %123
  %inc19 = add nsw i32 %122, 1, !dbg !65
  store i32 %124, i32* %i, align 4, !dbg !65
  %125 = load i32, i32* %j, align 4, !dbg !66
  %126 = sub i32 0, -1
  %127 = sub i32 %125, %126
  %dec20 = add nsw i32 %125, -1, !dbg !66
  store i32 %127, i32* %j, align 4, !dbg !66
  store i32 1415496802, i32* %switchVar
  br label %loopEnd

if.end21:                                         ; preds = %loopEntry
  store i32 740405710, i32* %switchVar
  br label %loopEnd

while.end22:                                      ; preds = %loopEntry
  %128 = load i32, i32* %left.addr, align 4, !dbg !67
  %129 = load i32, i32* %j, align 4, !dbg !69
  %cmp23 = icmp slt i32 %128, %129, !dbg !70
  %130 = select i1 %cmp23, i32 134699480, i32 233502581
  store i32 %130, i32* %switchVar
  br label %loopEnd

if.then24:                                        ; preds = %loopEntry
  %131 = load i32*, i32** %arr.addr, align 8, !dbg !71
  %132 = load i32, i32* %left.addr, align 4, !dbg !72
  %133 = load i32, i32* %j, align 4, !dbg !73
  call void @quick_sort(i32* %131, i32 %132, i32 %133), !dbg !74
  store i32 233502581, i32* %switchVar
  br label %loopEnd

if.end25:                                         ; preds = %loopEntry
  %134 = load i32, i32* %i, align 4, !dbg !75
  %135 = load i32, i32* %right.addr, align 4, !dbg !77
  %cmp26 = icmp slt i32 %134, %135, !dbg !78
  %136 = select i1 %cmp26, i32 1787800558, i32 1340260627
  store i32 %136, i32* %switchVar
  br label %loopEnd

if.then27:                                        ; preds = %loopEntry
  %137 = load i32*, i32** %arr.addr, align 8, !dbg !79
  %138 = load i32, i32* %i, align 4, !dbg !80
  %139 = load i32, i32* %right.addr, align 4, !dbg !81
  call void @quick_sort(i32* %137, i32 %138, i32 %139), !dbg !82
  store i32 1340260627, i32* %switchVar
  br label %loopEnd

if.end28:                                         ; preds = %loopEntry
  ret void, !dbg !83

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 818046530, i32* %switchVar
  br label %loopEnd

originalBB29alteredBB:                            ; preds = %loopEntry
  %140 = load i32, i32* %i, align 4, !dbg !41
  %141 = load i32, i32* %j, align 4, !dbg !42
  %cmp1alteredBB = icmp sle i32 %140, %141, !dbg !43
  store i32 974499472, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB29alteredBB, %originalBBalteredBB, %if.then27, %if.end25, %if.then24, %while.end22, %if.end21, %if.then14, %while.end12, %while.body11, %while.cond7, %while.end, %while.body6, %while.cond2, %while.body, %originalBBpart231, %originalBB29, %while.cond, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define internal void @swap(i32* %a, i32* %b) #0 !dbg !84 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !87, metadata !DIExpression()), !dbg !88
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !89, metadata !DIExpression()), !dbg !90
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !91, metadata !DIExpression()), !dbg !92
  %0 = load i32*, i32** %a.addr, align 8, !dbg !93
  %1 = load i32, i32* %0, align 4, !dbg !94
  store i32 %1, i32* %tmp, align 4, !dbg !92
  %2 = load i32*, i32** %b.addr, align 8, !dbg !95
  %3 = load i32, i32* %2, align 4, !dbg !96
  %4 = load i32*, i32** %a.addr, align 8, !dbg !97
  store i32 %3, i32* %4, align 4, !dbg !98
  %5 = load i32, i32* %tmp, align 4, !dbg !99
  %6 = load i32*, i32** %b.addr, align 8, !dbg !100
  store i32 %5, i32* %6, align 4, !dbg !101
  ret void, !dbg !102
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !103 {
entry:
  %cmp.reg2mem = alloca i1
  %i.reg2mem = alloca i32*
  %data.reg2mem = alloca i32**
  %n.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem12 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.3
  %1 = load i32, i32* @y.4
  %2 = sub i32 0, 1
  %3 = add i32 %0, %2
  %4 = sub i32 %0, 1
  %5 = mul i32 %0, %3
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  store i1 %7, i1* %.reg2mem
  %8 = icmp slt i32 %1, 10
  store i1 %8, i1* %.reg2mem12
  %switchVar = alloca i32
  store i32 478883257, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar11 = load i32, i32* %switchVar
  switch i32 %switchVar11, label %switchDefault [
    i32 478883257, label %first
    i32 -633336984, label %originalBB
    i32 1369961188, label %originalBBpart2
    i32 1667845527, label %if.then
    i32 -1801847667, label %if.end
    i32 1056148996, label %if.then1
    i32 -287560654, label %if.end2
    i32 171517690, label %for.cond
    i32 -182685471, label %for.body
    i32 1478723584, label %for.inc
    i32 -271352595, label %for.end
    i32 -1847521411, label %return
    i32 1829452312, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload13 = load volatile i1, i1* %.reg2mem12
  %9 = xor i1 %.reload, true
  %10 = xor i1 %.reload13, true
  %11 = xor i1 true, true
  %12 = and i1 %9, true
  %13 = and i1 %.reload, %11
  %14 = and i1 %10, true
  %15 = and i1 %.reload13, %11
  %16 = or i1 %12, %13
  %17 = or i1 %14, %15
  %18 = xor i1 %16, %17
  %19 = or i1 %9, %10
  %20 = xor i1 %19, true
  %21 = or i1 true, %11
  %22 = and i1 %20, %21
  %23 = or i1 %18, %22
  %24 = or i1 %.reload, %.reload13
  %25 = select i1 %23, i32 -633336984, i32 1829452312
  store i32 %25, i32* %switchVar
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
  %retval.reload17 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload17, align 4
  %argc.addr.reload19 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload19, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !109, metadata !DIExpression()), !dbg !110
  %argv.addr.reload20 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload20, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !111, metadata !DIExpression()), !dbg !112
  %argc.addr.reload18 = load volatile i32*, i32** %argc.addr.reg2mem
  %26 = load i32, i32* %argc.addr.reload18, align 4, !dbg !113
  %cmp = icmp sle i32 %26, 1, !dbg !115
  store i1 %cmp, i1* %cmp.reg2mem
  %27 = load i32, i32* @x.3
  %28 = load i32, i32* @y.4
  %29 = sub i32 0, 1
  %30 = add i32 %27, %29
  %31 = sub i32 %27, 1
  %32 = mul i32 %27, %30
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %28, 10
  %36 = xor i1 %34, true
  %37 = xor i1 %35, true
  %38 = xor i1 false, true
  %39 = and i1 %36, false
  %40 = and i1 %34, %38
  %41 = and i1 %37, false
  %42 = and i1 %35, %38
  %43 = or i1 %39, %40
  %44 = or i1 %41, %42
  %45 = xor i1 %43, %44
  %46 = or i1 %36, %37
  %47 = xor i1 %46, true
  %48 = or i1 false, %38
  %49 = and i1 %47, %48
  %50 = or i1 %45, %49
  %51 = or i1 %34, %35
  %52 = select i1 %50, i32 1369961188, i32 1829452312
  store i32 %52, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %53 = select i1 %cmp.reload, i32 1667845527, i32 -1801847667
  store i32 %53, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload16 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload16, align 4, !dbg !116
  store i32 -1847521411, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !118, metadata !DIExpression()), !dbg !119
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %54 = load i32, i32* %argc.addr.reload, align 4, !dbg !120
  %55 = sub i32 %54, 425004426
  %56 = sub i32 %55, 1
  %57 = add i32 %56, 425004426
  %sub = sub nsw i32 %54, 1, !dbg !121
  %n.reload23 = load volatile i32*, i32** %n.reg2mem
  store i32 %57, i32* %n.reload23, align 4, !dbg !119
  call void @llvm.dbg.declare(metadata i32** %data, metadata !122, metadata !DIExpression()), !dbg !123
  %n.reload22 = load volatile i32*, i32** %n.reg2mem
  %58 = load i32, i32* %n.reload22, align 4, !dbg !124
  %conv = sext i32 %58 to i64, !dbg !125
  %mul = mul i64 %conv, 4, !dbg !126
  %call = call i8* @malloc(i64 %mul), !dbg !127
  %59 = bitcast i8* %call to i32*, !dbg !128
  %data.reload28 = load volatile i32**, i32*** %data.reg2mem
  store i32* %59, i32** %data.reload28, align 8, !dbg !123
  %data.reload27 = load volatile i32**, i32*** %data.reg2mem
  %60 = load i32*, i32** %data.reload27, align 8, !dbg !129
  %tobool = icmp ne i32* %60, null, !dbg !129
  %61 = select i1 %tobool, i32 -287560654, i32 1056148996
  store i32 %61, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %retval.reload15 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload15, align 4, !dbg !131
  store i32 -1847521411, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !132, metadata !DIExpression()), !dbg !134
  %i.reload33 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload33, align 4, !dbg !134
  store i32 171517690, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload32 = load volatile i32*, i32** %i.reg2mem
  %62 = load i32, i32* %i.reload32, align 4, !dbg !135
  %n.reload21 = load volatile i32*, i32** %n.reg2mem
  %63 = load i32, i32* %n.reload21, align 4, !dbg !137
  %cmp3 = icmp slt i32 %62, %63, !dbg !138
  %64 = select i1 %cmp3, i32 -182685471, i32 -271352595
  store i32 %64, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %65 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !139
  %i.reload31 = load volatile i32*, i32** %i.reg2mem
  %66 = load i32, i32* %i.reload31, align 4, !dbg !141
  %67 = add i32 %66, -987305002
  %68 = add i32 %67, 1
  %69 = sub i32 %68, -987305002
  %add = add nsw i32 %66, 1, !dbg !142
  %idxprom = sext i32 %69 to i64, !dbg !139
  %arrayidx = getelementptr inbounds i8*, i8** %65, i64 %idxprom, !dbg !139
  %70 = load i8*, i8** %arrayidx, align 8, !dbg !139
  %call5 = call i32 @atoi(i8* %70), !dbg !143
  %data.reload26 = load volatile i32**, i32*** %data.reg2mem
  %71 = load i32*, i32** %data.reload26, align 8, !dbg !144
  %i.reload30 = load volatile i32*, i32** %i.reg2mem
  %72 = load i32, i32* %i.reload30, align 4, !dbg !145
  %idxprom6 = sext i32 %72 to i64, !dbg !144
  %arrayidx7 = getelementptr inbounds i32, i32* %71, i64 %idxprom6, !dbg !144
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !146
  store i32 1478723584, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload29 = load volatile i32*, i32** %i.reg2mem
  %73 = load i32, i32* %i.reload29, align 4, !dbg !147
  %74 = sub i32 0, %73
  %75 = sub i32 0, 1
  %76 = add i32 %74, %75
  %77 = sub i32 0, %76
  %inc = add nsw i32 %73, 1, !dbg !147
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %77, i32* %i.reload, align 4, !dbg !147
  store i32 171517690, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %data.reload25 = load volatile i32**, i32*** %data.reg2mem
  %78 = load i32*, i32** %data.reload25, align 8, !dbg !148
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %79 = load i32, i32* %n.reload, align 4, !dbg !149
  %80 = sub i32 %79, -1794947744
  %81 = sub i32 %80, 1
  %82 = add i32 %81, -1794947744
  %sub8 = sub nsw i32 %79, 1, !dbg !150
  call void @quick_sort(i32* %78, i32 0, i32 %82), !dbg !151
  %data.reload24 = load volatile i32**, i32*** %data.reg2mem
  %83 = load i32*, i32** %data.reload24, align 8, !dbg !152
  %arrayidx9 = getelementptr inbounds i32, i32* %83, i64 0, !dbg !152
  %84 = load i32, i32* %arrayidx9, align 4, !dbg !152
  store i32 %84, i32* @result, align 4, !dbg !153
  %data.reload = load volatile i32**, i32*** %data.reg2mem
  %85 = load i32*, i32** %data.reload, align 8, !dbg !154
  %86 = bitcast i32* %85 to i8*, !dbg !154
  call void @free(i8* %86), !dbg !155
  %call10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !156
  %retval.reload14 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload14, align 4, !dbg !157
  store i32 -1847521411, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %87 = load i32, i32* %retval.reload, align 4, !dbg !158
  ret i32 %87, !dbg !158

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %dataalteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !159, metadata !DIExpression()), !dbg !110
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !165, metadata !DIExpression()), !dbg !112
  %88 = load i32, i32* %argc.addralteredBB, align 4, !dbg !113
  %cmpalteredBB = icmp sle i32 %88, 1, !dbg !115
  store i32 -633336984, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/quick_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/quick_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "quick_sort", scope: !10, file: !10, line: 30, type: !16, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !6, !7, !7}
!18 = !DILocalVariable(name: "arr", arg: 1, scope: !15, file: !10, line: 30, type: !6)
!19 = !DILocation(line: 30, column: 22, scope: !15)
!20 = !DILocalVariable(name: "left", arg: 2, scope: !15, file: !10, line: 30, type: !7)
!21 = !DILocation(line: 30, column: 31, scope: !15)
!22 = !DILocalVariable(name: "right", arg: 3, scope: !15, file: !10, line: 30, type: !7)
!23 = !DILocation(line: 30, column: 41, scope: !15)
!24 = !DILocation(line: 32, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !15, file: !10, line: 32, column: 9)
!26 = !DILocation(line: 32, column: 17, scope: !25)
!27 = !DILocation(line: 32, column: 14, scope: !25)
!28 = !DILocalVariable(name: "pivot", scope: !15, file: !10, line: 34, type: !7)
!29 = !DILocation(line: 34, column: 9, scope: !15)
!30 = !DILocation(line: 34, column: 17, scope: !15)
!31 = !DILocation(line: 34, column: 22, scope: !15)
!32 = !DILocation(line: 34, column: 29, scope: !15)
!33 = !DILocation(line: 34, column: 27, scope: !15)
!34 = !DILocation(line: 34, column: 36, scope: !15)
!35 = !DILocalVariable(name: "i", scope: !15, file: !10, line: 35, type: !7)
!36 = !DILocation(line: 35, column: 9, scope: !15)
!37 = !DILocation(line: 35, column: 13, scope: !15)
!38 = !DILocalVariable(name: "j", scope: !15, file: !10, line: 36, type: !7)
!39 = !DILocation(line: 36, column: 9, scope: !15)
!40 = !DILocation(line: 36, column: 13, scope: !15)
!41 = !DILocation(line: 38, column: 12, scope: !15)
!42 = !DILocation(line: 38, column: 17, scope: !15)
!43 = !DILocation(line: 38, column: 14, scope: !15)
!44 = !DILocation(line: 39, column: 16, scope: !45)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 38, column: 20)
!46 = !DILocation(line: 39, column: 20, scope: !45)
!47 = !DILocation(line: 39, column: 25, scope: !45)
!48 = !DILocation(line: 39, column: 23, scope: !45)
!49 = !DILocation(line: 39, column: 32, scope: !45)
!50 = !DILocation(line: 40, column: 16, scope: !45)
!51 = !DILocation(line: 40, column: 20, scope: !45)
!52 = !DILocation(line: 40, column: 25, scope: !45)
!53 = !DILocation(line: 40, column: 23, scope: !45)
!54 = !DILocation(line: 40, column: 32, scope: !45)
!55 = !DILocation(line: 41, column: 13, scope: !56)
!56 = distinct !DILexicalBlock(scope: !45, file: !10, line: 41, column: 13)
!57 = !DILocation(line: 41, column: 18, scope: !56)
!58 = !DILocation(line: 41, column: 15, scope: !56)
!59 = !DILocation(line: 42, column: 19, scope: !60)
!60 = distinct !DILexicalBlock(scope: !56, file: !10, line: 41, column: 21)
!61 = !DILocation(line: 42, column: 23, scope: !60)
!62 = !DILocation(line: 42, column: 28, scope: !60)
!63 = !DILocation(line: 42, column: 32, scope: !60)
!64 = !DILocation(line: 42, column: 13, scope: !60)
!65 = !DILocation(line: 43, column: 13, scope: !60)
!66 = !DILocation(line: 44, column: 13, scope: !60)
!67 = !DILocation(line: 48, column: 9, scope: !68)
!68 = distinct !DILexicalBlock(scope: !15, file: !10, line: 48, column: 9)
!69 = !DILocation(line: 48, column: 16, scope: !68)
!70 = !DILocation(line: 48, column: 14, scope: !68)
!71 = !DILocation(line: 48, column: 31, scope: !68)
!72 = !DILocation(line: 48, column: 36, scope: !68)
!73 = !DILocation(line: 48, column: 42, scope: !68)
!74 = !DILocation(line: 48, column: 20, scope: !68)
!75 = !DILocation(line: 49, column: 9, scope: !76)
!76 = distinct !DILexicalBlock(scope: !15, file: !10, line: 49, column: 9)
!77 = !DILocation(line: 49, column: 15, scope: !76)
!78 = !DILocation(line: 49, column: 13, scope: !76)
!79 = !DILocation(line: 49, column: 33, scope: !76)
!80 = !DILocation(line: 49, column: 38, scope: !76)
!81 = !DILocation(line: 49, column: 41, scope: !76)
!82 = !DILocation(line: 49, column: 22, scope: !76)
!83 = !DILocation(line: 50, column: 1, scope: !15)
!84 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 22, type: !85, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!85 = !DISubroutineType(types: !86)
!86 = !{null, !6, !6}
!87 = !DILocalVariable(name: "a", arg: 1, scope: !84, file: !10, line: 22, type: !6)
!88 = !DILocation(line: 22, column: 30, scope: !84)
!89 = !DILocalVariable(name: "b", arg: 2, scope: !84, file: !10, line: 22, type: !6)
!90 = !DILocation(line: 22, column: 38, scope: !84)
!91 = !DILocalVariable(name: "tmp", scope: !84, file: !10, line: 24, type: !7)
!92 = !DILocation(line: 24, column: 9, scope: !84)
!93 = !DILocation(line: 24, column: 16, scope: !84)
!94 = !DILocation(line: 24, column: 15, scope: !84)
!95 = !DILocation(line: 25, column: 11, scope: !84)
!96 = !DILocation(line: 25, column: 10, scope: !84)
!97 = !DILocation(line: 25, column: 6, scope: !84)
!98 = !DILocation(line: 25, column: 8, scope: !84)
!99 = !DILocation(line: 26, column: 10, scope: !84)
!100 = !DILocation(line: 26, column: 6, scope: !84)
!101 = !DILocation(line: 26, column: 8, scope: !84)
!102 = !DILocation(line: 27, column: 1, scope: !84)
!103 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 52, type: !104, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!104 = !DISubroutineType(types: !105)
!105 = !{!7, !7, !106}
!106 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !107, size: 64)
!107 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 64)
!108 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!109 = !DILocalVariable(name: "argc", arg: 1, scope: !103, file: !10, line: 52, type: !7)
!110 = !DILocation(line: 52, column: 14, scope: !103)
!111 = !DILocalVariable(name: "argv", arg: 2, scope: !103, file: !10, line: 52, type: !106)
!112 = !DILocation(line: 52, column: 26, scope: !103)
!113 = !DILocation(line: 54, column: 9, scope: !114)
!114 = distinct !DILexicalBlock(scope: !103, file: !10, line: 54, column: 9)
!115 = !DILocation(line: 54, column: 14, scope: !114)
!116 = !DILocation(line: 55, column: 9, scope: !117)
!117 = distinct !DILexicalBlock(scope: !114, file: !10, line: 54, column: 20)
!118 = !DILocalVariable(name: "n", scope: !103, file: !10, line: 58, type: !7)
!119 = !DILocation(line: 58, column: 9, scope: !103)
!120 = !DILocation(line: 58, column: 13, scope: !103)
!121 = !DILocation(line: 58, column: 18, scope: !103)
!122 = !DILocalVariable(name: "data", scope: !103, file: !10, line: 61, type: !6)
!123 = !DILocation(line: 61, column: 10, scope: !103)
!124 = !DILocation(line: 61, column: 46, scope: !103)
!125 = !DILocation(line: 61, column: 31, scope: !103)
!126 = !DILocation(line: 61, column: 48, scope: !103)
!127 = !DILocation(line: 61, column: 24, scope: !103)
!128 = !DILocation(line: 61, column: 17, scope: !103)
!129 = !DILocation(line: 62, column: 10, scope: !130)
!130 = distinct !DILexicalBlock(scope: !103, file: !10, line: 62, column: 9)
!131 = !DILocation(line: 62, column: 16, scope: !130)
!132 = !DILocalVariable(name: "i", scope: !133, file: !10, line: 65, type: !7)
!133 = distinct !DILexicalBlock(scope: !103, file: !10, line: 65, column: 5)
!134 = !DILocation(line: 65, column: 14, scope: !133)
!135 = !DILocation(line: 65, column: 21, scope: !136)
!136 = distinct !DILexicalBlock(scope: !133, file: !10, line: 65, column: 5)
!137 = !DILocation(line: 65, column: 25, scope: !136)
!138 = !DILocation(line: 65, column: 23, scope: !136)
!139 = !DILocation(line: 66, column: 24, scope: !140)
!140 = distinct !DILexicalBlock(scope: !136, file: !10, line: 65, column: 33)
!141 = !DILocation(line: 66, column: 29, scope: !140)
!142 = !DILocation(line: 66, column: 31, scope: !140)
!143 = !DILocation(line: 66, column: 19, scope: !140)
!144 = !DILocation(line: 66, column: 9, scope: !140)
!145 = !DILocation(line: 66, column: 14, scope: !140)
!146 = !DILocation(line: 66, column: 17, scope: !140)
!147 = !DILocation(line: 65, column: 28, scope: !136)
!148 = !DILocation(line: 70, column: 16, scope: !103)
!149 = !DILocation(line: 70, column: 25, scope: !103)
!150 = !DILocation(line: 70, column: 27, scope: !103)
!151 = !DILocation(line: 70, column: 5, scope: !103)
!152 = !DILocation(line: 73, column: 14, scope: !103)
!153 = !DILocation(line: 73, column: 12, scope: !103)
!154 = !DILocation(line: 75, column: 10, scope: !103)
!155 = !DILocation(line: 75, column: 5, scope: !103)
!156 = !DILocation(line: 77, column: 5, scope: !103)
!157 = !DILocation(line: 78, column: 5, scope: !103)
!158 = !DILocation(line: 79, column: 1, scope: !103)
!159 = !DILocalVariable(name: "argc", arg: 1, scope: !160, file: !10, line: 52, type: !7)
!160 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 52, type: !104, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !161, retainedNodes: !4)
!161 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !162, splitDebugInlining: false, nameTableKind: None)
!162 = !{!163}
!163 = !DIGlobalVariableExpression(var: !164, expr: !DIExpression())
!164 = distinct !DIGlobalVariable(name: "result", scope: !161, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!165 = !DILocalVariable(name: "argv", arg: 2, scope: !160, file: !10, line: 52, type: !106)

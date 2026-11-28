; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/mode.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/mode.c"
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
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !14 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !21, metadata !DIExpression()), !dbg !22
  %0 = load i32*, i32** %a.addr, align 8, !dbg !23
  %1 = load i32, i32* %0, align 4, !dbg !24
  store i32 %1, i32* %tmp, align 4, !dbg !22
  %2 = load i32*, i32** %b.addr, align 8, !dbg !25
  %3 = load i32, i32* %2, align 4, !dbg !26
  %4 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %3, i32* %4, align 4, !dbg !28
  %5 = load i32, i32* %tmp, align 4, !dbg !29
  %6 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %5, i32* %6, align 4, !dbg !31
  ret void, !dbg !32
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @quicksort(i32* %arr, i32 %left, i32 %right) #0 !dbg !33 {
entry:
  %cmp10.reg2mem = alloca i1
  %.reg2mem34 = alloca i32
  %.reg2mem = alloca i32
  %arr.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %pivot = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !36, metadata !DIExpression()), !dbg !37
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !38, metadata !DIExpression()), !dbg !39
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !40, metadata !DIExpression()), !dbg !41
  %0 = load i32, i32* %left.addr, align 4, !dbg !42
  store i32 %0, i32* %.reg2mem
  %1 = load i32, i32* %right.addr, align 4, !dbg !44
  store i32 %1, i32* %.reg2mem34
  %switchVar = alloca i32
  store i32 -1366617233, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar33 = load i32, i32* %switchVar
  switch i32 %switchVar33, label %switchDefault [
    i32 -1366617233, label %first
    i32 105000968, label %if.then
    i32 -1759989521, label %if.end
    i32 -1374616854, label %while.cond
    i32 -1884631865, label %while.body
    i32 1405082970, label %originalBB
    i32 -209439424, label %originalBBpart2
    i32 447006596, label %while.cond2
    i32 341727265, label %while.body6
    i32 -1217376402, label %while.end
    i32 -1090036451, label %while.cond7
    i32 -1705225863, label %originalBB29
    i32 -535696254, label %originalBBpart231
    i32 -1816225331, label %while.body11
    i32 -1182060139, label %while.end12
    i32 -2039754265, label %if.then14
    i32 835661740, label %if.end21
    i32 -1236946266, label %while.end22
    i32 -1348025518, label %if.then24
    i32 1042806996, label %if.end25
    i32 245393787, label %if.then27
    i32 -1254737055, label %if.end28
    i32 -679006691, label %originalBBalteredBB
    i32 -822209540, label %originalBB29alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %.reload35 = load volatile i32, i32* %.reg2mem34
  %cmp = icmp sge i32 %.reload, %.reload35, !dbg !45
  %2 = select i1 %cmp, i32 105000968, i32 -1759989521
  store i32 %2, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 -1254737055, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %pivot, metadata !46, metadata !DIExpression()), !dbg !47
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !48
  %4 = load i32, i32* %left.addr, align 4, !dbg !49
  %5 = load i32, i32* %right.addr, align 4, !dbg !50
  %6 = sub i32 0, %5
  %7 = sub i32 %4, %6
  %add = add nsw i32 %4, %5, !dbg !51
  %div = sdiv i32 %7, 2, !dbg !52
  %idxprom = sext i32 %div to i64, !dbg !48
  %arrayidx = getelementptr inbounds i32, i32* %3, i64 %idxprom, !dbg !48
  %8 = load i32, i32* %arrayidx, align 4, !dbg !48
  store i32 %8, i32* %pivot, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata i32* %i, metadata !53, metadata !DIExpression()), !dbg !54
  %9 = load i32, i32* %left.addr, align 4, !dbg !55
  store i32 %9, i32* %i, align 4, !dbg !54
  call void @llvm.dbg.declare(metadata i32* %j, metadata !56, metadata !DIExpression()), !dbg !57
  %10 = load i32, i32* %right.addr, align 4, !dbg !58
  store i32 %10, i32* %j, align 4, !dbg !57
  store i32 -1374616854, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !59
  %12 = load i32, i32* %j, align 4, !dbg !60
  %cmp1 = icmp sle i32 %11, %12, !dbg !61
  %13 = select i1 %cmp1, i32 -1884631865, i32 -1236946266
  store i32 %13, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %14 = load i32, i32* @x.1
  %15 = load i32, i32* @y.2
  %16 = sub i32 %14, 1464756662
  %17 = sub i32 %16, 1
  %18 = add i32 %17, 1464756662
  %19 = sub i32 %14, 1
  %20 = mul i32 %14, %18
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %15, 10
  %24 = and i1 %22, %23
  %25 = xor i1 %22, %23
  %26 = or i1 %24, %25
  %27 = or i1 %22, %23
  %28 = select i1 %26, i32 1405082970, i32 -679006691
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %29 = load i32, i32* @x.1
  %30 = load i32, i32* @y.2
  %31 = add i32 %29, -1708464088
  %32 = sub i32 %31, 1
  %33 = sub i32 %32, -1708464088
  %34 = sub i32 %29, 1
  %35 = mul i32 %29, %33
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %30, 10
  %39 = xor i1 %37, true
  %40 = xor i1 %38, true
  %41 = xor i1 false, true
  %42 = and i1 %39, false
  %43 = and i1 %37, %41
  %44 = and i1 %40, false
  %45 = and i1 %38, %41
  %46 = or i1 %42, %43
  %47 = or i1 %44, %45
  %48 = xor i1 %46, %47
  %49 = or i1 %39, %40
  %50 = xor i1 %49, true
  %51 = or i1 false, %41
  %52 = and i1 %50, %51
  %53 = or i1 %48, %52
  %54 = or i1 %37, %38
  %55 = select i1 %53, i32 -209439424, i32 -679006691
  store i32 %55, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 447006596, i32* %switchVar
  br label %loopEnd

while.cond2:                                      ; preds = %loopEntry
  %56 = load i32*, i32** %arr.addr, align 8, !dbg !62
  %57 = load i32, i32* %i, align 4, !dbg !64
  %idxprom3 = sext i32 %57 to i64, !dbg !62
  %arrayidx4 = getelementptr inbounds i32, i32* %56, i64 %idxprom3, !dbg !62
  %58 = load i32, i32* %arrayidx4, align 4, !dbg !62
  %59 = load i32, i32* %pivot, align 4, !dbg !65
  %cmp5 = icmp slt i32 %58, %59, !dbg !66
  %60 = select i1 %cmp5, i32 341727265, i32 -1217376402
  store i32 %60, i32* %switchVar
  br label %loopEnd

while.body6:                                      ; preds = %loopEntry
  %61 = load i32, i32* %i, align 4, !dbg !67
  %62 = add i32 %61, 939661877
  %63 = add i32 %62, 1
  %64 = sub i32 %63, 939661877
  %inc = add nsw i32 %61, 1, !dbg !67
  store i32 %64, i32* %i, align 4, !dbg !67
  store i32 447006596, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 -1090036451, i32* %switchVar
  br label %loopEnd

while.cond7:                                      ; preds = %loopEntry
  %65 = load i32, i32* @x.1
  %66 = load i32, i32* @y.2
  %67 = sub i32 0, 1
  %68 = add i32 %65, %67
  %69 = sub i32 %65, 1
  %70 = mul i32 %65, %68
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %66, 10
  %74 = and i1 %72, %73
  %75 = xor i1 %72, %73
  %76 = or i1 %74, %75
  %77 = or i1 %72, %73
  %78 = select i1 %76, i32 -1705225863, i32 -822209540
  store i32 %78, i32* %switchVar
  br label %loopEnd

originalBB29:                                     ; preds = %loopEntry
  %79 = load i32*, i32** %arr.addr, align 8, !dbg !68
  %80 = load i32, i32* %j, align 4, !dbg !69
  %idxprom8 = sext i32 %80 to i64, !dbg !68
  %arrayidx9 = getelementptr inbounds i32, i32* %79, i64 %idxprom8, !dbg !68
  %81 = load i32, i32* %arrayidx9, align 4, !dbg !68
  %82 = load i32, i32* %pivot, align 4, !dbg !70
  %cmp10 = icmp sgt i32 %81, %82, !dbg !71
  store i1 %cmp10, i1* %cmp10.reg2mem
  %83 = load i32, i32* @x.1
  %84 = load i32, i32* @y.2
  %85 = sub i32 0, 1
  %86 = add i32 %83, %85
  %87 = sub i32 %83, 1
  %88 = mul i32 %83, %86
  %89 = urem i32 %88, 2
  %90 = icmp eq i32 %89, 0
  %91 = icmp slt i32 %84, 10
  %92 = xor i1 %90, true
  %93 = xor i1 %91, true
  %94 = xor i1 false, true
  %95 = and i1 %92, false
  %96 = and i1 %90, %94
  %97 = and i1 %93, false
  %98 = and i1 %91, %94
  %99 = or i1 %95, %96
  %100 = or i1 %97, %98
  %101 = xor i1 %99, %100
  %102 = or i1 %92, %93
  %103 = xor i1 %102, true
  %104 = or i1 false, %94
  %105 = and i1 %103, %104
  %106 = or i1 %101, %105
  %107 = or i1 %90, %91
  %108 = select i1 %106, i32 -535696254, i32 -822209540
  store i32 %108, i32* %switchVar
  br label %loopEnd

originalBBpart231:                                ; preds = %loopEntry
  %cmp10.reload = load volatile i1, i1* %cmp10.reg2mem
  %109 = select i1 %cmp10.reload, i32 -1816225331, i32 -1182060139
  store i32 %109, i32* %switchVar
  br label %loopEnd

while.body11:                                     ; preds = %loopEntry
  %110 = load i32, i32* %j, align 4, !dbg !72
  %111 = add i32 %110, 99105448
  %112 = add i32 %111, -1
  %113 = sub i32 %112, 99105448
  %dec = add nsw i32 %110, -1, !dbg !72
  store i32 %113, i32* %j, align 4, !dbg !72
  store i32 -1090036451, i32* %switchVar
  br label %loopEnd

while.end12:                                      ; preds = %loopEntry
  %114 = load i32, i32* %i, align 4, !dbg !73
  %115 = load i32, i32* %j, align 4, !dbg !75
  %cmp13 = icmp sle i32 %114, %115, !dbg !76
  %116 = select i1 %cmp13, i32 -2039754265, i32 835661740
  store i32 %116, i32* %switchVar
  br label %loopEnd

if.then14:                                        ; preds = %loopEntry
  %117 = load i32*, i32** %arr.addr, align 8, !dbg !77
  %118 = load i32, i32* %i, align 4, !dbg !79
  %idxprom15 = sext i32 %118 to i64, !dbg !77
  %arrayidx16 = getelementptr inbounds i32, i32* %117, i64 %idxprom15, !dbg !77
  %119 = load i32*, i32** %arr.addr, align 8, !dbg !80
  %120 = load i32, i32* %j, align 4, !dbg !81
  %idxprom17 = sext i32 %120 to i64, !dbg !80
  %arrayidx18 = getelementptr inbounds i32, i32* %119, i64 %idxprom17, !dbg !80
  call void @swap(i32* %arrayidx16, i32* %arrayidx18), !dbg !82
  %121 = load i32, i32* %i, align 4, !dbg !83
  %122 = add i32 %121, -2077543775
  %123 = add i32 %122, 1
  %124 = sub i32 %123, -2077543775
  %inc19 = add nsw i32 %121, 1, !dbg !83
  store i32 %124, i32* %i, align 4, !dbg !83
  %125 = load i32, i32* %j, align 4, !dbg !84
  %126 = sub i32 0, -1
  %127 = sub i32 %125, %126
  %dec20 = add nsw i32 %125, -1, !dbg !84
  store i32 %127, i32* %j, align 4, !dbg !84
  store i32 835661740, i32* %switchVar
  br label %loopEnd

if.end21:                                         ; preds = %loopEntry
  store i32 -1374616854, i32* %switchVar
  br label %loopEnd

while.end22:                                      ; preds = %loopEntry
  %128 = load i32, i32* %left.addr, align 4, !dbg !85
  %129 = load i32, i32* %j, align 4, !dbg !87
  %cmp23 = icmp slt i32 %128, %129, !dbg !88
  %130 = select i1 %cmp23, i32 -1348025518, i32 1042806996
  store i32 %130, i32* %switchVar
  br label %loopEnd

if.then24:                                        ; preds = %loopEntry
  %131 = load i32*, i32** %arr.addr, align 8, !dbg !89
  %132 = load i32, i32* %left.addr, align 4, !dbg !90
  %133 = load i32, i32* %j, align 4, !dbg !91
  call void @quicksort(i32* %131, i32 %132, i32 %133), !dbg !92
  store i32 1042806996, i32* %switchVar
  br label %loopEnd

if.end25:                                         ; preds = %loopEntry
  %134 = load i32, i32* %i, align 4, !dbg !93
  %135 = load i32, i32* %right.addr, align 4, !dbg !95
  %cmp26 = icmp slt i32 %134, %135, !dbg !96
  %136 = select i1 %cmp26, i32 245393787, i32 -1254737055
  store i32 %136, i32* %switchVar
  br label %loopEnd

if.then27:                                        ; preds = %loopEntry
  %137 = load i32*, i32** %arr.addr, align 8, !dbg !97
  %138 = load i32, i32* %i, align 4, !dbg !98
  %139 = load i32, i32* %right.addr, align 4, !dbg !99
  call void @quicksort(i32* %137, i32 %138, i32 %139), !dbg !100
  store i32 -1254737055, i32* %switchVar
  br label %loopEnd

if.end28:                                         ; preds = %loopEntry
  ret void, !dbg !101

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1405082970, i32* %switchVar
  br label %loopEnd

originalBB29alteredBB:                            ; preds = %loopEntry
  %140 = load i32*, i32** %arr.addr, align 8, !dbg !68
  %141 = load i32, i32* %j, align 4, !dbg !69
  %idxprom8alteredBB = sext i32 %141 to i64, !dbg !68
  %arrayidx9alteredBB = getelementptr inbounds i32, i32* %140, i64 %idxprom8alteredBB, !dbg !68
  %142 = load i32, i32* %arrayidx9alteredBB, align 4, !dbg !68
  %143 = load i32, i32* %pivot, align 4, !dbg !70
  %cmp10alteredBB = icmp sgt i32 %142, %143, !dbg !71
  store i32 -1705225863, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB29alteredBB, %originalBBalteredBB, %if.then27, %if.end25, %if.then24, %while.end22, %if.end21, %if.then14, %while.end12, %while.body11, %originalBBpart231, %originalBB29, %while.cond7, %while.end, %while.body6, %while.cond2, %originalBBpart2, %originalBB, %while.body, %while.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !102 {
entry:
  %.reg2mem100 = alloca i32
  %cmp22.reg2mem = alloca i1
  %cmp18.reg2mem = alloca i1
  %cmp3.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %mode = alloca i32, align 4
  %mode_count = alloca i32, align 4
  %current = alloca i32, align 4
  %current_count = alloca i32, align 4
  %i11 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !108, metadata !DIExpression()), !dbg !109
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !110, metadata !DIExpression()), !dbg !111
  %0 = load i32, i32* %argc.addr, align 4, !dbg !112
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1302546045, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar99 = load i32, i32* %switchVar
  switch i32 %switchVar99, label %switchDefault [
    i32 1302546045, label %first
    i32 -1011691522, label %if.then
    i32 1928406539, label %if.end
    i32 1525567125, label %if.then1
    i32 -405493561, label %if.end2
    i32 -58021676, label %originalBB
    i32 10739244, label %originalBBpart2
    i32 -622029217, label %for.cond
    i32 -1702185132, label %originalBB37
    i32 2110500322, label %originalBBpart239
    i32 -515185406, label %for.body
    i32 -86652124, label %for.inc
    i32 -652623926, label %for.end
    i32 1121075005, label %originalBB41
    i32 651061586, label %originalBBpart248
    i32 1107282376, label %for.cond12
    i32 1083815624, label %for.body15
    i32 1252191735, label %originalBB50
    i32 673477695, label %originalBBpart252
    i32 -374283202, label %if.then20
    i32 1270082920, label %originalBB54
    i32 -176179198, label %originalBBpart261
    i32 -1047985244, label %if.else
    i32 1136128692, label %originalBB63
    i32 613798914, label %originalBBpart265
    i32 -83931556, label %if.then24
    i32 68655922, label %if.end25
    i32 352782767, label %originalBB67
    i32 -299713191, label %originalBBpart269
    i32 868859169, label %if.end28
    i32 -1374431562, label %originalBB71
    i32 -1564823019, label %originalBBpart273
    i32 -1989427584, label %for.inc29
    i32 -513231771, label %originalBB75
    i32 598485804, label %originalBBpart293
    i32 23110837, label %for.end31
    i32 -305637975, label %if.then34
    i32 -185397217, label %if.end35
    i32 -1778041574, label %return
    i32 -901976664, label %originalBB95
    i32 1700402218, label %originalBBpart297
    i32 -1953131284, label %originalBBalteredBB
    i32 -1053084624, label %originalBB37alteredBB
    i32 355714962, label %originalBB41alteredBB
    i32 -924615513, label %originalBB50alteredBB
    i32 1092694468, label %originalBB54alteredBB
    i32 -1081935663, label %originalBB63alteredBB
    i32 -1388325241, label %originalBB67alteredBB
    i32 1001490664, label %originalBB71alteredBB
    i32 996206118, label %originalBB75alteredBB
    i32 -88227781, label %originalBB95alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !114
  %1 = select i1 %cmp, i32 -1011691522, i32 1928406539
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !115
  store i32 -1778041574, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !117, metadata !DIExpression()), !dbg !118
  %2 = load i32, i32* %argc.addr, align 4, !dbg !119
  %3 = sub i32 0, 1
  %4 = add i32 %2, %3
  %sub = sub nsw i32 %2, 1, !dbg !120
  store i32 %4, i32* %n, align 4, !dbg !118
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !121, metadata !DIExpression()), !dbg !122
  %5 = load i32, i32* %n, align 4, !dbg !123
  %conv = sext i32 %5 to i64, !dbg !123
  %mul = mul i64 %conv, 4, !dbg !124
  %call = call i8* @malloc(i64 %mul), !dbg !125
  %6 = bitcast i8* %call to i32*, !dbg !126
  store i32* %6, i32** %arr, align 8, !dbg !122
  %7 = load i32*, i32** %arr, align 8, !dbg !127
  %tobool = icmp ne i32* %7, null, !dbg !127
  %8 = select i1 %tobool, i32 -405493561, i32 1525567125
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !129
  store i32 -1778041574, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !131, metadata !DIExpression()), !dbg !133
  %9 = load i32, i32* @x.3
  %10 = load i32, i32* @y.4
  %11 = sub i32 %9, -517688331
  %12 = sub i32 %11, 1
  %13 = add i32 %12, -517688331
  %14 = sub i32 %9, 1
  %15 = mul i32 %9, %13
  %16 = urem i32 %15, 2
  %17 = icmp eq i32 %16, 0
  %18 = icmp slt i32 %10, 10
  %19 = xor i1 %17, true
  %20 = xor i1 %18, true
  %21 = xor i1 true, true
  %22 = and i1 %19, true
  %23 = and i1 %17, %21
  %24 = and i1 %20, true
  %25 = and i1 %18, %21
  %26 = or i1 %22, %23
  %27 = or i1 %24, %25
  %28 = xor i1 %26, %27
  %29 = or i1 %19, %20
  %30 = xor i1 %29, true
  %31 = or i1 true, %21
  %32 = and i1 %30, %31
  %33 = or i1 %28, %32
  %34 = or i1 %17, %18
  %35 = select i1 %33, i32 -58021676, i32 -1953131284
  store i32 %35, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !133
  %36 = load i32, i32* @x.3
  %37 = load i32, i32* @y.4
  %38 = sub i32 0, 1
  %39 = add i32 %36, %38
  %40 = sub i32 %36, 1
  %41 = mul i32 %36, %39
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %37, 10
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
  %61 = select i1 %59, i32 10739244, i32 -1953131284
  store i32 %61, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -622029217, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %62 = load i32, i32* @x.3
  %63 = load i32, i32* @y.4
  %64 = sub i32 0, 1
  %65 = add i32 %62, %64
  %66 = sub i32 %62, 1
  %67 = mul i32 %62, %65
  %68 = urem i32 %67, 2
  %69 = icmp eq i32 %68, 0
  %70 = icmp slt i32 %63, 10
  %71 = xor i1 %69, true
  %72 = xor i1 %70, true
  %73 = xor i1 false, true
  %74 = and i1 %71, false
  %75 = and i1 %69, %73
  %76 = and i1 %72, false
  %77 = and i1 %70, %73
  %78 = or i1 %74, %75
  %79 = or i1 %76, %77
  %80 = xor i1 %78, %79
  %81 = or i1 %71, %72
  %82 = xor i1 %81, true
  %83 = or i1 false, %73
  %84 = and i1 %82, %83
  %85 = or i1 %80, %84
  %86 = or i1 %69, %70
  %87 = select i1 %85, i32 -1702185132, i32 -1053084624
  store i32 %87, i32* %switchVar
  br label %loopEnd

originalBB37:                                     ; preds = %loopEntry
  %88 = load i32, i32* %i, align 4, !dbg !134
  %89 = load i32, i32* %n, align 4, !dbg !136
  %cmp3 = icmp slt i32 %88, %89, !dbg !137
  store i1 %cmp3, i1* %cmp3.reg2mem
  %90 = load i32, i32* @x.3
  %91 = load i32, i32* @y.4
  %92 = sub i32 0, 1
  %93 = add i32 %90, %92
  %94 = sub i32 %90, 1
  %95 = mul i32 %90, %93
  %96 = urem i32 %95, 2
  %97 = icmp eq i32 %96, 0
  %98 = icmp slt i32 %91, 10
  %99 = and i1 %97, %98
  %100 = xor i1 %97, %98
  %101 = or i1 %99, %100
  %102 = or i1 %97, %98
  %103 = select i1 %101, i32 2110500322, i32 -1053084624
  store i32 %103, i32* %switchVar
  br label %loopEnd

originalBBpart239:                                ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %104 = select i1 %cmp3.reload, i32 -515185406, i32 -652623926
  store i32 %104, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %105 = load i8**, i8*** %argv.addr, align 8, !dbg !138
  %106 = load i32, i32* %i, align 4, !dbg !140
  %107 = sub i32 %106, 943500341
  %108 = add i32 %107, 1
  %109 = add i32 %108, 943500341
  %add = add nsw i32 %106, 1, !dbg !141
  %idxprom = sext i32 %109 to i64, !dbg !138
  %arrayidx = getelementptr inbounds i8*, i8** %105, i64 %idxprom, !dbg !138
  %110 = load i8*, i8** %arrayidx, align 8, !dbg !138
  %call5 = call i32 @atoi(i8* %110), !dbg !142
  %111 = load i32*, i32** %arr, align 8, !dbg !143
  %112 = load i32, i32* %i, align 4, !dbg !144
  %idxprom6 = sext i32 %112 to i64, !dbg !143
  %arrayidx7 = getelementptr inbounds i32, i32* %111, i64 %idxprom6, !dbg !143
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !145
  store i32 -86652124, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %113 = load i32, i32* %i, align 4, !dbg !146
  %114 = add i32 %113, 650434215
  %115 = add i32 %114, 1
  %116 = sub i32 %115, 650434215
  %inc = add nsw i32 %113, 1, !dbg !146
  store i32 %116, i32* %i, align 4, !dbg !146
  store i32 -622029217, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %117 = load i32, i32* @x.3
  %118 = load i32, i32* @y.4
  %119 = add i32 %117, 364406524
  %120 = sub i32 %119, 1
  %121 = sub i32 %120, 364406524
  %122 = sub i32 %117, 1
  %123 = mul i32 %117, %121
  %124 = urem i32 %123, 2
  %125 = icmp eq i32 %124, 0
  %126 = icmp slt i32 %118, 10
  %127 = and i1 %125, %126
  %128 = xor i1 %125, %126
  %129 = or i1 %127, %128
  %130 = or i1 %125, %126
  %131 = select i1 %129, i32 1121075005, i32 355714962
  store i32 %131, i32* %switchVar
  br label %loopEnd

originalBB41:                                     ; preds = %loopEntry
  %132 = load i32*, i32** %arr, align 8, !dbg !147
  %133 = load i32, i32* %n, align 4, !dbg !148
  %134 = add i32 %133, 1824888293
  %135 = sub i32 %134, 1
  %136 = sub i32 %135, 1824888293
  %sub8 = sub nsw i32 %133, 1, !dbg !149
  call void @quicksort(i32* %132, i32 0, i32 %136), !dbg !150
  call void @llvm.dbg.declare(metadata i32* %mode, metadata !151, metadata !DIExpression()), !dbg !152
  %137 = load i32*, i32** %arr, align 8, !dbg !153
  %arrayidx9 = getelementptr inbounds i32, i32* %137, i64 0, !dbg !153
  %138 = load i32, i32* %arrayidx9, align 4, !dbg !153
  store i32 %138, i32* %mode, align 4, !dbg !152
  call void @llvm.dbg.declare(metadata i32* %mode_count, metadata !154, metadata !DIExpression()), !dbg !155
  store i32 1, i32* %mode_count, align 4, !dbg !155
  call void @llvm.dbg.declare(metadata i32* %current, metadata !156, metadata !DIExpression()), !dbg !157
  %139 = load i32*, i32** %arr, align 8, !dbg !158
  %arrayidx10 = getelementptr inbounds i32, i32* %139, i64 0, !dbg !158
  %140 = load i32, i32* %arrayidx10, align 4, !dbg !158
  store i32 %140, i32* %current, align 4, !dbg !157
  call void @llvm.dbg.declare(metadata i32* %current_count, metadata !159, metadata !DIExpression()), !dbg !160
  store i32 1, i32* %current_count, align 4, !dbg !160
  call void @llvm.dbg.declare(metadata i32* %i11, metadata !161, metadata !DIExpression()), !dbg !163
  store i32 1, i32* %i11, align 4, !dbg !163
  %141 = load i32, i32* @x.3
  %142 = load i32, i32* @y.4
  %143 = add i32 %141, -1440062240
  %144 = sub i32 %143, 1
  %145 = sub i32 %144, -1440062240
  %146 = sub i32 %141, 1
  %147 = mul i32 %141, %145
  %148 = urem i32 %147, 2
  %149 = icmp eq i32 %148, 0
  %150 = icmp slt i32 %142, 10
  %151 = xor i1 %149, true
  %152 = xor i1 %150, true
  %153 = xor i1 true, true
  %154 = and i1 %151, true
  %155 = and i1 %149, %153
  %156 = and i1 %152, true
  %157 = and i1 %150, %153
  %158 = or i1 %154, %155
  %159 = or i1 %156, %157
  %160 = xor i1 %158, %159
  %161 = or i1 %151, %152
  %162 = xor i1 %161, true
  %163 = or i1 true, %153
  %164 = and i1 %162, %163
  %165 = or i1 %160, %164
  %166 = or i1 %149, %150
  %167 = select i1 %165, i32 651061586, i32 355714962
  store i32 %167, i32* %switchVar
  br label %loopEnd

originalBBpart248:                                ; preds = %loopEntry
  store i32 1107282376, i32* %switchVar
  br label %loopEnd

for.cond12:                                       ; preds = %loopEntry
  %168 = load i32, i32* %i11, align 4, !dbg !164
  %169 = load i32, i32* %n, align 4, !dbg !166
  %cmp13 = icmp slt i32 %168, %169, !dbg !167
  %170 = select i1 %cmp13, i32 1083815624, i32 23110837
  store i32 %170, i32* %switchVar
  br label %loopEnd

for.body15:                                       ; preds = %loopEntry
  %171 = load i32, i32* @x.3
  %172 = load i32, i32* @y.4
  %173 = sub i32 %171, 1845545283
  %174 = sub i32 %173, 1
  %175 = add i32 %174, 1845545283
  %176 = sub i32 %171, 1
  %177 = mul i32 %171, %175
  %178 = urem i32 %177, 2
  %179 = icmp eq i32 %178, 0
  %180 = icmp slt i32 %172, 10
  %181 = and i1 %179, %180
  %182 = xor i1 %179, %180
  %183 = or i1 %181, %182
  %184 = or i1 %179, %180
  %185 = select i1 %183, i32 1252191735, i32 -924615513
  store i32 %185, i32* %switchVar
  br label %loopEnd

originalBB50:                                     ; preds = %loopEntry
  %186 = load i32*, i32** %arr, align 8, !dbg !168
  %187 = load i32, i32* %i11, align 4, !dbg !171
  %idxprom16 = sext i32 %187 to i64, !dbg !168
  %arrayidx17 = getelementptr inbounds i32, i32* %186, i64 %idxprom16, !dbg !168
  %188 = load i32, i32* %arrayidx17, align 4, !dbg !168
  %189 = load i32, i32* %current, align 4, !dbg !172
  %cmp18 = icmp eq i32 %188, %189, !dbg !173
  store i1 %cmp18, i1* %cmp18.reg2mem
  %190 = load i32, i32* @x.3
  %191 = load i32, i32* @y.4
  %192 = sub i32 0, 1
  %193 = add i32 %190, %192
  %194 = sub i32 %190, 1
  %195 = mul i32 %190, %193
  %196 = urem i32 %195, 2
  %197 = icmp eq i32 %196, 0
  %198 = icmp slt i32 %191, 10
  %199 = and i1 %197, %198
  %200 = xor i1 %197, %198
  %201 = or i1 %199, %200
  %202 = or i1 %197, %198
  %203 = select i1 %201, i32 673477695, i32 -924615513
  store i32 %203, i32* %switchVar
  br label %loopEnd

originalBBpart252:                                ; preds = %loopEntry
  %cmp18.reload = load volatile i1, i1* %cmp18.reg2mem
  %204 = select i1 %cmp18.reload, i32 -374283202, i32 -1047985244
  store i32 %204, i32* %switchVar
  br label %loopEnd

if.then20:                                        ; preds = %loopEntry
  %205 = load i32, i32* @x.3
  %206 = load i32, i32* @y.4
  %207 = sub i32 0, 1
  %208 = add i32 %205, %207
  %209 = sub i32 %205, 1
  %210 = mul i32 %205, %208
  %211 = urem i32 %210, 2
  %212 = icmp eq i32 %211, 0
  %213 = icmp slt i32 %206, 10
  %214 = xor i1 %212, true
  %215 = xor i1 %213, true
  %216 = xor i1 false, true
  %217 = and i1 %214, false
  %218 = and i1 %212, %216
  %219 = and i1 %215, false
  %220 = and i1 %213, %216
  %221 = or i1 %217, %218
  %222 = or i1 %219, %220
  %223 = xor i1 %221, %222
  %224 = or i1 %214, %215
  %225 = xor i1 %224, true
  %226 = or i1 false, %216
  %227 = and i1 %225, %226
  %228 = or i1 %223, %227
  %229 = or i1 %212, %213
  %230 = select i1 %228, i32 1270082920, i32 1092694468
  store i32 %230, i32* %switchVar
  br label %loopEnd

originalBB54:                                     ; preds = %loopEntry
  %231 = load i32, i32* %current_count, align 4, !dbg !174
  %232 = add i32 %231, 1160299692
  %233 = add i32 %232, 1
  %234 = sub i32 %233, 1160299692
  %inc21 = add nsw i32 %231, 1, !dbg !174
  store i32 %234, i32* %current_count, align 4, !dbg !174
  %235 = load i32, i32* @x.3
  %236 = load i32, i32* @y.4
  %237 = add i32 %235, -1937342626
  %238 = sub i32 %237, 1
  %239 = sub i32 %238, -1937342626
  %240 = sub i32 %235, 1
  %241 = mul i32 %235, %239
  %242 = urem i32 %241, 2
  %243 = icmp eq i32 %242, 0
  %244 = icmp slt i32 %236, 10
  %245 = xor i1 %243, true
  %246 = xor i1 %244, true
  %247 = xor i1 false, true
  %248 = and i1 %245, false
  %249 = and i1 %243, %247
  %250 = and i1 %246, false
  %251 = and i1 %244, %247
  %252 = or i1 %248, %249
  %253 = or i1 %250, %251
  %254 = xor i1 %252, %253
  %255 = or i1 %245, %246
  %256 = xor i1 %255, true
  %257 = or i1 false, %247
  %258 = and i1 %256, %257
  %259 = or i1 %254, %258
  %260 = or i1 %243, %244
  %261 = select i1 %259, i32 -176179198, i32 1092694468
  store i32 %261, i32* %switchVar
  br label %loopEnd

originalBBpart261:                                ; preds = %loopEntry
  store i32 868859169, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %262 = load i32, i32* @x.3
  %263 = load i32, i32* @y.4
  %264 = sub i32 %262, 121956396
  %265 = sub i32 %264, 1
  %266 = add i32 %265, 121956396
  %267 = sub i32 %262, 1
  %268 = mul i32 %262, %266
  %269 = urem i32 %268, 2
  %270 = icmp eq i32 %269, 0
  %271 = icmp slt i32 %263, 10
  %272 = xor i1 %270, true
  %273 = xor i1 %271, true
  %274 = xor i1 true, true
  %275 = and i1 %272, true
  %276 = and i1 %270, %274
  %277 = and i1 %273, true
  %278 = and i1 %271, %274
  %279 = or i1 %275, %276
  %280 = or i1 %277, %278
  %281 = xor i1 %279, %280
  %282 = or i1 %272, %273
  %283 = xor i1 %282, true
  %284 = or i1 true, %274
  %285 = and i1 %283, %284
  %286 = or i1 %281, %285
  %287 = or i1 %270, %271
  %288 = select i1 %286, i32 1136128692, i32 -1081935663
  store i32 %288, i32* %switchVar
  br label %loopEnd

originalBB63:                                     ; preds = %loopEntry
  %289 = load i32, i32* %current_count, align 4, !dbg !176
  %290 = load i32, i32* %mode_count, align 4, !dbg !179
  %cmp22 = icmp sgt i32 %289, %290, !dbg !180
  store i1 %cmp22, i1* %cmp22.reg2mem
  %291 = load i32, i32* @x.3
  %292 = load i32, i32* @y.4
  %293 = add i32 %291, -39680669
  %294 = sub i32 %293, 1
  %295 = sub i32 %294, -39680669
  %296 = sub i32 %291, 1
  %297 = mul i32 %291, %295
  %298 = urem i32 %297, 2
  %299 = icmp eq i32 %298, 0
  %300 = icmp slt i32 %292, 10
  %301 = and i1 %299, %300
  %302 = xor i1 %299, %300
  %303 = or i1 %301, %302
  %304 = or i1 %299, %300
  %305 = select i1 %303, i32 613798914, i32 -1081935663
  store i32 %305, i32* %switchVar
  br label %loopEnd

originalBBpart265:                                ; preds = %loopEntry
  %cmp22.reload = load volatile i1, i1* %cmp22.reg2mem
  %306 = select i1 %cmp22.reload, i32 -83931556, i32 68655922
  store i32 %306, i32* %switchVar
  br label %loopEnd

if.then24:                                        ; preds = %loopEntry
  %307 = load i32, i32* %current, align 4, !dbg !181
  store i32 %307, i32* %mode, align 4, !dbg !183
  %308 = load i32, i32* %current_count, align 4, !dbg !184
  store i32 %308, i32* %mode_count, align 4, !dbg !185
  store i32 68655922, i32* %switchVar
  br label %loopEnd

if.end25:                                         ; preds = %loopEntry
  %309 = load i32, i32* @x.3
  %310 = load i32, i32* @y.4
  %311 = sub i32 0, 1
  %312 = add i32 %309, %311
  %313 = sub i32 %309, 1
  %314 = mul i32 %309, %312
  %315 = urem i32 %314, 2
  %316 = icmp eq i32 %315, 0
  %317 = icmp slt i32 %310, 10
  %318 = and i1 %316, %317
  %319 = xor i1 %316, %317
  %320 = or i1 %318, %319
  %321 = or i1 %316, %317
  %322 = select i1 %320, i32 352782767, i32 -1388325241
  store i32 %322, i32* %switchVar
  br label %loopEnd

originalBB67:                                     ; preds = %loopEntry
  %323 = load i32*, i32** %arr, align 8, !dbg !186
  %324 = load i32, i32* %i11, align 4, !dbg !187
  %idxprom26 = sext i32 %324 to i64, !dbg !186
  %arrayidx27 = getelementptr inbounds i32, i32* %323, i64 %idxprom26, !dbg !186
  %325 = load i32, i32* %arrayidx27, align 4, !dbg !186
  store i32 %325, i32* %current, align 4, !dbg !188
  store i32 1, i32* %current_count, align 4, !dbg !189
  %326 = load i32, i32* @x.3
  %327 = load i32, i32* @y.4
  %328 = add i32 %326, 2034423238
  %329 = sub i32 %328, 1
  %330 = sub i32 %329, 2034423238
  %331 = sub i32 %326, 1
  %332 = mul i32 %326, %330
  %333 = urem i32 %332, 2
  %334 = icmp eq i32 %333, 0
  %335 = icmp slt i32 %327, 10
  %336 = and i1 %334, %335
  %337 = xor i1 %334, %335
  %338 = or i1 %336, %337
  %339 = or i1 %334, %335
  %340 = select i1 %338, i32 -299713191, i32 -1388325241
  store i32 %340, i32* %switchVar
  br label %loopEnd

originalBBpart269:                                ; preds = %loopEntry
  store i32 868859169, i32* %switchVar
  br label %loopEnd

if.end28:                                         ; preds = %loopEntry
  %341 = load i32, i32* @x.3
  %342 = load i32, i32* @y.4
  %343 = sub i32 0, 1
  %344 = add i32 %341, %343
  %345 = sub i32 %341, 1
  %346 = mul i32 %341, %344
  %347 = urem i32 %346, 2
  %348 = icmp eq i32 %347, 0
  %349 = icmp slt i32 %342, 10
  %350 = xor i1 %348, true
  %351 = xor i1 %349, true
  %352 = xor i1 false, true
  %353 = and i1 %350, false
  %354 = and i1 %348, %352
  %355 = and i1 %351, false
  %356 = and i1 %349, %352
  %357 = or i1 %353, %354
  %358 = or i1 %355, %356
  %359 = xor i1 %357, %358
  %360 = or i1 %350, %351
  %361 = xor i1 %360, true
  %362 = or i1 false, %352
  %363 = and i1 %361, %362
  %364 = or i1 %359, %363
  %365 = or i1 %348, %349
  %366 = select i1 %364, i32 -1374431562, i32 1001490664
  store i32 %366, i32* %switchVar
  br label %loopEnd

originalBB71:                                     ; preds = %loopEntry
  %367 = load i32, i32* @x.3
  %368 = load i32, i32* @y.4
  %369 = sub i32 0, 1
  %370 = add i32 %367, %369
  %371 = sub i32 %367, 1
  %372 = mul i32 %367, %370
  %373 = urem i32 %372, 2
  %374 = icmp eq i32 %373, 0
  %375 = icmp slt i32 %368, 10
  %376 = and i1 %374, %375
  %377 = xor i1 %374, %375
  %378 = or i1 %376, %377
  %379 = or i1 %374, %375
  %380 = select i1 %378, i32 -1564823019, i32 1001490664
  store i32 %380, i32* %switchVar
  br label %loopEnd

originalBBpart273:                                ; preds = %loopEntry
  store i32 -1989427584, i32* %switchVar
  br label %loopEnd

for.inc29:                                        ; preds = %loopEntry
  %381 = load i32, i32* @x.3
  %382 = load i32, i32* @y.4
  %383 = add i32 %381, -437340184
  %384 = sub i32 %383, 1
  %385 = sub i32 %384, -437340184
  %386 = sub i32 %381, 1
  %387 = mul i32 %381, %385
  %388 = urem i32 %387, 2
  %389 = icmp eq i32 %388, 0
  %390 = icmp slt i32 %382, 10
  %391 = and i1 %389, %390
  %392 = xor i1 %389, %390
  %393 = or i1 %391, %392
  %394 = or i1 %389, %390
  %395 = select i1 %393, i32 -513231771, i32 996206118
  store i32 %395, i32* %switchVar
  br label %loopEnd

originalBB75:                                     ; preds = %loopEntry
  %396 = load i32, i32* %i11, align 4, !dbg !190
  %397 = add i32 %396, -1916084228
  %398 = add i32 %397, 1
  %399 = sub i32 %398, -1916084228
  %inc30 = add nsw i32 %396, 1, !dbg !190
  store i32 %399, i32* %i11, align 4, !dbg !190
  %400 = load i32, i32* @x.3
  %401 = load i32, i32* @y.4
  %402 = sub i32 0, 1
  %403 = add i32 %400, %402
  %404 = sub i32 %400, 1
  %405 = mul i32 %400, %403
  %406 = urem i32 %405, 2
  %407 = icmp eq i32 %406, 0
  %408 = icmp slt i32 %401, 10
  %409 = xor i1 %407, true
  %410 = xor i1 %408, true
  %411 = xor i1 true, true
  %412 = and i1 %409, true
  %413 = and i1 %407, %411
  %414 = and i1 %410, true
  %415 = and i1 %408, %411
  %416 = or i1 %412, %413
  %417 = or i1 %414, %415
  %418 = xor i1 %416, %417
  %419 = or i1 %409, %410
  %420 = xor i1 %419, true
  %421 = or i1 true, %411
  %422 = and i1 %420, %421
  %423 = or i1 %418, %422
  %424 = or i1 %407, %408
  %425 = select i1 %423, i32 598485804, i32 996206118
  store i32 %425, i32* %switchVar
  br label %loopEnd

originalBBpart293:                                ; preds = %loopEntry
  store i32 1107282376, i32* %switchVar
  br label %loopEnd

for.end31:                                        ; preds = %loopEntry
  %426 = load i32, i32* %current_count, align 4, !dbg !191
  %427 = load i32, i32* %mode_count, align 4, !dbg !193
  %cmp32 = icmp sgt i32 %426, %427, !dbg !194
  %428 = select i1 %cmp32, i32 -305637975, i32 -185397217
  store i32 %428, i32* %switchVar
  br label %loopEnd

if.then34:                                        ; preds = %loopEntry
  %429 = load i32, i32* %current, align 4, !dbg !195
  store i32 %429, i32* %mode, align 4, !dbg !197
  %430 = load i32, i32* %current_count, align 4, !dbg !198
  store i32 %430, i32* %mode_count, align 4, !dbg !199
  store i32 -185397217, i32* %switchVar
  br label %loopEnd

if.end35:                                         ; preds = %loopEntry
  %431 = load i32, i32* %mode, align 4, !dbg !200
  store i32 %431, i32* @result, align 4, !dbg !201
  %432 = load i32*, i32** %arr, align 8, !dbg !202
  %433 = bitcast i32* %432 to i8*, !dbg !202
  call void @free(i8* %433), !dbg !203
  %call36 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !204
  store i32 0, i32* %retval, align 4, !dbg !205
  store i32 -1778041574, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %434 = load i32, i32* @x.3
  %435 = load i32, i32* @y.4
  %436 = add i32 %434, 2071686450
  %437 = sub i32 %436, 1
  %438 = sub i32 %437, 2071686450
  %439 = sub i32 %434, 1
  %440 = mul i32 %434, %438
  %441 = urem i32 %440, 2
  %442 = icmp eq i32 %441, 0
  %443 = icmp slt i32 %435, 10
  %444 = and i1 %442, %443
  %445 = xor i1 %442, %443
  %446 = or i1 %444, %445
  %447 = or i1 %442, %443
  %448 = select i1 %446, i32 -901976664, i32 -88227781
  store i32 %448, i32* %switchVar
  br label %loopEnd

originalBB95:                                     ; preds = %loopEntry
  %449 = load i32, i32* %retval, align 4, !dbg !206
  store i32 %449, i32* %.reg2mem100
  %450 = load i32, i32* @x.3
  %451 = load i32, i32* @y.4
  %452 = sub i32 0, 1
  %453 = add i32 %450, %452
  %454 = sub i32 %450, 1
  %455 = mul i32 %450, %453
  %456 = urem i32 %455, 2
  %457 = icmp eq i32 %456, 0
  %458 = icmp slt i32 %451, 10
  %459 = xor i1 %457, true
  %460 = xor i1 %458, true
  %461 = xor i1 false, true
  %462 = and i1 %459, false
  %463 = and i1 %457, %461
  %464 = and i1 %460, false
  %465 = and i1 %458, %461
  %466 = or i1 %462, %463
  %467 = or i1 %464, %465
  %468 = xor i1 %466, %467
  %469 = or i1 %459, %460
  %470 = xor i1 %469, true
  %471 = or i1 false, %461
  %472 = and i1 %470, %471
  %473 = or i1 %468, %472
  %474 = or i1 %457, %458
  %475 = select i1 %473, i32 1700402218, i32 -88227781
  store i32 %475, i32* %switchVar
  br label %loopEnd

originalBBpart297:                                ; preds = %loopEntry
  %.reload101 = load volatile i32, i32* %.reg2mem100
  ret i32 %.reload101, !dbg !206

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !133
  store i32 -58021676, i32* %switchVar
  br label %loopEnd

originalBB37alteredBB:                            ; preds = %loopEntry
  %476 = load i32, i32* %i, align 4, !dbg !134
  %477 = load i32, i32* %n, align 4, !dbg !136
  %cmp3alteredBB = icmp slt i32 %476, %477, !dbg !137
  store i32 -1702185132, i32* %switchVar
  br label %loopEnd

originalBB41alteredBB:                            ; preds = %loopEntry
  %478 = load i32*, i32** %arr, align 8, !dbg !147
  %479 = load i32, i32* %n, align 4, !dbg !148
  %480 = sub i32 0, 790659375
  %481 = sub i32 %480, %479
  %482 = add i32 %481, 790659375
  %_ = sub i32 0, %479
  %483 = add i32 %482, 2106311225
  %484 = add i32 %483, 1
  %485 = sub i32 %484, 2106311225
  %gen = add i32 %482, 1
  %_42 = shl i32 %479, 1
  %486 = add i32 %479, 2089111426
  %487 = sub i32 %486, 1
  %488 = sub i32 %487, 2089111426
  %_43 = sub i32 %479, 1
  %gen44 = mul i32 %488, 1
  %489 = add i32 %479, 772381984
  %490 = sub i32 %489, 1
  %491 = sub i32 %490, 772381984
  %_45 = sub i32 %479, 1
  %gen46 = mul i32 %491, 1
  %492 = sub i32 %479, -613664568
  %493 = sub i32 %492, 1
  %494 = add i32 %493, -613664568
  %sub8alteredBB = sub nsw i32 %479, 1, !dbg !149
  call void @quicksort(i32* %478, i32 0, i32 %494), !dbg !150
  call void @llvm.dbg.declare(metadata !4, metadata !207, metadata !DIExpression()), !dbg !152
  %495 = load i32*, i32** %arr, align 8, !dbg !153
  %arrayidx9alteredBB = getelementptr inbounds i32, i32* %495, i64 0, !dbg !153
  %496 = load i32, i32* %arrayidx9alteredBB, align 4, !dbg !153
  store i32 %496, i32* %mode, align 4, !dbg !152
  call void @llvm.dbg.declare(metadata !4, metadata !213, metadata !DIExpression()), !dbg !155
  store i32 1, i32* %mode_count, align 4, !dbg !155
  call void @llvm.dbg.declare(metadata !4, metadata !214, metadata !DIExpression()), !dbg !157
  %497 = load i32*, i32** %arr, align 8, !dbg !158
  %arrayidx10alteredBB = getelementptr inbounds i32, i32* %497, i64 0, !dbg !158
  %498 = load i32, i32* %arrayidx10alteredBB, align 4, !dbg !158
  store i32 %498, i32* %current, align 4, !dbg !157
  call void @llvm.dbg.declare(metadata !4, metadata !215, metadata !DIExpression()), !dbg !160
  store i32 1, i32* %current_count, align 4, !dbg !160
  call void @llvm.dbg.declare(metadata !4, metadata !216, metadata !DIExpression()), !dbg !163
  store i32 1, i32* %i11, align 4, !dbg !163
  store i32 1121075005, i32* %switchVar
  br label %loopEnd

originalBB50alteredBB:                            ; preds = %loopEntry
  %499 = load i32*, i32** %arr, align 8, !dbg !168
  %500 = load i32, i32* %i11, align 4, !dbg !171
  %idxprom16alteredBB = sext i32 %500 to i64, !dbg !168
  %arrayidx17alteredBB = getelementptr inbounds i32, i32* %499, i64 %idxprom16alteredBB, !dbg !168
  %501 = load i32, i32* %arrayidx17alteredBB, align 4, !dbg !168
  %502 = load i32, i32* %current, align 4, !dbg !172
  %cmp18alteredBB = icmp eq i32 %501, %502, !dbg !173
  store i32 1252191735, i32* %switchVar
  br label %loopEnd

originalBB54alteredBB:                            ; preds = %loopEntry
  %503 = load i32, i32* %current_count, align 4, !dbg !174
  %504 = add i32 0, 962313656
  %505 = sub i32 %504, %503
  %506 = sub i32 %505, 962313656
  %_55 = sub i32 0, %503
  %507 = add i32 %506, 670432257
  %508 = add i32 %507, 1
  %509 = sub i32 %508, 670432257
  %gen56 = add i32 %506, 1
  %_57 = shl i32 %503, 1
  %510 = sub i32 0, -197213451
  %511 = sub i32 %510, %503
  %512 = add i32 %511, -197213451
  %_58 = sub i32 0, %503
  %513 = sub i32 %512, 653945031
  %514 = add i32 %513, 1
  %515 = add i32 %514, 653945031
  %gen59 = add i32 %512, 1
  %516 = add i32 %503, -1266352099
  %517 = add i32 %516, 1
  %518 = sub i32 %517, -1266352099
  %inc21alteredBB = add nsw i32 %503, 1, !dbg !174
  store i32 %518, i32* %current_count, align 4, !dbg !174
  store i32 1270082920, i32* %switchVar
  br label %loopEnd

originalBB63alteredBB:                            ; preds = %loopEntry
  %519 = load i32, i32* %current_count, align 4, !dbg !176
  %520 = load i32, i32* %mode_count, align 4, !dbg !179
  %cmp22alteredBB = icmp sgt i32 %519, %520, !dbg !180
  store i32 1136128692, i32* %switchVar
  br label %loopEnd

originalBB67alteredBB:                            ; preds = %loopEntry
  %521 = load i32*, i32** %arr, align 8, !dbg !186
  %522 = load i32, i32* %i11, align 4, !dbg !187
  %idxprom26alteredBB = sext i32 %522 to i64, !dbg !186
  %arrayidx27alteredBB = getelementptr inbounds i32, i32* %521, i64 %idxprom26alteredBB, !dbg !186
  %523 = load i32, i32* %arrayidx27alteredBB, align 4, !dbg !186
  store i32 %523, i32* %current, align 4, !dbg !188
  store i32 1, i32* %current_count, align 4, !dbg !189
  store i32 352782767, i32* %switchVar
  br label %loopEnd

originalBB71alteredBB:                            ; preds = %loopEntry
  store i32 -1374431562, i32* %switchVar
  br label %loopEnd

originalBB75alteredBB:                            ; preds = %loopEntry
  %524 = load i32, i32* %i11, align 4, !dbg !190
  %_76 = shl i32 %524, 1
  %525 = sub i32 0, %524
  %526 = add i32 0, %525
  %_77 = sub i32 0, %524
  %527 = sub i32 %526, 1585402281
  %528 = add i32 %527, 1
  %529 = add i32 %528, 1585402281
  %gen78 = add i32 %526, 1
  %530 = sub i32 0, 1938022292
  %531 = sub i32 %530, %524
  %532 = add i32 %531, 1938022292
  %_79 = sub i32 0, %524
  %533 = sub i32 0, 1
  %534 = sub i32 %532, %533
  %gen80 = add i32 %532, 1
  %535 = add i32 %524, -1050370724
  %536 = sub i32 %535, 1
  %537 = sub i32 %536, -1050370724
  %_81 = sub i32 %524, 1
  %gen82 = mul i32 %537, 1
  %538 = add i32 %524, 1885247130
  %539 = sub i32 %538, 1
  %540 = sub i32 %539, 1885247130
  %_83 = sub i32 %524, 1
  %gen84 = mul i32 %540, 1
  %541 = sub i32 0, %524
  %542 = add i32 0, %541
  %_85 = sub i32 0, %524
  %543 = sub i32 0, 1
  %544 = sub i32 %542, %543
  %gen86 = add i32 %542, 1
  %_87 = shl i32 %524, 1
  %545 = sub i32 0, %524
  %546 = add i32 0, %545
  %_88 = sub i32 0, %524
  %547 = sub i32 0, %546
  %548 = sub i32 0, 1
  %549 = add i32 %547, %548
  %550 = sub i32 0, %549
  %gen89 = add i32 %546, 1
  %551 = add i32 0, -341953948
  %552 = sub i32 %551, %524
  %553 = sub i32 %552, -341953948
  %_90 = sub i32 0, %524
  %554 = sub i32 0, 1
  %555 = sub i32 %553, %554
  %gen91 = add i32 %553, 1
  %556 = add i32 %524, -1171267385
  %557 = add i32 %556, 1
  %558 = sub i32 %557, -1171267385
  %inc30alteredBB = add nsw i32 %524, 1, !dbg !190
  store i32 %558, i32* %i11, align 4, !dbg !190
  store i32 -513231771, i32* %switchVar
  br label %loopEnd

originalBB95alteredBB:                            ; preds = %loopEntry
  %559 = load i32, i32* %retval, align 4, !dbg !206
  store i32 -901976664, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB95alteredBB, %originalBB75alteredBB, %originalBB71alteredBB, %originalBB67alteredBB, %originalBB63alteredBB, %originalBB54alteredBB, %originalBB50alteredBB, %originalBB41alteredBB, %originalBB37alteredBB, %originalBBalteredBB, %originalBB95, %return, %if.end35, %if.then34, %for.end31, %originalBBpart293, %originalBB75, %for.inc29, %originalBBpart273, %originalBB71, %if.end28, %originalBBpart269, %originalBB67, %if.end25, %if.then24, %originalBBpart265, %originalBB63, %if.else, %originalBBpart261, %originalBB54, %if.then20, %originalBBpart252, %originalBB50, %for.body15, %for.cond12, %originalBBpart248, %originalBB41, %for.end, %for.inc, %for.body, %originalBBpart239, %originalBB37, %for.cond, %originalBBpart2, %originalBB, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/mode.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/mode.c", directory: "/CC-Artifact")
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
!33 = distinct !DISubprogram(name: "quicksort", scope: !9, file: !9, line: 31, type: !34, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DISubroutineType(types: !35)
!35 = !{null, !6, !7, !7}
!36 = !DILocalVariable(name: "arr", arg: 1, scope: !33, file: !9, line: 31, type: !6)
!37 = !DILocation(line: 31, column: 21, scope: !33)
!38 = !DILocalVariable(name: "left", arg: 2, scope: !33, file: !9, line: 31, type: !7)
!39 = !DILocation(line: 31, column: 30, scope: !33)
!40 = !DILocalVariable(name: "right", arg: 3, scope: !33, file: !9, line: 31, type: !7)
!41 = !DILocation(line: 31, column: 40, scope: !33)
!42 = !DILocation(line: 32, column: 9, scope: !43)
!43 = distinct !DILexicalBlock(scope: !33, file: !9, line: 32, column: 9)
!44 = !DILocation(line: 32, column: 17, scope: !43)
!45 = !DILocation(line: 32, column: 14, scope: !43)
!46 = !DILocalVariable(name: "pivot", scope: !33, file: !9, line: 33, type: !7)
!47 = !DILocation(line: 33, column: 9, scope: !33)
!48 = !DILocation(line: 33, column: 17, scope: !33)
!49 = !DILocation(line: 33, column: 22, scope: !33)
!50 = !DILocation(line: 33, column: 29, scope: !33)
!51 = !DILocation(line: 33, column: 27, scope: !33)
!52 = !DILocation(line: 33, column: 36, scope: !33)
!53 = !DILocalVariable(name: "i", scope: !33, file: !9, line: 34, type: !7)
!54 = !DILocation(line: 34, column: 9, scope: !33)
!55 = !DILocation(line: 34, column: 13, scope: !33)
!56 = !DILocalVariable(name: "j", scope: !33, file: !9, line: 35, type: !7)
!57 = !DILocation(line: 35, column: 9, scope: !33)
!58 = !DILocation(line: 35, column: 13, scope: !33)
!59 = !DILocation(line: 36, column: 12, scope: !33)
!60 = !DILocation(line: 36, column: 17, scope: !33)
!61 = !DILocation(line: 36, column: 14, scope: !33)
!62 = !DILocation(line: 37, column: 16, scope: !63)
!63 = distinct !DILexicalBlock(scope: !33, file: !9, line: 36, column: 20)
!64 = !DILocation(line: 37, column: 20, scope: !63)
!65 = !DILocation(line: 37, column: 25, scope: !63)
!66 = !DILocation(line: 37, column: 23, scope: !63)
!67 = !DILocation(line: 37, column: 33, scope: !63)
!68 = !DILocation(line: 38, column: 16, scope: !63)
!69 = !DILocation(line: 38, column: 20, scope: !63)
!70 = !DILocation(line: 38, column: 25, scope: !63)
!71 = !DILocation(line: 38, column: 23, scope: !63)
!72 = !DILocation(line: 38, column: 33, scope: !63)
!73 = !DILocation(line: 39, column: 13, scope: !74)
!74 = distinct !DILexicalBlock(scope: !63, file: !9, line: 39, column: 13)
!75 = !DILocation(line: 39, column: 18, scope: !74)
!76 = !DILocation(line: 39, column: 15, scope: !74)
!77 = !DILocation(line: 40, column: 19, scope: !78)
!78 = distinct !DILexicalBlock(scope: !74, file: !9, line: 39, column: 21)
!79 = !DILocation(line: 40, column: 23, scope: !78)
!80 = !DILocation(line: 40, column: 28, scope: !78)
!81 = !DILocation(line: 40, column: 32, scope: !78)
!82 = !DILocation(line: 40, column: 13, scope: !78)
!83 = !DILocation(line: 41, column: 14, scope: !78)
!84 = !DILocation(line: 42, column: 14, scope: !78)
!85 = !DILocation(line: 45, column: 9, scope: !86)
!86 = distinct !DILexicalBlock(scope: !33, file: !9, line: 45, column: 9)
!87 = !DILocation(line: 45, column: 16, scope: !86)
!88 = !DILocation(line: 45, column: 14, scope: !86)
!89 = !DILocation(line: 45, column: 29, scope: !86)
!90 = !DILocation(line: 45, column: 34, scope: !86)
!91 = !DILocation(line: 45, column: 40, scope: !86)
!92 = !DILocation(line: 45, column: 19, scope: !86)
!93 = !DILocation(line: 46, column: 9, scope: !94)
!94 = distinct !DILexicalBlock(scope: !33, file: !9, line: 46, column: 9)
!95 = !DILocation(line: 46, column: 13, scope: !94)
!96 = !DILocation(line: 46, column: 11, scope: !94)
!97 = !DILocation(line: 46, column: 30, scope: !94)
!98 = !DILocation(line: 46, column: 35, scope: !94)
!99 = !DILocation(line: 46, column: 38, scope: !94)
!100 = !DILocation(line: 46, column: 20, scope: !94)
!101 = !DILocation(line: 47, column: 1, scope: !33)
!102 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 49, type: !103, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!103 = !DISubroutineType(types: !104)
!104 = !{!7, !7, !105}
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 64)
!106 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !107, size: 64)
!107 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!108 = !DILocalVariable(name: "argc", arg: 1, scope: !102, file: !9, line: 49, type: !7)
!109 = !DILocation(line: 49, column: 14, scope: !102)
!110 = !DILocalVariable(name: "argv", arg: 2, scope: !102, file: !9, line: 49, type: !105)
!111 = !DILocation(line: 49, column: 26, scope: !102)
!112 = !DILocation(line: 50, column: 9, scope: !113)
!113 = distinct !DILexicalBlock(scope: !102, file: !9, line: 50, column: 9)
!114 = !DILocation(line: 50, column: 14, scope: !113)
!115 = !DILocation(line: 51, column: 9, scope: !116)
!116 = distinct !DILexicalBlock(scope: !113, file: !9, line: 50, column: 20)
!117 = !DILocalVariable(name: "n", scope: !102, file: !9, line: 54, type: !7)
!118 = !DILocation(line: 54, column: 9, scope: !102)
!119 = !DILocation(line: 54, column: 13, scope: !102)
!120 = !DILocation(line: 54, column: 18, scope: !102)
!121 = !DILocalVariable(name: "arr", scope: !102, file: !9, line: 55, type: !6)
!122 = !DILocation(line: 55, column: 10, scope: !102)
!123 = !DILocation(line: 55, column: 30, scope: !102)
!124 = !DILocation(line: 55, column: 32, scope: !102)
!125 = !DILocation(line: 55, column: 23, scope: !102)
!126 = !DILocation(line: 55, column: 16, scope: !102)
!127 = !DILocation(line: 56, column: 10, scope: !128)
!128 = distinct !DILexicalBlock(scope: !102, file: !9, line: 56, column: 9)
!129 = !DILocation(line: 57, column: 9, scope: !130)
!130 = distinct !DILexicalBlock(scope: !128, file: !9, line: 56, column: 15)
!131 = !DILocalVariable(name: "i", scope: !132, file: !9, line: 60, type: !7)
!132 = distinct !DILexicalBlock(scope: !102, file: !9, line: 60, column: 5)
!133 = !DILocation(line: 60, column: 14, scope: !132)
!134 = !DILocation(line: 60, column: 21, scope: !135)
!135 = distinct !DILexicalBlock(scope: !132, file: !9, line: 60, column: 5)
!136 = !DILocation(line: 60, column: 25, scope: !135)
!137 = !DILocation(line: 60, column: 23, scope: !135)
!138 = !DILocation(line: 61, column: 23, scope: !139)
!139 = distinct !DILexicalBlock(scope: !135, file: !9, line: 60, column: 33)
!140 = !DILocation(line: 61, column: 28, scope: !139)
!141 = !DILocation(line: 61, column: 30, scope: !139)
!142 = !DILocation(line: 61, column: 18, scope: !139)
!143 = !DILocation(line: 61, column: 9, scope: !139)
!144 = !DILocation(line: 61, column: 13, scope: !139)
!145 = !DILocation(line: 61, column: 16, scope: !139)
!146 = !DILocation(line: 60, column: 28, scope: !135)
!147 = !DILocation(line: 65, column: 15, scope: !102)
!148 = !DILocation(line: 65, column: 23, scope: !102)
!149 = !DILocation(line: 65, column: 25, scope: !102)
!150 = !DILocation(line: 65, column: 5, scope: !102)
!151 = !DILocalVariable(name: "mode", scope: !102, file: !9, line: 67, type: !7)
!152 = !DILocation(line: 67, column: 9, scope: !102)
!153 = !DILocation(line: 67, column: 16, scope: !102)
!154 = !DILocalVariable(name: "mode_count", scope: !102, file: !9, line: 68, type: !7)
!155 = !DILocation(line: 68, column: 9, scope: !102)
!156 = !DILocalVariable(name: "current", scope: !102, file: !9, line: 69, type: !7)
!157 = !DILocation(line: 69, column: 9, scope: !102)
!158 = !DILocation(line: 69, column: 19, scope: !102)
!159 = !DILocalVariable(name: "current_count", scope: !102, file: !9, line: 70, type: !7)
!160 = !DILocation(line: 70, column: 9, scope: !102)
!161 = !DILocalVariable(name: "i", scope: !162, file: !9, line: 72, type: !7)
!162 = distinct !DILexicalBlock(scope: !102, file: !9, line: 72, column: 5)
!163 = !DILocation(line: 72, column: 14, scope: !162)
!164 = !DILocation(line: 72, column: 21, scope: !165)
!165 = distinct !DILexicalBlock(scope: !162, file: !9, line: 72, column: 5)
!166 = !DILocation(line: 72, column: 25, scope: !165)
!167 = !DILocation(line: 72, column: 23, scope: !165)
!168 = !DILocation(line: 73, column: 13, scope: !169)
!169 = distinct !DILexicalBlock(scope: !170, file: !9, line: 73, column: 13)
!170 = distinct !DILexicalBlock(scope: !165, file: !9, line: 72, column: 33)
!171 = !DILocation(line: 73, column: 17, scope: !169)
!172 = !DILocation(line: 73, column: 23, scope: !169)
!173 = !DILocation(line: 73, column: 20, scope: !169)
!174 = !DILocation(line: 74, column: 26, scope: !175)
!175 = distinct !DILexicalBlock(scope: !169, file: !9, line: 73, column: 32)
!176 = !DILocation(line: 76, column: 17, scope: !177)
!177 = distinct !DILexicalBlock(scope: !178, file: !9, line: 76, column: 17)
!178 = distinct !DILexicalBlock(scope: !169, file: !9, line: 75, column: 16)
!179 = !DILocation(line: 76, column: 33, scope: !177)
!180 = !DILocation(line: 76, column: 31, scope: !177)
!181 = !DILocation(line: 77, column: 24, scope: !182)
!182 = distinct !DILexicalBlock(scope: !177, file: !9, line: 76, column: 45)
!183 = !DILocation(line: 77, column: 22, scope: !182)
!184 = !DILocation(line: 78, column: 30, scope: !182)
!185 = !DILocation(line: 78, column: 28, scope: !182)
!186 = !DILocation(line: 80, column: 23, scope: !178)
!187 = !DILocation(line: 80, column: 27, scope: !178)
!188 = !DILocation(line: 80, column: 21, scope: !178)
!189 = !DILocation(line: 81, column: 27, scope: !178)
!190 = !DILocation(line: 72, column: 28, scope: !165)
!191 = !DILocation(line: 86, column: 9, scope: !192)
!192 = distinct !DILexicalBlock(scope: !102, file: !9, line: 86, column: 9)
!193 = !DILocation(line: 86, column: 25, scope: !192)
!194 = !DILocation(line: 86, column: 23, scope: !192)
!195 = !DILocation(line: 87, column: 16, scope: !196)
!196 = distinct !DILexicalBlock(scope: !192, file: !9, line: 86, column: 37)
!197 = !DILocation(line: 87, column: 14, scope: !196)
!198 = !DILocation(line: 88, column: 22, scope: !196)
!199 = !DILocation(line: 88, column: 20, scope: !196)
!200 = !DILocation(line: 91, column: 14, scope: !102)
!201 = !DILocation(line: 91, column: 12, scope: !102)
!202 = !DILocation(line: 93, column: 10, scope: !102)
!203 = !DILocation(line: 93, column: 5, scope: !102)
!204 = !DILocation(line: 95, column: 5, scope: !102)
!205 = !DILocation(line: 97, column: 5, scope: !102)
!206 = !DILocation(line: 98, column: 1, scope: !102)
!207 = !DILocalVariable(name: "mode", scope: !208, file: !9, line: 67, type: !7)
!208 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 49, type: !103, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !209, retainedNodes: !4)
!209 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !210, splitDebugInlining: false, nameTableKind: None)
!210 = !{!211}
!211 = !DIGlobalVariableExpression(var: !212, expr: !DIExpression())
!212 = distinct !DIGlobalVariable(name: "result", scope: !209, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!213 = !DILocalVariable(name: "mode_count", scope: !208, file: !9, line: 68, type: !7)
!214 = !DILocalVariable(name: "current", scope: !208, file: !9, line: 69, type: !7)
!215 = !DILocalVariable(name: "current_count", scope: !208, file: !9, line: 70, type: !7)
!216 = !DILocalVariable(name: "i", scope: !217, file: !9, line: 72, type: !7)
!217 = distinct !DILexicalBlock(scope: !208, file: !9, line: 72, column: 5)

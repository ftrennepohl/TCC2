; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c"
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
define dso_local void @merge(i32* %data, i32* %temp, i32 %left, i32 %mid, i32 %right) #0 !dbg !15 {
entry:
  %l.reg2mem = alloca i32*
  %k.reg2mem = alloca i32*
  %j.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %right.addr.reg2mem = alloca i32*
  %mid.addr.reg2mem = alloca i32*
  %left.addr.reg2mem = alloca i32*
  %temp.addr.reg2mem = alloca i32**
  %data.addr.reg2mem = alloca i32**
  %.reg2mem47 = alloca i1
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
  store i1 %8, i1* %.reg2mem47
  %switchVar = alloca i32
  store i32 634750091, i32* %switchVar
  %.reg2mem101 = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar46 = load i32, i32* %switchVar
  switch i32 %switchVar46, label %switchDefault [
    i32 634750091, label %first
    i32 559427479, label %originalBB
    i32 1924388567, label %originalBBpart2
    i32 1120044577, label %while.cond
    i32 471717679, label %land.rhs
    i32 1576997785, label %land.end
    i32 779546818, label %while.body
    i32 1809793577, label %if.then
    i32 1717627083, label %if.else
    i32 -2005807552, label %if.end
    i32 -159771533, label %while.end
    i32 1723973487, label %while.cond16
    i32 -1858559880, label %while.body18
    i32 1103220006, label %while.end25
    i32 -2039756255, label %while.cond26
    i32 862684482, label %while.body28
    i32 -724729655, label %while.end35
    i32 -903231440, label %for.cond
    i32 -534693400, label %for.body
    i32 149839093, label %originalBB42
    i32 -189803177, label %originalBBpart244
    i32 360119144, label %for.inc
    i32 -263058597, label %for.end
    i32 1603937272, label %originalBBalteredBB
    i32 -1235272442, label %originalBB42alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload48 = load volatile i1, i1* %.reg2mem47
  %9 = xor i1 %.reload, true
  %10 = xor i1 %.reload48, true
  %11 = xor i1 false, true
  %12 = and i1 %9, false
  %13 = and i1 %.reload, %11
  %14 = and i1 %10, false
  %15 = and i1 %.reload48, %11
  %16 = or i1 %12, %13
  %17 = or i1 %14, %15
  %18 = xor i1 %16, %17
  %19 = or i1 %9, %10
  %20 = xor i1 %19, true
  %21 = or i1 false, %11
  %22 = and i1 %20, %21
  %23 = or i1 %18, %22
  %24 = or i1 %.reload, %.reload48
  %25 = select i1 %23, i32 559427479, i32 1603937272
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %data.addr = alloca i32*, align 8
  store i32** %data.addr, i32*** %data.addr.reg2mem
  %temp.addr = alloca i32*, align 8
  store i32** %temp.addr, i32*** %temp.addr.reg2mem
  %left.addr = alloca i32, align 4
  store i32* %left.addr, i32** %left.addr.reg2mem
  %mid.addr = alloca i32, align 4
  store i32* %mid.addr, i32** %mid.addr.reg2mem
  %right.addr = alloca i32, align 4
  store i32* %right.addr, i32** %right.addr.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %j = alloca i32, align 4
  store i32* %j, i32** %j.reg2mem
  %k = alloca i32, align 4
  store i32* %k, i32** %k.reg2mem
  %l = alloca i32, align 4
  store i32* %l, i32** %l.reg2mem
  %data.addr.reload56 = load volatile i32**, i32*** %data.addr.reg2mem
  store i32* %data, i32** %data.addr.reload56, align 8
  call void @llvm.dbg.declare(metadata i32** %data.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %temp.addr.reload62 = load volatile i32**, i32*** %temp.addr.reg2mem
  store i32* %temp, i32** %temp.addr.reload62, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %left.addr.reload65 = load volatile i32*, i32** %left.addr.reg2mem
  store i32 %left, i32* %left.addr.reload65, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %mid.addr.reload68 = load volatile i32*, i32** %mid.addr.reg2mem
  store i32 %mid, i32* %mid.addr.reload68, align 4
  call void @llvm.dbg.declare(metadata i32* %mid.addr, metadata !24, metadata !DIExpression()), !dbg !25
  %right.addr.reload71 = load volatile i32*, i32** %right.addr.reg2mem
  store i32 %right, i32* %right.addr.reload71, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !26, metadata !DIExpression()), !dbg !27
  call void @llvm.dbg.declare(metadata i32* %i, metadata !28, metadata !DIExpression()), !dbg !29
  %left.addr.reload64 = load volatile i32*, i32** %left.addr.reg2mem
  %26 = load i32, i32* %left.addr.reload64, align 4, !dbg !30
  %i.reload78 = load volatile i32*, i32** %i.reg2mem
  store i32 %26, i32* %i.reload78, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %j, metadata !31, metadata !DIExpression()), !dbg !32
  %mid.addr.reload67 = load volatile i32*, i32** %mid.addr.reg2mem
  %27 = load i32, i32* %mid.addr.reload67, align 4, !dbg !33
  %j.reload85 = load volatile i32*, i32** %j.reg2mem
  store i32 %27, i32* %j.reload85, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %k, metadata !34, metadata !DIExpression()), !dbg !35
  %left.addr.reload63 = load volatile i32*, i32** %left.addr.reg2mem
  %28 = load i32, i32* %left.addr.reload63, align 4, !dbg !36
  %k.reload93 = load volatile i32*, i32** %k.reg2mem
  store i32 %28, i32* %k.reload93, align 4, !dbg !35
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = add i32 %29, -1750351579
  %32 = sub i32 %31, 1
  %33 = sub i32 %32, -1750351579
  %34 = sub i32 %29, 1
  %35 = mul i32 %29, %33
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %30, 10
  %39 = and i1 %37, %38
  %40 = xor i1 %37, %38
  %41 = or i1 %39, %40
  %42 = or i1 %37, %38
  %43 = select i1 %41, i32 1924388567, i32 1603937272
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1120044577, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %i.reload77 = load volatile i32*, i32** %i.reg2mem
  %44 = load i32, i32* %i.reload77, align 4, !dbg !37
  %mid.addr.reload66 = load volatile i32*, i32** %mid.addr.reg2mem
  %45 = load i32, i32* %mid.addr.reload66, align 4, !dbg !38
  %cmp = icmp slt i32 %44, %45, !dbg !39
  %46 = select i1 %cmp, i32 471717679, i32 1576997785
  store i32 %46, i32* %switchVar
  store i1 false, i1* %.reg2mem101
  br label %loopEnd

land.rhs:                                         ; preds = %loopEntry
  %j.reload84 = load volatile i32*, i32** %j.reg2mem
  %47 = load i32, i32* %j.reload84, align 4, !dbg !40
  %right.addr.reload70 = load volatile i32*, i32** %right.addr.reg2mem
  %48 = load i32, i32* %right.addr.reload70, align 4, !dbg !41
  %cmp1 = icmp slt i32 %47, %48, !dbg !42
  store i32 1576997785, i32* %switchVar
  store i1 %cmp1, i1* %.reg2mem101
  br label %loopEnd

land.end:                                         ; preds = %loopEntry
  %.reload102 = load i1, i1* %.reg2mem101
  %49 = select i1 %.reload102, i32 779546818, i32 -159771533
  store i32 %49, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %data.addr.reload55 = load volatile i32**, i32*** %data.addr.reg2mem
  %50 = load i32*, i32** %data.addr.reload55, align 8, !dbg !43
  %i.reload76 = load volatile i32*, i32** %i.reg2mem
  %51 = load i32, i32* %i.reload76, align 4, !dbg !46
  %idxprom = sext i32 %51 to i64, !dbg !43
  %arrayidx = getelementptr inbounds i32, i32* %50, i64 %idxprom, !dbg !43
  %52 = load i32, i32* %arrayidx, align 4, !dbg !43
  %data.addr.reload54 = load volatile i32**, i32*** %data.addr.reg2mem
  %53 = load i32*, i32** %data.addr.reload54, align 8, !dbg !47
  %j.reload83 = load volatile i32*, i32** %j.reg2mem
  %54 = load i32, i32* %j.reload83, align 4, !dbg !48
  %idxprom2 = sext i32 %54 to i64, !dbg !47
  %arrayidx3 = getelementptr inbounds i32, i32* %53, i64 %idxprom2, !dbg !47
  %55 = load i32, i32* %arrayidx3, align 4, !dbg !47
  %cmp4 = icmp sle i32 %52, %55, !dbg !49
  %56 = select i1 %cmp4, i32 1809793577, i32 1717627083
  store i32 %56, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %data.addr.reload53 = load volatile i32**, i32*** %data.addr.reg2mem
  %57 = load i32*, i32** %data.addr.reload53, align 8, !dbg !50
  %i.reload75 = load volatile i32*, i32** %i.reg2mem
  %58 = load i32, i32* %i.reload75, align 4, !dbg !52
  %59 = sub i32 0, 1
  %60 = sub i32 %58, %59
  %inc = add nsw i32 %58, 1, !dbg !52
  %i.reload74 = load volatile i32*, i32** %i.reg2mem
  store i32 %60, i32* %i.reload74, align 4, !dbg !52
  %idxprom5 = sext i32 %58 to i64, !dbg !50
  %arrayidx6 = getelementptr inbounds i32, i32* %57, i64 %idxprom5, !dbg !50
  %61 = load i32, i32* %arrayidx6, align 4, !dbg !50
  %temp.addr.reload61 = load volatile i32**, i32*** %temp.addr.reg2mem
  %62 = load i32*, i32** %temp.addr.reload61, align 8, !dbg !53
  %k.reload92 = load volatile i32*, i32** %k.reg2mem
  %63 = load i32, i32* %k.reload92, align 4, !dbg !54
  %64 = sub i32 %63, -649281724
  %65 = add i32 %64, 1
  %66 = add i32 %65, -649281724
  %inc7 = add nsw i32 %63, 1, !dbg !54
  %k.reload91 = load volatile i32*, i32** %k.reg2mem
  store i32 %66, i32* %k.reload91, align 4, !dbg !54
  %idxprom8 = sext i32 %63 to i64, !dbg !53
  %arrayidx9 = getelementptr inbounds i32, i32* %62, i64 %idxprom8, !dbg !53
  store i32 %61, i32* %arrayidx9, align 4, !dbg !55
  store i32 -2005807552, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %data.addr.reload52 = load volatile i32**, i32*** %data.addr.reg2mem
  %67 = load i32*, i32** %data.addr.reload52, align 8, !dbg !56
  %j.reload82 = load volatile i32*, i32** %j.reg2mem
  %68 = load i32, i32* %j.reload82, align 4, !dbg !58
  %69 = add i32 %68, -424929354
  %70 = add i32 %69, 1
  %71 = sub i32 %70, -424929354
  %inc10 = add nsw i32 %68, 1, !dbg !58
  %j.reload81 = load volatile i32*, i32** %j.reg2mem
  store i32 %71, i32* %j.reload81, align 4, !dbg !58
  %idxprom11 = sext i32 %68 to i64, !dbg !56
  %arrayidx12 = getelementptr inbounds i32, i32* %67, i64 %idxprom11, !dbg !56
  %72 = load i32, i32* %arrayidx12, align 4, !dbg !56
  %temp.addr.reload60 = load volatile i32**, i32*** %temp.addr.reg2mem
  %73 = load i32*, i32** %temp.addr.reload60, align 8, !dbg !59
  %k.reload90 = load volatile i32*, i32** %k.reg2mem
  %74 = load i32, i32* %k.reload90, align 4, !dbg !60
  %75 = sub i32 0, %74
  %76 = sub i32 0, 1
  %77 = add i32 %75, %76
  %78 = sub i32 0, %77
  %inc13 = add nsw i32 %74, 1, !dbg !60
  %k.reload89 = load volatile i32*, i32** %k.reg2mem
  store i32 %78, i32* %k.reload89, align 4, !dbg !60
  %idxprom14 = sext i32 %74 to i64, !dbg !59
  %arrayidx15 = getelementptr inbounds i32, i32* %73, i64 %idxprom14, !dbg !59
  store i32 %72, i32* %arrayidx15, align 4, !dbg !61
  store i32 -2005807552, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 1120044577, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 1723973487, i32* %switchVar
  br label %loopEnd

while.cond16:                                     ; preds = %loopEntry
  %i.reload73 = load volatile i32*, i32** %i.reg2mem
  %79 = load i32, i32* %i.reload73, align 4, !dbg !62
  %mid.addr.reload = load volatile i32*, i32** %mid.addr.reg2mem
  %80 = load i32, i32* %mid.addr.reload, align 4, !dbg !63
  %cmp17 = icmp slt i32 %79, %80, !dbg !64
  %81 = select i1 %cmp17, i32 -1858559880, i32 1103220006
  store i32 %81, i32* %switchVar
  br label %loopEnd

while.body18:                                     ; preds = %loopEntry
  %data.addr.reload51 = load volatile i32**, i32*** %data.addr.reg2mem
  %82 = load i32*, i32** %data.addr.reload51, align 8, !dbg !65
  %i.reload72 = load volatile i32*, i32** %i.reg2mem
  %83 = load i32, i32* %i.reload72, align 4, !dbg !67
  %84 = sub i32 0, 1
  %85 = sub i32 %83, %84
  %inc19 = add nsw i32 %83, 1, !dbg !67
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %85, i32* %i.reload, align 4, !dbg !67
  %idxprom20 = sext i32 %83 to i64, !dbg !65
  %arrayidx21 = getelementptr inbounds i32, i32* %82, i64 %idxprom20, !dbg !65
  %86 = load i32, i32* %arrayidx21, align 4, !dbg !65
  %temp.addr.reload59 = load volatile i32**, i32*** %temp.addr.reg2mem
  %87 = load i32*, i32** %temp.addr.reload59, align 8, !dbg !68
  %k.reload88 = load volatile i32*, i32** %k.reg2mem
  %88 = load i32, i32* %k.reload88, align 4, !dbg !69
  %89 = sub i32 0, %88
  %90 = sub i32 0, 1
  %91 = add i32 %89, %90
  %92 = sub i32 0, %91
  %inc22 = add nsw i32 %88, 1, !dbg !69
  %k.reload87 = load volatile i32*, i32** %k.reg2mem
  store i32 %92, i32* %k.reload87, align 4, !dbg !69
  %idxprom23 = sext i32 %88 to i64, !dbg !68
  %arrayidx24 = getelementptr inbounds i32, i32* %87, i64 %idxprom23, !dbg !68
  store i32 %86, i32* %arrayidx24, align 4, !dbg !70
  store i32 1723973487, i32* %switchVar
  br label %loopEnd

while.end25:                                      ; preds = %loopEntry
  store i32 -2039756255, i32* %switchVar
  br label %loopEnd

while.cond26:                                     ; preds = %loopEntry
  %j.reload80 = load volatile i32*, i32** %j.reg2mem
  %93 = load i32, i32* %j.reload80, align 4, !dbg !71
  %right.addr.reload69 = load volatile i32*, i32** %right.addr.reg2mem
  %94 = load i32, i32* %right.addr.reload69, align 4, !dbg !72
  %cmp27 = icmp slt i32 %93, %94, !dbg !73
  %95 = select i1 %cmp27, i32 862684482, i32 -724729655
  store i32 %95, i32* %switchVar
  br label %loopEnd

while.body28:                                     ; preds = %loopEntry
  %data.addr.reload50 = load volatile i32**, i32*** %data.addr.reg2mem
  %96 = load i32*, i32** %data.addr.reload50, align 8, !dbg !74
  %j.reload79 = load volatile i32*, i32** %j.reg2mem
  %97 = load i32, i32* %j.reload79, align 4, !dbg !76
  %98 = sub i32 0, 1
  %99 = sub i32 %97, %98
  %inc29 = add nsw i32 %97, 1, !dbg !76
  %j.reload = load volatile i32*, i32** %j.reg2mem
  store i32 %99, i32* %j.reload, align 4, !dbg !76
  %idxprom30 = sext i32 %97 to i64, !dbg !74
  %arrayidx31 = getelementptr inbounds i32, i32* %96, i64 %idxprom30, !dbg !74
  %100 = load i32, i32* %arrayidx31, align 4, !dbg !74
  %temp.addr.reload58 = load volatile i32**, i32*** %temp.addr.reg2mem
  %101 = load i32*, i32** %temp.addr.reload58, align 8, !dbg !77
  %k.reload86 = load volatile i32*, i32** %k.reg2mem
  %102 = load i32, i32* %k.reload86, align 4, !dbg !78
  %103 = add i32 %102, -133619472
  %104 = add i32 %103, 1
  %105 = sub i32 %104, -133619472
  %inc32 = add nsw i32 %102, 1, !dbg !78
  %k.reload = load volatile i32*, i32** %k.reg2mem
  store i32 %105, i32* %k.reload, align 4, !dbg !78
  %idxprom33 = sext i32 %102 to i64, !dbg !77
  %arrayidx34 = getelementptr inbounds i32, i32* %101, i64 %idxprom33, !dbg !77
  store i32 %100, i32* %arrayidx34, align 4, !dbg !79
  store i32 -2039756255, i32* %switchVar
  br label %loopEnd

while.end35:                                      ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %l, metadata !80, metadata !DIExpression()), !dbg !82
  %left.addr.reload = load volatile i32*, i32** %left.addr.reg2mem
  %106 = load i32, i32* %left.addr.reload, align 4, !dbg !83
  %l.reload100 = load volatile i32*, i32** %l.reg2mem
  store i32 %106, i32* %l.reload100, align 4, !dbg !82
  store i32 -903231440, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %l.reload99 = load volatile i32*, i32** %l.reg2mem
  %107 = load i32, i32* %l.reload99, align 4, !dbg !84
  %right.addr.reload = load volatile i32*, i32** %right.addr.reg2mem
  %108 = load i32, i32* %right.addr.reload, align 4, !dbg !86
  %cmp36 = icmp slt i32 %107, %108, !dbg !87
  %109 = select i1 %cmp36, i32 -534693400, i32 -263058597
  store i32 %109, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %110 = load i32, i32* @x
  %111 = load i32, i32* @y
  %112 = add i32 %110, -390704344
  %113 = sub i32 %112, 1
  %114 = sub i32 %113, -390704344
  %115 = sub i32 %110, 1
  %116 = mul i32 %110, %114
  %117 = urem i32 %116, 2
  %118 = icmp eq i32 %117, 0
  %119 = icmp slt i32 %111, 10
  %120 = xor i1 %118, true
  %121 = xor i1 %119, true
  %122 = xor i1 true, true
  %123 = and i1 %120, true
  %124 = and i1 %118, %122
  %125 = and i1 %121, true
  %126 = and i1 %119, %122
  %127 = or i1 %123, %124
  %128 = or i1 %125, %126
  %129 = xor i1 %127, %128
  %130 = or i1 %120, %121
  %131 = xor i1 %130, true
  %132 = or i1 true, %122
  %133 = and i1 %131, %132
  %134 = or i1 %129, %133
  %135 = or i1 %118, %119
  %136 = select i1 %134, i32 149839093, i32 -1235272442
  store i32 %136, i32* %switchVar
  br label %loopEnd

originalBB42:                                     ; preds = %loopEntry
  %temp.addr.reload57 = load volatile i32**, i32*** %temp.addr.reg2mem
  %137 = load i32*, i32** %temp.addr.reload57, align 8, !dbg !88
  %l.reload98 = load volatile i32*, i32** %l.reg2mem
  %138 = load i32, i32* %l.reload98, align 4, !dbg !90
  %idxprom37 = sext i32 %138 to i64, !dbg !88
  %arrayidx38 = getelementptr inbounds i32, i32* %137, i64 %idxprom37, !dbg !88
  %139 = load i32, i32* %arrayidx38, align 4, !dbg !88
  %data.addr.reload49 = load volatile i32**, i32*** %data.addr.reg2mem
  %140 = load i32*, i32** %data.addr.reload49, align 8, !dbg !91
  %l.reload97 = load volatile i32*, i32** %l.reg2mem
  %141 = load i32, i32* %l.reload97, align 4, !dbg !92
  %idxprom39 = sext i32 %141 to i64, !dbg !91
  %arrayidx40 = getelementptr inbounds i32, i32* %140, i64 %idxprom39, !dbg !91
  store i32 %139, i32* %arrayidx40, align 4, !dbg !93
  %142 = load i32, i32* @x
  %143 = load i32, i32* @y
  %144 = add i32 %142, 552744490
  %145 = sub i32 %144, 1
  %146 = sub i32 %145, 552744490
  %147 = sub i32 %142, 1
  %148 = mul i32 %142, %146
  %149 = urem i32 %148, 2
  %150 = icmp eq i32 %149, 0
  %151 = icmp slt i32 %143, 10
  %152 = xor i1 %150, true
  %153 = xor i1 %151, true
  %154 = xor i1 true, true
  %155 = and i1 %152, true
  %156 = and i1 %150, %154
  %157 = and i1 %153, true
  %158 = and i1 %151, %154
  %159 = or i1 %155, %156
  %160 = or i1 %157, %158
  %161 = xor i1 %159, %160
  %162 = or i1 %152, %153
  %163 = xor i1 %162, true
  %164 = or i1 true, %154
  %165 = and i1 %163, %164
  %166 = or i1 %161, %165
  %167 = or i1 %150, %151
  %168 = select i1 %166, i32 -189803177, i32 -1235272442
  store i32 %168, i32* %switchVar
  br label %loopEnd

originalBBpart244:                                ; preds = %loopEntry
  store i32 360119144, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %l.reload96 = load volatile i32*, i32** %l.reg2mem
  %169 = load i32, i32* %l.reload96, align 4, !dbg !94
  %170 = sub i32 %169, -1716618393
  %171 = add i32 %170, 1
  %172 = add i32 %171, -1716618393
  %inc41 = add nsw i32 %169, 1, !dbg !94
  %l.reload95 = load volatile i32*, i32** %l.reg2mem
  store i32 %172, i32* %l.reload95, align 4, !dbg !94
  store i32 -903231440, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  ret void, !dbg !95

originalBBalteredBB:                              ; preds = %loopEntry
  %data.addralteredBB = alloca i32*, align 8
  %temp.addralteredBB = alloca i32*, align 8
  %left.addralteredBB = alloca i32, align 4
  %mid.addralteredBB = alloca i32, align 4
  %right.addralteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %jalteredBB = alloca i32, align 4
  %kalteredBB = alloca i32, align 4
  %lalteredBB = alloca i32, align 4
  store i32* %data, i32** %data.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %data.addralteredBB, metadata !96, metadata !DIExpression()), !dbg !19
  store i32* %temp, i32** %temp.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addralteredBB, metadata !102, metadata !DIExpression()), !dbg !21
  store i32 %left, i32* %left.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addralteredBB, metadata !103, metadata !DIExpression()), !dbg !23
  store i32 %mid, i32* %mid.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %mid.addralteredBB, metadata !104, metadata !DIExpression()), !dbg !25
  store i32 %right, i32* %right.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addralteredBB, metadata !105, metadata !DIExpression()), !dbg !27
  call void @llvm.dbg.declare(metadata i32* %ialteredBB, metadata !106, metadata !DIExpression()), !dbg !29
  %173 = load i32, i32* %left.addralteredBB, align 4, !dbg !30
  store i32 %173, i32* %ialteredBB, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %jalteredBB, metadata !107, metadata !DIExpression()), !dbg !32
  %174 = load i32, i32* %mid.addralteredBB, align 4, !dbg !33
  store i32 %174, i32* %jalteredBB, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %kalteredBB, metadata !108, metadata !DIExpression()), !dbg !35
  %175 = load i32, i32* %left.addralteredBB, align 4, !dbg !36
  store i32 %175, i32* %kalteredBB, align 4, !dbg !35
  store i32 559427479, i32* %switchVar
  br label %loopEnd

originalBB42alteredBB:                            ; preds = %loopEntry
  %temp.addr.reload = load volatile i32**, i32*** %temp.addr.reg2mem
  %176 = load i32*, i32** %temp.addr.reload, align 8, !dbg !88
  %l.reload94 = load volatile i32*, i32** %l.reg2mem
  %177 = load i32, i32* %l.reload94, align 4, !dbg !90
  %idxprom37alteredBB = sext i32 %177 to i64, !dbg !88
  %arrayidx38alteredBB = getelementptr inbounds i32, i32* %176, i64 %idxprom37alteredBB, !dbg !88
  %178 = load i32, i32* %arrayidx38alteredBB, align 4, !dbg !88
  %data.addr.reload = load volatile i32**, i32*** %data.addr.reg2mem
  %179 = load i32*, i32** %data.addr.reload, align 8, !dbg !91
  %l.reload = load volatile i32*, i32** %l.reg2mem
  %180 = load i32, i32* %l.reload, align 4, !dbg !92
  %idxprom39alteredBB = sext i32 %180 to i64, !dbg !91
  %arrayidx40alteredBB = getelementptr inbounds i32, i32* %179, i64 %idxprom39alteredBB, !dbg !91
  store i32 %178, i32* %arrayidx40alteredBB, align 4, !dbg !93
  store i32 149839093, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB42alteredBB, %originalBBalteredBB, %for.inc, %originalBBpart244, %originalBB42, %for.body, %for.cond, %while.end35, %while.body28, %while.cond26, %while.end25, %while.body18, %while.cond16, %while.end, %if.end, %if.else, %if.then, %while.body, %land.end, %land.rhs, %while.cond, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @merge_sort(i32* %data, i32* %temp, i32 %left, i32 %right) #0 !dbg !109 {
entry:
  %sub.reg2mem = alloca i32
  %data.addr = alloca i32*, align 8
  %temp.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %mid = alloca i32, align 4
  store i32* %data, i32** %data.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %data.addr, metadata !112, metadata !DIExpression()), !dbg !113
  store i32* %temp, i32** %temp.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addr, metadata !114, metadata !DIExpression()), !dbg !115
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !116, metadata !DIExpression()), !dbg !117
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !118, metadata !DIExpression()), !dbg !119
  %0 = load i32, i32* %right.addr, align 4, !dbg !120
  %1 = load i32, i32* %left.addr, align 4, !dbg !122
  %2 = add i32 %0, 2013589965
  %3 = sub i32 %2, %1
  %4 = sub i32 %3, 2013589965
  %sub = sub nsw i32 %0, %1, !dbg !123
  store i32 %4, i32* %sub.reg2mem
  %switchVar = alloca i32
  store i32 -401028693, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 -401028693, label %first
    i32 758904433, label %if.then
    i32 559946888, label %if.end
    i32 -2116607749, label %originalBB
    i32 1022431168, label %originalBBpart2
    i32 -1290106604, label %return
    i32 1370055331, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %sub.reload = load volatile i32, i32* %sub.reg2mem
  %cmp = icmp sle i32 %sub.reload, 1, !dbg !124
  %5 = select i1 %cmp, i32 758904433, i32 559946888
  store i32 %5, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 -1290106604, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mid, metadata !125, metadata !DIExpression()), !dbg !126
  %6 = load i32, i32* @x.1
  %7 = load i32, i32* @y.2
  %8 = sub i32 0, 1
  %9 = add i32 %6, %8
  %10 = sub i32 %6, 1
  %11 = mul i32 %6, %9
  %12 = urem i32 %11, 2
  %13 = icmp eq i32 %12, 0
  %14 = icmp slt i32 %7, 10
  %15 = xor i1 %13, true
  %16 = xor i1 %14, true
  %17 = xor i1 true, true
  %18 = and i1 %15, true
  %19 = and i1 %13, %17
  %20 = and i1 %16, true
  %21 = and i1 %14, %17
  %22 = or i1 %18, %19
  %23 = or i1 %20, %21
  %24 = xor i1 %22, %23
  %25 = or i1 %15, %16
  %26 = xor i1 %25, true
  %27 = or i1 true, %17
  %28 = and i1 %26, %27
  %29 = or i1 %24, %28
  %30 = or i1 %13, %14
  %31 = select i1 %29, i32 -2116607749, i32 1370055331
  store i32 %31, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %32 = load i32, i32* %left.addr, align 4, !dbg !127
  %33 = load i32, i32* %right.addr, align 4, !dbg !128
  %34 = sub i32 0, %33
  %35 = sub i32 %32, %34
  %add = add nsw i32 %32, %33, !dbg !129
  %div = sdiv i32 %35, 2, !dbg !130
  store i32 %div, i32* %mid, align 4, !dbg !126
  %36 = load i32*, i32** %data.addr, align 8, !dbg !131
  %37 = load i32*, i32** %temp.addr, align 8, !dbg !132
  %38 = load i32, i32* %left.addr, align 4, !dbg !133
  %39 = load i32, i32* %mid, align 4, !dbg !134
  call void @merge_sort(i32* %36, i32* %37, i32 %38, i32 %39), !dbg !135
  %40 = load i32*, i32** %data.addr, align 8, !dbg !136
  %41 = load i32*, i32** %temp.addr, align 8, !dbg !137
  %42 = load i32, i32* %mid, align 4, !dbg !138
  %43 = load i32, i32* %right.addr, align 4, !dbg !139
  call void @merge_sort(i32* %40, i32* %41, i32 %42, i32 %43), !dbg !140
  %44 = load i32*, i32** %data.addr, align 8, !dbg !141
  %45 = load i32*, i32** %temp.addr, align 8, !dbg !142
  %46 = load i32, i32* %left.addr, align 4, !dbg !143
  %47 = load i32, i32* %mid, align 4, !dbg !144
  %48 = load i32, i32* %right.addr, align 4, !dbg !145
  call void @merge(i32* %44, i32* %45, i32 %46, i32 %47, i32 %48), !dbg !146
  %49 = load i32, i32* @x.1
  %50 = load i32, i32* @y.2
  %51 = add i32 %49, 1268144130
  %52 = sub i32 %51, 1
  %53 = sub i32 %52, 1268144130
  %54 = sub i32 %49, 1
  %55 = mul i32 %49, %53
  %56 = urem i32 %55, 2
  %57 = icmp eq i32 %56, 0
  %58 = icmp slt i32 %50, 10
  %59 = xor i1 %57, true
  %60 = xor i1 %58, true
  %61 = xor i1 true, true
  %62 = and i1 %59, true
  %63 = and i1 %57, %61
  %64 = and i1 %60, true
  %65 = and i1 %58, %61
  %66 = or i1 %62, %63
  %67 = or i1 %64, %65
  %68 = xor i1 %66, %67
  %69 = or i1 %59, %60
  %70 = xor i1 %69, true
  %71 = or i1 true, %61
  %72 = and i1 %70, %71
  %73 = or i1 %68, %72
  %74 = or i1 %57, %58
  %75 = select i1 %73, i32 1022431168, i32 1370055331
  store i32 %75, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1290106604, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  ret void, !dbg !147

originalBBalteredBB:                              ; preds = %loopEntry
  %76 = load i32, i32* %left.addr, align 4, !dbg !127
  %77 = load i32, i32* %right.addr, align 4, !dbg !128
  %78 = sub i32 0, %77
  %79 = add i32 %76, %78
  %_ = sub i32 %76, %77
  %gen = mul i32 %79, %77
  %80 = add i32 %76, -1417225241
  %81 = sub i32 %80, %77
  %82 = sub i32 %81, -1417225241
  %_1 = sub i32 %76, %77
  %gen2 = mul i32 %82, %77
  %83 = add i32 %76, 952412717
  %84 = sub i32 %83, %77
  %85 = sub i32 %84, 952412717
  %_3 = sub i32 %76, %77
  %gen4 = mul i32 %85, %77
  %86 = add i32 %76, -1081687289
  %87 = add i32 %86, %77
  %88 = sub i32 %87, -1081687289
  %addalteredBB = add nsw i32 %76, %77, !dbg !129
  %89 = sub i32 %88, 1833010043
  %90 = sub i32 %89, 2
  %91 = add i32 %90, 1833010043
  %_5 = sub i32 %88, 2
  %gen6 = mul i32 %91, 2
  %divalteredBB = sdiv i32 %88, 2, !dbg !130
  store i32 %divalteredBB, i32* %mid, align 4, !dbg !126
  %92 = load i32*, i32** %data.addr, align 8, !dbg !131
  %93 = load i32*, i32** %temp.addr, align 8, !dbg !132
  %94 = load i32, i32* %left.addr, align 4, !dbg !133
  %95 = load i32, i32* %mid, align 4, !dbg !134
  call void @merge_sort(i32* %92, i32* %93, i32 %94, i32 %95), !dbg !135
  %96 = load i32*, i32** %data.addr, align 8, !dbg !136
  %97 = load i32*, i32** %temp.addr, align 8, !dbg !137
  %98 = load i32, i32* %mid, align 4, !dbg !138
  %99 = load i32, i32* %right.addr, align 4, !dbg !139
  call void @merge_sort(i32* %96, i32* %97, i32 %98, i32 %99), !dbg !140
  %100 = load i32*, i32** %data.addr, align 8, !dbg !141
  %101 = load i32*, i32** %temp.addr, align 8, !dbg !142
  %102 = load i32, i32* %left.addr, align 4, !dbg !143
  %103 = load i32, i32* %mid, align 4, !dbg !144
  %104 = load i32, i32* %right.addr, align 4, !dbg !145
  call void @merge(i32* %100, i32* %101, i32 %102, i32 %103, i32 %104), !dbg !146
  store i32 -2116607749, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !148 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %temp = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !154, metadata !DIExpression()), !dbg !155
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !156, metadata !DIExpression()), !dbg !157
  %0 = load i32, i32* %argc.addr, align 4, !dbg !158
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1265792743, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar24 = load i32, i32* %switchVar
  switch i32 %switchVar24, label %switchDefault [
    i32 -1265792743, label %first
    i32 63202940, label %if.then
    i32 1479508521, label %if.end
    i32 970109685, label %if.then1
    i32 -1579350732, label %originalBB
    i32 2050183165, label %originalBBpart2
    i32 1352413889, label %if.end2
    i32 1398106255, label %if.then7
    i32 1886112327, label %if.end8
    i32 -1063309194, label %for.cond
    i32 -177541348, label %for.body
    i32 619821678, label %originalBB16
    i32 -1316429197, label %originalBBpart222
    i32 -768916799, label %for.inc
    i32 -1481422055, label %for.end
    i32 -1135326369, label %return
    i32 -2000212470, label %originalBBalteredBB
    i32 140504819, label %originalBB16alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !160
  %1 = select i1 %cmp, i32 63202940, i32 1479508521
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !161
  store i32 -1135326369, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !163, metadata !DIExpression()), !dbg !164
  %2 = load i32, i32* %argc.addr, align 4, !dbg !165
  %3 = sub i32 0, 1
  %4 = add i32 %2, %3
  %sub = sub nsw i32 %2, 1, !dbg !166
  store i32 %4, i32* %n, align 4, !dbg !164
  call void @llvm.dbg.declare(metadata i32** %data, metadata !167, metadata !DIExpression()), !dbg !168
  %5 = load i32, i32* %n, align 4, !dbg !169
  %conv = sext i32 %5 to i64, !dbg !170
  %mul = mul i64 %conv, 4, !dbg !171
  %call = call i8* @malloc(i64 %mul), !dbg !172
  %6 = bitcast i8* %call to i32*, !dbg !173
  store i32* %6, i32** %data, align 8, !dbg !168
  %7 = load i32*, i32** %data, align 8, !dbg !174
  %tobool = icmp ne i32* %7, null, !dbg !174
  %8 = select i1 %tobool, i32 1352413889, i32 970109685
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %9 = load i32, i32* @x.3
  %10 = load i32, i32* @y.4
  %11 = sub i32 0, 1
  %12 = add i32 %9, %11
  %13 = sub i32 %9, 1
  %14 = mul i32 %9, %12
  %15 = urem i32 %14, 2
  %16 = icmp eq i32 %15, 0
  %17 = icmp slt i32 %10, 10
  %18 = xor i1 %16, true
  %19 = xor i1 %17, true
  %20 = xor i1 true, true
  %21 = and i1 %18, true
  %22 = and i1 %16, %20
  %23 = and i1 %19, true
  %24 = and i1 %17, %20
  %25 = or i1 %21, %22
  %26 = or i1 %23, %24
  %27 = xor i1 %25, %26
  %28 = or i1 %18, %19
  %29 = xor i1 %28, true
  %30 = or i1 true, %20
  %31 = and i1 %29, %30
  %32 = or i1 %27, %31
  %33 = or i1 %16, %17
  %34 = select i1 %32, i32 -1579350732, i32 -2000212470
  store i32 %34, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !176
  %35 = load i32, i32* @x.3
  %36 = load i32, i32* @y.4
  %37 = sub i32 0, 1
  %38 = add i32 %35, %37
  %39 = sub i32 %35, 1
  %40 = mul i32 %35, %38
  %41 = urem i32 %40, 2
  %42 = icmp eq i32 %41, 0
  %43 = icmp slt i32 %36, 10
  %44 = xor i1 %42, true
  %45 = xor i1 %43, true
  %46 = xor i1 false, true
  %47 = and i1 %44, false
  %48 = and i1 %42, %46
  %49 = and i1 %45, false
  %50 = and i1 %43, %46
  %51 = or i1 %47, %48
  %52 = or i1 %49, %50
  %53 = xor i1 %51, %52
  %54 = or i1 %44, %45
  %55 = xor i1 %54, true
  %56 = or i1 false, %46
  %57 = and i1 %55, %56
  %58 = or i1 %53, %57
  %59 = or i1 %42, %43
  %60 = select i1 %58, i32 2050183165, i32 -2000212470
  store i32 %60, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1135326369, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32** %temp, metadata !177, metadata !DIExpression()), !dbg !178
  %61 = load i32, i32* %n, align 4, !dbg !179
  %conv3 = sext i32 %61 to i64, !dbg !180
  %mul4 = mul i64 %conv3, 4, !dbg !181
  %call5 = call i8* @malloc(i64 %mul4), !dbg !182
  %62 = bitcast i8* %call5 to i32*, !dbg !183
  store i32* %62, i32** %temp, align 8, !dbg !178
  %63 = load i32*, i32** %temp, align 8, !dbg !184
  %tobool6 = icmp ne i32* %63, null, !dbg !184
  %64 = select i1 %tobool6, i32 1886112327, i32 1398106255
  store i32 %64, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %65 = load i32*, i32** %data, align 8, !dbg !186
  %66 = bitcast i32* %65 to i8*, !dbg !186
  call void @free(i8* %66), !dbg !188
  store i32 1, i32* %retval, align 4, !dbg !189
  store i32 -1135326369, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !190, metadata !DIExpression()), !dbg !192
  store i32 0, i32* %i, align 4, !dbg !192
  store i32 -1063309194, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %67 = load i32, i32* %i, align 4, !dbg !193
  %68 = load i32, i32* %n, align 4, !dbg !195
  %cmp9 = icmp slt i32 %67, %68, !dbg !196
  %69 = select i1 %cmp9, i32 -177541348, i32 -1481422055
  store i32 %69, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %70 = load i32, i32* @x.3
  %71 = load i32, i32* @y.4
  %72 = add i32 %70, 32108607
  %73 = sub i32 %72, 1
  %74 = sub i32 %73, 32108607
  %75 = sub i32 %70, 1
  %76 = mul i32 %70, %74
  %77 = urem i32 %76, 2
  %78 = icmp eq i32 %77, 0
  %79 = icmp slt i32 %71, 10
  %80 = and i1 %78, %79
  %81 = xor i1 %78, %79
  %82 = or i1 %80, %81
  %83 = or i1 %78, %79
  %84 = select i1 %82, i32 619821678, i32 140504819
  store i32 %84, i32* %switchVar
  br label %loopEnd

originalBB16:                                     ; preds = %loopEntry
  %85 = load i8**, i8*** %argv.addr, align 8, !dbg !197
  %86 = load i32, i32* %i, align 4, !dbg !199
  %87 = sub i32 %86, -1932737537
  %88 = add i32 %87, 1
  %89 = add i32 %88, -1932737537
  %add = add nsw i32 %86, 1, !dbg !200
  %idxprom = sext i32 %89 to i64, !dbg !197
  %arrayidx = getelementptr inbounds i8*, i8** %85, i64 %idxprom, !dbg !197
  %90 = load i8*, i8** %arrayidx, align 8, !dbg !197
  %call11 = call i32 @atoi(i8* %90), !dbg !201
  %91 = load i32*, i32** %data, align 8, !dbg !202
  %92 = load i32, i32* %i, align 4, !dbg !203
  %idxprom12 = sext i32 %92 to i64, !dbg !202
  %arrayidx13 = getelementptr inbounds i32, i32* %91, i64 %idxprom12, !dbg !202
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !204
  %93 = load i32, i32* @x.3
  %94 = load i32, i32* @y.4
  %95 = sub i32 0, 1
  %96 = add i32 %93, %95
  %97 = sub i32 %93, 1
  %98 = mul i32 %93, %96
  %99 = urem i32 %98, 2
  %100 = icmp eq i32 %99, 0
  %101 = icmp slt i32 %94, 10
  %102 = xor i1 %100, true
  %103 = xor i1 %101, true
  %104 = xor i1 true, true
  %105 = and i1 %102, true
  %106 = and i1 %100, %104
  %107 = and i1 %103, true
  %108 = and i1 %101, %104
  %109 = or i1 %105, %106
  %110 = or i1 %107, %108
  %111 = xor i1 %109, %110
  %112 = or i1 %102, %103
  %113 = xor i1 %112, true
  %114 = or i1 true, %104
  %115 = and i1 %113, %114
  %116 = or i1 %111, %115
  %117 = or i1 %100, %101
  %118 = select i1 %116, i32 -1316429197, i32 140504819
  store i32 %118, i32* %switchVar
  br label %loopEnd

originalBBpart222:                                ; preds = %loopEntry
  store i32 -768916799, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %119 = load i32, i32* %i, align 4, !dbg !205
  %120 = sub i32 0, 1
  %121 = sub i32 %119, %120
  %inc = add nsw i32 %119, 1, !dbg !205
  store i32 %121, i32* %i, align 4, !dbg !205
  store i32 -1063309194, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %122 = load i32*, i32** %data, align 8, !dbg !206
  %123 = load i32*, i32** %temp, align 8, !dbg !207
  %124 = load i32, i32* %n, align 4, !dbg !208
  call void @merge_sort(i32* %122, i32* %123, i32 0, i32 %124), !dbg !209
  %125 = load i32*, i32** %data, align 8, !dbg !210
  %arrayidx14 = getelementptr inbounds i32, i32* %125, i64 0, !dbg !210
  %126 = load i32, i32* %arrayidx14, align 4, !dbg !210
  store i32 %126, i32* @result, align 4, !dbg !211
  %127 = load i32*, i32** %temp, align 8, !dbg !212
  %128 = bitcast i32* %127 to i8*, !dbg !212
  call void @free(i8* %128), !dbg !213
  %129 = load i32*, i32** %data, align 8, !dbg !214
  %130 = bitcast i32* %129 to i8*, !dbg !214
  call void @free(i8* %130), !dbg !215
  %call15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !216
  store i32 0, i32* %retval, align 4, !dbg !217
  store i32 -1135326369, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %131 = load i32, i32* %retval, align 4, !dbg !218
  ret i32 %131, !dbg !218

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !176
  store i32 -1579350732, i32* %switchVar
  br label %loopEnd

originalBB16alteredBB:                            ; preds = %loopEntry
  %132 = load i8**, i8*** %argv.addr, align 8, !dbg !197
  %133 = load i32, i32* %i, align 4, !dbg !199
  %_ = shl i32 %133, 1
  %_17 = shl i32 %133, 1
  %134 = add i32 0, -1520091187
  %135 = sub i32 %134, %133
  %136 = sub i32 %135, -1520091187
  %_18 = sub i32 0, %133
  %137 = add i32 %136, 1518622319
  %138 = add i32 %137, 1
  %139 = sub i32 %138, 1518622319
  %gen = add i32 %136, 1
  %140 = sub i32 %133, 1353357763
  %141 = sub i32 %140, 1
  %142 = add i32 %141, 1353357763
  %_19 = sub i32 %133, 1
  %gen20 = mul i32 %142, 1
  %143 = sub i32 %133, -1490303354
  %144 = add i32 %143, 1
  %145 = add i32 %144, -1490303354
  %addalteredBB = add nsw i32 %133, 1, !dbg !200
  %idxpromalteredBB = sext i32 %145 to i64, !dbg !197
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %132, i64 %idxpromalteredBB, !dbg !197
  %146 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !197
  %call11alteredBB = call i32 @atoi(i8* %146), !dbg !201
  %147 = load i32*, i32** %data, align 8, !dbg !202
  %148 = load i32, i32* %i, align 4, !dbg !203
  %idxprom12alteredBB = sext i32 %148 to i64, !dbg !202
  %arrayidx13alteredBB = getelementptr inbounds i32, i32* %147, i64 %idxprom12alteredBB, !dbg !202
  store i32 %call11alteredBB, i32* %arrayidx13alteredBB, align 4, !dbg !204
  store i32 619821678, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB16alteredBB, %originalBBalteredBB, %for.end, %for.inc, %originalBBpart222, %originalBB16, %for.body, %for.cond, %if.end8, %if.then7, %if.end2, %originalBBpart2, %originalBB, %if.then1, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i8* @malloc(i64) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @atoi(i8*) #2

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/merge_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "merge", scope: !10, file: !10, line: 21, type: !16, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !6, !6, !7, !7, !7}
!18 = !DILocalVariable(name: "data", arg: 1, scope: !15, file: !10, line: 21, type: !6)
!19 = !DILocation(line: 21, column: 17, scope: !15)
!20 = !DILocalVariable(name: "temp", arg: 2, scope: !15, file: !10, line: 21, type: !6)
!21 = !DILocation(line: 21, column: 28, scope: !15)
!22 = !DILocalVariable(name: "left", arg: 3, scope: !15, file: !10, line: 21, type: !7)
!23 = !DILocation(line: 21, column: 38, scope: !15)
!24 = !DILocalVariable(name: "mid", arg: 4, scope: !15, file: !10, line: 21, type: !7)
!25 = !DILocation(line: 21, column: 48, scope: !15)
!26 = !DILocalVariable(name: "right", arg: 5, scope: !15, file: !10, line: 21, type: !7)
!27 = !DILocation(line: 21, column: 57, scope: !15)
!28 = !DILocalVariable(name: "i", scope: !15, file: !10, line: 22, type: !7)
!29 = !DILocation(line: 22, column: 9, scope: !15)
!30 = !DILocation(line: 22, column: 13, scope: !15)
!31 = !DILocalVariable(name: "j", scope: !15, file: !10, line: 23, type: !7)
!32 = !DILocation(line: 23, column: 9, scope: !15)
!33 = !DILocation(line: 23, column: 13, scope: !15)
!34 = !DILocalVariable(name: "k", scope: !15, file: !10, line: 24, type: !7)
!35 = !DILocation(line: 24, column: 9, scope: !15)
!36 = !DILocation(line: 24, column: 13, scope: !15)
!37 = !DILocation(line: 26, column: 12, scope: !15)
!38 = !DILocation(line: 26, column: 16, scope: !15)
!39 = !DILocation(line: 26, column: 14, scope: !15)
!40 = !DILocation(line: 26, column: 23, scope: !15)
!41 = !DILocation(line: 26, column: 27, scope: !15)
!42 = !DILocation(line: 26, column: 25, scope: !15)
!43 = !DILocation(line: 27, column: 13, scope: !44)
!44 = distinct !DILexicalBlock(scope: !45, file: !10, line: 27, column: 13)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 26, column: 34)
!46 = !DILocation(line: 27, column: 18, scope: !44)
!47 = !DILocation(line: 27, column: 24, scope: !44)
!48 = !DILocation(line: 27, column: 29, scope: !44)
!49 = !DILocation(line: 27, column: 21, scope: !44)
!50 = !DILocation(line: 28, column: 25, scope: !51)
!51 = distinct !DILexicalBlock(scope: !44, file: !10, line: 27, column: 33)
!52 = !DILocation(line: 28, column: 31, scope: !51)
!53 = !DILocation(line: 28, column: 13, scope: !51)
!54 = !DILocation(line: 28, column: 19, scope: !51)
!55 = !DILocation(line: 28, column: 23, scope: !51)
!56 = !DILocation(line: 30, column: 25, scope: !57)
!57 = distinct !DILexicalBlock(scope: !44, file: !10, line: 29, column: 16)
!58 = !DILocation(line: 30, column: 31, scope: !57)
!59 = !DILocation(line: 30, column: 13, scope: !57)
!60 = !DILocation(line: 30, column: 19, scope: !57)
!61 = !DILocation(line: 30, column: 23, scope: !57)
!62 = !DILocation(line: 34, column: 12, scope: !15)
!63 = !DILocation(line: 34, column: 16, scope: !15)
!64 = !DILocation(line: 34, column: 14, scope: !15)
!65 = !DILocation(line: 35, column: 21, scope: !66)
!66 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 21)
!67 = !DILocation(line: 35, column: 27, scope: !66)
!68 = !DILocation(line: 35, column: 9, scope: !66)
!69 = !DILocation(line: 35, column: 15, scope: !66)
!70 = !DILocation(line: 35, column: 19, scope: !66)
!71 = !DILocation(line: 38, column: 12, scope: !15)
!72 = !DILocation(line: 38, column: 16, scope: !15)
!73 = !DILocation(line: 38, column: 14, scope: !15)
!74 = !DILocation(line: 39, column: 21, scope: !75)
!75 = distinct !DILexicalBlock(scope: !15, file: !10, line: 38, column: 23)
!76 = !DILocation(line: 39, column: 27, scope: !75)
!77 = !DILocation(line: 39, column: 9, scope: !75)
!78 = !DILocation(line: 39, column: 15, scope: !75)
!79 = !DILocation(line: 39, column: 19, scope: !75)
!80 = !DILocalVariable(name: "l", scope: !81, file: !10, line: 42, type: !7)
!81 = distinct !DILexicalBlock(scope: !15, file: !10, line: 42, column: 5)
!82 = !DILocation(line: 42, column: 14, scope: !81)
!83 = !DILocation(line: 42, column: 18, scope: !81)
!84 = !DILocation(line: 42, column: 24, scope: !85)
!85 = distinct !DILexicalBlock(scope: !81, file: !10, line: 42, column: 5)
!86 = !DILocation(line: 42, column: 28, scope: !85)
!87 = !DILocation(line: 42, column: 26, scope: !85)
!88 = !DILocation(line: 43, column: 19, scope: !89)
!89 = distinct !DILexicalBlock(scope: !85, file: !10, line: 42, column: 40)
!90 = !DILocation(line: 43, column: 24, scope: !89)
!91 = !DILocation(line: 43, column: 9, scope: !89)
!92 = !DILocation(line: 43, column: 14, scope: !89)
!93 = !DILocation(line: 43, column: 17, scope: !89)
!94 = !DILocation(line: 42, column: 35, scope: !85)
!95 = !DILocation(line: 45, column: 1, scope: !15)
!96 = !DILocalVariable(name: "data", arg: 1, scope: !97, file: !10, line: 21, type: !6)
!97 = distinct !DISubprogram(name: "merge", scope: !10, file: !10, line: 21, type: !16, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !98, retainedNodes: !4)
!98 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !99, splitDebugInlining: false, nameTableKind: None)
!99 = !{!100}
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(name: "result", scope: !98, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!102 = !DILocalVariable(name: "temp", arg: 2, scope: !97, file: !10, line: 21, type: !6)
!103 = !DILocalVariable(name: "left", arg: 3, scope: !97, file: !10, line: 21, type: !7)
!104 = !DILocalVariable(name: "mid", arg: 4, scope: !97, file: !10, line: 21, type: !7)
!105 = !DILocalVariable(name: "right", arg: 5, scope: !97, file: !10, line: 21, type: !7)
!106 = !DILocalVariable(name: "i", scope: !97, file: !10, line: 22, type: !7)
!107 = !DILocalVariable(name: "j", scope: !97, file: !10, line: 23, type: !7)
!108 = !DILocalVariable(name: "k", scope: !97, file: !10, line: 24, type: !7)
!109 = distinct !DISubprogram(name: "merge_sort", scope: !10, file: !10, line: 47, type: !110, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!110 = !DISubroutineType(types: !111)
!111 = !{null, !6, !6, !7, !7}
!112 = !DILocalVariable(name: "data", arg: 1, scope: !109, file: !10, line: 47, type: !6)
!113 = !DILocation(line: 47, column: 22, scope: !109)
!114 = !DILocalVariable(name: "temp", arg: 2, scope: !109, file: !10, line: 47, type: !6)
!115 = !DILocation(line: 47, column: 33, scope: !109)
!116 = !DILocalVariable(name: "left", arg: 3, scope: !109, file: !10, line: 47, type: !7)
!117 = !DILocation(line: 47, column: 43, scope: !109)
!118 = !DILocalVariable(name: "right", arg: 4, scope: !109, file: !10, line: 47, type: !7)
!119 = !DILocation(line: 47, column: 53, scope: !109)
!120 = !DILocation(line: 48, column: 9, scope: !121)
!121 = distinct !DILexicalBlock(scope: !109, file: !10, line: 48, column: 9)
!122 = !DILocation(line: 48, column: 17, scope: !121)
!123 = !DILocation(line: 48, column: 15, scope: !121)
!124 = !DILocation(line: 48, column: 22, scope: !121)
!125 = !DILocalVariable(name: "mid", scope: !109, file: !10, line: 50, type: !7)
!126 = !DILocation(line: 50, column: 9, scope: !109)
!127 = !DILocation(line: 50, column: 16, scope: !109)
!128 = !DILocation(line: 50, column: 23, scope: !109)
!129 = !DILocation(line: 50, column: 21, scope: !109)
!130 = !DILocation(line: 50, column: 30, scope: !109)
!131 = !DILocation(line: 51, column: 16, scope: !109)
!132 = !DILocation(line: 51, column: 22, scope: !109)
!133 = !DILocation(line: 51, column: 28, scope: !109)
!134 = !DILocation(line: 51, column: 34, scope: !109)
!135 = !DILocation(line: 51, column: 5, scope: !109)
!136 = !DILocation(line: 52, column: 16, scope: !109)
!137 = !DILocation(line: 52, column: 22, scope: !109)
!138 = !DILocation(line: 52, column: 28, scope: !109)
!139 = !DILocation(line: 52, column: 33, scope: !109)
!140 = !DILocation(line: 52, column: 5, scope: !109)
!141 = !DILocation(line: 53, column: 11, scope: !109)
!142 = !DILocation(line: 53, column: 17, scope: !109)
!143 = !DILocation(line: 53, column: 23, scope: !109)
!144 = !DILocation(line: 53, column: 29, scope: !109)
!145 = !DILocation(line: 53, column: 34, scope: !109)
!146 = !DILocation(line: 53, column: 5, scope: !109)
!147 = !DILocation(line: 54, column: 1, scope: !109)
!148 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 56, type: !149, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!149 = !DISubroutineType(types: !150)
!150 = !{!7, !7, !151}
!151 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!152 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !153, size: 64)
!153 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!154 = !DILocalVariable(name: "argc", arg: 1, scope: !148, file: !10, line: 56, type: !7)
!155 = !DILocation(line: 56, column: 14, scope: !148)
!156 = !DILocalVariable(name: "argv", arg: 2, scope: !148, file: !10, line: 56, type: !151)
!157 = !DILocation(line: 56, column: 26, scope: !148)
!158 = !DILocation(line: 57, column: 9, scope: !159)
!159 = distinct !DILexicalBlock(scope: !148, file: !10, line: 57, column: 9)
!160 = !DILocation(line: 57, column: 14, scope: !159)
!161 = !DILocation(line: 58, column: 9, scope: !162)
!162 = distinct !DILexicalBlock(scope: !159, file: !10, line: 57, column: 20)
!163 = !DILocalVariable(name: "n", scope: !148, file: !10, line: 61, type: !7)
!164 = !DILocation(line: 61, column: 9, scope: !148)
!165 = !DILocation(line: 61, column: 13, scope: !148)
!166 = !DILocation(line: 61, column: 18, scope: !148)
!167 = !DILocalVariable(name: "data", scope: !148, file: !10, line: 63, type: !6)
!168 = !DILocation(line: 63, column: 10, scope: !148)
!169 = !DILocation(line: 63, column: 46, scope: !148)
!170 = !DILocation(line: 63, column: 31, scope: !148)
!171 = !DILocation(line: 63, column: 48, scope: !148)
!172 = !DILocation(line: 63, column: 24, scope: !148)
!173 = !DILocation(line: 63, column: 17, scope: !148)
!174 = !DILocation(line: 64, column: 10, scope: !175)
!175 = distinct !DILexicalBlock(scope: !148, file: !10, line: 64, column: 9)
!176 = !DILocation(line: 64, column: 16, scope: !175)
!177 = !DILocalVariable(name: "temp", scope: !148, file: !10, line: 66, type: !6)
!178 = !DILocation(line: 66, column: 10, scope: !148)
!179 = !DILocation(line: 66, column: 46, scope: !148)
!180 = !DILocation(line: 66, column: 31, scope: !148)
!181 = !DILocation(line: 66, column: 48, scope: !148)
!182 = !DILocation(line: 66, column: 24, scope: !148)
!183 = !DILocation(line: 66, column: 17, scope: !148)
!184 = !DILocation(line: 67, column: 10, scope: !185)
!185 = distinct !DILexicalBlock(scope: !148, file: !10, line: 67, column: 9)
!186 = !DILocation(line: 68, column: 14, scope: !187)
!187 = distinct !DILexicalBlock(scope: !185, file: !10, line: 67, column: 16)
!188 = !DILocation(line: 68, column: 9, scope: !187)
!189 = !DILocation(line: 69, column: 9, scope: !187)
!190 = !DILocalVariable(name: "i", scope: !191, file: !10, line: 72, type: !7)
!191 = distinct !DILexicalBlock(scope: !148, file: !10, line: 72, column: 5)
!192 = !DILocation(line: 72, column: 14, scope: !191)
!193 = !DILocation(line: 72, column: 21, scope: !194)
!194 = distinct !DILexicalBlock(scope: !191, file: !10, line: 72, column: 5)
!195 = !DILocation(line: 72, column: 25, scope: !194)
!196 = !DILocation(line: 72, column: 23, scope: !194)
!197 = !DILocation(line: 73, column: 24, scope: !198)
!198 = distinct !DILexicalBlock(scope: !194, file: !10, line: 72, column: 33)
!199 = !DILocation(line: 73, column: 29, scope: !198)
!200 = !DILocation(line: 73, column: 31, scope: !198)
!201 = !DILocation(line: 73, column: 19, scope: !198)
!202 = !DILocation(line: 73, column: 9, scope: !198)
!203 = !DILocation(line: 73, column: 14, scope: !198)
!204 = !DILocation(line: 73, column: 17, scope: !198)
!205 = !DILocation(line: 72, column: 28, scope: !194)
!206 = !DILocation(line: 76, column: 16, scope: !148)
!207 = !DILocation(line: 76, column: 22, scope: !148)
!208 = !DILocation(line: 76, column: 31, scope: !148)
!209 = !DILocation(line: 76, column: 5, scope: !148)
!210 = !DILocation(line: 78, column: 14, scope: !148)
!211 = !DILocation(line: 78, column: 12, scope: !148)
!212 = !DILocation(line: 80, column: 10, scope: !148)
!213 = !DILocation(line: 80, column: 5, scope: !148)
!214 = !DILocation(line: 81, column: 10, scope: !148)
!215 = !DILocation(line: 81, column: 5, scope: !148)
!216 = !DILocation(line: 83, column: 5, scope: !148)
!217 = !DILocation(line: 84, column: 5, scope: !148)
!218 = !DILocation(line: 85, column: 1, scope: !148)

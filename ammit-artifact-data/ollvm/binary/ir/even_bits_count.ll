; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/even_bits_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/even_bits_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp.reg2mem = alloca i1
  %bits.reg2mem = alloca i32*
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %even_count.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem26 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = add i32 %0, -767712437
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -767712437
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem26
  %switchVar = alloca i32
  store i32 1217262359, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar25 = load i32, i32* %switchVar
  switch i32 %switchVar25, label %switchDefault [
    i32 1217262359, label %first
    i32 -287386869, label %originalBB
    i32 -1006690160, label %originalBBpart2
    i32 -1304608730, label %if.then
    i32 -1350063357, label %if.end
    i32 26960865, label %for.cond
    i32 -84574637, label %for.body
    i32 -5417443, label %if.then4
    i32 -207083317, label %originalBB8
    i32 748615030, label %originalBBpart212
    i32 1803019868, label %if.end5
    i32 323701019, label %for.inc
    i32 -419646882, label %originalBB14
    i32 1356554636, label %originalBBpart223
    i32 -858393318, label %for.end
    i32 -334076627, label %return
    i32 2093769544, label %originalBBalteredBB
    i32 -999790381, label %originalBB8alteredBB
    i32 1127588859, label %originalBB14alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload27 = load volatile i1, i1* %.reg2mem26
  %10 = and i1 %.reload, %.reload27
  %11 = xor i1 %.reload, %.reload27
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload27
  %14 = select i1 %12, i32 -287386869, i32 2093769544
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %even_count = alloca i32, align 4
  store i32* %even_count, i32** %even_count.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %bits = alloca i32, align 4
  store i32* %bits, i32** %bits.reg2mem
  %retval.reload30 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload30, align 4
  %argc.addr.reload32 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload32, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload33 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload33, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload31 = load volatile i32*, i32** %argc.addr.reg2mem
  %15 = load i32, i32* %argc.addr.reload31, align 4, !dbg !22
  %cmp = icmp sle i32 %15, 1, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = add i32 %16, -62189739
  %19 = sub i32 %18, 1
  %20 = sub i32 %19, -62189739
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
  %42 = select i1 %40, i32 -1006690160, i32 2093769544
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %43 = select i1 %cmp.reload, i32 -1304608730, i32 -1350063357
  store i32 %43, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload29 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload29, align 4, !dbg !25
  store i32 -334076627, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %even_count, metadata !27, metadata !DIExpression()), !dbg !28
  %even_count.reload38 = load volatile i32*, i32** %even_count.reg2mem
  store i32 0, i32* %even_count.reload38, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  %i.reload44 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload44, align 4, !dbg !31
  store i32 26960865, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload43 = load volatile i32*, i32** %i.reg2mem
  %44 = load i32, i32* %i.reload43, align 4, !dbg !32
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %45 = load i32, i32* %argc.addr.reload, align 4, !dbg !34
  %cmp1 = icmp slt i32 %44, %45, !dbg !35
  %46 = select i1 %cmp1, i32 -84574637, i32 -858393318
  store i32 %46, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !36, metadata !DIExpression()), !dbg !38
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %47 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !39
  %i.reload42 = load volatile i32*, i32** %i.reg2mem
  %48 = load i32, i32* %i.reload42, align 4, !dbg !40
  %idxprom = sext i32 %48 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %47, i64 %idxprom, !dbg !39
  %49 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %49), !dbg !41
  %value.reload45 = load volatile i32*, i32** %value.reg2mem
  store i32 %call, i32* %value.reload45, align 4, !dbg !38
  call void @llvm.dbg.declare(metadata i32* %bits, metadata !42, metadata !DIExpression()), !dbg !43
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %50 = load i32, i32* %value.reload, align 4, !dbg !44
  %call2 = call i32 @bitcount(i32 %50), !dbg !45
  %bits.reload46 = load volatile i32*, i32** %bits.reg2mem
  store i32 %call2, i32* %bits.reload46, align 4, !dbg !43
  %bits.reload = load volatile i32*, i32** %bits.reg2mem
  %51 = load i32, i32* %bits.reload, align 4, !dbg !46
  %rem = srem i32 %51, 2, !dbg !48
  %cmp3 = icmp eq i32 %rem, 0, !dbg !49
  %52 = select i1 %cmp3, i32 -5417443, i32 1803019868
  store i32 %52, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = sub i32 %53, 1107122511
  %56 = sub i32 %55, 1
  %57 = add i32 %56, 1107122511
  %58 = sub i32 %53, 1
  %59 = mul i32 %53, %57
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %54, 10
  %63 = xor i1 %61, true
  %64 = xor i1 %62, true
  %65 = xor i1 false, true
  %66 = and i1 %63, false
  %67 = and i1 %61, %65
  %68 = and i1 %64, false
  %69 = and i1 %62, %65
  %70 = or i1 %66, %67
  %71 = or i1 %68, %69
  %72 = xor i1 %70, %71
  %73 = or i1 %63, %64
  %74 = xor i1 %73, true
  %75 = or i1 false, %65
  %76 = and i1 %74, %75
  %77 = or i1 %72, %76
  %78 = or i1 %61, %62
  %79 = select i1 %77, i32 -207083317, i32 -999790381
  store i32 %79, i32* %switchVar
  br label %loopEnd

originalBB8:                                      ; preds = %loopEntry
  %even_count.reload37 = load volatile i32*, i32** %even_count.reg2mem
  %80 = load i32, i32* %even_count.reload37, align 4, !dbg !50
  %81 = sub i32 0, %80
  %82 = sub i32 0, 1
  %83 = add i32 %81, %82
  %84 = sub i32 0, %83
  %inc = add nsw i32 %80, 1, !dbg !50
  %even_count.reload36 = load volatile i32*, i32** %even_count.reg2mem
  store i32 %84, i32* %even_count.reload36, align 4, !dbg !50
  %85 = load i32, i32* @x
  %86 = load i32, i32* @y
  %87 = add i32 %85, 1687452670
  %88 = sub i32 %87, 1
  %89 = sub i32 %88, 1687452670
  %90 = sub i32 %85, 1
  %91 = mul i32 %85, %89
  %92 = urem i32 %91, 2
  %93 = icmp eq i32 %92, 0
  %94 = icmp slt i32 %86, 10
  %95 = and i1 %93, %94
  %96 = xor i1 %93, %94
  %97 = or i1 %95, %96
  %98 = or i1 %93, %94
  %99 = select i1 %97, i32 748615030, i32 -999790381
  store i32 %99, i32* %switchVar
  br label %loopEnd

originalBBpart212:                                ; preds = %loopEntry
  store i32 1803019868, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  store i32 323701019, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %100 = load i32, i32* @x
  %101 = load i32, i32* @y
  %102 = sub i32 0, 1
  %103 = add i32 %100, %102
  %104 = sub i32 %100, 1
  %105 = mul i32 %100, %103
  %106 = urem i32 %105, 2
  %107 = icmp eq i32 %106, 0
  %108 = icmp slt i32 %101, 10
  %109 = and i1 %107, %108
  %110 = xor i1 %107, %108
  %111 = or i1 %109, %110
  %112 = or i1 %107, %108
  %113 = select i1 %111, i32 -419646882, i32 1127588859
  store i32 %113, i32* %switchVar
  br label %loopEnd

originalBB14:                                     ; preds = %loopEntry
  %i.reload41 = load volatile i32*, i32** %i.reg2mem
  %114 = load i32, i32* %i.reload41, align 4, !dbg !52
  %115 = sub i32 %114, -1039914753
  %116 = add i32 %115, 1
  %117 = add i32 %116, -1039914753
  %inc6 = add nsw i32 %114, 1, !dbg !52
  %i.reload40 = load volatile i32*, i32** %i.reg2mem
  store i32 %117, i32* %i.reload40, align 4, !dbg !52
  %118 = load i32, i32* @x
  %119 = load i32, i32* @y
  %120 = add i32 %118, -1394101590
  %121 = sub i32 %120, 1
  %122 = sub i32 %121, -1394101590
  %123 = sub i32 %118, 1
  %124 = mul i32 %118, %122
  %125 = urem i32 %124, 2
  %126 = icmp eq i32 %125, 0
  %127 = icmp slt i32 %119, 10
  %128 = xor i1 %126, true
  %129 = xor i1 %127, true
  %130 = xor i1 true, true
  %131 = and i1 %128, true
  %132 = and i1 %126, %130
  %133 = and i1 %129, true
  %134 = and i1 %127, %130
  %135 = or i1 %131, %132
  %136 = or i1 %133, %134
  %137 = xor i1 %135, %136
  %138 = or i1 %128, %129
  %139 = xor i1 %138, true
  %140 = or i1 true, %130
  %141 = and i1 %139, %140
  %142 = or i1 %137, %141
  %143 = or i1 %126, %127
  %144 = select i1 %142, i32 1356554636, i32 1127588859
  store i32 %144, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  store i32 26960865, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %even_count.reload35 = load volatile i32*, i32** %even_count.reg2mem
  %145 = load i32, i32* %even_count.reload35, align 4, !dbg !53
  store i32 %145, i32* @result, align 4, !dbg !54
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !55
  %retval.reload28 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload28, align 4, !dbg !56
  store i32 -334076627, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %146 = load i32, i32* %retval.reload, align 4, !dbg !57
  ret i32 %146, !dbg !57

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %even_countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  %bitsalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !58, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !64, metadata !DIExpression()), !dbg !21
  %147 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %147, 1, !dbg !24
  store i32 -287386869, i32* %switchVar
  br label %loopEnd

originalBB8alteredBB:                             ; preds = %loopEntry
  %even_count.reload34 = load volatile i32*, i32** %even_count.reg2mem
  %148 = load i32, i32* %even_count.reload34, align 4, !dbg !50
  %149 = sub i32 %148, -525904736
  %150 = sub i32 %149, 1
  %151 = add i32 %150, -525904736
  %_ = sub i32 %148, 1
  %gen = mul i32 %151, 1
  %152 = sub i32 0, -388862072
  %153 = sub i32 %152, %148
  %154 = add i32 %153, -388862072
  %_9 = sub i32 0, %148
  %155 = add i32 %154, 639632729
  %156 = add i32 %155, 1
  %157 = sub i32 %156, 639632729
  %gen10 = add i32 %154, 1
  %158 = sub i32 %148, -1968023768
  %159 = add i32 %158, 1
  %160 = add i32 %159, -1968023768
  %incalteredBB = add nsw i32 %148, 1, !dbg !50
  %even_count.reload = load volatile i32*, i32** %even_count.reg2mem
  store i32 %160, i32* %even_count.reload, align 4, !dbg !50
  store i32 -207083317, i32* %switchVar
  br label %loopEnd

originalBB14alteredBB:                            ; preds = %loopEntry
  %i.reload39 = load volatile i32*, i32** %i.reg2mem
  %161 = load i32, i32* %i.reload39, align 4, !dbg !52
  %_15 = shl i32 %161, 1
  %162 = sub i32 0, %161
  %163 = add i32 0, %162
  %_16 = sub i32 0, %161
  %164 = sub i32 0, 1
  %165 = sub i32 %163, %164
  %gen17 = add i32 %163, 1
  %166 = sub i32 0, %161
  %167 = add i32 0, %166
  %_18 = sub i32 0, %161
  %168 = add i32 %167, -860921670
  %169 = add i32 %168, 1
  %170 = sub i32 %169, -860921670
  %gen19 = add i32 %167, 1
  %171 = add i32 0, 1736721892
  %172 = sub i32 %171, %161
  %173 = sub i32 %172, 1736721892
  %_20 = sub i32 0, %161
  %174 = sub i32 0, %173
  %175 = sub i32 0, 1
  %176 = add i32 %174, %175
  %177 = sub i32 0, %176
  %gen21 = add i32 %173, 1
  %178 = sub i32 %161, -284048681
  %179 = add i32 %178, 1
  %180 = add i32 %179, -284048681
  %inc6alteredBB = add nsw i32 %161, 1, !dbg !52
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %180, i32* %i.reload, align 4, !dbg !52
  store i32 -419646882, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB14alteredBB, %originalBB8alteredBB, %originalBBalteredBB, %for.end, %originalBBpart223, %originalBB14, %for.inc, %if.end5, %originalBBpart212, %originalBB8, %if.then4, %for.body, %for.cond, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @bitcount(i32 %n) #0 !dbg !65 {
entry:
  %tobool.reg2mem = alloca i1
  %n.addr = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !68, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.declare(metadata i32* %count, metadata !70, metadata !DIExpression()), !dbg !71
  store i32 0, i32* %count, align 4, !dbg !71
  %switchVar = alloca i32
  store i32 -1317321694, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -1317321694, label %while.cond
    i32 1880619668, label %originalBB
    i32 -639282880, label %originalBBpart2
    i32 -915401342, label %while.body
    i32 2028900712, label %while.end
    i32 -457302697, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = add i32 %0, -812255041
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -812255041
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  %9 = icmp slt i32 %1, 10
  %10 = xor i1 %8, true
  %11 = xor i1 %9, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %8, %12
  %15 = and i1 %11, true
  %16 = and i1 %9, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %8, %9
  %26 = select i1 %24, i32 1880619668, i32 -457302697
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %27 = load i32, i32* %n.addr, align 4, !dbg !72
  %tobool = icmp ne i32 %27, 0, !dbg !73
  store i1 %tobool, i1* %tobool.reg2mem
  %28 = load i32, i32* @x.1
  %29 = load i32, i32* @y.2
  %30 = add i32 %28, -602519559
  %31 = sub i32 %30, 1
  %32 = sub i32 %31, -602519559
  %33 = sub i32 %28, 1
  %34 = mul i32 %28, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %29, 10
  %38 = xor i1 %36, true
  %39 = xor i1 %37, true
  %40 = xor i1 true, true
  %41 = and i1 %38, true
  %42 = and i1 %36, %40
  %43 = and i1 %39, true
  %44 = and i1 %37, %40
  %45 = or i1 %41, %42
  %46 = or i1 %43, %44
  %47 = xor i1 %45, %46
  %48 = or i1 %38, %39
  %49 = xor i1 %48, true
  %50 = or i1 true, %40
  %51 = and i1 %49, %50
  %52 = or i1 %47, %51
  %53 = or i1 %36, %37
  %54 = select i1 %52, i32 -639282880, i32 -457302697
  store i32 %54, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %55 = select i1 %tobool.reload, i32 -915401342, i32 2028900712
  store i32 %55, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %56 = load i32, i32* %n.addr, align 4, !dbg !74
  %57 = xor i32 1, -1
  %58 = xor i32 %56, %57
  %59 = and i32 %58, %56
  %and = and i32 %56, 1, !dbg !76
  %60 = load i32, i32* %count, align 4, !dbg !77
  %61 = sub i32 %60, -336433399
  %62 = add i32 %61, %59
  %63 = add i32 %62, -336433399
  %add = add nsw i32 %60, %59, !dbg !77
  store i32 %63, i32* %count, align 4, !dbg !77
  %64 = load i32, i32* %n.addr, align 4, !dbg !78
  %shr = ashr i32 %64, 1, !dbg !78
  store i32 %shr, i32* %n.addr, align 4, !dbg !78
  store i32 -1317321694, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %65 = load i32, i32* %count, align 4, !dbg !79
  ret i32 %65, !dbg !80

originalBBalteredBB:                              ; preds = %loopEntry
  %66 = load i32, i32* %n.addr, align 4, !dbg !72
  %toboolalteredBB = icmp ne i32 %66, 0, !dbg !73
  store i32 1880619668, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %while.body, %originalBBpart2, %originalBB, %while.cond, %switchDefault
  br label %loopEntry
}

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/even_bits_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/even_bits_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 31, type: !13, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 31, type: !7)
!19 = !DILocation(line: 31, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 31, type: !15)
!21 = !DILocation(line: 31, column: 26, scope: !12)
!22 = !DILocation(line: 32, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 32, column: 9)
!24 = !DILocation(line: 32, column: 14, scope: !23)
!25 = !DILocation(line: 33, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 32, column: 20)
!27 = !DILocalVariable(name: "even_count", scope: !12, file: !6, line: 36, type: !7)
!28 = !DILocation(line: 36, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 38, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 38, column: 5)
!31 = !DILocation(line: 38, column: 14, scope: !30)
!32 = !DILocation(line: 38, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 38, column: 5)
!34 = !DILocation(line: 38, column: 25, scope: !33)
!35 = !DILocation(line: 38, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 39, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 38, column: 36)
!38 = !DILocation(line: 39, column: 13, scope: !37)
!39 = !DILocation(line: 39, column: 26, scope: !37)
!40 = !DILocation(line: 39, column: 31, scope: !37)
!41 = !DILocation(line: 39, column: 21, scope: !37)
!42 = !DILocalVariable(name: "bits", scope: !37, file: !6, line: 40, type: !7)
!43 = !DILocation(line: 40, column: 13, scope: !37)
!44 = !DILocation(line: 40, column: 29, scope: !37)
!45 = !DILocation(line: 40, column: 20, scope: !37)
!46 = !DILocation(line: 41, column: 14, scope: !47)
!47 = distinct !DILexicalBlock(scope: !37, file: !6, line: 41, column: 13)
!48 = !DILocation(line: 41, column: 19, scope: !47)
!49 = !DILocation(line: 41, column: 24, scope: !47)
!50 = !DILocation(line: 42, column: 23, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !6, line: 41, column: 30)
!52 = !DILocation(line: 38, column: 31, scope: !33)
!53 = !DILocation(line: 47, column: 14, scope: !12)
!54 = !DILocation(line: 47, column: 12, scope: !12)
!55 = !DILocation(line: 49, column: 5, scope: !12)
!56 = !DILocation(line: 51, column: 5, scope: !12)
!57 = !DILocation(line: 52, column: 1, scope: !12)
!58 = !DILocalVariable(name: "argc", arg: 1, scope: !59, file: !6, line: 31, type: !7)
!59 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 31, type: !13, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !60, retainedNodes: !4)
!60 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !61, splitDebugInlining: false, nameTableKind: None)
!61 = !{!62}
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "result", scope: !60, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!64 = !DILocalVariable(name: "argv", arg: 2, scope: !59, file: !6, line: 31, type: !15)
!65 = distinct !DISubprogram(name: "bitcount", scope: !6, file: !6, line: 22, type: !66, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!66 = !DISubroutineType(types: !67)
!67 = !{!7, !7}
!68 = !DILocalVariable(name: "n", arg: 1, scope: !65, file: !6, line: 22, type: !7)
!69 = !DILocation(line: 22, column: 25, scope: !65)
!70 = !DILocalVariable(name: "count", scope: !65, file: !6, line: 23, type: !7)
!71 = !DILocation(line: 23, column: 9, scope: !65)
!72 = !DILocation(line: 24, column: 12, scope: !65)
!73 = !DILocation(line: 24, column: 5, scope: !65)
!74 = !DILocation(line: 25, column: 19, scope: !75)
!75 = distinct !DILexicalBlock(scope: !65, file: !6, line: 24, column: 15)
!76 = !DILocation(line: 25, column: 21, scope: !75)
!77 = !DILocation(line: 25, column: 15, scope: !75)
!78 = !DILocation(line: 26, column: 11, scope: !75)
!79 = !DILocation(line: 28, column: 12, scope: !65)
!80 = !DILocation(line: 28, column: 5, scope: !65)

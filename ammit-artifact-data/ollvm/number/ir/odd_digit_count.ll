; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/odd_digit_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/odd_digit_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digit_count(i32 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1597040536, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar43 = load i32, i32* %switchVar
  switch i32 %switchVar43, label %switchDefault [
    i32 1597040536, label %first
    i32 -1070926490, label %if.then
    i32 -482283472, label %originalBB
    i32 -1045268430, label %originalBBpart2
    i32 2138873170, label %if.end
    i32 -1121606362, label %if.then2
    i32 560246157, label %originalBB5
    i32 1246779598, label %originalBBpart221
    i32 -784489975, label %if.end3
    i32 1789900011, label %while.cond
    i32 -1248663218, label %while.body
    i32 -598951467, label %originalBB23
    i32 1551231690, label %originalBBpart241
    i32 1714339496, label %while.end
    i32 1705072516, label %return
    i32 668635964, label %originalBBalteredBB
    i32 -615300408, label %originalBB5alteredBB
    i32 -1457672779, label %originalBB23alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp eq i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 -1070926490, i32 2138873170
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, -988971944
  %5 = sub i32 %4, 1
  %6 = add i32 %5, -988971944
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 -482283472, i32 668635964
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !20
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 0, 1
  %20 = add i32 %17, %19
  %21 = sub i32 %17, 1
  %22 = mul i32 %17, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %18, 10
  %26 = and i1 %24, %25
  %27 = xor i1 %24, %25
  %28 = or i1 %26, %27
  %29 = or i1 %24, %25
  %30 = select i1 %28, i32 -1045268430, i32 668635964
  store i32 %30, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1705072516, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %31 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1 = icmp slt i32 %31, 0, !dbg !24
  %32 = select i1 %cmp1, i32 -1121606362, i32 -784489975
  store i32 %32, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, -519166604
  %36 = sub i32 %35, 1
  %37 = add i32 %36, -519166604
  %38 = sub i32 %33, 1
  %39 = mul i32 %33, %37
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %34, 10
  %43 = and i1 %41, %42
  %44 = xor i1 %41, %42
  %45 = or i1 %43, %44
  %46 = or i1 %41, %42
  %47 = select i1 %45, i32 560246157, i32 -615300408
  store i32 %47, i32* %switchVar
  br label %loopEnd

originalBB5:                                      ; preds = %loopEntry
  %48 = load i32, i32* %n.addr, align 4, !dbg !25
  %49 = add i32 0, 948679360
  %50 = sub i32 %49, %48
  %51 = sub i32 %50, 948679360
  %sub = sub nsw i32 0, %48, !dbg !27
  store i32 %51, i32* %n.addr, align 4, !dbg !28
  %52 = load i32, i32* @x
  %53 = load i32, i32* @y
  %54 = sub i32 0, 1
  %55 = add i32 %52, %54
  %56 = sub i32 %52, 1
  %57 = mul i32 %52, %55
  %58 = urem i32 %57, 2
  %59 = icmp eq i32 %58, 0
  %60 = icmp slt i32 %53, 10
  %61 = xor i1 %59, true
  %62 = xor i1 %60, true
  %63 = xor i1 true, true
  %64 = and i1 %61, true
  %65 = and i1 %59, %63
  %66 = and i1 %62, true
  %67 = and i1 %60, %63
  %68 = or i1 %64, %65
  %69 = or i1 %66, %67
  %70 = xor i1 %68, %69
  %71 = or i1 %61, %62
  %72 = xor i1 %71, true
  %73 = or i1 true, %63
  %74 = and i1 %72, %73
  %75 = or i1 %70, %74
  %76 = or i1 %59, %60
  %77 = select i1 %75, i32 1246779598, i32 -615300408
  store i32 %77, i32* %switchVar
  br label %loopEnd

originalBBpart221:                                ; preds = %loopEntry
  store i32 -784489975, i32* %switchVar
  br label %loopEnd

if.end3:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !29, metadata !DIExpression()), !dbg !30
  store i32 0, i32* %count, align 4, !dbg !30
  store i32 1789900011, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %78 = load i32, i32* %n.addr, align 4, !dbg !31
  %cmp4 = icmp sgt i32 %78, 0, !dbg !32
  %79 = select i1 %cmp4, i32 -1248663218, i32 1714339496
  store i32 %79, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %80 = load i32, i32* @x
  %81 = load i32, i32* @y
  %82 = sub i32 0, 1
  %83 = add i32 %80, %82
  %84 = sub i32 %80, 1
  %85 = mul i32 %80, %83
  %86 = urem i32 %85, 2
  %87 = icmp eq i32 %86, 0
  %88 = icmp slt i32 %81, 10
  %89 = and i1 %87, %88
  %90 = xor i1 %87, %88
  %91 = or i1 %89, %90
  %92 = or i1 %87, %88
  %93 = select i1 %91, i32 -598951467, i32 -1457672779
  store i32 %93, i32* %switchVar
  br label %loopEnd

originalBB23:                                     ; preds = %loopEntry
  %94 = load i32, i32* %n.addr, align 4, !dbg !33
  %div = sdiv i32 %94, 10, !dbg !35
  store i32 %div, i32* %n.addr, align 4, !dbg !36
  %95 = load i32, i32* %count, align 4, !dbg !37
  %96 = sub i32 0, %95
  %97 = sub i32 0, 1
  %98 = add i32 %96, %97
  %99 = sub i32 0, %98
  %inc = add nsw i32 %95, 1, !dbg !37
  store i32 %99, i32* %count, align 4, !dbg !37
  %100 = load i32, i32* @x
  %101 = load i32, i32* @y
  %102 = sub i32 %100, -208689961
  %103 = sub i32 %102, 1
  %104 = add i32 %103, -208689961
  %105 = sub i32 %100, 1
  %106 = mul i32 %100, %104
  %107 = urem i32 %106, 2
  %108 = icmp eq i32 %107, 0
  %109 = icmp slt i32 %101, 10
  %110 = and i1 %108, %109
  %111 = xor i1 %108, %109
  %112 = or i1 %110, %111
  %113 = or i1 %108, %109
  %114 = select i1 %112, i32 1551231690, i32 -1457672779
  store i32 %114, i32* %switchVar
  br label %loopEnd

originalBBpart241:                                ; preds = %loopEntry
  store i32 1789900011, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %115 = load i32, i32* %count, align 4, !dbg !38
  store i32 %115, i32* %retval, align 4, !dbg !39
  store i32 1705072516, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %116 = load i32, i32* %retval, align 4, !dbg !40
  ret i32 %116, !dbg !40

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !20
  store i32 -482283472, i32* %switchVar
  br label %loopEnd

originalBB5alteredBB:                             ; preds = %loopEntry
  %117 = load i32, i32* %n.addr, align 4, !dbg !25
  %118 = sub i32 0, -1455472990
  %119 = sub i32 %118, 0
  %120 = add i32 %119, -1455472990
  %_ = sub i32 0, 0
  %121 = sub i32 %120, 1502391539
  %122 = add i32 %121, %117
  %123 = add i32 %122, 1502391539
  %gen = add i32 %120, %117
  %124 = sub i32 0, 225003430
  %125 = sub i32 %124, 0
  %126 = add i32 %125, 225003430
  %_6 = sub i32 0, 0
  %127 = sub i32 %126, 1815004120
  %128 = add i32 %127, %117
  %129 = add i32 %128, 1815004120
  %gen7 = add i32 %126, %117
  %_8 = shl i32 0, %117
  %130 = sub i32 0, %117
  %131 = add i32 0, %130
  %_9 = sub i32 0, %117
  %gen10 = mul i32 %131, %117
  %_11 = shl i32 0, %117
  %132 = sub i32 0, %117
  %133 = add i32 0, %132
  %_12 = sub i32 0, %117
  %gen13 = mul i32 %133, %117
  %134 = sub i32 0, -716817145
  %135 = sub i32 %134, %117
  %136 = add i32 %135, -716817145
  %_14 = sub i32 0, %117
  %gen15 = mul i32 %136, %117
  %137 = sub i32 0, -1964990536
  %138 = sub i32 %137, 0
  %139 = add i32 %138, -1964990536
  %_16 = sub i32 0, 0
  %140 = sub i32 %139, 1929139060
  %141 = add i32 %140, %117
  %142 = add i32 %141, 1929139060
  %gen17 = add i32 %139, %117
  %143 = sub i32 0, 0
  %144 = add i32 0, %143
  %_18 = sub i32 0, 0
  %145 = sub i32 0, %117
  %146 = sub i32 %144, %145
  %gen19 = add i32 %144, %117
  %147 = sub i32 0, %117
  %148 = add i32 0, %147
  %subalteredBB = sub nsw i32 0, %117, !dbg !27
  store i32 %148, i32* %n.addr, align 4, !dbg !28
  store i32 560246157, i32* %switchVar
  br label %loopEnd

originalBB23alteredBB:                            ; preds = %loopEntry
  %149 = load i32, i32* %n.addr, align 4, !dbg !33
  %150 = sub i32 0, -1000334956
  %151 = sub i32 %150, %149
  %152 = add i32 %151, -1000334956
  %_24 = sub i32 0, %149
  %153 = sub i32 0, 10
  %154 = sub i32 %152, %153
  %gen25 = add i32 %152, 10
  %155 = add i32 0, -2018411108
  %156 = sub i32 %155, %149
  %157 = sub i32 %156, -2018411108
  %_26 = sub i32 0, %149
  %158 = add i32 %157, 1099136177
  %159 = add i32 %158, 10
  %160 = sub i32 %159, 1099136177
  %gen27 = add i32 %157, 10
  %_28 = shl i32 %149, 10
  %161 = sub i32 0, 10
  %162 = add i32 %149, %161
  %_29 = sub i32 %149, 10
  %gen30 = mul i32 %162, 10
  %_31 = shl i32 %149, 10
  %_32 = shl i32 %149, 10
  %163 = sub i32 0, 158240326
  %164 = sub i32 %163, %149
  %165 = add i32 %164, 158240326
  %_33 = sub i32 0, %149
  %166 = sub i32 0, %165
  %167 = sub i32 0, 10
  %168 = add i32 %166, %167
  %169 = sub i32 0, %168
  %gen34 = add i32 %165, 10
  %divalteredBB = sdiv i32 %149, 10, !dbg !35
  store i32 %divalteredBB, i32* %n.addr, align 4, !dbg !36
  %170 = load i32, i32* %count, align 4, !dbg !37
  %_35 = shl i32 %170, 1
  %171 = add i32 %170, 327492277
  %172 = sub i32 %171, 1
  %173 = sub i32 %172, 327492277
  %_36 = sub i32 %170, 1
  %gen37 = mul i32 %173, 1
  %174 = sub i32 0, -216498988
  %175 = sub i32 %174, %170
  %176 = add i32 %175, -216498988
  %_38 = sub i32 0, %170
  %177 = add i32 %176, 869371221
  %178 = add i32 %177, 1
  %179 = sub i32 %178, 869371221
  %gen39 = add i32 %176, 1
  %180 = sub i32 %170, 438525727
  %181 = add i32 %180, 1
  %182 = add i32 %181, 438525727
  %incalteredBB = add nsw i32 %170, 1, !dbg !37
  store i32 %182, i32* %count, align 4, !dbg !37
  store i32 -598951467, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB23alteredBB, %originalBB5alteredBB, %originalBBalteredBB, %while.end, %originalBBpart241, %originalBB23, %while.body, %while.cond, %if.end3, %originalBBpart221, %originalBB5, %if.then2, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !41 {
entry:
  %cmp.reg2mem = alloca i1
  %digits.reg2mem = alloca i32*
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %odd_digit_count.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem17 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = sub i32 %0, -1216259643
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -1216259643
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem17
  %switchVar = alloca i32
  store i32 1450096710, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar16 = load i32, i32* %switchVar
  switch i32 %switchVar16, label %switchDefault [
    i32 1450096710, label %first
    i32 -219878324, label %originalBB
    i32 910844147, label %originalBBpart2
    i32 -334019125, label %if.then
    i32 1135678954, label %originalBB8
    i32 -28121147, label %originalBBpart210
    i32 1967311323, label %if.end
    i32 -532948944, label %for.cond
    i32 -693586654, label %for.body
    i32 -1647792683, label %if.then4
    i32 666558837, label %if.end5
    i32 594772993, label %originalBB12
    i32 -1607252274, label %originalBBpart214
    i32 -1366770280, label %for.inc
    i32 -1027148626, label %for.end
    i32 -1847733007, label %return
    i32 -757579012, label %originalBBalteredBB
    i32 -42051308, label %originalBB8alteredBB
    i32 981484608, label %originalBB12alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload18 = load volatile i1, i1* %.reg2mem17
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload18, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, true
  %16 = and i1 %.reload18, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload18
  %26 = select i1 %24, i32 -219878324, i32 -757579012
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %odd_digit_count = alloca i32, align 4
  store i32* %odd_digit_count, i32** %odd_digit_count.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %digits = alloca i32, align 4
  store i32* %digits, i32** %digits.reg2mem
  %retval.reload22 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload22, align 4
  %argc.addr.reload24 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload24, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !47, metadata !DIExpression()), !dbg !48
  %argv.addr.reload25 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload25, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !49, metadata !DIExpression()), !dbg !50
  %argc.addr.reload23 = load volatile i32*, i32** %argc.addr.reg2mem
  %27 = load i32, i32* %argc.addr.reload23, align 4, !dbg !51
  %cmp = icmp sle i32 %27, 1, !dbg !53
  store i1 %cmp, i1* %cmp.reg2mem
  %28 = load i32, i32* @x.1
  %29 = load i32, i32* @y.2
  %30 = sub i32 %28, -638335891
  %31 = sub i32 %30, 1
  %32 = add i32 %31, -638335891
  %33 = sub i32 %28, 1
  %34 = mul i32 %28, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %29, 10
  %38 = and i1 %36, %37
  %39 = xor i1 %36, %37
  %40 = or i1 %38, %39
  %41 = or i1 %36, %37
  %42 = select i1 %40, i32 910844147, i32 -757579012
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %43 = select i1 %cmp.reload, i32 -334019125, i32 1967311323
  store i32 %43, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %44 = load i32, i32* @x.1
  %45 = load i32, i32* @y.2
  %46 = add i32 %44, -2146700587
  %47 = sub i32 %46, 1
  %48 = sub i32 %47, -2146700587
  %49 = sub i32 %44, 1
  %50 = mul i32 %44, %48
  %51 = urem i32 %50, 2
  %52 = icmp eq i32 %51, 0
  %53 = icmp slt i32 %45, 10
  %54 = xor i1 %52, true
  %55 = xor i1 %53, true
  %56 = xor i1 false, true
  %57 = and i1 %54, false
  %58 = and i1 %52, %56
  %59 = and i1 %55, false
  %60 = and i1 %53, %56
  %61 = or i1 %57, %58
  %62 = or i1 %59, %60
  %63 = xor i1 %61, %62
  %64 = or i1 %54, %55
  %65 = xor i1 %64, true
  %66 = or i1 false, %56
  %67 = and i1 %65, %66
  %68 = or i1 %63, %67
  %69 = or i1 %52, %53
  %70 = select i1 %68, i32 1135678954, i32 -42051308
  store i32 %70, i32* %switchVar
  br label %loopEnd

originalBB8:                                      ; preds = %loopEntry
  %retval.reload21 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload21, align 4, !dbg !54
  %71 = load i32, i32* @x.1
  %72 = load i32, i32* @y.2
  %73 = sub i32 %71, 2010957617
  %74 = sub i32 %73, 1
  %75 = add i32 %74, 2010957617
  %76 = sub i32 %71, 1
  %77 = mul i32 %71, %75
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %72, 10
  %81 = xor i1 %79, true
  %82 = xor i1 %80, true
  %83 = xor i1 true, true
  %84 = and i1 %81, true
  %85 = and i1 %79, %83
  %86 = and i1 %82, true
  %87 = and i1 %80, %83
  %88 = or i1 %84, %85
  %89 = or i1 %86, %87
  %90 = xor i1 %88, %89
  %91 = or i1 %81, %82
  %92 = xor i1 %91, true
  %93 = or i1 true, %83
  %94 = and i1 %92, %93
  %95 = or i1 %90, %94
  %96 = or i1 %79, %80
  %97 = select i1 %95, i32 -28121147, i32 -42051308
  store i32 %97, i32* %switchVar
  br label %loopEnd

originalBBpart210:                                ; preds = %loopEntry
  store i32 -1847733007, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %odd_digit_count, metadata !56, metadata !DIExpression()), !dbg !57
  %odd_digit_count.reload28 = load volatile i32*, i32** %odd_digit_count.reg2mem
  store i32 0, i32* %odd_digit_count.reload28, align 4, !dbg !57
  call void @llvm.dbg.declare(metadata i32* %i, metadata !58, metadata !DIExpression()), !dbg !60
  %i.reload32 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload32, align 4, !dbg !60
  store i32 -532948944, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload31 = load volatile i32*, i32** %i.reg2mem
  %98 = load i32, i32* %i.reload31, align 4, !dbg !61
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %99 = load i32, i32* %argc.addr.reload, align 4, !dbg !63
  %cmp1 = icmp slt i32 %98, %99, !dbg !64
  %100 = select i1 %cmp1, i32 -693586654, i32 -1027148626
  store i32 %100, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !65, metadata !DIExpression()), !dbg !67
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %101 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !68
  %i.reload30 = load volatile i32*, i32** %i.reg2mem
  %102 = load i32, i32* %i.reload30, align 4, !dbg !69
  %idxprom = sext i32 %102 to i64, !dbg !68
  %arrayidx = getelementptr inbounds i8*, i8** %101, i64 %idxprom, !dbg !68
  %103 = load i8*, i8** %arrayidx, align 8, !dbg !68
  %call = call i32 @atoi(i8* %103), !dbg !70
  %value.reload33 = load volatile i32*, i32** %value.reg2mem
  store i32 %call, i32* %value.reload33, align 4, !dbg !67
  call void @llvm.dbg.declare(metadata i32* %digits, metadata !71, metadata !DIExpression()), !dbg !72
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %104 = load i32, i32* %value.reload, align 4, !dbg !73
  %call2 = call i32 @digit_count(i32 %104), !dbg !74
  %digits.reload34 = load volatile i32*, i32** %digits.reg2mem
  store i32 %call2, i32* %digits.reload34, align 4, !dbg !72
  %digits.reload = load volatile i32*, i32** %digits.reg2mem
  %105 = load i32, i32* %digits.reload, align 4, !dbg !75
  %rem = srem i32 %105, 2, !dbg !77
  %cmp3 = icmp eq i32 %rem, 1, !dbg !78
  %106 = select i1 %cmp3, i32 -1647792683, i32 666558837
  store i32 %106, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %odd_digit_count.reload27 = load volatile i32*, i32** %odd_digit_count.reg2mem
  %107 = load i32, i32* %odd_digit_count.reload27, align 4, !dbg !79
  %108 = sub i32 %107, -223389217
  %109 = add i32 %108, 1
  %110 = add i32 %109, -223389217
  %inc = add nsw i32 %107, 1, !dbg !79
  %odd_digit_count.reload26 = load volatile i32*, i32** %odd_digit_count.reg2mem
  store i32 %110, i32* %odd_digit_count.reload26, align 4, !dbg !79
  store i32 666558837, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  %111 = load i32, i32* @x.1
  %112 = load i32, i32* @y.2
  %113 = add i32 %111, 1124537025
  %114 = sub i32 %113, 1
  %115 = sub i32 %114, 1124537025
  %116 = sub i32 %111, 1
  %117 = mul i32 %111, %115
  %118 = urem i32 %117, 2
  %119 = icmp eq i32 %118, 0
  %120 = icmp slt i32 %112, 10
  %121 = and i1 %119, %120
  %122 = xor i1 %119, %120
  %123 = or i1 %121, %122
  %124 = or i1 %119, %120
  %125 = select i1 %123, i32 594772993, i32 981484608
  store i32 %125, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  %126 = load i32, i32* @x.1
  %127 = load i32, i32* @y.2
  %128 = sub i32 %126, -423032033
  %129 = sub i32 %128, 1
  %130 = add i32 %129, -423032033
  %131 = sub i32 %126, 1
  %132 = mul i32 %126, %130
  %133 = urem i32 %132, 2
  %134 = icmp eq i32 %133, 0
  %135 = icmp slt i32 %127, 10
  %136 = and i1 %134, %135
  %137 = xor i1 %134, %135
  %138 = or i1 %136, %137
  %139 = or i1 %134, %135
  %140 = select i1 %138, i32 -1607252274, i32 981484608
  store i32 %140, i32* %switchVar
  br label %loopEnd

originalBBpart214:                                ; preds = %loopEntry
  store i32 -1366770280, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload29 = load volatile i32*, i32** %i.reg2mem
  %141 = load i32, i32* %i.reload29, align 4, !dbg !81
  %142 = add i32 %141, 1207551440
  %143 = add i32 %142, 1
  %144 = sub i32 %143, 1207551440
  %inc6 = add nsw i32 %141, 1, !dbg !81
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %144, i32* %i.reload, align 4, !dbg !81
  store i32 -532948944, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %odd_digit_count.reload = load volatile i32*, i32** %odd_digit_count.reg2mem
  %145 = load i32, i32* %odd_digit_count.reload, align 4, !dbg !82
  store i32 %145, i32* @result, align 4, !dbg !83
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !84
  %retval.reload20 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload20, align 4, !dbg !85
  store i32 -1847733007, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload19 = load volatile i32*, i32** %retval.reg2mem
  %146 = load i32, i32* %retval.reload19, align 4, !dbg !86
  ret i32 %146, !dbg !86

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %odd_digit_countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  %digitsalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !87, metadata !DIExpression()), !dbg !48
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !93, metadata !DIExpression()), !dbg !50
  %147 = load i32, i32* %argc.addralteredBB, align 4, !dbg !51
  %cmpalteredBB = icmp sle i32 %147, 1, !dbg !53
  store i32 -219878324, i32* %switchVar
  br label %loopEnd

originalBB8alteredBB:                             ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload, align 4, !dbg !54
  store i32 1135678954, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  store i32 594772993, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB12alteredBB, %originalBB8alteredBB, %originalBBalteredBB, %for.end, %for.inc, %originalBBpart214, %originalBB12, %if.end5, %if.then4, %for.body, %for.cond, %if.end, %originalBBpart210, %originalBB8, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/odd_digit_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/odd_digit_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "digit_count", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 23, type: !7)
!16 = !DILocation(line: 23, column: 21, scope: !12)
!17 = !DILocation(line: 24, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 24, column: 9)
!19 = !DILocation(line: 24, column: 11, scope: !18)
!20 = !DILocation(line: 25, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 24, column: 17)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 11, scope: !23)
!25 = !DILocation(line: 28, column: 14, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 16)
!27 = !DILocation(line: 28, column: 13, scope: !26)
!28 = !DILocation(line: 28, column: 11, scope: !26)
!29 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 30, type: !7)
!30 = !DILocation(line: 30, column: 9, scope: !12)
!31 = !DILocation(line: 31, column: 12, scope: !12)
!32 = !DILocation(line: 31, column: 14, scope: !12)
!33 = !DILocation(line: 32, column: 13, scope: !34)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 19)
!35 = !DILocation(line: 32, column: 15, scope: !34)
!36 = !DILocation(line: 32, column: 11, scope: !34)
!37 = !DILocation(line: 33, column: 14, scope: !34)
!38 = !DILocation(line: 35, column: 12, scope: !12)
!39 = !DILocation(line: 35, column: 5, scope: !12)
!40 = !DILocation(line: 36, column: 1, scope: !12)
!41 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 38, type: !42, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!42 = !DISubroutineType(types: !43)
!43 = !{!7, !7, !44}
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!46 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!47 = !DILocalVariable(name: "argc", arg: 1, scope: !41, file: !6, line: 38, type: !7)
!48 = !DILocation(line: 38, column: 14, scope: !41)
!49 = !DILocalVariable(name: "argv", arg: 2, scope: !41, file: !6, line: 38, type: !44)
!50 = !DILocation(line: 38, column: 26, scope: !41)
!51 = !DILocation(line: 39, column: 9, scope: !52)
!52 = distinct !DILexicalBlock(scope: !41, file: !6, line: 39, column: 9)
!53 = !DILocation(line: 39, column: 14, scope: !52)
!54 = !DILocation(line: 40, column: 9, scope: !55)
!55 = distinct !DILexicalBlock(scope: !52, file: !6, line: 39, column: 20)
!56 = !DILocalVariable(name: "odd_digit_count", scope: !41, file: !6, line: 43, type: !7)
!57 = !DILocation(line: 43, column: 9, scope: !41)
!58 = !DILocalVariable(name: "i", scope: !59, file: !6, line: 45, type: !7)
!59 = distinct !DILexicalBlock(scope: !41, file: !6, line: 45, column: 5)
!60 = !DILocation(line: 45, column: 14, scope: !59)
!61 = !DILocation(line: 45, column: 21, scope: !62)
!62 = distinct !DILexicalBlock(scope: !59, file: !6, line: 45, column: 5)
!63 = !DILocation(line: 45, column: 25, scope: !62)
!64 = !DILocation(line: 45, column: 23, scope: !62)
!65 = !DILocalVariable(name: "value", scope: !66, file: !6, line: 46, type: !7)
!66 = distinct !DILexicalBlock(scope: !62, file: !6, line: 45, column: 36)
!67 = !DILocation(line: 46, column: 13, scope: !66)
!68 = !DILocation(line: 46, column: 26, scope: !66)
!69 = !DILocation(line: 46, column: 31, scope: !66)
!70 = !DILocation(line: 46, column: 21, scope: !66)
!71 = !DILocalVariable(name: "digits", scope: !66, file: !6, line: 47, type: !7)
!72 = !DILocation(line: 47, column: 13, scope: !66)
!73 = !DILocation(line: 47, column: 34, scope: !66)
!74 = !DILocation(line: 47, column: 22, scope: !66)
!75 = !DILocation(line: 48, column: 13, scope: !76)
!76 = distinct !DILexicalBlock(scope: !66, file: !6, line: 48, column: 13)
!77 = !DILocation(line: 48, column: 20, scope: !76)
!78 = !DILocation(line: 48, column: 24, scope: !76)
!79 = !DILocation(line: 49, column: 28, scope: !80)
!80 = distinct !DILexicalBlock(scope: !76, file: !6, line: 48, column: 30)
!81 = !DILocation(line: 45, column: 31, scope: !62)
!82 = !DILocation(line: 53, column: 14, scope: !41)
!83 = !DILocation(line: 53, column: 12, scope: !41)
!84 = !DILocation(line: 55, column: 5, scope: !41)
!85 = !DILocation(line: 57, column: 5, scope: !41)
!86 = !DILocation(line: 58, column: 1, scope: !41)
!87 = !DILocalVariable(name: "argc", arg: 1, scope: !88, file: !6, line: 38, type: !7)
!88 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 38, type: !42, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !89, retainedNodes: !4)
!89 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !90, splitDebugInlining: false, nameTableKind: None)
!90 = !{!91}
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(name: "result", scope: !89, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!93 = !DILocalVariable(name: "argv", arg: 2, scope: !88, file: !6, line: 38, type: !44)

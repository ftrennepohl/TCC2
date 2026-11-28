; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique_digits.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique_digits.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @has_unique_digits(i32 %n) #0 !dbg !12 {
entry:
  %cmp2.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %digit.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %seen.reg2mem = alloca [10 x i32]*
  %n.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem26 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = add i32 %0, 658225964
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, 658225964
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem26
  %switchVar = alloca i32
  store i32 1340077921, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar25 = load i32, i32* %switchVar
  switch i32 %switchVar25, label %switchDefault [
    i32 1340077921, label %first
    i32 1476576017, label %originalBB
    i32 -1822491454, label %originalBBpart2
    i32 -1599688527, label %if.then
    i32 1451901209, label %originalBB9
    i32 -206369331, label %originalBBpart215
    i32 -1601505836, label %if.end
    i32 206579229, label %for.cond
    i32 -1958566596, label %for.body
    i32 -1272912224, label %for.inc
    i32 1457036503, label %for.end
    i32 676496186, label %while.cond
    i32 -1267987657, label %originalBB17
    i32 -1958235220, label %originalBBpart219
    i32 -1350852793, label %while.body
    i32 954269233, label %if.then5
    i32 -280793573, label %originalBB21
    i32 -1899463608, label %originalBBpart223
    i32 -2105097284, label %if.end6
    i32 1637879369, label %while.end
    i32 -1931712565, label %return
    i32 458116804, label %originalBBalteredBB
    i32 2138433831, label %originalBB9alteredBB
    i32 -975233525, label %originalBB17alteredBB
    i32 877239610, label %originalBB21alteredBB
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
  %14 = select i1 %12, i32 1476576017, i32 458116804
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %n.addr = alloca i32, align 4
  store i32* %n.addr, i32** %n.addr.reg2mem
  %seen = alloca [10 x i32], align 16
  store [10 x i32]* %seen, [10 x i32]** %seen.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %digit = alloca i32, align 4
  store i32* %digit, i32** %digit.reg2mem
  %n.addr.reload40 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %n, i32* %n.addr.reload40, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %n.addr.reload39 = load volatile i32*, i32** %n.addr.reg2mem
  %15 = load i32, i32* %n.addr.reload39, align 4, !dbg !17
  %cmp = icmp slt i32 %15, 0, !dbg !19
  store i1 %cmp, i1* %cmp.reg2mem
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = add i32 %16, -486788475
  %19 = sub i32 %18, 1
  %20 = sub i32 %19, -486788475
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = xor i1 %24, true
  %27 = xor i1 %25, true
  %28 = xor i1 true, true
  %29 = and i1 %26, true
  %30 = and i1 %24, %28
  %31 = and i1 %27, true
  %32 = and i1 %25, %28
  %33 = or i1 %29, %30
  %34 = or i1 %31, %32
  %35 = xor i1 %33, %34
  %36 = or i1 %26, %27
  %37 = xor i1 %36, true
  %38 = or i1 true, %28
  %39 = and i1 %37, %38
  %40 = or i1 %35, %39
  %41 = or i1 %24, %25
  %42 = select i1 %40, i32 -1822491454, i32 458116804
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %43 = select i1 %cmp.reload, i32 -1599688527, i32 -1601505836
  store i32 %43, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = sub i32 %44, -2091260739
  %47 = sub i32 %46, 1
  %48 = add i32 %47, -2091260739
  %49 = sub i32 %44, 1
  %50 = mul i32 %44, %48
  %51 = urem i32 %50, 2
  %52 = icmp eq i32 %51, 0
  %53 = icmp slt i32 %45, 10
  %54 = xor i1 %52, true
  %55 = xor i1 %53, true
  %56 = xor i1 true, true
  %57 = and i1 %54, true
  %58 = and i1 %52, %56
  %59 = and i1 %55, true
  %60 = and i1 %53, %56
  %61 = or i1 %57, %58
  %62 = or i1 %59, %60
  %63 = xor i1 %61, %62
  %64 = or i1 %54, %55
  %65 = xor i1 %64, true
  %66 = or i1 true, %56
  %67 = and i1 %65, %66
  %68 = or i1 %63, %67
  %69 = or i1 %52, %53
  %70 = select i1 %68, i32 1451901209, i32 2138433831
  store i32 %70, i32* %switchVar
  br label %loopEnd

originalBB9:                                      ; preds = %loopEntry
  %n.addr.reload38 = load volatile i32*, i32** %n.addr.reg2mem
  %71 = load i32, i32* %n.addr.reload38, align 4, !dbg !20
  %72 = sub i32 0, %71
  %73 = add i32 0, %72
  %sub = sub nsw i32 0, %71, !dbg !22
  %n.addr.reload37 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %73, i32* %n.addr.reload37, align 4, !dbg !23
  %74 = load i32, i32* @x
  %75 = load i32, i32* @y
  %76 = sub i32 %74, -1585235388
  %77 = sub i32 %76, 1
  %78 = add i32 %77, -1585235388
  %79 = sub i32 %74, 1
  %80 = mul i32 %74, %78
  %81 = urem i32 %80, 2
  %82 = icmp eq i32 %81, 0
  %83 = icmp slt i32 %75, 10
  %84 = and i1 %82, %83
  %85 = xor i1 %82, %83
  %86 = or i1 %84, %85
  %87 = or i1 %82, %83
  %88 = select i1 %86, i32 -206369331, i32 2138433831
  store i32 %88, i32* %switchVar
  br label %loopEnd

originalBBpart215:                                ; preds = %loopEntry
  store i32 -1601505836, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata [10 x i32]* %seen, metadata !24, metadata !DIExpression()), !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  %i.reload46 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload46, align 4, !dbg !31
  store i32 206579229, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload45 = load volatile i32*, i32** %i.reg2mem
  %89 = load i32, i32* %i.reload45, align 4, !dbg !32
  %cmp1 = icmp slt i32 %89, 10, !dbg !34
  %90 = select i1 %cmp1, i32 -1958566596, i32 1457036503
  store i32 %90, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %i.reload44 = load volatile i32*, i32** %i.reg2mem
  %91 = load i32, i32* %i.reload44, align 4, !dbg !35
  %idxprom = sext i32 %91 to i64, !dbg !37
  %seen.reload42 = load volatile [10 x i32]*, [10 x i32]** %seen.reg2mem
  %arrayidx = getelementptr inbounds [10 x i32], [10 x i32]* %seen.reload42, i64 0, i64 %idxprom, !dbg !37
  store i32 0, i32* %arrayidx, align 4, !dbg !38
  store i32 -1272912224, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload43 = load volatile i32*, i32** %i.reg2mem
  %92 = load i32, i32* %i.reload43, align 4, !dbg !39
  %93 = sub i32 0, %92
  %94 = sub i32 0, 1
  %95 = add i32 %93, %94
  %96 = sub i32 0, %95
  %inc = add nsw i32 %92, 1, !dbg !39
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %96, i32* %i.reload, align 4, !dbg !39
  store i32 206579229, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 676496186, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %97 = load i32, i32* @x
  %98 = load i32, i32* @y
  %99 = sub i32 %97, 496533619
  %100 = sub i32 %99, 1
  %101 = add i32 %100, 496533619
  %102 = sub i32 %97, 1
  %103 = mul i32 %97, %101
  %104 = urem i32 %103, 2
  %105 = icmp eq i32 %104, 0
  %106 = icmp slt i32 %98, 10
  %107 = xor i1 %105, true
  %108 = xor i1 %106, true
  %109 = xor i1 true, true
  %110 = and i1 %107, true
  %111 = and i1 %105, %109
  %112 = and i1 %108, true
  %113 = and i1 %106, %109
  %114 = or i1 %110, %111
  %115 = or i1 %112, %113
  %116 = xor i1 %114, %115
  %117 = or i1 %107, %108
  %118 = xor i1 %117, true
  %119 = or i1 true, %109
  %120 = and i1 %118, %119
  %121 = or i1 %116, %120
  %122 = or i1 %105, %106
  %123 = select i1 %121, i32 -1267987657, i32 -975233525
  store i32 %123, i32* %switchVar
  br label %loopEnd

originalBB17:                                     ; preds = %loopEntry
  %n.addr.reload36 = load volatile i32*, i32** %n.addr.reg2mem
  %124 = load i32, i32* %n.addr.reload36, align 4, !dbg !40
  %cmp2 = icmp sgt i32 %124, 0, !dbg !41
  store i1 %cmp2, i1* %cmp2.reg2mem
  %125 = load i32, i32* @x
  %126 = load i32, i32* @y
  %127 = add i32 %125, 1185071331
  %128 = sub i32 %127, 1
  %129 = sub i32 %128, 1185071331
  %130 = sub i32 %125, 1
  %131 = mul i32 %125, %129
  %132 = urem i32 %131, 2
  %133 = icmp eq i32 %132, 0
  %134 = icmp slt i32 %126, 10
  %135 = xor i1 %133, true
  %136 = xor i1 %134, true
  %137 = xor i1 false, true
  %138 = and i1 %135, false
  %139 = and i1 %133, %137
  %140 = and i1 %136, false
  %141 = and i1 %134, %137
  %142 = or i1 %138, %139
  %143 = or i1 %140, %141
  %144 = xor i1 %142, %143
  %145 = or i1 %135, %136
  %146 = xor i1 %145, true
  %147 = or i1 false, %137
  %148 = and i1 %146, %147
  %149 = or i1 %144, %148
  %150 = or i1 %133, %134
  %151 = select i1 %149, i32 -1958235220, i32 -975233525
  store i32 %151, i32* %switchVar
  br label %loopEnd

originalBBpart219:                                ; preds = %loopEntry
  %cmp2.reload = load volatile i1, i1* %cmp2.reg2mem
  %152 = select i1 %cmp2.reload, i32 -1350852793, i32 1637879369
  store i32 %152, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !42, metadata !DIExpression()), !dbg !44
  %n.addr.reload35 = load volatile i32*, i32** %n.addr.reg2mem
  %153 = load i32, i32* %n.addr.reload35, align 4, !dbg !45
  %rem = srem i32 %153, 10, !dbg !46
  %digit.reload48 = load volatile i32*, i32** %digit.reg2mem
  store i32 %rem, i32* %digit.reload48, align 4, !dbg !44
  %digit.reload47 = load volatile i32*, i32** %digit.reg2mem
  %154 = load i32, i32* %digit.reload47, align 4, !dbg !47
  %idxprom3 = sext i32 %154 to i64, !dbg !49
  %seen.reload41 = load volatile [10 x i32]*, [10 x i32]** %seen.reg2mem
  %arrayidx4 = getelementptr inbounds [10 x i32], [10 x i32]* %seen.reload41, i64 0, i64 %idxprom3, !dbg !49
  %155 = load i32, i32* %arrayidx4, align 4, !dbg !49
  %tobool = icmp ne i32 %155, 0, !dbg !49
  %156 = select i1 %tobool, i32 954269233, i32 -2105097284
  store i32 %156, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %157 = load i32, i32* @x
  %158 = load i32, i32* @y
  %159 = add i32 %157, 1147765387
  %160 = sub i32 %159, 1
  %161 = sub i32 %160, 1147765387
  %162 = sub i32 %157, 1
  %163 = mul i32 %157, %161
  %164 = urem i32 %163, 2
  %165 = icmp eq i32 %164, 0
  %166 = icmp slt i32 %158, 10
  %167 = and i1 %165, %166
  %168 = xor i1 %165, %166
  %169 = or i1 %167, %168
  %170 = or i1 %165, %166
  %171 = select i1 %169, i32 -280793573, i32 877239610
  store i32 %171, i32* %switchVar
  br label %loopEnd

originalBB21:                                     ; preds = %loopEntry
  %retval.reload30 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload30, align 4, !dbg !50
  %172 = load i32, i32* @x
  %173 = load i32, i32* @y
  %174 = add i32 %172, -1135861055
  %175 = sub i32 %174, 1
  %176 = sub i32 %175, -1135861055
  %177 = sub i32 %172, 1
  %178 = mul i32 %172, %176
  %179 = urem i32 %178, 2
  %180 = icmp eq i32 %179, 0
  %181 = icmp slt i32 %173, 10
  %182 = xor i1 %180, true
  %183 = xor i1 %181, true
  %184 = xor i1 true, true
  %185 = and i1 %182, true
  %186 = and i1 %180, %184
  %187 = and i1 %183, true
  %188 = and i1 %181, %184
  %189 = or i1 %185, %186
  %190 = or i1 %187, %188
  %191 = xor i1 %189, %190
  %192 = or i1 %182, %183
  %193 = xor i1 %192, true
  %194 = or i1 true, %184
  %195 = and i1 %193, %194
  %196 = or i1 %191, %195
  %197 = or i1 %180, %181
  %198 = select i1 %196, i32 -1899463608, i32 877239610
  store i32 %198, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  store i32 -1931712565, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  %digit.reload = load volatile i32*, i32** %digit.reg2mem
  %199 = load i32, i32* %digit.reload, align 4, !dbg !52
  %idxprom7 = sext i32 %199 to i64, !dbg !53
  %seen.reload = load volatile [10 x i32]*, [10 x i32]** %seen.reg2mem
  %arrayidx8 = getelementptr inbounds [10 x i32], [10 x i32]* %seen.reload, i64 0, i64 %idxprom7, !dbg !53
  store i32 1, i32* %arrayidx8, align 4, !dbg !54
  %n.addr.reload34 = load volatile i32*, i32** %n.addr.reg2mem
  %200 = load i32, i32* %n.addr.reload34, align 4, !dbg !55
  %div = sdiv i32 %200, 10, !dbg !55
  %n.addr.reload33 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %div, i32* %n.addr.reload33, align 4, !dbg !55
  store i32 676496186, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %retval.reload29 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload29, align 4, !dbg !56
  store i32 -1931712565, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload28 = load volatile i32*, i32** %retval.reg2mem
  %201 = load i32, i32* %retval.reload28, align 4, !dbg !57
  ret i32 %201, !dbg !57

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %n.addralteredBB = alloca i32, align 4
  %seenalteredBB = alloca [10 x i32], align 16
  %ialteredBB = alloca i32, align 4
  %digitalteredBB = alloca i32, align 4
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !58, metadata !DIExpression()), !dbg !16
  %202 = load i32, i32* %n.addralteredBB, align 4, !dbg !17
  %cmpalteredBB = icmp slt i32 %202, 0, !dbg !19
  store i32 1476576017, i32* %switchVar
  br label %loopEnd

originalBB9alteredBB:                             ; preds = %loopEntry
  %n.addr.reload32 = load volatile i32*, i32** %n.addr.reg2mem
  %203 = load i32, i32* %n.addr.reload32, align 4, !dbg !20
  %204 = add i32 0, 184922405
  %205 = sub i32 %204, %203
  %206 = sub i32 %205, 184922405
  %_ = sub i32 0, %203
  %gen = mul i32 %206, %203
  %_10 = shl i32 0, %203
  %_11 = shl i32 0, %203
  %207 = add i32 0, 540710162
  %208 = sub i32 %207, 0
  %209 = sub i32 %208, 540710162
  %_12 = sub i32 0, 0
  %210 = add i32 %209, 268751447
  %211 = add i32 %210, %203
  %212 = sub i32 %211, 268751447
  %gen13 = add i32 %209, %203
  %213 = add i32 0, -1846771523
  %214 = sub i32 %213, %203
  %215 = sub i32 %214, -1846771523
  %subalteredBB = sub nsw i32 0, %203, !dbg !22
  %n.addr.reload31 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %215, i32* %n.addr.reload31, align 4, !dbg !23
  store i32 1451901209, i32* %switchVar
  br label %loopEnd

originalBB17alteredBB:                            ; preds = %loopEntry
  %n.addr.reload = load volatile i32*, i32** %n.addr.reg2mem
  %216 = load i32, i32* %n.addr.reload, align 4, !dbg !40
  %cmp2alteredBB = icmp sgt i32 %216, 0, !dbg !41
  store i32 -1267987657, i32* %switchVar
  br label %loopEnd

originalBB21alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload, align 4, !dbg !50
  store i32 -280793573, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB21alteredBB, %originalBB17alteredBB, %originalBB9alteredBB, %originalBBalteredBB, %while.end, %if.end6, %originalBBpart223, %originalBB21, %if.then5, %while.body, %originalBBpart219, %originalBB17, %while.cond, %for.end, %for.inc, %for.body, %for.cond, %if.end, %originalBBpart215, %originalBB9, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !64 {
entry:
  %tobool.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !70, metadata !DIExpression()), !dbg !71
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !72, metadata !DIExpression()), !dbg !73
  %0 = load i32, i32* %argc.addr, align 4, !dbg !74
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1479319898, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar11 = load i32, i32* %switchVar
  switch i32 %switchVar11, label %switchDefault [
    i32 -1479319898, label %first
    i32 1752696622, label %if.then
    i32 1352898594, label %if.end
    i32 -2088275670, label %originalBB
    i32 1183201795, label %originalBBpart2
    i32 915618324, label %for.cond
    i32 418980867, label %for.body
    i32 319166908, label %originalBB7
    i32 80081523, label %originalBBpart29
    i32 2047824999, label %if.then3
    i32 642632356, label %if.end4
    i32 659820367, label %for.inc
    i32 -664561285, label %for.end
    i32 -872682825, label %return
    i32 999251899, label %originalBBalteredBB
    i32 2021909696, label %originalBB7alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !76
  %1 = select i1 %cmp, i32 1752696622, i32 1352898594
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !77
  store i32 -872682825, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !79, metadata !DIExpression()), !dbg !80
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
  %4 = sub i32 0, 1
  %5 = add i32 %2, %4
  %6 = sub i32 %2, 1
  %7 = mul i32 %2, %5
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %3, 10
  %11 = xor i1 %9, true
  %12 = xor i1 %10, true
  %13 = xor i1 true, true
  %14 = and i1 %11, true
  %15 = and i1 %9, %13
  %16 = and i1 %12, true
  %17 = and i1 %10, %13
  %18 = or i1 %14, %15
  %19 = or i1 %16, %17
  %20 = xor i1 %18, %19
  %21 = or i1 %11, %12
  %22 = xor i1 %21, true
  %23 = or i1 true, %13
  %24 = and i1 %22, %23
  %25 = or i1 %20, %24
  %26 = or i1 %9, %10
  %27 = select i1 %25, i32 -2088275670, i32 999251899
  store i32 %27, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %count, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata i32* %i, metadata !81, metadata !DIExpression()), !dbg !83
  store i32 1, i32* %i, align 4, !dbg !83
  %28 = load i32, i32* @x.1
  %29 = load i32, i32* @y.2
  %30 = sub i32 %28, -1822898688
  %31 = sub i32 %30, 1
  %32 = add i32 %31, -1822898688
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
  %54 = select i1 %52, i32 1183201795, i32 999251899
  store i32 %54, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 915618324, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %55 = load i32, i32* %i, align 4, !dbg !84
  %56 = load i32, i32* %argc.addr, align 4, !dbg !86
  %cmp1 = icmp slt i32 %55, %56, !dbg !87
  %57 = select i1 %cmp1, i32 418980867, i32 -664561285
  store i32 %57, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !88, metadata !DIExpression()), !dbg !90
  %58 = load i32, i32* @x.1
  %59 = load i32, i32* @y.2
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
  %83 = select i1 %81, i32 319166908, i32 2021909696
  store i32 %83, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %84 = load i8**, i8*** %argv.addr, align 8, !dbg !91
  %85 = load i32, i32* %i, align 4, !dbg !92
  %idxprom = sext i32 %85 to i64, !dbg !91
  %arrayidx = getelementptr inbounds i8*, i8** %84, i64 %idxprom, !dbg !91
  %86 = load i8*, i8** %arrayidx, align 8, !dbg !91
  %call = call i32 @atoi(i8* %86), !dbg !93
  store i32 %call, i32* %value, align 4, !dbg !90
  %87 = load i32, i32* %value, align 4, !dbg !94
  %call2 = call i32 @has_unique_digits(i32 %87), !dbg !96
  %tobool = icmp ne i32 %call2, 0, !dbg !96
  store i1 %tobool, i1* %tobool.reg2mem
  %88 = load i32, i32* @x.1
  %89 = load i32, i32* @y.2
  %90 = add i32 %88, 2055479749
  %91 = sub i32 %90, 1
  %92 = sub i32 %91, 2055479749
  %93 = sub i32 %88, 1
  %94 = mul i32 %88, %92
  %95 = urem i32 %94, 2
  %96 = icmp eq i32 %95, 0
  %97 = icmp slt i32 %89, 10
  %98 = xor i1 %96, true
  %99 = xor i1 %97, true
  %100 = xor i1 false, true
  %101 = and i1 %98, false
  %102 = and i1 %96, %100
  %103 = and i1 %99, false
  %104 = and i1 %97, %100
  %105 = or i1 %101, %102
  %106 = or i1 %103, %104
  %107 = xor i1 %105, %106
  %108 = or i1 %98, %99
  %109 = xor i1 %108, true
  %110 = or i1 false, %100
  %111 = and i1 %109, %110
  %112 = or i1 %107, %111
  %113 = or i1 %96, %97
  %114 = select i1 %112, i32 80081523, i32 2021909696
  store i32 %114, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %115 = select i1 %tobool.reload, i32 2047824999, i32 642632356
  store i32 %115, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %116 = load i32, i32* %count, align 4, !dbg !97
  %117 = add i32 %116, -1027329082
  %118 = add i32 %117, 1
  %119 = sub i32 %118, -1027329082
  %inc = add nsw i32 %116, 1, !dbg !97
  store i32 %119, i32* %count, align 4, !dbg !97
  store i32 642632356, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 659820367, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %120 = load i32, i32* %i, align 4, !dbg !99
  %121 = add i32 %120, -271726224
  %122 = add i32 %121, 1
  %123 = sub i32 %122, -271726224
  %inc5 = add nsw i32 %120, 1, !dbg !99
  store i32 %123, i32* %i, align 4, !dbg !99
  store i32 915618324, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %124 = load i32, i32* %count, align 4, !dbg !100
  store i32 %124, i32* @result, align 4, !dbg !101
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !102
  store i32 0, i32* %retval, align 4, !dbg !103
  store i32 -872682825, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %125 = load i32, i32* %retval, align 4, !dbg !104
  ret i32 %125, !dbg !104

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %count, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata !4, metadata !105, metadata !DIExpression()), !dbg !83
  store i32 1, i32* %i, align 4, !dbg !83
  store i32 -2088275670, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %126 = load i8**, i8*** %argv.addr, align 8, !dbg !91
  %127 = load i32, i32* %i, align 4, !dbg !92
  %idxpromalteredBB = sext i32 %127 to i64, !dbg !91
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %126, i64 %idxpromalteredBB, !dbg !91
  %128 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !91
  %callalteredBB = call i32 @atoi(i8* %128), !dbg !93
  store i32 %callalteredBB, i32* %value, align 4, !dbg !90
  %129 = load i32, i32* %value, align 4, !dbg !94
  %call2alteredBB = call i32 @has_unique_digits(i32 %129), !dbg !96
  %toboolalteredBB = icmp ne i32 %call2alteredBB, 0, !dbg !96
  store i32 319166908, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB7alteredBB, %originalBBalteredBB, %for.end, %for.inc, %if.end4, %if.then3, %originalBBpart29, %originalBB7, %for.body, %for.cond, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique_digits.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/unique_digits.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "has_unique_digits", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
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
!24 = !DILocalVariable(name: "seen", scope: !12, file: !6, line: 26, type: !25)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 320, elements: !26)
!26 = !{!27}
!27 = !DISubrange(count: 10)
!28 = !DILocation(line: 26, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 27, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 5)
!31 = !DILocation(line: 27, column: 14, scope: !30)
!32 = !DILocation(line: 27, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 27, column: 5)
!34 = !DILocation(line: 27, column: 23, scope: !33)
!35 = !DILocation(line: 28, column: 14, scope: !36)
!36 = distinct !DILexicalBlock(scope: !33, file: !6, line: 27, column: 34)
!37 = !DILocation(line: 28, column: 9, scope: !36)
!38 = !DILocation(line: 28, column: 17, scope: !36)
!39 = !DILocation(line: 27, column: 30, scope: !33)
!40 = !DILocation(line: 30, column: 12, scope: !12)
!41 = !DILocation(line: 30, column: 14, scope: !12)
!42 = !DILocalVariable(name: "digit", scope: !43, file: !6, line: 31, type: !7)
!43 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 19)
!44 = !DILocation(line: 31, column: 13, scope: !43)
!45 = !DILocation(line: 31, column: 21, scope: !43)
!46 = !DILocation(line: 31, column: 23, scope: !43)
!47 = !DILocation(line: 32, column: 18, scope: !48)
!48 = distinct !DILexicalBlock(scope: !43, file: !6, line: 32, column: 13)
!49 = !DILocation(line: 32, column: 13, scope: !48)
!50 = !DILocation(line: 33, column: 13, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !6, line: 32, column: 26)
!52 = !DILocation(line: 35, column: 14, scope: !43)
!53 = !DILocation(line: 35, column: 9, scope: !43)
!54 = !DILocation(line: 35, column: 21, scope: !43)
!55 = !DILocation(line: 36, column: 11, scope: !43)
!56 = !DILocation(line: 38, column: 5, scope: !12)
!57 = !DILocation(line: 39, column: 1, scope: !12)
!58 = !DILocalVariable(name: "n", arg: 1, scope: !59, file: !6, line: 22, type: !7)
!59 = distinct !DISubprogram(name: "has_unique_digits", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !60, retainedNodes: !4)
!60 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !61, splitDebugInlining: false, nameTableKind: None)
!61 = !{!62}
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "result", scope: !60, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!64 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !65, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!65 = !DISubroutineType(types: !66)
!66 = !{!7, !7, !67}
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64)
!68 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 64)
!69 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!70 = !DILocalVariable(name: "argc", arg: 1, scope: !64, file: !6, line: 41, type: !7)
!71 = !DILocation(line: 41, column: 14, scope: !64)
!72 = !DILocalVariable(name: "argv", arg: 2, scope: !64, file: !6, line: 41, type: !67)
!73 = !DILocation(line: 41, column: 26, scope: !64)
!74 = !DILocation(line: 42, column: 9, scope: !75)
!75 = distinct !DILexicalBlock(scope: !64, file: !6, line: 42, column: 9)
!76 = !DILocation(line: 42, column: 14, scope: !75)
!77 = !DILocation(line: 43, column: 9, scope: !78)
!78 = distinct !DILexicalBlock(scope: !75, file: !6, line: 42, column: 20)
!79 = !DILocalVariable(name: "count", scope: !64, file: !6, line: 46, type: !7)
!80 = !DILocation(line: 46, column: 9, scope: !64)
!81 = !DILocalVariable(name: "i", scope: !82, file: !6, line: 48, type: !7)
!82 = distinct !DILexicalBlock(scope: !64, file: !6, line: 48, column: 5)
!83 = !DILocation(line: 48, column: 14, scope: !82)
!84 = !DILocation(line: 48, column: 21, scope: !85)
!85 = distinct !DILexicalBlock(scope: !82, file: !6, line: 48, column: 5)
!86 = !DILocation(line: 48, column: 25, scope: !85)
!87 = !DILocation(line: 48, column: 23, scope: !85)
!88 = !DILocalVariable(name: "value", scope: !89, file: !6, line: 49, type: !7)
!89 = distinct !DILexicalBlock(scope: !85, file: !6, line: 48, column: 36)
!90 = !DILocation(line: 49, column: 13, scope: !89)
!91 = !DILocation(line: 49, column: 26, scope: !89)
!92 = !DILocation(line: 49, column: 31, scope: !89)
!93 = !DILocation(line: 49, column: 21, scope: !89)
!94 = !DILocation(line: 50, column: 31, scope: !95)
!95 = distinct !DILexicalBlock(scope: !89, file: !6, line: 50, column: 13)
!96 = !DILocation(line: 50, column: 13, scope: !95)
!97 = !DILocation(line: 51, column: 18, scope: !98)
!98 = distinct !DILexicalBlock(scope: !95, file: !6, line: 50, column: 39)
!99 = !DILocation(line: 48, column: 31, scope: !85)
!100 = !DILocation(line: 56, column: 14, scope: !64)
!101 = !DILocation(line: 56, column: 12, scope: !64)
!102 = !DILocation(line: 58, column: 5, scope: !64)
!103 = !DILocation(line: 60, column: 5, scope: !64)
!104 = !DILocation(line: 61, column: 1, scope: !64)
!105 = !DILocalVariable(name: "i", scope: !106, file: !6, line: 48, type: !7)
!106 = distinct !DILexicalBlock(scope: !107, file: !6, line: 48, column: 5)
!107 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !65, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !108, retainedNodes: !4)
!108 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !109, splitDebugInlining: false, nameTableKind: None)
!109 = !{!110}
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(name: "result", scope: !108, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)

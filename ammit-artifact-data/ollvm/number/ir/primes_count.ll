; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/primes_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/primes_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_prime(i32 %n) #0 !dbg !12 {
entry:
  %.reg2mem25 = alloca i32
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1194040405, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar24 = load i32, i32* %switchVar
  switch i32 %switchVar24, label %switchDefault [
    i32 1194040405, label %first
    i32 702036938, label %if.then
    i32 -2060343614, label %if.end
    i32 173606137, label %originalBB
    i32 2077899960, label %originalBBpart2
    i32 1080567691, label %if.then2
    i32 1149126847, label %if.end3
    i32 1446588574, label %if.then5
    i32 1608119969, label %if.end6
    i32 -1787851626, label %for.cond
    i32 -561489202, label %for.body
    i32 629541405, label %if.then10
    i32 -248885994, label %originalBB12
    i32 282550196, label %originalBBpart214
    i32 -25394629, label %if.end11
    i32 -1624971635, label %originalBB16
    i32 -169636150, label %originalBBpart218
    i32 214222438, label %for.inc
    i32 -787788283, label %for.end
    i32 -1322142127, label %return
    i32 -1258267881, label %originalBB20
    i32 1750271946, label %originalBBpart222
    i32 -1260076816, label %originalBBalteredBB
    i32 775545044, label %originalBB12alteredBB
    i32 -2041344214, label %originalBB16alteredBB
    i32 -559201603, label %originalBB20alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !19
  %1 = select i1 %cmp, i32 702036938, i32 -2060343614
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 -1322142127, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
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
  %27 = select i1 %25, i32 173606137, i32 -1260076816
  store i32 %27, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %28 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1 = icmp eq i32 %28, 2, !dbg !24
  store i1 %cmp1, i1* %cmp1.reg2mem
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = add i32 %29, 1681920812
  %32 = sub i32 %31, 1
  %33 = sub i32 %32, 1681920812
  %34 = sub i32 %29, 1
  %35 = mul i32 %29, %33
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %30, 10
  %39 = and i1 %37, %38
  %40 = xor i1 %37, %38
  %41 = or i1 %39, %40
  %42 = or i1 %37, %38
  %43 = select i1 %41, i32 2077899960, i32 -1260076816
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %44 = select i1 %cmp1.reload, i32 1080567691, i32 1149126847
  store i32 %44, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1322142127, i32* %switchVar
  br label %loopEnd

if.end3:                                          ; preds = %loopEntry
  %45 = load i32, i32* %n.addr, align 4, !dbg !27
  %rem = srem i32 %45, 2, !dbg !29
  %cmp4 = icmp eq i32 %rem, 0, !dbg !30
  %46 = select i1 %cmp4, i32 1446588574, i32 1608119969
  store i32 %46, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !31
  store i32 -1322142127, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !33, metadata !DIExpression()), !dbg !35
  store i32 3, i32* %i, align 4, !dbg !35
  store i32 -1787851626, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %47 = load i32, i32* %i, align 4, !dbg !36
  %48 = load i32, i32* %i, align 4, !dbg !38
  %mul = mul nsw i32 %47, %48, !dbg !39
  %49 = load i32, i32* %n.addr, align 4, !dbg !40
  %cmp7 = icmp sle i32 %mul, %49, !dbg !41
  %50 = select i1 %cmp7, i32 -561489202, i32 -787788283
  store i32 %50, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %51 = load i32, i32* %n.addr, align 4, !dbg !42
  %52 = load i32, i32* %i, align 4, !dbg !45
  %rem8 = srem i32 %51, %52, !dbg !46
  %cmp9 = icmp eq i32 %rem8, 0, !dbg !47
  %53 = select i1 %cmp9, i32 629541405, i32 -25394629
  store i32 %53, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  %54 = load i32, i32* @x
  %55 = load i32, i32* @y
  %56 = add i32 %54, 1596576951
  %57 = sub i32 %56, 1
  %58 = sub i32 %57, 1596576951
  %59 = sub i32 %54, 1
  %60 = mul i32 %54, %58
  %61 = urem i32 %60, 2
  %62 = icmp eq i32 %61, 0
  %63 = icmp slt i32 %55, 10
  %64 = xor i1 %62, true
  %65 = xor i1 %63, true
  %66 = xor i1 false, true
  %67 = and i1 %64, false
  %68 = and i1 %62, %66
  %69 = and i1 %65, false
  %70 = and i1 %63, %66
  %71 = or i1 %67, %68
  %72 = or i1 %69, %70
  %73 = xor i1 %71, %72
  %74 = or i1 %64, %65
  %75 = xor i1 %74, true
  %76 = or i1 false, %66
  %77 = and i1 %75, %76
  %78 = or i1 %73, %77
  %79 = or i1 %62, %63
  %80 = select i1 %78, i32 -248885994, i32 775545044
  store i32 %80, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !48
  %81 = load i32, i32* @x
  %82 = load i32, i32* @y
  %83 = sub i32 %81, 1288860092
  %84 = sub i32 %83, 1
  %85 = add i32 %84, 1288860092
  %86 = sub i32 %81, 1
  %87 = mul i32 %81, %85
  %88 = urem i32 %87, 2
  %89 = icmp eq i32 %88, 0
  %90 = icmp slt i32 %82, 10
  %91 = and i1 %89, %90
  %92 = xor i1 %89, %90
  %93 = or i1 %91, %92
  %94 = or i1 %89, %90
  %95 = select i1 %93, i32 282550196, i32 775545044
  store i32 %95, i32* %switchVar
  br label %loopEnd

originalBBpart214:                                ; preds = %loopEntry
  store i32 -1322142127, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  %96 = load i32, i32* @x
  %97 = load i32, i32* @y
  %98 = sub i32 0, 1
  %99 = add i32 %96, %98
  %100 = sub i32 %96, 1
  %101 = mul i32 %96, %99
  %102 = urem i32 %101, 2
  %103 = icmp eq i32 %102, 0
  %104 = icmp slt i32 %97, 10
  %105 = and i1 %103, %104
  %106 = xor i1 %103, %104
  %107 = or i1 %105, %106
  %108 = or i1 %103, %104
  %109 = select i1 %107, i32 -1624971635, i32 -2041344214
  store i32 %109, i32* %switchVar
  br label %loopEnd

originalBB16:                                     ; preds = %loopEntry
  %110 = load i32, i32* @x
  %111 = load i32, i32* @y
  %112 = sub i32 %110, 772218341
  %113 = sub i32 %112, 1
  %114 = add i32 %113, 772218341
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
  %136 = select i1 %134, i32 -169636150, i32 -2041344214
  store i32 %136, i32* %switchVar
  br label %loopEnd

originalBBpart218:                                ; preds = %loopEntry
  store i32 214222438, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %137 = load i32, i32* %i, align 4, !dbg !50
  %138 = sub i32 0, 2
  %139 = sub i32 %137, %138
  %add = add nsw i32 %137, 2, !dbg !50
  store i32 %139, i32* %i, align 4, !dbg !50
  store i32 -1787851626, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !51
  store i32 -1322142127, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %140 = load i32, i32* @x
  %141 = load i32, i32* @y
  %142 = add i32 %140, -1558215107
  %143 = sub i32 %142, 1
  %144 = sub i32 %143, -1558215107
  %145 = sub i32 %140, 1
  %146 = mul i32 %140, %144
  %147 = urem i32 %146, 2
  %148 = icmp eq i32 %147, 0
  %149 = icmp slt i32 %141, 10
  %150 = xor i1 %148, true
  %151 = xor i1 %149, true
  %152 = xor i1 false, true
  %153 = and i1 %150, false
  %154 = and i1 %148, %152
  %155 = and i1 %151, false
  %156 = and i1 %149, %152
  %157 = or i1 %153, %154
  %158 = or i1 %155, %156
  %159 = xor i1 %157, %158
  %160 = or i1 %150, %151
  %161 = xor i1 %160, true
  %162 = or i1 false, %152
  %163 = and i1 %161, %162
  %164 = or i1 %159, %163
  %165 = or i1 %148, %149
  %166 = select i1 %164, i32 -1258267881, i32 -559201603
  store i32 %166, i32* %switchVar
  br label %loopEnd

originalBB20:                                     ; preds = %loopEntry
  %167 = load i32, i32* %retval, align 4, !dbg !52
  store i32 %167, i32* %.reg2mem25
  %168 = load i32, i32* @x
  %169 = load i32, i32* @y
  %170 = sub i32 0, 1
  %171 = add i32 %168, %170
  %172 = sub i32 %168, 1
  %173 = mul i32 %168, %171
  %174 = urem i32 %173, 2
  %175 = icmp eq i32 %174, 0
  %176 = icmp slt i32 %169, 10
  %177 = and i1 %175, %176
  %178 = xor i1 %175, %176
  %179 = or i1 %177, %178
  %180 = or i1 %175, %176
  %181 = select i1 %179, i32 1750271946, i32 -559201603
  store i32 %181, i32* %switchVar
  br label %loopEnd

originalBBpart222:                                ; preds = %loopEntry
  %.reload26 = load volatile i32, i32* %.reg2mem25
  ret i32 %.reload26, !dbg !52

originalBBalteredBB:                              ; preds = %loopEntry
  %182 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1alteredBB = icmp eq i32 %182, 2, !dbg !24
  store i32 173606137, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !48
  store i32 -248885994, i32* %switchVar
  br label %loopEnd

originalBB16alteredBB:                            ; preds = %loopEntry
  store i32 -1624971635, i32* %switchVar
  br label %loopEnd

originalBB20alteredBB:                            ; preds = %loopEntry
  %183 = load i32, i32* %retval, align 4, !dbg !52
  store i32 -1258267881, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB20alteredBB, %originalBB16alteredBB, %originalBB12alteredBB, %originalBBalteredBB, %originalBB20, %return, %for.end, %for.inc, %originalBBpart218, %originalBB16, %if.end11, %originalBBpart214, %originalBB12, %if.then10, %for.body, %for.cond, %if.end6, %if.then5, %if.end3, %if.then2, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !53 {
entry:
  %.reg2mem16 = alloca i32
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
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !59, metadata !DIExpression()), !dbg !60
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !61, metadata !DIExpression()), !dbg !62
  %0 = load i32, i32* %argc.addr, align 4, !dbg !63
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1937158290, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar15 = load i32, i32* %switchVar
  switch i32 %switchVar15, label %switchDefault [
    i32 -1937158290, label %first
    i32 -627984733, label %if.then
    i32 148193046, label %if.end
    i32 -1187035831, label %for.cond
    i32 253255334, label %for.body
    i32 1982585785, label %originalBB
    i32 -814484185, label %originalBBpart2
    i32 -2137022007, label %if.then3
    i32 882146551, label %originalBB7
    i32 -859579557, label %originalBBpart29
    i32 -311717190, label %if.end4
    i32 -565331424, label %for.inc
    i32 1608255701, label %for.end
    i32 -1905992880, label %return
    i32 861169182, label %originalBB11
    i32 360005745, label %originalBBpart213
    i32 1108718647, label %originalBBalteredBB
    i32 -699667942, label %originalBB7alteredBB
    i32 2042959439, label %originalBB11alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !65
  %1 = select i1 %cmp, i32 -627984733, i32 148193046
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !66
  store i32 -1905992880, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !68, metadata !DIExpression()), !dbg !69
  store i32 0, i32* %count, align 4, !dbg !69
  call void @llvm.dbg.declare(metadata i32* %i, metadata !70, metadata !DIExpression()), !dbg !72
  store i32 1, i32* %i, align 4, !dbg !72
  store i32 -1187035831, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !73
  %3 = load i32, i32* %argc.addr, align 4, !dbg !75
  %cmp1 = icmp slt i32 %2, %3, !dbg !76
  %4 = select i1 %cmp1, i32 253255334, i32 1608255701
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !77, metadata !DIExpression()), !dbg !79
  %5 = load i32, i32* @x.1
  %6 = load i32, i32* @y.2
  %7 = sub i32 0, 1
  %8 = add i32 %5, %7
  %9 = sub i32 %5, 1
  %10 = mul i32 %5, %8
  %11 = urem i32 %10, 2
  %12 = icmp eq i32 %11, 0
  %13 = icmp slt i32 %6, 10
  %14 = xor i1 %12, true
  %15 = xor i1 %13, true
  %16 = xor i1 true, true
  %17 = and i1 %14, true
  %18 = and i1 %12, %16
  %19 = and i1 %15, true
  %20 = and i1 %13, %16
  %21 = or i1 %17, %18
  %22 = or i1 %19, %20
  %23 = xor i1 %21, %22
  %24 = or i1 %14, %15
  %25 = xor i1 %24, true
  %26 = or i1 true, %16
  %27 = and i1 %25, %26
  %28 = or i1 %23, %27
  %29 = or i1 %12, %13
  %30 = select i1 %28, i32 1982585785, i32 1108718647
  store i32 %30, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %31 = load i8**, i8*** %argv.addr, align 8, !dbg !80
  %32 = load i32, i32* %i, align 4, !dbg !81
  %idxprom = sext i32 %32 to i64, !dbg !80
  %arrayidx = getelementptr inbounds i8*, i8** %31, i64 %idxprom, !dbg !80
  %33 = load i8*, i8** %arrayidx, align 8, !dbg !80
  %call = call i32 @atoi(i8* %33), !dbg !82
  store i32 %call, i32* %value, align 4, !dbg !79
  %34 = load i32, i32* %value, align 4, !dbg !83
  %call2 = call i32 @is_prime(i32 %34), !dbg !85
  %tobool = icmp ne i32 %call2, 0, !dbg !85
  store i1 %tobool, i1* %tobool.reg2mem
  %35 = load i32, i32* @x.1
  %36 = load i32, i32* @y.2
  %37 = sub i32 %35, -1224874265
  %38 = sub i32 %37, 1
  %39 = add i32 %38, -1224874265
  %40 = sub i32 %35, 1
  %41 = mul i32 %35, %39
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %36, 10
  %45 = and i1 %43, %44
  %46 = xor i1 %43, %44
  %47 = or i1 %45, %46
  %48 = or i1 %43, %44
  %49 = select i1 %47, i32 -814484185, i32 1108718647
  store i32 %49, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %50 = select i1 %tobool.reload, i32 -2137022007, i32 -311717190
  store i32 %50, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %51 = load i32, i32* @x.1
  %52 = load i32, i32* @y.2
  %53 = sub i32 %51, -1301729380
  %54 = sub i32 %53, 1
  %55 = add i32 %54, -1301729380
  %56 = sub i32 %51, 1
  %57 = mul i32 %51, %55
  %58 = urem i32 %57, 2
  %59 = icmp eq i32 %58, 0
  %60 = icmp slt i32 %52, 10
  %61 = xor i1 %59, true
  %62 = xor i1 %60, true
  %63 = xor i1 false, true
  %64 = and i1 %61, false
  %65 = and i1 %59, %63
  %66 = and i1 %62, false
  %67 = and i1 %60, %63
  %68 = or i1 %64, %65
  %69 = or i1 %66, %67
  %70 = xor i1 %68, %69
  %71 = or i1 %61, %62
  %72 = xor i1 %71, true
  %73 = or i1 false, %63
  %74 = and i1 %72, %73
  %75 = or i1 %70, %74
  %76 = or i1 %59, %60
  %77 = select i1 %75, i32 882146551, i32 -699667942
  store i32 %77, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %78 = load i32, i32* %count, align 4, !dbg !86
  %79 = add i32 %78, -2266406
  %80 = add i32 %79, 1
  %81 = sub i32 %80, -2266406
  %inc = add nsw i32 %78, 1, !dbg !86
  store i32 %81, i32* %count, align 4, !dbg !86
  %82 = load i32, i32* @x.1
  %83 = load i32, i32* @y.2
  %84 = add i32 %82, -2061048301
  %85 = sub i32 %84, 1
  %86 = sub i32 %85, -2061048301
  %87 = sub i32 %82, 1
  %88 = mul i32 %82, %86
  %89 = urem i32 %88, 2
  %90 = icmp eq i32 %89, 0
  %91 = icmp slt i32 %83, 10
  %92 = xor i1 %90, true
  %93 = xor i1 %91, true
  %94 = xor i1 true, true
  %95 = and i1 %92, true
  %96 = and i1 %90, %94
  %97 = and i1 %93, true
  %98 = and i1 %91, %94
  %99 = or i1 %95, %96
  %100 = or i1 %97, %98
  %101 = xor i1 %99, %100
  %102 = or i1 %92, %93
  %103 = xor i1 %102, true
  %104 = or i1 true, %94
  %105 = and i1 %103, %104
  %106 = or i1 %101, %105
  %107 = or i1 %90, %91
  %108 = select i1 %106, i32 -859579557, i32 -699667942
  store i32 %108, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  store i32 -311717190, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -565331424, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %109 = load i32, i32* %i, align 4, !dbg !88
  %110 = sub i32 %109, -1349771043
  %111 = add i32 %110, 1
  %112 = add i32 %111, -1349771043
  %inc5 = add nsw i32 %109, 1, !dbg !88
  store i32 %112, i32* %i, align 4, !dbg !88
  store i32 -1187035831, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %113 = load i32, i32* %count, align 4, !dbg !89
  store i32 %113, i32* @result, align 4, !dbg !90
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !91
  store i32 0, i32* %retval, align 4, !dbg !92
  store i32 -1905992880, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %114 = load i32, i32* @x.1
  %115 = load i32, i32* @y.2
  %116 = sub i32 0, 1
  %117 = add i32 %114, %116
  %118 = sub i32 %114, 1
  %119 = mul i32 %114, %117
  %120 = urem i32 %119, 2
  %121 = icmp eq i32 %120, 0
  %122 = icmp slt i32 %115, 10
  %123 = xor i1 %121, true
  %124 = xor i1 %122, true
  %125 = xor i1 false, true
  %126 = and i1 %123, false
  %127 = and i1 %121, %125
  %128 = and i1 %124, false
  %129 = and i1 %122, %125
  %130 = or i1 %126, %127
  %131 = or i1 %128, %129
  %132 = xor i1 %130, %131
  %133 = or i1 %123, %124
  %134 = xor i1 %133, true
  %135 = or i1 false, %125
  %136 = and i1 %134, %135
  %137 = or i1 %132, %136
  %138 = or i1 %121, %122
  %139 = select i1 %137, i32 861169182, i32 2042959439
  store i32 %139, i32* %switchVar
  br label %loopEnd

originalBB11:                                     ; preds = %loopEntry
  %140 = load i32, i32* %retval, align 4, !dbg !93
  store i32 %140, i32* %.reg2mem16
  %141 = load i32, i32* @x.1
  %142 = load i32, i32* @y.2
  %143 = sub i32 0, 1
  %144 = add i32 %141, %143
  %145 = sub i32 %141, 1
  %146 = mul i32 %141, %144
  %147 = urem i32 %146, 2
  %148 = icmp eq i32 %147, 0
  %149 = icmp slt i32 %142, 10
  %150 = and i1 %148, %149
  %151 = xor i1 %148, %149
  %152 = or i1 %150, %151
  %153 = or i1 %148, %149
  %154 = select i1 %152, i32 360005745, i32 2042959439
  store i32 %154, i32* %switchVar
  br label %loopEnd

originalBBpart213:                                ; preds = %loopEntry
  %.reload17 = load volatile i32, i32* %.reg2mem16
  ret i32 %.reload17, !dbg !93

originalBBalteredBB:                              ; preds = %loopEntry
  %155 = load i8**, i8*** %argv.addr, align 8, !dbg !80
  %156 = load i32, i32* %i, align 4, !dbg !81
  %idxpromalteredBB = sext i32 %156 to i64, !dbg !80
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %155, i64 %idxpromalteredBB, !dbg !80
  %157 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !80
  %callalteredBB = call i32 @atoi(i8* %157), !dbg !82
  store i32 %callalteredBB, i32* %value, align 4, !dbg !79
  %158 = load i32, i32* %value, align 4, !dbg !83
  %call2alteredBB = call i32 @is_prime(i32 %158), !dbg !85
  %toboolalteredBB = icmp ne i32 %call2alteredBB, 0, !dbg !85
  store i32 1982585785, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %159 = load i32, i32* %count, align 4, !dbg !86
  %_ = shl i32 %159, 1
  %160 = sub i32 0, 1
  %161 = sub i32 %159, %160
  %incalteredBB = add nsw i32 %159, 1, !dbg !86
  store i32 %161, i32* %count, align 4, !dbg !86
  store i32 882146551, i32* %switchVar
  br label %loopEnd

originalBB11alteredBB:                            ; preds = %loopEntry
  %162 = load i32, i32* %retval, align 4, !dbg !93
  store i32 861169182, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB11alteredBB, %originalBB7alteredBB, %originalBBalteredBB, %originalBB11, %return, %for.end, %for.inc, %if.end4, %originalBBpart29, %originalBB7, %if.then3, %originalBBpart2, %originalBB, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/primes_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/primes_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_prime", scope: !6, file: !6, line: 24, type: !13, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 24, type: !7)
!16 = !DILocation(line: 24, column: 18, scope: !12)
!17 = !DILocation(line: 25, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 25, column: 9)
!19 = !DILocation(line: 25, column: 11, scope: !18)
!20 = !DILocation(line: 26, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 25, column: 17)
!22 = !DILocation(line: 28, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 28, column: 9)
!24 = !DILocation(line: 28, column: 11, scope: !23)
!25 = !DILocation(line: 29, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 28, column: 17)
!27 = !DILocation(line: 31, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 9)
!29 = !DILocation(line: 31, column: 11, scope: !28)
!30 = !DILocation(line: 31, column: 15, scope: !28)
!31 = !DILocation(line: 32, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !28, file: !6, line: 31, column: 21)
!33 = !DILocalVariable(name: "i", scope: !34, file: !6, line: 34, type: !7)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!35 = !DILocation(line: 34, column: 14, scope: !34)
!36 = !DILocation(line: 34, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !6, line: 34, column: 5)
!38 = !DILocation(line: 34, column: 25, scope: !37)
!39 = !DILocation(line: 34, column: 23, scope: !37)
!40 = !DILocation(line: 34, column: 30, scope: !37)
!41 = !DILocation(line: 34, column: 27, scope: !37)
!42 = !DILocation(line: 35, column: 13, scope: !43)
!43 = distinct !DILexicalBlock(scope: !44, file: !6, line: 35, column: 13)
!44 = distinct !DILexicalBlock(scope: !37, file: !6, line: 34, column: 41)
!45 = !DILocation(line: 35, column: 17, scope: !43)
!46 = !DILocation(line: 35, column: 15, scope: !43)
!47 = !DILocation(line: 35, column: 19, scope: !43)
!48 = !DILocation(line: 36, column: 13, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 35, column: 25)
!50 = !DILocation(line: 34, column: 35, scope: !37)
!51 = !DILocation(line: 39, column: 5, scope: !12)
!52 = !DILocation(line: 40, column: 1, scope: !12)
!53 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !54, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!54 = !DISubroutineType(types: !55)
!55 = !{!7, !7, !56}
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!58 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!59 = !DILocalVariable(name: "argc", arg: 1, scope: !53, file: !6, line: 42, type: !7)
!60 = !DILocation(line: 42, column: 14, scope: !53)
!61 = !DILocalVariable(name: "argv", arg: 2, scope: !53, file: !6, line: 42, type: !56)
!62 = !DILocation(line: 42, column: 26, scope: !53)
!63 = !DILocation(line: 43, column: 9, scope: !64)
!64 = distinct !DILexicalBlock(scope: !53, file: !6, line: 43, column: 9)
!65 = !DILocation(line: 43, column: 14, scope: !64)
!66 = !DILocation(line: 44, column: 9, scope: !67)
!67 = distinct !DILexicalBlock(scope: !64, file: !6, line: 43, column: 20)
!68 = !DILocalVariable(name: "count", scope: !53, file: !6, line: 47, type: !7)
!69 = !DILocation(line: 47, column: 9, scope: !53)
!70 = !DILocalVariable(name: "i", scope: !71, file: !6, line: 49, type: !7)
!71 = distinct !DILexicalBlock(scope: !53, file: !6, line: 49, column: 5)
!72 = !DILocation(line: 49, column: 14, scope: !71)
!73 = !DILocation(line: 49, column: 21, scope: !74)
!74 = distinct !DILexicalBlock(scope: !71, file: !6, line: 49, column: 5)
!75 = !DILocation(line: 49, column: 25, scope: !74)
!76 = !DILocation(line: 49, column: 23, scope: !74)
!77 = !DILocalVariable(name: "value", scope: !78, file: !6, line: 50, type: !7)
!78 = distinct !DILexicalBlock(scope: !74, file: !6, line: 49, column: 36)
!79 = !DILocation(line: 50, column: 13, scope: !78)
!80 = !DILocation(line: 50, column: 26, scope: !78)
!81 = !DILocation(line: 50, column: 31, scope: !78)
!82 = !DILocation(line: 50, column: 21, scope: !78)
!83 = !DILocation(line: 51, column: 22, scope: !84)
!84 = distinct !DILexicalBlock(scope: !78, file: !6, line: 51, column: 13)
!85 = !DILocation(line: 51, column: 13, scope: !84)
!86 = !DILocation(line: 52, column: 18, scope: !87)
!87 = distinct !DILexicalBlock(scope: !84, file: !6, line: 51, column: 30)
!88 = !DILocation(line: 49, column: 31, scope: !74)
!89 = !DILocation(line: 56, column: 14, scope: !53)
!90 = !DILocation(line: 56, column: 12, scope: !53)
!91 = !DILocation(line: 58, column: 5, scope: !53)
!92 = !DILocation(line: 60, column: 5, scope: !53)
!93 = !DILocation(line: 61, column: 1, scope: !53)

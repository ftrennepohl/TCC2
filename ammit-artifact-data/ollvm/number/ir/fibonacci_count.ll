; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/fibonacci_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/fibonacci_count.c"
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
define dso_local i32 @is_perfect_square(i32 %n) #0 !dbg !14 {
entry:
  %cmp3.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !17, metadata !DIExpression()), !dbg !18
  %0 = load i32, i32* %n.addr, align 4, !dbg !19
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 609960197, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar28 = load i32, i32* %switchVar
  switch i32 %switchVar28, label %switchDefault [
    i32 609960197, label %first
    i32 -1831850946, label %if.then
    i32 -901653177, label %originalBB
    i32 712539159, label %originalBBpart2
    i32 1781760075, label %if.end
    i32 397421570, label %for.cond
    i32 -1134191088, label %for.body
    i32 430893375, label %originalBB6
    i32 1857560459, label %originalBBpart222
    i32 94345340, label %if.then4
    i32 646947369, label %if.end5
    i32 1651612537, label %for.inc
    i32 1909569650, label %for.end
    i32 235198853, label %originalBB24
    i32 -622237220, label %originalBBpart226
    i32 -1560898218, label %return
    i32 -1662746776, label %originalBBalteredBB
    i32 217487880, label %originalBB6alteredBB
    i32 336482323, label %originalBB24alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !21
  %1 = select i1 %cmp, i32 -1831850946, i32 1781760075
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 0, 1
  %5 = add i32 %2, %4
  %6 = sub i32 %2, 1
  %7 = mul i32 %2, %5
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %3, 10
  %11 = and i1 %9, %10
  %12 = xor i1 %9, %10
  %13 = or i1 %11, %12
  %14 = or i1 %9, %10
  %15 = select i1 %13, i32 -901653177, i32 -1662746776
  store i32 %15, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !22
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = sub i32 %16, 28042233
  %19 = sub i32 %18, 1
  %20 = add i32 %19, 28042233
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = and i1 %24, %25
  %27 = xor i1 %24, %25
  %28 = or i1 %26, %27
  %29 = or i1 %24, %25
  %30 = select i1 %28, i32 712539159, i32 -1662746776
  store i32 %30, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1560898218, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !24, metadata !DIExpression()), !dbg !26
  store i32 0, i32* %i, align 4, !dbg !26
  store i32 397421570, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %31 = load i32, i32* %i, align 4, !dbg !27
  %32 = load i32, i32* %i, align 4, !dbg !29
  %mul = mul nsw i32 %31, %32, !dbg !30
  %33 = load i32, i32* %n.addr, align 4, !dbg !31
  %cmp1 = icmp sle i32 %mul, %33, !dbg !32
  %34 = select i1 %cmp1, i32 -1134191088, i32 1909569650
  store i32 %34, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %35 = load i32, i32* @x
  %36 = load i32, i32* @y
  %37 = add i32 %35, 1270938888
  %38 = sub i32 %37, 1
  %39 = sub i32 %38, 1270938888
  %40 = sub i32 %35, 1
  %41 = mul i32 %35, %39
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %36, 10
  %45 = xor i1 %43, true
  %46 = xor i1 %44, true
  %47 = xor i1 true, true
  %48 = and i1 %45, true
  %49 = and i1 %43, %47
  %50 = and i1 %46, true
  %51 = and i1 %44, %47
  %52 = or i1 %48, %49
  %53 = or i1 %50, %51
  %54 = xor i1 %52, %53
  %55 = or i1 %45, %46
  %56 = xor i1 %55, true
  %57 = or i1 true, %47
  %58 = and i1 %56, %57
  %59 = or i1 %54, %58
  %60 = or i1 %43, %44
  %61 = select i1 %59, i32 430893375, i32 217487880
  store i32 %61, i32* %switchVar
  br label %loopEnd

originalBB6:                                      ; preds = %loopEntry
  %62 = load i32, i32* %i, align 4, !dbg !33
  %63 = load i32, i32* %i, align 4, !dbg !36
  %mul2 = mul nsw i32 %62, %63, !dbg !37
  %64 = load i32, i32* %n.addr, align 4, !dbg !38
  %cmp3 = icmp eq i32 %mul2, %64, !dbg !39
  store i1 %cmp3, i1* %cmp3.reg2mem
  %65 = load i32, i32* @x
  %66 = load i32, i32* @y
  %67 = add i32 %65, 128790893
  %68 = sub i32 %67, 1
  %69 = sub i32 %68, 128790893
  %70 = sub i32 %65, 1
  %71 = mul i32 %65, %69
  %72 = urem i32 %71, 2
  %73 = icmp eq i32 %72, 0
  %74 = icmp slt i32 %66, 10
  %75 = xor i1 %73, true
  %76 = xor i1 %74, true
  %77 = xor i1 false, true
  %78 = and i1 %75, false
  %79 = and i1 %73, %77
  %80 = and i1 %76, false
  %81 = and i1 %74, %77
  %82 = or i1 %78, %79
  %83 = or i1 %80, %81
  %84 = xor i1 %82, %83
  %85 = or i1 %75, %76
  %86 = xor i1 %85, true
  %87 = or i1 false, %77
  %88 = and i1 %86, %87
  %89 = or i1 %84, %88
  %90 = or i1 %73, %74
  %91 = select i1 %89, i32 1857560459, i32 217487880
  store i32 %91, i32* %switchVar
  br label %loopEnd

originalBBpart222:                                ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %92 = select i1 %cmp3.reload, i32 94345340, i32 646947369
  store i32 %92, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !40
  store i32 -1560898218, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  store i32 1651612537, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %93 = load i32, i32* %i, align 4, !dbg !42
  %94 = sub i32 0, 1
  %95 = sub i32 %93, %94
  %inc = add nsw i32 %93, 1, !dbg !42
  store i32 %95, i32* %i, align 4, !dbg !42
  store i32 397421570, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %96 = load i32, i32* @x
  %97 = load i32, i32* @y
  %98 = add i32 %96, -1575087214
  %99 = sub i32 %98, 1
  %100 = sub i32 %99, -1575087214
  %101 = sub i32 %96, 1
  %102 = mul i32 %96, %100
  %103 = urem i32 %102, 2
  %104 = icmp eq i32 %103, 0
  %105 = icmp slt i32 %97, 10
  %106 = and i1 %104, %105
  %107 = xor i1 %104, %105
  %108 = or i1 %106, %107
  %109 = or i1 %104, %105
  %110 = select i1 %108, i32 235198853, i32 336482323
  store i32 %110, i32* %switchVar
  br label %loopEnd

originalBB24:                                     ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !43
  %111 = load i32, i32* @x
  %112 = load i32, i32* @y
  %113 = add i32 %111, -1457160299
  %114 = sub i32 %113, 1
  %115 = sub i32 %114, -1457160299
  %116 = sub i32 %111, 1
  %117 = mul i32 %111, %115
  %118 = urem i32 %117, 2
  %119 = icmp eq i32 %118, 0
  %120 = icmp slt i32 %112, 10
  %121 = and i1 %119, %120
  %122 = xor i1 %119, %120
  %123 = or i1 %121, %122
  %124 = or i1 %119, %120
  %125 = select i1 %123, i32 -622237220, i32 336482323
  store i32 %125, i32* %switchVar
  br label %loopEnd

originalBBpart226:                                ; preds = %loopEntry
  store i32 -1560898218, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %126 = load i32, i32* %retval, align 4, !dbg !44
  ret i32 %126, !dbg !44

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !22
  store i32 -901653177, i32* %switchVar
  br label %loopEnd

originalBB6alteredBB:                             ; preds = %loopEntry
  %127 = load i32, i32* %i, align 4, !dbg !33
  %128 = load i32, i32* %i, align 4, !dbg !36
  %129 = add i32 %127, -1330662654
  %130 = sub i32 %129, %128
  %131 = sub i32 %130, -1330662654
  %_ = sub i32 %127, %128
  %gen = mul i32 %131, %128
  %132 = add i32 0, 2078966494
  %133 = sub i32 %132, %127
  %134 = sub i32 %133, 2078966494
  %_7 = sub i32 0, %127
  %135 = sub i32 %134, 1889306123
  %136 = add i32 %135, %128
  %137 = add i32 %136, 1889306123
  %gen8 = add i32 %134, %128
  %138 = sub i32 0, 533857571
  %139 = sub i32 %138, %127
  %140 = add i32 %139, 533857571
  %_9 = sub i32 0, %127
  %141 = sub i32 0, %140
  %142 = sub i32 0, %128
  %143 = add i32 %141, %142
  %144 = sub i32 0, %143
  %gen10 = add i32 %140, %128
  %_11 = shl i32 %127, %128
  %145 = add i32 %127, -375207085
  %146 = sub i32 %145, %128
  %147 = sub i32 %146, -375207085
  %_12 = sub i32 %127, %128
  %gen13 = mul i32 %147, %128
  %148 = sub i32 %127, -1955799319
  %149 = sub i32 %148, %128
  %150 = add i32 %149, -1955799319
  %_14 = sub i32 %127, %128
  %gen15 = mul i32 %150, %128
  %_16 = shl i32 %127, %128
  %151 = add i32 %127, -343574022
  %152 = sub i32 %151, %128
  %153 = sub i32 %152, -343574022
  %_17 = sub i32 %127, %128
  %gen18 = mul i32 %153, %128
  %154 = add i32 0, -1020009413
  %155 = sub i32 %154, %127
  %156 = sub i32 %155, -1020009413
  %_19 = sub i32 0, %127
  %157 = sub i32 %156, 1273951236
  %158 = add i32 %157, %128
  %159 = add i32 %158, 1273951236
  %gen20 = add i32 %156, %128
  %mul2alteredBB = mul nsw i32 %127, %128, !dbg !37
  %160 = load i32, i32* %n.addr, align 4, !dbg !38
  %cmp3alteredBB = icmp eq i32 %mul2alteredBB, %160, !dbg !39
  store i32 430893375, i32* %switchVar
  br label %loopEnd

originalBB24alteredBB:                            ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !43
  store i32 235198853, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB24alteredBB, %originalBB6alteredBB, %originalBBalteredBB, %originalBBpart226, %originalBB24, %for.end, %for.inc, %if.end5, %if.then4, %originalBBpart222, %originalBB6, %for.body, %for.cond, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_fibonacci(i32 %n) #0 !dbg !45 {
entry:
  %.reg2mem13 = alloca i32
  %tobool7.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %x = alloca i64, align 8
  %test1 = alloca i64, align 8
  %test2 = alloca i64, align 8
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !46, metadata !DIExpression()), !dbg !47
  %0 = load i32, i32* %n.addr, align 4, !dbg !48
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 202151003, i32* %switchVar
  %.reg2mem15 = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar12 = load i32, i32* %switchVar
  switch i32 %switchVar12, label %switchDefault [
    i32 202151003, label %first
    i32 -1250759007, label %if.then
    i32 1960553770, label %if.end
    i32 1670461808, label %lor.rhs
    i32 1436081731, label %originalBB
    i32 -1677350773, label %originalBBpart2
    i32 68143187, label %lor.end
    i32 -281732870, label %return
    i32 -1153044251, label %originalBB8
    i32 -680220542, label %originalBBpart210
    i32 1456531638, label %originalBBalteredBB
    i32 -800205262, label %originalBB8alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !50
  %1 = select i1 %cmp, i32 -1250759007, i32 1960553770
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !51
  store i32 -281732870, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i64* %x, metadata !53, metadata !DIExpression()), !dbg !54
  %2 = load i32, i32* %n.addr, align 4, !dbg !55
  %conv = sext i32 %2 to i64, !dbg !56
  store i64 %conv, i64* %x, align 8, !dbg !54
  call void @llvm.dbg.declare(metadata i64* %test1, metadata !57, metadata !DIExpression()), !dbg !58
  %3 = load i64, i64* %x, align 8, !dbg !59
  %mul = mul nsw i64 5, %3, !dbg !60
  %4 = load i64, i64* %x, align 8, !dbg !61
  %mul1 = mul nsw i64 %mul, %4, !dbg !62
  %5 = sub i64 0, 4
  %6 = sub i64 %mul1, %5
  %add = add nsw i64 %mul1, 4, !dbg !63
  store i64 %6, i64* %test1, align 8, !dbg !58
  call void @llvm.dbg.declare(metadata i64* %test2, metadata !64, metadata !DIExpression()), !dbg !65
  %7 = load i64, i64* %x, align 8, !dbg !66
  %mul2 = mul nsw i64 5, %7, !dbg !67
  %8 = load i64, i64* %x, align 8, !dbg !68
  %mul3 = mul nsw i64 %mul2, %8, !dbg !69
  %9 = add i64 %mul3, 3531605850322191687
  %10 = sub i64 %9, 4
  %11 = sub i64 %10, 3531605850322191687
  %sub = sub nsw i64 %mul3, 4, !dbg !70
  store i64 %11, i64* %test2, align 8, !dbg !65
  %12 = load i64, i64* %test1, align 8, !dbg !71
  %conv4 = trunc i64 %12 to i32, !dbg !72
  %call = call i32 @is_perfect_square(i32 %conv4), !dbg !73
  %tobool = icmp ne i32 %call, 0, !dbg !73
  %13 = select i1 %tobool, i32 68143187, i32 1670461808
  store i32 %13, i32* %switchVar
  store i1 true, i1* %.reg2mem15
  br label %loopEnd

lor.rhs:                                          ; preds = %loopEntry
  %14 = load i32, i32* @x.1
  %15 = load i32, i32* @y.2
  %16 = sub i32 0, 1
  %17 = add i32 %14, %16
  %18 = sub i32 %14, 1
  %19 = mul i32 %14, %17
  %20 = urem i32 %19, 2
  %21 = icmp eq i32 %20, 0
  %22 = icmp slt i32 %15, 10
  %23 = xor i1 %21, true
  %24 = xor i1 %22, true
  %25 = xor i1 false, true
  %26 = and i1 %23, false
  %27 = and i1 %21, %25
  %28 = and i1 %24, false
  %29 = and i1 %22, %25
  %30 = or i1 %26, %27
  %31 = or i1 %28, %29
  %32 = xor i1 %30, %31
  %33 = or i1 %23, %24
  %34 = xor i1 %33, true
  %35 = or i1 false, %25
  %36 = and i1 %34, %35
  %37 = or i1 %32, %36
  %38 = or i1 %21, %22
  %39 = select i1 %37, i32 1436081731, i32 1456531638
  store i32 %39, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %40 = load i64, i64* %test2, align 8, !dbg !74
  %conv5 = trunc i64 %40 to i32, !dbg !75
  %call6 = call i32 @is_perfect_square(i32 %conv5), !dbg !76
  %tobool7 = icmp ne i32 %call6, 0, !dbg !77
  store i1 %tobool7, i1* %tobool7.reg2mem
  %41 = load i32, i32* @x.1
  %42 = load i32, i32* @y.2
  %43 = sub i32 %41, 2081533543
  %44 = sub i32 %43, 1
  %45 = add i32 %44, 2081533543
  %46 = sub i32 %41, 1
  %47 = mul i32 %41, %45
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %42, 10
  %51 = and i1 %49, %50
  %52 = xor i1 %49, %50
  %53 = or i1 %51, %52
  %54 = or i1 %49, %50
  %55 = select i1 %53, i32 -1677350773, i32 1456531638
  store i32 %55, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 68143187, i32* %switchVar
  %tobool7.reload = load volatile i1, i1* %tobool7.reg2mem
  store i1 %tobool7.reload, i1* %.reg2mem15
  br label %loopEnd

lor.end:                                          ; preds = %loopEntry
  %.reload16 = load i1, i1* %.reg2mem15
  %lor.ext = zext i1 %.reload16 to i32, !dbg !77
  store i32 %lor.ext, i32* %retval, align 4, !dbg !78
  store i32 -281732870, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %56 = load i32, i32* @x.1
  %57 = load i32, i32* @y.2
  %58 = sub i32 %56, -402200619
  %59 = sub i32 %58, 1
  %60 = add i32 %59, -402200619
  %61 = sub i32 %56, 1
  %62 = mul i32 %56, %60
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %57, 10
  %66 = xor i1 %64, true
  %67 = xor i1 %65, true
  %68 = xor i1 true, true
  %69 = and i1 %66, true
  %70 = and i1 %64, %68
  %71 = and i1 %67, true
  %72 = and i1 %65, %68
  %73 = or i1 %69, %70
  %74 = or i1 %71, %72
  %75 = xor i1 %73, %74
  %76 = or i1 %66, %67
  %77 = xor i1 %76, true
  %78 = or i1 true, %68
  %79 = and i1 %77, %78
  %80 = or i1 %75, %79
  %81 = or i1 %64, %65
  %82 = select i1 %80, i32 -1153044251, i32 -800205262
  store i32 %82, i32* %switchVar
  br label %loopEnd

originalBB8:                                      ; preds = %loopEntry
  %83 = load i32, i32* %retval, align 4, !dbg !79
  store i32 %83, i32* %.reg2mem13
  %84 = load i32, i32* @x.1
  %85 = load i32, i32* @y.2
  %86 = sub i32 0, 1
  %87 = add i32 %84, %86
  %88 = sub i32 %84, 1
  %89 = mul i32 %84, %87
  %90 = urem i32 %89, 2
  %91 = icmp eq i32 %90, 0
  %92 = icmp slt i32 %85, 10
  %93 = and i1 %91, %92
  %94 = xor i1 %91, %92
  %95 = or i1 %93, %94
  %96 = or i1 %91, %92
  %97 = select i1 %95, i32 -680220542, i32 -800205262
  store i32 %97, i32* %switchVar
  br label %loopEnd

originalBBpart210:                                ; preds = %loopEntry
  %.reload14 = load volatile i32, i32* %.reg2mem13
  ret i32 %.reload14, !dbg !79

originalBBalteredBB:                              ; preds = %loopEntry
  %98 = load i64, i64* %test2, align 8, !dbg !74
  %conv5alteredBB = trunc i64 %98 to i32, !dbg !75
  %call6alteredBB = call i32 @is_perfect_square(i32 %conv5alteredBB), !dbg !76
  %tobool7alteredBB = icmp ne i32 %call6alteredBB, 0, !dbg !77
  store i32 1436081731, i32* %switchVar
  br label %loopEnd

originalBB8alteredBB:                             ; preds = %loopEntry
  %99 = load i32, i32* %retval, align 4, !dbg !79
  store i32 -1153044251, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB8alteredBB, %originalBBalteredBB, %originalBB8, %return, %lor.end, %originalBBpart2, %originalBB, %lor.rhs, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !80 {
entry:
  %.reg2mem14 = alloca i32
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %fibonacci_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !86, metadata !DIExpression()), !dbg !87
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !88, metadata !DIExpression()), !dbg !89
  %0 = load i32, i32* %argc.addr, align 4, !dbg !90
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1211425832, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar13 = load i32, i32* %switchVar
  switch i32 %switchVar13, label %switchDefault [
    i32 1211425832, label %first
    i32 1495165750, label %if.then
    i32 -1723900082, label %if.end
    i32 164976174, label %for.cond
    i32 1478770999, label %for.body
    i32 1704670423, label %if.then3
    i32 -1137586326, label %if.end4
    i32 -930040633, label %for.inc
    i32 1698419064, label %originalBB
    i32 118057202, label %originalBBpart2
    i32 -1527536741, label %for.end
    i32 132676354, label %return
    i32 -1773244597, label %originalBB9
    i32 -1531063490, label %originalBBpart211
    i32 -733803744, label %originalBBalteredBB
    i32 1385259224, label %originalBB9alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !92
  %1 = select i1 %cmp, i32 1495165750, i32 -1723900082
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !93
  store i32 132676354, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %fibonacci_count, metadata !95, metadata !DIExpression()), !dbg !96
  store i32 0, i32* %fibonacci_count, align 4, !dbg !96
  call void @llvm.dbg.declare(metadata i32* %i, metadata !97, metadata !DIExpression()), !dbg !99
  store i32 1, i32* %i, align 4, !dbg !99
  store i32 164976174, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !100
  %3 = load i32, i32* %argc.addr, align 4, !dbg !102
  %cmp1 = icmp slt i32 %2, %3, !dbg !103
  %4 = select i1 %cmp1, i32 1478770999, i32 -1527536741
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !104, metadata !DIExpression()), !dbg !106
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !107
  %6 = load i32, i32* %i, align 4, !dbg !108
  %idxprom = sext i32 %6 to i64, !dbg !107
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !107
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !107
  %call = call i32 @atoi(i8* %7), !dbg !109
  store i32 %call, i32* %value, align 4, !dbg !106
  %8 = load i32, i32* %value, align 4, !dbg !110
  %call2 = call i32 @is_fibonacci(i32 %8), !dbg !112
  %tobool = icmp ne i32 %call2, 0, !dbg !112
  %9 = select i1 %tobool, i32 1704670423, i32 -1137586326
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %fibonacci_count, align 4, !dbg !113
  %11 = sub i32 0, %10
  %12 = sub i32 0, 1
  %13 = add i32 %11, %12
  %14 = sub i32 0, %13
  %inc = add nsw i32 %10, 1, !dbg !113
  store i32 %14, i32* %fibonacci_count, align 4, !dbg !113
  store i32 -1137586326, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -930040633, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* @x.3
  %16 = load i32, i32* @y.4
  %17 = add i32 %15, -863609806
  %18 = sub i32 %17, 1
  %19 = sub i32 %18, -863609806
  %20 = sub i32 %15, 1
  %21 = mul i32 %15, %19
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %16, 10
  %25 = and i1 %23, %24
  %26 = xor i1 %23, %24
  %27 = or i1 %25, %26
  %28 = or i1 %23, %24
  %29 = select i1 %27, i32 1698419064, i32 -733803744
  store i32 %29, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %30 = load i32, i32* %i, align 4, !dbg !115
  %31 = add i32 %30, -718887360
  %32 = add i32 %31, 1
  %33 = sub i32 %32, -718887360
  %inc5 = add nsw i32 %30, 1, !dbg !115
  store i32 %33, i32* %i, align 4, !dbg !115
  %34 = load i32, i32* @x.3
  %35 = load i32, i32* @y.4
  %36 = add i32 %34, -229690874
  %37 = sub i32 %36, 1
  %38 = sub i32 %37, -229690874
  %39 = sub i32 %34, 1
  %40 = mul i32 %34, %38
  %41 = urem i32 %40, 2
  %42 = icmp eq i32 %41, 0
  %43 = icmp slt i32 %35, 10
  %44 = and i1 %42, %43
  %45 = xor i1 %42, %43
  %46 = or i1 %44, %45
  %47 = or i1 %42, %43
  %48 = select i1 %46, i32 118057202, i32 -733803744
  store i32 %48, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 164976174, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %49 = load i32, i32* %fibonacci_count, align 4, !dbg !116
  store i32 %49, i32* @result, align 4, !dbg !117
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !118
  store i32 0, i32* %retval, align 4, !dbg !119
  store i32 132676354, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %50 = load i32, i32* @x.3
  %51 = load i32, i32* @y.4
  %52 = sub i32 %50, -425906285
  %53 = sub i32 %52, 1
  %54 = add i32 %53, -425906285
  %55 = sub i32 %50, 1
  %56 = mul i32 %50, %54
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %51, 10
  %60 = xor i1 %58, true
  %61 = xor i1 %59, true
  %62 = xor i1 false, true
  %63 = and i1 %60, false
  %64 = and i1 %58, %62
  %65 = and i1 %61, false
  %66 = and i1 %59, %62
  %67 = or i1 %63, %64
  %68 = or i1 %65, %66
  %69 = xor i1 %67, %68
  %70 = or i1 %60, %61
  %71 = xor i1 %70, true
  %72 = or i1 false, %62
  %73 = and i1 %71, %72
  %74 = or i1 %69, %73
  %75 = or i1 %58, %59
  %76 = select i1 %74, i32 -1773244597, i32 1385259224
  store i32 %76, i32* %switchVar
  br label %loopEnd

originalBB9:                                      ; preds = %loopEntry
  %77 = load i32, i32* %retval, align 4, !dbg !120
  store i32 %77, i32* %.reg2mem14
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
  %91 = select i1 %89, i32 -1531063490, i32 1385259224
  store i32 %91, i32* %switchVar
  br label %loopEnd

originalBBpart211:                                ; preds = %loopEntry
  %.reload15 = load volatile i32, i32* %.reg2mem14
  ret i32 %.reload15, !dbg !120

originalBBalteredBB:                              ; preds = %loopEntry
  %92 = load i32, i32* %i, align 4, !dbg !115
  %93 = sub i32 %92, 1363572840
  %94 = sub i32 %93, 1
  %95 = add i32 %94, 1363572840
  %_ = sub i32 %92, 1
  %gen = mul i32 %95, 1
  %96 = add i32 %92, 393170001
  %97 = sub i32 %96, 1
  %98 = sub i32 %97, 393170001
  %_7 = sub i32 %92, 1
  %gen8 = mul i32 %98, 1
  %99 = sub i32 0, 1
  %100 = sub i32 %92, %99
  %inc5alteredBB = add nsw i32 %92, 1, !dbg !115
  store i32 %100, i32* %i, align 4, !dbg !115
  store i32 1698419064, i32* %switchVar
  br label %loopEnd

originalBB9alteredBB:                             ; preds = %loopEntry
  %101 = load i32, i32* %retval, align 4, !dbg !120
  store i32 -1773244597, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB9alteredBB, %originalBBalteredBB, %originalBB9, %return, %for.end, %originalBBpart2, %originalBB, %for.inc, %if.end4, %if.then3, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/fibonacci_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIBasicType(name: "long long int", size: 64, encoding: DW_ATE_signed)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/number/fibonacci_count.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "is_perfect_square", scope: !9, file: !9, line: 26, type: !15, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7}
!17 = !DILocalVariable(name: "n", arg: 1, scope: !14, file: !9, line: 26, type: !7)
!18 = !DILocation(line: 26, column: 27, scope: !14)
!19 = !DILocation(line: 27, column: 9, scope: !20)
!20 = distinct !DILexicalBlock(scope: !14, file: !9, line: 27, column: 9)
!21 = !DILocation(line: 27, column: 11, scope: !20)
!22 = !DILocation(line: 28, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !20, file: !9, line: 27, column: 16)
!24 = !DILocalVariable(name: "i", scope: !25, file: !9, line: 30, type: !7)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 30, column: 5)
!26 = !DILocation(line: 30, column: 14, scope: !25)
!27 = !DILocation(line: 30, column: 21, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !9, line: 30, column: 5)
!29 = !DILocation(line: 30, column: 25, scope: !28)
!30 = !DILocation(line: 30, column: 23, scope: !28)
!31 = !DILocation(line: 30, column: 30, scope: !28)
!32 = !DILocation(line: 30, column: 27, scope: !28)
!33 = !DILocation(line: 31, column: 13, scope: !34)
!34 = distinct !DILexicalBlock(scope: !35, file: !9, line: 31, column: 13)
!35 = distinct !DILexicalBlock(scope: !28, file: !9, line: 30, column: 38)
!36 = !DILocation(line: 31, column: 17, scope: !34)
!37 = !DILocation(line: 31, column: 15, scope: !34)
!38 = !DILocation(line: 31, column: 22, scope: !34)
!39 = !DILocation(line: 31, column: 19, scope: !34)
!40 = !DILocation(line: 32, column: 13, scope: !41)
!41 = distinct !DILexicalBlock(scope: !34, file: !9, line: 31, column: 25)
!42 = !DILocation(line: 30, column: 34, scope: !28)
!43 = !DILocation(line: 35, column: 5, scope: !14)
!44 = !DILocation(line: 36, column: 1, scope: !14)
!45 = distinct !DISubprogram(name: "is_fibonacci", scope: !9, file: !9, line: 40, type: !15, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!46 = !DILocalVariable(name: "n", arg: 1, scope: !45, file: !9, line: 40, type: !7)
!47 = !DILocation(line: 40, column: 22, scope: !45)
!48 = !DILocation(line: 41, column: 9, scope: !49)
!49 = distinct !DILexicalBlock(scope: !45, file: !9, line: 41, column: 9)
!50 = !DILocation(line: 41, column: 11, scope: !49)
!51 = !DILocation(line: 42, column: 9, scope: !52)
!52 = distinct !DILexicalBlock(scope: !49, file: !9, line: 41, column: 16)
!53 = !DILocalVariable(name: "x", scope: !45, file: !9, line: 44, type: !6)
!54 = !DILocation(line: 44, column: 15, scope: !45)
!55 = !DILocation(line: 44, column: 30, scope: !45)
!56 = !DILocation(line: 44, column: 19, scope: !45)
!57 = !DILocalVariable(name: "test1", scope: !45, file: !9, line: 45, type: !6)
!58 = !DILocation(line: 45, column: 15, scope: !45)
!59 = !DILocation(line: 45, column: 27, scope: !45)
!60 = !DILocation(line: 45, column: 25, scope: !45)
!61 = !DILocation(line: 45, column: 31, scope: !45)
!62 = !DILocation(line: 45, column: 29, scope: !45)
!63 = !DILocation(line: 45, column: 33, scope: !45)
!64 = !DILocalVariable(name: "test2", scope: !45, file: !9, line: 46, type: !6)
!65 = !DILocation(line: 46, column: 15, scope: !45)
!66 = !DILocation(line: 46, column: 27, scope: !45)
!67 = !DILocation(line: 46, column: 25, scope: !45)
!68 = !DILocation(line: 46, column: 31, scope: !45)
!69 = !DILocation(line: 46, column: 29, scope: !45)
!70 = !DILocation(line: 46, column: 33, scope: !45)
!71 = !DILocation(line: 47, column: 35, scope: !45)
!72 = !DILocation(line: 47, column: 30, scope: !45)
!73 = !DILocation(line: 47, column: 12, scope: !45)
!74 = !DILocation(line: 47, column: 68, scope: !45)
!75 = !DILocation(line: 47, column: 63, scope: !45)
!76 = !DILocation(line: 47, column: 45, scope: !45)
!77 = !DILocation(line: 47, column: 42, scope: !45)
!78 = !DILocation(line: 47, column: 5, scope: !45)
!79 = !DILocation(line: 48, column: 1, scope: !45)
!80 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 50, type: !81, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!81 = !DISubroutineType(types: !82)
!82 = !{!7, !7, !83}
!83 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 64)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!85 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!86 = !DILocalVariable(name: "argc", arg: 1, scope: !80, file: !9, line: 50, type: !7)
!87 = !DILocation(line: 50, column: 14, scope: !80)
!88 = !DILocalVariable(name: "argv", arg: 2, scope: !80, file: !9, line: 50, type: !83)
!89 = !DILocation(line: 50, column: 26, scope: !80)
!90 = !DILocation(line: 51, column: 9, scope: !91)
!91 = distinct !DILexicalBlock(scope: !80, file: !9, line: 51, column: 9)
!92 = !DILocation(line: 51, column: 14, scope: !91)
!93 = !DILocation(line: 52, column: 9, scope: !94)
!94 = distinct !DILexicalBlock(scope: !91, file: !9, line: 51, column: 20)
!95 = !DILocalVariable(name: "fibonacci_count", scope: !80, file: !9, line: 55, type: !7)
!96 = !DILocation(line: 55, column: 9, scope: !80)
!97 = !DILocalVariable(name: "i", scope: !98, file: !9, line: 57, type: !7)
!98 = distinct !DILexicalBlock(scope: !80, file: !9, line: 57, column: 5)
!99 = !DILocation(line: 57, column: 14, scope: !98)
!100 = !DILocation(line: 57, column: 21, scope: !101)
!101 = distinct !DILexicalBlock(scope: !98, file: !9, line: 57, column: 5)
!102 = !DILocation(line: 57, column: 25, scope: !101)
!103 = !DILocation(line: 57, column: 23, scope: !101)
!104 = !DILocalVariable(name: "value", scope: !105, file: !9, line: 58, type: !7)
!105 = distinct !DILexicalBlock(scope: !101, file: !9, line: 57, column: 36)
!106 = !DILocation(line: 58, column: 13, scope: !105)
!107 = !DILocation(line: 58, column: 26, scope: !105)
!108 = !DILocation(line: 58, column: 31, scope: !105)
!109 = !DILocation(line: 58, column: 21, scope: !105)
!110 = !DILocation(line: 59, column: 26, scope: !111)
!111 = distinct !DILexicalBlock(scope: !105, file: !9, line: 59, column: 13)
!112 = !DILocation(line: 59, column: 13, scope: !111)
!113 = !DILocation(line: 60, column: 28, scope: !114)
!114 = distinct !DILexicalBlock(scope: !111, file: !9, line: 59, column: 34)
!115 = !DILocation(line: 57, column: 31, scope: !101)
!116 = !DILocation(line: 64, column: 14, scope: !80)
!117 = !DILocation(line: 64, column: 12, scope: !80)
!118 = !DILocation(line: 66, column: 5, scope: !80)
!119 = !DILocation(line: 68, column: 5, scope: !80)
!120 = !DILocation(line: 69, column: 1, scope: !80)

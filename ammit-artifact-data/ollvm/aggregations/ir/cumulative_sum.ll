; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/cumulative_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/cumulative_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp.reg2mem = alloca i1
  %i.reg2mem = alloca i32*
  %cumulative_sum.reg2mem = alloca i32*
  %running_sum.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem36 = alloca i1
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
  store i1 %8, i1* %.reg2mem36
  %switchVar = alloca i32
  store i32 1701625778, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar35 = load i32, i32* %switchVar
  switch i32 %switchVar35, label %switchDefault [
    i32 1701625778, label %first
    i32 980558716, label %originalBB
    i32 -2119000331, label %originalBBpart2
    i32 367458057, label %if.then
    i32 1353310428, label %if.end
    i32 -271636229, label %for.cond
    i32 2008349733, label %for.body
    i32 1424325718, label %originalBB4
    i32 -1964919175, label %originalBBpart223
    i32 -1309515259, label %for.inc
    i32 1977196411, label %originalBB25
    i32 -1761658242, label %originalBBpart233
    i32 -803426137, label %for.end
    i32 -1719461531, label %return
    i32 103463469, label %originalBBalteredBB
    i32 224122403, label %originalBB4alteredBB
    i32 2140725996, label %originalBB25alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload37 = load volatile i1, i1* %.reg2mem36
  %9 = and i1 %.reload, %.reload37
  %10 = xor i1 %.reload, %.reload37
  %11 = or i1 %9, %10
  %12 = or i1 %.reload, %.reload37
  %13 = select i1 %11, i32 980558716, i32 103463469
  store i32 %13, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %running_sum = alloca i32, align 4
  store i32* %running_sum, i32** %running_sum.reg2mem
  %cumulative_sum = alloca i32, align 4
  store i32* %cumulative_sum, i32** %cumulative_sum.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %retval.reload40 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload40, align 4
  %argc.addr.reload42 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload42, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload44 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload44, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload41 = load volatile i32*, i32** %argc.addr.reg2mem
  %14 = load i32, i32* %argc.addr.reload41, align 4, !dbg !22
  %cmp = icmp sle i32 %14, 1, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %15 = load i32, i32* @x
  %16 = load i32, i32* @y
  %17 = sub i32 0, 1
  %18 = add i32 %15, %17
  %19 = sub i32 %15, 1
  %20 = mul i32 %15, %18
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %16, 10
  %24 = and i1 %22, %23
  %25 = xor i1 %22, %23
  %26 = or i1 %24, %25
  %27 = or i1 %22, %23
  %28 = select i1 %26, i32 -2119000331, i32 103463469
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %29 = select i1 %cmp.reload, i32 367458057, i32 1353310428
  store i32 %29, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload39 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload39, align 4, !dbg !25
  store i32 -1719461531, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %running_sum, metadata !27, metadata !DIExpression()), !dbg !28
  %running_sum.reload50 = load volatile i32*, i32** %running_sum.reg2mem
  store i32 0, i32* %running_sum.reload50, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %cumulative_sum, metadata !29, metadata !DIExpression()), !dbg !30
  %cumulative_sum.reload55 = load volatile i32*, i32** %cumulative_sum.reg2mem
  store i32 0, i32* %cumulative_sum.reload55, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %i, metadata !31, metadata !DIExpression()), !dbg !33
  %i.reload62 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload62, align 4, !dbg !33
  store i32 -271636229, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload61 = load volatile i32*, i32** %i.reg2mem
  %30 = load i32, i32* %i.reload61, align 4, !dbg !34
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %31 = load i32, i32* %argc.addr.reload, align 4, !dbg !36
  %cmp1 = icmp slt i32 %30, %31, !dbg !37
  %32 = select i1 %cmp1, i32 2008349733, i32 -803426137
  store i32 %32, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = add i32 %33, -1987354452
  %36 = sub i32 %35, 1
  %37 = sub i32 %36, -1987354452
  %38 = sub i32 %33, 1
  %39 = mul i32 %33, %37
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %34, 10
  %43 = xor i1 %41, true
  %44 = xor i1 %42, true
  %45 = xor i1 false, true
  %46 = and i1 %43, false
  %47 = and i1 %41, %45
  %48 = and i1 %44, false
  %49 = and i1 %42, %45
  %50 = or i1 %46, %47
  %51 = or i1 %48, %49
  %52 = xor i1 %50, %51
  %53 = or i1 %43, %44
  %54 = xor i1 %53, true
  %55 = or i1 false, %45
  %56 = and i1 %54, %55
  %57 = or i1 %52, %56
  %58 = or i1 %41, %42
  %59 = select i1 %57, i32 1424325718, i32 224122403
  store i32 %59, i32* %switchVar
  br label %loopEnd

originalBB4:                                      ; preds = %loopEntry
  %argv.addr.reload43 = load volatile i8***, i8**** %argv.addr.reg2mem
  %60 = load i8**, i8*** %argv.addr.reload43, align 8, !dbg !38
  %i.reload60 = load volatile i32*, i32** %i.reg2mem
  %61 = load i32, i32* %i.reload60, align 4, !dbg !40
  %idxprom = sext i32 %61 to i64, !dbg !38
  %arrayidx = getelementptr inbounds i8*, i8** %60, i64 %idxprom, !dbg !38
  %62 = load i8*, i8** %arrayidx, align 8, !dbg !38
  %call = call i32 @atoi(i8* %62), !dbg !41
  %running_sum.reload49 = load volatile i32*, i32** %running_sum.reg2mem
  %63 = load i32, i32* %running_sum.reload49, align 4, !dbg !42
  %64 = sub i32 0, %call
  %65 = sub i32 %63, %64
  %add = add nsw i32 %63, %call, !dbg !42
  %running_sum.reload48 = load volatile i32*, i32** %running_sum.reg2mem
  store i32 %65, i32* %running_sum.reload48, align 4, !dbg !42
  %running_sum.reload47 = load volatile i32*, i32** %running_sum.reg2mem
  %66 = load i32, i32* %running_sum.reload47, align 4, !dbg !43
  %cumulative_sum.reload54 = load volatile i32*, i32** %cumulative_sum.reg2mem
  %67 = load i32, i32* %cumulative_sum.reload54, align 4, !dbg !44
  %68 = sub i32 0, %66
  %69 = sub i32 %67, %68
  %add2 = add nsw i32 %67, %66, !dbg !44
  %cumulative_sum.reload53 = load volatile i32*, i32** %cumulative_sum.reg2mem
  store i32 %69, i32* %cumulative_sum.reload53, align 4, !dbg !44
  %70 = load i32, i32* @x
  %71 = load i32, i32* @y
  %72 = add i32 %70, 1264150023
  %73 = sub i32 %72, 1
  %74 = sub i32 %73, 1264150023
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
  %96 = select i1 %94, i32 -1964919175, i32 224122403
  store i32 %96, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  store i32 -1309515259, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %97 = load i32, i32* @x
  %98 = load i32, i32* @y
  %99 = sub i32 0, 1
  %100 = add i32 %97, %99
  %101 = sub i32 %97, 1
  %102 = mul i32 %97, %100
  %103 = urem i32 %102, 2
  %104 = icmp eq i32 %103, 0
  %105 = icmp slt i32 %98, 10
  %106 = and i1 %104, %105
  %107 = xor i1 %104, %105
  %108 = or i1 %106, %107
  %109 = or i1 %104, %105
  %110 = select i1 %108, i32 1977196411, i32 2140725996
  store i32 %110, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  %i.reload59 = load volatile i32*, i32** %i.reg2mem
  %111 = load i32, i32* %i.reload59, align 4, !dbg !45
  %112 = sub i32 0, %111
  %113 = sub i32 0, 1
  %114 = add i32 %112, %113
  %115 = sub i32 0, %114
  %inc = add nsw i32 %111, 1, !dbg !45
  %i.reload58 = load volatile i32*, i32** %i.reg2mem
  store i32 %115, i32* %i.reload58, align 4, !dbg !45
  %116 = load i32, i32* @x
  %117 = load i32, i32* @y
  %118 = add i32 %116, -1469572438
  %119 = sub i32 %118, 1
  %120 = sub i32 %119, -1469572438
  %121 = sub i32 %116, 1
  %122 = mul i32 %116, %120
  %123 = urem i32 %122, 2
  %124 = icmp eq i32 %123, 0
  %125 = icmp slt i32 %117, 10
  %126 = and i1 %124, %125
  %127 = xor i1 %124, %125
  %128 = or i1 %126, %127
  %129 = or i1 %124, %125
  %130 = select i1 %128, i32 -1761658242, i32 2140725996
  store i32 %130, i32* %switchVar
  br label %loopEnd

originalBBpart233:                                ; preds = %loopEntry
  store i32 -271636229, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %cumulative_sum.reload52 = load volatile i32*, i32** %cumulative_sum.reg2mem
  %131 = load i32, i32* %cumulative_sum.reload52, align 4, !dbg !46
  store i32 %131, i32* @result, align 4, !dbg !47
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !48
  %retval.reload38 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload38, align 4, !dbg !49
  store i32 -1719461531, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %132 = load i32, i32* %retval.reload, align 4, !dbg !50
  ret i32 %132, !dbg !50

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %running_sumalteredBB = alloca i32, align 4
  %cumulative_sumalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !51, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !57, metadata !DIExpression()), !dbg !21
  %133 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %133, 1, !dbg !24
  store i32 980558716, i32* %switchVar
  br label %loopEnd

originalBB4alteredBB:                             ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %134 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !38
  %i.reload57 = load volatile i32*, i32** %i.reg2mem
  %135 = load i32, i32* %i.reload57, align 4, !dbg !40
  %idxpromalteredBB = sext i32 %135 to i64, !dbg !38
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %134, i64 %idxpromalteredBB, !dbg !38
  %136 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !38
  %callalteredBB = call i32 @atoi(i8* %136), !dbg !41
  %running_sum.reload46 = load volatile i32*, i32** %running_sum.reg2mem
  %137 = load i32, i32* %running_sum.reload46, align 4, !dbg !42
  %138 = sub i32 0, %137
  %139 = add i32 0, %138
  %_ = sub i32 0, %137
  %140 = sub i32 0, %callalteredBB
  %141 = sub i32 %139, %140
  %gen = add i32 %139, %callalteredBB
  %142 = sub i32 0, %callalteredBB
  %143 = add i32 %137, %142
  %_5 = sub i32 %137, %callalteredBB
  %gen6 = mul i32 %143, %callalteredBB
  %_7 = shl i32 %137, %callalteredBB
  %144 = add i32 %137, -1162129193
  %145 = sub i32 %144, %callalteredBB
  %146 = sub i32 %145, -1162129193
  %_8 = sub i32 %137, %callalteredBB
  %gen9 = mul i32 %146, %callalteredBB
  %147 = sub i32 %137, 1406385622
  %148 = sub i32 %147, %callalteredBB
  %149 = add i32 %148, 1406385622
  %_10 = sub i32 %137, %callalteredBB
  %gen11 = mul i32 %149, %callalteredBB
  %150 = add i32 %137, 100507578
  %151 = sub i32 %150, %callalteredBB
  %152 = sub i32 %151, 100507578
  %_12 = sub i32 %137, %callalteredBB
  %gen13 = mul i32 %152, %callalteredBB
  %153 = sub i32 0, %137
  %154 = add i32 0, %153
  %_14 = sub i32 0, %137
  %155 = add i32 %154, 151101144
  %156 = add i32 %155, %callalteredBB
  %157 = sub i32 %156, 151101144
  %gen15 = add i32 %154, %callalteredBB
  %_16 = shl i32 %137, %callalteredBB
  %158 = sub i32 0, %137
  %159 = sub i32 0, %callalteredBB
  %160 = add i32 %158, %159
  %161 = sub i32 0, %160
  %addalteredBB = add nsw i32 %137, %callalteredBB, !dbg !42
  %running_sum.reload45 = load volatile i32*, i32** %running_sum.reg2mem
  store i32 %161, i32* %running_sum.reload45, align 4, !dbg !42
  %running_sum.reload = load volatile i32*, i32** %running_sum.reg2mem
  %162 = load i32, i32* %running_sum.reload, align 4, !dbg !43
  %cumulative_sum.reload51 = load volatile i32*, i32** %cumulative_sum.reg2mem
  %163 = load i32, i32* %cumulative_sum.reload51, align 4, !dbg !44
  %164 = sub i32 0, %163
  %165 = add i32 0, %164
  %_17 = sub i32 0, %163
  %166 = add i32 %165, -1791136465
  %167 = add i32 %166, %162
  %168 = sub i32 %167, -1791136465
  %gen18 = add i32 %165, %162
  %_19 = shl i32 %163, %162
  %169 = sub i32 %163, -1530895900
  %170 = sub i32 %169, %162
  %171 = add i32 %170, -1530895900
  %_20 = sub i32 %163, %162
  %gen21 = mul i32 %171, %162
  %172 = add i32 %163, 893588168
  %173 = add i32 %172, %162
  %174 = sub i32 %173, 893588168
  %add2alteredBB = add nsw i32 %163, %162, !dbg !44
  %cumulative_sum.reload = load volatile i32*, i32** %cumulative_sum.reg2mem
  store i32 %174, i32* %cumulative_sum.reload, align 4, !dbg !44
  store i32 1424325718, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  %i.reload56 = load volatile i32*, i32** %i.reg2mem
  %175 = load i32, i32* %i.reload56, align 4, !dbg !45
  %176 = add i32 %175, -754844727
  %177 = sub i32 %176, 1
  %178 = sub i32 %177, -754844727
  %_26 = sub i32 %175, 1
  %gen27 = mul i32 %178, 1
  %179 = add i32 0, 1948813294
  %180 = sub i32 %179, %175
  %181 = sub i32 %180, 1948813294
  %_28 = sub i32 0, %175
  %182 = add i32 %181, 2043432538
  %183 = add i32 %182, 1
  %184 = sub i32 %183, 2043432538
  %gen29 = add i32 %181, 1
  %185 = sub i32 0, -856786184
  %186 = sub i32 %185, %175
  %187 = add i32 %186, -856786184
  %_30 = sub i32 0, %175
  %188 = sub i32 %187, -1460856628
  %189 = add i32 %188, 1
  %190 = add i32 %189, -1460856628
  %gen31 = add i32 %187, 1
  %191 = add i32 %175, 1120238477
  %192 = add i32 %191, 1
  %193 = sub i32 %192, 1120238477
  %incalteredBB = add nsw i32 %175, 1, !dbg !45
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %193, i32* %i.reload, align 4, !dbg !45
  store i32 1977196411, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB25alteredBB, %originalBB4alteredBB, %originalBBalteredBB, %for.end, %originalBBpart233, %originalBB25, %for.inc, %originalBBpart223, %originalBB4, %for.body, %for.cond, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/cumulative_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/cumulative_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!19 = !DILocation(line: 26, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 26, type: !15)
!21 = !DILocation(line: 26, column: 26, scope: !12)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 14, scope: !23)
!25 = !DILocation(line: 28, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 20)
!27 = !DILocalVariable(name: "running_sum", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocalVariable(name: "cumulative_sum", scope: !12, file: !6, line: 32, type: !7)
!30 = !DILocation(line: 32, column: 9, scope: !12)
!31 = !DILocalVariable(name: "i", scope: !32, file: !6, line: 34, type: !7)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!33 = !DILocation(line: 34, column: 14, scope: !32)
!34 = !DILocation(line: 34, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !32, file: !6, line: 34, column: 5)
!36 = !DILocation(line: 34, column: 25, scope: !35)
!37 = !DILocation(line: 34, column: 23, scope: !35)
!38 = !DILocation(line: 35, column: 29, scope: !39)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 34, column: 36)
!40 = !DILocation(line: 35, column: 34, scope: !39)
!41 = !DILocation(line: 35, column: 24, scope: !39)
!42 = !DILocation(line: 35, column: 21, scope: !39)
!43 = !DILocation(line: 36, column: 27, scope: !39)
!44 = !DILocation(line: 36, column: 24, scope: !39)
!45 = !DILocation(line: 34, column: 31, scope: !35)
!46 = !DILocation(line: 39, column: 14, scope: !12)
!47 = !DILocation(line: 39, column: 12, scope: !12)
!48 = !DILocation(line: 41, column: 5, scope: !12)
!49 = !DILocation(line: 43, column: 5, scope: !12)
!50 = !DILocation(line: 44, column: 1, scope: !12)
!51 = !DILocalVariable(name: "argc", arg: 1, scope: !52, file: !6, line: 26, type: !7)
!52 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !53, retainedNodes: !4)
!53 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !54, splitDebugInlining: false, nameTableKind: None)
!54 = !{!55}
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(name: "result", scope: !53, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!57 = !DILocalVariable(name: "argv", arg: 2, scope: !52, file: !6, line: 26, type: !15)

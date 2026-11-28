; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/odd_bits_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/odd_bits_count.c"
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
  %odd_count.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem24 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, 820822207
  %3 = sub i32 %2, 1
  %4 = add i32 %3, 820822207
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem24
  %switchVar = alloca i32
  store i32 -666708287, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar23 = load i32, i32* %switchVar
  switch i32 %switchVar23, label %switchDefault [
    i32 -666708287, label %first
    i32 -400384715, label %originalBB
    i32 -928785472, label %originalBBpart2
    i32 -596397683, label %if.then
    i32 -612529809, label %originalBB8
    i32 1966983002, label %originalBBpart210
    i32 2038939790, label %if.end
    i32 -2987602, label %for.cond
    i32 98079578, label %for.body
    i32 327780470, label %if.then4
    i32 571401590, label %if.end5
    i32 337709178, label %for.inc
    i32 2063862249, label %originalBB12
    i32 317378880, label %originalBBpart221
    i32 599726749, label %for.end
    i32 -1504228580, label %return
    i32 -1258255481, label %originalBBalteredBB
    i32 1461242310, label %originalBB8alteredBB
    i32 -500483212, label %originalBB12alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload25 = load volatile i1, i1* %.reg2mem24
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload25, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, true
  %16 = and i1 %.reload25, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload25
  %26 = select i1 %24, i32 -400384715, i32 -1258255481
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %odd_count = alloca i32, align 4
  store i32* %odd_count, i32** %odd_count.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %bits = alloca i32, align 4
  store i32* %bits, i32** %bits.reg2mem
  %retval.reload29 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload29, align 4
  %argc.addr.reload31 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload31, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload32 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload32, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload30 = load volatile i32*, i32** %argc.addr.reg2mem
  %27 = load i32, i32* %argc.addr.reload30, align 4, !dbg !22
  %cmp = icmp sle i32 %27, 1, !dbg !24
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
  %41 = select i1 %39, i32 -928785472, i32 -1258255481
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %42 = select i1 %cmp.reload, i32 -596397683, i32 2038939790
  store i32 %42, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 %43, 1023190418
  %46 = sub i32 %45, 1
  %47 = add i32 %46, 1023190418
  %48 = sub i32 %43, 1
  %49 = mul i32 %43, %47
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %44, 10
  %53 = and i1 %51, %52
  %54 = xor i1 %51, %52
  %55 = or i1 %53, %54
  %56 = or i1 %51, %52
  %57 = select i1 %55, i32 -612529809, i32 1461242310
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBB8:                                      ; preds = %loopEntry
  %retval.reload28 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload28, align 4, !dbg !25
  %58 = load i32, i32* @x
  %59 = load i32, i32* @y
  %60 = sub i32 0, 1
  %61 = add i32 %58, %60
  %62 = sub i32 %58, 1
  %63 = mul i32 %58, %61
  %64 = urem i32 %63, 2
  %65 = icmp eq i32 %64, 0
  %66 = icmp slt i32 %59, 10
  %67 = and i1 %65, %66
  %68 = xor i1 %65, %66
  %69 = or i1 %67, %68
  %70 = or i1 %65, %66
  %71 = select i1 %69, i32 1966983002, i32 1461242310
  store i32 %71, i32* %switchVar
  br label %loopEnd

originalBBpart210:                                ; preds = %loopEntry
  store i32 -1504228580, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %odd_count, metadata !27, metadata !DIExpression()), !dbg !28
  %odd_count.reload35 = load volatile i32*, i32** %odd_count.reg2mem
  store i32 0, i32* %odd_count.reload35, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  %i.reload41 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload41, align 4, !dbg !31
  store i32 -2987602, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload40 = load volatile i32*, i32** %i.reg2mem
  %72 = load i32, i32* %i.reload40, align 4, !dbg !32
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %73 = load i32, i32* %argc.addr.reload, align 4, !dbg !34
  %cmp1 = icmp slt i32 %72, %73, !dbg !35
  %74 = select i1 %cmp1, i32 98079578, i32 599726749
  store i32 %74, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !36, metadata !DIExpression()), !dbg !38
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %75 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !39
  %i.reload39 = load volatile i32*, i32** %i.reg2mem
  %76 = load i32, i32* %i.reload39, align 4, !dbg !40
  %idxprom = sext i32 %76 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %75, i64 %idxprom, !dbg !39
  %77 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %77), !dbg !41
  %value.reload42 = load volatile i32*, i32** %value.reg2mem
  store i32 %call, i32* %value.reload42, align 4, !dbg !38
  call void @llvm.dbg.declare(metadata i32* %bits, metadata !42, metadata !DIExpression()), !dbg !43
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %78 = load i32, i32* %value.reload, align 4, !dbg !44
  %call2 = call i32 @bitcount(i32 %78), !dbg !45
  %bits.reload43 = load volatile i32*, i32** %bits.reg2mem
  store i32 %call2, i32* %bits.reload43, align 4, !dbg !43
  %bits.reload = load volatile i32*, i32** %bits.reg2mem
  %79 = load i32, i32* %bits.reload, align 4, !dbg !46
  %rem = srem i32 %79, 2, !dbg !48
  %cmp3 = icmp eq i32 %rem, 1, !dbg !49
  %80 = select i1 %cmp3, i32 327780470, i32 571401590
  store i32 %80, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %odd_count.reload34 = load volatile i32*, i32** %odd_count.reg2mem
  %81 = load i32, i32* %odd_count.reload34, align 4, !dbg !50
  %82 = sub i32 0, %81
  %83 = sub i32 0, 1
  %84 = add i32 %82, %83
  %85 = sub i32 0, %84
  %inc = add nsw i32 %81, 1, !dbg !50
  %odd_count.reload33 = load volatile i32*, i32** %odd_count.reg2mem
  store i32 %85, i32* %odd_count.reload33, align 4, !dbg !50
  store i32 571401590, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  store i32 337709178, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %86 = load i32, i32* @x
  %87 = load i32, i32* @y
  %88 = add i32 %86, -891884618
  %89 = sub i32 %88, 1
  %90 = sub i32 %89, -891884618
  %91 = sub i32 %86, 1
  %92 = mul i32 %86, %90
  %93 = urem i32 %92, 2
  %94 = icmp eq i32 %93, 0
  %95 = icmp slt i32 %87, 10
  %96 = and i1 %94, %95
  %97 = xor i1 %94, %95
  %98 = or i1 %96, %97
  %99 = or i1 %94, %95
  %100 = select i1 %98, i32 2063862249, i32 -500483212
  store i32 %100, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  %i.reload38 = load volatile i32*, i32** %i.reg2mem
  %101 = load i32, i32* %i.reload38, align 4, !dbg !52
  %102 = add i32 %101, 1090702868
  %103 = add i32 %102, 1
  %104 = sub i32 %103, 1090702868
  %inc6 = add nsw i32 %101, 1, !dbg !52
  %i.reload37 = load volatile i32*, i32** %i.reg2mem
  store i32 %104, i32* %i.reload37, align 4, !dbg !52
  %105 = load i32, i32* @x
  %106 = load i32, i32* @y
  %107 = add i32 %105, -1392799742
  %108 = sub i32 %107, 1
  %109 = sub i32 %108, -1392799742
  %110 = sub i32 %105, 1
  %111 = mul i32 %105, %109
  %112 = urem i32 %111, 2
  %113 = icmp eq i32 %112, 0
  %114 = icmp slt i32 %106, 10
  %115 = xor i1 %113, true
  %116 = xor i1 %114, true
  %117 = xor i1 true, true
  %118 = and i1 %115, true
  %119 = and i1 %113, %117
  %120 = and i1 %116, true
  %121 = and i1 %114, %117
  %122 = or i1 %118, %119
  %123 = or i1 %120, %121
  %124 = xor i1 %122, %123
  %125 = or i1 %115, %116
  %126 = xor i1 %125, true
  %127 = or i1 true, %117
  %128 = and i1 %126, %127
  %129 = or i1 %124, %128
  %130 = or i1 %113, %114
  %131 = select i1 %129, i32 317378880, i32 -500483212
  store i32 %131, i32* %switchVar
  br label %loopEnd

originalBBpart221:                                ; preds = %loopEntry
  store i32 -2987602, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %odd_count.reload = load volatile i32*, i32** %odd_count.reg2mem
  %132 = load i32, i32* %odd_count.reload, align 4, !dbg !53
  store i32 %132, i32* @result, align 4, !dbg !54
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !55
  %retval.reload27 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload27, align 4, !dbg !56
  store i32 -1504228580, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload26 = load volatile i32*, i32** %retval.reg2mem
  %133 = load i32, i32* %retval.reload26, align 4, !dbg !57
  ret i32 %133, !dbg !57

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %odd_countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  %bitsalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !58, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !64, metadata !DIExpression()), !dbg !21
  %134 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %134, 1, !dbg !24
  store i32 -400384715, i32* %switchVar
  br label %loopEnd

originalBB8alteredBB:                             ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload, align 4, !dbg !25
  store i32 -612529809, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  %i.reload36 = load volatile i32*, i32** %i.reg2mem
  %135 = load i32, i32* %i.reload36, align 4, !dbg !52
  %136 = sub i32 %135, 791084883
  %137 = sub i32 %136, 1
  %138 = add i32 %137, 791084883
  %_ = sub i32 %135, 1
  %gen = mul i32 %138, 1
  %_13 = shl i32 %135, 1
  %139 = sub i32 0, -1641127370
  %140 = sub i32 %139, %135
  %141 = add i32 %140, -1641127370
  %_14 = sub i32 0, %135
  %142 = sub i32 0, 1
  %143 = sub i32 %141, %142
  %gen15 = add i32 %141, 1
  %144 = sub i32 %135, 1054287991
  %145 = sub i32 %144, 1
  %146 = add i32 %145, 1054287991
  %_16 = sub i32 %135, 1
  %gen17 = mul i32 %146, 1
  %147 = add i32 %135, 1372906463
  %148 = sub i32 %147, 1
  %149 = sub i32 %148, 1372906463
  %_18 = sub i32 %135, 1
  %gen19 = mul i32 %149, 1
  %150 = sub i32 0, 1
  %151 = sub i32 %135, %150
  %inc6alteredBB = add nsw i32 %135, 1, !dbg !52
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %151, i32* %i.reload, align 4, !dbg !52
  store i32 2063862249, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB12alteredBB, %originalBB8alteredBB, %originalBBalteredBB, %for.end, %originalBBpart221, %originalBB12, %for.inc, %if.end5, %if.then4, %for.body, %for.cond, %if.end, %originalBBpart210, %originalBB8, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @bitcount(i32 %n) #0 !dbg !65 {
entry:
  %n.addr = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !68, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.declare(metadata i32* %count, metadata !70, metadata !DIExpression()), !dbg !71
  store i32 0, i32* %count, align 4, !dbg !71
  %switchVar = alloca i32
  store i32 -638893099, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -638893099, label %while.cond
    i32 -2021833355, label %while.body
    i32 -1509569485, label %while.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32, i32* %n.addr, align 4, !dbg !72
  %tobool = icmp ne i32 %0, 0, !dbg !73
  %1 = select i1 %tobool, i32 -2021833355, i32 -1509569485
  store i32 %1, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !74
  %3 = xor i32 1, -1
  %4 = xor i32 %2, %3
  %5 = and i32 %4, %2
  %and = and i32 %2, 1, !dbg !76
  %6 = load i32, i32* %count, align 4, !dbg !77
  %7 = sub i32 0, %5
  %8 = sub i32 %6, %7
  %add = add nsw i32 %6, %5, !dbg !77
  store i32 %8, i32* %count, align 4, !dbg !77
  %9 = load i32, i32* %n.addr, align 4, !dbg !78
  %shr = ashr i32 %9, 1, !dbg !78
  store i32 %shr, i32* %n.addr, align 4, !dbg !78
  store i32 -638893099, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %10 = load i32, i32* %count, align 4, !dbg !79
  ret i32 %10, !dbg !80

loopEnd:                                          ; preds = %while.body, %while.cond, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/odd_bits_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/odd_bits_count.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "odd_count", scope: !12, file: !6, line: 36, type: !7)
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
!50 = !DILocation(line: 42, column: 22, scope: !51)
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

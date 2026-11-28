; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/repeated_digits.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/repeated_digits.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @has_repeated_digits(i32 %n) #0 !dbg !12 {
entry:
  %cmp.reg2mem = alloca i1
  %digit.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %seen.reg2mem = alloca [10 x i32]*
  %n.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem18 = alloca i1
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
  store i1 %8, i1* %.reg2mem18
  %switchVar = alloca i32
  store i32 -142235939, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar17 = load i32, i32* %switchVar
  switch i32 %switchVar17, label %switchDefault [
    i32 -142235939, label %first
    i32 1290852013, label %originalBB
    i32 270463941, label %originalBBpart2
    i32 1695737011, label %if.then
    i32 1211430687, label %if.end
    i32 1261509628, label %originalBB9
    i32 -1664824308, label %originalBBpart211
    i32 -1834603863, label %for.cond
    i32 1980297569, label %for.body
    i32 -531751958, label %for.inc
    i32 -1795904897, label %for.end
    i32 921369490, label %originalBB13
    i32 -183201377, label %originalBBpart215
    i32 -1669511151, label %while.cond
    i32 481591434, label %while.body
    i32 932189511, label %if.then5
    i32 -745828126, label %if.end6
    i32 1159809014, label %while.end
    i32 -1346143652, label %return
    i32 -1610379470, label %originalBBalteredBB
    i32 1427118536, label %originalBB9alteredBB
    i32 -1744375313, label %originalBB13alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload19 = load volatile i1, i1* %.reg2mem18
  %9 = and i1 %.reload, %.reload19
  %10 = xor i1 %.reload, %.reload19
  %11 = or i1 %9, %10
  %12 = or i1 %.reload, %.reload19
  %13 = select i1 %11, i32 1290852013, i32 -1610379470
  store i32 %13, i32* %switchVar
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
  %n.addr.reload28 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %n, i32* %n.addr.reload28, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %n.addr.reload27 = load volatile i32*, i32** %n.addr.reg2mem
  %14 = load i32, i32* %n.addr.reload27, align 4, !dbg !17
  %cmp = icmp slt i32 %14, 0, !dbg !19
  store i1 %cmp, i1* %cmp.reg2mem
  %15 = load i32, i32* @x
  %16 = load i32, i32* @y
  %17 = add i32 %15, 527389945
  %18 = sub i32 %17, 1
  %19 = sub i32 %18, 527389945
  %20 = sub i32 %15, 1
  %21 = mul i32 %15, %19
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %16, 10
  %25 = and i1 %23, %24
  %26 = xor i1 %23, %24
  %27 = or i1 %25, %26
  %28 = or i1 %23, %24
  %29 = select i1 %27, i32 270463941, i32 -1610379470
  store i32 %29, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %30 = select i1 %cmp.reload, i32 1695737011, i32 1211430687
  store i32 %30, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %n.addr.reload26 = load volatile i32*, i32** %n.addr.reg2mem
  %31 = load i32, i32* %n.addr.reload26, align 4, !dbg !20
  %32 = sub i32 0, 663736479
  %33 = sub i32 %32, %31
  %34 = add i32 %33, 663736479
  %sub = sub nsw i32 0, %31, !dbg !22
  %n.addr.reload25 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %34, i32* %n.addr.reload25, align 4, !dbg !23
  store i32 1211430687, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata [10 x i32]* %seen, metadata !24, metadata !DIExpression()), !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  %35 = load i32, i32* @x
  %36 = load i32, i32* @y
  %37 = sub i32 0, 1
  %38 = add i32 %35, %37
  %39 = sub i32 %35, 1
  %40 = mul i32 %35, %38
  %41 = urem i32 %40, 2
  %42 = icmp eq i32 %41, 0
  %43 = icmp slt i32 %36, 10
  %44 = and i1 %42, %43
  %45 = xor i1 %42, %43
  %46 = or i1 %44, %45
  %47 = or i1 %42, %43
  %48 = select i1 %46, i32 1261509628, i32 1427118536
  store i32 %48, i32* %switchVar
  br label %loopEnd

originalBB9:                                      ; preds = %loopEntry
  %i.reload35 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload35, align 4, !dbg !31
  %49 = load i32, i32* @x
  %50 = load i32, i32* @y
  %51 = add i32 %49, 1217496208
  %52 = sub i32 %51, 1
  %53 = sub i32 %52, 1217496208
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
  %75 = select i1 %73, i32 -1664824308, i32 1427118536
  store i32 %75, i32* %switchVar
  br label %loopEnd

originalBBpart211:                                ; preds = %loopEntry
  store i32 -1834603863, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload34 = load volatile i32*, i32** %i.reg2mem
  %76 = load i32, i32* %i.reload34, align 4, !dbg !32
  %cmp1 = icmp slt i32 %76, 10, !dbg !34
  %77 = select i1 %cmp1, i32 1980297569, i32 -1795904897
  store i32 %77, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %i.reload33 = load volatile i32*, i32** %i.reg2mem
  %78 = load i32, i32* %i.reload33, align 4, !dbg !35
  %idxprom = sext i32 %78 to i64, !dbg !37
  %seen.reload30 = load volatile [10 x i32]*, [10 x i32]** %seen.reg2mem
  %arrayidx = getelementptr inbounds [10 x i32], [10 x i32]* %seen.reload30, i64 0, i64 %idxprom, !dbg !37
  store i32 0, i32* %arrayidx, align 4, !dbg !38
  store i32 -531751958, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload32 = load volatile i32*, i32** %i.reg2mem
  %79 = load i32, i32* %i.reload32, align 4, !dbg !39
  %80 = sub i32 %79, -90266864
  %81 = add i32 %80, 1
  %82 = add i32 %81, -90266864
  %inc = add nsw i32 %79, 1, !dbg !39
  %i.reload31 = load volatile i32*, i32** %i.reg2mem
  store i32 %82, i32* %i.reload31, align 4, !dbg !39
  store i32 -1834603863, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %83 = load i32, i32* @x
  %84 = load i32, i32* @y
  %85 = add i32 %83, 1082557355
  %86 = sub i32 %85, 1
  %87 = sub i32 %86, 1082557355
  %88 = sub i32 %83, 1
  %89 = mul i32 %83, %87
  %90 = urem i32 %89, 2
  %91 = icmp eq i32 %90, 0
  %92 = icmp slt i32 %84, 10
  %93 = xor i1 %91, true
  %94 = xor i1 %92, true
  %95 = xor i1 true, true
  %96 = and i1 %93, true
  %97 = and i1 %91, %95
  %98 = and i1 %94, true
  %99 = and i1 %92, %95
  %100 = or i1 %96, %97
  %101 = or i1 %98, %99
  %102 = xor i1 %100, %101
  %103 = or i1 %93, %94
  %104 = xor i1 %103, true
  %105 = or i1 true, %95
  %106 = and i1 %104, %105
  %107 = or i1 %102, %106
  %108 = or i1 %91, %92
  %109 = select i1 %107, i32 921369490, i32 -1744375313
  store i32 %109, i32* %switchVar
  br label %loopEnd

originalBB13:                                     ; preds = %loopEntry
  %110 = load i32, i32* @x
  %111 = load i32, i32* @y
  %112 = sub i32 %110, 168157837
  %113 = sub i32 %112, 1
  %114 = add i32 %113, 168157837
  %115 = sub i32 %110, 1
  %116 = mul i32 %110, %114
  %117 = urem i32 %116, 2
  %118 = icmp eq i32 %117, 0
  %119 = icmp slt i32 %111, 10
  %120 = and i1 %118, %119
  %121 = xor i1 %118, %119
  %122 = or i1 %120, %121
  %123 = or i1 %118, %119
  %124 = select i1 %122, i32 -183201377, i32 -1744375313
  store i32 %124, i32* %switchVar
  br label %loopEnd

originalBBpart215:                                ; preds = %loopEntry
  store i32 -1669511151, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %n.addr.reload24 = load volatile i32*, i32** %n.addr.reg2mem
  %125 = load i32, i32* %n.addr.reload24, align 4, !dbg !40
  %cmp2 = icmp sgt i32 %125, 0, !dbg !41
  %126 = select i1 %cmp2, i32 481591434, i32 1159809014
  store i32 %126, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !42, metadata !DIExpression()), !dbg !44
  %n.addr.reload23 = load volatile i32*, i32** %n.addr.reg2mem
  %127 = load i32, i32* %n.addr.reload23, align 4, !dbg !45
  %rem = srem i32 %127, 10, !dbg !46
  %digit.reload37 = load volatile i32*, i32** %digit.reg2mem
  store i32 %rem, i32* %digit.reload37, align 4, !dbg !44
  %digit.reload36 = load volatile i32*, i32** %digit.reg2mem
  %128 = load i32, i32* %digit.reload36, align 4, !dbg !47
  %idxprom3 = sext i32 %128 to i64, !dbg !49
  %seen.reload29 = load volatile [10 x i32]*, [10 x i32]** %seen.reg2mem
  %arrayidx4 = getelementptr inbounds [10 x i32], [10 x i32]* %seen.reload29, i64 0, i64 %idxprom3, !dbg !49
  %129 = load i32, i32* %arrayidx4, align 4, !dbg !49
  %tobool = icmp ne i32 %129, 0, !dbg !49
  %130 = select i1 %tobool, i32 932189511, i32 -745828126
  store i32 %130, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %retval.reload21 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload21, align 4, !dbg !50
  store i32 -1346143652, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  %digit.reload = load volatile i32*, i32** %digit.reg2mem
  %131 = load i32, i32* %digit.reload, align 4, !dbg !52
  %idxprom7 = sext i32 %131 to i64, !dbg !53
  %seen.reload = load volatile [10 x i32]*, [10 x i32]** %seen.reg2mem
  %arrayidx8 = getelementptr inbounds [10 x i32], [10 x i32]* %seen.reload, i64 0, i64 %idxprom7, !dbg !53
  store i32 1, i32* %arrayidx8, align 4, !dbg !54
  %n.addr.reload22 = load volatile i32*, i32** %n.addr.reg2mem
  %132 = load i32, i32* %n.addr.reload22, align 4, !dbg !55
  %div = sdiv i32 %132, 10, !dbg !55
  %n.addr.reload = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %div, i32* %n.addr.reload, align 4, !dbg !55
  store i32 -1669511151, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %retval.reload20 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload20, align 4, !dbg !56
  store i32 -1346143652, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %133 = load i32, i32* %retval.reload, align 4, !dbg !57
  ret i32 %133, !dbg !57

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %n.addralteredBB = alloca i32, align 4
  %seenalteredBB = alloca [10 x i32], align 16
  %ialteredBB = alloca i32, align 4
  %digitalteredBB = alloca i32, align 4
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !58, metadata !DIExpression()), !dbg !16
  %134 = load i32, i32* %n.addralteredBB, align 4, !dbg !17
  %cmpalteredBB = icmp slt i32 %134, 0, !dbg !19
  store i32 1290852013, i32* %switchVar
  br label %loopEnd

originalBB9alteredBB:                             ; preds = %loopEntry
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload, align 4, !dbg !31
  store i32 1261509628, i32* %switchVar
  br label %loopEnd

originalBB13alteredBB:                            ; preds = %loopEntry
  store i32 921369490, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB13alteredBB, %originalBB9alteredBB, %originalBBalteredBB, %while.end, %if.end6, %if.then5, %while.body, %while.cond, %originalBBpart215, %originalBB13, %for.end, %for.inc, %for.body, %for.cond, %originalBBpart211, %originalBB9, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !64 {
entry:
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
  store i32 2135192045, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 2135192045, label %first
    i32 679278472, label %if.then
    i32 864469557, label %if.end
    i32 -509830839, label %for.cond
    i32 491225995, label %for.body
    i32 -1162889319, label %if.then3
    i32 1895754651, label %if.end4
    i32 -85366920, label %for.inc
    i32 31583238, label %for.end
    i32 -831196169, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !76
  %1 = select i1 %cmp, i32 679278472, i32 864469557
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !77
  store i32 -831196169, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !79, metadata !DIExpression()), !dbg !80
  store i32 0, i32* %count, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata i32* %i, metadata !81, metadata !DIExpression()), !dbg !83
  store i32 1, i32* %i, align 4, !dbg !83
  store i32 -509830839, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !84
  %3 = load i32, i32* %argc.addr, align 4, !dbg !86
  %cmp1 = icmp slt i32 %2, %3, !dbg !87
  %4 = select i1 %cmp1, i32 491225995, i32 31583238
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !88, metadata !DIExpression()), !dbg !90
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !91
  %6 = load i32, i32* %i, align 4, !dbg !92
  %idxprom = sext i32 %6 to i64, !dbg !91
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !91
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !91
  %call = call i32 @atoi(i8* %7), !dbg !93
  store i32 %call, i32* %value, align 4, !dbg !90
  %8 = load i32, i32* %value, align 4, !dbg !94
  %call2 = call i32 @has_repeated_digits(i32 %8), !dbg !96
  %tobool = icmp ne i32 %call2, 0, !dbg !96
  %9 = select i1 %tobool, i32 -1162889319, i32 1895754651
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32, i32* %count, align 4, !dbg !97
  %11 = sub i32 0, 1
  %12 = sub i32 %10, %11
  %inc = add nsw i32 %10, 1, !dbg !97
  store i32 %12, i32* %count, align 4, !dbg !97
  store i32 1895754651, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -85366920, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %13 = load i32, i32* %i, align 4, !dbg !99
  %14 = sub i32 0, %13
  %15 = sub i32 0, 1
  %16 = add i32 %14, %15
  %17 = sub i32 0, %16
  %inc5 = add nsw i32 %13, 1, !dbg !99
  store i32 %17, i32* %i, align 4, !dbg !99
  store i32 -509830839, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %18 = load i32, i32* %count, align 4, !dbg !100
  store i32 %18, i32* @result, align 4, !dbg !101
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !102
  store i32 0, i32* %retval, align 4, !dbg !103
  store i32 -831196169, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %19 = load i32, i32* %retval, align 4, !dbg !104
  ret i32 %19, !dbg !104

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end4, %if.then3, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/repeated_digits.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/repeated_digits.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "has_repeated_digits", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 29, scope: !12)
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
!59 = distinct !DISubprogram(name: "has_repeated_digits", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !60, retainedNodes: !4)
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
!94 = !DILocation(line: 50, column: 33, scope: !95)
!95 = distinct !DILexicalBlock(scope: !89, file: !6, line: 50, column: 13)
!96 = !DILocation(line: 50, column: 13, scope: !95)
!97 = !DILocation(line: 51, column: 18, scope: !98)
!98 = distinct !DILexicalBlock(scope: !95, file: !6, line: 50, column: 41)
!99 = !DILocation(line: 48, column: 31, scope: !85)
!100 = !DILocation(line: 56, column: 14, scope: !64)
!101 = !DILocation(line: 56, column: 12, scope: !64)
!102 = !DILocation(line: 58, column: 5, scope: !64)
!103 = !DILocation(line: 60, column: 5, scope: !64)
!104 = !DILocation(line: 61, column: 1, scope: !64)

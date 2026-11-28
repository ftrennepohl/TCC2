; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/largest_prime.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/largest_prime.c"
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
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1605851212, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar16 = load i32, i32* %switchVar
  switch i32 %switchVar16, label %switchDefault [
    i32 1605851212, label %first
    i32 -1486305067, label %if.then
    i32 -2128977655, label %if.end
    i32 100921421, label %if.then2
    i32 330705043, label %originalBB
    i32 -1046725573, label %originalBBpart2
    i32 -17037833, label %if.end3
    i32 1010008056, label %if.then5
    i32 -1513610318, label %if.end6
    i32 14418965, label %for.cond
    i32 -1359252076, label %for.body
    i32 981676580, label %if.then10
    i32 -1647696099, label %if.end11
    i32 1147759735, label %for.inc
    i32 -894240986, label %for.end
    i32 2106428313, label %originalBB12
    i32 -1634705339, label %originalBBpart214
    i32 -1418822550, label %return
    i32 -1067853302, label %originalBBalteredBB
    i32 -1461277227, label %originalBB12alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !19
  %1 = select i1 %cmp, i32 -1486305067, i32 -2128977655
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 -1418822550, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1 = icmp eq i32 %2, 2, !dbg !24
  %3 = select i1 %cmp1, i32 100921421, i32 -17037833
  store i32 %3, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  %4 = load i32, i32* @x
  %5 = load i32, i32* @y
  %6 = sub i32 %4, 1641539369
  %7 = sub i32 %6, 1
  %8 = add i32 %7, 1641539369
  %9 = sub i32 %4, 1
  %10 = mul i32 %4, %8
  %11 = urem i32 %10, 2
  %12 = icmp eq i32 %11, 0
  %13 = icmp slt i32 %5, 10
  %14 = and i1 %12, %13
  %15 = xor i1 %12, %13
  %16 = or i1 %14, %15
  %17 = or i1 %12, %13
  %18 = select i1 %16, i32 330705043, i32 -1067853302
  store i32 %18, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  %19 = load i32, i32* @x
  %20 = load i32, i32* @y
  %21 = add i32 %19, 338806945
  %22 = sub i32 %21, 1
  %23 = sub i32 %22, 338806945
  %24 = sub i32 %19, 1
  %25 = mul i32 %19, %23
  %26 = urem i32 %25, 2
  %27 = icmp eq i32 %26, 0
  %28 = icmp slt i32 %20, 10
  %29 = xor i1 %27, true
  %30 = xor i1 %28, true
  %31 = xor i1 true, true
  %32 = and i1 %29, true
  %33 = and i1 %27, %31
  %34 = and i1 %30, true
  %35 = and i1 %28, %31
  %36 = or i1 %32, %33
  %37 = or i1 %34, %35
  %38 = xor i1 %36, %37
  %39 = or i1 %29, %30
  %40 = xor i1 %39, true
  %41 = or i1 true, %31
  %42 = and i1 %40, %41
  %43 = or i1 %38, %42
  %44 = or i1 %27, %28
  %45 = select i1 %43, i32 -1046725573, i32 -1067853302
  store i32 %45, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1418822550, i32* %switchVar
  br label %loopEnd

if.end3:                                          ; preds = %loopEntry
  %46 = load i32, i32* %n.addr, align 4, !dbg !27
  %rem = srem i32 %46, 2, !dbg !29
  %cmp4 = icmp eq i32 %rem, 0, !dbg !30
  %47 = select i1 %cmp4, i32 1010008056, i32 -1513610318
  store i32 %47, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !31
  store i32 -1418822550, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !33, metadata !DIExpression()), !dbg !35
  store i32 3, i32* %i, align 4, !dbg !35
  store i32 14418965, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %48 = load i32, i32* %i, align 4, !dbg !36
  %49 = load i32, i32* %i, align 4, !dbg !38
  %mul = mul nsw i32 %48, %49, !dbg !39
  %50 = load i32, i32* %n.addr, align 4, !dbg !40
  %cmp7 = icmp sle i32 %mul, %50, !dbg !41
  %51 = select i1 %cmp7, i32 -1359252076, i32 -894240986
  store i32 %51, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %52 = load i32, i32* %n.addr, align 4, !dbg !42
  %53 = load i32, i32* %i, align 4, !dbg !45
  %rem8 = srem i32 %52, %53, !dbg !46
  %cmp9 = icmp eq i32 %rem8, 0, !dbg !47
  %54 = select i1 %cmp9, i32 981676580, i32 -1647696099
  store i32 %54, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !48
  store i32 -1418822550, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  store i32 1147759735, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %55 = load i32, i32* %i, align 4, !dbg !50
  %56 = sub i32 %55, 1785645319
  %57 = add i32 %56, 2
  %58 = add i32 %57, 1785645319
  %add = add nsw i32 %55, 2, !dbg !50
  store i32 %58, i32* %i, align 4, !dbg !50
  store i32 14418965, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %59 = load i32, i32* @x
  %60 = load i32, i32* @y
  %61 = sub i32 0, 1
  %62 = add i32 %59, %61
  %63 = sub i32 %59, 1
  %64 = mul i32 %59, %62
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %60, 10
  %68 = xor i1 %66, true
  %69 = xor i1 %67, true
  %70 = xor i1 true, true
  %71 = and i1 %68, true
  %72 = and i1 %66, %70
  %73 = and i1 %69, true
  %74 = and i1 %67, %70
  %75 = or i1 %71, %72
  %76 = or i1 %73, %74
  %77 = xor i1 %75, %76
  %78 = or i1 %68, %69
  %79 = xor i1 %78, true
  %80 = or i1 true, %70
  %81 = and i1 %79, %80
  %82 = or i1 %77, %81
  %83 = or i1 %66, %67
  %84 = select i1 %82, i32 2106428313, i32 -1461277227
  store i32 %84, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !51
  %85 = load i32, i32* @x
  %86 = load i32, i32* @y
  %87 = sub i32 %85, 1473405173
  %88 = sub i32 %87, 1
  %89 = add i32 %88, 1473405173
  %90 = sub i32 %85, 1
  %91 = mul i32 %85, %89
  %92 = urem i32 %91, 2
  %93 = icmp eq i32 %92, 0
  %94 = icmp slt i32 %86, 10
  %95 = and i1 %93, %94
  %96 = xor i1 %93, %94
  %97 = or i1 %95, %96
  %98 = or i1 %93, %94
  %99 = select i1 %97, i32 -1634705339, i32 -1461277227
  store i32 %99, i32* %switchVar
  br label %loopEnd

originalBBpart214:                                ; preds = %loopEntry
  store i32 -1418822550, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %100 = load i32, i32* %retval, align 4, !dbg !52
  ret i32 %100, !dbg !52

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 330705043, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !51
  store i32 2106428313, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB12alteredBB, %originalBBalteredBB, %originalBBpart214, %originalBB12, %for.end, %for.inc, %if.end11, %if.then10, %for.body, %for.cond, %if.end6, %if.then5, %if.end3, %originalBBpart2, %originalBB, %if.then2, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !53 {
entry:
  %.reg2mem16 = alloca i32
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %largest_prime = alloca i32, align 4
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
  store i32 -1868476099, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar15 = load i32, i32* %switchVar
  switch i32 %switchVar15, label %switchDefault [
    i32 -1868476099, label %first
    i32 1711719440, label %if.then
    i32 -1002968828, label %if.end
    i32 -1877760527, label %for.cond
    i32 -830176145, label %for.body
    i32 -1256259091, label %land.lhs.true
    i32 -1817655916, label %if.then4
    i32 -958019398, label %if.end5
    i32 538892687, label %originalBB
    i32 983897756, label %originalBBpart2
    i32 1449999244, label %for.inc
    i32 -755525116, label %for.end
    i32 -231233774, label %originalBB7
    i32 200963608, label %originalBBpart29
    i32 1169138665, label %return
    i32 1648856470, label %originalBB11
    i32 -1010827495, label %originalBBpart213
    i32 324989254, label %originalBBalteredBB
    i32 870382939, label %originalBB7alteredBB
    i32 389466709, label %originalBB11alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !65
  %1 = select i1 %cmp, i32 1711719440, i32 -1002968828
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !66
  store i32 1169138665, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %largest_prime, metadata !68, metadata !DIExpression()), !dbg !69
  store i32 -1, i32* %largest_prime, align 4, !dbg !69
  call void @llvm.dbg.declare(metadata i32* %i, metadata !70, metadata !DIExpression()), !dbg !72
  store i32 1, i32* %i, align 4, !dbg !72
  store i32 -1877760527, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !73
  %3 = load i32, i32* %argc.addr, align 4, !dbg !75
  %cmp1 = icmp slt i32 %2, %3, !dbg !76
  %4 = select i1 %cmp1, i32 -830176145, i32 -755525116
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !77, metadata !DIExpression()), !dbg !79
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !80
  %6 = load i32, i32* %i, align 4, !dbg !81
  %idxprom = sext i32 %6 to i64, !dbg !80
  %arrayidx = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !80
  %7 = load i8*, i8** %arrayidx, align 8, !dbg !80
  %call = call i32 @atoi(i8* %7), !dbg !82
  store i32 %call, i32* %value, align 4, !dbg !79
  %8 = load i32, i32* %value, align 4, !dbg !83
  %call2 = call i32 @is_prime(i32 %8), !dbg !85
  %tobool = icmp ne i32 %call2, 0, !dbg !85
  %9 = select i1 %tobool, i32 -1256259091, i32 -958019398
  store i32 %9, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %10 = load i32, i32* %value, align 4, !dbg !86
  %11 = load i32, i32* %largest_prime, align 4, !dbg !87
  %cmp3 = icmp sgt i32 %10, %11, !dbg !88
  %12 = select i1 %cmp3, i32 -1817655916, i32 -958019398
  store i32 %12, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %13 = load i32, i32* %value, align 4, !dbg !89
  store i32 %13, i32* %largest_prime, align 4, !dbg !91
  store i32 -958019398, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  %14 = load i32, i32* @x.1
  %15 = load i32, i32* @y.2
  %16 = add i32 %14, -454899453
  %17 = sub i32 %16, 1
  %18 = sub i32 %17, -454899453
  %19 = sub i32 %14, 1
  %20 = mul i32 %14, %18
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %15, 10
  %24 = and i1 %22, %23
  %25 = xor i1 %22, %23
  %26 = or i1 %24, %25
  %27 = or i1 %22, %23
  %28 = select i1 %26, i32 538892687, i32 324989254
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %29 = load i32, i32* @x.1
  %30 = load i32, i32* @y.2
  %31 = sub i32 0, 1
  %32 = add i32 %29, %31
  %33 = sub i32 %29, 1
  %34 = mul i32 %29, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %30, 10
  %38 = and i1 %36, %37
  %39 = xor i1 %36, %37
  %40 = or i1 %38, %39
  %41 = or i1 %36, %37
  %42 = select i1 %40, i32 983897756, i32 324989254
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1449999244, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %43 = load i32, i32* %i, align 4, !dbg !92
  %44 = sub i32 0, 1
  %45 = sub i32 %43, %44
  %inc = add nsw i32 %43, 1, !dbg !92
  store i32 %45, i32* %i, align 4, !dbg !92
  store i32 -1877760527, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %46 = load i32, i32* @x.1
  %47 = load i32, i32* @y.2
  %48 = sub i32 0, 1
  %49 = add i32 %46, %48
  %50 = sub i32 %46, 1
  %51 = mul i32 %46, %49
  %52 = urem i32 %51, 2
  %53 = icmp eq i32 %52, 0
  %54 = icmp slt i32 %47, 10
  %55 = and i1 %53, %54
  %56 = xor i1 %53, %54
  %57 = or i1 %55, %56
  %58 = or i1 %53, %54
  %59 = select i1 %57, i32 -231233774, i32 870382939
  store i32 %59, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %60 = load i32, i32* %largest_prime, align 4, !dbg !93
  store i32 %60, i32* @result, align 4, !dbg !94
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !95
  store i32 0, i32* %retval, align 4, !dbg !96
  %61 = load i32, i32* @x.1
  %62 = load i32, i32* @y.2
  %63 = sub i32 0, 1
  %64 = add i32 %61, %63
  %65 = sub i32 %61, 1
  %66 = mul i32 %61, %64
  %67 = urem i32 %66, 2
  %68 = icmp eq i32 %67, 0
  %69 = icmp slt i32 %62, 10
  %70 = and i1 %68, %69
  %71 = xor i1 %68, %69
  %72 = or i1 %70, %71
  %73 = or i1 %68, %69
  %74 = select i1 %72, i32 200963608, i32 870382939
  store i32 %74, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  store i32 1169138665, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %75 = load i32, i32* @x.1
  %76 = load i32, i32* @y.2
  %77 = sub i32 %75, -1146355955
  %78 = sub i32 %77, 1
  %79 = add i32 %78, -1146355955
  %80 = sub i32 %75, 1
  %81 = mul i32 %75, %79
  %82 = urem i32 %81, 2
  %83 = icmp eq i32 %82, 0
  %84 = icmp slt i32 %76, 10
  %85 = xor i1 %83, true
  %86 = xor i1 %84, true
  %87 = xor i1 true, true
  %88 = and i1 %85, true
  %89 = and i1 %83, %87
  %90 = and i1 %86, true
  %91 = and i1 %84, %87
  %92 = or i1 %88, %89
  %93 = or i1 %90, %91
  %94 = xor i1 %92, %93
  %95 = or i1 %85, %86
  %96 = xor i1 %95, true
  %97 = or i1 true, %87
  %98 = and i1 %96, %97
  %99 = or i1 %94, %98
  %100 = or i1 %83, %84
  %101 = select i1 %99, i32 1648856470, i32 389466709
  store i32 %101, i32* %switchVar
  br label %loopEnd

originalBB11:                                     ; preds = %loopEntry
  %102 = load i32, i32* %retval, align 4, !dbg !97
  store i32 %102, i32* %.reg2mem16
  %103 = load i32, i32* @x.1
  %104 = load i32, i32* @y.2
  %105 = add i32 %103, -788193909
  %106 = sub i32 %105, 1
  %107 = sub i32 %106, -788193909
  %108 = sub i32 %103, 1
  %109 = mul i32 %103, %107
  %110 = urem i32 %109, 2
  %111 = icmp eq i32 %110, 0
  %112 = icmp slt i32 %104, 10
  %113 = xor i1 %111, true
  %114 = xor i1 %112, true
  %115 = xor i1 false, true
  %116 = and i1 %113, false
  %117 = and i1 %111, %115
  %118 = and i1 %114, false
  %119 = and i1 %112, %115
  %120 = or i1 %116, %117
  %121 = or i1 %118, %119
  %122 = xor i1 %120, %121
  %123 = or i1 %113, %114
  %124 = xor i1 %123, true
  %125 = or i1 false, %115
  %126 = and i1 %124, %125
  %127 = or i1 %122, %126
  %128 = or i1 %111, %112
  %129 = select i1 %127, i32 -1010827495, i32 389466709
  store i32 %129, i32* %switchVar
  br label %loopEnd

originalBBpart213:                                ; preds = %loopEntry
  %.reload17 = load volatile i32, i32* %.reg2mem16
  ret i32 %.reload17, !dbg !97

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 538892687, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %130 = load i32, i32* %largest_prime, align 4, !dbg !93
  store i32 %130, i32* @result, align 4, !dbg !94
  %call6alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !95
  store i32 0, i32* %retval, align 4, !dbg !96
  store i32 -231233774, i32* %switchVar
  br label %loopEnd

originalBB11alteredBB:                            ; preds = %loopEntry
  %131 = load i32, i32* %retval, align 4, !dbg !97
  store i32 1648856470, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB11alteredBB, %originalBB7alteredBB, %originalBBalteredBB, %originalBB11, %return, %originalBBpart29, %originalBB7, %for.end, %for.inc, %originalBBpart2, %originalBB, %if.end5, %if.then4, %land.lhs.true, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/largest_prime.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/largest_prime.c", directory: "/CC-Artifact")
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
!68 = !DILocalVariable(name: "largest_prime", scope: !53, file: !6, line: 47, type: !7)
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
!86 = !DILocation(line: 51, column: 32, scope: !84)
!87 = !DILocation(line: 51, column: 40, scope: !84)
!88 = !DILocation(line: 51, column: 38, scope: !84)
!89 = !DILocation(line: 52, column: 29, scope: !90)
!90 = distinct !DILexicalBlock(scope: !84, file: !6, line: 51, column: 55)
!91 = !DILocation(line: 52, column: 27, scope: !90)
!92 = !DILocation(line: 49, column: 31, scope: !74)
!93 = !DILocation(line: 56, column: 14, scope: !53)
!94 = !DILocation(line: 56, column: 12, scope: !53)
!95 = !DILocation(line: 58, column: 5, scope: !53)
!96 = !DILocation(line: 60, column: 5, scope: !53)
!97 = !DILocation(line: 61, column: 1, scope: !53)

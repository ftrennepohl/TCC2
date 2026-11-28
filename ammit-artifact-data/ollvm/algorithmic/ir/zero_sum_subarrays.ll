; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32, %struct.Pair* }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0
@x.3 = common global i32 0
@y.4 = common global i32 0
@x.5 = common global i32 0
@y.6 = common global i32 0
@x.7 = common global i32 0
@y.8 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @hash(i32 %x, i32 %size) #0 !dbg !20 {
entry:
  %.reg2mem = alloca i32
  %x.addr = alloca i32, align 4
  %size.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %x.addr, metadata !23, metadata !DIExpression()), !dbg !24
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !25, metadata !DIExpression()), !dbg !26
  %0 = load i32, i32* %x.addr, align 4, !dbg !27
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1275291953, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -1275291953, label %first
    i32 -1064032077, label %if.then
    i32 464514532, label %if.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !29
  %1 = select i1 %cmp, i32 -1064032077, i32 464514532
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* %x.addr, align 4, !dbg !30
  %3 = add i32 0, 887491472
  %4 = sub i32 %3, %2
  %5 = sub i32 %4, 887491472
  %sub = sub nsw i32 0, %2, !dbg !31
  %mul = mul nsw i32 %5, 31, !dbg !32
  store i32 %mul, i32* %x.addr, align 4, !dbg !33
  store i32 464514532, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %6 = load i32, i32* %x.addr, align 4, !dbg !34
  %7 = load i32, i32* %size.addr, align 4, !dbg !35
  %rem = srem i32 %6, %7, !dbg !36
  ret i32 %rem, !dbg !37

loopEnd:                                          ; preds = %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @insert(%struct.Pair** %table, i32 %size, i32 %sum) #0 !dbg !38 {
entry:
  %table.addr = alloca %struct.Pair**, align 8
  %size.addr = alloca i32, align 4
  %sum.addr = alloca i32, align 4
  %h = alloca i32, align 4
  %node = alloca %struct.Pair*, align 8
  %new_node = alloca %struct.Pair*, align 8
  store %struct.Pair** %table, %struct.Pair*** %table.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table.addr, metadata !41, metadata !DIExpression()), !dbg !42
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !43, metadata !DIExpression()), !dbg !44
  store i32 %sum, i32* %sum.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %sum.addr, metadata !45, metadata !DIExpression()), !dbg !46
  call void @llvm.dbg.declare(metadata i32* %h, metadata !47, metadata !DIExpression()), !dbg !48
  %0 = load i32, i32* %sum.addr, align 4, !dbg !49
  %1 = load i32, i32* %size.addr, align 4, !dbg !50
  %call = call i32 @hash(i32 %0, i32 %1), !dbg !51
  store i32 %call, i32* %h, align 4, !dbg !48
  call void @llvm.dbg.declare(metadata %struct.Pair** %node, metadata !52, metadata !DIExpression()), !dbg !53
  %2 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !54
  %3 = load i32, i32* %h, align 4, !dbg !55
  %idxprom = sext i32 %3 to i64, !dbg !54
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %2, i64 %idxprom, !dbg !54
  %4 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !54
  store %struct.Pair* %4, %struct.Pair** %node, align 8, !dbg !53
  %switchVar = alloca i32
  store i32 917449075, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar14 = load i32, i32* %switchVar
  switch i32 %switchVar14, label %switchDefault [
    i32 917449075, label %while.cond
    i32 1208211496, label %while.body
    i32 -637248322, label %if.then
    i32 897615851, label %originalBB
    i32 1102592944, label %originalBBpart2
    i32 2142861954, label %if.end
    i32 -1891194296, label %while.end
    i32 -789257008, label %return
    i32 130254172, label %originalBB10
    i32 1057831412, label %originalBBpart212
    i32 -1209725900, label %originalBBalteredBB
    i32 -1752258110, label %originalBB10alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %5 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !56
  %tobool = icmp ne %struct.Pair* %5, null, !dbg !57
  %6 = select i1 %tobool, i32 1208211496, i32 -1891194296
  store i32 %6, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %7 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !58
  %sum1 = getelementptr inbounds %struct.Pair, %struct.Pair* %7, i32 0, i32 0, !dbg !61
  %8 = load i32, i32* %sum1, align 8, !dbg !61
  %9 = load i32, i32* %sum.addr, align 4, !dbg !62
  %cmp = icmp eq i32 %8, %9, !dbg !63
  %10 = select i1 %cmp, i32 -637248322, i32 2142861954
  store i32 %10, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %11 = load i32, i32* @x.1
  %12 = load i32, i32* @y.2
  %13 = add i32 %11, -1829490576
  %14 = sub i32 %13, 1
  %15 = sub i32 %14, -1829490576
  %16 = sub i32 %11, 1
  %17 = mul i32 %11, %15
  %18 = urem i32 %17, 2
  %19 = icmp eq i32 %18, 0
  %20 = icmp slt i32 %12, 10
  %21 = and i1 %19, %20
  %22 = xor i1 %19, %20
  %23 = or i1 %21, %22
  %24 = or i1 %19, %20
  %25 = select i1 %23, i32 897615851, i32 -1209725900
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %26 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !64
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %26, i32 0, i32 1, !dbg !66
  %27 = load i32, i32* %count, align 4, !dbg !67
  %28 = sub i32 0, %27
  %29 = sub i32 0, 1
  %30 = add i32 %28, %29
  %31 = sub i32 0, %30
  %inc = add nsw i32 %27, 1, !dbg !67
  store i32 %31, i32* %count, align 4, !dbg !67
  %32 = load i32, i32* @x.1
  %33 = load i32, i32* @y.2
  %34 = add i32 %32, -1054692637
  %35 = sub i32 %34, 1
  %36 = sub i32 %35, -1054692637
  %37 = sub i32 %32, 1
  %38 = mul i32 %32, %36
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %33, 10
  %42 = xor i1 %40, true
  %43 = xor i1 %41, true
  %44 = xor i1 true, true
  %45 = and i1 %42, true
  %46 = and i1 %40, %44
  %47 = and i1 %43, true
  %48 = and i1 %41, %44
  %49 = or i1 %45, %46
  %50 = or i1 %47, %48
  %51 = xor i1 %49, %50
  %52 = or i1 %42, %43
  %53 = xor i1 %52, true
  %54 = or i1 true, %44
  %55 = and i1 %53, %54
  %56 = or i1 %51, %55
  %57 = or i1 %40, %41
  %58 = select i1 %56, i32 1102592944, i32 -1209725900
  store i32 %58, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -789257008, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %59 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !68
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %59, i32 0, i32 2, !dbg !69
  %60 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !69
  store %struct.Pair* %60, %struct.Pair** %node, align 8, !dbg !70
  store i32 917449075, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata %struct.Pair** %new_node, metadata !71, metadata !DIExpression()), !dbg !72
  %call2 = call i8* @malloc(i64 16), !dbg !73
  %61 = bitcast i8* %call2 to %struct.Pair*, !dbg !74
  store %struct.Pair* %61, %struct.Pair** %new_node, align 8, !dbg !72
  %62 = load i32, i32* %sum.addr, align 4, !dbg !75
  %63 = load %struct.Pair*, %struct.Pair** %new_node, align 8, !dbg !76
  %sum3 = getelementptr inbounds %struct.Pair, %struct.Pair* %63, i32 0, i32 0, !dbg !77
  store i32 %62, i32* %sum3, align 8, !dbg !78
  %64 = load %struct.Pair*, %struct.Pair** %new_node, align 8, !dbg !79
  %count4 = getelementptr inbounds %struct.Pair, %struct.Pair* %64, i32 0, i32 1, !dbg !80
  store i32 1, i32* %count4, align 4, !dbg !81
  %65 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !82
  %66 = load i32, i32* %h, align 4, !dbg !83
  %idxprom5 = sext i32 %66 to i64, !dbg !82
  %arrayidx6 = getelementptr inbounds %struct.Pair*, %struct.Pair** %65, i64 %idxprom5, !dbg !82
  %67 = load %struct.Pair*, %struct.Pair** %arrayidx6, align 8, !dbg !82
  %68 = load %struct.Pair*, %struct.Pair** %new_node, align 8, !dbg !84
  %next7 = getelementptr inbounds %struct.Pair, %struct.Pair* %68, i32 0, i32 2, !dbg !85
  store %struct.Pair* %67, %struct.Pair** %next7, align 8, !dbg !86
  %69 = load %struct.Pair*, %struct.Pair** %new_node, align 8, !dbg !87
  %70 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !88
  %71 = load i32, i32* %h, align 4, !dbg !89
  %idxprom8 = sext i32 %71 to i64, !dbg !88
  %arrayidx9 = getelementptr inbounds %struct.Pair*, %struct.Pair** %70, i64 %idxprom8, !dbg !88
  store %struct.Pair* %69, %struct.Pair** %arrayidx9, align 8, !dbg !90
  store i32 -789257008, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %72 = load i32, i32* @x.1
  %73 = load i32, i32* @y.2
  %74 = sub i32 %72, 632819536
  %75 = sub i32 %74, 1
  %76 = add i32 %75, 632819536
  %77 = sub i32 %72, 1
  %78 = mul i32 %72, %76
  %79 = urem i32 %78, 2
  %80 = icmp eq i32 %79, 0
  %81 = icmp slt i32 %73, 10
  %82 = xor i1 %80, true
  %83 = xor i1 %81, true
  %84 = xor i1 true, true
  %85 = and i1 %82, true
  %86 = and i1 %80, %84
  %87 = and i1 %83, true
  %88 = and i1 %81, %84
  %89 = or i1 %85, %86
  %90 = or i1 %87, %88
  %91 = xor i1 %89, %90
  %92 = or i1 %82, %83
  %93 = xor i1 %92, true
  %94 = or i1 true, %84
  %95 = and i1 %93, %94
  %96 = or i1 %91, %95
  %97 = or i1 %80, %81
  %98 = select i1 %96, i32 130254172, i32 -1752258110
  store i32 %98, i32* %switchVar
  br label %loopEnd

originalBB10:                                     ; preds = %loopEntry
  %99 = load i32, i32* @x.1
  %100 = load i32, i32* @y.2
  %101 = add i32 %99, 366100481
  %102 = sub i32 %101, 1
  %103 = sub i32 %102, 366100481
  %104 = sub i32 %99, 1
  %105 = mul i32 %99, %103
  %106 = urem i32 %105, 2
  %107 = icmp eq i32 %106, 0
  %108 = icmp slt i32 %100, 10
  %109 = and i1 %107, %108
  %110 = xor i1 %107, %108
  %111 = or i1 %109, %110
  %112 = or i1 %107, %108
  %113 = select i1 %111, i32 1057831412, i32 -1752258110
  store i32 %113, i32* %switchVar
  br label %loopEnd

originalBBpart212:                                ; preds = %loopEntry
  ret void, !dbg !91

originalBBalteredBB:                              ; preds = %loopEntry
  %114 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !64
  %countalteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %114, i32 0, i32 1, !dbg !66
  %115 = load i32, i32* %countalteredBB, align 4, !dbg !67
  %116 = sub i32 0, 1
  %117 = sub i32 %115, %116
  %incalteredBB = add nsw i32 %115, 1, !dbg !67
  store i32 %117, i32* %countalteredBB, align 4, !dbg !67
  store i32 897615851, i32* %switchVar
  br label %loopEnd

originalBB10alteredBB:                            ; preds = %loopEntry
  store i32 130254172, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB10alteredBB, %originalBBalteredBB, %originalBB10, %return, %while.end, %if.end, %originalBBpart2, %originalBB, %if.then, %while.body, %while.cond, %switchDefault
  br label %loopEntry
}

declare dso_local i8* @malloc(i64) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @get(%struct.Pair** %table, i32 %size, i32 %sum) #0 !dbg !92 {
entry:
  %tobool.reg2mem = alloca i1
  %retval = alloca i32, align 4
  %table.addr = alloca %struct.Pair**, align 8
  %size.addr = alloca i32, align 4
  %sum.addr = alloca i32, align 4
  %h = alloca i32, align 4
  %node = alloca %struct.Pair*, align 8
  store %struct.Pair** %table, %struct.Pair*** %table.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table.addr, metadata !95, metadata !DIExpression()), !dbg !96
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !97, metadata !DIExpression()), !dbg !98
  store i32 %sum, i32* %sum.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %sum.addr, metadata !99, metadata !DIExpression()), !dbg !100
  call void @llvm.dbg.declare(metadata i32* %h, metadata !101, metadata !DIExpression()), !dbg !102
  %0 = load i32, i32* %sum.addr, align 4, !dbg !103
  %1 = load i32, i32* %size.addr, align 4, !dbg !104
  %call = call i32 @hash(i32 %0, i32 %1), !dbg !105
  store i32 %call, i32* %h, align 4, !dbg !102
  call void @llvm.dbg.declare(metadata %struct.Pair** %node, metadata !106, metadata !DIExpression()), !dbg !107
  %2 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !108
  %3 = load i32, i32* %h, align 4, !dbg !109
  %idxprom = sext i32 %3 to i64, !dbg !108
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %2, i64 %idxprom, !dbg !108
  %4 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !108
  store %struct.Pair* %4, %struct.Pair** %node, align 8, !dbg !107
  %switchVar = alloca i32
  store i32 -944838028, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar2 = load i32, i32* %switchVar
  switch i32 %switchVar2, label %switchDefault [
    i32 -944838028, label %while.cond
    i32 1790339600, label %originalBB
    i32 -1682011583, label %originalBBpart2
    i32 1129769851, label %while.body
    i32 1114414706, label %if.then
    i32 151781059, label %if.end
    i32 -50464716, label %while.end
    i32 2124764897, label %return
    i32 -1617582375, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %5 = load i32, i32* @x.3
  %6 = load i32, i32* @y.4
  %7 = add i32 %5, 1995761626
  %8 = sub i32 %7, 1
  %9 = sub i32 %8, 1995761626
  %10 = sub i32 %5, 1
  %11 = mul i32 %5, %9
  %12 = urem i32 %11, 2
  %13 = icmp eq i32 %12, 0
  %14 = icmp slt i32 %6, 10
  %15 = and i1 %13, %14
  %16 = xor i1 %13, %14
  %17 = or i1 %15, %16
  %18 = or i1 %13, %14
  %19 = select i1 %17, i32 1790339600, i32 -1617582375
  store i32 %19, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %20 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !110
  %tobool = icmp ne %struct.Pair* %20, null, !dbg !111
  store i1 %tobool, i1* %tobool.reg2mem
  %21 = load i32, i32* @x.3
  %22 = load i32, i32* @y.4
  %23 = sub i32 %21, -513053648
  %24 = sub i32 %23, 1
  %25 = add i32 %24, -513053648
  %26 = sub i32 %21, 1
  %27 = mul i32 %21, %25
  %28 = urem i32 %27, 2
  %29 = icmp eq i32 %28, 0
  %30 = icmp slt i32 %22, 10
  %31 = and i1 %29, %30
  %32 = xor i1 %29, %30
  %33 = or i1 %31, %32
  %34 = or i1 %29, %30
  %35 = select i1 %33, i32 -1682011583, i32 -1617582375
  store i32 %35, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %36 = select i1 %tobool.reload, i32 1129769851, i32 -50464716
  store i32 %36, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %37 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !112
  %sum1 = getelementptr inbounds %struct.Pair, %struct.Pair* %37, i32 0, i32 0, !dbg !115
  %38 = load i32, i32* %sum1, align 8, !dbg !115
  %39 = load i32, i32* %sum.addr, align 4, !dbg !116
  %cmp = icmp eq i32 %38, %39, !dbg !117
  %40 = select i1 %cmp, i32 1114414706, i32 151781059
  store i32 %40, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %41 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !118
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %41, i32 0, i32 1, !dbg !120
  %42 = load i32, i32* %count, align 4, !dbg !120
  store i32 %42, i32* %retval, align 4, !dbg !121
  store i32 2124764897, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %43 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !122
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %43, i32 0, i32 2, !dbg !123
  %44 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !123
  store %struct.Pair* %44, %struct.Pair** %node, align 8, !dbg !124
  store i32 -944838028, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !125
  store i32 2124764897, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %45 = load i32, i32* %retval, align 4, !dbg !126
  ret i32 %45, !dbg !126

originalBBalteredBB:                              ; preds = %loopEntry
  %46 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !110
  %toboolalteredBB = icmp ne %struct.Pair* %46, null, !dbg !111
  store i32 1790339600, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %while.end, %if.end, %if.then, %while.body, %originalBBpart2, %originalBB, %while.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_table(%struct.Pair** %table, i32 %size) #0 !dbg !127 {
entry:
  %table.addr = alloca %struct.Pair**, align 8
  %size.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %node = alloca %struct.Pair*, align 8
  %tmp = alloca %struct.Pair*, align 8
  store %struct.Pair** %table, %struct.Pair*** %table.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table.addr, metadata !130, metadata !DIExpression()), !dbg !131
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !132, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.declare(metadata i32* %i, metadata !134, metadata !DIExpression()), !dbg !136
  store i32 0, i32* %i, align 4, !dbg !136
  %switchVar = alloca i32
  store i32 -219257174, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar10 = load i32, i32* %switchVar
  switch i32 %switchVar10, label %switchDefault [
    i32 -219257174, label %for.cond
    i32 341768828, label %for.body
    i32 1862385358, label %originalBB
    i32 -174557070, label %originalBBpart2
    i32 -474334298, label %while.cond
    i32 -471864434, label %while.body
    i32 -131476860, label %while.end
    i32 -1491864759, label %originalBB1
    i32 -735127120, label %originalBBpart24
    i32 2024518933, label %for.inc
    i32 843280890, label %for.end
    i32 -213370006, label %originalBB6
    i32 -997609325, label %originalBBpart28
    i32 808307370, label %originalBBalteredBB
    i32 -93996063, label %originalBB1alteredBB
    i32 349557171, label %originalBB6alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %0 = load i32, i32* %i, align 4, !dbg !137
  %1 = load i32, i32* %size.addr, align 4, !dbg !139
  %cmp = icmp slt i32 %0, %1, !dbg !140
  %2 = select i1 %cmp, i32 341768828, i32 843280890
  store i32 %2, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata %struct.Pair** %node, metadata !141, metadata !DIExpression()), !dbg !143
  %3 = load i32, i32* @x.5
  %4 = load i32, i32* @y.6
  %5 = add i32 %3, 1976120767
  %6 = sub i32 %5, 1
  %7 = sub i32 %6, 1976120767
  %8 = sub i32 %3, 1
  %9 = mul i32 %3, %7
  %10 = urem i32 %9, 2
  %11 = icmp eq i32 %10, 0
  %12 = icmp slt i32 %4, 10
  %13 = and i1 %11, %12
  %14 = xor i1 %11, %12
  %15 = or i1 %13, %14
  %16 = or i1 %11, %12
  %17 = select i1 %15, i32 1862385358, i32 808307370
  store i32 %17, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %18 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !144
  %19 = load i32, i32* %i, align 4, !dbg !145
  %idxprom = sext i32 %19 to i64, !dbg !144
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %18, i64 %idxprom, !dbg !144
  %20 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !144
  store %struct.Pair* %20, %struct.Pair** %node, align 8, !dbg !143
  %21 = load i32, i32* @x.5
  %22 = load i32, i32* @y.6
  %23 = add i32 %21, 811996728
  %24 = sub i32 %23, 1
  %25 = sub i32 %24, 811996728
  %26 = sub i32 %21, 1
  %27 = mul i32 %21, %25
  %28 = urem i32 %27, 2
  %29 = icmp eq i32 %28, 0
  %30 = icmp slt i32 %22, 10
  %31 = and i1 %29, %30
  %32 = xor i1 %29, %30
  %33 = or i1 %31, %32
  %34 = or i1 %29, %30
  %35 = select i1 %33, i32 -174557070, i32 808307370
  store i32 %35, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -474334298, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %36 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !146
  %tobool = icmp ne %struct.Pair* %36, null, !dbg !147
  %37 = select i1 %tobool, i32 -471864434, i32 -131476860
  store i32 %37, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata %struct.Pair** %tmp, metadata !148, metadata !DIExpression()), !dbg !150
  %38 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !151
  store %struct.Pair* %38, %struct.Pair** %tmp, align 8, !dbg !150
  %39 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !152
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %39, i32 0, i32 2, !dbg !153
  %40 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !153
  store %struct.Pair* %40, %struct.Pair** %node, align 8, !dbg !154
  %41 = load %struct.Pair*, %struct.Pair** %tmp, align 8, !dbg !155
  %42 = bitcast %struct.Pair* %41 to i8*, !dbg !155
  call void @free(i8* %42), !dbg !156
  store i32 -474334298, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %43 = load i32, i32* @x.5
  %44 = load i32, i32* @y.6
  %45 = sub i32 %43, 50504647
  %46 = sub i32 %45, 1
  %47 = add i32 %46, 50504647
  %48 = sub i32 %43, 1
  %49 = mul i32 %43, %47
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %44, 10
  %53 = and i1 %51, %52
  %54 = xor i1 %51, %52
  %55 = or i1 %53, %54
  %56 = or i1 %51, %52
  %57 = select i1 %55, i32 -1491864759, i32 -93996063
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBB1:                                      ; preds = %loopEntry
  %58 = load i32, i32* @x.5
  %59 = load i32, i32* @y.6
  %60 = sub i32 %58, 834511956
  %61 = sub i32 %60, 1
  %62 = add i32 %61, 834511956
  %63 = sub i32 %58, 1
  %64 = mul i32 %58, %62
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %59, 10
  %68 = and i1 %66, %67
  %69 = xor i1 %66, %67
  %70 = or i1 %68, %69
  %71 = or i1 %66, %67
  %72 = select i1 %70, i32 -735127120, i32 -93996063
  store i32 %72, i32* %switchVar
  br label %loopEnd

originalBBpart24:                                 ; preds = %loopEntry
  store i32 2024518933, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %73 = load i32, i32* %i, align 4, !dbg !157
  %74 = sub i32 0, %73
  %75 = sub i32 0, 1
  %76 = add i32 %74, %75
  %77 = sub i32 0, %76
  %inc = add nsw i32 %73, 1, !dbg !157
  store i32 %77, i32* %i, align 4, !dbg !157
  store i32 -219257174, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %78 = load i32, i32* @x.5
  %79 = load i32, i32* @y.6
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
  %91 = select i1 %89, i32 -213370006, i32 349557171
  store i32 %91, i32* %switchVar
  br label %loopEnd

originalBB6:                                      ; preds = %loopEntry
  %92 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !158
  %93 = bitcast %struct.Pair** %92 to i8*, !dbg !158
  call void @free(i8* %93), !dbg !159
  %94 = load i32, i32* @x.5
  %95 = load i32, i32* @y.6
  %96 = add i32 %94, 853280083
  %97 = sub i32 %96, 1
  %98 = sub i32 %97, 853280083
  %99 = sub i32 %94, 1
  %100 = mul i32 %94, %98
  %101 = urem i32 %100, 2
  %102 = icmp eq i32 %101, 0
  %103 = icmp slt i32 %95, 10
  %104 = xor i1 %102, true
  %105 = xor i1 %103, true
  %106 = xor i1 true, true
  %107 = and i1 %104, true
  %108 = and i1 %102, %106
  %109 = and i1 %105, true
  %110 = and i1 %103, %106
  %111 = or i1 %107, %108
  %112 = or i1 %109, %110
  %113 = xor i1 %111, %112
  %114 = or i1 %104, %105
  %115 = xor i1 %114, true
  %116 = or i1 true, %106
  %117 = and i1 %115, %116
  %118 = or i1 %113, %117
  %119 = or i1 %102, %103
  %120 = select i1 %118, i32 -997609325, i32 349557171
  store i32 %120, i32* %switchVar
  br label %loopEnd

originalBBpart28:                                 ; preds = %loopEntry
  ret void, !dbg !160

originalBBalteredBB:                              ; preds = %loopEntry
  %121 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !144
  %122 = load i32, i32* %i, align 4, !dbg !145
  %idxpromalteredBB = sext i32 %122 to i64, !dbg !144
  %arrayidxalteredBB = getelementptr inbounds %struct.Pair*, %struct.Pair** %121, i64 %idxpromalteredBB, !dbg !144
  %123 = load %struct.Pair*, %struct.Pair** %arrayidxalteredBB, align 8, !dbg !144
  store %struct.Pair* %123, %struct.Pair** %node, align 8, !dbg !143
  store i32 1862385358, i32* %switchVar
  br label %loopEnd

originalBB1alteredBB:                             ; preds = %loopEntry
  store i32 -1491864759, i32* %switchVar
  br label %loopEnd

originalBB6alteredBB:                             ; preds = %loopEntry
  %124 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !158
  %125 = bitcast %struct.Pair** %124 to i8*, !dbg !158
  call void @free(i8* %125), !dbg !159
  store i32 -213370006, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB6alteredBB, %originalBB1alteredBB, %originalBBalteredBB, %originalBB6, %for.end, %for.inc, %originalBBpart24, %originalBB1, %while.end, %while.body, %while.cond, %originalBBpart2, %originalBB, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

declare dso_local void @free(i8*) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !161 {
entry:
  %cmp6.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %count.reg2mem = alloca i32*
  %value.reg2mem = alloca i32*
  %i4.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %table.reg2mem = alloca %struct.Pair***
  %size.reg2mem = alloca i32*
  %total.reg2mem = alloca i32*
  %prefix_sum.reg2mem = alloca i32*
  %n.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem36 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.7
  %1 = load i32, i32* @y.8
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
  store i32 1487901886, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar35 = load i32, i32* %switchVar
  switch i32 %switchVar35, label %switchDefault [
    i32 1487901886, label %first
    i32 37317082, label %originalBB
    i32 539425839, label %originalBBpart2
    i32 812838648, label %if.then
    i32 1237830633, label %originalBB19
    i32 -2097286147, label %originalBBpart221
    i32 -1846927230, label %if.end
    i32 -1575662593, label %for.cond
    i32 -1191227312, label %for.body
    i32 1685754784, label %originalBB23
    i32 581491988, label %originalBBpart225
    i32 -1518812720, label %for.inc
    i32 -1935168116, label %originalBB27
    i32 -298327691, label %originalBBpart229
    i32 -249376746, label %for.end
    i32 1190724636, label %for.cond5
    i32 -1339306466, label %originalBB31
    i32 1606230202, label %originalBBpart233
    i32 1660671607, label %for.body8
    i32 -1427065524, label %for.inc15
    i32 -1751347664, label %for.end17
    i32 -1191646834, label %return
    i32 -346413812, label %originalBBalteredBB
    i32 -1922026336, label %originalBB19alteredBB
    i32 2090070070, label %originalBB23alteredBB
    i32 -1188632384, label %originalBB27alteredBB
    i32 316628072, label %originalBB31alteredBB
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
  %13 = select i1 %11, i32 37317082, i32 -346413812
  store i32 %13, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %n = alloca i32, align 4
  store i32* %n, i32** %n.reg2mem
  %prefix_sum = alloca i32, align 4
  store i32* %prefix_sum, i32** %prefix_sum.reg2mem
  %total = alloca i32, align 4
  store i32* %total, i32** %total.reg2mem
  %size = alloca i32, align 4
  store i32* %size, i32** %size.reg2mem
  %table = alloca %struct.Pair**, align 8
  store %struct.Pair*** %table, %struct.Pair**** %table.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %i4 = alloca i32, align 4
  store i32* %i4, i32** %i4.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %count = alloca i32, align 4
  store i32* %count, i32** %count.reg2mem
  %retval.reload41 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload41, align 4
  %argc.addr.reload43 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload43, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !167, metadata !DIExpression()), !dbg !168
  %argv.addr.reload44 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload44, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !169, metadata !DIExpression()), !dbg !170
  %argc.addr.reload42 = load volatile i32*, i32** %argc.addr.reg2mem
  %14 = load i32, i32* %argc.addr.reload42, align 4, !dbg !171
  %cmp = icmp sle i32 %14, 1, !dbg !173
  store i1 %cmp, i1* %cmp.reg2mem
  %15 = load i32, i32* @x.7
  %16 = load i32, i32* @y.8
  %17 = sub i32 %15, 1685256603
  %18 = sub i32 %17, 1
  %19 = add i32 %18, 1685256603
  %20 = sub i32 %15, 1
  %21 = mul i32 %15, %19
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %16, 10
  %25 = xor i1 %23, true
  %26 = xor i1 %24, true
  %27 = xor i1 false, true
  %28 = and i1 %25, false
  %29 = and i1 %23, %27
  %30 = and i1 %26, false
  %31 = and i1 %24, %27
  %32 = or i1 %28, %29
  %33 = or i1 %30, %31
  %34 = xor i1 %32, %33
  %35 = or i1 %25, %26
  %36 = xor i1 %35, true
  %37 = or i1 false, %27
  %38 = and i1 %36, %37
  %39 = or i1 %34, %38
  %40 = or i1 %23, %24
  %41 = select i1 %39, i32 539425839, i32 -346413812
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %42 = select i1 %cmp.reload, i32 812838648, i32 -1846927230
  store i32 %42, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %43 = load i32, i32* @x.7
  %44 = load i32, i32* @y.8
  %45 = sub i32 %43, -1374055087
  %46 = sub i32 %45, 1
  %47 = add i32 %46, -1374055087
  %48 = sub i32 %43, 1
  %49 = mul i32 %43, %47
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %44, 10
  %53 = and i1 %51, %52
  %54 = xor i1 %51, %52
  %55 = or i1 %53, %54
  %56 = or i1 %51, %52
  %57 = select i1 %55, i32 1237830633, i32 -1922026336
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBB19:                                     ; preds = %loopEntry
  %retval.reload40 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload40, align 4, !dbg !174
  %58 = load i32, i32* @x.7
  %59 = load i32, i32* @y.8
  %60 = add i32 %58, -1510674463
  %61 = sub i32 %60, 1
  %62 = sub i32 %61, -1510674463
  %63 = sub i32 %58, 1
  %64 = mul i32 %58, %62
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %59, 10
  %68 = and i1 %66, %67
  %69 = xor i1 %66, %67
  %70 = or i1 %68, %69
  %71 = or i1 %66, %67
  %72 = select i1 %70, i32 -2097286147, i32 -1922026336
  store i32 %72, i32* %switchVar
  br label %loopEnd

originalBBpart221:                                ; preds = %loopEntry
  store i32 -1191646834, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !176, metadata !DIExpression()), !dbg !177
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %73 = load i32, i32* %argc.addr.reload, align 4, !dbg !178
  %74 = sub i32 0, 1
  %75 = add i32 %73, %74
  %sub = sub nsw i32 %73, 1, !dbg !179
  %n.reload47 = load volatile i32*, i32** %n.reg2mem
  store i32 %75, i32* %n.reload47, align 4, !dbg !177
  call void @llvm.dbg.declare(metadata i32* %prefix_sum, metadata !180, metadata !DIExpression()), !dbg !181
  %prefix_sum.reload51 = load volatile i32*, i32** %prefix_sum.reg2mem
  store i32 0, i32* %prefix_sum.reload51, align 4, !dbg !181
  call void @llvm.dbg.declare(metadata i32* %total, metadata !182, metadata !DIExpression()), !dbg !183
  %total.reload54 = load volatile i32*, i32** %total.reg2mem
  store i32 0, i32* %total.reload54, align 4, !dbg !183
  call void @llvm.dbg.declare(metadata i32* %size, metadata !184, metadata !DIExpression()), !dbg !185
  %n.reload46 = load volatile i32*, i32** %n.reg2mem
  %76 = load i32, i32* %n.reload46, align 4, !dbg !186
  %mul = mul nsw i32 %76, 2, !dbg !187
  %77 = sub i32 0, %mul
  %78 = sub i32 0, 1
  %79 = add i32 %77, %78
  %80 = sub i32 0, %79
  %add = add nsw i32 %mul, 1, !dbg !188
  %size.reload60 = load volatile i32*, i32** %size.reg2mem
  store i32 %80, i32* %size.reload60, align 4, !dbg !185
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table, metadata !189, metadata !DIExpression()), !dbg !190
  %size.reload59 = load volatile i32*, i32** %size.reg2mem
  %81 = load i32, i32* %size.reload59, align 4, !dbg !191
  %conv = sext i32 %81 to i64, !dbg !191
  %mul1 = mul i64 %conv, 8, !dbg !192
  %call = call i8* @malloc(i64 %mul1), !dbg !193
  %82 = bitcast i8* %call to %struct.Pair**, !dbg !194
  %table.reload66 = load volatile %struct.Pair***, %struct.Pair**** %table.reg2mem
  store %struct.Pair** %82, %struct.Pair*** %table.reload66, align 8, !dbg !190
  call void @llvm.dbg.declare(metadata i32* %i, metadata !195, metadata !DIExpression()), !dbg !197
  %i.reload73 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload73, align 4, !dbg !197
  store i32 -1575662593, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload72 = load volatile i32*, i32** %i.reg2mem
  %83 = load i32, i32* %i.reload72, align 4, !dbg !198
  %size.reload58 = load volatile i32*, i32** %size.reg2mem
  %84 = load i32, i32* %size.reload58, align 4, !dbg !200
  %cmp2 = icmp slt i32 %83, %84, !dbg !201
  %85 = select i1 %cmp2, i32 -1191227312, i32 -249376746
  store i32 %85, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %86 = load i32, i32* @x.7
  %87 = load i32, i32* @y.8
  %88 = sub i32 0, 1
  %89 = add i32 %86, %88
  %90 = sub i32 %86, 1
  %91 = mul i32 %86, %89
  %92 = urem i32 %91, 2
  %93 = icmp eq i32 %92, 0
  %94 = icmp slt i32 %87, 10
  %95 = xor i1 %93, true
  %96 = xor i1 %94, true
  %97 = xor i1 true, true
  %98 = and i1 %95, true
  %99 = and i1 %93, %97
  %100 = and i1 %96, true
  %101 = and i1 %94, %97
  %102 = or i1 %98, %99
  %103 = or i1 %100, %101
  %104 = xor i1 %102, %103
  %105 = or i1 %95, %96
  %106 = xor i1 %105, true
  %107 = or i1 true, %97
  %108 = and i1 %106, %107
  %109 = or i1 %104, %108
  %110 = or i1 %93, %94
  %111 = select i1 %109, i32 1685754784, i32 2090070070
  store i32 %111, i32* %switchVar
  br label %loopEnd

originalBB23:                                     ; preds = %loopEntry
  %table.reload65 = load volatile %struct.Pair***, %struct.Pair**** %table.reg2mem
  %112 = load %struct.Pair**, %struct.Pair*** %table.reload65, align 8, !dbg !202
  %i.reload71 = load volatile i32*, i32** %i.reg2mem
  %113 = load i32, i32* %i.reload71, align 4, !dbg !204
  %idxprom = sext i32 %113 to i64, !dbg !202
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %112, i64 %idxprom, !dbg !202
  store %struct.Pair* null, %struct.Pair** %arrayidx, align 8, !dbg !205
  %114 = load i32, i32* @x.7
  %115 = load i32, i32* @y.8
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
  %139 = select i1 %137, i32 581491988, i32 2090070070
  store i32 %139, i32* %switchVar
  br label %loopEnd

originalBBpart225:                                ; preds = %loopEntry
  store i32 -1518812720, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %140 = load i32, i32* @x.7
  %141 = load i32, i32* @y.8
  %142 = sub i32 0, 1
  %143 = add i32 %140, %142
  %144 = sub i32 %140, 1
  %145 = mul i32 %140, %143
  %146 = urem i32 %145, 2
  %147 = icmp eq i32 %146, 0
  %148 = icmp slt i32 %141, 10
  %149 = and i1 %147, %148
  %150 = xor i1 %147, %148
  %151 = or i1 %149, %150
  %152 = or i1 %147, %148
  %153 = select i1 %151, i32 -1935168116, i32 -1188632384
  store i32 %153, i32* %switchVar
  br label %loopEnd

originalBB27:                                     ; preds = %loopEntry
  %i.reload70 = load volatile i32*, i32** %i.reg2mem
  %154 = load i32, i32* %i.reload70, align 4, !dbg !206
  %155 = sub i32 0, 1
  %156 = sub i32 %154, %155
  %inc = add nsw i32 %154, 1, !dbg !206
  %i.reload69 = load volatile i32*, i32** %i.reg2mem
  store i32 %156, i32* %i.reload69, align 4, !dbg !206
  %157 = load i32, i32* @x.7
  %158 = load i32, i32* @y.8
  %159 = sub i32 0, 1
  %160 = add i32 %157, %159
  %161 = sub i32 %157, 1
  %162 = mul i32 %157, %160
  %163 = urem i32 %162, 2
  %164 = icmp eq i32 %163, 0
  %165 = icmp slt i32 %158, 10
  %166 = xor i1 %164, true
  %167 = xor i1 %165, true
  %168 = xor i1 true, true
  %169 = and i1 %166, true
  %170 = and i1 %164, %168
  %171 = and i1 %167, true
  %172 = and i1 %165, %168
  %173 = or i1 %169, %170
  %174 = or i1 %171, %172
  %175 = xor i1 %173, %174
  %176 = or i1 %166, %167
  %177 = xor i1 %176, true
  %178 = or i1 true, %168
  %179 = and i1 %177, %178
  %180 = or i1 %175, %179
  %181 = or i1 %164, %165
  %182 = select i1 %180, i32 -298327691, i32 -1188632384
  store i32 %182, i32* %switchVar
  br label %loopEnd

originalBBpart229:                                ; preds = %loopEntry
  store i32 -1575662593, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %table.reload64 = load volatile %struct.Pair***, %struct.Pair**** %table.reg2mem
  %183 = load %struct.Pair**, %struct.Pair*** %table.reload64, align 8, !dbg !207
  %size.reload57 = load volatile i32*, i32** %size.reg2mem
  %184 = load i32, i32* %size.reload57, align 4, !dbg !208
  call void @insert(%struct.Pair** %183, i32 %184, i32 0), !dbg !209
  call void @llvm.dbg.declare(metadata i32* %i4, metadata !210, metadata !DIExpression()), !dbg !212
  %i4.reload78 = load volatile i32*, i32** %i4.reg2mem
  store i32 1, i32* %i4.reload78, align 4, !dbg !212
  store i32 1190724636, i32* %switchVar
  br label %loopEnd

for.cond5:                                        ; preds = %loopEntry
  %185 = load i32, i32* @x.7
  %186 = load i32, i32* @y.8
  %187 = add i32 %185, -1581484694
  %188 = sub i32 %187, 1
  %189 = sub i32 %188, -1581484694
  %190 = sub i32 %185, 1
  %191 = mul i32 %185, %189
  %192 = urem i32 %191, 2
  %193 = icmp eq i32 %192, 0
  %194 = icmp slt i32 %186, 10
  %195 = and i1 %193, %194
  %196 = xor i1 %193, %194
  %197 = or i1 %195, %196
  %198 = or i1 %193, %194
  %199 = select i1 %197, i32 -1339306466, i32 316628072
  store i32 %199, i32* %switchVar
  br label %loopEnd

originalBB31:                                     ; preds = %loopEntry
  %i4.reload77 = load volatile i32*, i32** %i4.reg2mem
  %200 = load i32, i32* %i4.reload77, align 4, !dbg !213
  %n.reload45 = load volatile i32*, i32** %n.reg2mem
  %201 = load i32, i32* %n.reload45, align 4, !dbg !215
  %cmp6 = icmp sle i32 %200, %201, !dbg !216
  store i1 %cmp6, i1* %cmp6.reg2mem
  %202 = load i32, i32* @x.7
  %203 = load i32, i32* @y.8
  %204 = add i32 %202, -663935695
  %205 = sub i32 %204, 1
  %206 = sub i32 %205, -663935695
  %207 = sub i32 %202, 1
  %208 = mul i32 %202, %206
  %209 = urem i32 %208, 2
  %210 = icmp eq i32 %209, 0
  %211 = icmp slt i32 %203, 10
  %212 = and i1 %210, %211
  %213 = xor i1 %210, %211
  %214 = or i1 %212, %213
  %215 = or i1 %210, %211
  %216 = select i1 %214, i32 1606230202, i32 316628072
  store i32 %216, i32* %switchVar
  br label %loopEnd

originalBBpart233:                                ; preds = %loopEntry
  %cmp6.reload = load volatile i1, i1* %cmp6.reg2mem
  %217 = select i1 %cmp6.reload, i32 1660671607, i32 -1751347664
  store i32 %217, i32* %switchVar
  br label %loopEnd

for.body8:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !217, metadata !DIExpression()), !dbg !219
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %218 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !220
  %i4.reload76 = load volatile i32*, i32** %i4.reg2mem
  %219 = load i32, i32* %i4.reload76, align 4, !dbg !221
  %idxprom9 = sext i32 %219 to i64, !dbg !220
  %arrayidx10 = getelementptr inbounds i8*, i8** %218, i64 %idxprom9, !dbg !220
  %220 = load i8*, i8** %arrayidx10, align 8, !dbg !220
  %call11 = call i32 @atoi(i8* %220), !dbg !222
  %value.reload79 = load volatile i32*, i32** %value.reg2mem
  store i32 %call11, i32* %value.reload79, align 4, !dbg !219
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %221 = load i32, i32* %value.reload, align 4, !dbg !223
  %prefix_sum.reload50 = load volatile i32*, i32** %prefix_sum.reg2mem
  %222 = load i32, i32* %prefix_sum.reload50, align 4, !dbg !224
  %223 = sub i32 0, %222
  %224 = sub i32 0, %221
  %225 = add i32 %223, %224
  %226 = sub i32 0, %225
  %add12 = add nsw i32 %222, %221, !dbg !224
  %prefix_sum.reload49 = load volatile i32*, i32** %prefix_sum.reg2mem
  store i32 %226, i32* %prefix_sum.reload49, align 4, !dbg !224
  call void @llvm.dbg.declare(metadata i32* %count, metadata !225, metadata !DIExpression()), !dbg !226
  %table.reload63 = load volatile %struct.Pair***, %struct.Pair**** %table.reg2mem
  %227 = load %struct.Pair**, %struct.Pair*** %table.reload63, align 8, !dbg !227
  %size.reload56 = load volatile i32*, i32** %size.reg2mem
  %228 = load i32, i32* %size.reload56, align 4, !dbg !228
  %prefix_sum.reload48 = load volatile i32*, i32** %prefix_sum.reg2mem
  %229 = load i32, i32* %prefix_sum.reload48, align 4, !dbg !229
  %call13 = call i32 @get(%struct.Pair** %227, i32 %228, i32 %229), !dbg !230
  %count.reload80 = load volatile i32*, i32** %count.reg2mem
  store i32 %call13, i32* %count.reload80, align 4, !dbg !226
  %count.reload = load volatile i32*, i32** %count.reg2mem
  %230 = load i32, i32* %count.reload, align 4, !dbg !231
  %total.reload53 = load volatile i32*, i32** %total.reg2mem
  %231 = load i32, i32* %total.reload53, align 4, !dbg !232
  %232 = sub i32 %231, 551508752
  %233 = add i32 %232, %230
  %234 = add i32 %233, 551508752
  %add14 = add nsw i32 %231, %230, !dbg !232
  %total.reload52 = load volatile i32*, i32** %total.reg2mem
  store i32 %234, i32* %total.reload52, align 4, !dbg !232
  %table.reload62 = load volatile %struct.Pair***, %struct.Pair**** %table.reg2mem
  %235 = load %struct.Pair**, %struct.Pair*** %table.reload62, align 8, !dbg !233
  %size.reload55 = load volatile i32*, i32** %size.reg2mem
  %236 = load i32, i32* %size.reload55, align 4, !dbg !234
  %prefix_sum.reload = load volatile i32*, i32** %prefix_sum.reg2mem
  %237 = load i32, i32* %prefix_sum.reload, align 4, !dbg !235
  call void @insert(%struct.Pair** %235, i32 %236, i32 %237), !dbg !236
  store i32 -1427065524, i32* %switchVar
  br label %loopEnd

for.inc15:                                        ; preds = %loopEntry
  %i4.reload75 = load volatile i32*, i32** %i4.reg2mem
  %238 = load i32, i32* %i4.reload75, align 4, !dbg !237
  %239 = sub i32 0, %238
  %240 = sub i32 0, 1
  %241 = add i32 %239, %240
  %242 = sub i32 0, %241
  %inc16 = add nsw i32 %238, 1, !dbg !237
  %i4.reload74 = load volatile i32*, i32** %i4.reg2mem
  store i32 %242, i32* %i4.reload74, align 4, !dbg !237
  store i32 1190724636, i32* %switchVar
  br label %loopEnd

for.end17:                                        ; preds = %loopEntry
  %total.reload = load volatile i32*, i32** %total.reg2mem
  %243 = load i32, i32* %total.reload, align 4, !dbg !238
  store i32 %243, i32* @result, align 4, !dbg !239
  %table.reload61 = load volatile %struct.Pair***, %struct.Pair**** %table.reg2mem
  %244 = load %struct.Pair**, %struct.Pair*** %table.reload61, align 8, !dbg !240
  %size.reload = load volatile i32*, i32** %size.reg2mem
  %245 = load i32, i32* %size.reload, align 4, !dbg !241
  call void @free_table(%struct.Pair** %244, i32 %245), !dbg !242
  %call18 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !243
  %retval.reload39 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload39, align 4, !dbg !244
  store i32 -1191646834, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload38 = load volatile i32*, i32** %retval.reg2mem
  %246 = load i32, i32* %retval.reload38, align 4, !dbg !245
  ret i32 %246, !dbg !245

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %prefix_sumalteredBB = alloca i32, align 4
  %totalalteredBB = alloca i32, align 4
  %sizealteredBB = alloca i32, align 4
  %tablealteredBB = alloca %struct.Pair**, align 8
  %ialteredBB = alloca i32, align 4
  %i4alteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  %countalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !246, metadata !DIExpression()), !dbg !168
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !260, metadata !DIExpression()), !dbg !170
  %247 = load i32, i32* %argc.addralteredBB, align 4, !dbg !171
  %cmpalteredBB = icmp sle i32 %247, 1, !dbg !173
  store i32 37317082, i32* %switchVar
  br label %loopEnd

originalBB19alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload, align 4, !dbg !174
  store i32 1237830633, i32* %switchVar
  br label %loopEnd

originalBB23alteredBB:                            ; preds = %loopEntry
  %table.reload = load volatile %struct.Pair***, %struct.Pair**** %table.reg2mem
  %248 = load %struct.Pair**, %struct.Pair*** %table.reload, align 8, !dbg !202
  %i.reload68 = load volatile i32*, i32** %i.reg2mem
  %249 = load i32, i32* %i.reload68, align 4, !dbg !204
  %idxpromalteredBB = sext i32 %249 to i64, !dbg !202
  %arrayidxalteredBB = getelementptr inbounds %struct.Pair*, %struct.Pair** %248, i64 %idxpromalteredBB, !dbg !202
  store %struct.Pair* null, %struct.Pair** %arrayidxalteredBB, align 8, !dbg !205
  store i32 1685754784, i32* %switchVar
  br label %loopEnd

originalBB27alteredBB:                            ; preds = %loopEntry
  %i.reload67 = load volatile i32*, i32** %i.reg2mem
  %250 = load i32, i32* %i.reload67, align 4, !dbg !206
  %_ = shl i32 %250, 1
  %251 = sub i32 0, 1
  %252 = sub i32 %250, %251
  %incalteredBB = add nsw i32 %250, 1, !dbg !206
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %252, i32* %i.reload, align 4, !dbg !206
  store i32 -1935168116, i32* %switchVar
  br label %loopEnd

originalBB31alteredBB:                            ; preds = %loopEntry
  %i4.reload = load volatile i32*, i32** %i4.reg2mem
  %253 = load i32, i32* %i4.reload, align 4, !dbg !213
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %254 = load i32, i32* %n.reload, align 4, !dbg !215
  %cmp6alteredBB = icmp sle i32 %253, %254, !dbg !216
  store i32 -1339306466, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB31alteredBB, %originalBB27alteredBB, %originalBB23alteredBB, %originalBB19alteredBB, %originalBBalteredBB, %for.end17, %for.inc15, %for.body8, %originalBBpart233, %originalBB31, %for.cond5, %for.end, %originalBBpart229, %originalBB27, %for.inc, %originalBBpart225, %originalBB23, %for.body, %for.cond, %if.end, %originalBBpart221, %originalBB19, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!16, !17, !18}
!llvm.ident = !{!19}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !15, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !14}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 128, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c", directory: "/CC-Artifact")
!9 = !{!10, !12, !13}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "sum", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !7, file: !8, line: 30, baseType: !6, size: 64, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!15 = !{!0}
!16 = !{i32 7, !"Dwarf Version", i32 4}
!17 = !{i32 2, !"Debug Info Version", i32 3}
!18 = !{i32 1, !"wchar_size", i32 4}
!19 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!20 = distinct !DISubprogram(name: "hash", scope: !8, file: !8, line: 34, type: !21, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!21 = !DISubroutineType(types: !22)
!22 = !{!11, !11, !11}
!23 = !DILocalVariable(name: "x", arg: 1, scope: !20, file: !8, line: 34, type: !11)
!24 = !DILocation(line: 34, column: 14, scope: !20)
!25 = !DILocalVariable(name: "size", arg: 2, scope: !20, file: !8, line: 34, type: !11)
!26 = !DILocation(line: 34, column: 21, scope: !20)
!27 = !DILocation(line: 35, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !20, file: !8, line: 35, column: 9)
!29 = !DILocation(line: 35, column: 11, scope: !28)
!30 = !DILocation(line: 35, column: 21, scope: !28)
!31 = !DILocation(line: 35, column: 20, scope: !28)
!32 = !DILocation(line: 35, column: 23, scope: !28)
!33 = !DILocation(line: 35, column: 18, scope: !28)
!34 = !DILocation(line: 36, column: 12, scope: !20)
!35 = !DILocation(line: 36, column: 16, scope: !20)
!36 = !DILocation(line: 36, column: 14, scope: !20)
!37 = !DILocation(line: 36, column: 5, scope: !20)
!38 = distinct !DISubprogram(name: "insert", scope: !8, file: !8, line: 40, type: !39, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!39 = !DISubroutineType(types: !40)
!40 = !{null, !14, !11, !11}
!41 = !DILocalVariable(name: "table", arg: 1, scope: !38, file: !8, line: 40, type: !14)
!42 = !DILocation(line: 40, column: 27, scope: !38)
!43 = !DILocalVariable(name: "size", arg: 2, scope: !38, file: !8, line: 40, type: !11)
!44 = !DILocation(line: 40, column: 38, scope: !38)
!45 = !DILocalVariable(name: "sum", arg: 3, scope: !38, file: !8, line: 40, type: !11)
!46 = !DILocation(line: 40, column: 48, scope: !38)
!47 = !DILocalVariable(name: "h", scope: !38, file: !8, line: 41, type: !11)
!48 = !DILocation(line: 41, column: 9, scope: !38)
!49 = !DILocation(line: 41, column: 18, scope: !38)
!50 = !DILocation(line: 41, column: 23, scope: !38)
!51 = !DILocation(line: 41, column: 13, scope: !38)
!52 = !DILocalVariable(name: "node", scope: !38, file: !8, line: 42, type: !6)
!53 = !DILocation(line: 42, column: 18, scope: !38)
!54 = !DILocation(line: 42, column: 25, scope: !38)
!55 = !DILocation(line: 42, column: 31, scope: !38)
!56 = !DILocation(line: 43, column: 12, scope: !38)
!57 = !DILocation(line: 43, column: 5, scope: !38)
!58 = !DILocation(line: 44, column: 13, scope: !59)
!59 = distinct !DILexicalBlock(scope: !60, file: !8, line: 44, column: 13)
!60 = distinct !DILexicalBlock(scope: !38, file: !8, line: 43, column: 18)
!61 = !DILocation(line: 44, column: 19, scope: !59)
!62 = !DILocation(line: 44, column: 26, scope: !59)
!63 = !DILocation(line: 44, column: 23, scope: !59)
!64 = !DILocation(line: 45, column: 13, scope: !65)
!65 = distinct !DILexicalBlock(scope: !59, file: !8, line: 44, column: 31)
!66 = !DILocation(line: 45, column: 19, scope: !65)
!67 = !DILocation(line: 45, column: 24, scope: !65)
!68 = !DILocation(line: 48, column: 16, scope: !60)
!69 = !DILocation(line: 48, column: 22, scope: !60)
!70 = !DILocation(line: 48, column: 14, scope: !60)
!71 = !DILocalVariable(name: "new_node", scope: !38, file: !8, line: 50, type: !6)
!72 = !DILocation(line: 50, column: 18, scope: !38)
!73 = !DILocation(line: 50, column: 44, scope: !38)
!74 = !DILocation(line: 50, column: 29, scope: !38)
!75 = !DILocation(line: 51, column: 21, scope: !38)
!76 = !DILocation(line: 51, column: 5, scope: !38)
!77 = !DILocation(line: 51, column: 15, scope: !38)
!78 = !DILocation(line: 51, column: 19, scope: !38)
!79 = !DILocation(line: 52, column: 5, scope: !38)
!80 = !DILocation(line: 52, column: 15, scope: !38)
!81 = !DILocation(line: 52, column: 21, scope: !38)
!82 = !DILocation(line: 53, column: 22, scope: !38)
!83 = !DILocation(line: 53, column: 28, scope: !38)
!84 = !DILocation(line: 53, column: 5, scope: !38)
!85 = !DILocation(line: 53, column: 15, scope: !38)
!86 = !DILocation(line: 53, column: 20, scope: !38)
!87 = !DILocation(line: 54, column: 16, scope: !38)
!88 = !DILocation(line: 54, column: 5, scope: !38)
!89 = !DILocation(line: 54, column: 11, scope: !38)
!90 = !DILocation(line: 54, column: 14, scope: !38)
!91 = !DILocation(line: 55, column: 1, scope: !38)
!92 = distinct !DISubprogram(name: "get", scope: !8, file: !8, line: 58, type: !93, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!93 = !DISubroutineType(types: !94)
!94 = !{!11, !14, !11, !11}
!95 = !DILocalVariable(name: "table", arg: 1, scope: !92, file: !8, line: 58, type: !14)
!96 = !DILocation(line: 58, column: 23, scope: !92)
!97 = !DILocalVariable(name: "size", arg: 2, scope: !92, file: !8, line: 58, type: !11)
!98 = !DILocation(line: 58, column: 34, scope: !92)
!99 = !DILocalVariable(name: "sum", arg: 3, scope: !92, file: !8, line: 58, type: !11)
!100 = !DILocation(line: 58, column: 44, scope: !92)
!101 = !DILocalVariable(name: "h", scope: !92, file: !8, line: 59, type: !11)
!102 = !DILocation(line: 59, column: 9, scope: !92)
!103 = !DILocation(line: 59, column: 18, scope: !92)
!104 = !DILocation(line: 59, column: 23, scope: !92)
!105 = !DILocation(line: 59, column: 13, scope: !92)
!106 = !DILocalVariable(name: "node", scope: !92, file: !8, line: 60, type: !6)
!107 = !DILocation(line: 60, column: 18, scope: !92)
!108 = !DILocation(line: 60, column: 25, scope: !92)
!109 = !DILocation(line: 60, column: 31, scope: !92)
!110 = !DILocation(line: 61, column: 12, scope: !92)
!111 = !DILocation(line: 61, column: 5, scope: !92)
!112 = !DILocation(line: 62, column: 13, scope: !113)
!113 = distinct !DILexicalBlock(scope: !114, file: !8, line: 62, column: 13)
!114 = distinct !DILexicalBlock(scope: !92, file: !8, line: 61, column: 18)
!115 = !DILocation(line: 62, column: 19, scope: !113)
!116 = !DILocation(line: 62, column: 26, scope: !113)
!117 = !DILocation(line: 62, column: 23, scope: !113)
!118 = !DILocation(line: 63, column: 20, scope: !119)
!119 = distinct !DILexicalBlock(scope: !113, file: !8, line: 62, column: 31)
!120 = !DILocation(line: 63, column: 26, scope: !119)
!121 = !DILocation(line: 63, column: 13, scope: !119)
!122 = !DILocation(line: 65, column: 16, scope: !114)
!123 = !DILocation(line: 65, column: 22, scope: !114)
!124 = !DILocation(line: 65, column: 14, scope: !114)
!125 = !DILocation(line: 67, column: 5, scope: !92)
!126 = !DILocation(line: 68, column: 1, scope: !92)
!127 = distinct !DISubprogram(name: "free_table", scope: !8, file: !8, line: 71, type: !128, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!128 = !DISubroutineType(types: !129)
!129 = !{null, !14, !11}
!130 = !DILocalVariable(name: "table", arg: 1, scope: !127, file: !8, line: 71, type: !14)
!131 = !DILocation(line: 71, column: 31, scope: !127)
!132 = !DILocalVariable(name: "size", arg: 2, scope: !127, file: !8, line: 71, type: !11)
!133 = !DILocation(line: 71, column: 42, scope: !127)
!134 = !DILocalVariable(name: "i", scope: !135, file: !8, line: 72, type: !11)
!135 = distinct !DILexicalBlock(scope: !127, file: !8, line: 72, column: 5)
!136 = !DILocation(line: 72, column: 14, scope: !135)
!137 = !DILocation(line: 72, column: 21, scope: !138)
!138 = distinct !DILexicalBlock(scope: !135, file: !8, line: 72, column: 5)
!139 = !DILocation(line: 72, column: 25, scope: !138)
!140 = !DILocation(line: 72, column: 23, scope: !138)
!141 = !DILocalVariable(name: "node", scope: !142, file: !8, line: 73, type: !6)
!142 = distinct !DILexicalBlock(scope: !138, file: !8, line: 72, column: 36)
!143 = !DILocation(line: 73, column: 22, scope: !142)
!144 = !DILocation(line: 73, column: 29, scope: !142)
!145 = !DILocation(line: 73, column: 35, scope: !142)
!146 = !DILocation(line: 74, column: 16, scope: !142)
!147 = !DILocation(line: 74, column: 9, scope: !142)
!148 = !DILocalVariable(name: "tmp", scope: !149, file: !8, line: 75, type: !6)
!149 = distinct !DILexicalBlock(scope: !142, file: !8, line: 74, column: 22)
!150 = !DILocation(line: 75, column: 26, scope: !149)
!151 = !DILocation(line: 75, column: 32, scope: !149)
!152 = !DILocation(line: 76, column: 20, scope: !149)
!153 = !DILocation(line: 76, column: 26, scope: !149)
!154 = !DILocation(line: 76, column: 18, scope: !149)
!155 = !DILocation(line: 77, column: 18, scope: !149)
!156 = !DILocation(line: 77, column: 13, scope: !149)
!157 = !DILocation(line: 72, column: 32, scope: !138)
!158 = !DILocation(line: 80, column: 10, scope: !127)
!159 = !DILocation(line: 80, column: 5, scope: !127)
!160 = !DILocation(line: 81, column: 1, scope: !127)
!161 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 83, type: !162, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!162 = !DISubroutineType(types: !163)
!163 = !{!11, !11, !164}
!164 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !165, size: 64)
!165 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !166, size: 64)
!166 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!167 = !DILocalVariable(name: "argc", arg: 1, scope: !161, file: !8, line: 83, type: !11)
!168 = !DILocation(line: 83, column: 14, scope: !161)
!169 = !DILocalVariable(name: "argv", arg: 2, scope: !161, file: !8, line: 83, type: !164)
!170 = !DILocation(line: 83, column: 26, scope: !161)
!171 = !DILocation(line: 84, column: 9, scope: !172)
!172 = distinct !DILexicalBlock(scope: !161, file: !8, line: 84, column: 9)
!173 = !DILocation(line: 84, column: 14, scope: !172)
!174 = !DILocation(line: 85, column: 9, scope: !175)
!175 = distinct !DILexicalBlock(scope: !172, file: !8, line: 84, column: 20)
!176 = !DILocalVariable(name: "n", scope: !161, file: !8, line: 88, type: !11)
!177 = !DILocation(line: 88, column: 9, scope: !161)
!178 = !DILocation(line: 88, column: 13, scope: !161)
!179 = !DILocation(line: 88, column: 18, scope: !161)
!180 = !DILocalVariable(name: "prefix_sum", scope: !161, file: !8, line: 89, type: !11)
!181 = !DILocation(line: 89, column: 9, scope: !161)
!182 = !DILocalVariable(name: "total", scope: !161, file: !8, line: 90, type: !11)
!183 = !DILocation(line: 90, column: 9, scope: !161)
!184 = !DILocalVariable(name: "size", scope: !161, file: !8, line: 93, type: !11)
!185 = !DILocation(line: 93, column: 9, scope: !161)
!186 = !DILocation(line: 93, column: 16, scope: !161)
!187 = !DILocation(line: 93, column: 18, scope: !161)
!188 = !DILocation(line: 93, column: 22, scope: !161)
!189 = !DILocalVariable(name: "table", scope: !161, file: !8, line: 94, type: !14)
!190 = !DILocation(line: 94, column: 19, scope: !161)
!191 = !DILocation(line: 94, column: 50, scope: !161)
!192 = !DILocation(line: 94, column: 55, scope: !161)
!193 = !DILocation(line: 94, column: 43, scope: !161)
!194 = !DILocation(line: 94, column: 27, scope: !161)
!195 = !DILocalVariable(name: "i", scope: !196, file: !8, line: 95, type: !11)
!196 = distinct !DILexicalBlock(scope: !161, file: !8, line: 95, column: 5)
!197 = !DILocation(line: 95, column: 14, scope: !196)
!198 = !DILocation(line: 95, column: 21, scope: !199)
!199 = distinct !DILexicalBlock(scope: !196, file: !8, line: 95, column: 5)
!200 = !DILocation(line: 95, column: 25, scope: !199)
!201 = !DILocation(line: 95, column: 23, scope: !199)
!202 = !DILocation(line: 96, column: 9, scope: !203)
!203 = distinct !DILexicalBlock(scope: !199, file: !8, line: 95, column: 36)
!204 = !DILocation(line: 96, column: 15, scope: !203)
!205 = !DILocation(line: 96, column: 18, scope: !203)
!206 = !DILocation(line: 95, column: 32, scope: !199)
!207 = !DILocation(line: 100, column: 12, scope: !161)
!208 = !DILocation(line: 100, column: 19, scope: !161)
!209 = !DILocation(line: 100, column: 5, scope: !161)
!210 = !DILocalVariable(name: "i", scope: !211, file: !8, line: 102, type: !11)
!211 = distinct !DILexicalBlock(scope: !161, file: !8, line: 102, column: 5)
!212 = !DILocation(line: 102, column: 14, scope: !211)
!213 = !DILocation(line: 102, column: 21, scope: !214)
!214 = distinct !DILexicalBlock(scope: !211, file: !8, line: 102, column: 5)
!215 = !DILocation(line: 102, column: 26, scope: !214)
!216 = !DILocation(line: 102, column: 23, scope: !214)
!217 = !DILocalVariable(name: "value", scope: !218, file: !8, line: 103, type: !11)
!218 = distinct !DILexicalBlock(scope: !214, file: !8, line: 102, column: 34)
!219 = !DILocation(line: 103, column: 13, scope: !218)
!220 = !DILocation(line: 103, column: 26, scope: !218)
!221 = !DILocation(line: 103, column: 31, scope: !218)
!222 = !DILocation(line: 103, column: 21, scope: !218)
!223 = !DILocation(line: 104, column: 23, scope: !218)
!224 = !DILocation(line: 104, column: 20, scope: !218)
!225 = !DILocalVariable(name: "count", scope: !218, file: !8, line: 106, type: !11)
!226 = !DILocation(line: 106, column: 13, scope: !218)
!227 = !DILocation(line: 106, column: 25, scope: !218)
!228 = !DILocation(line: 106, column: 32, scope: !218)
!229 = !DILocation(line: 106, column: 38, scope: !218)
!230 = !DILocation(line: 106, column: 21, scope: !218)
!231 = !DILocation(line: 107, column: 18, scope: !218)
!232 = !DILocation(line: 107, column: 15, scope: !218)
!233 = !DILocation(line: 108, column: 16, scope: !218)
!234 = !DILocation(line: 108, column: 23, scope: !218)
!235 = !DILocation(line: 108, column: 29, scope: !218)
!236 = !DILocation(line: 108, column: 9, scope: !218)
!237 = !DILocation(line: 102, column: 30, scope: !214)
!238 = !DILocation(line: 111, column: 14, scope: !161)
!239 = !DILocation(line: 111, column: 12, scope: !161)
!240 = !DILocation(line: 113, column: 16, scope: !161)
!241 = !DILocation(line: 113, column: 23, scope: !161)
!242 = !DILocation(line: 113, column: 5, scope: !161)
!243 = !DILocation(line: 115, column: 5, scope: !161)
!244 = !DILocation(line: 117, column: 5, scope: !161)
!245 = !DILocation(line: 118, column: 1, scope: !161)
!246 = !DILocalVariable(name: "argc", arg: 1, scope: !247, file: !8, line: 83, type: !11)
!247 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 83, type: !162, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !248, retainedNodes: !4)
!248 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !249, globals: !257, splitDebugInlining: false, nameTableKind: None)
!249 = !{!250, !256}
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !251, size: 64)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 128, elements: !252)
!252 = !{!253, !254, !255}
!253 = !DIDerivedType(tag: DW_TAG_member, name: "sum", scope: !251, file: !8, line: 28, baseType: !11, size: 32)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !251, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !251, file: !8, line: 30, baseType: !250, size: 64, offset: 64)
!256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !250, size: 64)
!257 = !{!258}
!258 = !DIGlobalVariableExpression(var: !259, expr: !DIExpression())
!259 = distinct !DIGlobalVariable(name: "result", scope: !248, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!260 = !DILocalVariable(name: "argv", arg: 2, scope: !247, file: !8, line: 83, type: !164)

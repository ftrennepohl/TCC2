; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/perfect_squares.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/perfect_squares.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_perfect_square(i32 %n) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %x = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -477060499, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar13 = load i32, i32* %switchVar
  switch i32 %switchVar13, label %switchDefault [
    i32 -477060499, label %first
    i32 -749065470, label %if.then
    i32 1509780685, label %if.end
    i32 571625721, label %while.cond
    i32 819668949, label %while.body
    i32 -800499464, label %while.end
    i32 -561189518, label %originalBB
    i32 -652892851, label %originalBBpart2
    i32 1917080220, label %return
    i32 -1528360095, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 -749065470, i32 1509780685
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 1917080220, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %x, metadata !22, metadata !DIExpression()), !dbg !23
  store i32 0, i32* %x, align 4, !dbg !23
  store i32 571625721, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %2 = load i32, i32* %x, align 4, !dbg !24
  %3 = load i32, i32* %x, align 4, !dbg !25
  %mul = mul nsw i32 %2, %3, !dbg !26
  %4 = load i32, i32* %n.addr, align 4, !dbg !27
  %cmp1 = icmp slt i32 %mul, %4, !dbg !28
  %5 = select i1 %cmp1, i32 819668949, i32 -800499464
  store i32 %5, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %6 = load i32, i32* %x, align 4, !dbg !29
  %7 = sub i32 0, 1
  %8 = sub i32 %6, %7
  %inc = add nsw i32 %6, 1, !dbg !29
  store i32 %8, i32* %x, align 4, !dbg !29
  store i32 571625721, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %9 = load i32, i32* @x
  %10 = load i32, i32* @y
  %11 = sub i32 %9, 308226858
  %12 = sub i32 %11, 1
  %13 = add i32 %12, 308226858
  %14 = sub i32 %9, 1
  %15 = mul i32 %9, %13
  %16 = urem i32 %15, 2
  %17 = icmp eq i32 %16, 0
  %18 = icmp slt i32 %10, 10
  %19 = and i1 %17, %18
  %20 = xor i1 %17, %18
  %21 = or i1 %19, %20
  %22 = or i1 %17, %18
  %23 = select i1 %21, i32 -561189518, i32 -1528360095
  store i32 %23, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %24 = load i32, i32* %x, align 4, !dbg !31
  %25 = load i32, i32* %x, align 4, !dbg !32
  %mul2 = mul nsw i32 %24, %25, !dbg !33
  %26 = load i32, i32* %n.addr, align 4, !dbg !34
  %cmp3 = icmp eq i32 %mul2, %26, !dbg !35
  %conv = zext i1 %cmp3 to i32, !dbg !35
  store i32 %conv, i32* %retval, align 4, !dbg !36
  %27 = load i32, i32* @x
  %28 = load i32, i32* @y
  %29 = sub i32 0, 1
  %30 = add i32 %27, %29
  %31 = sub i32 %27, 1
  %32 = mul i32 %27, %30
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %28, 10
  %36 = xor i1 %34, true
  %37 = xor i1 %35, true
  %38 = xor i1 true, true
  %39 = and i1 %36, true
  %40 = and i1 %34, %38
  %41 = and i1 %37, true
  %42 = and i1 %35, %38
  %43 = or i1 %39, %40
  %44 = or i1 %41, %42
  %45 = xor i1 %43, %44
  %46 = or i1 %36, %37
  %47 = xor i1 %46, true
  %48 = or i1 true, %38
  %49 = and i1 %47, %48
  %50 = or i1 %45, %49
  %51 = or i1 %34, %35
  %52 = select i1 %50, i32 -652892851, i32 -1528360095
  store i32 %52, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1917080220, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %53 = load i32, i32* %retval, align 4, !dbg !37
  ret i32 %53, !dbg !37

originalBBalteredBB:                              ; preds = %loopEntry
  %54 = load i32, i32* %x, align 4, !dbg !31
  %55 = load i32, i32* %x, align 4, !dbg !32
  %56 = add i32 0, -1772292678
  %57 = sub i32 %56, %54
  %58 = sub i32 %57, -1772292678
  %_ = sub i32 0, %54
  %59 = sub i32 %58, 552916623
  %60 = add i32 %59, %55
  %61 = add i32 %60, 552916623
  %gen = add i32 %58, %55
  %62 = sub i32 %54, 1712478999
  %63 = sub i32 %62, %55
  %64 = add i32 %63, 1712478999
  %_4 = sub i32 %54, %55
  %gen5 = mul i32 %64, %55
  %65 = sub i32 0, %54
  %66 = add i32 0, %65
  %_6 = sub i32 0, %54
  %67 = sub i32 0, %55
  %68 = sub i32 %66, %67
  %gen7 = add i32 %66, %55
  %69 = sub i32 0, %55
  %70 = add i32 %54, %69
  %_8 = sub i32 %54, %55
  %gen9 = mul i32 %70, %55
  %_10 = shl i32 %54, %55
  %71 = add i32 %54, -532275
  %72 = sub i32 %71, %55
  %73 = sub i32 %72, -532275
  %_11 = sub i32 %54, %55
  %gen12 = mul i32 %73, %55
  %mul2alteredBB = mul nsw i32 %54, %55, !dbg !33
  %74 = load i32, i32* %n.addr, align 4, !dbg !34
  %cmp3alteredBB = icmp eq i32 %mul2alteredBB, %74, !dbg !35
  %convalteredBB = zext i1 %cmp3alteredBB to i32, !dbg !35
  store i32 %convalteredBB, i32* %retval, align 4, !dbg !36
  store i32 -561189518, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBBpart2, %originalBB, %while.end, %while.body, %while.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !38 {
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
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !44, metadata !DIExpression()), !dbg !45
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !46, metadata !DIExpression()), !dbg !47
  %0 = load i32, i32* %argc.addr, align 4, !dbg !48
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -317726076, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar15 = load i32, i32* %switchVar
  switch i32 %switchVar15, label %switchDefault [
    i32 -317726076, label %first
    i32 613790475, label %if.then
    i32 -874262244, label %if.end
    i32 633503960, label %for.cond
    i32 1205816686, label %for.body
    i32 1829174909, label %originalBB
    i32 -448586616, label %originalBBpart2
    i32 2114429502, label %if.then3
    i32 -1246273283, label %if.end4
    i32 968771204, label %for.inc
    i32 872381527, label %for.end
    i32 962933171, label %originalBB7
    i32 1320854122, label %originalBBpart29
    i32 1934751502, label %return
    i32 -1169417504, label %originalBB11
    i32 -718511549, label %originalBBpart213
    i32 -644125362, label %originalBBalteredBB
    i32 101455547, label %originalBB7alteredBB
    i32 -1482359379, label %originalBB11alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !50
  %1 = select i1 %cmp, i32 613790475, i32 -874262244
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !51
  store i32 1934751502, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !53, metadata !DIExpression()), !dbg !54
  store i32 0, i32* %count, align 4, !dbg !54
  call void @llvm.dbg.declare(metadata i32* %i, metadata !55, metadata !DIExpression()), !dbg !57
  store i32 1, i32* %i, align 4, !dbg !57
  store i32 633503960, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* %i, align 4, !dbg !58
  %3 = load i32, i32* %argc.addr, align 4, !dbg !60
  %cmp1 = icmp slt i32 %2, %3, !dbg !61
  %4 = select i1 %cmp1, i32 1205816686, i32 872381527
  store i32 %4, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !62, metadata !DIExpression()), !dbg !64
  %5 = load i32, i32* @x.1
  %6 = load i32, i32* @y.2
  %7 = add i32 %5, -172998205
  %8 = sub i32 %7, 1
  %9 = sub i32 %8, -172998205
  %10 = sub i32 %5, 1
  %11 = mul i32 %5, %9
  %12 = urem i32 %11, 2
  %13 = icmp eq i32 %12, 0
  %14 = icmp slt i32 %6, 10
  %15 = xor i1 %13, true
  %16 = xor i1 %14, true
  %17 = xor i1 false, true
  %18 = and i1 %15, false
  %19 = and i1 %13, %17
  %20 = and i1 %16, false
  %21 = and i1 %14, %17
  %22 = or i1 %18, %19
  %23 = or i1 %20, %21
  %24 = xor i1 %22, %23
  %25 = or i1 %15, %16
  %26 = xor i1 %25, true
  %27 = or i1 false, %17
  %28 = and i1 %26, %27
  %29 = or i1 %24, %28
  %30 = or i1 %13, %14
  %31 = select i1 %29, i32 1829174909, i32 -644125362
  store i32 %31, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %32 = load i8**, i8*** %argv.addr, align 8, !dbg !65
  %33 = load i32, i32* %i, align 4, !dbg !66
  %idxprom = sext i32 %33 to i64, !dbg !65
  %arrayidx = getelementptr inbounds i8*, i8** %32, i64 %idxprom, !dbg !65
  %34 = load i8*, i8** %arrayidx, align 8, !dbg !65
  %call = call i32 @atoi(i8* %34), !dbg !67
  store i32 %call, i32* %value, align 4, !dbg !64
  %35 = load i32, i32* %value, align 4, !dbg !68
  %call2 = call i32 @is_perfect_square(i32 %35), !dbg !70
  %tobool = icmp ne i32 %call2, 0, !dbg !70
  store i1 %tobool, i1* %tobool.reg2mem
  %36 = load i32, i32* @x.1
  %37 = load i32, i32* @y.2
  %38 = sub i32 %36, -412114445
  %39 = sub i32 %38, 1
  %40 = add i32 %39, -412114445
  %41 = sub i32 %36, 1
  %42 = mul i32 %36, %40
  %43 = urem i32 %42, 2
  %44 = icmp eq i32 %43, 0
  %45 = icmp slt i32 %37, 10
  %46 = and i1 %44, %45
  %47 = xor i1 %44, %45
  %48 = or i1 %46, %47
  %49 = or i1 %44, %45
  %50 = select i1 %48, i32 -448586616, i32 -644125362
  store i32 %50, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %51 = select i1 %tobool.reload, i32 2114429502, i32 -1246273283
  store i32 %51, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %52 = load i32, i32* %count, align 4, !dbg !71
  %53 = sub i32 0, 1
  %54 = sub i32 %52, %53
  %inc = add nsw i32 %52, 1, !dbg !71
  store i32 %54, i32* %count, align 4, !dbg !71
  store i32 -1246273283, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 968771204, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %55 = load i32, i32* %i, align 4, !dbg !73
  %56 = sub i32 0, 1
  %57 = sub i32 %55, %56
  %inc5 = add nsw i32 %55, 1, !dbg !73
  store i32 %57, i32* %i, align 4, !dbg !73
  store i32 633503960, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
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
  %69 = xor i1 false, true
  %70 = and i1 %67, false
  %71 = and i1 %65, %69
  %72 = and i1 %68, false
  %73 = and i1 %66, %69
  %74 = or i1 %70, %71
  %75 = or i1 %72, %73
  %76 = xor i1 %74, %75
  %77 = or i1 %67, %68
  %78 = xor i1 %77, true
  %79 = or i1 false, %69
  %80 = and i1 %78, %79
  %81 = or i1 %76, %80
  %82 = or i1 %65, %66
  %83 = select i1 %81, i32 962933171, i32 101455547
  store i32 %83, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %84 = load i32, i32* %count, align 4, !dbg !74
  store i32 %84, i32* @result, align 4, !dbg !75
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !76
  store i32 0, i32* %retval, align 4, !dbg !77
  %85 = load i32, i32* @x.1
  %86 = load i32, i32* @y.2
  %87 = sub i32 0, 1
  %88 = add i32 %85, %87
  %89 = sub i32 %85, 1
  %90 = mul i32 %85, %88
  %91 = urem i32 %90, 2
  %92 = icmp eq i32 %91, 0
  %93 = icmp slt i32 %86, 10
  %94 = xor i1 %92, true
  %95 = xor i1 %93, true
  %96 = xor i1 false, true
  %97 = and i1 %94, false
  %98 = and i1 %92, %96
  %99 = and i1 %95, false
  %100 = and i1 %93, %96
  %101 = or i1 %97, %98
  %102 = or i1 %99, %100
  %103 = xor i1 %101, %102
  %104 = or i1 %94, %95
  %105 = xor i1 %104, true
  %106 = or i1 false, %96
  %107 = and i1 %105, %106
  %108 = or i1 %103, %107
  %109 = or i1 %92, %93
  %110 = select i1 %108, i32 1320854122, i32 101455547
  store i32 %110, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  store i32 1934751502, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %111 = load i32, i32* @x.1
  %112 = load i32, i32* @y.2
  %113 = sub i32 0, 1
  %114 = add i32 %111, %113
  %115 = sub i32 %111, 1
  %116 = mul i32 %111, %114
  %117 = urem i32 %116, 2
  %118 = icmp eq i32 %117, 0
  %119 = icmp slt i32 %112, 10
  %120 = xor i1 %118, true
  %121 = xor i1 %119, true
  %122 = xor i1 false, true
  %123 = and i1 %120, false
  %124 = and i1 %118, %122
  %125 = and i1 %121, false
  %126 = and i1 %119, %122
  %127 = or i1 %123, %124
  %128 = or i1 %125, %126
  %129 = xor i1 %127, %128
  %130 = or i1 %120, %121
  %131 = xor i1 %130, true
  %132 = or i1 false, %122
  %133 = and i1 %131, %132
  %134 = or i1 %129, %133
  %135 = or i1 %118, %119
  %136 = select i1 %134, i32 -1169417504, i32 -1482359379
  store i32 %136, i32* %switchVar
  br label %loopEnd

originalBB11:                                     ; preds = %loopEntry
  %137 = load i32, i32* %retval, align 4, !dbg !78
  store i32 %137, i32* %.reg2mem16
  %138 = load i32, i32* @x.1
  %139 = load i32, i32* @y.2
  %140 = sub i32 %138, 232105877
  %141 = sub i32 %140, 1
  %142 = add i32 %141, 232105877
  %143 = sub i32 %138, 1
  %144 = mul i32 %138, %142
  %145 = urem i32 %144, 2
  %146 = icmp eq i32 %145, 0
  %147 = icmp slt i32 %139, 10
  %148 = and i1 %146, %147
  %149 = xor i1 %146, %147
  %150 = or i1 %148, %149
  %151 = or i1 %146, %147
  %152 = select i1 %150, i32 -718511549, i32 -1482359379
  store i32 %152, i32* %switchVar
  br label %loopEnd

originalBBpart213:                                ; preds = %loopEntry
  %.reload17 = load volatile i32, i32* %.reg2mem16
  ret i32 %.reload17, !dbg !78

originalBBalteredBB:                              ; preds = %loopEntry
  %153 = load i8**, i8*** %argv.addr, align 8, !dbg !65
  %154 = load i32, i32* %i, align 4, !dbg !66
  %idxpromalteredBB = sext i32 %154 to i64, !dbg !65
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %153, i64 %idxpromalteredBB, !dbg !65
  %155 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !65
  %callalteredBB = call i32 @atoi(i8* %155), !dbg !67
  store i32 %callalteredBB, i32* %value, align 4, !dbg !64
  %156 = load i32, i32* %value, align 4, !dbg !68
  %call2alteredBB = call i32 @is_perfect_square(i32 %156), !dbg !70
  %toboolalteredBB = icmp ne i32 %call2alteredBB, 0, !dbg !70
  store i32 1829174909, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %157 = load i32, i32* %count, align 4, !dbg !74
  store i32 %157, i32* @result, align 4, !dbg !75
  %call6alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !76
  store i32 0, i32* %retval, align 4, !dbg !77
  store i32 962933171, i32* %switchVar
  br label %loopEnd

originalBB11alteredBB:                            ; preds = %loopEntry
  %158 = load i32, i32* %retval, align 4, !dbg !78
  store i32 -1169417504, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB11alteredBB, %originalBB7alteredBB, %originalBBalteredBB, %originalBB11, %return, %originalBBpart29, %originalBB7, %for.end, %for.inc, %if.end4, %if.then3, %originalBBpart2, %originalBB, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/perfect_squares.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/perfect_squares.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_perfect_square", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 27, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 24, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 16)
!22 = !DILocalVariable(name: "x", scope: !12, file: !6, line: 26, type: !7)
!23 = !DILocation(line: 26, column: 9, scope: !12)
!24 = !DILocation(line: 27, column: 12, scope: !12)
!25 = !DILocation(line: 27, column: 16, scope: !12)
!26 = !DILocation(line: 27, column: 14, scope: !12)
!27 = !DILocation(line: 27, column: 20, scope: !12)
!28 = !DILocation(line: 27, column: 18, scope: !12)
!29 = !DILocation(line: 28, column: 10, scope: !30)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 23)
!31 = !DILocation(line: 30, column: 13, scope: !12)
!32 = !DILocation(line: 30, column: 17, scope: !12)
!33 = !DILocation(line: 30, column: 15, scope: !12)
!34 = !DILocation(line: 30, column: 22, scope: !12)
!35 = !DILocation(line: 30, column: 19, scope: !12)
!36 = !DILocation(line: 30, column: 5, scope: !12)
!37 = !DILocation(line: 31, column: 1, scope: !12)
!38 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 33, type: !39, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!39 = !DISubroutineType(types: !40)
!40 = !{!7, !7, !41}
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!43 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!44 = !DILocalVariable(name: "argc", arg: 1, scope: !38, file: !6, line: 33, type: !7)
!45 = !DILocation(line: 33, column: 14, scope: !38)
!46 = !DILocalVariable(name: "argv", arg: 2, scope: !38, file: !6, line: 33, type: !41)
!47 = !DILocation(line: 33, column: 26, scope: !38)
!48 = !DILocation(line: 34, column: 9, scope: !49)
!49 = distinct !DILexicalBlock(scope: !38, file: !6, line: 34, column: 9)
!50 = !DILocation(line: 34, column: 14, scope: !49)
!51 = !DILocation(line: 35, column: 9, scope: !52)
!52 = distinct !DILexicalBlock(scope: !49, file: !6, line: 34, column: 20)
!53 = !DILocalVariable(name: "count", scope: !38, file: !6, line: 38, type: !7)
!54 = !DILocation(line: 38, column: 9, scope: !38)
!55 = !DILocalVariable(name: "i", scope: !56, file: !6, line: 40, type: !7)
!56 = distinct !DILexicalBlock(scope: !38, file: !6, line: 40, column: 5)
!57 = !DILocation(line: 40, column: 14, scope: !56)
!58 = !DILocation(line: 40, column: 21, scope: !59)
!59 = distinct !DILexicalBlock(scope: !56, file: !6, line: 40, column: 5)
!60 = !DILocation(line: 40, column: 25, scope: !59)
!61 = !DILocation(line: 40, column: 23, scope: !59)
!62 = !DILocalVariable(name: "value", scope: !63, file: !6, line: 41, type: !7)
!63 = distinct !DILexicalBlock(scope: !59, file: !6, line: 40, column: 36)
!64 = !DILocation(line: 41, column: 13, scope: !63)
!65 = !DILocation(line: 41, column: 26, scope: !63)
!66 = !DILocation(line: 41, column: 31, scope: !63)
!67 = !DILocation(line: 41, column: 21, scope: !63)
!68 = !DILocation(line: 42, column: 31, scope: !69)
!69 = distinct !DILexicalBlock(scope: !63, file: !6, line: 42, column: 13)
!70 = !DILocation(line: 42, column: 13, scope: !69)
!71 = !DILocation(line: 43, column: 18, scope: !72)
!72 = distinct !DILexicalBlock(scope: !69, file: !6, line: 42, column: 39)
!73 = !DILocation(line: 40, column: 31, scope: !59)
!74 = !DILocation(line: 48, column: 14, scope: !38)
!75 = !DILocation(line: 48, column: 12, scope: !38)
!76 = !DILocation(line: 50, column: 5, scope: !38)
!77 = !DILocation(line: 52, column: 5, scope: !38)
!78 = !DILocation(line: 53, column: 1, scope: !38)

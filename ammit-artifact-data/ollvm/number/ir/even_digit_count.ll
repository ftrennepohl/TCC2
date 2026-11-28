; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/even_digit_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/even_digit_count.c"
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
  %.reg2mem16 = alloca i32
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 789309045, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar15 = load i32, i32* %switchVar
  switch i32 %switchVar15, label %switchDefault [
    i32 789309045, label %first
    i32 1881805854, label %if.then
    i32 -2037655287, label %originalBB
    i32 -1345181039, label %originalBBpart2
    i32 798359483, label %if.end
    i32 719888104, label %if.then2
    i32 -909306133, label %originalBB5
    i32 1789711383, label %originalBBpart29
    i32 2074903182, label %if.end3
    i32 1816184577, label %while.cond
    i32 -1030799102, label %while.body
    i32 -1977839254, label %while.end
    i32 -838735390, label %return
    i32 -1879086772, label %originalBB11
    i32 -1630732499, label %originalBBpart213
    i32 950622748, label %originalBBalteredBB
    i32 1297939202, label %originalBB5alteredBB
    i32 1379555301, label %originalBB11alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp eq i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 1881805854, i32 798359483
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = add i32 %2, -1540669409
  %5 = sub i32 %4, 1
  %6 = sub i32 %5, -1540669409
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = xor i1 %10, true
  %13 = xor i1 %11, true
  %14 = xor i1 false, true
  %15 = and i1 %12, false
  %16 = and i1 %10, %14
  %17 = and i1 %13, false
  %18 = and i1 %11, %14
  %19 = or i1 %15, %16
  %20 = or i1 %17, %18
  %21 = xor i1 %19, %20
  %22 = or i1 %12, %13
  %23 = xor i1 %22, true
  %24 = or i1 false, %14
  %25 = and i1 %23, %24
  %26 = or i1 %21, %25
  %27 = or i1 %10, %11
  %28 = select i1 %26, i32 -2037655287, i32 950622748
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !20
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = add i32 %29, 1160661400
  %32 = sub i32 %31, 1
  %33 = sub i32 %32, 1160661400
  %34 = sub i32 %29, 1
  %35 = mul i32 %29, %33
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %30, 10
  %39 = and i1 %37, %38
  %40 = xor i1 %37, %38
  %41 = or i1 %39, %40
  %42 = or i1 %37, %38
  %43 = select i1 %41, i32 -1345181039, i32 950622748
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -838735390, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %44 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1 = icmp slt i32 %44, 0, !dbg !24
  %45 = select i1 %cmp1, i32 719888104, i32 2074903182
  store i32 %45, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  %46 = load i32, i32* @x
  %47 = load i32, i32* @y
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
  %59 = select i1 %57, i32 -909306133, i32 1297939202
  store i32 %59, i32* %switchVar
  br label %loopEnd

originalBB5:                                      ; preds = %loopEntry
  %60 = load i32, i32* %n.addr, align 4, !dbg !25
  %61 = sub i32 0, %60
  %62 = add i32 0, %61
  %sub = sub nsw i32 0, %60, !dbg !27
  store i32 %62, i32* %n.addr, align 4, !dbg !28
  %63 = load i32, i32* @x
  %64 = load i32, i32* @y
  %65 = add i32 %63, 567125006
  %66 = sub i32 %65, 1
  %67 = sub i32 %66, 567125006
  %68 = sub i32 %63, 1
  %69 = mul i32 %63, %67
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %64, 10
  %73 = xor i1 %71, true
  %74 = xor i1 %72, true
  %75 = xor i1 false, true
  %76 = and i1 %73, false
  %77 = and i1 %71, %75
  %78 = and i1 %74, false
  %79 = and i1 %72, %75
  %80 = or i1 %76, %77
  %81 = or i1 %78, %79
  %82 = xor i1 %80, %81
  %83 = or i1 %73, %74
  %84 = xor i1 %83, true
  %85 = or i1 false, %75
  %86 = and i1 %84, %85
  %87 = or i1 %82, %86
  %88 = or i1 %71, %72
  %89 = select i1 %87, i32 1789711383, i32 1297939202
  store i32 %89, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  store i32 2074903182, i32* %switchVar
  br label %loopEnd

if.end3:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !29, metadata !DIExpression()), !dbg !30
  store i32 0, i32* %count, align 4, !dbg !30
  store i32 1816184577, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %90 = load i32, i32* %n.addr, align 4, !dbg !31
  %cmp4 = icmp sgt i32 %90, 0, !dbg !32
  %91 = select i1 %cmp4, i32 -1030799102, i32 -1977839254
  store i32 %91, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %92 = load i32, i32* %n.addr, align 4, !dbg !33
  %div = sdiv i32 %92, 10, !dbg !35
  store i32 %div, i32* %n.addr, align 4, !dbg !36
  %93 = load i32, i32* %count, align 4, !dbg !37
  %94 = sub i32 %93, 1679380483
  %95 = add i32 %94, 1
  %96 = add i32 %95, 1679380483
  %inc = add nsw i32 %93, 1, !dbg !37
  store i32 %96, i32* %count, align 4, !dbg !37
  store i32 1816184577, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %97 = load i32, i32* %count, align 4, !dbg !38
  store i32 %97, i32* %retval, align 4, !dbg !39
  store i32 -838735390, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %98 = load i32, i32* @x
  %99 = load i32, i32* @y
  %100 = sub i32 0, 1
  %101 = add i32 %98, %100
  %102 = sub i32 %98, 1
  %103 = mul i32 %98, %101
  %104 = urem i32 %103, 2
  %105 = icmp eq i32 %104, 0
  %106 = icmp slt i32 %99, 10
  %107 = and i1 %105, %106
  %108 = xor i1 %105, %106
  %109 = or i1 %107, %108
  %110 = or i1 %105, %106
  %111 = select i1 %109, i32 -1879086772, i32 1379555301
  store i32 %111, i32* %switchVar
  br label %loopEnd

originalBB11:                                     ; preds = %loopEntry
  %112 = load i32, i32* %retval, align 4, !dbg !40
  store i32 %112, i32* %.reg2mem16
  %113 = load i32, i32* @x
  %114 = load i32, i32* @y
  %115 = add i32 %113, -821031898
  %116 = sub i32 %115, 1
  %117 = sub i32 %116, -821031898
  %118 = sub i32 %113, 1
  %119 = mul i32 %113, %117
  %120 = urem i32 %119, 2
  %121 = icmp eq i32 %120, 0
  %122 = icmp slt i32 %114, 10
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
  %139 = select i1 %137, i32 -1630732499, i32 1379555301
  store i32 %139, i32* %switchVar
  br label %loopEnd

originalBBpart213:                                ; preds = %loopEntry
  %.reload17 = load volatile i32, i32* %.reg2mem16
  ret i32 %.reload17, !dbg !40

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !20
  store i32 -2037655287, i32* %switchVar
  br label %loopEnd

originalBB5alteredBB:                             ; preds = %loopEntry
  %140 = load i32, i32* %n.addr, align 4, !dbg !25
  %141 = sub i32 0, 0
  %142 = add i32 0, %141
  %_ = sub i32 0, 0
  %143 = sub i32 %142, -725664997
  %144 = add i32 %143, %140
  %145 = add i32 %144, -725664997
  %gen = add i32 %142, %140
  %_6 = shl i32 0, %140
  %_7 = shl i32 0, %140
  %146 = sub i32 0, %140
  %147 = add i32 0, %146
  %subalteredBB = sub nsw i32 0, %140, !dbg !27
  store i32 %147, i32* %n.addr, align 4, !dbg !28
  store i32 -909306133, i32* %switchVar
  br label %loopEnd

originalBB11alteredBB:                            ; preds = %loopEntry
  %148 = load i32, i32* %retval, align 4, !dbg !40
  store i32 -1879086772, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB11alteredBB, %originalBB5alteredBB, %originalBBalteredBB, %originalBB11, %return, %while.end, %while.body, %while.cond, %if.end3, %originalBBpart29, %originalBB5, %if.then2, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !41 {
entry:
  %.reg2mem22 = alloca i32
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %even_digit_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %digits = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !47, metadata !DIExpression()), !dbg !48
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !49, metadata !DIExpression()), !dbg !50
  %0 = load i32, i32* %argc.addr, align 4, !dbg !51
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1844845201, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar21 = load i32, i32* %switchVar
  switch i32 %switchVar21, label %switchDefault [
    i32 1844845201, label %first
    i32 276621899, label %if.then
    i32 -1862770437, label %originalBB
    i32 1129189743, label %originalBBpart2
    i32 895215976, label %if.end
    i32 641330640, label %for.cond
    i32 -164248775, label %for.body
    i32 1038137099, label %if.then4
    i32 -1236091796, label %originalBB8
    i32 -879170687, label %originalBBpart211
    i32 921531502, label %if.end5
    i32 1435885886, label %for.inc
    i32 825976978, label %for.end
    i32 -823250626, label %originalBB13
    i32 -1164508183, label %originalBBpart215
    i32 -956275151, label %return
    i32 383850701, label %originalBB17
    i32 -767442919, label %originalBBpart219
    i32 -1845229353, label %originalBBalteredBB
    i32 -1571235263, label %originalBB8alteredBB
    i32 370188804, label %originalBB13alteredBB
    i32 374848911, label %originalBB17alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !53
  %1 = select i1 %cmp, i32 276621899, i32 895215976
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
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
  %27 = select i1 %25, i32 -1862770437, i32 -1845229353
  store i32 %27, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !54
  %28 = load i32, i32* @x.1
  %29 = load i32, i32* @y.2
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
  %41 = select i1 %39, i32 1129189743, i32 -1845229353
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -956275151, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %even_digit_count, metadata !56, metadata !DIExpression()), !dbg !57
  store i32 0, i32* %even_digit_count, align 4, !dbg !57
  call void @llvm.dbg.declare(metadata i32* %i, metadata !58, metadata !DIExpression()), !dbg !60
  store i32 1, i32* %i, align 4, !dbg !60
  store i32 641330640, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %42 = load i32, i32* %i, align 4, !dbg !61
  %43 = load i32, i32* %argc.addr, align 4, !dbg !63
  %cmp1 = icmp slt i32 %42, %43, !dbg !64
  %44 = select i1 %cmp1, i32 -164248775, i32 825976978
  store i32 %44, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !65, metadata !DIExpression()), !dbg !67
  %45 = load i8**, i8*** %argv.addr, align 8, !dbg !68
  %46 = load i32, i32* %i, align 4, !dbg !69
  %idxprom = sext i32 %46 to i64, !dbg !68
  %arrayidx = getelementptr inbounds i8*, i8** %45, i64 %idxprom, !dbg !68
  %47 = load i8*, i8** %arrayidx, align 8, !dbg !68
  %call = call i32 @atoi(i8* %47), !dbg !70
  store i32 %call, i32* %value, align 4, !dbg !67
  call void @llvm.dbg.declare(metadata i32* %digits, metadata !71, metadata !DIExpression()), !dbg !72
  %48 = load i32, i32* %value, align 4, !dbg !73
  %call2 = call i32 @digit_count(i32 %48), !dbg !74
  store i32 %call2, i32* %digits, align 4, !dbg !72
  %49 = load i32, i32* %digits, align 4, !dbg !75
  %rem = srem i32 %49, 2, !dbg !77
  %cmp3 = icmp eq i32 %rem, 0, !dbg !78
  %50 = select i1 %cmp3, i32 1038137099, i32 921531502
  store i32 %50, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %51 = load i32, i32* @x.1
  %52 = load i32, i32* @y.2
  %53 = add i32 %51, -1068288480
  %54 = sub i32 %53, 1
  %55 = sub i32 %54, -1068288480
  %56 = sub i32 %51, 1
  %57 = mul i32 %51, %55
  %58 = urem i32 %57, 2
  %59 = icmp eq i32 %58, 0
  %60 = icmp slt i32 %52, 10
  %61 = and i1 %59, %60
  %62 = xor i1 %59, %60
  %63 = or i1 %61, %62
  %64 = or i1 %59, %60
  %65 = select i1 %63, i32 -1236091796, i32 -1571235263
  store i32 %65, i32* %switchVar
  br label %loopEnd

originalBB8:                                      ; preds = %loopEntry
  %66 = load i32, i32* %even_digit_count, align 4, !dbg !79
  %67 = sub i32 %66, -940955355
  %68 = add i32 %67, 1
  %69 = add i32 %68, -940955355
  %inc = add nsw i32 %66, 1, !dbg !79
  store i32 %69, i32* %even_digit_count, align 4, !dbg !79
  %70 = load i32, i32* @x.1
  %71 = load i32, i32* @y.2
  %72 = sub i32 %70, 165191562
  %73 = sub i32 %72, 1
  %74 = add i32 %73, 165191562
  %75 = sub i32 %70, 1
  %76 = mul i32 %70, %74
  %77 = urem i32 %76, 2
  %78 = icmp eq i32 %77, 0
  %79 = icmp slt i32 %71, 10
  %80 = and i1 %78, %79
  %81 = xor i1 %78, %79
  %82 = or i1 %80, %81
  %83 = or i1 %78, %79
  %84 = select i1 %82, i32 -879170687, i32 -1571235263
  store i32 %84, i32* %switchVar
  br label %loopEnd

originalBBpart211:                                ; preds = %loopEntry
  store i32 921531502, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  store i32 1435885886, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %85 = load i32, i32* %i, align 4, !dbg !81
  %86 = sub i32 %85, -1839392929
  %87 = add i32 %86, 1
  %88 = add i32 %87, -1839392929
  %inc6 = add nsw i32 %85, 1, !dbg !81
  store i32 %88, i32* %i, align 4, !dbg !81
  store i32 641330640, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %89 = load i32, i32* @x.1
  %90 = load i32, i32* @y.2
  %91 = sub i32 0, 1
  %92 = add i32 %89, %91
  %93 = sub i32 %89, 1
  %94 = mul i32 %89, %92
  %95 = urem i32 %94, 2
  %96 = icmp eq i32 %95, 0
  %97 = icmp slt i32 %90, 10
  %98 = xor i1 %96, true
  %99 = xor i1 %97, true
  %100 = xor i1 true, true
  %101 = and i1 %98, true
  %102 = and i1 %96, %100
  %103 = and i1 %99, true
  %104 = and i1 %97, %100
  %105 = or i1 %101, %102
  %106 = or i1 %103, %104
  %107 = xor i1 %105, %106
  %108 = or i1 %98, %99
  %109 = xor i1 %108, true
  %110 = or i1 true, %100
  %111 = and i1 %109, %110
  %112 = or i1 %107, %111
  %113 = or i1 %96, %97
  %114 = select i1 %112, i32 -823250626, i32 370188804
  store i32 %114, i32* %switchVar
  br label %loopEnd

originalBB13:                                     ; preds = %loopEntry
  %115 = load i32, i32* %even_digit_count, align 4, !dbg !82
  store i32 %115, i32* @result, align 4, !dbg !83
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !84
  store i32 0, i32* %retval, align 4, !dbg !85
  %116 = load i32, i32* @x.1
  %117 = load i32, i32* @y.2
  %118 = sub i32 %116, 715732348
  %119 = sub i32 %118, 1
  %120 = add i32 %119, 715732348
  %121 = sub i32 %116, 1
  %122 = mul i32 %116, %120
  %123 = urem i32 %122, 2
  %124 = icmp eq i32 %123, 0
  %125 = icmp slt i32 %117, 10
  %126 = xor i1 %124, true
  %127 = xor i1 %125, true
  %128 = xor i1 false, true
  %129 = and i1 %126, false
  %130 = and i1 %124, %128
  %131 = and i1 %127, false
  %132 = and i1 %125, %128
  %133 = or i1 %129, %130
  %134 = or i1 %131, %132
  %135 = xor i1 %133, %134
  %136 = or i1 %126, %127
  %137 = xor i1 %136, true
  %138 = or i1 false, %128
  %139 = and i1 %137, %138
  %140 = or i1 %135, %139
  %141 = or i1 %124, %125
  %142 = select i1 %140, i32 -1164508183, i32 370188804
  store i32 %142, i32* %switchVar
  br label %loopEnd

originalBBpart215:                                ; preds = %loopEntry
  store i32 -956275151, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %143 = load i32, i32* @x.1
  %144 = load i32, i32* @y.2
  %145 = sub i32 %143, 1966489153
  %146 = sub i32 %145, 1
  %147 = add i32 %146, 1966489153
  %148 = sub i32 %143, 1
  %149 = mul i32 %143, %147
  %150 = urem i32 %149, 2
  %151 = icmp eq i32 %150, 0
  %152 = icmp slt i32 %144, 10
  %153 = xor i1 %151, true
  %154 = xor i1 %152, true
  %155 = xor i1 true, true
  %156 = and i1 %153, true
  %157 = and i1 %151, %155
  %158 = and i1 %154, true
  %159 = and i1 %152, %155
  %160 = or i1 %156, %157
  %161 = or i1 %158, %159
  %162 = xor i1 %160, %161
  %163 = or i1 %153, %154
  %164 = xor i1 %163, true
  %165 = or i1 true, %155
  %166 = and i1 %164, %165
  %167 = or i1 %162, %166
  %168 = or i1 %151, %152
  %169 = select i1 %167, i32 383850701, i32 374848911
  store i32 %169, i32* %switchVar
  br label %loopEnd

originalBB17:                                     ; preds = %loopEntry
  %170 = load i32, i32* %retval, align 4, !dbg !86
  store i32 %170, i32* %.reg2mem22
  %171 = load i32, i32* @x.1
  %172 = load i32, i32* @y.2
  %173 = sub i32 %171, -479618769
  %174 = sub i32 %173, 1
  %175 = add i32 %174, -479618769
  %176 = sub i32 %171, 1
  %177 = mul i32 %171, %175
  %178 = urem i32 %177, 2
  %179 = icmp eq i32 %178, 0
  %180 = icmp slt i32 %172, 10
  %181 = xor i1 %179, true
  %182 = xor i1 %180, true
  %183 = xor i1 true, true
  %184 = and i1 %181, true
  %185 = and i1 %179, %183
  %186 = and i1 %182, true
  %187 = and i1 %180, %183
  %188 = or i1 %184, %185
  %189 = or i1 %186, %187
  %190 = xor i1 %188, %189
  %191 = or i1 %181, %182
  %192 = xor i1 %191, true
  %193 = or i1 true, %183
  %194 = and i1 %192, %193
  %195 = or i1 %190, %194
  %196 = or i1 %179, %180
  %197 = select i1 %195, i32 -767442919, i32 374848911
  store i32 %197, i32* %switchVar
  br label %loopEnd

originalBBpart219:                                ; preds = %loopEntry
  %.reload23 = load volatile i32, i32* %.reg2mem22
  ret i32 %.reload23, !dbg !86

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !54
  store i32 -1862770437, i32* %switchVar
  br label %loopEnd

originalBB8alteredBB:                             ; preds = %loopEntry
  %198 = load i32, i32* %even_digit_count, align 4, !dbg !79
  %_ = shl i32 %198, 1
  %199 = sub i32 0, 1
  %200 = add i32 %198, %199
  %_9 = sub i32 %198, 1
  %gen = mul i32 %200, 1
  %201 = sub i32 0, %198
  %202 = sub i32 0, 1
  %203 = add i32 %201, %202
  %204 = sub i32 0, %203
  %incalteredBB = add nsw i32 %198, 1, !dbg !79
  store i32 %204, i32* %even_digit_count, align 4, !dbg !79
  store i32 -1236091796, i32* %switchVar
  br label %loopEnd

originalBB13alteredBB:                            ; preds = %loopEntry
  %205 = load i32, i32* %even_digit_count, align 4, !dbg !82
  store i32 %205, i32* @result, align 4, !dbg !83
  %call7alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !84
  store i32 0, i32* %retval, align 4, !dbg !85
  store i32 -823250626, i32* %switchVar
  br label %loopEnd

originalBB17alteredBB:                            ; preds = %loopEntry
  %206 = load i32, i32* %retval, align 4, !dbg !86
  store i32 383850701, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB17alteredBB, %originalBB13alteredBB, %originalBB8alteredBB, %originalBBalteredBB, %originalBB17, %return, %originalBBpart215, %originalBB13, %for.end, %for.inc, %if.end5, %originalBBpart211, %originalBB8, %if.then4, %for.body, %for.cond, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/even_digit_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/even_digit_count.c", directory: "/CC-Artifact")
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
!56 = !DILocalVariable(name: "even_digit_count", scope: !41, file: !6, line: 43, type: !7)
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
!79 = !DILocation(line: 49, column: 29, scope: !80)
!80 = distinct !DILexicalBlock(scope: !76, file: !6, line: 48, column: 30)
!81 = !DILocation(line: 45, column: 31, scope: !62)
!82 = !DILocation(line: 53, column: 14, scope: !41)
!83 = !DILocation(line: 53, column: 12, scope: !41)
!84 = !DILocation(line: 55, column: 5, scope: !41)
!85 = !DILocation(line: 57, column: 5, scope: !41)
!86 = !DILocation(line: 58, column: 1, scope: !41)

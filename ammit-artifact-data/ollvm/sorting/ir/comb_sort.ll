; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/comb_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/comb_sort.c"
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
define dso_local void @comb_sort(i32* %arr, i32 %n) #0 !dbg !15 {
entry:
  %i.reg2mem = alloca i32*
  %swapped.reg2mem = alloca i32*
  %gap.reg2mem = alloca i32*
  %n.addr.reg2mem = alloca i32*
  %arr.addr.reg2mem = alloca i32**
  %.reg2mem27 = alloca i1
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
  store i1 %8, i1* %.reg2mem27
  %switchVar = alloca i32
  store i32 1268915680, i32* %switchVar
  %.reg2mem57 = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar26 = load i32, i32* %switchVar
  switch i32 %switchVar26, label %switchDefault [
    i32 1268915680, label %first
    i32 942498791, label %originalBB
    i32 -392376819, label %originalBBpart2
    i32 1291570995, label %while.cond
    i32 1346195470, label %lor.rhs
    i32 613458512, label %lor.end
    i32 -333924224, label %while.body
    i32 -263360836, label %lor.lhs.false
    i32 1738959551, label %if.then
    i32 1499884065, label %originalBB18
    i32 649541996, label %originalBBpart220
    i32 914985897, label %if.end
    i32 1770209416, label %if.then4
    i32 -712390304, label %if.end5
    i32 -1136038179, label %for.cond
    i32 1226994605, label %for.body
    i32 3457769, label %if.then11
    i32 -778656066, label %if.end17
    i32 548647978, label %originalBB22
    i32 -402517102, label %originalBBpart224
    i32 360433600, label %for.inc
    i32 -51092480, label %for.end
    i32 1721870332, label %while.end
    i32 -1544382184, label %originalBBalteredBB
    i32 -1381364189, label %originalBB18alteredBB
    i32 1189364080, label %originalBB22alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload28 = load volatile i1, i1* %.reg2mem27
  %9 = xor i1 %.reload, true
  %10 = xor i1 %.reload28, true
  %11 = xor i1 false, true
  %12 = and i1 %9, false
  %13 = and i1 %.reload, %11
  %14 = and i1 %10, false
  %15 = and i1 %.reload28, %11
  %16 = or i1 %12, %13
  %17 = or i1 %14, %15
  %18 = xor i1 %16, %17
  %19 = or i1 %9, %10
  %20 = xor i1 %19, true
  %21 = or i1 false, %11
  %22 = and i1 %20, %21
  %23 = or i1 %18, %22
  %24 = or i1 %.reload, %.reload28
  %25 = select i1 %23, i32 942498791, i32 -1544382184
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %arr.addr = alloca i32*, align 8
  store i32** %arr.addr, i32*** %arr.addr.reg2mem
  %n.addr = alloca i32, align 4
  store i32* %n.addr, i32** %n.addr.reg2mem
  %gap = alloca i32, align 4
  store i32* %gap, i32** %gap.reg2mem
  %swapped = alloca i32, align 4
  store i32* %swapped, i32** %swapped.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %arr.addr.reload32 = load volatile i32**, i32*** %arr.addr.reg2mem
  store i32* %arr, i32** %arr.addr.reload32, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %n.addr.reload34 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %n, i32* %n.addr.reload34, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !20, metadata !DIExpression()), !dbg !21
  call void @llvm.dbg.declare(metadata i32* %gap, metadata !22, metadata !DIExpression()), !dbg !23
  %n.addr.reload33 = load volatile i32*, i32** %n.addr.reg2mem
  %26 = load i32, i32* %n.addr.reload33, align 4, !dbg !24
  %gap.reload46 = load volatile i32*, i32** %gap.reg2mem
  store i32 %26, i32* %gap.reload46, align 4, !dbg !23
  call void @llvm.dbg.declare(metadata i32* %swapped, metadata !25, metadata !DIExpression()), !dbg !26
  %swapped.reload49 = load volatile i32*, i32** %swapped.reg2mem
  store i32 1, i32* %swapped.reload49, align 4, !dbg !26
  %27 = load i32, i32* @x
  %28 = load i32, i32* @y
  %29 = sub i32 0, 1
  %30 = add i32 %27, %29
  %31 = sub i32 %27, 1
  %32 = mul i32 %27, %30
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %28, 10
  %36 = and i1 %34, %35
  %37 = xor i1 %34, %35
  %38 = or i1 %36, %37
  %39 = or i1 %34, %35
  %40 = select i1 %38, i32 -392376819, i32 -1544382184
  store i32 %40, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1291570995, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %gap.reload45 = load volatile i32*, i32** %gap.reg2mem
  %41 = load i32, i32* %gap.reload45, align 4, !dbg !27
  %cmp = icmp sgt i32 %41, 1, !dbg !28
  %42 = select i1 %cmp, i32 613458512, i32 1346195470
  store i32 %42, i32* %switchVar
  store i1 true, i1* %.reg2mem57
  br label %loopEnd

lor.rhs:                                          ; preds = %loopEntry
  %swapped.reload48 = load volatile i32*, i32** %swapped.reg2mem
  %43 = load i32, i32* %swapped.reload48, align 4, !dbg !29
  %tobool = icmp ne i32 %43, 0, !dbg !30
  store i32 613458512, i32* %switchVar
  store i1 %tobool, i1* %.reg2mem57
  br label %loopEnd

lor.end:                                          ; preds = %loopEntry
  %.reload58 = load i1, i1* %.reg2mem57
  %44 = select i1 %.reload58, i32 -333924224, i32 1721870332
  store i32 %44, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %gap.reload44 = load volatile i32*, i32** %gap.reg2mem
  %45 = load i32, i32* %gap.reload44, align 4, !dbg !31
  %mul = mul nsw i32 %45, 10, !dbg !33
  %div = sdiv i32 %mul, 13, !dbg !34
  %gap.reload43 = load volatile i32*, i32** %gap.reg2mem
  store i32 %div, i32* %gap.reload43, align 4, !dbg !35
  %gap.reload42 = load volatile i32*, i32** %gap.reg2mem
  %46 = load i32, i32* %gap.reload42, align 4, !dbg !36
  %cmp1 = icmp eq i32 %46, 9, !dbg !38
  %47 = select i1 %cmp1, i32 1738959551, i32 -263360836
  store i32 %47, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %gap.reload41 = load volatile i32*, i32** %gap.reg2mem
  %48 = load i32, i32* %gap.reload41, align 4, !dbg !39
  %cmp2 = icmp eq i32 %48, 10, !dbg !40
  %49 = select i1 %cmp2, i32 1738959551, i32 914985897
  store i32 %49, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %50 = load i32, i32* @x
  %51 = load i32, i32* @y
  %52 = add i32 %50, 740214537
  %53 = sub i32 %52, 1
  %54 = sub i32 %53, 740214537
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
  %76 = select i1 %74, i32 1499884065, i32 -1381364189
  store i32 %76, i32* %switchVar
  br label %loopEnd

originalBB18:                                     ; preds = %loopEntry
  %gap.reload40 = load volatile i32*, i32** %gap.reg2mem
  store i32 11, i32* %gap.reload40, align 4, !dbg !41
  %77 = load i32, i32* @x
  %78 = load i32, i32* @y
  %79 = sub i32 %77, 1950815404
  %80 = sub i32 %79, 1
  %81 = add i32 %80, 1950815404
  %82 = sub i32 %77, 1
  %83 = mul i32 %77, %81
  %84 = urem i32 %83, 2
  %85 = icmp eq i32 %84, 0
  %86 = icmp slt i32 %78, 10
  %87 = and i1 %85, %86
  %88 = xor i1 %85, %86
  %89 = or i1 %87, %88
  %90 = or i1 %85, %86
  %91 = select i1 %89, i32 649541996, i32 -1381364189
  store i32 %91, i32* %switchVar
  br label %loopEnd

originalBBpart220:                                ; preds = %loopEntry
  store i32 914985897, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %gap.reload39 = load volatile i32*, i32** %gap.reg2mem
  %92 = load i32, i32* %gap.reload39, align 4, !dbg !42
  %cmp3 = icmp slt i32 %92, 1, !dbg !44
  %93 = select i1 %cmp3, i32 1770209416, i32 -712390304
  store i32 %93, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %gap.reload38 = load volatile i32*, i32** %gap.reg2mem
  store i32 1, i32* %gap.reload38, align 4, !dbg !45
  store i32 -712390304, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  %swapped.reload47 = load volatile i32*, i32** %swapped.reg2mem
  store i32 0, i32* %swapped.reload47, align 4, !dbg !46
  call void @llvm.dbg.declare(metadata i32* %i, metadata !47, metadata !DIExpression()), !dbg !49
  %i.reload56 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload56, align 4, !dbg !49
  store i32 -1136038179, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload55 = load volatile i32*, i32** %i.reg2mem
  %94 = load i32, i32* %i.reload55, align 4, !dbg !50
  %gap.reload37 = load volatile i32*, i32** %gap.reg2mem
  %95 = load i32, i32* %gap.reload37, align 4, !dbg !52
  %96 = sub i32 0, %95
  %97 = sub i32 %94, %96
  %add = add nsw i32 %94, %95, !dbg !53
  %n.addr.reload = load volatile i32*, i32** %n.addr.reg2mem
  %98 = load i32, i32* %n.addr.reload, align 4, !dbg !54
  %cmp6 = icmp slt i32 %97, %98, !dbg !55
  %99 = select i1 %cmp6, i32 1226994605, i32 -51092480
  store i32 %99, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %arr.addr.reload31 = load volatile i32**, i32*** %arr.addr.reg2mem
  %100 = load i32*, i32** %arr.addr.reload31, align 8, !dbg !56
  %i.reload54 = load volatile i32*, i32** %i.reg2mem
  %101 = load i32, i32* %i.reload54, align 4, !dbg !59
  %idxprom = sext i32 %101 to i64, !dbg !56
  %arrayidx = getelementptr inbounds i32, i32* %100, i64 %idxprom, !dbg !56
  %102 = load i32, i32* %arrayidx, align 4, !dbg !56
  %arr.addr.reload30 = load volatile i32**, i32*** %arr.addr.reg2mem
  %103 = load i32*, i32** %arr.addr.reload30, align 8, !dbg !60
  %i.reload53 = load volatile i32*, i32** %i.reg2mem
  %104 = load i32, i32* %i.reload53, align 4, !dbg !61
  %gap.reload36 = load volatile i32*, i32** %gap.reg2mem
  %105 = load i32, i32* %gap.reload36, align 4, !dbg !62
  %106 = sub i32 0, %105
  %107 = sub i32 %104, %106
  %add7 = add nsw i32 %104, %105, !dbg !63
  %idxprom8 = sext i32 %107 to i64, !dbg !60
  %arrayidx9 = getelementptr inbounds i32, i32* %103, i64 %idxprom8, !dbg !60
  %108 = load i32, i32* %arrayidx9, align 4, !dbg !60
  %cmp10 = icmp sgt i32 %102, %108, !dbg !64
  %109 = select i1 %cmp10, i32 3457769, i32 -778656066
  store i32 %109, i32* %switchVar
  br label %loopEnd

if.then11:                                        ; preds = %loopEntry
  %arr.addr.reload29 = load volatile i32**, i32*** %arr.addr.reg2mem
  %110 = load i32*, i32** %arr.addr.reload29, align 8, !dbg !65
  %i.reload52 = load volatile i32*, i32** %i.reg2mem
  %111 = load i32, i32* %i.reload52, align 4, !dbg !67
  %idxprom12 = sext i32 %111 to i64, !dbg !65
  %arrayidx13 = getelementptr inbounds i32, i32* %110, i64 %idxprom12, !dbg !65
  %arr.addr.reload = load volatile i32**, i32*** %arr.addr.reg2mem
  %112 = load i32*, i32** %arr.addr.reload, align 8, !dbg !68
  %i.reload51 = load volatile i32*, i32** %i.reg2mem
  %113 = load i32, i32* %i.reload51, align 4, !dbg !69
  %gap.reload35 = load volatile i32*, i32** %gap.reg2mem
  %114 = load i32, i32* %gap.reload35, align 4, !dbg !70
  %115 = sub i32 0, %113
  %116 = sub i32 0, %114
  %117 = add i32 %115, %116
  %118 = sub i32 0, %117
  %add14 = add nsw i32 %113, %114, !dbg !71
  %idxprom15 = sext i32 %118 to i64, !dbg !68
  %arrayidx16 = getelementptr inbounds i32, i32* %112, i64 %idxprom15, !dbg !68
  call void @swap(i32* %arrayidx13, i32* %arrayidx16), !dbg !72
  %swapped.reload = load volatile i32*, i32** %swapped.reg2mem
  store i32 1, i32* %swapped.reload, align 4, !dbg !73
  store i32 -778656066, i32* %switchVar
  br label %loopEnd

if.end17:                                         ; preds = %loopEntry
  %119 = load i32, i32* @x
  %120 = load i32, i32* @y
  %121 = sub i32 0, 1
  %122 = add i32 %119, %121
  %123 = sub i32 %119, 1
  %124 = mul i32 %119, %122
  %125 = urem i32 %124, 2
  %126 = icmp eq i32 %125, 0
  %127 = icmp slt i32 %120, 10
  %128 = and i1 %126, %127
  %129 = xor i1 %126, %127
  %130 = or i1 %128, %129
  %131 = or i1 %126, %127
  %132 = select i1 %130, i32 548647978, i32 1189364080
  store i32 %132, i32* %switchVar
  br label %loopEnd

originalBB22:                                     ; preds = %loopEntry
  %133 = load i32, i32* @x
  %134 = load i32, i32* @y
  %135 = sub i32 %133, -1154837219
  %136 = sub i32 %135, 1
  %137 = add i32 %136, -1154837219
  %138 = sub i32 %133, 1
  %139 = mul i32 %133, %137
  %140 = urem i32 %139, 2
  %141 = icmp eq i32 %140, 0
  %142 = icmp slt i32 %134, 10
  %143 = xor i1 %141, true
  %144 = xor i1 %142, true
  %145 = xor i1 false, true
  %146 = and i1 %143, false
  %147 = and i1 %141, %145
  %148 = and i1 %144, false
  %149 = and i1 %142, %145
  %150 = or i1 %146, %147
  %151 = or i1 %148, %149
  %152 = xor i1 %150, %151
  %153 = or i1 %143, %144
  %154 = xor i1 %153, true
  %155 = or i1 false, %145
  %156 = and i1 %154, %155
  %157 = or i1 %152, %156
  %158 = or i1 %141, %142
  %159 = select i1 %157, i32 -402517102, i32 1189364080
  store i32 %159, i32* %switchVar
  br label %loopEnd

originalBBpart224:                                ; preds = %loopEntry
  store i32 360433600, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload50 = load volatile i32*, i32** %i.reg2mem
  %160 = load i32, i32* %i.reload50, align 4, !dbg !74
  %161 = sub i32 0, 1
  %162 = sub i32 %160, %161
  %inc = add nsw i32 %160, 1, !dbg !74
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %162, i32* %i.reload, align 4, !dbg !74
  store i32 -1136038179, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 1291570995, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  ret void, !dbg !75

originalBBalteredBB:                              ; preds = %loopEntry
  %arr.addralteredBB = alloca i32*, align 8
  %n.addralteredBB = alloca i32, align 4
  %gapalteredBB = alloca i32, align 4
  %swappedalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !76, metadata !DIExpression()), !dbg !19
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !82, metadata !DIExpression()), !dbg !21
  call void @llvm.dbg.declare(metadata i32* %gapalteredBB, metadata !83, metadata !DIExpression()), !dbg !23
  %163 = load i32, i32* %n.addralteredBB, align 4, !dbg !24
  store i32 %163, i32* %gapalteredBB, align 4, !dbg !23
  call void @llvm.dbg.declare(metadata i32* %swappedalteredBB, metadata !84, metadata !DIExpression()), !dbg !26
  store i32 1, i32* %swappedalteredBB, align 4, !dbg !26
  store i32 942498791, i32* %switchVar
  br label %loopEnd

originalBB18alteredBB:                            ; preds = %loopEntry
  %gap.reload = load volatile i32*, i32** %gap.reg2mem
  store i32 11, i32* %gap.reload, align 4, !dbg !41
  store i32 1499884065, i32* %switchVar
  br label %loopEnd

originalBB22alteredBB:                            ; preds = %loopEntry
  store i32 548647978, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB22alteredBB, %originalBB18alteredBB, %originalBBalteredBB, %for.end, %for.inc, %originalBBpart224, %originalBB22, %if.end17, %if.then11, %for.body, %for.cond, %if.end5, %if.then4, %if.end, %originalBBpart220, %originalBB18, %if.then, %lor.lhs.false, %while.body, %lor.end, %lor.rhs, %while.cond, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define internal void @swap(i32* %a, i32* %b) #0 !dbg !85 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !88, metadata !DIExpression()), !dbg !89
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !90, metadata !DIExpression()), !dbg !91
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !92, metadata !DIExpression()), !dbg !93
  %0 = load i32*, i32** %a.addr, align 8, !dbg !94
  %1 = load i32, i32* %0, align 4, !dbg !95
  store i32 %1, i32* %tmp, align 4, !dbg !93
  %2 = load i32*, i32** %b.addr, align 8, !dbg !96
  %3 = load i32, i32* %2, align 4, !dbg !97
  %4 = load i32*, i32** %a.addr, align 8, !dbg !98
  store i32 %3, i32* %4, align 4, !dbg !99
  %5 = load i32, i32* %tmp, align 4, !dbg !100
  %6 = load i32*, i32** %b.addr, align 8, !dbg !101
  store i32 %5, i32* %6, align 4, !dbg !102
  ret void, !dbg !103
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !104 {
entry:
  %.reg2mem38 = alloca i32
  %cmp.reg2mem = alloca i1
  %i.reg2mem = alloca i32*
  %data.reg2mem = alloca i32**
  %n.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem15 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.3
  %1 = load i32, i32* @y.4
  %2 = sub i32 %0, -186251620
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -186251620
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem15
  %switchVar = alloca i32
  store i32 -121031264, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar14 = load i32, i32* %switchVar
  switch i32 %switchVar14, label %switchDefault [
    i32 -121031264, label %first
    i32 -1614153752, label %originalBB
    i32 1142181078, label %originalBBpart2
    i32 1179563915, label %if.then
    i32 1940867463, label %if.end
    i32 517531603, label %if.then1
    i32 -1481898732, label %if.end2
    i32 1809480806, label %for.cond
    i32 959447315, label %for.body
    i32 1406979942, label %for.inc
    i32 -2076609763, label %for.end
    i32 17013246, label %return
    i32 -1609350237, label %originalBB10
    i32 -269733140, label %originalBBpart212
    i32 -1833077150, label %originalBBalteredBB
    i32 -189643858, label %originalBB10alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload16 = load volatile i1, i1* %.reg2mem15
  %10 = and i1 %.reload, %.reload16
  %11 = xor i1 %.reload, %.reload16
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload16
  %14 = select i1 %12, i32 -1614153752, i32 -1833077150
  store i32 %14, i32* %switchVar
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
  %data = alloca i32*, align 8
  store i32** %data, i32*** %data.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %retval.reload21 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload21, align 4
  %argc.addr.reload23 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload23, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !110, metadata !DIExpression()), !dbg !111
  %argv.addr.reload24 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload24, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !112, metadata !DIExpression()), !dbg !113
  %argc.addr.reload22 = load volatile i32*, i32** %argc.addr.reg2mem
  %15 = load i32, i32* %argc.addr.reload22, align 4, !dbg !114
  %cmp = icmp sle i32 %15, 1, !dbg !116
  store i1 %cmp, i1* %cmp.reg2mem
  %16 = load i32, i32* @x.3
  %17 = load i32, i32* @y.4
  %18 = add i32 %16, 431935343
  %19 = sub i32 %18, 1
  %20 = sub i32 %19, 431935343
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
  %42 = select i1 %40, i32 1142181078, i32 -1833077150
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %43 = select i1 %cmp.reload, i32 1179563915, i32 1940867463
  store i32 %43, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload20 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload20, align 4, !dbg !117
  store i32 17013246, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !119, metadata !DIExpression()), !dbg !120
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %44 = load i32, i32* %argc.addr.reload, align 4, !dbg !121
  %45 = add i32 %44, -309781497
  %46 = sub i32 %45, 1
  %47 = sub i32 %46, -309781497
  %sub = sub nsw i32 %44, 1, !dbg !122
  %n.reload27 = load volatile i32*, i32** %n.reg2mem
  store i32 %47, i32* %n.reload27, align 4, !dbg !120
  call void @llvm.dbg.declare(metadata i32** %data, metadata !123, metadata !DIExpression()), !dbg !124
  %n.reload26 = load volatile i32*, i32** %n.reg2mem
  %48 = load i32, i32* %n.reload26, align 4, !dbg !125
  %conv = sext i32 %48 to i64, !dbg !126
  %mul = mul i64 %conv, 4, !dbg !127
  %call = call i8* @malloc(i64 %mul), !dbg !128
  %49 = bitcast i8* %call to i32*, !dbg !129
  %data.reload32 = load volatile i32**, i32*** %data.reg2mem
  store i32* %49, i32** %data.reload32, align 8, !dbg !124
  %data.reload31 = load volatile i32**, i32*** %data.reg2mem
  %50 = load i32*, i32** %data.reload31, align 8, !dbg !130
  %tobool = icmp ne i32* %50, null, !dbg !130
  %51 = select i1 %tobool, i32 -1481898732, i32 517531603
  store i32 %51, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %retval.reload19 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload19, align 4, !dbg !132
  store i32 17013246, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !133, metadata !DIExpression()), !dbg !135
  %i.reload37 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload37, align 4, !dbg !135
  store i32 1809480806, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload36 = load volatile i32*, i32** %i.reg2mem
  %52 = load i32, i32* %i.reload36, align 4, !dbg !136
  %n.reload25 = load volatile i32*, i32** %n.reg2mem
  %53 = load i32, i32* %n.reload25, align 4, !dbg !138
  %cmp3 = icmp slt i32 %52, %53, !dbg !139
  %54 = select i1 %cmp3, i32 959447315, i32 -2076609763
  store i32 %54, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %55 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !140
  %i.reload35 = load volatile i32*, i32** %i.reg2mem
  %56 = load i32, i32* %i.reload35, align 4, !dbg !142
  %57 = sub i32 0, 1
  %58 = sub i32 %56, %57
  %add = add nsw i32 %56, 1, !dbg !143
  %idxprom = sext i32 %58 to i64, !dbg !140
  %arrayidx = getelementptr inbounds i8*, i8** %55, i64 %idxprom, !dbg !140
  %59 = load i8*, i8** %arrayidx, align 8, !dbg !140
  %call5 = call i32 @atoi(i8* %59), !dbg !144
  %data.reload30 = load volatile i32**, i32*** %data.reg2mem
  %60 = load i32*, i32** %data.reload30, align 8, !dbg !145
  %i.reload34 = load volatile i32*, i32** %i.reg2mem
  %61 = load i32, i32* %i.reload34, align 4, !dbg !146
  %idxprom6 = sext i32 %61 to i64, !dbg !145
  %arrayidx7 = getelementptr inbounds i32, i32* %60, i64 %idxprom6, !dbg !145
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !147
  store i32 1406979942, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload33 = load volatile i32*, i32** %i.reg2mem
  %62 = load i32, i32* %i.reload33, align 4, !dbg !148
  %63 = sub i32 %62, -839708292
  %64 = add i32 %63, 1
  %65 = add i32 %64, -839708292
  %inc = add nsw i32 %62, 1, !dbg !148
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %65, i32* %i.reload, align 4, !dbg !148
  store i32 1809480806, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %data.reload29 = load volatile i32**, i32*** %data.reg2mem
  %66 = load i32*, i32** %data.reload29, align 8, !dbg !149
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %67 = load i32, i32* %n.reload, align 4, !dbg !150
  call void @comb_sort(i32* %66, i32 %67), !dbg !151
  %data.reload28 = load volatile i32**, i32*** %data.reg2mem
  %68 = load i32*, i32** %data.reload28, align 8, !dbg !152
  %arrayidx8 = getelementptr inbounds i32, i32* %68, i64 0, !dbg !152
  %69 = load i32, i32* %arrayidx8, align 4, !dbg !152
  store i32 %69, i32* @result, align 4, !dbg !153
  %data.reload = load volatile i32**, i32*** %data.reg2mem
  %70 = load i32*, i32** %data.reload, align 8, !dbg !154
  %71 = bitcast i32* %70 to i8*, !dbg !154
  call void @free(i8* %71), !dbg !155
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !156
  %retval.reload18 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload18, align 4, !dbg !157
  store i32 17013246, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %72 = load i32, i32* @x.3
  %73 = load i32, i32* @y.4
  %74 = add i32 %72, -759004743
  %75 = sub i32 %74, 1
  %76 = sub i32 %75, -759004743
  %77 = sub i32 %72, 1
  %78 = mul i32 %72, %76
  %79 = urem i32 %78, 2
  %80 = icmp eq i32 %79, 0
  %81 = icmp slt i32 %73, 10
  %82 = xor i1 %80, true
  %83 = xor i1 %81, true
  %84 = xor i1 false, true
  %85 = and i1 %82, false
  %86 = and i1 %80, %84
  %87 = and i1 %83, false
  %88 = and i1 %81, %84
  %89 = or i1 %85, %86
  %90 = or i1 %87, %88
  %91 = xor i1 %89, %90
  %92 = or i1 %82, %83
  %93 = xor i1 %92, true
  %94 = or i1 false, %84
  %95 = and i1 %93, %94
  %96 = or i1 %91, %95
  %97 = or i1 %80, %81
  %98 = select i1 %96, i32 -1609350237, i32 -189643858
  store i32 %98, i32* %switchVar
  br label %loopEnd

originalBB10:                                     ; preds = %loopEntry
  %retval.reload17 = load volatile i32*, i32** %retval.reg2mem
  %99 = load i32, i32* %retval.reload17, align 4, !dbg !158
  store i32 %99, i32* %.reg2mem38
  %100 = load i32, i32* @x.3
  %101 = load i32, i32* @y.4
  %102 = sub i32 %100, -585865328
  %103 = sub i32 %102, 1
  %104 = add i32 %103, -585865328
  %105 = sub i32 %100, 1
  %106 = mul i32 %100, %104
  %107 = urem i32 %106, 2
  %108 = icmp eq i32 %107, 0
  %109 = icmp slt i32 %101, 10
  %110 = and i1 %108, %109
  %111 = xor i1 %108, %109
  %112 = or i1 %110, %111
  %113 = or i1 %108, %109
  %114 = select i1 %112, i32 -269733140, i32 -189643858
  store i32 %114, i32* %switchVar
  br label %loopEnd

originalBBpart212:                                ; preds = %loopEntry
  %.reload39 = load volatile i32, i32* %.reg2mem38
  ret i32 %.reload39, !dbg !158

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %dataalteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !159, metadata !DIExpression()), !dbg !111
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !165, metadata !DIExpression()), !dbg !113
  %115 = load i32, i32* %argc.addralteredBB, align 4, !dbg !114
  %cmpalteredBB = icmp sle i32 %115, 1, !dbg !116
  store i32 -1614153752, i32* %switchVar
  br label %loopEnd

originalBB10alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %116 = load i32, i32* %retval.reload, align 4, !dbg !158
  store i32 -1609350237, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB10alteredBB, %originalBBalteredBB, %originalBB10, %return, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/comb_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/comb_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "comb_sort", scope: !10, file: !10, line: 30, type: !16, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !6, !7}
!18 = !DILocalVariable(name: "arr", arg: 1, scope: !15, file: !10, line: 30, type: !6)
!19 = !DILocation(line: 30, column: 21, scope: !15)
!20 = !DILocalVariable(name: "n", arg: 2, scope: !15, file: !10, line: 30, type: !7)
!21 = !DILocation(line: 30, column: 30, scope: !15)
!22 = !DILocalVariable(name: "gap", scope: !15, file: !10, line: 32, type: !7)
!23 = !DILocation(line: 32, column: 9, scope: !15)
!24 = !DILocation(line: 32, column: 15, scope: !15)
!25 = !DILocalVariable(name: "swapped", scope: !15, file: !10, line: 33, type: !7)
!26 = !DILocation(line: 33, column: 9, scope: !15)
!27 = !DILocation(line: 35, column: 12, scope: !15)
!28 = !DILocation(line: 35, column: 16, scope: !15)
!29 = !DILocation(line: 35, column: 23, scope: !15)
!30 = !DILocation(line: 35, column: 20, scope: !15)
!31 = !DILocation(line: 37, column: 16, scope: !32)
!32 = distinct !DILexicalBlock(scope: !15, file: !10, line: 35, column: 32)
!33 = !DILocation(line: 37, column: 20, scope: !32)
!34 = !DILocation(line: 37, column: 26, scope: !32)
!35 = !DILocation(line: 37, column: 13, scope: !32)
!36 = !DILocation(line: 38, column: 13, scope: !37)
!37 = distinct !DILexicalBlock(scope: !32, file: !10, line: 38, column: 13)
!38 = !DILocation(line: 38, column: 17, scope: !37)
!39 = !DILocation(line: 38, column: 25, scope: !37)
!40 = !DILocation(line: 38, column: 29, scope: !37)
!41 = !DILocation(line: 38, column: 40, scope: !37)
!42 = !DILocation(line: 39, column: 13, scope: !43)
!43 = distinct !DILexicalBlock(scope: !32, file: !10, line: 39, column: 13)
!44 = !DILocation(line: 39, column: 17, scope: !43)
!45 = !DILocation(line: 39, column: 26, scope: !43)
!46 = !DILocation(line: 41, column: 17, scope: !32)
!47 = !DILocalVariable(name: "i", scope: !48, file: !10, line: 42, type: !7)
!48 = distinct !DILexicalBlock(scope: !32, file: !10, line: 42, column: 9)
!49 = !DILocation(line: 42, column: 18, scope: !48)
!50 = !DILocation(line: 42, column: 25, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !10, line: 42, column: 9)
!52 = !DILocation(line: 42, column: 29, scope: !51)
!53 = !DILocation(line: 42, column: 27, scope: !51)
!54 = !DILocation(line: 42, column: 35, scope: !51)
!55 = !DILocation(line: 42, column: 33, scope: !51)
!56 = !DILocation(line: 43, column: 17, scope: !57)
!57 = distinct !DILexicalBlock(scope: !58, file: !10, line: 43, column: 17)
!58 = distinct !DILexicalBlock(scope: !51, file: !10, line: 42, column: 43)
!59 = !DILocation(line: 43, column: 21, scope: !57)
!60 = !DILocation(line: 43, column: 26, scope: !57)
!61 = !DILocation(line: 43, column: 30, scope: !57)
!62 = !DILocation(line: 43, column: 34, scope: !57)
!63 = !DILocation(line: 43, column: 32, scope: !57)
!64 = !DILocation(line: 43, column: 24, scope: !57)
!65 = !DILocation(line: 44, column: 23, scope: !66)
!66 = distinct !DILexicalBlock(scope: !57, file: !10, line: 43, column: 40)
!67 = !DILocation(line: 44, column: 27, scope: !66)
!68 = !DILocation(line: 44, column: 32, scope: !66)
!69 = !DILocation(line: 44, column: 36, scope: !66)
!70 = !DILocation(line: 44, column: 40, scope: !66)
!71 = !DILocation(line: 44, column: 38, scope: !66)
!72 = !DILocation(line: 44, column: 17, scope: !66)
!73 = !DILocation(line: 45, column: 25, scope: !66)
!74 = !DILocation(line: 42, column: 38, scope: !51)
!75 = !DILocation(line: 49, column: 1, scope: !15)
!76 = !DILocalVariable(name: "arr", arg: 1, scope: !77, file: !10, line: 30, type: !6)
!77 = distinct !DISubprogram(name: "comb_sort", scope: !10, file: !10, line: 30, type: !16, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !78, retainedNodes: !4)
!78 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !79, splitDebugInlining: false, nameTableKind: None)
!79 = !{!80}
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(name: "result", scope: !78, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!82 = !DILocalVariable(name: "n", arg: 2, scope: !77, file: !10, line: 30, type: !7)
!83 = !DILocalVariable(name: "gap", scope: !77, file: !10, line: 32, type: !7)
!84 = !DILocalVariable(name: "swapped", scope: !77, file: !10, line: 33, type: !7)
!85 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 22, type: !86, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!86 = !DISubroutineType(types: !87)
!87 = !{null, !6, !6}
!88 = !DILocalVariable(name: "a", arg: 1, scope: !85, file: !10, line: 22, type: !6)
!89 = !DILocation(line: 22, column: 30, scope: !85)
!90 = !DILocalVariable(name: "b", arg: 2, scope: !85, file: !10, line: 22, type: !6)
!91 = !DILocation(line: 22, column: 38, scope: !85)
!92 = !DILocalVariable(name: "tmp", scope: !85, file: !10, line: 24, type: !7)
!93 = !DILocation(line: 24, column: 9, scope: !85)
!94 = !DILocation(line: 24, column: 16, scope: !85)
!95 = !DILocation(line: 24, column: 15, scope: !85)
!96 = !DILocation(line: 25, column: 11, scope: !85)
!97 = !DILocation(line: 25, column: 10, scope: !85)
!98 = !DILocation(line: 25, column: 6, scope: !85)
!99 = !DILocation(line: 25, column: 8, scope: !85)
!100 = !DILocation(line: 26, column: 10, scope: !85)
!101 = !DILocation(line: 26, column: 6, scope: !85)
!102 = !DILocation(line: 26, column: 8, scope: !85)
!103 = !DILocation(line: 27, column: 1, scope: !85)
!104 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 51, type: !105, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!105 = !DISubroutineType(types: !106)
!106 = !{!7, !7, !107}
!107 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 64)
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !109, size: 64)
!109 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!110 = !DILocalVariable(name: "argc", arg: 1, scope: !104, file: !10, line: 51, type: !7)
!111 = !DILocation(line: 51, column: 14, scope: !104)
!112 = !DILocalVariable(name: "argv", arg: 2, scope: !104, file: !10, line: 51, type: !107)
!113 = !DILocation(line: 51, column: 26, scope: !104)
!114 = !DILocation(line: 53, column: 9, scope: !115)
!115 = distinct !DILexicalBlock(scope: !104, file: !10, line: 53, column: 9)
!116 = !DILocation(line: 53, column: 14, scope: !115)
!117 = !DILocation(line: 54, column: 9, scope: !118)
!118 = distinct !DILexicalBlock(scope: !115, file: !10, line: 53, column: 20)
!119 = !DILocalVariable(name: "n", scope: !104, file: !10, line: 57, type: !7)
!120 = !DILocation(line: 57, column: 9, scope: !104)
!121 = !DILocation(line: 57, column: 13, scope: !104)
!122 = !DILocation(line: 57, column: 18, scope: !104)
!123 = !DILocalVariable(name: "data", scope: !104, file: !10, line: 60, type: !6)
!124 = !DILocation(line: 60, column: 10, scope: !104)
!125 = !DILocation(line: 60, column: 46, scope: !104)
!126 = !DILocation(line: 60, column: 31, scope: !104)
!127 = !DILocation(line: 60, column: 48, scope: !104)
!128 = !DILocation(line: 60, column: 24, scope: !104)
!129 = !DILocation(line: 60, column: 17, scope: !104)
!130 = !DILocation(line: 61, column: 10, scope: !131)
!131 = distinct !DILexicalBlock(scope: !104, file: !10, line: 61, column: 9)
!132 = !DILocation(line: 61, column: 16, scope: !131)
!133 = !DILocalVariable(name: "i", scope: !134, file: !10, line: 64, type: !7)
!134 = distinct !DILexicalBlock(scope: !104, file: !10, line: 64, column: 5)
!135 = !DILocation(line: 64, column: 14, scope: !134)
!136 = !DILocation(line: 64, column: 21, scope: !137)
!137 = distinct !DILexicalBlock(scope: !134, file: !10, line: 64, column: 5)
!138 = !DILocation(line: 64, column: 25, scope: !137)
!139 = !DILocation(line: 64, column: 23, scope: !137)
!140 = !DILocation(line: 65, column: 24, scope: !141)
!141 = distinct !DILexicalBlock(scope: !137, file: !10, line: 64, column: 33)
!142 = !DILocation(line: 65, column: 29, scope: !141)
!143 = !DILocation(line: 65, column: 31, scope: !141)
!144 = !DILocation(line: 65, column: 19, scope: !141)
!145 = !DILocation(line: 65, column: 9, scope: !141)
!146 = !DILocation(line: 65, column: 14, scope: !141)
!147 = !DILocation(line: 65, column: 17, scope: !141)
!148 = !DILocation(line: 64, column: 28, scope: !137)
!149 = !DILocation(line: 69, column: 15, scope: !104)
!150 = !DILocation(line: 69, column: 21, scope: !104)
!151 = !DILocation(line: 69, column: 5, scope: !104)
!152 = !DILocation(line: 72, column: 14, scope: !104)
!153 = !DILocation(line: 72, column: 12, scope: !104)
!154 = !DILocation(line: 74, column: 10, scope: !104)
!155 = !DILocation(line: 74, column: 5, scope: !104)
!156 = !DILocation(line: 76, column: 5, scope: !104)
!157 = !DILocation(line: 77, column: 5, scope: !104)
!158 = !DILocation(line: 78, column: 1, scope: !104)
!159 = !DILocalVariable(name: "argc", arg: 1, scope: !160, file: !10, line: 51, type: !7)
!160 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 51, type: !105, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !161, retainedNodes: !4)
!161 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !162, splitDebugInlining: false, nameTableKind: None)
!162 = !{!163}
!163 = !DIGlobalVariableExpression(var: !164, expr: !DIExpression())
!164 = distinct !DIGlobalVariable(name: "result", scope: !161, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!165 = !DILocalVariable(name: "argv", arg: 2, scope: !160, file: !10, line: 51, type: !107)

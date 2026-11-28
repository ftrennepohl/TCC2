; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/heap_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/heap_sort.c"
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
define dso_local void @heapify(i32* %arr, i32 %n, i32 %i) #0 !dbg !15 {
entry:
  %cmp12.reg2mem = alloca i1
  %cmp6.reg2mem = alloca i1
  %.reg2mem31 = alloca i32
  %.reg2mem = alloca i32
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %i.addr = alloca i32, align 4
  %largest = alloca i32, align 4
  %l = alloca i32, align 4
  %r = alloca i32, align 4
  %tmp = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i32 %i, i32* %i.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %i.addr, metadata !22, metadata !DIExpression()), !dbg !23
  call void @llvm.dbg.declare(metadata i32* %largest, metadata !24, metadata !DIExpression()), !dbg !25
  %0 = load i32, i32* %i.addr, align 4, !dbg !26
  store i32 %0, i32* %largest, align 4, !dbg !25
  call void @llvm.dbg.declare(metadata i32* %l, metadata !27, metadata !DIExpression()), !dbg !28
  %1 = load i32, i32* %i.addr, align 4, !dbg !29
  %mul = mul nsw i32 2, %1, !dbg !30
  %2 = sub i32 %mul, 1968953731
  %3 = add i32 %2, 1
  %4 = add i32 %3, 1968953731
  %add = add nsw i32 %mul, 1, !dbg !31
  store i32 %4, i32* %l, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %r, metadata !32, metadata !DIExpression()), !dbg !33
  %5 = load i32, i32* %i.addr, align 4, !dbg !34
  %mul1 = mul nsw i32 2, %5, !dbg !35
  %6 = sub i32 %mul1, 2114699810
  %7 = add i32 %6, 2
  %8 = add i32 %7, 2114699810
  %add2 = add nsw i32 %mul1, 2, !dbg !36
  store i32 %8, i32* %r, align 4, !dbg !33
  %9 = load i32, i32* %l, align 4, !dbg !37
  store i32 %9, i32* %.reg2mem
  %10 = load i32, i32* %n.addr, align 4, !dbg !39
  store i32 %10, i32* %.reg2mem31
  %switchVar = alloca i32
  store i32 1499193221, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar30 = load i32, i32* %switchVar
  switch i32 %switchVar30, label %switchDefault [
    i32 1499193221, label %first
    i32 131641569, label %land.lhs.true
    i32 -1851440128, label %if.then
    i32 709126677, label %if.end
    i32 -1418994497, label %originalBB
    i32 -1825046769, label %originalBBpart2
    i32 1584566940, label %land.lhs.true7
    i32 969675778, label %originalBB26
    i32 69991631, label %originalBBpart228
    i32 -358114245, label %if.then13
    i32 -1660042464, label %if.end14
    i32 2037027992, label %if.then16
    i32 2113387405, label %if.end25
    i32 -1197845160, label %originalBBalteredBB
    i32 2065508790, label %originalBB26alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %.reload32 = load volatile i32, i32* %.reg2mem31
  %cmp = icmp slt i32 %.reload, %.reload32, !dbg !40
  %11 = select i1 %cmp, i32 131641569, i32 709126677
  store i32 %11, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %12 = load i32*, i32** %arr.addr, align 8, !dbg !41
  %13 = load i32, i32* %l, align 4, !dbg !42
  %idxprom = sext i32 %13 to i64, !dbg !41
  %arrayidx = getelementptr inbounds i32, i32* %12, i64 %idxprom, !dbg !41
  %14 = load i32, i32* %arrayidx, align 4, !dbg !41
  %15 = load i32*, i32** %arr.addr, align 8, !dbg !43
  %16 = load i32, i32* %largest, align 4, !dbg !44
  %idxprom3 = sext i32 %16 to i64, !dbg !43
  %arrayidx4 = getelementptr inbounds i32, i32* %15, i64 %idxprom3, !dbg !43
  %17 = load i32, i32* %arrayidx4, align 4, !dbg !43
  %cmp5 = icmp sgt i32 %14, %17, !dbg !45
  %18 = select i1 %cmp5, i32 -1851440128, i32 709126677
  store i32 %18, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %19 = load i32, i32* %l, align 4, !dbg !46
  store i32 %19, i32* %largest, align 4, !dbg !48
  store i32 709126677, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %20 = load i32, i32* @x
  %21 = load i32, i32* @y
  %22 = sub i32 0, 1
  %23 = add i32 %20, %22
  %24 = sub i32 %20, 1
  %25 = mul i32 %20, %23
  %26 = urem i32 %25, 2
  %27 = icmp eq i32 %26, 0
  %28 = icmp slt i32 %21, 10
  %29 = xor i1 %27, true
  %30 = xor i1 %28, true
  %31 = xor i1 false, true
  %32 = and i1 %29, false
  %33 = and i1 %27, %31
  %34 = and i1 %30, false
  %35 = and i1 %28, %31
  %36 = or i1 %32, %33
  %37 = or i1 %34, %35
  %38 = xor i1 %36, %37
  %39 = or i1 %29, %30
  %40 = xor i1 %39, true
  %41 = or i1 false, %31
  %42 = and i1 %40, %41
  %43 = or i1 %38, %42
  %44 = or i1 %27, %28
  %45 = select i1 %43, i32 -1418994497, i32 -1197845160
  store i32 %45, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %46 = load i32, i32* %r, align 4, !dbg !49
  %47 = load i32, i32* %n.addr, align 4, !dbg !51
  %cmp6 = icmp slt i32 %46, %47, !dbg !52
  store i1 %cmp6, i1* %cmp6.reg2mem
  %48 = load i32, i32* @x
  %49 = load i32, i32* @y
  %50 = sub i32 %48, -1056787404
  %51 = sub i32 %50, 1
  %52 = add i32 %51, -1056787404
  %53 = sub i32 %48, 1
  %54 = mul i32 %48, %52
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %49, 10
  %58 = xor i1 %56, true
  %59 = xor i1 %57, true
  %60 = xor i1 true, true
  %61 = and i1 %58, true
  %62 = and i1 %56, %60
  %63 = and i1 %59, true
  %64 = and i1 %57, %60
  %65 = or i1 %61, %62
  %66 = or i1 %63, %64
  %67 = xor i1 %65, %66
  %68 = or i1 %58, %59
  %69 = xor i1 %68, true
  %70 = or i1 true, %60
  %71 = and i1 %69, %70
  %72 = or i1 %67, %71
  %73 = or i1 %56, %57
  %74 = select i1 %72, i32 -1825046769, i32 -1197845160
  store i32 %74, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp6.reload = load volatile i1, i1* %cmp6.reg2mem
  %75 = select i1 %cmp6.reload, i32 1584566940, i32 -1660042464
  store i32 %75, i32* %switchVar
  br label %loopEnd

land.lhs.true7:                                   ; preds = %loopEntry
  %76 = load i32, i32* @x
  %77 = load i32, i32* @y
  %78 = sub i32 %76, 2103034622
  %79 = sub i32 %78, 1
  %80 = add i32 %79, 2103034622
  %81 = sub i32 %76, 1
  %82 = mul i32 %76, %80
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %77, 10
  %86 = xor i1 %84, true
  %87 = xor i1 %85, true
  %88 = xor i1 true, true
  %89 = and i1 %86, true
  %90 = and i1 %84, %88
  %91 = and i1 %87, true
  %92 = and i1 %85, %88
  %93 = or i1 %89, %90
  %94 = or i1 %91, %92
  %95 = xor i1 %93, %94
  %96 = or i1 %86, %87
  %97 = xor i1 %96, true
  %98 = or i1 true, %88
  %99 = and i1 %97, %98
  %100 = or i1 %95, %99
  %101 = or i1 %84, %85
  %102 = select i1 %100, i32 969675778, i32 2065508790
  store i32 %102, i32* %switchVar
  br label %loopEnd

originalBB26:                                     ; preds = %loopEntry
  %103 = load i32*, i32** %arr.addr, align 8, !dbg !53
  %104 = load i32, i32* %r, align 4, !dbg !54
  %idxprom8 = sext i32 %104 to i64, !dbg !53
  %arrayidx9 = getelementptr inbounds i32, i32* %103, i64 %idxprom8, !dbg !53
  %105 = load i32, i32* %arrayidx9, align 4, !dbg !53
  %106 = load i32*, i32** %arr.addr, align 8, !dbg !55
  %107 = load i32, i32* %largest, align 4, !dbg !56
  %idxprom10 = sext i32 %107 to i64, !dbg !55
  %arrayidx11 = getelementptr inbounds i32, i32* %106, i64 %idxprom10, !dbg !55
  %108 = load i32, i32* %arrayidx11, align 4, !dbg !55
  %cmp12 = icmp sgt i32 %105, %108, !dbg !57
  store i1 %cmp12, i1* %cmp12.reg2mem
  %109 = load i32, i32* @x
  %110 = load i32, i32* @y
  %111 = sub i32 0, 1
  %112 = add i32 %109, %111
  %113 = sub i32 %109, 1
  %114 = mul i32 %109, %112
  %115 = urem i32 %114, 2
  %116 = icmp eq i32 %115, 0
  %117 = icmp slt i32 %110, 10
  %118 = and i1 %116, %117
  %119 = xor i1 %116, %117
  %120 = or i1 %118, %119
  %121 = or i1 %116, %117
  %122 = select i1 %120, i32 69991631, i32 2065508790
  store i32 %122, i32* %switchVar
  br label %loopEnd

originalBBpart228:                                ; preds = %loopEntry
  %cmp12.reload = load volatile i1, i1* %cmp12.reg2mem
  %123 = select i1 %cmp12.reload, i32 -358114245, i32 -1660042464
  store i32 %123, i32* %switchVar
  br label %loopEnd

if.then13:                                        ; preds = %loopEntry
  %124 = load i32, i32* %r, align 4, !dbg !58
  store i32 %124, i32* %largest, align 4, !dbg !60
  store i32 -1660042464, i32* %switchVar
  br label %loopEnd

if.end14:                                         ; preds = %loopEntry
  %125 = load i32, i32* %largest, align 4, !dbg !61
  %126 = load i32, i32* %i.addr, align 4, !dbg !63
  %cmp15 = icmp ne i32 %125, %126, !dbg !64
  %127 = select i1 %cmp15, i32 2037027992, i32 2113387405
  store i32 %127, i32* %switchVar
  br label %loopEnd

if.then16:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !65, metadata !DIExpression()), !dbg !67
  %128 = load i32*, i32** %arr.addr, align 8, !dbg !68
  %129 = load i32, i32* %i.addr, align 4, !dbg !69
  %idxprom17 = sext i32 %129 to i64, !dbg !68
  %arrayidx18 = getelementptr inbounds i32, i32* %128, i64 %idxprom17, !dbg !68
  %130 = load i32, i32* %arrayidx18, align 4, !dbg !68
  store i32 %130, i32* %tmp, align 4, !dbg !67
  %131 = load i32*, i32** %arr.addr, align 8, !dbg !70
  %132 = load i32, i32* %largest, align 4, !dbg !71
  %idxprom19 = sext i32 %132 to i64, !dbg !70
  %arrayidx20 = getelementptr inbounds i32, i32* %131, i64 %idxprom19, !dbg !70
  %133 = load i32, i32* %arrayidx20, align 4, !dbg !70
  %134 = load i32*, i32** %arr.addr, align 8, !dbg !72
  %135 = load i32, i32* %i.addr, align 4, !dbg !73
  %idxprom21 = sext i32 %135 to i64, !dbg !72
  %arrayidx22 = getelementptr inbounds i32, i32* %134, i64 %idxprom21, !dbg !72
  store i32 %133, i32* %arrayidx22, align 4, !dbg !74
  %136 = load i32, i32* %tmp, align 4, !dbg !75
  %137 = load i32*, i32** %arr.addr, align 8, !dbg !76
  %138 = load i32, i32* %largest, align 4, !dbg !77
  %idxprom23 = sext i32 %138 to i64, !dbg !76
  %arrayidx24 = getelementptr inbounds i32, i32* %137, i64 %idxprom23, !dbg !76
  store i32 %136, i32* %arrayidx24, align 4, !dbg !78
  %139 = load i32*, i32** %arr.addr, align 8, !dbg !79
  %140 = load i32, i32* %n.addr, align 4, !dbg !80
  %141 = load i32, i32* %largest, align 4, !dbg !81
  call void @heapify(i32* %139, i32 %140, i32 %141), !dbg !82
  store i32 2113387405, i32* %switchVar
  br label %loopEnd

if.end25:                                         ; preds = %loopEntry
  ret void, !dbg !83

originalBBalteredBB:                              ; preds = %loopEntry
  %142 = load i32, i32* %r, align 4, !dbg !49
  %143 = load i32, i32* %n.addr, align 4, !dbg !51
  %cmp6alteredBB = icmp slt i32 %142, %143, !dbg !52
  store i32 -1418994497, i32* %switchVar
  br label %loopEnd

originalBB26alteredBB:                            ; preds = %loopEntry
  %144 = load i32*, i32** %arr.addr, align 8, !dbg !53
  %145 = load i32, i32* %r, align 4, !dbg !54
  %idxprom8alteredBB = sext i32 %145 to i64, !dbg !53
  %arrayidx9alteredBB = getelementptr inbounds i32, i32* %144, i64 %idxprom8alteredBB, !dbg !53
  %146 = load i32, i32* %arrayidx9alteredBB, align 4, !dbg !53
  %147 = load i32*, i32** %arr.addr, align 8, !dbg !55
  %148 = load i32, i32* %largest, align 4, !dbg !56
  %idxprom10alteredBB = sext i32 %148 to i64, !dbg !55
  %arrayidx11alteredBB = getelementptr inbounds i32, i32* %147, i64 %idxprom10alteredBB, !dbg !55
  %149 = load i32, i32* %arrayidx11alteredBB, align 4, !dbg !55
  %cmp12alteredBB = icmp sgt i32 %146, %149, !dbg !57
  store i32 969675778, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB26alteredBB, %originalBBalteredBB, %if.then16, %if.end14, %if.then13, %originalBBpart228, %originalBB26, %land.lhs.true7, %originalBBpart2, %originalBB, %if.end, %if.then, %land.lhs.true, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @heap_sort(i32* %arr, i32 %n) #0 !dbg !84 {
entry:
  %cmp.reg2mem = alloca i1
  %tmp.reg2mem = alloca i32*
  %i1.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %n.addr.reg2mem = alloca i32*
  %arr.addr.reg2mem = alloca i32**
  %.reg2mem31 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = sub i32 0, 1
  %3 = add i32 %0, %2
  %4 = sub i32 %0, 1
  %5 = mul i32 %0, %3
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  store i1 %7, i1* %.reg2mem
  %8 = icmp slt i32 %1, 10
  store i1 %8, i1* %.reg2mem31
  %switchVar = alloca i32
  store i32 -247857463, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar30 = load i32, i32* %switchVar
  switch i32 %switchVar30, label %switchDefault [
    i32 -247857463, label %first
    i32 295941510, label %originalBB
    i32 -238644063, label %originalBBpart2
    i32 -7982269, label %for.cond
    i32 -1637169337, label %originalBB26
    i32 937250373, label %originalBBpart228
    i32 -1709370351, label %for.body
    i32 -1484695323, label %for.inc
    i32 1557074937, label %for.end
    i32 -1753941145, label %for.cond3
    i32 -1746932347, label %for.body5
    i32 -1016664896, label %for.inc10
    i32 -1802548716, label %for.end12
    i32 -1166034720, label %originalBBalteredBB
    i32 -1825893475, label %originalBB26alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload32 = load volatile i1, i1* %.reg2mem31
  %9 = and i1 %.reload, %.reload32
  %10 = xor i1 %.reload, %.reload32
  %11 = or i1 %9, %10
  %12 = or i1 %.reload, %.reload32
  %13 = select i1 %11, i32 295941510, i32 -1166034720
  store i32 %13, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %arr.addr = alloca i32*, align 8
  store i32** %arr.addr, i32*** %arr.addr.reg2mem
  %n.addr = alloca i32, align 4
  store i32* %n.addr, i32** %n.addr.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %i1 = alloca i32, align 4
  store i32* %i1, i32** %i1.reg2mem
  %tmp = alloca i32, align 4
  store i32* %tmp, i32** %tmp.reg2mem
  %arr.addr.reload38 = load volatile i32**, i32*** %arr.addr.reg2mem
  store i32* %arr, i32** %arr.addr.reload38, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !87, metadata !DIExpression()), !dbg !88
  %n.addr.reload41 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %n, i32* %n.addr.reload41, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !89, metadata !DIExpression()), !dbg !90
  call void @llvm.dbg.declare(metadata i32* %i, metadata !91, metadata !DIExpression()), !dbg !93
  %n.addr.reload40 = load volatile i32*, i32** %n.addr.reg2mem
  %14 = load i32, i32* %n.addr.reload40, align 4, !dbg !94
  %div = sdiv i32 %14, 2, !dbg !95
  %15 = sub i32 %div, -1654775133
  %16 = sub i32 %15, 1
  %17 = add i32 %16, -1654775133
  %sub = sub nsw i32 %div, 1, !dbg !96
  %i.reload46 = load volatile i32*, i32** %i.reg2mem
  store i32 %17, i32* %i.reload46, align 4, !dbg !93
  %18 = load i32, i32* @x.1
  %19 = load i32, i32* @y.2
  %20 = sub i32 0, 1
  %21 = add i32 %18, %20
  %22 = sub i32 %18, 1
  %23 = mul i32 %18, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %19, 10
  %27 = xor i1 %25, true
  %28 = xor i1 %26, true
  %29 = xor i1 true, true
  %30 = and i1 %27, true
  %31 = and i1 %25, %29
  %32 = and i1 %28, true
  %33 = and i1 %26, %29
  %34 = or i1 %30, %31
  %35 = or i1 %32, %33
  %36 = xor i1 %34, %35
  %37 = or i1 %27, %28
  %38 = xor i1 %37, true
  %39 = or i1 true, %29
  %40 = and i1 %38, %39
  %41 = or i1 %36, %40
  %42 = or i1 %25, %26
  %43 = select i1 %41, i32 -238644063, i32 -1166034720
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -7982269, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %44 = load i32, i32* @x.1
  %45 = load i32, i32* @y.2
  %46 = add i32 %44, 1752909877
  %47 = sub i32 %46, 1
  %48 = sub i32 %47, 1752909877
  %49 = sub i32 %44, 1
  %50 = mul i32 %44, %48
  %51 = urem i32 %50, 2
  %52 = icmp eq i32 %51, 0
  %53 = icmp slt i32 %45, 10
  %54 = xor i1 %52, true
  %55 = xor i1 %53, true
  %56 = xor i1 true, true
  %57 = and i1 %54, true
  %58 = and i1 %52, %56
  %59 = and i1 %55, true
  %60 = and i1 %53, %56
  %61 = or i1 %57, %58
  %62 = or i1 %59, %60
  %63 = xor i1 %61, %62
  %64 = or i1 %54, %55
  %65 = xor i1 %64, true
  %66 = or i1 true, %56
  %67 = and i1 %65, %66
  %68 = or i1 %63, %67
  %69 = or i1 %52, %53
  %70 = select i1 %68, i32 -1637169337, i32 -1825893475
  store i32 %70, i32* %switchVar
  br label %loopEnd

originalBB26:                                     ; preds = %loopEntry
  %i.reload45 = load volatile i32*, i32** %i.reg2mem
  %71 = load i32, i32* %i.reload45, align 4, !dbg !97
  %cmp = icmp sge i32 %71, 0, !dbg !99
  store i1 %cmp, i1* %cmp.reg2mem
  %72 = load i32, i32* @x.1
  %73 = load i32, i32* @y.2
  %74 = sub i32 %72, -188417903
  %75 = sub i32 %74, 1
  %76 = add i32 %75, -188417903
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
  %98 = select i1 %96, i32 937250373, i32 -1825893475
  store i32 %98, i32* %switchVar
  br label %loopEnd

originalBBpart228:                                ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %99 = select i1 %cmp.reload, i32 -1709370351, i32 1557074937
  store i32 %99, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %arr.addr.reload37 = load volatile i32**, i32*** %arr.addr.reg2mem
  %100 = load i32*, i32** %arr.addr.reload37, align 8, !dbg !100
  %n.addr.reload39 = load volatile i32*, i32** %n.addr.reg2mem
  %101 = load i32, i32* %n.addr.reload39, align 4, !dbg !102
  %i.reload44 = load volatile i32*, i32** %i.reg2mem
  %102 = load i32, i32* %i.reload44, align 4, !dbg !103
  call void @heapify(i32* %100, i32 %101, i32 %102), !dbg !104
  store i32 -1484695323, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload43 = load volatile i32*, i32** %i.reg2mem
  %103 = load i32, i32* %i.reload43, align 4, !dbg !105
  %104 = add i32 %103, 154443872
  %105 = add i32 %104, -1
  %106 = sub i32 %105, 154443872
  %dec = add nsw i32 %103, -1, !dbg !105
  %i.reload42 = load volatile i32*, i32** %i.reg2mem
  store i32 %106, i32* %i.reload42, align 4, !dbg !105
  store i32 -7982269, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i1, metadata !106, metadata !DIExpression()), !dbg !108
  %n.addr.reload = load volatile i32*, i32** %n.addr.reg2mem
  %107 = load i32, i32* %n.addr.reload, align 4, !dbg !109
  %108 = sub i32 0, 1
  %109 = add i32 %107, %108
  %sub2 = sub nsw i32 %107, 1, !dbg !110
  %i1.reload52 = load volatile i32*, i32** %i1.reg2mem
  store i32 %109, i32* %i1.reload52, align 4, !dbg !108
  store i32 -1753941145, i32* %switchVar
  br label %loopEnd

for.cond3:                                        ; preds = %loopEntry
  %i1.reload51 = load volatile i32*, i32** %i1.reg2mem
  %110 = load i32, i32* %i1.reload51, align 4, !dbg !111
  %cmp4 = icmp sgt i32 %110, 0, !dbg !113
  %111 = select i1 %cmp4, i32 -1746932347, i32 -1802548716
  store i32 %111, i32* %switchVar
  br label %loopEnd

for.body5:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !114, metadata !DIExpression()), !dbg !116
  %arr.addr.reload36 = load volatile i32**, i32*** %arr.addr.reg2mem
  %112 = load i32*, i32** %arr.addr.reload36, align 8, !dbg !117
  %arrayidx = getelementptr inbounds i32, i32* %112, i64 0, !dbg !117
  %113 = load i32, i32* %arrayidx, align 4, !dbg !117
  %tmp.reload53 = load volatile i32*, i32** %tmp.reg2mem
  store i32 %113, i32* %tmp.reload53, align 4, !dbg !116
  %arr.addr.reload35 = load volatile i32**, i32*** %arr.addr.reg2mem
  %114 = load i32*, i32** %arr.addr.reload35, align 8, !dbg !118
  %i1.reload50 = load volatile i32*, i32** %i1.reg2mem
  %115 = load i32, i32* %i1.reload50, align 4, !dbg !119
  %idxprom = sext i32 %115 to i64, !dbg !118
  %arrayidx6 = getelementptr inbounds i32, i32* %114, i64 %idxprom, !dbg !118
  %116 = load i32, i32* %arrayidx6, align 4, !dbg !118
  %arr.addr.reload34 = load volatile i32**, i32*** %arr.addr.reg2mem
  %117 = load i32*, i32** %arr.addr.reload34, align 8, !dbg !120
  %arrayidx7 = getelementptr inbounds i32, i32* %117, i64 0, !dbg !120
  store i32 %116, i32* %arrayidx7, align 4, !dbg !121
  %tmp.reload = load volatile i32*, i32** %tmp.reg2mem
  %118 = load i32, i32* %tmp.reload, align 4, !dbg !122
  %arr.addr.reload33 = load volatile i32**, i32*** %arr.addr.reg2mem
  %119 = load i32*, i32** %arr.addr.reload33, align 8, !dbg !123
  %i1.reload49 = load volatile i32*, i32** %i1.reg2mem
  %120 = load i32, i32* %i1.reload49, align 4, !dbg !124
  %idxprom8 = sext i32 %120 to i64, !dbg !123
  %arrayidx9 = getelementptr inbounds i32, i32* %119, i64 %idxprom8, !dbg !123
  store i32 %118, i32* %arrayidx9, align 4, !dbg !125
  %arr.addr.reload = load volatile i32**, i32*** %arr.addr.reg2mem
  %121 = load i32*, i32** %arr.addr.reload, align 8, !dbg !126
  %i1.reload48 = load volatile i32*, i32** %i1.reg2mem
  %122 = load i32, i32* %i1.reload48, align 4, !dbg !127
  call void @heapify(i32* %121, i32 %122, i32 0), !dbg !128
  store i32 -1016664896, i32* %switchVar
  br label %loopEnd

for.inc10:                                        ; preds = %loopEntry
  %i1.reload47 = load volatile i32*, i32** %i1.reg2mem
  %123 = load i32, i32* %i1.reload47, align 4, !dbg !129
  %124 = sub i32 0, -1
  %125 = sub i32 %123, %124
  %dec11 = add nsw i32 %123, -1, !dbg !129
  %i1.reload = load volatile i32*, i32** %i1.reg2mem
  store i32 %125, i32* %i1.reload, align 4, !dbg !129
  store i32 -1753941145, i32* %switchVar
  br label %loopEnd

for.end12:                                        ; preds = %loopEntry
  ret void, !dbg !130

originalBBalteredBB:                              ; preds = %loopEntry
  %arr.addralteredBB = alloca i32*, align 8
  %n.addralteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %i1alteredBB = alloca i32, align 4
  %tmpalteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !131, metadata !DIExpression()), !dbg !88
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !137, metadata !DIExpression()), !dbg !90
  call void @llvm.dbg.declare(metadata i32* %ialteredBB, metadata !138, metadata !DIExpression()), !dbg !93
  %126 = load i32, i32* %n.addralteredBB, align 4, !dbg !94
  %127 = add i32 %126, -1685907714
  %128 = sub i32 %127, 2
  %129 = sub i32 %128, -1685907714
  %_ = sub i32 %126, 2
  %gen = mul i32 %129, 2
  %130 = sub i32 0, %126
  %131 = add i32 0, %130
  %_13 = sub i32 0, %126
  %132 = sub i32 0, 2
  %133 = sub i32 %131, %132
  %gen14 = add i32 %131, 2
  %134 = sub i32 %126, -1386241505
  %135 = sub i32 %134, 2
  %136 = add i32 %135, -1386241505
  %_15 = sub i32 %126, 2
  %gen16 = mul i32 %136, 2
  %137 = add i32 0, -8164130
  %138 = sub i32 %137, %126
  %139 = sub i32 %138, -8164130
  %_17 = sub i32 0, %126
  %140 = sub i32 0, 2
  %141 = sub i32 %139, %140
  %gen18 = add i32 %139, 2
  %_19 = shl i32 %126, 2
  %142 = add i32 %126, 717993696
  %143 = sub i32 %142, 2
  %144 = sub i32 %143, 717993696
  %_20 = sub i32 %126, 2
  %gen21 = mul i32 %144, 2
  %_22 = shl i32 %126, 2
  %_23 = shl i32 %126, 2
  %divalteredBB = sdiv i32 %126, 2, !dbg !95
  %145 = sub i32 0, 1
  %146 = add i32 %divalteredBB, %145
  %_24 = sub i32 %divalteredBB, 1
  %gen25 = mul i32 %146, 1
  %147 = sub i32 0, 1
  %148 = add i32 %divalteredBB, %147
  %subalteredBB = sub nsw i32 %divalteredBB, 1, !dbg !96
  store i32 %148, i32* %ialteredBB, align 4, !dbg !93
  store i32 295941510, i32* %switchVar
  br label %loopEnd

originalBB26alteredBB:                            ; preds = %loopEntry
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %149 = load i32, i32* %i.reload, align 4, !dbg !97
  %cmpalteredBB = icmp sge i32 %149, 0, !dbg !99
  store i32 -1637169337, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB26alteredBB, %originalBBalteredBB, %for.inc10, %for.body5, %for.cond3, %for.end, %for.inc, %for.body, %originalBBpart228, %originalBB26, %for.cond, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !140 {
entry:
  %.reg2mem19 = alloca i32
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !146, metadata !DIExpression()), !dbg !147
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !148, metadata !DIExpression()), !dbg !149
  %0 = load i32, i32* %argc.addr, align 4, !dbg !150
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1795226266, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar18 = load i32, i32* %switchVar
  switch i32 %switchVar18, label %switchDefault [
    i32 -1795226266, label %first
    i32 -595241276, label %if.then
    i32 -1550892444, label %if.end
    i32 -1036246660, label %if.then1
    i32 1223563726, label %if.end2
    i32 1813311855, label %originalBB
    i32 -876254726, label %originalBBpart2
    i32 74456110, label %for.cond
    i32 -1131219313, label %for.body
    i32 -1037143157, label %for.inc
    i32 -1830866644, label %for.end
    i32 1619350399, label %originalBB10
    i32 -282503663, label %originalBBpart212
    i32 -696069076, label %return
    i32 1643027748, label %originalBB14
    i32 1285281919, label %originalBBpart216
    i32 -1624273555, label %originalBBalteredBB
    i32 1663618923, label %originalBB10alteredBB
    i32 1001638929, label %originalBB14alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !152
  %1 = select i1 %cmp, i32 -595241276, i32 -1550892444
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !153
  store i32 -696069076, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !155, metadata !DIExpression()), !dbg !156
  %2 = load i32, i32* %argc.addr, align 4, !dbg !157
  %3 = sub i32 %2, -553026413
  %4 = sub i32 %3, 1
  %5 = add i32 %4, -553026413
  %sub = sub nsw i32 %2, 1, !dbg !158
  store i32 %5, i32* %n, align 4, !dbg !156
  call void @llvm.dbg.declare(metadata i32** %data, metadata !159, metadata !DIExpression()), !dbg !160
  %6 = load i32, i32* %n, align 4, !dbg !161
  %conv = sext i32 %6 to i64, !dbg !162
  %mul = mul i64 %conv, 4, !dbg !163
  %call = call i8* @malloc(i64 %mul), !dbg !164
  %7 = bitcast i8* %call to i32*, !dbg !165
  store i32* %7, i32** %data, align 8, !dbg !160
  %8 = load i32*, i32** %data, align 8, !dbg !166
  %tobool = icmp ne i32* %8, null, !dbg !166
  %9 = select i1 %tobool, i32 1223563726, i32 -1036246660
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !168
  store i32 -696069076, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !169, metadata !DIExpression()), !dbg !171
  %10 = load i32, i32* @x.3
  %11 = load i32, i32* @y.4
  %12 = add i32 %10, -956660951
  %13 = sub i32 %12, 1
  %14 = sub i32 %13, -956660951
  %15 = sub i32 %10, 1
  %16 = mul i32 %10, %14
  %17 = urem i32 %16, 2
  %18 = icmp eq i32 %17, 0
  %19 = icmp slt i32 %11, 10
  %20 = and i1 %18, %19
  %21 = xor i1 %18, %19
  %22 = or i1 %20, %21
  %23 = or i1 %18, %19
  %24 = select i1 %22, i32 1813311855, i32 -1624273555
  store i32 %24, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !171
  %25 = load i32, i32* @x.3
  %26 = load i32, i32* @y.4
  %27 = add i32 %25, 300689306
  %28 = sub i32 %27, 1
  %29 = sub i32 %28, 300689306
  %30 = sub i32 %25, 1
  %31 = mul i32 %25, %29
  %32 = urem i32 %31, 2
  %33 = icmp eq i32 %32, 0
  %34 = icmp slt i32 %26, 10
  %35 = and i1 %33, %34
  %36 = xor i1 %33, %34
  %37 = or i1 %35, %36
  %38 = or i1 %33, %34
  %39 = select i1 %37, i32 -876254726, i32 -1624273555
  store i32 %39, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 74456110, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %40 = load i32, i32* %i, align 4, !dbg !172
  %41 = load i32, i32* %n, align 4, !dbg !174
  %cmp3 = icmp slt i32 %40, %41, !dbg !175
  %42 = select i1 %cmp3, i32 -1131219313, i32 -1830866644
  store i32 %42, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %43 = load i8**, i8*** %argv.addr, align 8, !dbg !176
  %44 = load i32, i32* %i, align 4, !dbg !178
  %45 = sub i32 0, %44
  %46 = sub i32 0, 1
  %47 = add i32 %45, %46
  %48 = sub i32 0, %47
  %add = add nsw i32 %44, 1, !dbg !179
  %idxprom = sext i32 %48 to i64, !dbg !176
  %arrayidx = getelementptr inbounds i8*, i8** %43, i64 %idxprom, !dbg !176
  %49 = load i8*, i8** %arrayidx, align 8, !dbg !176
  %call5 = call i32 @atoi(i8* %49), !dbg !180
  %50 = load i32*, i32** %data, align 8, !dbg !181
  %51 = load i32, i32* %i, align 4, !dbg !182
  %idxprom6 = sext i32 %51 to i64, !dbg !181
  %arrayidx7 = getelementptr inbounds i32, i32* %50, i64 %idxprom6, !dbg !181
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !183
  store i32 -1037143157, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %52 = load i32, i32* %i, align 4, !dbg !184
  %53 = sub i32 0, %52
  %54 = sub i32 0, 1
  %55 = add i32 %53, %54
  %56 = sub i32 0, %55
  %inc = add nsw i32 %52, 1, !dbg !184
  store i32 %56, i32* %i, align 4, !dbg !184
  store i32 74456110, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %57 = load i32, i32* @x.3
  %58 = load i32, i32* @y.4
  %59 = add i32 %57, -538418152
  %60 = sub i32 %59, 1
  %61 = sub i32 %60, -538418152
  %62 = sub i32 %57, 1
  %63 = mul i32 %57, %61
  %64 = urem i32 %63, 2
  %65 = icmp eq i32 %64, 0
  %66 = icmp slt i32 %58, 10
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
  %83 = select i1 %81, i32 1619350399, i32 1663618923
  store i32 %83, i32* %switchVar
  br label %loopEnd

originalBB10:                                     ; preds = %loopEntry
  %84 = load i32*, i32** %data, align 8, !dbg !185
  %85 = load i32, i32* %n, align 4, !dbg !186
  call void @heap_sort(i32* %84, i32 %85), !dbg !187
  %86 = load i32*, i32** %data, align 8, !dbg !188
  %arrayidx8 = getelementptr inbounds i32, i32* %86, i64 0, !dbg !188
  %87 = load i32, i32* %arrayidx8, align 4, !dbg !188
  store i32 %87, i32* @result, align 4, !dbg !189
  %88 = load i32*, i32** %data, align 8, !dbg !190
  %89 = bitcast i32* %88 to i8*, !dbg !190
  call void @free(i8* %89), !dbg !191
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !192
  store i32 0, i32* %retval, align 4, !dbg !193
  %90 = load i32, i32* @x.3
  %91 = load i32, i32* @y.4
  %92 = sub i32 0, 1
  %93 = add i32 %90, %92
  %94 = sub i32 %90, 1
  %95 = mul i32 %90, %93
  %96 = urem i32 %95, 2
  %97 = icmp eq i32 %96, 0
  %98 = icmp slt i32 %91, 10
  %99 = and i1 %97, %98
  %100 = xor i1 %97, %98
  %101 = or i1 %99, %100
  %102 = or i1 %97, %98
  %103 = select i1 %101, i32 -282503663, i32 1663618923
  store i32 %103, i32* %switchVar
  br label %loopEnd

originalBBpart212:                                ; preds = %loopEntry
  store i32 -696069076, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %104 = load i32, i32* @x.3
  %105 = load i32, i32* @y.4
  %106 = add i32 %104, -1244595705
  %107 = sub i32 %106, 1
  %108 = sub i32 %107, -1244595705
  %109 = sub i32 %104, 1
  %110 = mul i32 %104, %108
  %111 = urem i32 %110, 2
  %112 = icmp eq i32 %111, 0
  %113 = icmp slt i32 %105, 10
  %114 = xor i1 %112, true
  %115 = xor i1 %113, true
  %116 = xor i1 true, true
  %117 = and i1 %114, true
  %118 = and i1 %112, %116
  %119 = and i1 %115, true
  %120 = and i1 %113, %116
  %121 = or i1 %117, %118
  %122 = or i1 %119, %120
  %123 = xor i1 %121, %122
  %124 = or i1 %114, %115
  %125 = xor i1 %124, true
  %126 = or i1 true, %116
  %127 = and i1 %125, %126
  %128 = or i1 %123, %127
  %129 = or i1 %112, %113
  %130 = select i1 %128, i32 1643027748, i32 1001638929
  store i32 %130, i32* %switchVar
  br label %loopEnd

originalBB14:                                     ; preds = %loopEntry
  %131 = load i32, i32* %retval, align 4, !dbg !194
  store i32 %131, i32* %.reg2mem19
  %132 = load i32, i32* @x.3
  %133 = load i32, i32* @y.4
  %134 = sub i32 %132, -527433065
  %135 = sub i32 %134, 1
  %136 = add i32 %135, -527433065
  %137 = sub i32 %132, 1
  %138 = mul i32 %132, %136
  %139 = urem i32 %138, 2
  %140 = icmp eq i32 %139, 0
  %141 = icmp slt i32 %133, 10
  %142 = and i1 %140, %141
  %143 = xor i1 %140, %141
  %144 = or i1 %142, %143
  %145 = or i1 %140, %141
  %146 = select i1 %144, i32 1285281919, i32 1001638929
  store i32 %146, i32* %switchVar
  br label %loopEnd

originalBBpart216:                                ; preds = %loopEntry
  %.reload20 = load volatile i32, i32* %.reg2mem19
  ret i32 %.reload20, !dbg !194

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !171
  store i32 1813311855, i32* %switchVar
  br label %loopEnd

originalBB10alteredBB:                            ; preds = %loopEntry
  %147 = load i32*, i32** %data, align 8, !dbg !185
  %148 = load i32, i32* %n, align 4, !dbg !186
  call void @heap_sort(i32* %147, i32 %148), !dbg !187
  %149 = load i32*, i32** %data, align 8, !dbg !188
  %arrayidx8alteredBB = getelementptr inbounds i32, i32* %149, i64 0, !dbg !188
  %150 = load i32, i32* %arrayidx8alteredBB, align 4, !dbg !188
  store i32 %150, i32* @result, align 4, !dbg !189
  %151 = load i32*, i32** %data, align 8, !dbg !190
  %152 = bitcast i32* %151 to i8*, !dbg !190
  call void @free(i8* %152), !dbg !191
  %call9alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !192
  store i32 0, i32* %retval, align 4, !dbg !193
  store i32 1619350399, i32* %switchVar
  br label %loopEnd

originalBB14alteredBB:                            ; preds = %loopEntry
  %153 = load i32, i32* %retval, align 4, !dbg !194
  store i32 1643027748, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB14alteredBB, %originalBB10alteredBB, %originalBBalteredBB, %originalBB14, %return, %originalBBpart212, %originalBB10, %for.end, %for.inc, %for.body, %for.cond, %originalBBpart2, %originalBB, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/heap_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/heap_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "heapify", scope: !10, file: !10, line: 22, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !6, !7, !7}
!18 = !DILocalVariable(name: "arr", arg: 1, scope: !15, file: !10, line: 22, type: !6)
!19 = !DILocation(line: 22, column: 19, scope: !15)
!20 = !DILocalVariable(name: "n", arg: 2, scope: !15, file: !10, line: 22, type: !7)
!21 = !DILocation(line: 22, column: 28, scope: !15)
!22 = !DILocalVariable(name: "i", arg: 3, scope: !15, file: !10, line: 22, type: !7)
!23 = !DILocation(line: 22, column: 35, scope: !15)
!24 = !DILocalVariable(name: "largest", scope: !15, file: !10, line: 23, type: !7)
!25 = !DILocation(line: 23, column: 9, scope: !15)
!26 = !DILocation(line: 23, column: 19, scope: !15)
!27 = !DILocalVariable(name: "l", scope: !15, file: !10, line: 24, type: !7)
!28 = !DILocation(line: 24, column: 9, scope: !15)
!29 = !DILocation(line: 24, column: 17, scope: !15)
!30 = !DILocation(line: 24, column: 15, scope: !15)
!31 = !DILocation(line: 24, column: 19, scope: !15)
!32 = !DILocalVariable(name: "r", scope: !15, file: !10, line: 25, type: !7)
!33 = !DILocation(line: 25, column: 9, scope: !15)
!34 = !DILocation(line: 25, column: 17, scope: !15)
!35 = !DILocation(line: 25, column: 15, scope: !15)
!36 = !DILocation(line: 25, column: 19, scope: !15)
!37 = !DILocation(line: 27, column: 9, scope: !38)
!38 = distinct !DILexicalBlock(scope: !15, file: !10, line: 27, column: 9)
!39 = !DILocation(line: 27, column: 13, scope: !38)
!40 = !DILocation(line: 27, column: 11, scope: !38)
!41 = !DILocation(line: 27, column: 18, scope: !38)
!42 = !DILocation(line: 27, column: 22, scope: !38)
!43 = !DILocation(line: 27, column: 27, scope: !38)
!44 = !DILocation(line: 27, column: 31, scope: !38)
!45 = !DILocation(line: 27, column: 25, scope: !38)
!46 = !DILocation(line: 28, column: 19, scope: !47)
!47 = distinct !DILexicalBlock(scope: !38, file: !10, line: 27, column: 41)
!48 = !DILocation(line: 28, column: 17, scope: !47)
!49 = !DILocation(line: 30, column: 9, scope: !50)
!50 = distinct !DILexicalBlock(scope: !15, file: !10, line: 30, column: 9)
!51 = !DILocation(line: 30, column: 13, scope: !50)
!52 = !DILocation(line: 30, column: 11, scope: !50)
!53 = !DILocation(line: 30, column: 18, scope: !50)
!54 = !DILocation(line: 30, column: 22, scope: !50)
!55 = !DILocation(line: 30, column: 27, scope: !50)
!56 = !DILocation(line: 30, column: 31, scope: !50)
!57 = !DILocation(line: 30, column: 25, scope: !50)
!58 = !DILocation(line: 31, column: 19, scope: !59)
!59 = distinct !DILexicalBlock(scope: !50, file: !10, line: 30, column: 41)
!60 = !DILocation(line: 31, column: 17, scope: !59)
!61 = !DILocation(line: 34, column: 9, scope: !62)
!62 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 9)
!63 = !DILocation(line: 34, column: 20, scope: !62)
!64 = !DILocation(line: 34, column: 17, scope: !62)
!65 = !DILocalVariable(name: "tmp", scope: !66, file: !10, line: 35, type: !7)
!66 = distinct !DILexicalBlock(scope: !62, file: !10, line: 34, column: 23)
!67 = !DILocation(line: 35, column: 13, scope: !66)
!68 = !DILocation(line: 35, column: 19, scope: !66)
!69 = !DILocation(line: 35, column: 23, scope: !66)
!70 = !DILocation(line: 36, column: 18, scope: !66)
!71 = !DILocation(line: 36, column: 22, scope: !66)
!72 = !DILocation(line: 36, column: 9, scope: !66)
!73 = !DILocation(line: 36, column: 13, scope: !66)
!74 = !DILocation(line: 36, column: 16, scope: !66)
!75 = !DILocation(line: 37, column: 24, scope: !66)
!76 = !DILocation(line: 37, column: 9, scope: !66)
!77 = !DILocation(line: 37, column: 13, scope: !66)
!78 = !DILocation(line: 37, column: 22, scope: !66)
!79 = !DILocation(line: 39, column: 17, scope: !66)
!80 = !DILocation(line: 39, column: 22, scope: !66)
!81 = !DILocation(line: 39, column: 25, scope: !66)
!82 = !DILocation(line: 39, column: 9, scope: !66)
!83 = !DILocation(line: 41, column: 1, scope: !15)
!84 = distinct !DISubprogram(name: "heap_sort", scope: !10, file: !10, line: 44, type: !85, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!85 = !DISubroutineType(types: !86)
!86 = !{null, !6, !7}
!87 = !DILocalVariable(name: "arr", arg: 1, scope: !84, file: !10, line: 44, type: !6)
!88 = !DILocation(line: 44, column: 21, scope: !84)
!89 = !DILocalVariable(name: "n", arg: 2, scope: !84, file: !10, line: 44, type: !7)
!90 = !DILocation(line: 44, column: 30, scope: !84)
!91 = !DILocalVariable(name: "i", scope: !92, file: !10, line: 46, type: !7)
!92 = distinct !DILexicalBlock(scope: !84, file: !10, line: 46, column: 5)
!93 = !DILocation(line: 46, column: 14, scope: !92)
!94 = !DILocation(line: 46, column: 18, scope: !92)
!95 = !DILocation(line: 46, column: 20, scope: !92)
!96 = !DILocation(line: 46, column: 24, scope: !92)
!97 = !DILocation(line: 46, column: 29, scope: !98)
!98 = distinct !DILexicalBlock(scope: !92, file: !10, line: 46, column: 5)
!99 = !DILocation(line: 46, column: 31, scope: !98)
!100 = !DILocation(line: 47, column: 17, scope: !101)
!101 = distinct !DILexicalBlock(scope: !98, file: !10, line: 46, column: 42)
!102 = !DILocation(line: 47, column: 22, scope: !101)
!103 = !DILocation(line: 47, column: 25, scope: !101)
!104 = !DILocation(line: 47, column: 9, scope: !101)
!105 = !DILocation(line: 46, column: 37, scope: !98)
!106 = !DILocalVariable(name: "i", scope: !107, file: !10, line: 51, type: !7)
!107 = distinct !DILexicalBlock(scope: !84, file: !10, line: 51, column: 5)
!108 = !DILocation(line: 51, column: 14, scope: !107)
!109 = !DILocation(line: 51, column: 18, scope: !107)
!110 = !DILocation(line: 51, column: 20, scope: !107)
!111 = !DILocation(line: 51, column: 25, scope: !112)
!112 = distinct !DILexicalBlock(scope: !107, file: !10, line: 51, column: 5)
!113 = !DILocation(line: 51, column: 27, scope: !112)
!114 = !DILocalVariable(name: "tmp", scope: !115, file: !10, line: 52, type: !7)
!115 = distinct !DILexicalBlock(scope: !112, file: !10, line: 51, column: 37)
!116 = !DILocation(line: 52, column: 13, scope: !115)
!117 = !DILocation(line: 52, column: 19, scope: !115)
!118 = !DILocation(line: 53, column: 18, scope: !115)
!119 = !DILocation(line: 53, column: 22, scope: !115)
!120 = !DILocation(line: 53, column: 9, scope: !115)
!121 = !DILocation(line: 53, column: 16, scope: !115)
!122 = !DILocation(line: 54, column: 18, scope: !115)
!123 = !DILocation(line: 54, column: 9, scope: !115)
!124 = !DILocation(line: 54, column: 13, scope: !115)
!125 = !DILocation(line: 54, column: 16, scope: !115)
!126 = !DILocation(line: 56, column: 17, scope: !115)
!127 = !DILocation(line: 56, column: 22, scope: !115)
!128 = !DILocation(line: 56, column: 9, scope: !115)
!129 = !DILocation(line: 51, column: 32, scope: !112)
!130 = !DILocation(line: 58, column: 1, scope: !84)
!131 = !DILocalVariable(name: "arr", arg: 1, scope: !132, file: !10, line: 44, type: !6)
!132 = distinct !DISubprogram(name: "heap_sort", scope: !10, file: !10, line: 44, type: !85, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !133, retainedNodes: !4)
!133 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !134, splitDebugInlining: false, nameTableKind: None)
!134 = !{!135}
!135 = !DIGlobalVariableExpression(var: !136, expr: !DIExpression())
!136 = distinct !DIGlobalVariable(name: "result", scope: !133, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!137 = !DILocalVariable(name: "n", arg: 2, scope: !132, file: !10, line: 44, type: !7)
!138 = !DILocalVariable(name: "i", scope: !139, file: !10, line: 46, type: !7)
!139 = distinct !DILexicalBlock(scope: !132, file: !10, line: 46, column: 5)
!140 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 60, type: !141, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!141 = !DISubroutineType(types: !142)
!142 = !{!7, !7, !143}
!143 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !144, size: 64)
!144 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !145, size: 64)
!145 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!146 = !DILocalVariable(name: "argc", arg: 1, scope: !140, file: !10, line: 60, type: !7)
!147 = !DILocation(line: 60, column: 14, scope: !140)
!148 = !DILocalVariable(name: "argv", arg: 2, scope: !140, file: !10, line: 60, type: !143)
!149 = !DILocation(line: 60, column: 26, scope: !140)
!150 = !DILocation(line: 61, column: 9, scope: !151)
!151 = distinct !DILexicalBlock(scope: !140, file: !10, line: 61, column: 9)
!152 = !DILocation(line: 61, column: 14, scope: !151)
!153 = !DILocation(line: 62, column: 9, scope: !154)
!154 = distinct !DILexicalBlock(scope: !151, file: !10, line: 61, column: 20)
!155 = !DILocalVariable(name: "n", scope: !140, file: !10, line: 65, type: !7)
!156 = !DILocation(line: 65, column: 9, scope: !140)
!157 = !DILocation(line: 65, column: 13, scope: !140)
!158 = !DILocation(line: 65, column: 18, scope: !140)
!159 = !DILocalVariable(name: "data", scope: !140, file: !10, line: 67, type: !6)
!160 = !DILocation(line: 67, column: 10, scope: !140)
!161 = !DILocation(line: 67, column: 46, scope: !140)
!162 = !DILocation(line: 67, column: 31, scope: !140)
!163 = !DILocation(line: 67, column: 48, scope: !140)
!164 = !DILocation(line: 67, column: 24, scope: !140)
!165 = !DILocation(line: 67, column: 17, scope: !140)
!166 = !DILocation(line: 68, column: 10, scope: !167)
!167 = distinct !DILexicalBlock(scope: !140, file: !10, line: 68, column: 9)
!168 = !DILocation(line: 68, column: 16, scope: !167)
!169 = !DILocalVariable(name: "i", scope: !170, file: !10, line: 70, type: !7)
!170 = distinct !DILexicalBlock(scope: !140, file: !10, line: 70, column: 5)
!171 = !DILocation(line: 70, column: 14, scope: !170)
!172 = !DILocation(line: 70, column: 21, scope: !173)
!173 = distinct !DILexicalBlock(scope: !170, file: !10, line: 70, column: 5)
!174 = !DILocation(line: 70, column: 25, scope: !173)
!175 = !DILocation(line: 70, column: 23, scope: !173)
!176 = !DILocation(line: 71, column: 24, scope: !177)
!177 = distinct !DILexicalBlock(scope: !173, file: !10, line: 70, column: 33)
!178 = !DILocation(line: 71, column: 29, scope: !177)
!179 = !DILocation(line: 71, column: 31, scope: !177)
!180 = !DILocation(line: 71, column: 19, scope: !177)
!181 = !DILocation(line: 71, column: 9, scope: !177)
!182 = !DILocation(line: 71, column: 14, scope: !177)
!183 = !DILocation(line: 71, column: 17, scope: !177)
!184 = !DILocation(line: 70, column: 28, scope: !173)
!185 = !DILocation(line: 74, column: 15, scope: !140)
!186 = !DILocation(line: 74, column: 21, scope: !140)
!187 = !DILocation(line: 74, column: 5, scope: !140)
!188 = !DILocation(line: 76, column: 14, scope: !140)
!189 = !DILocation(line: 76, column: 12, scope: !140)
!190 = !DILocation(line: 78, column: 10, scope: !140)
!191 = !DILocation(line: 78, column: 5, scope: !140)
!192 = !DILocation(line: 80, column: 5, scope: !140)
!193 = !DILocation(line: 81, column: 5, scope: !140)
!194 = !DILocation(line: 82, column: 1, scope: !140)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_largest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_largest.c"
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
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !14 {
entry:
  %.reg2mem2 = alloca i1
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
  store i1 %8, i1* %.reg2mem2
  %switchVar = alloca i32
  store i32 1287432679, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 1287432679, label %first
    i32 1233240277, label %originalBB
    i32 -190326094, label %originalBBpart2
    i32 292394060, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload3 = load volatile i1, i1* %.reg2mem2
  %9 = and i1 %.reload, %.reload3
  %10 = xor i1 %.reload, %.reload3
  %11 = or i1 %9, %10
  %12 = or i1 %.reload, %.reload3
  %13 = select i1 %11, i32 1233240277, i32 292394060
  store i32 %13, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !21, metadata !DIExpression()), !dbg !22
  %14 = load i32*, i32** %a.addr, align 8, !dbg !23
  %15 = load i32, i32* %14, align 4, !dbg !24
  store i32 %15, i32* %tmp, align 4, !dbg !22
  %16 = load i32*, i32** %b.addr, align 8, !dbg !25
  %17 = load i32, i32* %16, align 4, !dbg !26
  %18 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %17, i32* %18, align 4, !dbg !28
  %19 = load i32, i32* %tmp, align 4, !dbg !29
  %20 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %19, i32* %20, align 4, !dbg !31
  %21 = load i32, i32* @x
  %22 = load i32, i32* @y
  %23 = add i32 %21, -282915901
  %24 = sub i32 %23, 1
  %25 = sub i32 %24, -282915901
  %26 = sub i32 %21, 1
  %27 = mul i32 %21, %25
  %28 = urem i32 %27, 2
  %29 = icmp eq i32 %28, 0
  %30 = icmp slt i32 %22, 10
  %31 = xor i1 %29, true
  %32 = xor i1 %30, true
  %33 = xor i1 false, true
  %34 = and i1 %31, false
  %35 = and i1 %29, %33
  %36 = and i1 %32, false
  %37 = and i1 %30, %33
  %38 = or i1 %34, %35
  %39 = or i1 %36, %37
  %40 = xor i1 %38, %39
  %41 = or i1 %31, %32
  %42 = xor i1 %41, true
  %43 = or i1 false, %33
  %44 = and i1 %42, %43
  %45 = or i1 %40, %44
  %46 = or i1 %29, %30
  %47 = select i1 %45, i32 -190326094, i32 292394060
  store i32 %47, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  ret void, !dbg !32

originalBBalteredBB:                              ; preds = %loopEntry
  %a.addralteredBB = alloca i32*, align 8
  %b.addralteredBB = alloca i32*, align 8
  %tmpalteredBB = alloca i32, align 4
  store i32* %a, i32** %a.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addralteredBB, metadata !33, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addralteredBB, metadata !39, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmpalteredBB, metadata !40, metadata !DIExpression()), !dbg !22
  %48 = load i32*, i32** %a.addralteredBB, align 8, !dbg !23
  %49 = load i32, i32* %48, align 4, !dbg !24
  store i32 %49, i32* %tmpalteredBB, align 4, !dbg !22
  %50 = load i32*, i32** %b.addralteredBB, align 8, !dbg !25
  %51 = load i32, i32* %50, align 4, !dbg !26
  %52 = load i32*, i32** %a.addralteredBB, align 8, !dbg !27
  store i32 %51, i32* %52, align 4, !dbg !28
  %53 = load i32, i32* %tmpalteredBB, align 4, !dbg !29
  %54 = load i32*, i32** %b.addralteredBB, align 8, !dbg !30
  store i32 %53, i32* %54, align 4, !dbg !31
  store i32 1233240277, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @bubble_sort_desc(i32* %arr, i32 %n) #0 !dbg !41 {
entry:
  %cmp8.reg2mem = alloca i1
  %j.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %n.addr.reg2mem = alloca i32*
  %arr.addr.reg2mem = alloca i32**
  %.reg2mem45 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = add i32 %0, 1299207135
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, 1299207135
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem45
  %switchVar = alloca i32
  store i32 -1132397523, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar44 = load i32, i32* %switchVar
  switch i32 %switchVar44, label %switchDefault [
    i32 -1132397523, label %first
    i32 -1058493865, label %originalBB
    i32 1905818276, label %originalBBpart2
    i32 -1973181040, label %for.cond
    i32 132434270, label %for.body
    i32 -116046488, label %for.cond1
    i32 1639044544, label %for.body5
    i32 1845799135, label %originalBB17
    i32 75280114, label %originalBBpart230
    i32 -587800722, label %if.then
    i32 -1157077210, label %if.end
    i32 -554673105, label %originalBB32
    i32 82541723, label %originalBBpart234
    i32 1295299695, label %for.inc
    i32 2138532597, label %for.end
    i32 -986982521, label %originalBB36
    i32 158159065, label %originalBBpart238
    i32 -828582353, label %for.inc14
    i32 -1257594211, label %for.end16
    i32 -380252389, label %originalBB40
    i32 281231265, label %originalBBpart242
    i32 547067672, label %originalBBalteredBB
    i32 700414840, label %originalBB17alteredBB
    i32 -655030503, label %originalBB32alteredBB
    i32 -923851945, label %originalBB36alteredBB
    i32 1757642182, label %originalBB40alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload46 = load volatile i1, i1* %.reg2mem45
  %10 = and i1 %.reload, %.reload46
  %11 = xor i1 %.reload, %.reload46
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload46
  %14 = select i1 %12, i32 -1058493865, i32 547067672
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %arr.addr = alloca i32*, align 8
  store i32** %arr.addr, i32*** %arr.addr.reg2mem
  %n.addr = alloca i32, align 4
  store i32* %n.addr, i32** %n.addr.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %j = alloca i32, align 4
  store i32* %j, i32** %j.reg2mem
  %arr.addr.reload52 = load volatile i32**, i32*** %arr.addr.reg2mem
  store i32* %arr, i32** %arr.addr.reload52, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !44, metadata !DIExpression()), !dbg !45
  %n.addr.reload54 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %n, i32* %n.addr.reload54, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !46, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.declare(metadata i32* %i, metadata !48, metadata !DIExpression()), !dbg !50
  %i.reload58 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload58, align 4, !dbg !50
  %15 = load i32, i32* @x.1
  %16 = load i32, i32* @y.2
  %17 = sub i32 %15, 1729663425
  %18 = sub i32 %17, 1
  %19 = add i32 %18, 1729663425
  %20 = sub i32 %15, 1
  %21 = mul i32 %15, %19
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %16, 10
  %25 = xor i1 %23, true
  %26 = xor i1 %24, true
  %27 = xor i1 true, true
  %28 = and i1 %25, true
  %29 = and i1 %23, %27
  %30 = and i1 %26, true
  %31 = and i1 %24, %27
  %32 = or i1 %28, %29
  %33 = or i1 %30, %31
  %34 = xor i1 %32, %33
  %35 = or i1 %25, %26
  %36 = xor i1 %35, true
  %37 = or i1 true, %27
  %38 = and i1 %36, %37
  %39 = or i1 %34, %38
  %40 = or i1 %23, %24
  %41 = select i1 %39, i32 1905818276, i32 547067672
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1973181040, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload57 = load volatile i32*, i32** %i.reg2mem
  %42 = load i32, i32* %i.reload57, align 4, !dbg !51
  %n.addr.reload53 = load volatile i32*, i32** %n.addr.reg2mem
  %43 = load i32, i32* %n.addr.reload53, align 4, !dbg !53
  %44 = add i32 %43, 969701504
  %45 = sub i32 %44, 1
  %46 = sub i32 %45, 969701504
  %sub = sub nsw i32 %43, 1, !dbg !54
  %cmp = icmp slt i32 %42, %46, !dbg !55
  %47 = select i1 %cmp, i32 132434270, i32 -1257594211
  store i32 %47, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !56, metadata !DIExpression()), !dbg !59
  %j.reload67 = load volatile i32*, i32** %j.reg2mem
  store i32 0, i32* %j.reload67, align 4, !dbg !59
  store i32 -116046488, i32* %switchVar
  br label %loopEnd

for.cond1:                                        ; preds = %loopEntry
  %j.reload66 = load volatile i32*, i32** %j.reg2mem
  %48 = load i32, i32* %j.reload66, align 4, !dbg !60
  %n.addr.reload = load volatile i32*, i32** %n.addr.reg2mem
  %49 = load i32, i32* %n.addr.reload, align 4, !dbg !62
  %i.reload56 = load volatile i32*, i32** %i.reg2mem
  %50 = load i32, i32* %i.reload56, align 4, !dbg !63
  %51 = add i32 %49, 814765993
  %52 = sub i32 %51, %50
  %53 = sub i32 %52, 814765993
  %sub2 = sub nsw i32 %49, %50, !dbg !64
  %54 = add i32 %53, 70749313
  %55 = sub i32 %54, 1
  %56 = sub i32 %55, 70749313
  %sub3 = sub nsw i32 %53, 1, !dbg !65
  %cmp4 = icmp slt i32 %48, %56, !dbg !66
  %57 = select i1 %cmp4, i32 1639044544, i32 2138532597
  store i32 %57, i32* %switchVar
  br label %loopEnd

for.body5:                                        ; preds = %loopEntry
  %58 = load i32, i32* @x.1
  %59 = load i32, i32* @y.2
  %60 = add i32 %58, 307778830
  %61 = sub i32 %60, 1
  %62 = sub i32 %61, 307778830
  %63 = sub i32 %58, 1
  %64 = mul i32 %58, %62
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %59, 10
  %68 = and i1 %66, %67
  %69 = xor i1 %66, %67
  %70 = or i1 %68, %69
  %71 = or i1 %66, %67
  %72 = select i1 %70, i32 1845799135, i32 700414840
  store i32 %72, i32* %switchVar
  br label %loopEnd

originalBB17:                                     ; preds = %loopEntry
  %arr.addr.reload51 = load volatile i32**, i32*** %arr.addr.reg2mem
  %73 = load i32*, i32** %arr.addr.reload51, align 8, !dbg !67
  %j.reload65 = load volatile i32*, i32** %j.reg2mem
  %74 = load i32, i32* %j.reload65, align 4, !dbg !70
  %idxprom = sext i32 %74 to i64, !dbg !67
  %arrayidx = getelementptr inbounds i32, i32* %73, i64 %idxprom, !dbg !67
  %75 = load i32, i32* %arrayidx, align 4, !dbg !67
  %arr.addr.reload50 = load volatile i32**, i32*** %arr.addr.reg2mem
  %76 = load i32*, i32** %arr.addr.reload50, align 8, !dbg !71
  %j.reload64 = load volatile i32*, i32** %j.reg2mem
  %77 = load i32, i32* %j.reload64, align 4, !dbg !72
  %78 = sub i32 0, %77
  %79 = sub i32 0, 1
  %80 = add i32 %78, %79
  %81 = sub i32 0, %80
  %add = add nsw i32 %77, 1, !dbg !73
  %idxprom6 = sext i32 %81 to i64, !dbg !71
  %arrayidx7 = getelementptr inbounds i32, i32* %76, i64 %idxprom6, !dbg !71
  %82 = load i32, i32* %arrayidx7, align 4, !dbg !71
  %cmp8 = icmp slt i32 %75, %82, !dbg !74
  store i1 %cmp8, i1* %cmp8.reg2mem
  %83 = load i32, i32* @x.1
  %84 = load i32, i32* @y.2
  %85 = sub i32 0, 1
  %86 = add i32 %83, %85
  %87 = sub i32 %83, 1
  %88 = mul i32 %83, %86
  %89 = urem i32 %88, 2
  %90 = icmp eq i32 %89, 0
  %91 = icmp slt i32 %84, 10
  %92 = xor i1 %90, true
  %93 = xor i1 %91, true
  %94 = xor i1 false, true
  %95 = and i1 %92, false
  %96 = and i1 %90, %94
  %97 = and i1 %93, false
  %98 = and i1 %91, %94
  %99 = or i1 %95, %96
  %100 = or i1 %97, %98
  %101 = xor i1 %99, %100
  %102 = or i1 %92, %93
  %103 = xor i1 %102, true
  %104 = or i1 false, %94
  %105 = and i1 %103, %104
  %106 = or i1 %101, %105
  %107 = or i1 %90, %91
  %108 = select i1 %106, i32 75280114, i32 700414840
  store i32 %108, i32* %switchVar
  br label %loopEnd

originalBBpart230:                                ; preds = %loopEntry
  %cmp8.reload = load volatile i1, i1* %cmp8.reg2mem
  %109 = select i1 %cmp8.reload, i32 -587800722, i32 -1157077210
  store i32 %109, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %arr.addr.reload49 = load volatile i32**, i32*** %arr.addr.reg2mem
  %110 = load i32*, i32** %arr.addr.reload49, align 8, !dbg !75
  %j.reload63 = load volatile i32*, i32** %j.reg2mem
  %111 = load i32, i32* %j.reload63, align 4, !dbg !77
  %idxprom9 = sext i32 %111 to i64, !dbg !75
  %arrayidx10 = getelementptr inbounds i32, i32* %110, i64 %idxprom9, !dbg !75
  %arr.addr.reload48 = load volatile i32**, i32*** %arr.addr.reg2mem
  %112 = load i32*, i32** %arr.addr.reload48, align 8, !dbg !78
  %j.reload62 = load volatile i32*, i32** %j.reg2mem
  %113 = load i32, i32* %j.reload62, align 4, !dbg !79
  %114 = sub i32 %113, 1067991793
  %115 = add i32 %114, 1
  %116 = add i32 %115, 1067991793
  %add11 = add nsw i32 %113, 1, !dbg !80
  %idxprom12 = sext i32 %116 to i64, !dbg !78
  %arrayidx13 = getelementptr inbounds i32, i32* %112, i64 %idxprom12, !dbg !78
  call void @swap(i32* %arrayidx10, i32* %arrayidx13), !dbg !81
  store i32 -1157077210, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %117 = load i32, i32* @x.1
  %118 = load i32, i32* @y.2
  %119 = sub i32 0, 1
  %120 = add i32 %117, %119
  %121 = sub i32 %117, 1
  %122 = mul i32 %117, %120
  %123 = urem i32 %122, 2
  %124 = icmp eq i32 %123, 0
  %125 = icmp slt i32 %118, 10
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
  %142 = select i1 %140, i32 -554673105, i32 -655030503
  store i32 %142, i32* %switchVar
  br label %loopEnd

originalBB32:                                     ; preds = %loopEntry
  %143 = load i32, i32* @x.1
  %144 = load i32, i32* @y.2
  %145 = add i32 %143, 1278227472
  %146 = sub i32 %145, 1
  %147 = sub i32 %146, 1278227472
  %148 = sub i32 %143, 1
  %149 = mul i32 %143, %147
  %150 = urem i32 %149, 2
  %151 = icmp eq i32 %150, 0
  %152 = icmp slt i32 %144, 10
  %153 = xor i1 %151, true
  %154 = xor i1 %152, true
  %155 = xor i1 false, true
  %156 = and i1 %153, false
  %157 = and i1 %151, %155
  %158 = and i1 %154, false
  %159 = and i1 %152, %155
  %160 = or i1 %156, %157
  %161 = or i1 %158, %159
  %162 = xor i1 %160, %161
  %163 = or i1 %153, %154
  %164 = xor i1 %163, true
  %165 = or i1 false, %155
  %166 = and i1 %164, %165
  %167 = or i1 %162, %166
  %168 = or i1 %151, %152
  %169 = select i1 %167, i32 82541723, i32 -655030503
  store i32 %169, i32* %switchVar
  br label %loopEnd

originalBBpart234:                                ; preds = %loopEntry
  store i32 1295299695, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %j.reload61 = load volatile i32*, i32** %j.reg2mem
  %170 = load i32, i32* %j.reload61, align 4, !dbg !82
  %171 = sub i32 %170, 336814527
  %172 = add i32 %171, 1
  %173 = add i32 %172, 336814527
  %inc = add nsw i32 %170, 1, !dbg !82
  %j.reload60 = load volatile i32*, i32** %j.reg2mem
  store i32 %173, i32* %j.reload60, align 4, !dbg !82
  store i32 -116046488, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %174 = load i32, i32* @x.1
  %175 = load i32, i32* @y.2
  %176 = sub i32 0, 1
  %177 = add i32 %174, %176
  %178 = sub i32 %174, 1
  %179 = mul i32 %174, %177
  %180 = urem i32 %179, 2
  %181 = icmp eq i32 %180, 0
  %182 = icmp slt i32 %175, 10
  %183 = and i1 %181, %182
  %184 = xor i1 %181, %182
  %185 = or i1 %183, %184
  %186 = or i1 %181, %182
  %187 = select i1 %185, i32 -986982521, i32 -923851945
  store i32 %187, i32* %switchVar
  br label %loopEnd

originalBB36:                                     ; preds = %loopEntry
  %188 = load i32, i32* @x.1
  %189 = load i32, i32* @y.2
  %190 = sub i32 0, 1
  %191 = add i32 %188, %190
  %192 = sub i32 %188, 1
  %193 = mul i32 %188, %191
  %194 = urem i32 %193, 2
  %195 = icmp eq i32 %194, 0
  %196 = icmp slt i32 %189, 10
  %197 = xor i1 %195, true
  %198 = xor i1 %196, true
  %199 = xor i1 false, true
  %200 = and i1 %197, false
  %201 = and i1 %195, %199
  %202 = and i1 %198, false
  %203 = and i1 %196, %199
  %204 = or i1 %200, %201
  %205 = or i1 %202, %203
  %206 = xor i1 %204, %205
  %207 = or i1 %197, %198
  %208 = xor i1 %207, true
  %209 = or i1 false, %199
  %210 = and i1 %208, %209
  %211 = or i1 %206, %210
  %212 = or i1 %195, %196
  %213 = select i1 %211, i32 158159065, i32 -923851945
  store i32 %213, i32* %switchVar
  br label %loopEnd

originalBBpart238:                                ; preds = %loopEntry
  store i32 -828582353, i32* %switchVar
  br label %loopEnd

for.inc14:                                        ; preds = %loopEntry
  %i.reload55 = load volatile i32*, i32** %i.reg2mem
  %214 = load i32, i32* %i.reload55, align 4, !dbg !83
  %215 = sub i32 0, 1
  %216 = sub i32 %214, %215
  %inc15 = add nsw i32 %214, 1, !dbg !83
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %216, i32* %i.reload, align 4, !dbg !83
  store i32 -1973181040, i32* %switchVar
  br label %loopEnd

for.end16:                                        ; preds = %loopEntry
  %217 = load i32, i32* @x.1
  %218 = load i32, i32* @y.2
  %219 = add i32 %217, 626111510
  %220 = sub i32 %219, 1
  %221 = sub i32 %220, 626111510
  %222 = sub i32 %217, 1
  %223 = mul i32 %217, %221
  %224 = urem i32 %223, 2
  %225 = icmp eq i32 %224, 0
  %226 = icmp slt i32 %218, 10
  %227 = xor i1 %225, true
  %228 = xor i1 %226, true
  %229 = xor i1 true, true
  %230 = and i1 %227, true
  %231 = and i1 %225, %229
  %232 = and i1 %228, true
  %233 = and i1 %226, %229
  %234 = or i1 %230, %231
  %235 = or i1 %232, %233
  %236 = xor i1 %234, %235
  %237 = or i1 %227, %228
  %238 = xor i1 %237, true
  %239 = or i1 true, %229
  %240 = and i1 %238, %239
  %241 = or i1 %236, %240
  %242 = or i1 %225, %226
  %243 = select i1 %241, i32 -380252389, i32 1757642182
  store i32 %243, i32* %switchVar
  br label %loopEnd

originalBB40:                                     ; preds = %loopEntry
  %244 = load i32, i32* @x.1
  %245 = load i32, i32* @y.2
  %246 = add i32 %244, -1578853282
  %247 = sub i32 %246, 1
  %248 = sub i32 %247, -1578853282
  %249 = sub i32 %244, 1
  %250 = mul i32 %244, %248
  %251 = urem i32 %250, 2
  %252 = icmp eq i32 %251, 0
  %253 = icmp slt i32 %245, 10
  %254 = xor i1 %252, true
  %255 = xor i1 %253, true
  %256 = xor i1 true, true
  %257 = and i1 %254, true
  %258 = and i1 %252, %256
  %259 = and i1 %255, true
  %260 = and i1 %253, %256
  %261 = or i1 %257, %258
  %262 = or i1 %259, %260
  %263 = xor i1 %261, %262
  %264 = or i1 %254, %255
  %265 = xor i1 %264, true
  %266 = or i1 true, %256
  %267 = and i1 %265, %266
  %268 = or i1 %263, %267
  %269 = or i1 %252, %253
  %270 = select i1 %268, i32 281231265, i32 1757642182
  store i32 %270, i32* %switchVar
  br label %loopEnd

originalBBpart242:                                ; preds = %loopEntry
  ret void, !dbg !84

originalBBalteredBB:                              ; preds = %loopEntry
  %arr.addralteredBB = alloca i32*, align 8
  %n.addralteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %jalteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !85, metadata !DIExpression()), !dbg !45
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !91, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.declare(metadata i32* %ialteredBB, metadata !92, metadata !DIExpression()), !dbg !50
  store i32 0, i32* %ialteredBB, align 4, !dbg !50
  store i32 -1058493865, i32* %switchVar
  br label %loopEnd

originalBB17alteredBB:                            ; preds = %loopEntry
  %arr.addr.reload47 = load volatile i32**, i32*** %arr.addr.reg2mem
  %271 = load i32*, i32** %arr.addr.reload47, align 8, !dbg !67
  %j.reload59 = load volatile i32*, i32** %j.reg2mem
  %272 = load i32, i32* %j.reload59, align 4, !dbg !70
  %idxpromalteredBB = sext i32 %272 to i64, !dbg !67
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %271, i64 %idxpromalteredBB, !dbg !67
  %273 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !67
  %arr.addr.reload = load volatile i32**, i32*** %arr.addr.reg2mem
  %274 = load i32*, i32** %arr.addr.reload, align 8, !dbg !71
  %j.reload = load volatile i32*, i32** %j.reg2mem
  %275 = load i32, i32* %j.reload, align 4, !dbg !72
  %276 = sub i32 0, -1949036094
  %277 = sub i32 %276, %275
  %278 = add i32 %277, -1949036094
  %_ = sub i32 0, %275
  %279 = sub i32 %278, 803721930
  %280 = add i32 %279, 1
  %281 = add i32 %280, 803721930
  %gen = add i32 %278, 1
  %282 = sub i32 0, 202835320
  %283 = sub i32 %282, %275
  %284 = add i32 %283, 202835320
  %_18 = sub i32 0, %275
  %285 = add i32 %284, -1279216419
  %286 = add i32 %285, 1
  %287 = sub i32 %286, -1279216419
  %gen19 = add i32 %284, 1
  %288 = add i32 %275, 1037632543
  %289 = sub i32 %288, 1
  %290 = sub i32 %289, 1037632543
  %_20 = sub i32 %275, 1
  %gen21 = mul i32 %290, 1
  %291 = sub i32 0, -1689593372
  %292 = sub i32 %291, %275
  %293 = add i32 %292, -1689593372
  %_22 = sub i32 0, %275
  %294 = sub i32 %293, -681103488
  %295 = add i32 %294, 1
  %296 = add i32 %295, -681103488
  %gen23 = add i32 %293, 1
  %297 = sub i32 0, 1
  %298 = add i32 %275, %297
  %_24 = sub i32 %275, 1
  %gen25 = mul i32 %298, 1
  %_26 = shl i32 %275, 1
  %299 = sub i32 0, %275
  %300 = add i32 0, %299
  %_27 = sub i32 0, %275
  %301 = sub i32 0, 1
  %302 = sub i32 %300, %301
  %gen28 = add i32 %300, 1
  %303 = sub i32 0, 1
  %304 = sub i32 %275, %303
  %addalteredBB = add nsw i32 %275, 1, !dbg !73
  %idxprom6alteredBB = sext i32 %304 to i64, !dbg !71
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %274, i64 %idxprom6alteredBB, !dbg !71
  %305 = load i32, i32* %arrayidx7alteredBB, align 4, !dbg !71
  %cmp8alteredBB = icmp slt i32 %273, %305, !dbg !74
  store i32 1845799135, i32* %switchVar
  br label %loopEnd

originalBB32alteredBB:                            ; preds = %loopEntry
  store i32 -554673105, i32* %switchVar
  br label %loopEnd

originalBB36alteredBB:                            ; preds = %loopEntry
  store i32 -986982521, i32* %switchVar
  br label %loopEnd

originalBB40alteredBB:                            ; preds = %loopEntry
  store i32 -380252389, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB40alteredBB, %originalBB36alteredBB, %originalBB32alteredBB, %originalBB17alteredBB, %originalBBalteredBB, %originalBB40, %for.end16, %for.inc14, %originalBBpart238, %originalBB36, %for.end, %for.inc, %originalBBpart234, %originalBB32, %if.end, %if.then, %originalBBpart230, %originalBB17, %for.body5, %for.cond1, %for.body, %for.cond, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !94 {
entry:
  %.reg2mem32 = alloca i32
  %tobool.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %k = alloca i32, align 4
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %kth = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !100, metadata !DIExpression()), !dbg !101
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !102, metadata !DIExpression()), !dbg !103
  %0 = load i32, i32* %argc.addr, align 4, !dbg !104
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1867625635, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar31 = load i32, i32* %switchVar
  switch i32 %switchVar31, label %switchDefault [
    i32 -1867625635, label %first
    i32 1829728981, label %if.then
    i32 1389782766, label %if.end
    i32 -380087463, label %lor.lhs.false
    i32 1995889641, label %if.then3
    i32 -730294979, label %if.end4
    i32 -1313808013, label %originalBB
    i32 -925157364, label %originalBBpart2
    i32 151686322, label %if.then6
    i32 1368416090, label %originalBB23
    i32 -987177297, label %originalBBpart225
    i32 -161796112, label %if.end7
    i32 1113686787, label %for.cond
    i32 1839463732, label %for.body
    i32 1745972996, label %for.inc
    i32 2145764924, label %for.end
    i32 487003645, label %return
    i32 -408882742, label %originalBB27
    i32 1717956512, label %originalBBpart229
    i32 -1832015450, label %originalBBalteredBB
    i32 131190963, label %originalBB23alteredBB
    i32 1262552281, label %originalBB27alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 2, !dbg !106
  %1 = select i1 %cmp, i32 1829728981, i32 1389782766
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !107
  store i32 487003645, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %k, metadata !109, metadata !DIExpression()), !dbg !110
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !111
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !111
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !111
  %call = call i32 @atoi(i8* %3), !dbg !112
  store i32 %call, i32* %k, align 4, !dbg !110
  call void @llvm.dbg.declare(metadata i32* %n, metadata !113, metadata !DIExpression()), !dbg !114
  %4 = load i32, i32* %argc.addr, align 4, !dbg !115
  %5 = sub i32 0, 2
  %6 = add i32 %4, %5
  %sub = sub nsw i32 %4, 2, !dbg !116
  store i32 %6, i32* %n, align 4, !dbg !114
  %7 = load i32, i32* %k, align 4, !dbg !117
  %cmp1 = icmp slt i32 %7, 1, !dbg !119
  %8 = select i1 %cmp1, i32 1995889641, i32 -380087463
  store i32 %8, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %9 = load i32, i32* %k, align 4, !dbg !120
  %10 = load i32, i32* %n, align 4, !dbg !121
  %cmp2 = icmp sgt i32 %9, %10, !dbg !122
  %11 = select i1 %cmp2, i32 1995889641, i32 -730294979
  store i32 %11, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !123
  store i32 487003645, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !125, metadata !DIExpression()), !dbg !126
  %12 = load i32, i32* @x.3
  %13 = load i32, i32* @y.4
  %14 = sub i32 0, 1
  %15 = add i32 %12, %14
  %16 = sub i32 %12, 1
  %17 = mul i32 %12, %15
  %18 = urem i32 %17, 2
  %19 = icmp eq i32 %18, 0
  %20 = icmp slt i32 %13, 10
  %21 = xor i1 %19, true
  %22 = xor i1 %20, true
  %23 = xor i1 true, true
  %24 = and i1 %21, true
  %25 = and i1 %19, %23
  %26 = and i1 %22, true
  %27 = and i1 %20, %23
  %28 = or i1 %24, %25
  %29 = or i1 %26, %27
  %30 = xor i1 %28, %29
  %31 = or i1 %21, %22
  %32 = xor i1 %31, true
  %33 = or i1 true, %23
  %34 = and i1 %32, %33
  %35 = or i1 %30, %34
  %36 = or i1 %19, %20
  %37 = select i1 %35, i32 -1313808013, i32 -1832015450
  store i32 %37, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %38 = load i32, i32* %n, align 4, !dbg !127
  %conv = sext i32 %38 to i64, !dbg !127
  %mul = mul i64 %conv, 4, !dbg !128
  %call5 = call i8* @malloc(i64 %mul), !dbg !129
  %39 = bitcast i8* %call5 to i32*, !dbg !130
  store i32* %39, i32** %arr, align 8, !dbg !126
  %40 = load i32*, i32** %arr, align 8, !dbg !131
  %tobool = icmp ne i32* %40, null, !dbg !131
  store i1 %tobool, i1* %tobool.reg2mem
  %41 = load i32, i32* @x.3
  %42 = load i32, i32* @y.4
  %43 = add i32 %41, -477432202
  %44 = sub i32 %43, 1
  %45 = sub i32 %44, -477432202
  %46 = sub i32 %41, 1
  %47 = mul i32 %41, %45
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %42, 10
  %51 = xor i1 %49, true
  %52 = xor i1 %50, true
  %53 = xor i1 true, true
  %54 = and i1 %51, true
  %55 = and i1 %49, %53
  %56 = and i1 %52, true
  %57 = and i1 %50, %53
  %58 = or i1 %54, %55
  %59 = or i1 %56, %57
  %60 = xor i1 %58, %59
  %61 = or i1 %51, %52
  %62 = xor i1 %61, true
  %63 = or i1 true, %53
  %64 = and i1 %62, %63
  %65 = or i1 %60, %64
  %66 = or i1 %49, %50
  %67 = select i1 %65, i32 -925157364, i32 -1832015450
  store i32 %67, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %68 = select i1 %tobool.reload, i32 -161796112, i32 151686322
  store i32 %68, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  %69 = load i32, i32* @x.3
  %70 = load i32, i32* @y.4
  %71 = sub i32 %69, 450387027
  %72 = sub i32 %71, 1
  %73 = add i32 %72, 450387027
  %74 = sub i32 %69, 1
  %75 = mul i32 %69, %73
  %76 = urem i32 %75, 2
  %77 = icmp eq i32 %76, 0
  %78 = icmp slt i32 %70, 10
  %79 = xor i1 %77, true
  %80 = xor i1 %78, true
  %81 = xor i1 false, true
  %82 = and i1 %79, false
  %83 = and i1 %77, %81
  %84 = and i1 %80, false
  %85 = and i1 %78, %81
  %86 = or i1 %82, %83
  %87 = or i1 %84, %85
  %88 = xor i1 %86, %87
  %89 = or i1 %79, %80
  %90 = xor i1 %89, true
  %91 = or i1 false, %81
  %92 = and i1 %90, %91
  %93 = or i1 %88, %92
  %94 = or i1 %77, %78
  %95 = select i1 %93, i32 1368416090, i32 131190963
  store i32 %95, i32* %switchVar
  br label %loopEnd

originalBB23:                                     ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !133
  %96 = load i32, i32* @x.3
  %97 = load i32, i32* @y.4
  %98 = sub i32 0, 1
  %99 = add i32 %96, %98
  %100 = sub i32 %96, 1
  %101 = mul i32 %96, %99
  %102 = urem i32 %101, 2
  %103 = icmp eq i32 %102, 0
  %104 = icmp slt i32 %97, 10
  %105 = and i1 %103, %104
  %106 = xor i1 %103, %104
  %107 = or i1 %105, %106
  %108 = or i1 %103, %104
  %109 = select i1 %107, i32 -987177297, i32 131190963
  store i32 %109, i32* %switchVar
  br label %loopEnd

originalBBpart225:                                ; preds = %loopEntry
  store i32 487003645, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !135, metadata !DIExpression()), !dbg !137
  store i32 0, i32* %i, align 4, !dbg !137
  store i32 1113686787, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %110 = load i32, i32* %i, align 4, !dbg !138
  %111 = load i32, i32* %n, align 4, !dbg !140
  %cmp8 = icmp slt i32 %110, %111, !dbg !141
  %112 = select i1 %cmp8, i32 1839463732, i32 2145764924
  store i32 %112, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %113 = load i8**, i8*** %argv.addr, align 8, !dbg !142
  %114 = load i32, i32* %i, align 4, !dbg !144
  %115 = sub i32 %114, -1438714457
  %116 = add i32 %115, 2
  %117 = add i32 %116, -1438714457
  %add = add nsw i32 %114, 2, !dbg !145
  %idxprom = sext i32 %117 to i64, !dbg !142
  %arrayidx10 = getelementptr inbounds i8*, i8** %113, i64 %idxprom, !dbg !142
  %118 = load i8*, i8** %arrayidx10, align 8, !dbg !142
  %call11 = call i32 @atoi(i8* %118), !dbg !146
  %119 = load i32*, i32** %arr, align 8, !dbg !147
  %120 = load i32, i32* %i, align 4, !dbg !148
  %idxprom12 = sext i32 %120 to i64, !dbg !147
  %arrayidx13 = getelementptr inbounds i32, i32* %119, i64 %idxprom12, !dbg !147
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !149
  store i32 1745972996, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %121 = load i32, i32* %i, align 4, !dbg !150
  %122 = sub i32 0, 1
  %123 = sub i32 %121, %122
  %inc = add nsw i32 %121, 1, !dbg !150
  store i32 %123, i32* %i, align 4, !dbg !150
  store i32 1113686787, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %124 = load i32*, i32** %arr, align 8, !dbg !151
  %125 = load i32, i32* %n, align 4, !dbg !152
  call void @bubble_sort_desc(i32* %124, i32 %125), !dbg !153
  call void @llvm.dbg.declare(metadata i32* %kth, metadata !154, metadata !DIExpression()), !dbg !155
  %126 = load i32*, i32** %arr, align 8, !dbg !156
  %127 = load i32, i32* %k, align 4, !dbg !157
  %128 = sub i32 %127, 2003443273
  %129 = sub i32 %128, 1
  %130 = add i32 %129, 2003443273
  %sub14 = sub nsw i32 %127, 1, !dbg !158
  %idxprom15 = sext i32 %130 to i64, !dbg !156
  %arrayidx16 = getelementptr inbounds i32, i32* %126, i64 %idxprom15, !dbg !156
  %131 = load i32, i32* %arrayidx16, align 4, !dbg !156
  store i32 %131, i32* %kth, align 4, !dbg !155
  %132 = load i32, i32* %kth, align 4, !dbg !159
  store i32 %132, i32* @result, align 4, !dbg !160
  %133 = load i32*, i32** %arr, align 8, !dbg !161
  %134 = bitcast i32* %133 to i8*, !dbg !161
  call void @free(i8* %134), !dbg !162
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !163
  store i32 0, i32* %retval, align 4, !dbg !164
  store i32 487003645, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %135 = load i32, i32* @x.3
  %136 = load i32, i32* @y.4
  %137 = sub i32 0, 1
  %138 = add i32 %135, %137
  %139 = sub i32 %135, 1
  %140 = mul i32 %135, %138
  %141 = urem i32 %140, 2
  %142 = icmp eq i32 %141, 0
  %143 = icmp slt i32 %136, 10
  %144 = and i1 %142, %143
  %145 = xor i1 %142, %143
  %146 = or i1 %144, %145
  %147 = or i1 %142, %143
  %148 = select i1 %146, i32 -408882742, i32 1262552281
  store i32 %148, i32* %switchVar
  br label %loopEnd

originalBB27:                                     ; preds = %loopEntry
  %149 = load i32, i32* %retval, align 4, !dbg !165
  store i32 %149, i32* %.reg2mem32
  %150 = load i32, i32* @x.3
  %151 = load i32, i32* @y.4
  %152 = sub i32 %150, -631422488
  %153 = sub i32 %152, 1
  %154 = add i32 %153, -631422488
  %155 = sub i32 %150, 1
  %156 = mul i32 %150, %154
  %157 = urem i32 %156, 2
  %158 = icmp eq i32 %157, 0
  %159 = icmp slt i32 %151, 10
  %160 = and i1 %158, %159
  %161 = xor i1 %158, %159
  %162 = or i1 %160, %161
  %163 = or i1 %158, %159
  %164 = select i1 %162, i32 1717956512, i32 1262552281
  store i32 %164, i32* %switchVar
  br label %loopEnd

originalBBpart229:                                ; preds = %loopEntry
  %.reload33 = load volatile i32, i32* %.reg2mem32
  ret i32 %.reload33, !dbg !165

originalBBalteredBB:                              ; preds = %loopEntry
  %165 = load i32, i32* %n, align 4, !dbg !127
  %convalteredBB = sext i32 %165 to i64, !dbg !127
  %166 = sub i64 0, -6736215159658167106
  %167 = sub i64 %166, %convalteredBB
  %168 = add i64 %167, -6736215159658167106
  %_ = sub i64 0, %convalteredBB
  %169 = sub i64 0, %168
  %170 = sub i64 0, 4
  %171 = add i64 %169, %170
  %172 = sub i64 0, %171
  %gen = add i64 %168, 4
  %_18 = shl i64 %convalteredBB, 4
  %173 = sub i64 %convalteredBB, -3360821062382823128
  %174 = sub i64 %173, 4
  %175 = add i64 %174, -3360821062382823128
  %_19 = sub i64 %convalteredBB, 4
  %gen20 = mul i64 %175, 4
  %176 = sub i64 %convalteredBB, 7051317150250907134
  %177 = sub i64 %176, 4
  %178 = add i64 %177, 7051317150250907134
  %_21 = sub i64 %convalteredBB, 4
  %gen22 = mul i64 %178, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !128
  %call5alteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !129
  %179 = bitcast i8* %call5alteredBB to i32*, !dbg !130
  store i32* %179, i32** %arr, align 8, !dbg !126
  %180 = load i32*, i32** %arr, align 8, !dbg !131
  %toboolalteredBB = icmp ne i32* %180, null, !dbg !131
  store i32 -1313808013, i32* %switchVar
  br label %loopEnd

originalBB23alteredBB:                            ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !133
  store i32 1368416090, i32* %switchVar
  br label %loopEnd

originalBB27alteredBB:                            ; preds = %loopEntry
  %181 = load i32, i32* %retval, align 4, !dbg !165
  store i32 -408882742, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB27alteredBB, %originalBB23alteredBB, %originalBBalteredBB, %originalBB27, %return, %for.end, %for.inc, %for.body, %for.cond, %if.end7, %originalBBpart225, %originalBB23, %if.then6, %originalBBpart2, %originalBB, %if.end4, %if.then3, %lor.lhs.false, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i8* @malloc(i64) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_largest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/kth_largest.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !6, !6}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 24, type: !6)
!18 = !DILocation(line: 24, column: 16, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 24, type: !6)
!20 = !DILocation(line: 24, column: 24, scope: !14)
!21 = !DILocalVariable(name: "tmp", scope: !14, file: !9, line: 25, type: !7)
!22 = !DILocation(line: 25, column: 9, scope: !14)
!23 = !DILocation(line: 25, column: 16, scope: !14)
!24 = !DILocation(line: 25, column: 15, scope: !14)
!25 = !DILocation(line: 26, column: 11, scope: !14)
!26 = !DILocation(line: 26, column: 10, scope: !14)
!27 = !DILocation(line: 26, column: 6, scope: !14)
!28 = !DILocation(line: 26, column: 8, scope: !14)
!29 = !DILocation(line: 27, column: 10, scope: !14)
!30 = !DILocation(line: 27, column: 6, scope: !14)
!31 = !DILocation(line: 27, column: 8, scope: !14)
!32 = !DILocation(line: 28, column: 1, scope: !14)
!33 = !DILocalVariable(name: "a", arg: 1, scope: !34, file: !9, line: 24, type: !6)
!34 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !35, retainedNodes: !4)
!35 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !36, splitDebugInlining: false, nameTableKind: None)
!36 = !{!37}
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "result", scope: !35, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!39 = !DILocalVariable(name: "b", arg: 2, scope: !34, file: !9, line: 24, type: !6)
!40 = !DILocalVariable(name: "tmp", scope: !34, file: !9, line: 25, type: !7)
!41 = distinct !DISubprogram(name: "bubble_sort_desc", scope: !9, file: !9, line: 30, type: !42, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!42 = !DISubroutineType(types: !43)
!43 = !{null, !6, !7}
!44 = !DILocalVariable(name: "arr", arg: 1, scope: !41, file: !9, line: 30, type: !6)
!45 = !DILocation(line: 30, column: 27, scope: !41)
!46 = !DILocalVariable(name: "n", arg: 2, scope: !41, file: !9, line: 30, type: !7)
!47 = !DILocation(line: 30, column: 38, scope: !41)
!48 = !DILocalVariable(name: "i", scope: !49, file: !9, line: 31, type: !7)
!49 = distinct !DILexicalBlock(scope: !41, file: !9, line: 31, column: 5)
!50 = !DILocation(line: 31, column: 14, scope: !49)
!51 = !DILocation(line: 31, column: 21, scope: !52)
!52 = distinct !DILexicalBlock(scope: !49, file: !9, line: 31, column: 5)
!53 = !DILocation(line: 31, column: 25, scope: !52)
!54 = !DILocation(line: 31, column: 27, scope: !52)
!55 = !DILocation(line: 31, column: 23, scope: !52)
!56 = !DILocalVariable(name: "j", scope: !57, file: !9, line: 32, type: !7)
!57 = distinct !DILexicalBlock(scope: !58, file: !9, line: 32, column: 9)
!58 = distinct !DILexicalBlock(scope: !52, file: !9, line: 31, column: 37)
!59 = !DILocation(line: 32, column: 18, scope: !57)
!60 = !DILocation(line: 32, column: 25, scope: !61)
!61 = distinct !DILexicalBlock(scope: !57, file: !9, line: 32, column: 9)
!62 = !DILocation(line: 32, column: 29, scope: !61)
!63 = !DILocation(line: 32, column: 33, scope: !61)
!64 = !DILocation(line: 32, column: 31, scope: !61)
!65 = !DILocation(line: 32, column: 35, scope: !61)
!66 = !DILocation(line: 32, column: 27, scope: !61)
!67 = !DILocation(line: 33, column: 17, scope: !68)
!68 = distinct !DILexicalBlock(scope: !69, file: !9, line: 33, column: 17)
!69 = distinct !DILexicalBlock(scope: !61, file: !9, line: 32, column: 45)
!70 = !DILocation(line: 33, column: 21, scope: !68)
!71 = !DILocation(line: 33, column: 26, scope: !68)
!72 = !DILocation(line: 33, column: 30, scope: !68)
!73 = !DILocation(line: 33, column: 32, scope: !68)
!74 = !DILocation(line: 33, column: 24, scope: !68)
!75 = !DILocation(line: 34, column: 23, scope: !76)
!76 = distinct !DILexicalBlock(scope: !68, file: !9, line: 33, column: 38)
!77 = !DILocation(line: 34, column: 27, scope: !76)
!78 = !DILocation(line: 34, column: 32, scope: !76)
!79 = !DILocation(line: 34, column: 36, scope: !76)
!80 = !DILocation(line: 34, column: 38, scope: !76)
!81 = !DILocation(line: 34, column: 17, scope: !76)
!82 = !DILocation(line: 32, column: 40, scope: !61)
!83 = !DILocation(line: 31, column: 32, scope: !52)
!84 = !DILocation(line: 38, column: 1, scope: !41)
!85 = !DILocalVariable(name: "arr", arg: 1, scope: !86, file: !9, line: 30, type: !6)
!86 = distinct !DISubprogram(name: "bubble_sort_desc", scope: !9, file: !9, line: 30, type: !42, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !87, retainedNodes: !4)
!87 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !88, splitDebugInlining: false, nameTableKind: None)
!88 = !{!89}
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(name: "result", scope: !87, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!91 = !DILocalVariable(name: "n", arg: 2, scope: !86, file: !9, line: 30, type: !7)
!92 = !DILocalVariable(name: "i", scope: !93, file: !9, line: 31, type: !7)
!93 = distinct !DILexicalBlock(scope: !86, file: !9, line: 31, column: 5)
!94 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 40, type: !95, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!95 = !DISubroutineType(types: !96)
!96 = !{!7, !7, !97}
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 64)
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 64)
!99 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!100 = !DILocalVariable(name: "argc", arg: 1, scope: !94, file: !9, line: 40, type: !7)
!101 = !DILocation(line: 40, column: 14, scope: !94)
!102 = !DILocalVariable(name: "argv", arg: 2, scope: !94, file: !9, line: 40, type: !97)
!103 = !DILocation(line: 40, column: 26, scope: !94)
!104 = !DILocation(line: 41, column: 9, scope: !105)
!105 = distinct !DILexicalBlock(scope: !94, file: !9, line: 41, column: 9)
!106 = !DILocation(line: 41, column: 14, scope: !105)
!107 = !DILocation(line: 42, column: 9, scope: !108)
!108 = distinct !DILexicalBlock(scope: !105, file: !9, line: 41, column: 20)
!109 = !DILocalVariable(name: "k", scope: !94, file: !9, line: 45, type: !7)
!110 = !DILocation(line: 45, column: 9, scope: !94)
!111 = !DILocation(line: 45, column: 18, scope: !94)
!112 = !DILocation(line: 45, column: 13, scope: !94)
!113 = !DILocalVariable(name: "n", scope: !94, file: !9, line: 46, type: !7)
!114 = !DILocation(line: 46, column: 9, scope: !94)
!115 = !DILocation(line: 46, column: 13, scope: !94)
!116 = !DILocation(line: 46, column: 18, scope: !94)
!117 = !DILocation(line: 48, column: 9, scope: !118)
!118 = distinct !DILexicalBlock(scope: !94, file: !9, line: 48, column: 9)
!119 = !DILocation(line: 48, column: 11, scope: !118)
!120 = !DILocation(line: 48, column: 18, scope: !118)
!121 = !DILocation(line: 48, column: 22, scope: !118)
!122 = !DILocation(line: 48, column: 20, scope: !118)
!123 = !DILocation(line: 49, column: 9, scope: !124)
!124 = distinct !DILexicalBlock(scope: !118, file: !9, line: 48, column: 25)
!125 = !DILocalVariable(name: "arr", scope: !94, file: !9, line: 52, type: !6)
!126 = !DILocation(line: 52, column: 10, scope: !94)
!127 = !DILocation(line: 52, column: 30, scope: !94)
!128 = !DILocation(line: 52, column: 32, scope: !94)
!129 = !DILocation(line: 52, column: 23, scope: !94)
!130 = !DILocation(line: 52, column: 16, scope: !94)
!131 = !DILocation(line: 53, column: 10, scope: !132)
!132 = distinct !DILexicalBlock(scope: !94, file: !9, line: 53, column: 9)
!133 = !DILocation(line: 54, column: 9, scope: !134)
!134 = distinct !DILexicalBlock(scope: !132, file: !9, line: 53, column: 15)
!135 = !DILocalVariable(name: "i", scope: !136, file: !9, line: 57, type: !7)
!136 = distinct !DILexicalBlock(scope: !94, file: !9, line: 57, column: 5)
!137 = !DILocation(line: 57, column: 14, scope: !136)
!138 = !DILocation(line: 57, column: 21, scope: !139)
!139 = distinct !DILexicalBlock(scope: !136, file: !9, line: 57, column: 5)
!140 = !DILocation(line: 57, column: 25, scope: !139)
!141 = !DILocation(line: 57, column: 23, scope: !139)
!142 = !DILocation(line: 58, column: 23, scope: !143)
!143 = distinct !DILexicalBlock(scope: !139, file: !9, line: 57, column: 33)
!144 = !DILocation(line: 58, column: 28, scope: !143)
!145 = !DILocation(line: 58, column: 30, scope: !143)
!146 = !DILocation(line: 58, column: 18, scope: !143)
!147 = !DILocation(line: 58, column: 9, scope: !143)
!148 = !DILocation(line: 58, column: 13, scope: !143)
!149 = !DILocation(line: 58, column: 16, scope: !143)
!150 = !DILocation(line: 57, column: 28, scope: !139)
!151 = !DILocation(line: 61, column: 22, scope: !94)
!152 = !DILocation(line: 61, column: 27, scope: !94)
!153 = !DILocation(line: 61, column: 5, scope: !94)
!154 = !DILocalVariable(name: "kth", scope: !94, file: !9, line: 63, type: !7)
!155 = !DILocation(line: 63, column: 9, scope: !94)
!156 = !DILocation(line: 63, column: 15, scope: !94)
!157 = !DILocation(line: 63, column: 19, scope: !94)
!158 = !DILocation(line: 63, column: 21, scope: !94)
!159 = !DILocation(line: 65, column: 14, scope: !94)
!160 = !DILocation(line: 65, column: 12, scope: !94)
!161 = !DILocation(line: 67, column: 10, scope: !94)
!162 = !DILocation(line: 67, column: 5, scope: !94)
!163 = !DILocation(line: 69, column: 5, scope: !94)
!164 = !DILocation(line: 70, column: 5, scope: !94)
!165 = !DILocation(line: 71, column: 1, scope: !94)

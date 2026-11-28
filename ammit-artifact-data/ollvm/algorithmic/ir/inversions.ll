; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/inversions.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/inversions.c"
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
define dso_local i64 @merge_and_count(i32* %arr, i32* %temp, i32 %left, i32 %mid, i32 %right) #0 !dbg !14 {
entry:
  %cmp30.reg2mem = alloca i1
  %cmp4.reg2mem = alloca i1
  %inv_count.reg2mem = alloca i64*
  %k.reg2mem = alloca i32*
  %j.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %right.addr.reg2mem = alloca i32*
  %mid.addr.reg2mem = alloca i32*
  %left.addr.reg2mem = alloca i32*
  %temp.addr.reg2mem = alloca i32**
  %arr.addr.reg2mem = alloca i32**
  %.reg2mem135 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, 1443450504
  %3 = sub i32 %2, 1
  %4 = add i32 %3, 1443450504
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem135
  %switchVar = alloca i32
  store i32 2116035249, i32* %switchVar
  %.reg2mem221 = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar134 = load i32, i32* %switchVar
  switch i32 %switchVar134, label %switchDefault [
    i32 2116035249, label %first
    i32 -1375366248, label %originalBB
    i32 -702479818, label %originalBBpart2
    i32 901262554, label %while.cond
    i32 -1429915612, label %land.rhs
    i32 1992386415, label %land.end
    i32 845589224, label %while.body
    i32 -1870498688, label %originalBB60
    i32 102328721, label %originalBBpart262
    i32 1780756482, label %if.then
    i32 -492928003, label %originalBB64
    i32 -2022794019, label %originalBBpart275
    i32 572285063, label %if.else
    i32 -644225835, label %originalBB77
    i32 -1027473418, label %originalBBpart2110
    i32 -891543986, label %if.end
    i32 -1011956120, label %while.end
    i32 -1693831556, label %while.cond18
    i32 -1501750149, label %while.body21
    i32 1615504875, label %while.end28
    i32 -184007626, label %while.cond29
    i32 -1525204710, label %originalBB112
    i32 -704647721, label %originalBBpart2114
    i32 -1403474996, label %while.body32
    i32 1441476476, label %originalBB116
    i32 -1860152286, label %originalBBpart2128
    i32 1731962791, label %while.end39
    i32 -1132879061, label %originalBB130
    i32 -689291386, label %originalBBpart2132
    i32 -948087137, label %for.cond
    i32 1870862763, label %for.body
    i32 -1409591107, label %for.inc
    i32 1166135056, label %for.end
    i32 656736307, label %originalBBalteredBB
    i32 -728700630, label %originalBB60alteredBB
    i32 -1689277907, label %originalBB64alteredBB
    i32 675567227, label %originalBB77alteredBB
    i32 1296209547, label %originalBB112alteredBB
    i32 2013752767, label %originalBB116alteredBB
    i32 472652744, label %originalBB130alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload136 = load volatile i1, i1* %.reg2mem135
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload136, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, true
  %16 = and i1 %.reload136, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload136
  %26 = select i1 %24, i32 -1375366248, i32 656736307
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %arr.addr = alloca i32*, align 8
  store i32** %arr.addr, i32*** %arr.addr.reg2mem
  %temp.addr = alloca i32*, align 8
  store i32** %temp.addr, i32*** %temp.addr.reg2mem
  %left.addr = alloca i32, align 4
  store i32* %left.addr, i32** %left.addr.reg2mem
  %mid.addr = alloca i32, align 4
  store i32* %mid.addr, i32** %mid.addr.reg2mem
  %right.addr = alloca i32, align 4
  store i32* %right.addr, i32** %right.addr.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %j = alloca i32, align 4
  store i32* %j, i32** %j.reg2mem
  %k = alloca i32, align 4
  store i32* %k, i32** %k.reg2mem
  %inv_count = alloca i64, align 8
  store i64* %inv_count, i64** %inv_count.reg2mem
  %arr.addr.reload148 = load volatile i32**, i32*** %arr.addr.reg2mem
  store i32* %arr, i32** %arr.addr.reload148, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %temp.addr.reload156 = load volatile i32**, i32*** %temp.addr.reg2mem
  store i32* %temp, i32** %temp.addr.reload156, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %left.addr.reload160 = load volatile i32*, i32** %left.addr.reg2mem
  store i32 %left, i32* %left.addr.reload160, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %mid.addr.reload165 = load volatile i32*, i32** %mid.addr.reg2mem
  store i32 %mid, i32* %mid.addr.reload165, align 4
  call void @llvm.dbg.declare(metadata i32* %mid.addr, metadata !24, metadata !DIExpression()), !dbg !25
  %right.addr.reload169 = load volatile i32*, i32** %right.addr.reg2mem
  store i32 %right, i32* %right.addr.reload169, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !26, metadata !DIExpression()), !dbg !27
  call void @llvm.dbg.declare(metadata i32* %i, metadata !28, metadata !DIExpression()), !dbg !29
  %left.addr.reload159 = load volatile i32*, i32** %left.addr.reg2mem
  %27 = load i32, i32* %left.addr.reload159, align 4, !dbg !30
  %i.reload188 = load volatile i32*, i32** %i.reg2mem
  store i32 %27, i32* %i.reload188, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %j, metadata !31, metadata !DIExpression()), !dbg !32
  %mid.addr.reload164 = load volatile i32*, i32** %mid.addr.reg2mem
  %28 = load i32, i32* %mid.addr.reload164, align 4, !dbg !33
  %29 = sub i32 0, %28
  %30 = sub i32 0, 1
  %31 = add i32 %29, %30
  %32 = sub i32 0, %31
  %add = add nsw i32 %28, 1, !dbg !34
  %j.reload201 = load volatile i32*, i32** %j.reg2mem
  store i32 %32, i32* %j.reload201, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %k, metadata !35, metadata !DIExpression()), !dbg !36
  %left.addr.reload158 = load volatile i32*, i32** %left.addr.reg2mem
  %33 = load i32, i32* %left.addr.reload158, align 4, !dbg !37
  %k.reload215 = load volatile i32*, i32** %k.reg2mem
  store i32 %33, i32* %k.reload215, align 4, !dbg !36
  call void @llvm.dbg.declare(metadata i64* %inv_count, metadata !38, metadata !DIExpression()), !dbg !39
  %inv_count.reload220 = load volatile i64*, i64** %inv_count.reg2mem
  store i64 0, i64* %inv_count.reload220, align 8, !dbg !39
  %34 = load i32, i32* @x
  %35 = load i32, i32* @y
  %36 = add i32 %34, 510032755
  %37 = sub i32 %36, 1
  %38 = sub i32 %37, 510032755
  %39 = sub i32 %34, 1
  %40 = mul i32 %34, %38
  %41 = urem i32 %40, 2
  %42 = icmp eq i32 %41, 0
  %43 = icmp slt i32 %35, 10
  %44 = xor i1 %42, true
  %45 = xor i1 %43, true
  %46 = xor i1 true, true
  %47 = and i1 %44, true
  %48 = and i1 %42, %46
  %49 = and i1 %45, true
  %50 = and i1 %43, %46
  %51 = or i1 %47, %48
  %52 = or i1 %49, %50
  %53 = xor i1 %51, %52
  %54 = or i1 %44, %45
  %55 = xor i1 %54, true
  %56 = or i1 true, %46
  %57 = and i1 %55, %56
  %58 = or i1 %53, %57
  %59 = or i1 %42, %43
  %60 = select i1 %58, i32 -702479818, i32 656736307
  store i32 %60, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 901262554, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %i.reload187 = load volatile i32*, i32** %i.reg2mem
  %61 = load i32, i32* %i.reload187, align 4, !dbg !40
  %mid.addr.reload163 = load volatile i32*, i32** %mid.addr.reg2mem
  %62 = load i32, i32* %mid.addr.reload163, align 4, !dbg !41
  %cmp = icmp sle i32 %61, %62, !dbg !42
  %63 = select i1 %cmp, i32 -1429915612, i32 1992386415
  store i32 %63, i32* %switchVar
  store i1 false, i1* %.reg2mem221
  br label %loopEnd

land.rhs:                                         ; preds = %loopEntry
  %j.reload200 = load volatile i32*, i32** %j.reg2mem
  %64 = load i32, i32* %j.reload200, align 4, !dbg !43
  %right.addr.reload168 = load volatile i32*, i32** %right.addr.reg2mem
  %65 = load i32, i32* %right.addr.reload168, align 4, !dbg !44
  %cmp1 = icmp sle i32 %64, %65, !dbg !45
  store i32 1992386415, i32* %switchVar
  store i1 %cmp1, i1* %.reg2mem221
  br label %loopEnd

land.end:                                         ; preds = %loopEntry
  %.reload222 = load i1, i1* %.reg2mem221
  %66 = select i1 %.reload222, i32 845589224, i32 -1011956120
  store i32 %66, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %67 = load i32, i32* @x
  %68 = load i32, i32* @y
  %69 = sub i32 0, 1
  %70 = add i32 %67, %69
  %71 = sub i32 %67, 1
  %72 = mul i32 %67, %70
  %73 = urem i32 %72, 2
  %74 = icmp eq i32 %73, 0
  %75 = icmp slt i32 %68, 10
  %76 = and i1 %74, %75
  %77 = xor i1 %74, %75
  %78 = or i1 %76, %77
  %79 = or i1 %74, %75
  %80 = select i1 %78, i32 -1870498688, i32 -728700630
  store i32 %80, i32* %switchVar
  br label %loopEnd

originalBB60:                                     ; preds = %loopEntry
  %arr.addr.reload147 = load volatile i32**, i32*** %arr.addr.reg2mem
  %81 = load i32*, i32** %arr.addr.reload147, align 8, !dbg !46
  %i.reload186 = load volatile i32*, i32** %i.reg2mem
  %82 = load i32, i32* %i.reload186, align 4, !dbg !49
  %idxprom = sext i32 %82 to i64, !dbg !46
  %arrayidx = getelementptr inbounds i32, i32* %81, i64 %idxprom, !dbg !46
  %83 = load i32, i32* %arrayidx, align 4, !dbg !46
  %arr.addr.reload146 = load volatile i32**, i32*** %arr.addr.reg2mem
  %84 = load i32*, i32** %arr.addr.reload146, align 8, !dbg !50
  %j.reload199 = load volatile i32*, i32** %j.reg2mem
  %85 = load i32, i32* %j.reload199, align 4, !dbg !51
  %idxprom2 = sext i32 %85 to i64, !dbg !50
  %arrayidx3 = getelementptr inbounds i32, i32* %84, i64 %idxprom2, !dbg !50
  %86 = load i32, i32* %arrayidx3, align 4, !dbg !50
  %cmp4 = icmp sle i32 %83, %86, !dbg !52
  store i1 %cmp4, i1* %cmp4.reg2mem
  %87 = load i32, i32* @x
  %88 = load i32, i32* @y
  %89 = sub i32 0, 1
  %90 = add i32 %87, %89
  %91 = sub i32 %87, 1
  %92 = mul i32 %87, %90
  %93 = urem i32 %92, 2
  %94 = icmp eq i32 %93, 0
  %95 = icmp slt i32 %88, 10
  %96 = xor i1 %94, true
  %97 = xor i1 %95, true
  %98 = xor i1 true, true
  %99 = and i1 %96, true
  %100 = and i1 %94, %98
  %101 = and i1 %97, true
  %102 = and i1 %95, %98
  %103 = or i1 %99, %100
  %104 = or i1 %101, %102
  %105 = xor i1 %103, %104
  %106 = or i1 %96, %97
  %107 = xor i1 %106, true
  %108 = or i1 true, %98
  %109 = and i1 %107, %108
  %110 = or i1 %105, %109
  %111 = or i1 %94, %95
  %112 = select i1 %110, i32 102328721, i32 -728700630
  store i32 %112, i32* %switchVar
  br label %loopEnd

originalBBpart262:                                ; preds = %loopEntry
  %cmp4.reload = load volatile i1, i1* %cmp4.reg2mem
  %113 = select i1 %cmp4.reload, i32 1780756482, i32 572285063
  store i32 %113, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %114 = load i32, i32* @x
  %115 = load i32, i32* @y
  %116 = sub i32 %114, -1445961931
  %117 = sub i32 %116, 1
  %118 = add i32 %117, -1445961931
  %119 = sub i32 %114, 1
  %120 = mul i32 %114, %118
  %121 = urem i32 %120, 2
  %122 = icmp eq i32 %121, 0
  %123 = icmp slt i32 %115, 10
  %124 = and i1 %122, %123
  %125 = xor i1 %122, %123
  %126 = or i1 %124, %125
  %127 = or i1 %122, %123
  %128 = select i1 %126, i32 -492928003, i32 -1689277907
  store i32 %128, i32* %switchVar
  br label %loopEnd

originalBB64:                                     ; preds = %loopEntry
  %arr.addr.reload145 = load volatile i32**, i32*** %arr.addr.reg2mem
  %129 = load i32*, i32** %arr.addr.reload145, align 8, !dbg !53
  %i.reload185 = load volatile i32*, i32** %i.reg2mem
  %130 = load i32, i32* %i.reload185, align 4, !dbg !55
  %131 = sub i32 %130, -447781069
  %132 = add i32 %131, 1
  %133 = add i32 %132, -447781069
  %inc = add nsw i32 %130, 1, !dbg !55
  %i.reload184 = load volatile i32*, i32** %i.reg2mem
  store i32 %133, i32* %i.reload184, align 4, !dbg !55
  %idxprom5 = sext i32 %130 to i64, !dbg !53
  %arrayidx6 = getelementptr inbounds i32, i32* %129, i64 %idxprom5, !dbg !53
  %134 = load i32, i32* %arrayidx6, align 4, !dbg !53
  %temp.addr.reload155 = load volatile i32**, i32*** %temp.addr.reg2mem
  %135 = load i32*, i32** %temp.addr.reload155, align 8, !dbg !56
  %k.reload214 = load volatile i32*, i32** %k.reg2mem
  %136 = load i32, i32* %k.reload214, align 4, !dbg !57
  %137 = sub i32 0, %136
  %138 = sub i32 0, 1
  %139 = add i32 %137, %138
  %140 = sub i32 0, %139
  %inc7 = add nsw i32 %136, 1, !dbg !57
  %k.reload213 = load volatile i32*, i32** %k.reg2mem
  store i32 %140, i32* %k.reload213, align 4, !dbg !57
  %idxprom8 = sext i32 %136 to i64, !dbg !56
  %arrayidx9 = getelementptr inbounds i32, i32* %135, i64 %idxprom8, !dbg !56
  store i32 %134, i32* %arrayidx9, align 4, !dbg !58
  %141 = load i32, i32* @x
  %142 = load i32, i32* @y
  %143 = sub i32 %141, -2078416796
  %144 = sub i32 %143, 1
  %145 = add i32 %144, -2078416796
  %146 = sub i32 %141, 1
  %147 = mul i32 %141, %145
  %148 = urem i32 %147, 2
  %149 = icmp eq i32 %148, 0
  %150 = icmp slt i32 %142, 10
  %151 = xor i1 %149, true
  %152 = xor i1 %150, true
  %153 = xor i1 false, true
  %154 = and i1 %151, false
  %155 = and i1 %149, %153
  %156 = and i1 %152, false
  %157 = and i1 %150, %153
  %158 = or i1 %154, %155
  %159 = or i1 %156, %157
  %160 = xor i1 %158, %159
  %161 = or i1 %151, %152
  %162 = xor i1 %161, true
  %163 = or i1 false, %153
  %164 = and i1 %162, %163
  %165 = or i1 %160, %164
  %166 = or i1 %149, %150
  %167 = select i1 %165, i32 -2022794019, i32 -1689277907
  store i32 %167, i32* %switchVar
  br label %loopEnd

originalBBpart275:                                ; preds = %loopEntry
  store i32 -891543986, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %168 = load i32, i32* @x
  %169 = load i32, i32* @y
  %170 = sub i32 0, 1
  %171 = add i32 %168, %170
  %172 = sub i32 %168, 1
  %173 = mul i32 %168, %171
  %174 = urem i32 %173, 2
  %175 = icmp eq i32 %174, 0
  %176 = icmp slt i32 %169, 10
  %177 = and i1 %175, %176
  %178 = xor i1 %175, %176
  %179 = or i1 %177, %178
  %180 = or i1 %175, %176
  %181 = select i1 %179, i32 -644225835, i32 675567227
  store i32 %181, i32* %switchVar
  br label %loopEnd

originalBB77:                                     ; preds = %loopEntry
  %arr.addr.reload144 = load volatile i32**, i32*** %arr.addr.reg2mem
  %182 = load i32*, i32** %arr.addr.reload144, align 8, !dbg !59
  %j.reload198 = load volatile i32*, i32** %j.reg2mem
  %183 = load i32, i32* %j.reload198, align 4, !dbg !61
  %184 = sub i32 0, %183
  %185 = sub i32 0, 1
  %186 = add i32 %184, %185
  %187 = sub i32 0, %186
  %inc10 = add nsw i32 %183, 1, !dbg !61
  %j.reload197 = load volatile i32*, i32** %j.reg2mem
  store i32 %187, i32* %j.reload197, align 4, !dbg !61
  %idxprom11 = sext i32 %183 to i64, !dbg !59
  %arrayidx12 = getelementptr inbounds i32, i32* %182, i64 %idxprom11, !dbg !59
  %188 = load i32, i32* %arrayidx12, align 4, !dbg !59
  %temp.addr.reload154 = load volatile i32**, i32*** %temp.addr.reg2mem
  %189 = load i32*, i32** %temp.addr.reload154, align 8, !dbg !62
  %k.reload212 = load volatile i32*, i32** %k.reg2mem
  %190 = load i32, i32* %k.reload212, align 4, !dbg !63
  %191 = sub i32 %190, -117850655
  %192 = add i32 %191, 1
  %193 = add i32 %192, -117850655
  %inc13 = add nsw i32 %190, 1, !dbg !63
  %k.reload211 = load volatile i32*, i32** %k.reg2mem
  store i32 %193, i32* %k.reload211, align 4, !dbg !63
  %idxprom14 = sext i32 %190 to i64, !dbg !62
  %arrayidx15 = getelementptr inbounds i32, i32* %189, i64 %idxprom14, !dbg !62
  store i32 %188, i32* %arrayidx15, align 4, !dbg !64
  %mid.addr.reload162 = load volatile i32*, i32** %mid.addr.reg2mem
  %194 = load i32, i32* %mid.addr.reload162, align 4, !dbg !65
  %i.reload183 = load volatile i32*, i32** %i.reg2mem
  %195 = load i32, i32* %i.reload183, align 4, !dbg !66
  %196 = sub i32 %194, 245414296
  %197 = sub i32 %196, %195
  %198 = add i32 %197, 245414296
  %sub = sub nsw i32 %194, %195, !dbg !67
  %199 = sub i32 0, %198
  %200 = sub i32 0, 1
  %201 = add i32 %199, %200
  %202 = sub i32 0, %201
  %add16 = add nsw i32 %198, 1, !dbg !68
  %conv = sext i32 %202 to i64, !dbg !69
  %inv_count.reload219 = load volatile i64*, i64** %inv_count.reg2mem
  %203 = load i64, i64* %inv_count.reload219, align 8, !dbg !70
  %204 = sub i64 0, %203
  %205 = sub i64 0, %conv
  %206 = add i64 %204, %205
  %207 = sub i64 0, %206
  %add17 = add nsw i64 %203, %conv, !dbg !70
  %inv_count.reload218 = load volatile i64*, i64** %inv_count.reg2mem
  store i64 %207, i64* %inv_count.reload218, align 8, !dbg !70
  %208 = load i32, i32* @x
  %209 = load i32, i32* @y
  %210 = sub i32 0, 1
  %211 = add i32 %208, %210
  %212 = sub i32 %208, 1
  %213 = mul i32 %208, %211
  %214 = urem i32 %213, 2
  %215 = icmp eq i32 %214, 0
  %216 = icmp slt i32 %209, 10
  %217 = and i1 %215, %216
  %218 = xor i1 %215, %216
  %219 = or i1 %217, %218
  %220 = or i1 %215, %216
  %221 = select i1 %219, i32 -1027473418, i32 675567227
  store i32 %221, i32* %switchVar
  br label %loopEnd

originalBBpart2110:                               ; preds = %loopEntry
  store i32 -891543986, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 901262554, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 -1693831556, i32* %switchVar
  br label %loopEnd

while.cond18:                                     ; preds = %loopEntry
  %i.reload182 = load volatile i32*, i32** %i.reg2mem
  %222 = load i32, i32* %i.reload182, align 4, !dbg !71
  %mid.addr.reload161 = load volatile i32*, i32** %mid.addr.reg2mem
  %223 = load i32, i32* %mid.addr.reload161, align 4, !dbg !72
  %cmp19 = icmp sle i32 %222, %223, !dbg !73
  %224 = select i1 %cmp19, i32 -1501750149, i32 1615504875
  store i32 %224, i32* %switchVar
  br label %loopEnd

while.body21:                                     ; preds = %loopEntry
  %arr.addr.reload143 = load volatile i32**, i32*** %arr.addr.reg2mem
  %225 = load i32*, i32** %arr.addr.reload143, align 8, !dbg !74
  %i.reload181 = load volatile i32*, i32** %i.reg2mem
  %226 = load i32, i32* %i.reload181, align 4, !dbg !76
  %227 = sub i32 0, 1
  %228 = sub i32 %226, %227
  %inc22 = add nsw i32 %226, 1, !dbg !76
  %i.reload180 = load volatile i32*, i32** %i.reg2mem
  store i32 %228, i32* %i.reload180, align 4, !dbg !76
  %idxprom23 = sext i32 %226 to i64, !dbg !74
  %arrayidx24 = getelementptr inbounds i32, i32* %225, i64 %idxprom23, !dbg !74
  %229 = load i32, i32* %arrayidx24, align 4, !dbg !74
  %temp.addr.reload153 = load volatile i32**, i32*** %temp.addr.reg2mem
  %230 = load i32*, i32** %temp.addr.reload153, align 8, !dbg !77
  %k.reload210 = load volatile i32*, i32** %k.reg2mem
  %231 = load i32, i32* %k.reload210, align 4, !dbg !78
  %232 = sub i32 0, %231
  %233 = sub i32 0, 1
  %234 = add i32 %232, %233
  %235 = sub i32 0, %234
  %inc25 = add nsw i32 %231, 1, !dbg !78
  %k.reload209 = load volatile i32*, i32** %k.reg2mem
  store i32 %235, i32* %k.reload209, align 4, !dbg !78
  %idxprom26 = sext i32 %231 to i64, !dbg !77
  %arrayidx27 = getelementptr inbounds i32, i32* %230, i64 %idxprom26, !dbg !77
  store i32 %229, i32* %arrayidx27, align 4, !dbg !79
  store i32 -1693831556, i32* %switchVar
  br label %loopEnd

while.end28:                                      ; preds = %loopEntry
  store i32 -184007626, i32* %switchVar
  br label %loopEnd

while.cond29:                                     ; preds = %loopEntry
  %236 = load i32, i32* @x
  %237 = load i32, i32* @y
  %238 = add i32 %236, -26973491
  %239 = sub i32 %238, 1
  %240 = sub i32 %239, -26973491
  %241 = sub i32 %236, 1
  %242 = mul i32 %236, %240
  %243 = urem i32 %242, 2
  %244 = icmp eq i32 %243, 0
  %245 = icmp slt i32 %237, 10
  %246 = xor i1 %244, true
  %247 = xor i1 %245, true
  %248 = xor i1 false, true
  %249 = and i1 %246, false
  %250 = and i1 %244, %248
  %251 = and i1 %247, false
  %252 = and i1 %245, %248
  %253 = or i1 %249, %250
  %254 = or i1 %251, %252
  %255 = xor i1 %253, %254
  %256 = or i1 %246, %247
  %257 = xor i1 %256, true
  %258 = or i1 false, %248
  %259 = and i1 %257, %258
  %260 = or i1 %255, %259
  %261 = or i1 %244, %245
  %262 = select i1 %260, i32 -1525204710, i32 1296209547
  store i32 %262, i32* %switchVar
  br label %loopEnd

originalBB112:                                    ; preds = %loopEntry
  %j.reload196 = load volatile i32*, i32** %j.reg2mem
  %263 = load i32, i32* %j.reload196, align 4, !dbg !80
  %right.addr.reload167 = load volatile i32*, i32** %right.addr.reg2mem
  %264 = load i32, i32* %right.addr.reload167, align 4, !dbg !81
  %cmp30 = icmp sle i32 %263, %264, !dbg !82
  store i1 %cmp30, i1* %cmp30.reg2mem
  %265 = load i32, i32* @x
  %266 = load i32, i32* @y
  %267 = add i32 %265, 1393667487
  %268 = sub i32 %267, 1
  %269 = sub i32 %268, 1393667487
  %270 = sub i32 %265, 1
  %271 = mul i32 %265, %269
  %272 = urem i32 %271, 2
  %273 = icmp eq i32 %272, 0
  %274 = icmp slt i32 %266, 10
  %275 = xor i1 %273, true
  %276 = xor i1 %274, true
  %277 = xor i1 true, true
  %278 = and i1 %275, true
  %279 = and i1 %273, %277
  %280 = and i1 %276, true
  %281 = and i1 %274, %277
  %282 = or i1 %278, %279
  %283 = or i1 %280, %281
  %284 = xor i1 %282, %283
  %285 = or i1 %275, %276
  %286 = xor i1 %285, true
  %287 = or i1 true, %277
  %288 = and i1 %286, %287
  %289 = or i1 %284, %288
  %290 = or i1 %273, %274
  %291 = select i1 %289, i32 -704647721, i32 1296209547
  store i32 %291, i32* %switchVar
  br label %loopEnd

originalBBpart2114:                               ; preds = %loopEntry
  %cmp30.reload = load volatile i1, i1* %cmp30.reg2mem
  %292 = select i1 %cmp30.reload, i32 -1403474996, i32 1731962791
  store i32 %292, i32* %switchVar
  br label %loopEnd

while.body32:                                     ; preds = %loopEntry
  %293 = load i32, i32* @x
  %294 = load i32, i32* @y
  %295 = add i32 %293, -296762195
  %296 = sub i32 %295, 1
  %297 = sub i32 %296, -296762195
  %298 = sub i32 %293, 1
  %299 = mul i32 %293, %297
  %300 = urem i32 %299, 2
  %301 = icmp eq i32 %300, 0
  %302 = icmp slt i32 %294, 10
  %303 = and i1 %301, %302
  %304 = xor i1 %301, %302
  %305 = or i1 %303, %304
  %306 = or i1 %301, %302
  %307 = select i1 %305, i32 1441476476, i32 2013752767
  store i32 %307, i32* %switchVar
  br label %loopEnd

originalBB116:                                    ; preds = %loopEntry
  %arr.addr.reload142 = load volatile i32**, i32*** %arr.addr.reg2mem
  %308 = load i32*, i32** %arr.addr.reload142, align 8, !dbg !83
  %j.reload195 = load volatile i32*, i32** %j.reg2mem
  %309 = load i32, i32* %j.reload195, align 4, !dbg !85
  %310 = add i32 %309, 1795100937
  %311 = add i32 %310, 1
  %312 = sub i32 %311, 1795100937
  %inc33 = add nsw i32 %309, 1, !dbg !85
  %j.reload194 = load volatile i32*, i32** %j.reg2mem
  store i32 %312, i32* %j.reload194, align 4, !dbg !85
  %idxprom34 = sext i32 %309 to i64, !dbg !83
  %arrayidx35 = getelementptr inbounds i32, i32* %308, i64 %idxprom34, !dbg !83
  %313 = load i32, i32* %arrayidx35, align 4, !dbg !83
  %temp.addr.reload152 = load volatile i32**, i32*** %temp.addr.reg2mem
  %314 = load i32*, i32** %temp.addr.reload152, align 8, !dbg !86
  %k.reload208 = load volatile i32*, i32** %k.reg2mem
  %315 = load i32, i32* %k.reload208, align 4, !dbg !87
  %316 = sub i32 %315, 2057950127
  %317 = add i32 %316, 1
  %318 = add i32 %317, 2057950127
  %inc36 = add nsw i32 %315, 1, !dbg !87
  %k.reload207 = load volatile i32*, i32** %k.reg2mem
  store i32 %318, i32* %k.reload207, align 4, !dbg !87
  %idxprom37 = sext i32 %315 to i64, !dbg !86
  %arrayidx38 = getelementptr inbounds i32, i32* %314, i64 %idxprom37, !dbg !86
  store i32 %313, i32* %arrayidx38, align 4, !dbg !88
  %319 = load i32, i32* @x
  %320 = load i32, i32* @y
  %321 = sub i32 0, 1
  %322 = add i32 %319, %321
  %323 = sub i32 %319, 1
  %324 = mul i32 %319, %322
  %325 = urem i32 %324, 2
  %326 = icmp eq i32 %325, 0
  %327 = icmp slt i32 %320, 10
  %328 = and i1 %326, %327
  %329 = xor i1 %326, %327
  %330 = or i1 %328, %329
  %331 = or i1 %326, %327
  %332 = select i1 %330, i32 -1860152286, i32 2013752767
  store i32 %332, i32* %switchVar
  br label %loopEnd

originalBBpart2128:                               ; preds = %loopEntry
  store i32 -184007626, i32* %switchVar
  br label %loopEnd

while.end39:                                      ; preds = %loopEntry
  %333 = load i32, i32* @x
  %334 = load i32, i32* @y
  %335 = sub i32 0, 1
  %336 = add i32 %333, %335
  %337 = sub i32 %333, 1
  %338 = mul i32 %333, %336
  %339 = urem i32 %338, 2
  %340 = icmp eq i32 %339, 0
  %341 = icmp slt i32 %334, 10
  %342 = and i1 %340, %341
  %343 = xor i1 %340, %341
  %344 = or i1 %342, %343
  %345 = or i1 %340, %341
  %346 = select i1 %344, i32 -1132879061, i32 472652744
  store i32 %346, i32* %switchVar
  br label %loopEnd

originalBB130:                                    ; preds = %loopEntry
  %left.addr.reload157 = load volatile i32*, i32** %left.addr.reg2mem
  %347 = load i32, i32* %left.addr.reload157, align 4, !dbg !89
  %i.reload179 = load volatile i32*, i32** %i.reg2mem
  store i32 %347, i32* %i.reload179, align 4, !dbg !91
  %348 = load i32, i32* @x
  %349 = load i32, i32* @y
  %350 = add i32 %348, -750075726
  %351 = sub i32 %350, 1
  %352 = sub i32 %351, -750075726
  %353 = sub i32 %348, 1
  %354 = mul i32 %348, %352
  %355 = urem i32 %354, 2
  %356 = icmp eq i32 %355, 0
  %357 = icmp slt i32 %349, 10
  %358 = and i1 %356, %357
  %359 = xor i1 %356, %357
  %360 = or i1 %358, %359
  %361 = or i1 %356, %357
  %362 = select i1 %360, i32 -689291386, i32 472652744
  store i32 %362, i32* %switchVar
  br label %loopEnd

originalBBpart2132:                               ; preds = %loopEntry
  store i32 -948087137, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload178 = load volatile i32*, i32** %i.reg2mem
  %363 = load i32, i32* %i.reload178, align 4, !dbg !92
  %right.addr.reload166 = load volatile i32*, i32** %right.addr.reg2mem
  %364 = load i32, i32* %right.addr.reload166, align 4, !dbg !94
  %cmp40 = icmp sle i32 %363, %364, !dbg !95
  %365 = select i1 %cmp40, i32 1870862763, i32 1166135056
  store i32 %365, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %temp.addr.reload151 = load volatile i32**, i32*** %temp.addr.reg2mem
  %366 = load i32*, i32** %temp.addr.reload151, align 8, !dbg !96
  %i.reload177 = load volatile i32*, i32** %i.reg2mem
  %367 = load i32, i32* %i.reload177, align 4, !dbg !98
  %idxprom42 = sext i32 %367 to i64, !dbg !96
  %arrayidx43 = getelementptr inbounds i32, i32* %366, i64 %idxprom42, !dbg !96
  %368 = load i32, i32* %arrayidx43, align 4, !dbg !96
  %arr.addr.reload141 = load volatile i32**, i32*** %arr.addr.reg2mem
  %369 = load i32*, i32** %arr.addr.reload141, align 8, !dbg !99
  %i.reload176 = load volatile i32*, i32** %i.reg2mem
  %370 = load i32, i32* %i.reload176, align 4, !dbg !100
  %idxprom44 = sext i32 %370 to i64, !dbg !99
  %arrayidx45 = getelementptr inbounds i32, i32* %369, i64 %idxprom44, !dbg !99
  store i32 %368, i32* %arrayidx45, align 4, !dbg !101
  store i32 -1409591107, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload175 = load volatile i32*, i32** %i.reg2mem
  %371 = load i32, i32* %i.reload175, align 4, !dbg !102
  %372 = add i32 %371, -1857390327
  %373 = add i32 %372, 1
  %374 = sub i32 %373, -1857390327
  %inc46 = add nsw i32 %371, 1, !dbg !102
  %i.reload174 = load volatile i32*, i32** %i.reg2mem
  store i32 %374, i32* %i.reload174, align 4, !dbg !102
  store i32 -948087137, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %inv_count.reload217 = load volatile i64*, i64** %inv_count.reg2mem
  %375 = load i64, i64* %inv_count.reload217, align 8, !dbg !103
  ret i64 %375, !dbg !104

originalBBalteredBB:                              ; preds = %loopEntry
  %arr.addralteredBB = alloca i32*, align 8
  %temp.addralteredBB = alloca i32*, align 8
  %left.addralteredBB = alloca i32, align 4
  %mid.addralteredBB = alloca i32, align 4
  %right.addralteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %jalteredBB = alloca i32, align 4
  %kalteredBB = alloca i32, align 4
  %inv_countalteredBB = alloca i64, align 8
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !105, metadata !DIExpression()), !dbg !19
  store i32* %temp, i32** %temp.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addralteredBB, metadata !111, metadata !DIExpression()), !dbg !21
  store i32 %left, i32* %left.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addralteredBB, metadata !112, metadata !DIExpression()), !dbg !23
  store i32 %mid, i32* %mid.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %mid.addralteredBB, metadata !113, metadata !DIExpression()), !dbg !25
  store i32 %right, i32* %right.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addralteredBB, metadata !114, metadata !DIExpression()), !dbg !27
  call void @llvm.dbg.declare(metadata i32* %ialteredBB, metadata !115, metadata !DIExpression()), !dbg !29
  %376 = load i32, i32* %left.addralteredBB, align 4, !dbg !30
  store i32 %376, i32* %ialteredBB, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %jalteredBB, metadata !116, metadata !DIExpression()), !dbg !32
  %377 = load i32, i32* %mid.addralteredBB, align 4, !dbg !33
  %378 = add i32 0, -874046469
  %379 = sub i32 %378, %377
  %380 = sub i32 %379, -874046469
  %_ = sub i32 0, %377
  %381 = sub i32 0, %380
  %382 = sub i32 0, 1
  %383 = add i32 %381, %382
  %384 = sub i32 0, %383
  %gen = add i32 %380, 1
  %_47 = shl i32 %377, 1
  %_48 = shl i32 %377, 1
  %385 = sub i32 0, %377
  %386 = add i32 0, %385
  %_49 = sub i32 0, %377
  %387 = add i32 %386, 562891858
  %388 = add i32 %387, 1
  %389 = sub i32 %388, 562891858
  %gen50 = add i32 %386, 1
  %390 = add i32 0, -502657800
  %391 = sub i32 %390, %377
  %392 = sub i32 %391, -502657800
  %_51 = sub i32 0, %377
  %393 = sub i32 %392, 542593863
  %394 = add i32 %393, 1
  %395 = add i32 %394, 542593863
  %gen52 = add i32 %392, 1
  %396 = sub i32 0, -1371889655
  %397 = sub i32 %396, %377
  %398 = add i32 %397, -1371889655
  %_53 = sub i32 0, %377
  %399 = sub i32 %398, 746825909
  %400 = add i32 %399, 1
  %401 = add i32 %400, 746825909
  %gen54 = add i32 %398, 1
  %402 = sub i32 %377, 2113345536
  %403 = sub i32 %402, 1
  %404 = add i32 %403, 2113345536
  %_55 = sub i32 %377, 1
  %gen56 = mul i32 %404, 1
  %405 = add i32 %377, 1545904664
  %406 = sub i32 %405, 1
  %407 = sub i32 %406, 1545904664
  %_57 = sub i32 %377, 1
  %gen58 = mul i32 %407, 1
  %_59 = shl i32 %377, 1
  %408 = sub i32 0, %377
  %409 = sub i32 0, 1
  %410 = add i32 %408, %409
  %411 = sub i32 0, %410
  %addalteredBB = add nsw i32 %377, 1, !dbg !34
  store i32 %411, i32* %jalteredBB, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %kalteredBB, metadata !117, metadata !DIExpression()), !dbg !36
  %412 = load i32, i32* %left.addralteredBB, align 4, !dbg !37
  store i32 %412, i32* %kalteredBB, align 4, !dbg !36
  call void @llvm.dbg.declare(metadata i64* %inv_countalteredBB, metadata !118, metadata !DIExpression()), !dbg !39
  store i64 0, i64* %inv_countalteredBB, align 8, !dbg !39
  store i32 -1375366248, i32* %switchVar
  br label %loopEnd

originalBB60alteredBB:                            ; preds = %loopEntry
  %arr.addr.reload140 = load volatile i32**, i32*** %arr.addr.reg2mem
  %413 = load i32*, i32** %arr.addr.reload140, align 8, !dbg !46
  %i.reload173 = load volatile i32*, i32** %i.reg2mem
  %414 = load i32, i32* %i.reload173, align 4, !dbg !49
  %idxpromalteredBB = sext i32 %414 to i64, !dbg !46
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %413, i64 %idxpromalteredBB, !dbg !46
  %415 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !46
  %arr.addr.reload139 = load volatile i32**, i32*** %arr.addr.reg2mem
  %416 = load i32*, i32** %arr.addr.reload139, align 8, !dbg !50
  %j.reload193 = load volatile i32*, i32** %j.reg2mem
  %417 = load i32, i32* %j.reload193, align 4, !dbg !51
  %idxprom2alteredBB = sext i32 %417 to i64, !dbg !50
  %arrayidx3alteredBB = getelementptr inbounds i32, i32* %416, i64 %idxprom2alteredBB, !dbg !50
  %418 = load i32, i32* %arrayidx3alteredBB, align 4, !dbg !50
  %cmp4alteredBB = icmp sle i32 %415, %418, !dbg !52
  store i32 -1870498688, i32* %switchVar
  br label %loopEnd

originalBB64alteredBB:                            ; preds = %loopEntry
  %arr.addr.reload138 = load volatile i32**, i32*** %arr.addr.reg2mem
  %419 = load i32*, i32** %arr.addr.reload138, align 8, !dbg !53
  %i.reload172 = load volatile i32*, i32** %i.reg2mem
  %420 = load i32, i32* %i.reload172, align 4, !dbg !55
  %421 = add i32 %420, -1188714363
  %422 = sub i32 %421, 1
  %423 = sub i32 %422, -1188714363
  %_65 = sub i32 %420, 1
  %gen66 = mul i32 %423, 1
  %_67 = shl i32 %420, 1
  %424 = sub i32 %420, 72880914
  %425 = sub i32 %424, 1
  %426 = add i32 %425, 72880914
  %_68 = sub i32 %420, 1
  %gen69 = mul i32 %426, 1
  %_70 = shl i32 %420, 1
  %427 = sub i32 0, 1
  %428 = sub i32 %420, %427
  %incalteredBB = add nsw i32 %420, 1, !dbg !55
  %i.reload171 = load volatile i32*, i32** %i.reg2mem
  store i32 %428, i32* %i.reload171, align 4, !dbg !55
  %idxprom5alteredBB = sext i32 %420 to i64, !dbg !53
  %arrayidx6alteredBB = getelementptr inbounds i32, i32* %419, i64 %idxprom5alteredBB, !dbg !53
  %429 = load i32, i32* %arrayidx6alteredBB, align 4, !dbg !53
  %temp.addr.reload150 = load volatile i32**, i32*** %temp.addr.reg2mem
  %430 = load i32*, i32** %temp.addr.reload150, align 8, !dbg !56
  %k.reload206 = load volatile i32*, i32** %k.reg2mem
  %431 = load i32, i32* %k.reload206, align 4, !dbg !57
  %_71 = shl i32 %431, 1
  %432 = sub i32 0, -1269229948
  %433 = sub i32 %432, %431
  %434 = add i32 %433, -1269229948
  %_72 = sub i32 0, %431
  %435 = add i32 %434, 1428087336
  %436 = add i32 %435, 1
  %437 = sub i32 %436, 1428087336
  %gen73 = add i32 %434, 1
  %438 = sub i32 0, 1
  %439 = sub i32 %431, %438
  %inc7alteredBB = add nsw i32 %431, 1, !dbg !57
  %k.reload205 = load volatile i32*, i32** %k.reg2mem
  store i32 %439, i32* %k.reload205, align 4, !dbg !57
  %idxprom8alteredBB = sext i32 %431 to i64, !dbg !56
  %arrayidx9alteredBB = getelementptr inbounds i32, i32* %430, i64 %idxprom8alteredBB, !dbg !56
  store i32 %429, i32* %arrayidx9alteredBB, align 4, !dbg !58
  store i32 -492928003, i32* %switchVar
  br label %loopEnd

originalBB77alteredBB:                            ; preds = %loopEntry
  %arr.addr.reload137 = load volatile i32**, i32*** %arr.addr.reg2mem
  %440 = load i32*, i32** %arr.addr.reload137, align 8, !dbg !59
  %j.reload192 = load volatile i32*, i32** %j.reg2mem
  %441 = load i32, i32* %j.reload192, align 4, !dbg !61
  %442 = sub i32 0, 1
  %443 = add i32 %441, %442
  %_78 = sub i32 %441, 1
  %gen79 = mul i32 %443, 1
  %444 = sub i32 0, 1
  %445 = add i32 %441, %444
  %_80 = sub i32 %441, 1
  %gen81 = mul i32 %445, 1
  %446 = sub i32 0, %441
  %447 = add i32 0, %446
  %_82 = sub i32 0, %441
  %448 = sub i32 0, 1
  %449 = sub i32 %447, %448
  %gen83 = add i32 %447, 1
  %450 = sub i32 0, %441
  %451 = sub i32 0, 1
  %452 = add i32 %450, %451
  %453 = sub i32 0, %452
  %inc10alteredBB = add nsw i32 %441, 1, !dbg !61
  %j.reload191 = load volatile i32*, i32** %j.reg2mem
  store i32 %453, i32* %j.reload191, align 4, !dbg !61
  %idxprom11alteredBB = sext i32 %441 to i64, !dbg !59
  %arrayidx12alteredBB = getelementptr inbounds i32, i32* %440, i64 %idxprom11alteredBB, !dbg !59
  %454 = load i32, i32* %arrayidx12alteredBB, align 4, !dbg !59
  %temp.addr.reload149 = load volatile i32**, i32*** %temp.addr.reg2mem
  %455 = load i32*, i32** %temp.addr.reload149, align 8, !dbg !62
  %k.reload204 = load volatile i32*, i32** %k.reg2mem
  %456 = load i32, i32* %k.reload204, align 4, !dbg !63
  %457 = add i32 0, 907018260
  %458 = sub i32 %457, %456
  %459 = sub i32 %458, 907018260
  %_84 = sub i32 0, %456
  %460 = sub i32 0, 1
  %461 = sub i32 %459, %460
  %gen85 = add i32 %459, 1
  %462 = add i32 %456, -1396641552
  %463 = sub i32 %462, 1
  %464 = sub i32 %463, -1396641552
  %_86 = sub i32 %456, 1
  %gen87 = mul i32 %464, 1
  %465 = sub i32 0, %456
  %466 = sub i32 0, 1
  %467 = add i32 %465, %466
  %468 = sub i32 0, %467
  %inc13alteredBB = add nsw i32 %456, 1, !dbg !63
  %k.reload203 = load volatile i32*, i32** %k.reg2mem
  store i32 %468, i32* %k.reload203, align 4, !dbg !63
  %idxprom14alteredBB = sext i32 %456 to i64, !dbg !62
  %arrayidx15alteredBB = getelementptr inbounds i32, i32* %455, i64 %idxprom14alteredBB, !dbg !62
  store i32 %454, i32* %arrayidx15alteredBB, align 4, !dbg !64
  %mid.addr.reload = load volatile i32*, i32** %mid.addr.reg2mem
  %469 = load i32, i32* %mid.addr.reload, align 4, !dbg !65
  %i.reload170 = load volatile i32*, i32** %i.reg2mem
  %470 = load i32, i32* %i.reload170, align 4, !dbg !66
  %471 = sub i32 0, 1166914678
  %472 = sub i32 %471, %469
  %473 = add i32 %472, 1166914678
  %_88 = sub i32 0, %469
  %474 = add i32 %473, -732665953
  %475 = add i32 %474, %470
  %476 = sub i32 %475, -732665953
  %gen89 = add i32 %473, %470
  %477 = sub i32 %469, -82200499
  %478 = sub i32 %477, %470
  %479 = add i32 %478, -82200499
  %_90 = sub i32 %469, %470
  %gen91 = mul i32 %479, %470
  %480 = sub i32 0, %469
  %481 = add i32 0, %480
  %_92 = sub i32 0, %469
  %482 = sub i32 0, %470
  %483 = sub i32 %481, %482
  %gen93 = add i32 %481, %470
  %_94 = shl i32 %469, %470
  %484 = sub i32 0, %469
  %485 = add i32 0, %484
  %_95 = sub i32 0, %469
  %486 = add i32 %485, -778545029
  %487 = add i32 %486, %470
  %488 = sub i32 %487, -778545029
  %gen96 = add i32 %485, %470
  %489 = sub i32 0, %470
  %490 = add i32 %469, %489
  %subalteredBB = sub nsw i32 %469, %470, !dbg !67
  %491 = sub i32 %490, 1454432904
  %492 = sub i32 %491, 1
  %493 = add i32 %492, 1454432904
  %_97 = sub i32 %490, 1
  %gen98 = mul i32 %493, 1
  %_99 = shl i32 %490, 1
  %_100 = shl i32 %490, 1
  %494 = sub i32 0, 1792336596
  %495 = sub i32 %494, %490
  %496 = add i32 %495, 1792336596
  %_101 = sub i32 0, %490
  %497 = add i32 %496, 1589974722
  %498 = add i32 %497, 1
  %499 = sub i32 %498, 1589974722
  %gen102 = add i32 %496, 1
  %500 = add i32 %490, 1254127507
  %501 = add i32 %500, 1
  %502 = sub i32 %501, 1254127507
  %add16alteredBB = add nsw i32 %490, 1, !dbg !68
  %convalteredBB = sext i32 %502 to i64, !dbg !69
  %inv_count.reload216 = load volatile i64*, i64** %inv_count.reg2mem
  %503 = load i64, i64* %inv_count.reload216, align 8, !dbg !70
  %_103 = shl i64 %503, %convalteredBB
  %504 = add i64 %503, -6210692576542014377
  %505 = sub i64 %504, %convalteredBB
  %506 = sub i64 %505, -6210692576542014377
  %_104 = sub i64 %503, %convalteredBB
  %gen105 = mul i64 %506, %convalteredBB
  %_106 = shl i64 %503, %convalteredBB
  %507 = sub i64 0, %503
  %508 = add i64 0, %507
  %_107 = sub i64 0, %503
  %509 = sub i64 %508, 7888974237802645015
  %510 = add i64 %509, %convalteredBB
  %511 = add i64 %510, 7888974237802645015
  %gen108 = add i64 %508, %convalteredBB
  %512 = sub i64 0, %convalteredBB
  %513 = sub i64 %503, %512
  %add17alteredBB = add nsw i64 %503, %convalteredBB, !dbg !70
  %inv_count.reload = load volatile i64*, i64** %inv_count.reg2mem
  store i64 %513, i64* %inv_count.reload, align 8, !dbg !70
  store i32 -644225835, i32* %switchVar
  br label %loopEnd

originalBB112alteredBB:                           ; preds = %loopEntry
  %j.reload190 = load volatile i32*, i32** %j.reg2mem
  %514 = load i32, i32* %j.reload190, align 4, !dbg !80
  %right.addr.reload = load volatile i32*, i32** %right.addr.reg2mem
  %515 = load i32, i32* %right.addr.reload, align 4, !dbg !81
  %cmp30alteredBB = icmp sle i32 %514, %515, !dbg !82
  store i32 -1525204710, i32* %switchVar
  br label %loopEnd

originalBB116alteredBB:                           ; preds = %loopEntry
  %arr.addr.reload = load volatile i32**, i32*** %arr.addr.reg2mem
  %516 = load i32*, i32** %arr.addr.reload, align 8, !dbg !83
  %j.reload189 = load volatile i32*, i32** %j.reg2mem
  %517 = load i32, i32* %j.reload189, align 4, !dbg !85
  %518 = add i32 0, -1737423445
  %519 = sub i32 %518, %517
  %520 = sub i32 %519, -1737423445
  %_117 = sub i32 0, %517
  %521 = sub i32 0, %520
  %522 = sub i32 0, 1
  %523 = add i32 %521, %522
  %524 = sub i32 0, %523
  %gen118 = add i32 %520, 1
  %_119 = shl i32 %517, 1
  %_120 = shl i32 %517, 1
  %525 = sub i32 0, %517
  %526 = add i32 0, %525
  %_121 = sub i32 0, %517
  %527 = add i32 %526, 2021107757
  %528 = add i32 %527, 1
  %529 = sub i32 %528, 2021107757
  %gen122 = add i32 %526, 1
  %530 = sub i32 0, 1
  %531 = sub i32 %517, %530
  %inc33alteredBB = add nsw i32 %517, 1, !dbg !85
  %j.reload = load volatile i32*, i32** %j.reg2mem
  store i32 %531, i32* %j.reload, align 4, !dbg !85
  %idxprom34alteredBB = sext i32 %517 to i64, !dbg !83
  %arrayidx35alteredBB = getelementptr inbounds i32, i32* %516, i64 %idxprom34alteredBB, !dbg !83
  %532 = load i32, i32* %arrayidx35alteredBB, align 4, !dbg !83
  %temp.addr.reload = load volatile i32**, i32*** %temp.addr.reg2mem
  %533 = load i32*, i32** %temp.addr.reload, align 8, !dbg !86
  %k.reload202 = load volatile i32*, i32** %k.reg2mem
  %534 = load i32, i32* %k.reload202, align 4, !dbg !87
  %535 = sub i32 0, %534
  %536 = add i32 0, %535
  %_123 = sub i32 0, %534
  %537 = sub i32 %536, 1048026955
  %538 = add i32 %537, 1
  %539 = add i32 %538, 1048026955
  %gen124 = add i32 %536, 1
  %540 = add i32 0, -1455625430
  %541 = sub i32 %540, %534
  %542 = sub i32 %541, -1455625430
  %_125 = sub i32 0, %534
  %543 = sub i32 %542, -844266562
  %544 = add i32 %543, 1
  %545 = add i32 %544, -844266562
  %gen126 = add i32 %542, 1
  %546 = sub i32 %534, 47874247
  %547 = add i32 %546, 1
  %548 = add i32 %547, 47874247
  %inc36alteredBB = add nsw i32 %534, 1, !dbg !87
  %k.reload = load volatile i32*, i32** %k.reg2mem
  store i32 %548, i32* %k.reload, align 4, !dbg !87
  %idxprom37alteredBB = sext i32 %534 to i64, !dbg !86
  %arrayidx38alteredBB = getelementptr inbounds i32, i32* %533, i64 %idxprom37alteredBB, !dbg !86
  store i32 %532, i32* %arrayidx38alteredBB, align 4, !dbg !88
  store i32 1441476476, i32* %switchVar
  br label %loopEnd

originalBB130alteredBB:                           ; preds = %loopEntry
  %left.addr.reload = load volatile i32*, i32** %left.addr.reg2mem
  %549 = load i32, i32* %left.addr.reload, align 4, !dbg !89
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %549, i32* %i.reload, align 4, !dbg !91
  store i32 -1132879061, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB130alteredBB, %originalBB116alteredBB, %originalBB112alteredBB, %originalBB77alteredBB, %originalBB64alteredBB, %originalBB60alteredBB, %originalBBalteredBB, %for.inc, %for.body, %for.cond, %originalBBpart2132, %originalBB130, %while.end39, %originalBBpart2128, %originalBB116, %while.body32, %originalBBpart2114, %originalBB112, %while.cond29, %while.end28, %while.body21, %while.cond18, %while.end, %if.end, %originalBBpart2110, %originalBB77, %if.else, %originalBBpart275, %originalBB64, %if.then, %originalBBpart262, %originalBB60, %while.body, %land.end, %land.rhs, %while.cond, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i64 @merge_sort_and_count(i32* %arr, i32* %temp, i32 %left, i32 %right) #0 !dbg !119 {
entry:
  %.reg2mem8 = alloca i32
  %.reg2mem = alloca i32
  %arr.addr = alloca i32*, align 8
  %temp.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %inv_count = alloca i64, align 8
  %mid = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !122, metadata !DIExpression()), !dbg !123
  store i32* %temp, i32** %temp.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addr, metadata !124, metadata !DIExpression()), !dbg !125
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !126, metadata !DIExpression()), !dbg !127
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !128, metadata !DIExpression()), !dbg !129
  call void @llvm.dbg.declare(metadata i64* %inv_count, metadata !130, metadata !DIExpression()), !dbg !131
  store i64 0, i64* %inv_count, align 8, !dbg !131
  %0 = load i32, i32* %left.addr, align 4, !dbg !132
  store i32 %0, i32* %.reg2mem
  %1 = load i32, i32* %right.addr, align 4, !dbg !134
  store i32 %1, i32* %.reg2mem8
  %switchVar = alloca i32
  store i32 721137907, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 721137907, label %first
    i32 -1377014548, label %if.then
    i32 1303556525, label %if.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %.reload9 = load volatile i32, i32* %.reg2mem8
  %cmp = icmp slt i32 %.reload, %.reload9, !dbg !135
  %2 = select i1 %cmp, i32 -1377014548, i32 1303556525
  store i32 %2, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mid, metadata !136, metadata !DIExpression()), !dbg !138
  %3 = load i32, i32* %left.addr, align 4, !dbg !139
  %4 = load i32, i32* %right.addr, align 4, !dbg !140
  %5 = sub i32 0, %4
  %6 = sub i32 %3, %5
  %add = add nsw i32 %3, %4, !dbg !141
  %div = sdiv i32 %6, 2, !dbg !142
  store i32 %div, i32* %mid, align 4, !dbg !138
  %7 = load i32*, i32** %arr.addr, align 8, !dbg !143
  %8 = load i32*, i32** %temp.addr, align 8, !dbg !144
  %9 = load i32, i32* %left.addr, align 4, !dbg !145
  %10 = load i32, i32* %mid, align 4, !dbg !146
  %call = call i64 @merge_sort_and_count(i32* %7, i32* %8, i32 %9, i32 %10), !dbg !147
  %11 = load i64, i64* %inv_count, align 8, !dbg !148
  %12 = sub i64 0, %call
  %13 = sub i64 %11, %12
  %add1 = add nsw i64 %11, %call, !dbg !148
  store i64 %13, i64* %inv_count, align 8, !dbg !148
  %14 = load i32*, i32** %arr.addr, align 8, !dbg !149
  %15 = load i32*, i32** %temp.addr, align 8, !dbg !150
  %16 = load i32, i32* %mid, align 4, !dbg !151
  %17 = sub i32 0, 1
  %18 = sub i32 %16, %17
  %add2 = add nsw i32 %16, 1, !dbg !152
  %19 = load i32, i32* %right.addr, align 4, !dbg !153
  %call3 = call i64 @merge_sort_and_count(i32* %14, i32* %15, i32 %18, i32 %19), !dbg !154
  %20 = load i64, i64* %inv_count, align 8, !dbg !155
  %21 = add i64 %20, 3732112744570365861
  %22 = add i64 %21, %call3
  %23 = sub i64 %22, 3732112744570365861
  %add4 = add nsw i64 %20, %call3, !dbg !155
  store i64 %23, i64* %inv_count, align 8, !dbg !155
  %24 = load i32*, i32** %arr.addr, align 8, !dbg !156
  %25 = load i32*, i32** %temp.addr, align 8, !dbg !157
  %26 = load i32, i32* %left.addr, align 4, !dbg !158
  %27 = load i32, i32* %mid, align 4, !dbg !159
  %28 = load i32, i32* %right.addr, align 4, !dbg !160
  %call5 = call i64 @merge_and_count(i32* %24, i32* %25, i32 %26, i32 %27, i32 %28), !dbg !161
  %29 = load i64, i64* %inv_count, align 8, !dbg !162
  %30 = sub i64 0, %call5
  %31 = sub i64 %29, %30
  %add6 = add nsw i64 %29, %call5, !dbg !162
  store i64 %31, i64* %inv_count, align 8, !dbg !162
  store i32 1303556525, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %32 = load i64, i64* %inv_count, align 8, !dbg !163
  ret i64 %32, !dbg !164

loopEnd:                                          ; preds = %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !165 {
entry:
  %cmp7.reg2mem = alloca i1
  %tobool.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %temp = alloca i32*, align 8
  %i = alloca i32, align 4
  %inv_count = alloca i64, align 8
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !171, metadata !DIExpression()), !dbg !172
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !173, metadata !DIExpression()), !dbg !174
  %0 = load i32, i32* %argc.addr, align 4, !dbg !175
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1904514287, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar51 = load i32, i32* %switchVar
  switch i32 %switchVar51, label %switchDefault [
    i32 -1904514287, label %first
    i32 -790722789, label %if.then
    i32 -495452206, label %originalBB
    i32 -1904324367, label %originalBBpart2
    i32 -1230561307, label %if.end
    i32 951787470, label %originalBB16
    i32 -113342837, label %originalBBpart234
    i32 -678560630, label %lor.lhs.false
    i32 320354925, label %if.then5
    i32 -39595309, label %if.end6
    i32 -1722498010, label %originalBB36
    i32 204413251, label %originalBBpart238
    i32 1522937436, label %for.cond
    i32 1437487626, label %originalBB40
    i32 460909994, label %originalBBpart242
    i32 -1473489100, label %for.body
    i32 600323510, label %originalBB44
    i32 1331760301, label %originalBBpart249
    i32 -55812755, label %for.inc
    i32 751973495, label %for.end
    i32 -1536432632, label %return
    i32 370602298, label %originalBBalteredBB
    i32 967893539, label %originalBB16alteredBB
    i32 225758693, label %originalBB36alteredBB
    i32 1119389636, label %originalBB40alteredBB
    i32 -379628830, label %originalBB44alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !177
  %1 = select i1 %cmp, i32 -790722789, i32 -1230561307
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x.3
  %3 = load i32, i32* @y.4
  %4 = sub i32 %2, 2079293894
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 2079293894
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 -495452206, i32 370602298
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !178
  %17 = load i32, i32* @x.3
  %18 = load i32, i32* @y.4
  %19 = sub i32 %17, 1633653112
  %20 = sub i32 %19, 1
  %21 = add i32 %20, 1633653112
  %22 = sub i32 %17, 1
  %23 = mul i32 %17, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %18, 10
  %27 = and i1 %25, %26
  %28 = xor i1 %25, %26
  %29 = or i1 %27, %28
  %30 = or i1 %25, %26
  %31 = select i1 %29, i32 -1904324367, i32 370602298
  store i32 %31, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1536432632, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !180, metadata !DIExpression()), !dbg !181
  %32 = load i32, i32* @x.3
  %33 = load i32, i32* @y.4
  %34 = add i32 %32, 1110425628
  %35 = sub i32 %34, 1
  %36 = sub i32 %35, 1110425628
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
  %58 = select i1 %56, i32 951787470, i32 967893539
  store i32 %58, i32* %switchVar
  br label %loopEnd

originalBB16:                                     ; preds = %loopEntry
  %59 = load i32, i32* %argc.addr, align 4, !dbg !182
  %60 = sub i32 0, 1
  %61 = add i32 %59, %60
  %sub = sub nsw i32 %59, 1, !dbg !183
  store i32 %61, i32* %n, align 4, !dbg !181
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !184, metadata !DIExpression()), !dbg !185
  %62 = load i32, i32* %n, align 4, !dbg !186
  %conv = sext i32 %62 to i64, !dbg !186
  %mul = mul i64 %conv, 4, !dbg !187
  %call = call i8* @malloc(i64 %mul), !dbg !188
  %63 = bitcast i8* %call to i32*, !dbg !189
  store i32* %63, i32** %arr, align 8, !dbg !185
  call void @llvm.dbg.declare(metadata i32** %temp, metadata !190, metadata !DIExpression()), !dbg !191
  %64 = load i32, i32* %n, align 4, !dbg !192
  %conv1 = sext i32 %64 to i64, !dbg !192
  %mul2 = mul i64 %conv1, 4, !dbg !193
  %call3 = call i8* @malloc(i64 %mul2), !dbg !194
  %65 = bitcast i8* %call3 to i32*, !dbg !195
  store i32* %65, i32** %temp, align 8, !dbg !191
  %66 = load i32*, i32** %arr, align 8, !dbg !196
  %tobool = icmp ne i32* %66, null, !dbg !196
  store i1 %tobool, i1* %tobool.reg2mem
  %67 = load i32, i32* @x.3
  %68 = load i32, i32* @y.4
  %69 = add i32 %67, -1486793019
  %70 = sub i32 %69, 1
  %71 = sub i32 %70, -1486793019
  %72 = sub i32 %67, 1
  %73 = mul i32 %67, %71
  %74 = urem i32 %73, 2
  %75 = icmp eq i32 %74, 0
  %76 = icmp slt i32 %68, 10
  %77 = and i1 %75, %76
  %78 = xor i1 %75, %76
  %79 = or i1 %77, %78
  %80 = or i1 %75, %76
  %81 = select i1 %79, i32 -113342837, i32 967893539
  store i32 %81, i32* %switchVar
  br label %loopEnd

originalBBpart234:                                ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %82 = select i1 %tobool.reload, i32 -678560630, i32 320354925
  store i32 %82, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %83 = load i32*, i32** %temp, align 8, !dbg !198
  %tobool4 = icmp ne i32* %83, null, !dbg !198
  %84 = select i1 %tobool4, i32 -39595309, i32 320354925
  store i32 %84, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !199
  store i32 -1536432632, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !201, metadata !DIExpression()), !dbg !203
  %85 = load i32, i32* @x.3
  %86 = load i32, i32* @y.4
  %87 = sub i32 0, 1
  %88 = add i32 %85, %87
  %89 = sub i32 %85, 1
  %90 = mul i32 %85, %88
  %91 = urem i32 %90, 2
  %92 = icmp eq i32 %91, 0
  %93 = icmp slt i32 %86, 10
  %94 = and i1 %92, %93
  %95 = xor i1 %92, %93
  %96 = or i1 %94, %95
  %97 = or i1 %92, %93
  %98 = select i1 %96, i32 -1722498010, i32 225758693
  store i32 %98, i32* %switchVar
  br label %loopEnd

originalBB36:                                     ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !203
  %99 = load i32, i32* @x.3
  %100 = load i32, i32* @y.4
  %101 = sub i32 %99, 1816271139
  %102 = sub i32 %101, 1
  %103 = add i32 %102, 1816271139
  %104 = sub i32 %99, 1
  %105 = mul i32 %99, %103
  %106 = urem i32 %105, 2
  %107 = icmp eq i32 %106, 0
  %108 = icmp slt i32 %100, 10
  %109 = xor i1 %107, true
  %110 = xor i1 %108, true
  %111 = xor i1 false, true
  %112 = and i1 %109, false
  %113 = and i1 %107, %111
  %114 = and i1 %110, false
  %115 = and i1 %108, %111
  %116 = or i1 %112, %113
  %117 = or i1 %114, %115
  %118 = xor i1 %116, %117
  %119 = or i1 %109, %110
  %120 = xor i1 %119, true
  %121 = or i1 false, %111
  %122 = and i1 %120, %121
  %123 = or i1 %118, %122
  %124 = or i1 %107, %108
  %125 = select i1 %123, i32 204413251, i32 225758693
  store i32 %125, i32* %switchVar
  br label %loopEnd

originalBBpart238:                                ; preds = %loopEntry
  store i32 1522937436, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %126 = load i32, i32* @x.3
  %127 = load i32, i32* @y.4
  %128 = sub i32 %126, -720625491
  %129 = sub i32 %128, 1
  %130 = add i32 %129, -720625491
  %131 = sub i32 %126, 1
  %132 = mul i32 %126, %130
  %133 = urem i32 %132, 2
  %134 = icmp eq i32 %133, 0
  %135 = icmp slt i32 %127, 10
  %136 = and i1 %134, %135
  %137 = xor i1 %134, %135
  %138 = or i1 %136, %137
  %139 = or i1 %134, %135
  %140 = select i1 %138, i32 1437487626, i32 1119389636
  store i32 %140, i32* %switchVar
  br label %loopEnd

originalBB40:                                     ; preds = %loopEntry
  %141 = load i32, i32* %i, align 4, !dbg !204
  %142 = load i32, i32* %n, align 4, !dbg !206
  %cmp7 = icmp slt i32 %141, %142, !dbg !207
  store i1 %cmp7, i1* %cmp7.reg2mem
  %143 = load i32, i32* @x.3
  %144 = load i32, i32* @y.4
  %145 = sub i32 0, 1
  %146 = add i32 %143, %145
  %147 = sub i32 %143, 1
  %148 = mul i32 %143, %146
  %149 = urem i32 %148, 2
  %150 = icmp eq i32 %149, 0
  %151 = icmp slt i32 %144, 10
  %152 = xor i1 %150, true
  %153 = xor i1 %151, true
  %154 = xor i1 false, true
  %155 = and i1 %152, false
  %156 = and i1 %150, %154
  %157 = and i1 %153, false
  %158 = and i1 %151, %154
  %159 = or i1 %155, %156
  %160 = or i1 %157, %158
  %161 = xor i1 %159, %160
  %162 = or i1 %152, %153
  %163 = xor i1 %162, true
  %164 = or i1 false, %154
  %165 = and i1 %163, %164
  %166 = or i1 %161, %165
  %167 = or i1 %150, %151
  %168 = select i1 %166, i32 460909994, i32 1119389636
  store i32 %168, i32* %switchVar
  br label %loopEnd

originalBBpart242:                                ; preds = %loopEntry
  %cmp7.reload = load volatile i1, i1* %cmp7.reg2mem
  %169 = select i1 %cmp7.reload, i32 -1473489100, i32 751973495
  store i32 %169, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %170 = load i32, i32* @x.3
  %171 = load i32, i32* @y.4
  %172 = sub i32 %170, 1024093909
  %173 = sub i32 %172, 1
  %174 = add i32 %173, 1024093909
  %175 = sub i32 %170, 1
  %176 = mul i32 %170, %174
  %177 = urem i32 %176, 2
  %178 = icmp eq i32 %177, 0
  %179 = icmp slt i32 %171, 10
  %180 = and i1 %178, %179
  %181 = xor i1 %178, %179
  %182 = or i1 %180, %181
  %183 = or i1 %178, %179
  %184 = select i1 %182, i32 600323510, i32 -379628830
  store i32 %184, i32* %switchVar
  br label %loopEnd

originalBB44:                                     ; preds = %loopEntry
  %185 = load i8**, i8*** %argv.addr, align 8, !dbg !208
  %186 = load i32, i32* %i, align 4, !dbg !210
  %187 = sub i32 0, 1
  %188 = sub i32 %186, %187
  %add = add nsw i32 %186, 1, !dbg !211
  %idxprom = sext i32 %188 to i64, !dbg !208
  %arrayidx = getelementptr inbounds i8*, i8** %185, i64 %idxprom, !dbg !208
  %189 = load i8*, i8** %arrayidx, align 8, !dbg !208
  %call9 = call i32 @atoi(i8* %189), !dbg !212
  %190 = load i32*, i32** %arr, align 8, !dbg !213
  %191 = load i32, i32* %i, align 4, !dbg !214
  %idxprom10 = sext i32 %191 to i64, !dbg !213
  %arrayidx11 = getelementptr inbounds i32, i32* %190, i64 %idxprom10, !dbg !213
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !215
  %192 = load i32, i32* @x.3
  %193 = load i32, i32* @y.4
  %194 = sub i32 %192, 2134132350
  %195 = sub i32 %194, 1
  %196 = add i32 %195, 2134132350
  %197 = sub i32 %192, 1
  %198 = mul i32 %192, %196
  %199 = urem i32 %198, 2
  %200 = icmp eq i32 %199, 0
  %201 = icmp slt i32 %193, 10
  %202 = xor i1 %200, true
  %203 = xor i1 %201, true
  %204 = xor i1 false, true
  %205 = and i1 %202, false
  %206 = and i1 %200, %204
  %207 = and i1 %203, false
  %208 = and i1 %201, %204
  %209 = or i1 %205, %206
  %210 = or i1 %207, %208
  %211 = xor i1 %209, %210
  %212 = or i1 %202, %203
  %213 = xor i1 %212, true
  %214 = or i1 false, %204
  %215 = and i1 %213, %214
  %216 = or i1 %211, %215
  %217 = or i1 %200, %201
  %218 = select i1 %216, i32 1331760301, i32 -379628830
  store i32 %218, i32* %switchVar
  br label %loopEnd

originalBBpart249:                                ; preds = %loopEntry
  store i32 -55812755, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %219 = load i32, i32* %i, align 4, !dbg !216
  %220 = sub i32 %219, -1779619644
  %221 = add i32 %220, 1
  %222 = add i32 %221, -1779619644
  %inc = add nsw i32 %219, 1, !dbg !216
  store i32 %222, i32* %i, align 4, !dbg !216
  store i32 1522937436, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i64* %inv_count, metadata !217, metadata !DIExpression()), !dbg !218
  %223 = load i32*, i32** %arr, align 8, !dbg !219
  %224 = load i32*, i32** %temp, align 8, !dbg !220
  %225 = load i32, i32* %n, align 4, !dbg !221
  %226 = add i32 %225, -1605352894
  %227 = sub i32 %226, 1
  %228 = sub i32 %227, -1605352894
  %sub12 = sub nsw i32 %225, 1, !dbg !222
  %call13 = call i64 @merge_sort_and_count(i32* %223, i32* %224, i32 0, i32 %228), !dbg !223
  store i64 %call13, i64* %inv_count, align 8, !dbg !218
  %229 = load i64, i64* %inv_count, align 8, !dbg !224
  %conv14 = trunc i64 %229 to i32, !dbg !225
  store i32 %conv14, i32* @result, align 4, !dbg !226
  %230 = load i32*, i32** %arr, align 8, !dbg !227
  %231 = bitcast i32* %230 to i8*, !dbg !227
  call void @free(i8* %231), !dbg !228
  %232 = load i32*, i32** %temp, align 8, !dbg !229
  %233 = bitcast i32* %232 to i8*, !dbg !229
  call void @free(i8* %233), !dbg !230
  %call15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !231
  store i32 0, i32* %retval, align 4, !dbg !232
  store i32 -1536432632, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %234 = load i32, i32* %retval, align 4, !dbg !233
  ret i32 %234, !dbg !233

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !178
  store i32 -495452206, i32* %switchVar
  br label %loopEnd

originalBB16alteredBB:                            ; preds = %loopEntry
  %235 = load i32, i32* %argc.addr, align 4, !dbg !182
  %236 = sub i32 0, 1
  %237 = add i32 %235, %236
  %subalteredBB = sub nsw i32 %235, 1, !dbg !183
  store i32 %237, i32* %n, align 4, !dbg !181
  call void @llvm.dbg.declare(metadata !4, metadata !234, metadata !DIExpression()), !dbg !185
  %238 = load i32, i32* %n, align 4, !dbg !186
  %convalteredBB = sext i32 %238 to i64, !dbg !186
  %239 = sub i64 0, 4
  %240 = add i64 %convalteredBB, %239
  %_ = sub i64 %convalteredBB, 4
  %gen = mul i64 %240, 4
  %241 = sub i64 0, %convalteredBB
  %242 = add i64 0, %241
  %_17 = sub i64 0, %convalteredBB
  %243 = sub i64 %242, 6695160602129091797
  %244 = add i64 %243, 4
  %245 = add i64 %244, 6695160602129091797
  %gen18 = add i64 %242, 4
  %246 = add i64 0, 7924640998669902232
  %247 = sub i64 %246, %convalteredBB
  %248 = sub i64 %247, 7924640998669902232
  %_19 = sub i64 0, %convalteredBB
  %249 = sub i64 %248, -2834552262552577133
  %250 = add i64 %249, 4
  %251 = add i64 %250, -2834552262552577133
  %gen20 = add i64 %248, 4
  %252 = sub i64 0, -6276185133035386805
  %253 = sub i64 %252, %convalteredBB
  %254 = add i64 %253, -6276185133035386805
  %_21 = sub i64 0, %convalteredBB
  %255 = add i64 %254, 5125099513544023386
  %256 = add i64 %255, 4
  %257 = sub i64 %256, 5125099513544023386
  %gen22 = add i64 %254, 4
  %258 = add i64 %convalteredBB, 6860542529244343601
  %259 = sub i64 %258, 4
  %260 = sub i64 %259, 6860542529244343601
  %_23 = sub i64 %convalteredBB, 4
  %gen24 = mul i64 %260, 4
  %_25 = shl i64 %convalteredBB, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !187
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !188
  %261 = bitcast i8* %callalteredBB to i32*, !dbg !189
  store i32* %261, i32** %arr, align 8, !dbg !185
  call void @llvm.dbg.declare(metadata !4, metadata !240, metadata !DIExpression()), !dbg !191
  %262 = load i32, i32* %n, align 4, !dbg !192
  %conv1alteredBB = sext i32 %262 to i64, !dbg !192
  %263 = add i64 %conv1alteredBB, -5671644458036034423
  %264 = sub i64 %263, 4
  %265 = sub i64 %264, -5671644458036034423
  %_26 = sub i64 %conv1alteredBB, 4
  %gen27 = mul i64 %265, 4
  %_28 = shl i64 %conv1alteredBB, 4
  %266 = sub i64 %conv1alteredBB, 791831565310631752
  %267 = sub i64 %266, 4
  %268 = add i64 %267, 791831565310631752
  %_29 = sub i64 %conv1alteredBB, 4
  %gen30 = mul i64 %268, 4
  %269 = sub i64 0, -7874751594295782801
  %270 = sub i64 %269, %conv1alteredBB
  %271 = add i64 %270, -7874751594295782801
  %_31 = sub i64 0, %conv1alteredBB
  %272 = sub i64 0, %271
  %273 = sub i64 0, 4
  %274 = add i64 %272, %273
  %275 = sub i64 0, %274
  %gen32 = add i64 %271, 4
  %mul2alteredBB = mul i64 %conv1alteredBB, 4, !dbg !193
  %call3alteredBB = call i8* @malloc(i64 %mul2alteredBB), !dbg !194
  %276 = bitcast i8* %call3alteredBB to i32*, !dbg !195
  store i32* %276, i32** %temp, align 8, !dbg !191
  %277 = load i32*, i32** %arr, align 8, !dbg !196
  %toboolalteredBB = icmp ne i32* %277, null, !dbg !196
  store i32 951787470, i32* %switchVar
  br label %loopEnd

originalBB36alteredBB:                            ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !203
  store i32 -1722498010, i32* %switchVar
  br label %loopEnd

originalBB40alteredBB:                            ; preds = %loopEntry
  %278 = load i32, i32* %i, align 4, !dbg !204
  %279 = load i32, i32* %n, align 4, !dbg !206
  %cmp7alteredBB = icmp slt i32 %278, %279, !dbg !207
  store i32 1437487626, i32* %switchVar
  br label %loopEnd

originalBB44alteredBB:                            ; preds = %loopEntry
  %280 = load i8**, i8*** %argv.addr, align 8, !dbg !208
  %281 = load i32, i32* %i, align 4, !dbg !210
  %282 = add i32 %281, 1963394831
  %283 = sub i32 %282, 1
  %284 = sub i32 %283, 1963394831
  %_45 = sub i32 %281, 1
  %gen46 = mul i32 %284, 1
  %_47 = shl i32 %281, 1
  %285 = add i32 %281, 1596776816
  %286 = add i32 %285, 1
  %287 = sub i32 %286, 1596776816
  %addalteredBB = add nsw i32 %281, 1, !dbg !211
  %idxpromalteredBB = sext i32 %287 to i64, !dbg !208
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %280, i64 %idxpromalteredBB, !dbg !208
  %288 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !208
  %call9alteredBB = call i32 @atoi(i8* %288), !dbg !212
  %289 = load i32*, i32** %arr, align 8, !dbg !213
  %290 = load i32, i32* %i, align 4, !dbg !214
  %idxprom10alteredBB = sext i32 %290 to i64, !dbg !213
  %arrayidx11alteredBB = getelementptr inbounds i32, i32* %289, i64 %idxprom10alteredBB, !dbg !213
  store i32 %call9alteredBB, i32* %arrayidx11alteredBB, align 4, !dbg !215
  store i32 600323510, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB44alteredBB, %originalBB40alteredBB, %originalBB36alteredBB, %originalBB16alteredBB, %originalBBalteredBB, %for.end, %for.inc, %originalBBpart249, %originalBB44, %for.body, %originalBBpart242, %originalBB40, %for.cond, %originalBBpart238, %originalBB36, %if.end6, %if.then5, %lor.lhs.false, %originalBBpart234, %originalBB16, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/inversions.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/inversions.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "merge_and_count", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!17, !6, !6, !7, !7, !7}
!17 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!18 = !DILocalVariable(name: "arr", arg: 1, scope: !14, file: !9, line: 27, type: !6)
!19 = !DILocation(line: 27, column: 26, scope: !14)
!20 = !DILocalVariable(name: "temp", arg: 2, scope: !14, file: !9, line: 27, type: !6)
!21 = !DILocation(line: 27, column: 37, scope: !14)
!22 = !DILocalVariable(name: "left", arg: 3, scope: !14, file: !9, line: 27, type: !7)
!23 = !DILocation(line: 27, column: 49, scope: !14)
!24 = !DILocalVariable(name: "mid", arg: 4, scope: !14, file: !9, line: 27, type: !7)
!25 = !DILocation(line: 27, column: 59, scope: !14)
!26 = !DILocalVariable(name: "right", arg: 5, scope: !14, file: !9, line: 27, type: !7)
!27 = !DILocation(line: 27, column: 68, scope: !14)
!28 = !DILocalVariable(name: "i", scope: !14, file: !9, line: 28, type: !7)
!29 = !DILocation(line: 28, column: 9, scope: !14)
!30 = !DILocation(line: 28, column: 13, scope: !14)
!31 = !DILocalVariable(name: "j", scope: !14, file: !9, line: 29, type: !7)
!32 = !DILocation(line: 29, column: 9, scope: !14)
!33 = !DILocation(line: 29, column: 13, scope: !14)
!34 = !DILocation(line: 29, column: 17, scope: !14)
!35 = !DILocalVariable(name: "k", scope: !14, file: !9, line: 30, type: !7)
!36 = !DILocation(line: 30, column: 9, scope: !14)
!37 = !DILocation(line: 30, column: 13, scope: !14)
!38 = !DILocalVariable(name: "inv_count", scope: !14, file: !9, line: 31, type: !17)
!39 = !DILocation(line: 31, column: 10, scope: !14)
!40 = !DILocation(line: 33, column: 12, scope: !14)
!41 = !DILocation(line: 33, column: 17, scope: !14)
!42 = !DILocation(line: 33, column: 14, scope: !14)
!43 = !DILocation(line: 33, column: 24, scope: !14)
!44 = !DILocation(line: 33, column: 29, scope: !14)
!45 = !DILocation(line: 33, column: 26, scope: !14)
!46 = !DILocation(line: 34, column: 13, scope: !47)
!47 = distinct !DILexicalBlock(scope: !48, file: !9, line: 34, column: 13)
!48 = distinct !DILexicalBlock(scope: !14, file: !9, line: 33, column: 36)
!49 = !DILocation(line: 34, column: 17, scope: !47)
!50 = !DILocation(line: 34, column: 23, scope: !47)
!51 = !DILocation(line: 34, column: 27, scope: !47)
!52 = !DILocation(line: 34, column: 20, scope: !47)
!53 = !DILocation(line: 35, column: 25, scope: !54)
!54 = distinct !DILexicalBlock(scope: !47, file: !9, line: 34, column: 31)
!55 = !DILocation(line: 35, column: 30, scope: !54)
!56 = !DILocation(line: 35, column: 13, scope: !54)
!57 = !DILocation(line: 35, column: 19, scope: !54)
!58 = !DILocation(line: 35, column: 23, scope: !54)
!59 = !DILocation(line: 37, column: 25, scope: !60)
!60 = distinct !DILexicalBlock(scope: !47, file: !9, line: 36, column: 16)
!61 = !DILocation(line: 37, column: 30, scope: !60)
!62 = !DILocation(line: 37, column: 13, scope: !60)
!63 = !DILocation(line: 37, column: 19, scope: !60)
!64 = !DILocation(line: 37, column: 23, scope: !60)
!65 = !DILocation(line: 38, column: 27, scope: !60)
!66 = !DILocation(line: 38, column: 33, scope: !60)
!67 = !DILocation(line: 38, column: 31, scope: !60)
!68 = !DILocation(line: 38, column: 35, scope: !60)
!69 = !DILocation(line: 38, column: 26, scope: !60)
!70 = !DILocation(line: 38, column: 23, scope: !60)
!71 = !DILocation(line: 42, column: 12, scope: !14)
!72 = !DILocation(line: 42, column: 17, scope: !14)
!73 = !DILocation(line: 42, column: 14, scope: !14)
!74 = !DILocation(line: 43, column: 21, scope: !75)
!75 = distinct !DILexicalBlock(scope: !14, file: !9, line: 42, column: 22)
!76 = !DILocation(line: 43, column: 26, scope: !75)
!77 = !DILocation(line: 43, column: 9, scope: !75)
!78 = !DILocation(line: 43, column: 15, scope: !75)
!79 = !DILocation(line: 43, column: 19, scope: !75)
!80 = !DILocation(line: 45, column: 12, scope: !14)
!81 = !DILocation(line: 45, column: 17, scope: !14)
!82 = !DILocation(line: 45, column: 14, scope: !14)
!83 = !DILocation(line: 46, column: 21, scope: !84)
!84 = distinct !DILexicalBlock(scope: !14, file: !9, line: 45, column: 24)
!85 = !DILocation(line: 46, column: 26, scope: !84)
!86 = !DILocation(line: 46, column: 9, scope: !84)
!87 = !DILocation(line: 46, column: 15, scope: !84)
!88 = !DILocation(line: 46, column: 19, scope: !84)
!89 = !DILocation(line: 49, column: 14, scope: !90)
!90 = distinct !DILexicalBlock(scope: !14, file: !9, line: 49, column: 5)
!91 = !DILocation(line: 49, column: 12, scope: !90)
!92 = !DILocation(line: 49, column: 20, scope: !93)
!93 = distinct !DILexicalBlock(scope: !90, file: !9, line: 49, column: 5)
!94 = !DILocation(line: 49, column: 25, scope: !93)
!95 = !DILocation(line: 49, column: 22, scope: !93)
!96 = !DILocation(line: 50, column: 18, scope: !97)
!97 = distinct !DILexicalBlock(scope: !93, file: !9, line: 49, column: 37)
!98 = !DILocation(line: 50, column: 23, scope: !97)
!99 = !DILocation(line: 50, column: 9, scope: !97)
!100 = !DILocation(line: 50, column: 13, scope: !97)
!101 = !DILocation(line: 50, column: 16, scope: !97)
!102 = !DILocation(line: 49, column: 33, scope: !93)
!103 = !DILocation(line: 53, column: 12, scope: !14)
!104 = !DILocation(line: 53, column: 5, scope: !14)
!105 = !DILocalVariable(name: "arr", arg: 1, scope: !106, file: !9, line: 27, type: !6)
!106 = distinct !DISubprogram(name: "merge_and_count", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !107, retainedNodes: !4)
!107 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !108, splitDebugInlining: false, nameTableKind: None)
!108 = !{!109}
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(name: "result", scope: !107, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!111 = !DILocalVariable(name: "temp", arg: 2, scope: !106, file: !9, line: 27, type: !6)
!112 = !DILocalVariable(name: "left", arg: 3, scope: !106, file: !9, line: 27, type: !7)
!113 = !DILocalVariable(name: "mid", arg: 4, scope: !106, file: !9, line: 27, type: !7)
!114 = !DILocalVariable(name: "right", arg: 5, scope: !106, file: !9, line: 27, type: !7)
!115 = !DILocalVariable(name: "i", scope: !106, file: !9, line: 28, type: !7)
!116 = !DILocalVariable(name: "j", scope: !106, file: !9, line: 29, type: !7)
!117 = !DILocalVariable(name: "k", scope: !106, file: !9, line: 30, type: !7)
!118 = !DILocalVariable(name: "inv_count", scope: !106, file: !9, line: 31, type: !17)
!119 = distinct !DISubprogram(name: "merge_sort_and_count", scope: !9, file: !9, line: 56, type: !120, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!120 = !DISubroutineType(types: !121)
!121 = !{!17, !6, !6, !7, !7}
!122 = !DILocalVariable(name: "arr", arg: 1, scope: !119, file: !9, line: 56, type: !6)
!123 = !DILocation(line: 56, column: 31, scope: !119)
!124 = !DILocalVariable(name: "temp", arg: 2, scope: !119, file: !9, line: 56, type: !6)
!125 = !DILocation(line: 56, column: 42, scope: !119)
!126 = !DILocalVariable(name: "left", arg: 3, scope: !119, file: !9, line: 56, type: !7)
!127 = !DILocation(line: 56, column: 54, scope: !119)
!128 = !DILocalVariable(name: "right", arg: 4, scope: !119, file: !9, line: 56, type: !7)
!129 = !DILocation(line: 56, column: 64, scope: !119)
!130 = !DILocalVariable(name: "inv_count", scope: !119, file: !9, line: 57, type: !17)
!131 = !DILocation(line: 57, column: 10, scope: !119)
!132 = !DILocation(line: 58, column: 9, scope: !133)
!133 = distinct !DILexicalBlock(scope: !119, file: !9, line: 58, column: 9)
!134 = !DILocation(line: 58, column: 16, scope: !133)
!135 = !DILocation(line: 58, column: 14, scope: !133)
!136 = !DILocalVariable(name: "mid", scope: !137, file: !9, line: 59, type: !7)
!137 = distinct !DILexicalBlock(scope: !133, file: !9, line: 58, column: 23)
!138 = !DILocation(line: 59, column: 13, scope: !137)
!139 = !DILocation(line: 59, column: 20, scope: !137)
!140 = !DILocation(line: 59, column: 27, scope: !137)
!141 = !DILocation(line: 59, column: 25, scope: !137)
!142 = !DILocation(line: 59, column: 34, scope: !137)
!143 = !DILocation(line: 61, column: 43, scope: !137)
!144 = !DILocation(line: 61, column: 48, scope: !137)
!145 = !DILocation(line: 61, column: 54, scope: !137)
!146 = !DILocation(line: 61, column: 60, scope: !137)
!147 = !DILocation(line: 61, column: 22, scope: !137)
!148 = !DILocation(line: 61, column: 19, scope: !137)
!149 = !DILocation(line: 62, column: 43, scope: !137)
!150 = !DILocation(line: 62, column: 48, scope: !137)
!151 = !DILocation(line: 62, column: 54, scope: !137)
!152 = !DILocation(line: 62, column: 58, scope: !137)
!153 = !DILocation(line: 62, column: 63, scope: !137)
!154 = !DILocation(line: 62, column: 22, scope: !137)
!155 = !DILocation(line: 62, column: 19, scope: !137)
!156 = !DILocation(line: 63, column: 38, scope: !137)
!157 = !DILocation(line: 63, column: 43, scope: !137)
!158 = !DILocation(line: 63, column: 49, scope: !137)
!159 = !DILocation(line: 63, column: 55, scope: !137)
!160 = !DILocation(line: 63, column: 60, scope: !137)
!161 = !DILocation(line: 63, column: 22, scope: !137)
!162 = !DILocation(line: 63, column: 19, scope: !137)
!163 = !DILocation(line: 65, column: 12, scope: !119)
!164 = !DILocation(line: 65, column: 5, scope: !119)
!165 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 68, type: !166, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!166 = !DISubroutineType(types: !167)
!167 = !{!7, !7, !168}
!168 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !169, size: 64)
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 64)
!170 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!171 = !DILocalVariable(name: "argc", arg: 1, scope: !165, file: !9, line: 68, type: !7)
!172 = !DILocation(line: 68, column: 14, scope: !165)
!173 = !DILocalVariable(name: "argv", arg: 2, scope: !165, file: !9, line: 68, type: !168)
!174 = !DILocation(line: 68, column: 26, scope: !165)
!175 = !DILocation(line: 69, column: 9, scope: !176)
!176 = distinct !DILexicalBlock(scope: !165, file: !9, line: 69, column: 9)
!177 = !DILocation(line: 69, column: 14, scope: !176)
!178 = !DILocation(line: 70, column: 9, scope: !179)
!179 = distinct !DILexicalBlock(scope: !176, file: !9, line: 69, column: 20)
!180 = !DILocalVariable(name: "n", scope: !165, file: !9, line: 73, type: !7)
!181 = !DILocation(line: 73, column: 9, scope: !165)
!182 = !DILocation(line: 73, column: 13, scope: !165)
!183 = !DILocation(line: 73, column: 18, scope: !165)
!184 = !DILocalVariable(name: "arr", scope: !165, file: !9, line: 74, type: !6)
!185 = !DILocation(line: 74, column: 10, scope: !165)
!186 = !DILocation(line: 74, column: 30, scope: !165)
!187 = !DILocation(line: 74, column: 32, scope: !165)
!188 = !DILocation(line: 74, column: 23, scope: !165)
!189 = !DILocation(line: 74, column: 16, scope: !165)
!190 = !DILocalVariable(name: "temp", scope: !165, file: !9, line: 75, type: !6)
!191 = !DILocation(line: 75, column: 10, scope: !165)
!192 = !DILocation(line: 75, column: 31, scope: !165)
!193 = !DILocation(line: 75, column: 33, scope: !165)
!194 = !DILocation(line: 75, column: 24, scope: !165)
!195 = !DILocation(line: 75, column: 17, scope: !165)
!196 = !DILocation(line: 76, column: 10, scope: !197)
!197 = distinct !DILexicalBlock(scope: !165, file: !9, line: 76, column: 9)
!198 = !DILocation(line: 76, column: 18, scope: !197)
!199 = !DILocation(line: 77, column: 9, scope: !200)
!200 = distinct !DILexicalBlock(scope: !197, file: !9, line: 76, column: 24)
!201 = !DILocalVariable(name: "i", scope: !202, file: !9, line: 80, type: !7)
!202 = distinct !DILexicalBlock(scope: !165, file: !9, line: 80, column: 5)
!203 = !DILocation(line: 80, column: 14, scope: !202)
!204 = !DILocation(line: 80, column: 21, scope: !205)
!205 = distinct !DILexicalBlock(scope: !202, file: !9, line: 80, column: 5)
!206 = !DILocation(line: 80, column: 25, scope: !205)
!207 = !DILocation(line: 80, column: 23, scope: !205)
!208 = !DILocation(line: 81, column: 23, scope: !209)
!209 = distinct !DILexicalBlock(scope: !205, file: !9, line: 80, column: 33)
!210 = !DILocation(line: 81, column: 28, scope: !209)
!211 = !DILocation(line: 81, column: 30, scope: !209)
!212 = !DILocation(line: 81, column: 18, scope: !209)
!213 = !DILocation(line: 81, column: 9, scope: !209)
!214 = !DILocation(line: 81, column: 13, scope: !209)
!215 = !DILocation(line: 81, column: 16, scope: !209)
!216 = !DILocation(line: 80, column: 28, scope: !205)
!217 = !DILocalVariable(name: "inv_count", scope: !165, file: !9, line: 84, type: !17)
!218 = !DILocation(line: 84, column: 10, scope: !165)
!219 = !DILocation(line: 84, column: 43, scope: !165)
!220 = !DILocation(line: 84, column: 48, scope: !165)
!221 = !DILocation(line: 84, column: 57, scope: !165)
!222 = !DILocation(line: 84, column: 59, scope: !165)
!223 = !DILocation(line: 84, column: 22, scope: !165)
!224 = !DILocation(line: 86, column: 19, scope: !165)
!225 = !DILocation(line: 86, column: 14, scope: !165)
!226 = !DILocation(line: 86, column: 12, scope: !165)
!227 = !DILocation(line: 88, column: 10, scope: !165)
!228 = !DILocation(line: 88, column: 5, scope: !165)
!229 = !DILocation(line: 89, column: 10, scope: !165)
!230 = !DILocation(line: 89, column: 5, scope: !165)
!231 = !DILocation(line: 91, column: 5, scope: !165)
!232 = !DILocation(line: 92, column: 5, scope: !165)
!233 = !DILocation(line: 93, column: 1, scope: !165)
!234 = !DILocalVariable(name: "arr", scope: !235, file: !9, line: 74, type: !6)
!235 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 68, type: !166, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !236, retainedNodes: !4)
!236 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !237, splitDebugInlining: false, nameTableKind: None)
!237 = !{!238}
!238 = !DIGlobalVariableExpression(var: !239, expr: !DIExpression())
!239 = distinct !DIGlobalVariable(name: "result", scope: !236, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!240 = !DILocalVariable(name: "temp", scope: !235, file: !9, line: 75, type: !6)

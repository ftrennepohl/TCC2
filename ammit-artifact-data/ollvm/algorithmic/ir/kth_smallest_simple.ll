; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c"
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
  %2 = sub i32 %0, 210979396
  %3 = sub i32 %2, 1
  %4 = add i32 %3, 210979396
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem2
  %switchVar = alloca i32
  store i32 -740317326, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -740317326, label %first
    i32 -2100691089, label %originalBB
    i32 -1058087803, label %originalBBpart2
    i32 -1437888274, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload3 = load volatile i1, i1* %.reg2mem2
  %10 = and i1 %.reload, %.reload3
  %11 = xor i1 %.reload, %.reload3
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload3
  %14 = select i1 %12, i32 -2100691089, i32 -1437888274
  store i32 %14, i32* %switchVar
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
  %15 = load i32*, i32** %a.addr, align 8, !dbg !23
  %16 = load i32, i32* %15, align 4, !dbg !24
  store i32 %16, i32* %tmp, align 4, !dbg !22
  %17 = load i32*, i32** %b.addr, align 8, !dbg !25
  %18 = load i32, i32* %17, align 4, !dbg !26
  %19 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %18, i32* %19, align 4, !dbg !28
  %20 = load i32, i32* %tmp, align 4, !dbg !29
  %21 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %20, i32* %21, align 4, !dbg !31
  %22 = load i32, i32* @x
  %23 = load i32, i32* @y
  %24 = sub i32 %22, -1583133247
  %25 = sub i32 %24, 1
  %26 = add i32 %25, -1583133247
  %27 = sub i32 %22, 1
  %28 = mul i32 %22, %26
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %23, 10
  %32 = and i1 %30, %31
  %33 = xor i1 %30, %31
  %34 = or i1 %32, %33
  %35 = or i1 %30, %31
  %36 = select i1 %34, i32 -1058087803, i32 -1437888274
  store i32 %36, i32* %switchVar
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
  %37 = load i32*, i32** %a.addralteredBB, align 8, !dbg !23
  %38 = load i32, i32* %37, align 4, !dbg !24
  store i32 %38, i32* %tmpalteredBB, align 4, !dbg !22
  %39 = load i32*, i32** %b.addralteredBB, align 8, !dbg !25
  %40 = load i32, i32* %39, align 4, !dbg !26
  %41 = load i32*, i32** %a.addralteredBB, align 8, !dbg !27
  store i32 %40, i32* %41, align 4, !dbg !28
  %42 = load i32, i32* %tmpalteredBB, align 4, !dbg !29
  %43 = load i32*, i32** %b.addralteredBB, align 8, !dbg !30
  store i32 %42, i32* %43, align 4, !dbg !31
  store i32 -2100691089, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @bubble_sort(i32* %arr, i32 %n) #0 !dbg !41 {
entry:
  %cmp8.reg2mem = alloca i1
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !44, metadata !DIExpression()), !dbg !45
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !46, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.declare(metadata i32* %i, metadata !48, metadata !DIExpression()), !dbg !50
  store i32 0, i32* %i, align 4, !dbg !50
  %switchVar = alloca i32
  store i32 336790648, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar33 = load i32, i32* %switchVar
  switch i32 %switchVar33, label %switchDefault [
    i32 336790648, label %for.cond
    i32 855393760, label %for.body
    i32 -2048339397, label %originalBB
    i32 -648678163, label %originalBBpart2
    i32 2117773982, label %for.cond1
    i32 -1143584881, label %for.body5
    i32 -691278431, label %originalBB17
    i32 -1515581016, label %originalBBpart219
    i32 247477563, label %if.then
    i32 -1812499903, label %originalBB21
    i32 -1447721390, label %originalBBpart227
    i32 -602540915, label %if.end
    i32 -898885792, label %for.inc
    i32 688620084, label %for.end
    i32 1790209236, label %originalBB29
    i32 -1141397020, label %originalBBpart231
    i32 1780730061, label %for.inc14
    i32 -946200791, label %for.end16
    i32 1777248587, label %originalBBalteredBB
    i32 369781340, label %originalBB17alteredBB
    i32 -516893448, label %originalBB21alteredBB
    i32 -845845739, label %originalBB29alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %0 = load i32, i32* %i, align 4, !dbg !51
  %1 = load i32, i32* %n.addr, align 4, !dbg !53
  %2 = sub i32 %1, -2078450154
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -2078450154
  %sub = sub nsw i32 %1, 1, !dbg !54
  %cmp = icmp slt i32 %0, %4, !dbg !55
  %5 = select i1 %cmp, i32 855393760, i32 -946200791
  store i32 %5, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !56, metadata !DIExpression()), !dbg !59
  %6 = load i32, i32* @x.1
  %7 = load i32, i32* @y.2
  %8 = sub i32 %6, -1716839654
  %9 = sub i32 %8, 1
  %10 = add i32 %9, -1716839654
  %11 = sub i32 %6, 1
  %12 = mul i32 %6, %10
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %7, 10
  %16 = and i1 %14, %15
  %17 = xor i1 %14, %15
  %18 = or i1 %16, %17
  %19 = or i1 %14, %15
  %20 = select i1 %18, i32 -2048339397, i32 1777248587
  store i32 %20, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %j, align 4, !dbg !59
  %21 = load i32, i32* @x.1
  %22 = load i32, i32* @y.2
  %23 = add i32 %21, 662368676
  %24 = sub i32 %23, 1
  %25 = sub i32 %24, 662368676
  %26 = sub i32 %21, 1
  %27 = mul i32 %21, %25
  %28 = urem i32 %27, 2
  %29 = icmp eq i32 %28, 0
  %30 = icmp slt i32 %22, 10
  %31 = and i1 %29, %30
  %32 = xor i1 %29, %30
  %33 = or i1 %31, %32
  %34 = or i1 %29, %30
  %35 = select i1 %33, i32 -648678163, i32 1777248587
  store i32 %35, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 2117773982, i32* %switchVar
  br label %loopEnd

for.cond1:                                        ; preds = %loopEntry
  %36 = load i32, i32* %j, align 4, !dbg !60
  %37 = load i32, i32* %n.addr, align 4, !dbg !62
  %38 = load i32, i32* %i, align 4, !dbg !63
  %39 = sub i32 %37, 116363316
  %40 = sub i32 %39, %38
  %41 = add i32 %40, 116363316
  %sub2 = sub nsw i32 %37, %38, !dbg !64
  %42 = sub i32 %41, 70203365
  %43 = sub i32 %42, 1
  %44 = add i32 %43, 70203365
  %sub3 = sub nsw i32 %41, 1, !dbg !65
  %cmp4 = icmp slt i32 %36, %44, !dbg !66
  %45 = select i1 %cmp4, i32 -1143584881, i32 688620084
  store i32 %45, i32* %switchVar
  br label %loopEnd

for.body5:                                        ; preds = %loopEntry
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
  %59 = select i1 %57, i32 -691278431, i32 369781340
  store i32 %59, i32* %switchVar
  br label %loopEnd

originalBB17:                                     ; preds = %loopEntry
  %60 = load i32*, i32** %arr.addr, align 8, !dbg !67
  %61 = load i32, i32* %j, align 4, !dbg !70
  %idxprom = sext i32 %61 to i64, !dbg !67
  %arrayidx = getelementptr inbounds i32, i32* %60, i64 %idxprom, !dbg !67
  %62 = load i32, i32* %arrayidx, align 4, !dbg !67
  %63 = load i32*, i32** %arr.addr, align 8, !dbg !71
  %64 = load i32, i32* %j, align 4, !dbg !72
  %65 = sub i32 0, 1
  %66 = sub i32 %64, %65
  %add = add nsw i32 %64, 1, !dbg !73
  %idxprom6 = sext i32 %66 to i64, !dbg !71
  %arrayidx7 = getelementptr inbounds i32, i32* %63, i64 %idxprom6, !dbg !71
  %67 = load i32, i32* %arrayidx7, align 4, !dbg !71
  %cmp8 = icmp sgt i32 %62, %67, !dbg !74
  store i1 %cmp8, i1* %cmp8.reg2mem
  %68 = load i32, i32* @x.1
  %69 = load i32, i32* @y.2
  %70 = sub i32 0, 1
  %71 = add i32 %68, %70
  %72 = sub i32 %68, 1
  %73 = mul i32 %68, %71
  %74 = urem i32 %73, 2
  %75 = icmp eq i32 %74, 0
  %76 = icmp slt i32 %69, 10
  %77 = xor i1 %75, true
  %78 = xor i1 %76, true
  %79 = xor i1 true, true
  %80 = and i1 %77, true
  %81 = and i1 %75, %79
  %82 = and i1 %78, true
  %83 = and i1 %76, %79
  %84 = or i1 %80, %81
  %85 = or i1 %82, %83
  %86 = xor i1 %84, %85
  %87 = or i1 %77, %78
  %88 = xor i1 %87, true
  %89 = or i1 true, %79
  %90 = and i1 %88, %89
  %91 = or i1 %86, %90
  %92 = or i1 %75, %76
  %93 = select i1 %91, i32 -1515581016, i32 369781340
  store i32 %93, i32* %switchVar
  br label %loopEnd

originalBBpart219:                                ; preds = %loopEntry
  %cmp8.reload = load volatile i1, i1* %cmp8.reg2mem
  %94 = select i1 %cmp8.reload, i32 247477563, i32 -602540915
  store i32 %94, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %95 = load i32, i32* @x.1
  %96 = load i32, i32* @y.2
  %97 = add i32 %95, -1473572771
  %98 = sub i32 %97, 1
  %99 = sub i32 %98, -1473572771
  %100 = sub i32 %95, 1
  %101 = mul i32 %95, %99
  %102 = urem i32 %101, 2
  %103 = icmp eq i32 %102, 0
  %104 = icmp slt i32 %96, 10
  %105 = xor i1 %103, true
  %106 = xor i1 %104, true
  %107 = xor i1 false, true
  %108 = and i1 %105, false
  %109 = and i1 %103, %107
  %110 = and i1 %106, false
  %111 = and i1 %104, %107
  %112 = or i1 %108, %109
  %113 = or i1 %110, %111
  %114 = xor i1 %112, %113
  %115 = or i1 %105, %106
  %116 = xor i1 %115, true
  %117 = or i1 false, %107
  %118 = and i1 %116, %117
  %119 = or i1 %114, %118
  %120 = or i1 %103, %104
  %121 = select i1 %119, i32 -1812499903, i32 -516893448
  store i32 %121, i32* %switchVar
  br label %loopEnd

originalBB21:                                     ; preds = %loopEntry
  %122 = load i32*, i32** %arr.addr, align 8, !dbg !75
  %123 = load i32, i32* %j, align 4, !dbg !77
  %idxprom9 = sext i32 %123 to i64, !dbg !75
  %arrayidx10 = getelementptr inbounds i32, i32* %122, i64 %idxprom9, !dbg !75
  %124 = load i32*, i32** %arr.addr, align 8, !dbg !78
  %125 = load i32, i32* %j, align 4, !dbg !79
  %126 = sub i32 0, 1
  %127 = sub i32 %125, %126
  %add11 = add nsw i32 %125, 1, !dbg !80
  %idxprom12 = sext i32 %127 to i64, !dbg !78
  %arrayidx13 = getelementptr inbounds i32, i32* %124, i64 %idxprom12, !dbg !78
  call void @swap(i32* %arrayidx10, i32* %arrayidx13), !dbg !81
  %128 = load i32, i32* @x.1
  %129 = load i32, i32* @y.2
  %130 = add i32 %128, 1828859483
  %131 = sub i32 %130, 1
  %132 = sub i32 %131, 1828859483
  %133 = sub i32 %128, 1
  %134 = mul i32 %128, %132
  %135 = urem i32 %134, 2
  %136 = icmp eq i32 %135, 0
  %137 = icmp slt i32 %129, 10
  %138 = xor i1 %136, true
  %139 = xor i1 %137, true
  %140 = xor i1 false, true
  %141 = and i1 %138, false
  %142 = and i1 %136, %140
  %143 = and i1 %139, false
  %144 = and i1 %137, %140
  %145 = or i1 %141, %142
  %146 = or i1 %143, %144
  %147 = xor i1 %145, %146
  %148 = or i1 %138, %139
  %149 = xor i1 %148, true
  %150 = or i1 false, %140
  %151 = and i1 %149, %150
  %152 = or i1 %147, %151
  %153 = or i1 %136, %137
  %154 = select i1 %152, i32 -1447721390, i32 -516893448
  store i32 %154, i32* %switchVar
  br label %loopEnd

originalBBpart227:                                ; preds = %loopEntry
  store i32 -602540915, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 -898885792, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %155 = load i32, i32* %j, align 4, !dbg !82
  %156 = sub i32 0, %155
  %157 = sub i32 0, 1
  %158 = add i32 %156, %157
  %159 = sub i32 0, %158
  %inc = add nsw i32 %155, 1, !dbg !82
  store i32 %159, i32* %j, align 4, !dbg !82
  store i32 2117773982, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %160 = load i32, i32* @x.1
  %161 = load i32, i32* @y.2
  %162 = sub i32 %160, 259102838
  %163 = sub i32 %162, 1
  %164 = add i32 %163, 259102838
  %165 = sub i32 %160, 1
  %166 = mul i32 %160, %164
  %167 = urem i32 %166, 2
  %168 = icmp eq i32 %167, 0
  %169 = icmp slt i32 %161, 10
  %170 = xor i1 %168, true
  %171 = xor i1 %169, true
  %172 = xor i1 false, true
  %173 = and i1 %170, false
  %174 = and i1 %168, %172
  %175 = and i1 %171, false
  %176 = and i1 %169, %172
  %177 = or i1 %173, %174
  %178 = or i1 %175, %176
  %179 = xor i1 %177, %178
  %180 = or i1 %170, %171
  %181 = xor i1 %180, true
  %182 = or i1 false, %172
  %183 = and i1 %181, %182
  %184 = or i1 %179, %183
  %185 = or i1 %168, %169
  %186 = select i1 %184, i32 1790209236, i32 -845845739
  store i32 %186, i32* %switchVar
  br label %loopEnd

originalBB29:                                     ; preds = %loopEntry
  %187 = load i32, i32* @x.1
  %188 = load i32, i32* @y.2
  %189 = sub i32 %187, 345871815
  %190 = sub i32 %189, 1
  %191 = add i32 %190, 345871815
  %192 = sub i32 %187, 1
  %193 = mul i32 %187, %191
  %194 = urem i32 %193, 2
  %195 = icmp eq i32 %194, 0
  %196 = icmp slt i32 %188, 10
  %197 = and i1 %195, %196
  %198 = xor i1 %195, %196
  %199 = or i1 %197, %198
  %200 = or i1 %195, %196
  %201 = select i1 %199, i32 -1141397020, i32 -845845739
  store i32 %201, i32* %switchVar
  br label %loopEnd

originalBBpart231:                                ; preds = %loopEntry
  store i32 1780730061, i32* %switchVar
  br label %loopEnd

for.inc14:                                        ; preds = %loopEntry
  %202 = load i32, i32* %i, align 4, !dbg !83
  %203 = sub i32 %202, -1494849776
  %204 = add i32 %203, 1
  %205 = add i32 %204, -1494849776
  %inc15 = add nsw i32 %202, 1, !dbg !83
  store i32 %205, i32* %i, align 4, !dbg !83
  store i32 336790648, i32* %switchVar
  br label %loopEnd

for.end16:                                        ; preds = %loopEntry
  ret void, !dbg !84

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %j, align 4, !dbg !59
  store i32 -2048339397, i32* %switchVar
  br label %loopEnd

originalBB17alteredBB:                            ; preds = %loopEntry
  %206 = load i32*, i32** %arr.addr, align 8, !dbg !67
  %207 = load i32, i32* %j, align 4, !dbg !70
  %idxpromalteredBB = sext i32 %207 to i64, !dbg !67
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %206, i64 %idxpromalteredBB, !dbg !67
  %208 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !67
  %209 = load i32*, i32** %arr.addr, align 8, !dbg !71
  %210 = load i32, i32* %j, align 4, !dbg !72
  %211 = sub i32 0, %210
  %212 = sub i32 0, 1
  %213 = add i32 %211, %212
  %214 = sub i32 0, %213
  %addalteredBB = add nsw i32 %210, 1, !dbg !73
  %idxprom6alteredBB = sext i32 %214 to i64, !dbg !71
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %209, i64 %idxprom6alteredBB, !dbg !71
  %215 = load i32, i32* %arrayidx7alteredBB, align 4, !dbg !71
  %cmp8alteredBB = icmp sgt i32 %208, %215, !dbg !74
  store i32 -691278431, i32* %switchVar
  br label %loopEnd

originalBB21alteredBB:                            ; preds = %loopEntry
  %216 = load i32*, i32** %arr.addr, align 8, !dbg !75
  %217 = load i32, i32* %j, align 4, !dbg !77
  %idxprom9alteredBB = sext i32 %217 to i64, !dbg !75
  %arrayidx10alteredBB = getelementptr inbounds i32, i32* %216, i64 %idxprom9alteredBB, !dbg !75
  %218 = load i32*, i32** %arr.addr, align 8, !dbg !78
  %219 = load i32, i32* %j, align 4, !dbg !79
  %220 = add i32 %219, -1137128015
  %221 = sub i32 %220, 1
  %222 = sub i32 %221, -1137128015
  %_ = sub i32 %219, 1
  %gen = mul i32 %222, 1
  %_22 = shl i32 %219, 1
  %_23 = shl i32 %219, 1
  %223 = sub i32 0, -1601021145
  %224 = sub i32 %223, %219
  %225 = add i32 %224, -1601021145
  %_24 = sub i32 0, %219
  %226 = sub i32 %225, 1092723868
  %227 = add i32 %226, 1
  %228 = add i32 %227, 1092723868
  %gen25 = add i32 %225, 1
  %229 = sub i32 0, 1
  %230 = sub i32 %219, %229
  %add11alteredBB = add nsw i32 %219, 1, !dbg !80
  %idxprom12alteredBB = sext i32 %230 to i64, !dbg !78
  %arrayidx13alteredBB = getelementptr inbounds i32, i32* %218, i64 %idxprom12alteredBB, !dbg !78
  call void @swap(i32* %arrayidx10alteredBB, i32* %arrayidx13alteredBB), !dbg !81
  store i32 -1812499903, i32* %switchVar
  br label %loopEnd

originalBB29alteredBB:                            ; preds = %loopEntry
  store i32 1790209236, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB29alteredBB, %originalBB21alteredBB, %originalBB17alteredBB, %originalBBalteredBB, %for.inc14, %originalBBpart231, %originalBB29, %for.end, %for.inc, %if.end, %originalBBpart227, %originalBB21, %if.then, %originalBBpart219, %originalBB17, %for.body5, %for.cond1, %originalBBpart2, %originalBB, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !85 {
entry:
  %tobool.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %kth.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %arr.reg2mem = alloca i32**
  %n.reg2mem = alloca i32*
  %k.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem23 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.3
  %1 = load i32, i32* @y.4
  %2 = add i32 %0, 809112073
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, 809112073
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem23
  %switchVar = alloca i32
  store i32 -152945719, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar22 = load i32, i32* %switchVar
  switch i32 %switchVar22, label %switchDefault [
    i32 -152945719, label %first
    i32 -1402320261, label %originalBB
    i32 -1017051098, label %originalBBpart2
    i32 -1083412335, label %if.then
    i32 816987677, label %if.end
    i32 1032679960, label %lor.lhs.false
    i32 1997324995, label %if.then3
    i32 -468752877, label %if.end4
    i32 549017263, label %originalBB18
    i32 1655737139, label %originalBBpart220
    i32 -259715428, label %if.then6
    i32 303739347, label %if.end7
    i32 562180435, label %for.cond
    i32 -849665879, label %for.body
    i32 -1269231882, label %for.inc
    i32 -400872804, label %for.end
    i32 420898268, label %return
    i32 5016788, label %originalBBalteredBB
    i32 -429322809, label %originalBB18alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload24 = load volatile i1, i1* %.reg2mem23
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload24, true
  %12 = xor i1 false, true
  %13 = and i1 %10, false
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, false
  %16 = and i1 %.reload24, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 false, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload24
  %26 = select i1 %24, i32 -1402320261, i32 5016788
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %k = alloca i32, align 4
  store i32* %k, i32** %k.reg2mem
  %n = alloca i32, align 4
  store i32* %n, i32** %n.reg2mem
  %arr = alloca i32*, align 8
  store i32** %arr, i32*** %arr.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %kth = alloca i32, align 4
  store i32* %kth, i32** %kth.reg2mem
  %retval.reload29 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload29, align 4
  %argc.addr.reload31 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload31, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !91, metadata !DIExpression()), !dbg !92
  %argv.addr.reload33 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload33, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !93, metadata !DIExpression()), !dbg !94
  %argc.addr.reload30 = load volatile i32*, i32** %argc.addr.reg2mem
  %27 = load i32, i32* %argc.addr.reload30, align 4, !dbg !95
  %cmp = icmp sle i32 %27, 2, !dbg !97
  store i1 %cmp, i1* %cmp.reg2mem
  %28 = load i32, i32* @x.3
  %29 = load i32, i32* @y.4
  %30 = sub i32 %28, 1715190482
  %31 = sub i32 %30, 1
  %32 = add i32 %31, 1715190482
  %33 = sub i32 %28, 1
  %34 = mul i32 %28, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %29, 10
  %38 = and i1 %36, %37
  %39 = xor i1 %36, %37
  %40 = or i1 %38, %39
  %41 = or i1 %36, %37
  %42 = select i1 %40, i32 -1017051098, i32 5016788
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %43 = select i1 %cmp.reload, i32 -1083412335, i32 816987677
  store i32 %43, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload28 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload28, align 4, !dbg !98
  store i32 420898268, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %k, metadata !100, metadata !DIExpression()), !dbg !101
  %argv.addr.reload32 = load volatile i8***, i8**** %argv.addr.reg2mem
  %44 = load i8**, i8*** %argv.addr.reload32, align 8, !dbg !102
  %arrayidx = getelementptr inbounds i8*, i8** %44, i64 1, !dbg !102
  %45 = load i8*, i8** %arrayidx, align 8, !dbg !102
  %call = call i32 @atoi(i8* %45), !dbg !103
  %k.reload36 = load volatile i32*, i32** %k.reg2mem
  store i32 %call, i32* %k.reload36, align 4, !dbg !101
  call void @llvm.dbg.declare(metadata i32* %n, metadata !104, metadata !DIExpression()), !dbg !105
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %46 = load i32, i32* %argc.addr.reload, align 4, !dbg !106
  %47 = sub i32 0, 2
  %48 = add i32 %46, %47
  %sub = sub nsw i32 %46, 2, !dbg !107
  %n.reload41 = load volatile i32*, i32** %n.reg2mem
  store i32 %48, i32* %n.reload41, align 4, !dbg !105
  %k.reload35 = load volatile i32*, i32** %k.reg2mem
  %49 = load i32, i32* %k.reload35, align 4, !dbg !108
  %cmp1 = icmp slt i32 %49, 1, !dbg !110
  %50 = select i1 %cmp1, i32 1997324995, i32 1032679960
  store i32 %50, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %k.reload34 = load volatile i32*, i32** %k.reg2mem
  %51 = load i32, i32* %k.reload34, align 4, !dbg !111
  %n.reload40 = load volatile i32*, i32** %n.reg2mem
  %52 = load i32, i32* %n.reload40, align 4, !dbg !112
  %cmp2 = icmp sgt i32 %51, %52, !dbg !113
  %53 = select i1 %cmp2, i32 1997324995, i32 -468752877
  store i32 %53, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %retval.reload27 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload27, align 4, !dbg !114
  store i32 420898268, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !116, metadata !DIExpression()), !dbg !117
  %54 = load i32, i32* @x.3
  %55 = load i32, i32* @y.4
  %56 = sub i32 0, 1
  %57 = add i32 %54, %56
  %58 = sub i32 %54, 1
  %59 = mul i32 %54, %57
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %55, 10
  %63 = and i1 %61, %62
  %64 = xor i1 %61, %62
  %65 = or i1 %63, %64
  %66 = or i1 %61, %62
  %67 = select i1 %65, i32 549017263, i32 -429322809
  store i32 %67, i32* %switchVar
  br label %loopEnd

originalBB18:                                     ; preds = %loopEntry
  %n.reload39 = load volatile i32*, i32** %n.reg2mem
  %68 = load i32, i32* %n.reload39, align 4, !dbg !118
  %conv = sext i32 %68 to i64, !dbg !118
  %mul = mul i64 %conv, 4, !dbg !119
  %call5 = call i8* @malloc(i64 %mul), !dbg !120
  %69 = bitcast i8* %call5 to i32*, !dbg !121
  %arr.reload48 = load volatile i32**, i32*** %arr.reg2mem
  store i32* %69, i32** %arr.reload48, align 8, !dbg !117
  %arr.reload47 = load volatile i32**, i32*** %arr.reg2mem
  %70 = load i32*, i32** %arr.reload47, align 8, !dbg !122
  %tobool = icmp ne i32* %70, null, !dbg !122
  store i1 %tobool, i1* %tobool.reg2mem
  %71 = load i32, i32* @x.3
  %72 = load i32, i32* @y.4
  %73 = add i32 %71, 384165882
  %74 = sub i32 %73, 1
  %75 = sub i32 %74, 384165882
  %76 = sub i32 %71, 1
  %77 = mul i32 %71, %75
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %72, 10
  %81 = and i1 %79, %80
  %82 = xor i1 %79, %80
  %83 = or i1 %81, %82
  %84 = or i1 %79, %80
  %85 = select i1 %83, i32 1655737139, i32 -429322809
  store i32 %85, i32* %switchVar
  br label %loopEnd

originalBBpart220:                                ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %86 = select i1 %tobool.reload, i32 303739347, i32 -259715428
  store i32 %86, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  %retval.reload26 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload26, align 4, !dbg !124
  store i32 420898268, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !126, metadata !DIExpression()), !dbg !128
  %i.reload53 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload53, align 4, !dbg !128
  store i32 562180435, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload52 = load volatile i32*, i32** %i.reg2mem
  %87 = load i32, i32* %i.reload52, align 4, !dbg !129
  %n.reload38 = load volatile i32*, i32** %n.reg2mem
  %88 = load i32, i32* %n.reload38, align 4, !dbg !131
  %cmp8 = icmp slt i32 %87, %88, !dbg !132
  %89 = select i1 %cmp8, i32 -849665879, i32 -400872804
  store i32 %89, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %90 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !133
  %i.reload51 = load volatile i32*, i32** %i.reg2mem
  %91 = load i32, i32* %i.reload51, align 4, !dbg !135
  %92 = sub i32 0, 2
  %93 = sub i32 %91, %92
  %add = add nsw i32 %91, 2, !dbg !136
  %idxprom = sext i32 %93 to i64, !dbg !133
  %arrayidx10 = getelementptr inbounds i8*, i8** %90, i64 %idxprom, !dbg !133
  %94 = load i8*, i8** %arrayidx10, align 8, !dbg !133
  %call11 = call i32 @atoi(i8* %94), !dbg !137
  %arr.reload46 = load volatile i32**, i32*** %arr.reg2mem
  %95 = load i32*, i32** %arr.reload46, align 8, !dbg !138
  %i.reload50 = load volatile i32*, i32** %i.reg2mem
  %96 = load i32, i32* %i.reload50, align 4, !dbg !139
  %idxprom12 = sext i32 %96 to i64, !dbg !138
  %arrayidx13 = getelementptr inbounds i32, i32* %95, i64 %idxprom12, !dbg !138
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !140
  store i32 -1269231882, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload49 = load volatile i32*, i32** %i.reg2mem
  %97 = load i32, i32* %i.reload49, align 4, !dbg !141
  %98 = sub i32 0, 1
  %99 = sub i32 %97, %98
  %inc = add nsw i32 %97, 1, !dbg !141
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %99, i32* %i.reload, align 4, !dbg !141
  store i32 562180435, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %arr.reload45 = load volatile i32**, i32*** %arr.reg2mem
  %100 = load i32*, i32** %arr.reload45, align 8, !dbg !142
  %n.reload37 = load volatile i32*, i32** %n.reg2mem
  %101 = load i32, i32* %n.reload37, align 4, !dbg !143
  call void @bubble_sort(i32* %100, i32 %101), !dbg !144
  call void @llvm.dbg.declare(metadata i32* %kth, metadata !145, metadata !DIExpression()), !dbg !146
  %arr.reload44 = load volatile i32**, i32*** %arr.reg2mem
  %102 = load i32*, i32** %arr.reload44, align 8, !dbg !147
  %k.reload = load volatile i32*, i32** %k.reg2mem
  %103 = load i32, i32* %k.reload, align 4, !dbg !148
  %104 = add i32 %103, 1157464585
  %105 = sub i32 %104, 1
  %106 = sub i32 %105, 1157464585
  %sub14 = sub nsw i32 %103, 1, !dbg !149
  %idxprom15 = sext i32 %106 to i64, !dbg !147
  %arrayidx16 = getelementptr inbounds i32, i32* %102, i64 %idxprom15, !dbg !147
  %107 = load i32, i32* %arrayidx16, align 4, !dbg !147
  %kth.reload54 = load volatile i32*, i32** %kth.reg2mem
  store i32 %107, i32* %kth.reload54, align 4, !dbg !146
  %kth.reload = load volatile i32*, i32** %kth.reg2mem
  %108 = load i32, i32* %kth.reload, align 4, !dbg !150
  store i32 %108, i32* @result, align 4, !dbg !151
  %arr.reload43 = load volatile i32**, i32*** %arr.reg2mem
  %109 = load i32*, i32** %arr.reload43, align 8, !dbg !152
  %110 = bitcast i32* %109 to i8*, !dbg !152
  call void @free(i8* %110), !dbg !153
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !154
  %retval.reload25 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload25, align 4, !dbg !155
  store i32 420898268, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %111 = load i32, i32* %retval.reload, align 4, !dbg !156
  ret i32 %111, !dbg !156

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %kalteredBB = alloca i32, align 4
  %nalteredBB = alloca i32, align 4
  %arralteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  %kthalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !157, metadata !DIExpression()), !dbg !92
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !163, metadata !DIExpression()), !dbg !94
  %112 = load i32, i32* %argc.addralteredBB, align 4, !dbg !95
  %cmpalteredBB = icmp sle i32 %112, 2, !dbg !97
  store i32 -1402320261, i32* %switchVar
  br label %loopEnd

originalBB18alteredBB:                            ; preds = %loopEntry
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %113 = load i32, i32* %n.reload, align 4, !dbg !118
  %convalteredBB = sext i32 %113 to i64, !dbg !118
  %_ = shl i64 %convalteredBB, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !119
  %call5alteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !120
  %114 = bitcast i8* %call5alteredBB to i32*, !dbg !121
  %arr.reload42 = load volatile i32**, i32*** %arr.reg2mem
  store i32* %114, i32** %arr.reload42, align 8, !dbg !117
  %arr.reload = load volatile i32**, i32*** %arr.reg2mem
  %115 = load i32*, i32** %arr.reload, align 8, !dbg !122
  %toboolalteredBB = icmp ne i32* %115, null, !dbg !122
  store i32 549017263, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB18alteredBB, %originalBBalteredBB, %for.end, %for.inc, %for.body, %for.cond, %if.end7, %if.then6, %originalBBpart220, %originalBB18, %if.end4, %if.then3, %lor.lhs.false, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !6, !6}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 25, type: !6)
!18 = !DILocation(line: 25, column: 16, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 25, type: !6)
!20 = !DILocation(line: 25, column: 24, scope: !14)
!21 = !DILocalVariable(name: "tmp", scope: !14, file: !9, line: 26, type: !7)
!22 = !DILocation(line: 26, column: 9, scope: !14)
!23 = !DILocation(line: 26, column: 16, scope: !14)
!24 = !DILocation(line: 26, column: 15, scope: !14)
!25 = !DILocation(line: 27, column: 11, scope: !14)
!26 = !DILocation(line: 27, column: 10, scope: !14)
!27 = !DILocation(line: 27, column: 6, scope: !14)
!28 = !DILocation(line: 27, column: 8, scope: !14)
!29 = !DILocation(line: 28, column: 10, scope: !14)
!30 = !DILocation(line: 28, column: 6, scope: !14)
!31 = !DILocation(line: 28, column: 8, scope: !14)
!32 = !DILocation(line: 29, column: 1, scope: !14)
!33 = !DILocalVariable(name: "a", arg: 1, scope: !34, file: !9, line: 25, type: !6)
!34 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !35, retainedNodes: !4)
!35 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !36, splitDebugInlining: false, nameTableKind: None)
!36 = !{!37}
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "result", scope: !35, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!39 = !DILocalVariable(name: "b", arg: 2, scope: !34, file: !9, line: 25, type: !6)
!40 = !DILocalVariable(name: "tmp", scope: !34, file: !9, line: 26, type: !7)
!41 = distinct !DISubprogram(name: "bubble_sort", scope: !9, file: !9, line: 31, type: !42, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!42 = !DISubroutineType(types: !43)
!43 = !{null, !6, !7}
!44 = !DILocalVariable(name: "arr", arg: 1, scope: !41, file: !9, line: 31, type: !6)
!45 = !DILocation(line: 31, column: 22, scope: !41)
!46 = !DILocalVariable(name: "n", arg: 2, scope: !41, file: !9, line: 31, type: !7)
!47 = !DILocation(line: 31, column: 33, scope: !41)
!48 = !DILocalVariable(name: "i", scope: !49, file: !9, line: 32, type: !7)
!49 = distinct !DILexicalBlock(scope: !41, file: !9, line: 32, column: 5)
!50 = !DILocation(line: 32, column: 14, scope: !49)
!51 = !DILocation(line: 32, column: 21, scope: !52)
!52 = distinct !DILexicalBlock(scope: !49, file: !9, line: 32, column: 5)
!53 = !DILocation(line: 32, column: 25, scope: !52)
!54 = !DILocation(line: 32, column: 27, scope: !52)
!55 = !DILocation(line: 32, column: 23, scope: !52)
!56 = !DILocalVariable(name: "j", scope: !57, file: !9, line: 33, type: !7)
!57 = distinct !DILexicalBlock(scope: !58, file: !9, line: 33, column: 9)
!58 = distinct !DILexicalBlock(scope: !52, file: !9, line: 32, column: 37)
!59 = !DILocation(line: 33, column: 18, scope: !57)
!60 = !DILocation(line: 33, column: 25, scope: !61)
!61 = distinct !DILexicalBlock(scope: !57, file: !9, line: 33, column: 9)
!62 = !DILocation(line: 33, column: 29, scope: !61)
!63 = !DILocation(line: 33, column: 33, scope: !61)
!64 = !DILocation(line: 33, column: 31, scope: !61)
!65 = !DILocation(line: 33, column: 35, scope: !61)
!66 = !DILocation(line: 33, column: 27, scope: !61)
!67 = !DILocation(line: 34, column: 17, scope: !68)
!68 = distinct !DILexicalBlock(scope: !69, file: !9, line: 34, column: 17)
!69 = distinct !DILexicalBlock(scope: !61, file: !9, line: 33, column: 45)
!70 = !DILocation(line: 34, column: 21, scope: !68)
!71 = !DILocation(line: 34, column: 26, scope: !68)
!72 = !DILocation(line: 34, column: 30, scope: !68)
!73 = !DILocation(line: 34, column: 32, scope: !68)
!74 = !DILocation(line: 34, column: 24, scope: !68)
!75 = !DILocation(line: 35, column: 23, scope: !76)
!76 = distinct !DILexicalBlock(scope: !68, file: !9, line: 34, column: 38)
!77 = !DILocation(line: 35, column: 27, scope: !76)
!78 = !DILocation(line: 35, column: 32, scope: !76)
!79 = !DILocation(line: 35, column: 36, scope: !76)
!80 = !DILocation(line: 35, column: 38, scope: !76)
!81 = !DILocation(line: 35, column: 17, scope: !76)
!82 = !DILocation(line: 33, column: 40, scope: !61)
!83 = !DILocation(line: 32, column: 32, scope: !52)
!84 = !DILocation(line: 39, column: 1, scope: !41)
!85 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 41, type: !86, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!86 = !DISubroutineType(types: !87)
!87 = !{!7, !7, !88}
!88 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 64)
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !90, size: 64)
!90 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!91 = !DILocalVariable(name: "argc", arg: 1, scope: !85, file: !9, line: 41, type: !7)
!92 = !DILocation(line: 41, column: 14, scope: !85)
!93 = !DILocalVariable(name: "argv", arg: 2, scope: !85, file: !9, line: 41, type: !88)
!94 = !DILocation(line: 41, column: 26, scope: !85)
!95 = !DILocation(line: 42, column: 9, scope: !96)
!96 = distinct !DILexicalBlock(scope: !85, file: !9, line: 42, column: 9)
!97 = !DILocation(line: 42, column: 14, scope: !96)
!98 = !DILocation(line: 43, column: 9, scope: !99)
!99 = distinct !DILexicalBlock(scope: !96, file: !9, line: 42, column: 20)
!100 = !DILocalVariable(name: "k", scope: !85, file: !9, line: 46, type: !7)
!101 = !DILocation(line: 46, column: 9, scope: !85)
!102 = !DILocation(line: 46, column: 18, scope: !85)
!103 = !DILocation(line: 46, column: 13, scope: !85)
!104 = !DILocalVariable(name: "n", scope: !85, file: !9, line: 47, type: !7)
!105 = !DILocation(line: 47, column: 9, scope: !85)
!106 = !DILocation(line: 47, column: 13, scope: !85)
!107 = !DILocation(line: 47, column: 18, scope: !85)
!108 = !DILocation(line: 49, column: 9, scope: !109)
!109 = distinct !DILexicalBlock(scope: !85, file: !9, line: 49, column: 9)
!110 = !DILocation(line: 49, column: 11, scope: !109)
!111 = !DILocation(line: 49, column: 18, scope: !109)
!112 = !DILocation(line: 49, column: 22, scope: !109)
!113 = !DILocation(line: 49, column: 20, scope: !109)
!114 = !DILocation(line: 50, column: 9, scope: !115)
!115 = distinct !DILexicalBlock(scope: !109, file: !9, line: 49, column: 25)
!116 = !DILocalVariable(name: "arr", scope: !85, file: !9, line: 53, type: !6)
!117 = !DILocation(line: 53, column: 10, scope: !85)
!118 = !DILocation(line: 53, column: 30, scope: !85)
!119 = !DILocation(line: 53, column: 32, scope: !85)
!120 = !DILocation(line: 53, column: 23, scope: !85)
!121 = !DILocation(line: 53, column: 16, scope: !85)
!122 = !DILocation(line: 54, column: 10, scope: !123)
!123 = distinct !DILexicalBlock(scope: !85, file: !9, line: 54, column: 9)
!124 = !DILocation(line: 55, column: 9, scope: !125)
!125 = distinct !DILexicalBlock(scope: !123, file: !9, line: 54, column: 15)
!126 = !DILocalVariable(name: "i", scope: !127, file: !9, line: 58, type: !7)
!127 = distinct !DILexicalBlock(scope: !85, file: !9, line: 58, column: 5)
!128 = !DILocation(line: 58, column: 14, scope: !127)
!129 = !DILocation(line: 58, column: 21, scope: !130)
!130 = distinct !DILexicalBlock(scope: !127, file: !9, line: 58, column: 5)
!131 = !DILocation(line: 58, column: 25, scope: !130)
!132 = !DILocation(line: 58, column: 23, scope: !130)
!133 = !DILocation(line: 59, column: 23, scope: !134)
!134 = distinct !DILexicalBlock(scope: !130, file: !9, line: 58, column: 33)
!135 = !DILocation(line: 59, column: 28, scope: !134)
!136 = !DILocation(line: 59, column: 30, scope: !134)
!137 = !DILocation(line: 59, column: 18, scope: !134)
!138 = !DILocation(line: 59, column: 9, scope: !134)
!139 = !DILocation(line: 59, column: 13, scope: !134)
!140 = !DILocation(line: 59, column: 16, scope: !134)
!141 = !DILocation(line: 58, column: 28, scope: !130)
!142 = !DILocation(line: 62, column: 17, scope: !85)
!143 = !DILocation(line: 62, column: 22, scope: !85)
!144 = !DILocation(line: 62, column: 5, scope: !85)
!145 = !DILocalVariable(name: "kth", scope: !85, file: !9, line: 64, type: !7)
!146 = !DILocation(line: 64, column: 9, scope: !85)
!147 = !DILocation(line: 64, column: 15, scope: !85)
!148 = !DILocation(line: 64, column: 19, scope: !85)
!149 = !DILocation(line: 64, column: 21, scope: !85)
!150 = !DILocation(line: 66, column: 14, scope: !85)
!151 = !DILocation(line: 66, column: 12, scope: !85)
!152 = !DILocation(line: 68, column: 10, scope: !85)
!153 = !DILocation(line: 68, column: 5, scope: !85)
!154 = !DILocation(line: 70, column: 5, scope: !85)
!155 = !DILocation(line: 71, column: 5, scope: !85)
!156 = !DILocation(line: 72, column: 1, scope: !85)
!157 = !DILocalVariable(name: "argc", arg: 1, scope: !158, file: !9, line: 41, type: !7)
!158 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 41, type: !86, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !159, retainedNodes: !4)
!159 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !160, splitDebugInlining: false, nameTableKind: None)
!160 = !{!161}
!161 = !DIGlobalVariableExpression(var: !162, expr: !DIExpression())
!162 = distinct !DIGlobalVariable(name: "result", scope: !159, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!163 = !DILocalVariable(name: "argv", arg: 2, scope: !158, file: !9, line: 41, type: !88)

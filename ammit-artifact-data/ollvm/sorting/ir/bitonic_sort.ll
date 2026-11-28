; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bitonic_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bitonic_sort.c"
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
@x.5 = common global i32 0
@y.6 = common global i32 0
@x.7 = common global i32 0
@y.8 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %.reg2mem27 = alloca i32
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1803515578, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar26 = load i32, i32* %switchVar
  switch i32 %switchVar26, label %switchDefault [
    i32 1803515578, label %first
    i32 -970958787, label %if.then
    i32 1433569898, label %originalBB
    i32 -544998198, label %originalBBpart2
    i32 -546497595, label %if.end
    i32 1471616419, label %if.then1
    i32 154494240, label %if.end2
    i32 1763043813, label %if.then5
    i32 2048191657, label %originalBB14
    i32 1860073422, label %originalBBpart216
    i32 2057476679, label %if.end6
    i32 -704186657, label %originalBB18
    i32 675490237, label %originalBBpart220
    i32 1337572083, label %for.cond
    i32 1149446082, label %for.body
    i32 -579211840, label %for.inc
    i32 -593233372, label %for.end
    i32 -1531617270, label %return
    i32 212357292, label %originalBB22
    i32 1164847132, label %originalBBpart224
    i32 1832799571, label %originalBBalteredBB
    i32 1783512319, label %originalBB14alteredBB
    i32 425356653, label %originalBB18alteredBB
    i32 1766956612, label %originalBB22alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 -970958787, i32 -546497595
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, 374553077
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 374553077
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 1433569898, i32 1832799571
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = add i32 %17, -556718331
  %20 = sub i32 %19, 1
  %21 = sub i32 %20, -556718331
  %22 = sub i32 %17, 1
  %23 = mul i32 %17, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %18, 10
  %27 = and i1 %25, %26
  %28 = xor i1 %25, %26
  %29 = or i1 %27, %28
  %30 = or i1 %25, %26
  %31 = select i1 %29, i32 -544998198, i32 1832799571
  store i32 %31, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1531617270, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !29, metadata !DIExpression()), !dbg !30
  %32 = load i32, i32* %argc.addr, align 4, !dbg !31
  %33 = add i32 %32, 2070399057
  %34 = sub i32 %33, 1
  %35 = sub i32 %34, 2070399057
  %sub = sub nsw i32 %32, 1, !dbg !32
  store i32 %35, i32* %n, align 4, !dbg !30
  %36 = load i32, i32* %n, align 4, !dbg !33
  %call = call i32 @is_power_of_two(i32 %36), !dbg !35
  %tobool = icmp ne i32 %call, 0, !dbg !35
  %37 = select i1 %tobool, i32 154494240, i32 1471616419
  store i32 %37, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !36
  store i32 -1531617270, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32** %data, metadata !38, metadata !DIExpression()), !dbg !39
  %38 = load i32, i32* %n, align 4, !dbg !40
  %conv = sext i32 %38 to i64, !dbg !41
  %mul = mul i64 %conv, 4, !dbg !42
  %call3 = call i8* @malloc(i64 %mul), !dbg !43
  %39 = bitcast i8* %call3 to i32*, !dbg !44
  store i32* %39, i32** %data, align 8, !dbg !39
  %40 = load i32*, i32** %data, align 8, !dbg !45
  %tobool4 = icmp ne i32* %40, null, !dbg !45
  %41 = select i1 %tobool4, i32 2057476679, i32 1763043813
  store i32 %41, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %42 = load i32, i32* @x
  %43 = load i32, i32* @y
  %44 = add i32 %42, -1518613508
  %45 = sub i32 %44, 1
  %46 = sub i32 %45, -1518613508
  %47 = sub i32 %42, 1
  %48 = mul i32 %42, %46
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %43, 10
  %52 = and i1 %50, %51
  %53 = xor i1 %50, %51
  %54 = or i1 %52, %53
  %55 = or i1 %50, %51
  %56 = select i1 %54, i32 2048191657, i32 1783512319
  store i32 %56, i32* %switchVar
  br label %loopEnd

originalBB14:                                     ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !47
  %57 = load i32, i32* @x
  %58 = load i32, i32* @y
  %59 = sub i32 0, 1
  %60 = add i32 %57, %59
  %61 = sub i32 %57, 1
  %62 = mul i32 %57, %60
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %58, 10
  %66 = xor i1 %64, true
  %67 = xor i1 %65, true
  %68 = xor i1 false, true
  %69 = and i1 %66, false
  %70 = and i1 %64, %68
  %71 = and i1 %67, false
  %72 = and i1 %65, %68
  %73 = or i1 %69, %70
  %74 = or i1 %71, %72
  %75 = xor i1 %73, %74
  %76 = or i1 %66, %67
  %77 = xor i1 %76, true
  %78 = or i1 false, %68
  %79 = and i1 %77, %78
  %80 = or i1 %75, %79
  %81 = or i1 %64, %65
  %82 = select i1 %80, i32 1860073422, i32 1783512319
  store i32 %82, i32* %switchVar
  br label %loopEnd

originalBBpart216:                                ; preds = %loopEntry
  store i32 -1531617270, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !48, metadata !DIExpression()), !dbg !50
  %83 = load i32, i32* @x
  %84 = load i32, i32* @y
  %85 = add i32 %83, -2008883849
  %86 = sub i32 %85, 1
  %87 = sub i32 %86, -2008883849
  %88 = sub i32 %83, 1
  %89 = mul i32 %83, %87
  %90 = urem i32 %89, 2
  %91 = icmp eq i32 %90, 0
  %92 = icmp slt i32 %84, 10
  %93 = xor i1 %91, true
  %94 = xor i1 %92, true
  %95 = xor i1 false, true
  %96 = and i1 %93, false
  %97 = and i1 %91, %95
  %98 = and i1 %94, false
  %99 = and i1 %92, %95
  %100 = or i1 %96, %97
  %101 = or i1 %98, %99
  %102 = xor i1 %100, %101
  %103 = or i1 %93, %94
  %104 = xor i1 %103, true
  %105 = or i1 false, %95
  %106 = and i1 %104, %105
  %107 = or i1 %102, %106
  %108 = or i1 %91, %92
  %109 = select i1 %107, i32 -704186657, i32 425356653
  store i32 %109, i32* %switchVar
  br label %loopEnd

originalBB18:                                     ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !50
  %110 = load i32, i32* @x
  %111 = load i32, i32* @y
  %112 = sub i32 %110, 949323925
  %113 = sub i32 %112, 1
  %114 = add i32 %113, 949323925
  %115 = sub i32 %110, 1
  %116 = mul i32 %110, %114
  %117 = urem i32 %116, 2
  %118 = icmp eq i32 %117, 0
  %119 = icmp slt i32 %111, 10
  %120 = xor i1 %118, true
  %121 = xor i1 %119, true
  %122 = xor i1 true, true
  %123 = and i1 %120, true
  %124 = and i1 %118, %122
  %125 = and i1 %121, true
  %126 = and i1 %119, %122
  %127 = or i1 %123, %124
  %128 = or i1 %125, %126
  %129 = xor i1 %127, %128
  %130 = or i1 %120, %121
  %131 = xor i1 %130, true
  %132 = or i1 true, %122
  %133 = and i1 %131, %132
  %134 = or i1 %129, %133
  %135 = or i1 %118, %119
  %136 = select i1 %134, i32 675490237, i32 425356653
  store i32 %136, i32* %switchVar
  br label %loopEnd

originalBBpart220:                                ; preds = %loopEntry
  store i32 1337572083, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %137 = load i32, i32* %i, align 4, !dbg !51
  %138 = load i32, i32* %n, align 4, !dbg !53
  %cmp7 = icmp slt i32 %137, %138, !dbg !54
  %139 = select i1 %cmp7, i32 1149446082, i32 -593233372
  store i32 %139, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %140 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %141 = load i32, i32* %i, align 4, !dbg !57
  %142 = sub i32 0, 1
  %143 = sub i32 %141, %142
  %add = add nsw i32 %141, 1, !dbg !58
  %idxprom = sext i32 %143 to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %140, i64 %idxprom, !dbg !55
  %144 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call9 = call i32 @atoi(i8* %144), !dbg !59
  %145 = load i32*, i32** %data, align 8, !dbg !60
  %146 = load i32, i32* %i, align 4, !dbg !61
  %idxprom10 = sext i32 %146 to i64, !dbg !60
  %arrayidx11 = getelementptr inbounds i32, i32* %145, i64 %idxprom10, !dbg !60
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !62
  store i32 -579211840, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %147 = load i32, i32* %i, align 4, !dbg !63
  %148 = add i32 %147, 687053525
  %149 = add i32 %148, 1
  %150 = sub i32 %149, 687053525
  %inc = add nsw i32 %147, 1, !dbg !63
  store i32 %150, i32* %i, align 4, !dbg !63
  store i32 1337572083, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %151 = load i32*, i32** %data, align 8, !dbg !64
  %152 = load i32, i32* %n, align 4, !dbg !65
  call void @bitonic_sort(i32* %151, i32 0, i32 %152, i32 1), !dbg !66
  %153 = load i32*, i32** %data, align 8, !dbg !67
  %arrayidx12 = getelementptr inbounds i32, i32* %153, i64 0, !dbg !67
  %154 = load i32, i32* %arrayidx12, align 4, !dbg !67
  store i32 %154, i32* @result, align 4, !dbg !68
  %155 = load i32*, i32** %data, align 8, !dbg !69
  %156 = bitcast i32* %155 to i8*, !dbg !69
  call void @free(i8* %156), !dbg !70
  %call13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !71
  store i32 0, i32* %retval, align 4, !dbg !72
  store i32 -1531617270, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %157 = load i32, i32* @x
  %158 = load i32, i32* @y
  %159 = add i32 %157, 911955403
  %160 = sub i32 %159, 1
  %161 = sub i32 %160, 911955403
  %162 = sub i32 %157, 1
  %163 = mul i32 %157, %161
  %164 = urem i32 %163, 2
  %165 = icmp eq i32 %164, 0
  %166 = icmp slt i32 %158, 10
  %167 = xor i1 %165, true
  %168 = xor i1 %166, true
  %169 = xor i1 false, true
  %170 = and i1 %167, false
  %171 = and i1 %165, %169
  %172 = and i1 %168, false
  %173 = and i1 %166, %169
  %174 = or i1 %170, %171
  %175 = or i1 %172, %173
  %176 = xor i1 %174, %175
  %177 = or i1 %167, %168
  %178 = xor i1 %177, true
  %179 = or i1 false, %169
  %180 = and i1 %178, %179
  %181 = or i1 %176, %180
  %182 = or i1 %165, %166
  %183 = select i1 %181, i32 212357292, i32 1766956612
  store i32 %183, i32* %switchVar
  br label %loopEnd

originalBB22:                                     ; preds = %loopEntry
  %184 = load i32, i32* %retval, align 4, !dbg !73
  store i32 %184, i32* %.reg2mem27
  %185 = load i32, i32* @x
  %186 = load i32, i32* @y
  %187 = sub i32 0, 1
  %188 = add i32 %185, %187
  %189 = sub i32 %185, 1
  %190 = mul i32 %185, %188
  %191 = urem i32 %190, 2
  %192 = icmp eq i32 %191, 0
  %193 = icmp slt i32 %186, 10
  %194 = and i1 %192, %193
  %195 = xor i1 %192, %193
  %196 = or i1 %194, %195
  %197 = or i1 %192, %193
  %198 = select i1 %196, i32 1164847132, i32 1766956612
  store i32 %198, i32* %switchVar
  br label %loopEnd

originalBBpart224:                                ; preds = %loopEntry
  %.reload28 = load volatile i32, i32* %.reg2mem27
  ret i32 %.reload28, !dbg !73

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 1433569898, i32* %switchVar
  br label %loopEnd

originalBB14alteredBB:                            ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !47
  store i32 2048191657, i32* %switchVar
  br label %loopEnd

originalBB18alteredBB:                            ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !50
  store i32 -704186657, i32* %switchVar
  br label %loopEnd

originalBB22alteredBB:                            ; preds = %loopEntry
  %199 = load i32, i32* %retval, align 4, !dbg !73
  store i32 212357292, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB22alteredBB, %originalBB18alteredBB, %originalBB14alteredBB, %originalBBalteredBB, %originalBB22, %return, %for.end, %for.inc, %for.body, %for.cond, %originalBBpart220, %originalBB18, %if.end6, %originalBBpart216, %originalBB14, %if.then5, %if.end2, %if.then1, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define internal i32 @is_power_of_two(i32 %n) #0 !dbg !74 {
entry:
  %.reload28.reg2mem = alloca i1
  %land.ext.reg2mem = alloca i32
  %cmp1.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %n.addr.reg2mem = alloca i32*
  %.reg2mem20 = alloca i1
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
  store i1 %8, i1* %.reg2mem20
  %switchVar = alloca i32
  store i32 -472064118, i32* %switchVar
  %.reg2mem27 = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar19 = load i32, i32* %switchVar
  switch i32 %switchVar19, label %switchDefault [
    i32 -472064118, label %first
    i32 1970465246, label %originalBB
    i32 -203073798, label %originalBBpart2
    i32 -1358589158, label %land.rhs
    i32 1588773454, label %originalBB2
    i32 -1026952413, label %originalBBpart213
    i32 -180145693, label %land.end
    i32 -1821648741, label %originalBB15
    i32 -1344897182, label %originalBBpart217
    i32 948310581, label %originalBBalteredBB
    i32 -797140997, label %originalBB2alteredBB
    i32 221697535, label %originalBB15alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload21 = load volatile i1, i1* %.reg2mem20
  %9 = xor i1 %.reload, true
  %10 = xor i1 %.reload21, true
  %11 = xor i1 false, true
  %12 = and i1 %9, false
  %13 = and i1 %.reload, %11
  %14 = and i1 %10, false
  %15 = and i1 %.reload21, %11
  %16 = or i1 %12, %13
  %17 = or i1 %14, %15
  %18 = xor i1 %16, %17
  %19 = or i1 %9, %10
  %20 = xor i1 %19, true
  %21 = or i1 false, %11
  %22 = and i1 %20, %21
  %23 = or i1 %18, %22
  %24 = or i1 %.reload, %.reload21
  %25 = select i1 %23, i32 1970465246, i32 948310581
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %n.addr = alloca i32, align 4
  store i32* %n.addr, i32** %n.addr.reg2mem
  %n.addr.reload26 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %n, i32* %n.addr.reload26, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !77, metadata !DIExpression()), !dbg !78
  %n.addr.reload25 = load volatile i32*, i32** %n.addr.reg2mem
  %26 = load i32, i32* %n.addr.reload25, align 4, !dbg !79
  %cmp = icmp sgt i32 %26, 0, !dbg !80
  store i1 %cmp, i1* %cmp.reg2mem
  %27 = load i32, i32* @x.1
  %28 = load i32, i32* @y.2
  %29 = add i32 %27, 301064204
  %30 = sub i32 %29, 1
  %31 = sub i32 %30, 301064204
  %32 = sub i32 %27, 1
  %33 = mul i32 %27, %31
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %28, 10
  %37 = and i1 %35, %36
  %38 = xor i1 %35, %36
  %39 = or i1 %37, %38
  %40 = or i1 %35, %36
  %41 = select i1 %39, i32 -203073798, i32 948310581
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %42 = select i1 %cmp.reload, i32 -1358589158, i32 -180145693
  store i32 %42, i32* %switchVar
  store i1 false, i1* %.reg2mem27
  br label %loopEnd

land.rhs:                                         ; preds = %loopEntry
  %43 = load i32, i32* @x.1
  %44 = load i32, i32* @y.2
  %45 = sub i32 %43, 2140716389
  %46 = sub i32 %45, 1
  %47 = add i32 %46, 2140716389
  %48 = sub i32 %43, 1
  %49 = mul i32 %43, %47
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %44, 10
  %53 = xor i1 %51, true
  %54 = xor i1 %52, true
  %55 = xor i1 true, true
  %56 = and i1 %53, true
  %57 = and i1 %51, %55
  %58 = and i1 %54, true
  %59 = and i1 %52, %55
  %60 = or i1 %56, %57
  %61 = or i1 %58, %59
  %62 = xor i1 %60, %61
  %63 = or i1 %53, %54
  %64 = xor i1 %63, true
  %65 = or i1 true, %55
  %66 = and i1 %64, %65
  %67 = or i1 %62, %66
  %68 = or i1 %51, %52
  %69 = select i1 %67, i32 1588773454, i32 -797140997
  store i32 %69, i32* %switchVar
  br label %loopEnd

originalBB2:                                      ; preds = %loopEntry
  %n.addr.reload24 = load volatile i32*, i32** %n.addr.reg2mem
  %70 = load i32, i32* %n.addr.reload24, align 4, !dbg !81
  %n.addr.reload23 = load volatile i32*, i32** %n.addr.reg2mem
  %71 = load i32, i32* %n.addr.reload23, align 4, !dbg !82
  %72 = sub i32 0, 1
  %73 = add i32 %71, %72
  %sub = sub nsw i32 %71, 1, !dbg !83
  %74 = xor i32 %73, -1
  %75 = xor i32 %70, %74
  %76 = and i32 %75, %70
  %and = and i32 %70, %73, !dbg !84
  %cmp1 = icmp eq i32 %76, 0, !dbg !85
  store i1 %cmp1, i1* %cmp1.reg2mem
  %77 = load i32, i32* @x.1
  %78 = load i32, i32* @y.2
  %79 = sub i32 0, 1
  %80 = add i32 %77, %79
  %81 = sub i32 %77, 1
  %82 = mul i32 %77, %80
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %78, 10
  %86 = xor i1 %84, true
  %87 = xor i1 %85, true
  %88 = xor i1 false, true
  %89 = and i1 %86, false
  %90 = and i1 %84, %88
  %91 = and i1 %87, false
  %92 = and i1 %85, %88
  %93 = or i1 %89, %90
  %94 = or i1 %91, %92
  %95 = xor i1 %93, %94
  %96 = or i1 %86, %87
  %97 = xor i1 %96, true
  %98 = or i1 false, %88
  %99 = and i1 %97, %98
  %100 = or i1 %95, %99
  %101 = or i1 %84, %85
  %102 = select i1 %100, i32 -1026952413, i32 -797140997
  store i32 %102, i32* %switchVar
  br label %loopEnd

originalBBpart213:                                ; preds = %loopEntry
  store i32 -180145693, i32* %switchVar
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  store i1 %cmp1.reload, i1* %.reg2mem27
  br label %loopEnd

land.end:                                         ; preds = %loopEntry
  %.reload28 = load i1, i1* %.reg2mem27
  store i1 %.reload28, i1* %.reload28.reg2mem
  %103 = load i32, i32* @x.1
  %104 = load i32, i32* @y.2
  %105 = add i32 %103, 426614814
  %106 = sub i32 %105, 1
  %107 = sub i32 %106, 426614814
  %108 = sub i32 %103, 1
  %109 = mul i32 %103, %107
  %110 = urem i32 %109, 2
  %111 = icmp eq i32 %110, 0
  %112 = icmp slt i32 %104, 10
  %113 = and i1 %111, %112
  %114 = xor i1 %111, %112
  %115 = or i1 %113, %114
  %116 = or i1 %111, %112
  %117 = select i1 %115, i32 -1821648741, i32 221697535
  store i32 %117, i32* %switchVar
  br label %loopEnd

originalBB15:                                     ; preds = %loopEntry
  %.reload28.reload = load volatile i1, i1* %.reload28.reg2mem
  %land.ext = zext i1 %.reload28.reload to i32, !dbg !86
  store i32 %land.ext, i32* %land.ext.reg2mem
  %118 = load i32, i32* @x.1
  %119 = load i32, i32* @y.2
  %120 = sub i32 %118, 1033172862
  %121 = sub i32 %120, 1
  %122 = add i32 %121, 1033172862
  %123 = sub i32 %118, 1
  %124 = mul i32 %118, %122
  %125 = urem i32 %124, 2
  %126 = icmp eq i32 %125, 0
  %127 = icmp slt i32 %119, 10
  %128 = xor i1 %126, true
  %129 = xor i1 %127, true
  %130 = xor i1 true, true
  %131 = and i1 %128, true
  %132 = and i1 %126, %130
  %133 = and i1 %129, true
  %134 = and i1 %127, %130
  %135 = or i1 %131, %132
  %136 = or i1 %133, %134
  %137 = xor i1 %135, %136
  %138 = or i1 %128, %129
  %139 = xor i1 %138, true
  %140 = or i1 true, %130
  %141 = and i1 %139, %140
  %142 = or i1 %137, %141
  %143 = or i1 %126, %127
  %144 = select i1 %142, i32 -1344897182, i32 221697535
  store i32 %144, i32* %switchVar
  br label %loopEnd

originalBBpart217:                                ; preds = %loopEntry
  %land.ext.reload = load volatile i32, i32* %land.ext.reg2mem
  ret i32 %land.ext.reload, !dbg !87

originalBBalteredBB:                              ; preds = %loopEntry
  %n.addralteredBB = alloca i32, align 4
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !88, metadata !DIExpression()), !dbg !78
  %145 = load i32, i32* %n.addralteredBB, align 4, !dbg !79
  %cmpalteredBB = icmp sgt i32 %145, 0, !dbg !80
  store i32 1970465246, i32* %switchVar
  br label %loopEnd

originalBB2alteredBB:                             ; preds = %loopEntry
  %n.addr.reload22 = load volatile i32*, i32** %n.addr.reg2mem
  %146 = load i32, i32* %n.addr.reload22, align 4, !dbg !81
  %n.addr.reload = load volatile i32*, i32** %n.addr.reg2mem
  %147 = load i32, i32* %n.addr.reload, align 4, !dbg !82
  %_ = shl i32 %147, 1
  %_3 = shl i32 %147, 1
  %148 = sub i32 0, 1
  %149 = add i32 %147, %148
  %subalteredBB = sub nsw i32 %147, 1, !dbg !83
  %150 = sub i32 0, -2005801443
  %151 = sub i32 %150, %146
  %152 = add i32 %151, -2005801443
  %_4 = sub i32 0, %146
  %153 = sub i32 0, %152
  %154 = sub i32 0, %149
  %155 = add i32 %153, %154
  %156 = sub i32 0, %155
  %gen = add i32 %152, %149
  %157 = sub i32 0, %149
  %158 = add i32 %146, %157
  %_5 = sub i32 %146, %149
  %gen6 = mul i32 %158, %149
  %159 = sub i32 0, %149
  %160 = add i32 %146, %159
  %_7 = sub i32 %146, %149
  %gen8 = mul i32 %160, %149
  %161 = sub i32 %146, -1141601491
  %162 = sub i32 %161, %149
  %163 = add i32 %162, -1141601491
  %_9 = sub i32 %146, %149
  %gen10 = mul i32 %163, %149
  %_11 = shl i32 %146, %149
  %164 = xor i32 %149, -1
  %165 = xor i32 %146, %164
  %166 = and i32 %165, %146
  %andalteredBB = and i32 %146, %149, !dbg !84
  %cmp1alteredBB = icmp eq i32 %166, 0, !dbg !85
  store i32 1588773454, i32* %switchVar
  br label %loopEnd

originalBB15alteredBB:                            ; preds = %loopEntry
  %.reload28.reload29 = load volatile i1, i1* %.reload28.reg2mem
  %land.extalteredBB = zext i1 %.reload28.reload29 to i32, !dbg !86
  store i32 -1821648741, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB15alteredBB, %originalBB2alteredBB, %originalBBalteredBB, %originalBB15, %land.end, %originalBBpart213, %originalBB2, %land.rhs, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal void @bitonic_sort(i32* %arr, i32 %low, i32 %count, i32 %dir) #0 !dbg !94 {
entry:
  %.reg2mem = alloca i32
  %arr.addr = alloca i32*, align 8
  %low.addr = alloca i32, align 4
  %count.addr = alloca i32, align 4
  %dir.addr = alloca i32, align 4
  %k = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !97, metadata !DIExpression()), !dbg !98
  store i32 %low, i32* %low.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addr, metadata !99, metadata !DIExpression()), !dbg !100
  store i32 %count, i32* %count.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addr, metadata !101, metadata !DIExpression()), !dbg !102
  store i32 %dir, i32* %dir.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %dir.addr, metadata !103, metadata !DIExpression()), !dbg !104
  %0 = load i32, i32* %count.addr, align 4, !dbg !105
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -930600535, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -930600535, label %first
    i32 964826315, label %if.then
    i32 360303787, label %if.end
    i32 -692861428, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !107
  %1 = select i1 %cmp, i32 964826315, i32 360303787
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 -692861428, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %k, metadata !108, metadata !DIExpression()), !dbg !109
  %2 = load i32, i32* %count.addr, align 4, !dbg !110
  %div = sdiv i32 %2, 2, !dbg !111
  store i32 %div, i32* %k, align 4, !dbg !109
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !112
  %4 = load i32, i32* %low.addr, align 4, !dbg !113
  %5 = load i32, i32* %k, align 4, !dbg !114
  call void @bitonic_sort(i32* %3, i32 %4, i32 %5, i32 1), !dbg !115
  %6 = load i32*, i32** %arr.addr, align 8, !dbg !116
  %7 = load i32, i32* %low.addr, align 4, !dbg !117
  %8 = load i32, i32* %k, align 4, !dbg !118
  %9 = add i32 %7, 1656149390
  %10 = add i32 %9, %8
  %11 = sub i32 %10, 1656149390
  %add = add nsw i32 %7, %8, !dbg !119
  %12 = load i32, i32* %k, align 4, !dbg !120
  call void @bitonic_sort(i32* %6, i32 %11, i32 %12, i32 0), !dbg !121
  %13 = load i32*, i32** %arr.addr, align 8, !dbg !122
  %14 = load i32, i32* %low.addr, align 4, !dbg !123
  %15 = load i32, i32* %count.addr, align 4, !dbg !124
  %16 = load i32, i32* %dir.addr, align 4, !dbg !125
  call void @bitonic_merge(i32* %13, i32 %14, i32 %15, i32 %16), !dbg !126
  store i32 -692861428, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  ret void, !dbg !127

loopEnd:                                          ; preds = %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define internal void @bitonic_merge(i32* %arr, i32 %low, i32 %count, i32 %dir) #0 !dbg !128 {
entry:
  %cmp14.reg2mem = alloca i1
  %cmp2.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %arr.addr = alloca i32*, align 8
  %low.addr = alloca i32, align 4
  %count.addr = alloca i32, align 4
  %dir.addr = alloca i32, align 4
  %k = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !129, metadata !DIExpression()), !dbg !130
  store i32 %low, i32* %low.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addr, metadata !131, metadata !DIExpression()), !dbg !132
  store i32 %count, i32* %count.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addr, metadata !133, metadata !DIExpression()), !dbg !134
  store i32 %dir, i32* %dir.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %dir.addr, metadata !135, metadata !DIExpression()), !dbg !136
  %0 = load i32, i32* %count.addr, align 4, !dbg !137
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -2042909103, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar65 = load i32, i32* %switchVar
  switch i32 %switchVar65, label %switchDefault [
    i32 -2042909103, label %first
    i32 681607168, label %if.then
    i32 -1527984733, label %if.end
    i32 -600690881, label %for.cond
    i32 503841655, label %for.body
    i32 508352761, label %originalBB
    i32 1181071400, label %originalBBpart2
    i32 -507916897, label %land.lhs.true
    i32 -1790060222, label %lor.lhs.false
    i32 1116939366, label %land.lhs.true8
    i32 1575939078, label %originalBB23
    i32 -1143497399, label %originalBBpart233
    i32 974853868, label %if.then15
    i32 -1181185939, label %originalBB35
    i32 271454764, label %originalBBpart242
    i32 -425064001, label %if.end21
    i32 1141584730, label %originalBB44
    i32 -669838920, label %originalBBpart246
    i32 -1100121152, label %for.inc
    i32 -974703156, label %for.end
    i32 1887878175, label %originalBB48
    i32 -1827134030, label %originalBBpart259
    i32 1808446414, label %return
    i32 1037690213, label %originalBB61
    i32 -1549591159, label %originalBBpart263
    i32 1301913678, label %originalBBalteredBB
    i32 -303747254, label %originalBB23alteredBB
    i32 2134107321, label %originalBB35alteredBB
    i32 -80611927, label %originalBB44alteredBB
    i32 -1453121734, label %originalBB48alteredBB
    i32 1573457304, label %originalBB61alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !139
  %1 = select i1 %cmp, i32 681607168, i32 -1527984733
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1808446414, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %k, metadata !140, metadata !DIExpression()), !dbg !141
  %2 = load i32, i32* %count.addr, align 4, !dbg !142
  %div = sdiv i32 %2, 2, !dbg !143
  store i32 %div, i32* %k, align 4, !dbg !141
  call void @llvm.dbg.declare(metadata i32* %i, metadata !144, metadata !DIExpression()), !dbg !146
  %3 = load i32, i32* %low.addr, align 4, !dbg !147
  store i32 %3, i32* %i, align 4, !dbg !146
  store i32 -600690881, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %4 = load i32, i32* %i, align 4, !dbg !148
  %5 = load i32, i32* %low.addr, align 4, !dbg !150
  %6 = load i32, i32* %k, align 4, !dbg !151
  %7 = add i32 %5, -2143307397
  %8 = add i32 %7, %6
  %9 = sub i32 %8, -2143307397
  %add = add nsw i32 %5, %6, !dbg !152
  %cmp1 = icmp slt i32 %4, %9, !dbg !153
  %10 = select i1 %cmp1, i32 503841655, i32 -974703156
  store i32 %10, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %11 = load i32, i32* @x.5
  %12 = load i32, i32* @y.6
  %13 = add i32 %11, -1437248527
  %14 = sub i32 %13, 1
  %15 = sub i32 %14, -1437248527
  %16 = sub i32 %11, 1
  %17 = mul i32 %11, %15
  %18 = urem i32 %17, 2
  %19 = icmp eq i32 %18, 0
  %20 = icmp slt i32 %12, 10
  %21 = and i1 %19, %20
  %22 = xor i1 %19, %20
  %23 = or i1 %21, %22
  %24 = or i1 %19, %20
  %25 = select i1 %23, i32 508352761, i32 1301913678
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %26 = load i32, i32* %dir.addr, align 4, !dbg !154
  %cmp2 = icmp eq i32 %26, 1, !dbg !157
  store i1 %cmp2, i1* %cmp2.reg2mem
  %27 = load i32, i32* @x.5
  %28 = load i32, i32* @y.6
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
  %52 = select i1 %50, i32 1181071400, i32 1301913678
  store i32 %52, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp2.reload = load volatile i1, i1* %cmp2.reg2mem
  %53 = select i1 %cmp2.reload, i32 -507916897, i32 -1790060222
  store i32 %53, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %54 = load i32*, i32** %arr.addr, align 8, !dbg !158
  %55 = load i32, i32* %i, align 4, !dbg !159
  %idxprom = sext i32 %55 to i64, !dbg !158
  %arrayidx = getelementptr inbounds i32, i32* %54, i64 %idxprom, !dbg !158
  %56 = load i32, i32* %arrayidx, align 4, !dbg !158
  %57 = load i32*, i32** %arr.addr, align 8, !dbg !160
  %58 = load i32, i32* %i, align 4, !dbg !161
  %59 = load i32, i32* %k, align 4, !dbg !162
  %60 = sub i32 0, %59
  %61 = sub i32 %58, %60
  %add3 = add nsw i32 %58, %59, !dbg !163
  %idxprom4 = sext i32 %61 to i64, !dbg !160
  %arrayidx5 = getelementptr inbounds i32, i32* %57, i64 %idxprom4, !dbg !160
  %62 = load i32, i32* %arrayidx5, align 4, !dbg !160
  %cmp6 = icmp sgt i32 %56, %62, !dbg !164
  %63 = select i1 %cmp6, i32 974853868, i32 -1790060222
  store i32 %63, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %64 = load i32, i32* %dir.addr, align 4, !dbg !165
  %cmp7 = icmp eq i32 %64, 0, !dbg !166
  %65 = select i1 %cmp7, i32 1116939366, i32 -425064001
  store i32 %65, i32* %switchVar
  br label %loopEnd

land.lhs.true8:                                   ; preds = %loopEntry
  %66 = load i32, i32* @x.5
  %67 = load i32, i32* @y.6
  %68 = add i32 %66, 444875560
  %69 = sub i32 %68, 1
  %70 = sub i32 %69, 444875560
  %71 = sub i32 %66, 1
  %72 = mul i32 %66, %70
  %73 = urem i32 %72, 2
  %74 = icmp eq i32 %73, 0
  %75 = icmp slt i32 %67, 10
  %76 = xor i1 %74, true
  %77 = xor i1 %75, true
  %78 = xor i1 true, true
  %79 = and i1 %76, true
  %80 = and i1 %74, %78
  %81 = and i1 %77, true
  %82 = and i1 %75, %78
  %83 = or i1 %79, %80
  %84 = or i1 %81, %82
  %85 = xor i1 %83, %84
  %86 = or i1 %76, %77
  %87 = xor i1 %86, true
  %88 = or i1 true, %78
  %89 = and i1 %87, %88
  %90 = or i1 %85, %89
  %91 = or i1 %74, %75
  %92 = select i1 %90, i32 1575939078, i32 -303747254
  store i32 %92, i32* %switchVar
  br label %loopEnd

originalBB23:                                     ; preds = %loopEntry
  %93 = load i32*, i32** %arr.addr, align 8, !dbg !167
  %94 = load i32, i32* %i, align 4, !dbg !168
  %idxprom9 = sext i32 %94 to i64, !dbg !167
  %arrayidx10 = getelementptr inbounds i32, i32* %93, i64 %idxprom9, !dbg !167
  %95 = load i32, i32* %arrayidx10, align 4, !dbg !167
  %96 = load i32*, i32** %arr.addr, align 8, !dbg !169
  %97 = load i32, i32* %i, align 4, !dbg !170
  %98 = load i32, i32* %k, align 4, !dbg !171
  %99 = add i32 %97, 1258659363
  %100 = add i32 %99, %98
  %101 = sub i32 %100, 1258659363
  %add11 = add nsw i32 %97, %98, !dbg !172
  %idxprom12 = sext i32 %101 to i64, !dbg !169
  %arrayidx13 = getelementptr inbounds i32, i32* %96, i64 %idxprom12, !dbg !169
  %102 = load i32, i32* %arrayidx13, align 4, !dbg !169
  %cmp14 = icmp slt i32 %95, %102, !dbg !173
  store i1 %cmp14, i1* %cmp14.reg2mem
  %103 = load i32, i32* @x.5
  %104 = load i32, i32* @y.6
  %105 = sub i32 0, 1
  %106 = add i32 %103, %105
  %107 = sub i32 %103, 1
  %108 = mul i32 %103, %106
  %109 = urem i32 %108, 2
  %110 = icmp eq i32 %109, 0
  %111 = icmp slt i32 %104, 10
  %112 = and i1 %110, %111
  %113 = xor i1 %110, %111
  %114 = or i1 %112, %113
  %115 = or i1 %110, %111
  %116 = select i1 %114, i32 -1143497399, i32 -303747254
  store i32 %116, i32* %switchVar
  br label %loopEnd

originalBBpart233:                                ; preds = %loopEntry
  %cmp14.reload = load volatile i1, i1* %cmp14.reg2mem
  %117 = select i1 %cmp14.reload, i32 974853868, i32 -425064001
  store i32 %117, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %118 = load i32, i32* @x.5
  %119 = load i32, i32* @y.6
  %120 = sub i32 %118, -1679204833
  %121 = sub i32 %120, 1
  %122 = add i32 %121, -1679204833
  %123 = sub i32 %118, 1
  %124 = mul i32 %118, %122
  %125 = urem i32 %124, 2
  %126 = icmp eq i32 %125, 0
  %127 = icmp slt i32 %119, 10
  %128 = and i1 %126, %127
  %129 = xor i1 %126, %127
  %130 = or i1 %128, %129
  %131 = or i1 %126, %127
  %132 = select i1 %130, i32 -1181185939, i32 2134107321
  store i32 %132, i32* %switchVar
  br label %loopEnd

originalBB35:                                     ; preds = %loopEntry
  %133 = load i32*, i32** %arr.addr, align 8, !dbg !174
  %134 = load i32, i32* %i, align 4, !dbg !176
  %idxprom16 = sext i32 %134 to i64, !dbg !174
  %arrayidx17 = getelementptr inbounds i32, i32* %133, i64 %idxprom16, !dbg !174
  %135 = load i32*, i32** %arr.addr, align 8, !dbg !177
  %136 = load i32, i32* %i, align 4, !dbg !178
  %137 = load i32, i32* %k, align 4, !dbg !179
  %138 = sub i32 %136, -1890828649
  %139 = add i32 %138, %137
  %140 = add i32 %139, -1890828649
  %add18 = add nsw i32 %136, %137, !dbg !180
  %idxprom19 = sext i32 %140 to i64, !dbg !177
  %arrayidx20 = getelementptr inbounds i32, i32* %135, i64 %idxprom19, !dbg !177
  call void @swap(i32* %arrayidx17, i32* %arrayidx20), !dbg !181
  %141 = load i32, i32* @x.5
  %142 = load i32, i32* @y.6
  %143 = add i32 %141, 198346173
  %144 = sub i32 %143, 1
  %145 = sub i32 %144, 198346173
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
  %167 = select i1 %165, i32 271454764, i32 2134107321
  store i32 %167, i32* %switchVar
  br label %loopEnd

originalBBpart242:                                ; preds = %loopEntry
  store i32 -425064001, i32* %switchVar
  br label %loopEnd

if.end21:                                         ; preds = %loopEntry
  %168 = load i32, i32* @x.5
  %169 = load i32, i32* @y.6
  %170 = add i32 %168, -1687252439
  %171 = sub i32 %170, 1
  %172 = sub i32 %171, -1687252439
  %173 = sub i32 %168, 1
  %174 = mul i32 %168, %172
  %175 = urem i32 %174, 2
  %176 = icmp eq i32 %175, 0
  %177 = icmp slt i32 %169, 10
  %178 = xor i1 %176, true
  %179 = xor i1 %177, true
  %180 = xor i1 false, true
  %181 = and i1 %178, false
  %182 = and i1 %176, %180
  %183 = and i1 %179, false
  %184 = and i1 %177, %180
  %185 = or i1 %181, %182
  %186 = or i1 %183, %184
  %187 = xor i1 %185, %186
  %188 = or i1 %178, %179
  %189 = xor i1 %188, true
  %190 = or i1 false, %180
  %191 = and i1 %189, %190
  %192 = or i1 %187, %191
  %193 = or i1 %176, %177
  %194 = select i1 %192, i32 1141584730, i32 -80611927
  store i32 %194, i32* %switchVar
  br label %loopEnd

originalBB44:                                     ; preds = %loopEntry
  %195 = load i32, i32* @x.5
  %196 = load i32, i32* @y.6
  %197 = sub i32 0, 1
  %198 = add i32 %195, %197
  %199 = sub i32 %195, 1
  %200 = mul i32 %195, %198
  %201 = urem i32 %200, 2
  %202 = icmp eq i32 %201, 0
  %203 = icmp slt i32 %196, 10
  %204 = and i1 %202, %203
  %205 = xor i1 %202, %203
  %206 = or i1 %204, %205
  %207 = or i1 %202, %203
  %208 = select i1 %206, i32 -669838920, i32 -80611927
  store i32 %208, i32* %switchVar
  br label %loopEnd

originalBBpart246:                                ; preds = %loopEntry
  store i32 -1100121152, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %209 = load i32, i32* %i, align 4, !dbg !182
  %210 = sub i32 0, %209
  %211 = sub i32 0, 1
  %212 = add i32 %210, %211
  %213 = sub i32 0, %212
  %inc = add nsw i32 %209, 1, !dbg !182
  store i32 %213, i32* %i, align 4, !dbg !182
  store i32 -600690881, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %214 = load i32, i32* @x.5
  %215 = load i32, i32* @y.6
  %216 = add i32 %214, 301276559
  %217 = sub i32 %216, 1
  %218 = sub i32 %217, 301276559
  %219 = sub i32 %214, 1
  %220 = mul i32 %214, %218
  %221 = urem i32 %220, 2
  %222 = icmp eq i32 %221, 0
  %223 = icmp slt i32 %215, 10
  %224 = xor i1 %222, true
  %225 = xor i1 %223, true
  %226 = xor i1 false, true
  %227 = and i1 %224, false
  %228 = and i1 %222, %226
  %229 = and i1 %225, false
  %230 = and i1 %223, %226
  %231 = or i1 %227, %228
  %232 = or i1 %229, %230
  %233 = xor i1 %231, %232
  %234 = or i1 %224, %225
  %235 = xor i1 %234, true
  %236 = or i1 false, %226
  %237 = and i1 %235, %236
  %238 = or i1 %233, %237
  %239 = or i1 %222, %223
  %240 = select i1 %238, i32 1887878175, i32 -1453121734
  store i32 %240, i32* %switchVar
  br label %loopEnd

originalBB48:                                     ; preds = %loopEntry
  %241 = load i32*, i32** %arr.addr, align 8, !dbg !183
  %242 = load i32, i32* %low.addr, align 4, !dbg !184
  %243 = load i32, i32* %k, align 4, !dbg !185
  %244 = load i32, i32* %dir.addr, align 4, !dbg !186
  call void @bitonic_merge(i32* %241, i32 %242, i32 %243, i32 %244), !dbg !187
  %245 = load i32*, i32** %arr.addr, align 8, !dbg !188
  %246 = load i32, i32* %low.addr, align 4, !dbg !189
  %247 = load i32, i32* %k, align 4, !dbg !190
  %248 = add i32 %246, 1167733892
  %249 = add i32 %248, %247
  %250 = sub i32 %249, 1167733892
  %add22 = add nsw i32 %246, %247, !dbg !191
  %251 = load i32, i32* %k, align 4, !dbg !192
  %252 = load i32, i32* %dir.addr, align 4, !dbg !193
  call void @bitonic_merge(i32* %245, i32 %250, i32 %251, i32 %252), !dbg !194
  %253 = load i32, i32* @x.5
  %254 = load i32, i32* @y.6
  %255 = sub i32 %253, -1400030901
  %256 = sub i32 %255, 1
  %257 = add i32 %256, -1400030901
  %258 = sub i32 %253, 1
  %259 = mul i32 %253, %257
  %260 = urem i32 %259, 2
  %261 = icmp eq i32 %260, 0
  %262 = icmp slt i32 %254, 10
  %263 = xor i1 %261, true
  %264 = xor i1 %262, true
  %265 = xor i1 true, true
  %266 = and i1 %263, true
  %267 = and i1 %261, %265
  %268 = and i1 %264, true
  %269 = and i1 %262, %265
  %270 = or i1 %266, %267
  %271 = or i1 %268, %269
  %272 = xor i1 %270, %271
  %273 = or i1 %263, %264
  %274 = xor i1 %273, true
  %275 = or i1 true, %265
  %276 = and i1 %274, %275
  %277 = or i1 %272, %276
  %278 = or i1 %261, %262
  %279 = select i1 %277, i32 -1827134030, i32 -1453121734
  store i32 %279, i32* %switchVar
  br label %loopEnd

originalBBpart259:                                ; preds = %loopEntry
  store i32 1808446414, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %280 = load i32, i32* @x.5
  %281 = load i32, i32* @y.6
  %282 = sub i32 %280, 826253863
  %283 = sub i32 %282, 1
  %284 = add i32 %283, 826253863
  %285 = sub i32 %280, 1
  %286 = mul i32 %280, %284
  %287 = urem i32 %286, 2
  %288 = icmp eq i32 %287, 0
  %289 = icmp slt i32 %281, 10
  %290 = xor i1 %288, true
  %291 = xor i1 %289, true
  %292 = xor i1 false, true
  %293 = and i1 %290, false
  %294 = and i1 %288, %292
  %295 = and i1 %291, false
  %296 = and i1 %289, %292
  %297 = or i1 %293, %294
  %298 = or i1 %295, %296
  %299 = xor i1 %297, %298
  %300 = or i1 %290, %291
  %301 = xor i1 %300, true
  %302 = or i1 false, %292
  %303 = and i1 %301, %302
  %304 = or i1 %299, %303
  %305 = or i1 %288, %289
  %306 = select i1 %304, i32 1037690213, i32 1573457304
  store i32 %306, i32* %switchVar
  br label %loopEnd

originalBB61:                                     ; preds = %loopEntry
  %307 = load i32, i32* @x.5
  %308 = load i32, i32* @y.6
  %309 = sub i32 %307, -1636329840
  %310 = sub i32 %309, 1
  %311 = add i32 %310, -1636329840
  %312 = sub i32 %307, 1
  %313 = mul i32 %307, %311
  %314 = urem i32 %313, 2
  %315 = icmp eq i32 %314, 0
  %316 = icmp slt i32 %308, 10
  %317 = and i1 %315, %316
  %318 = xor i1 %315, %316
  %319 = or i1 %317, %318
  %320 = or i1 %315, %316
  %321 = select i1 %319, i32 -1549591159, i32 1573457304
  store i32 %321, i32* %switchVar
  br label %loopEnd

originalBBpart263:                                ; preds = %loopEntry
  ret void, !dbg !195

originalBBalteredBB:                              ; preds = %loopEntry
  %322 = load i32, i32* %dir.addr, align 4, !dbg !154
  %cmp2alteredBB = icmp eq i32 %322, 1, !dbg !157
  store i32 508352761, i32* %switchVar
  br label %loopEnd

originalBB23alteredBB:                            ; preds = %loopEntry
  %323 = load i32*, i32** %arr.addr, align 8, !dbg !167
  %324 = load i32, i32* %i, align 4, !dbg !168
  %idxprom9alteredBB = sext i32 %324 to i64, !dbg !167
  %arrayidx10alteredBB = getelementptr inbounds i32, i32* %323, i64 %idxprom9alteredBB, !dbg !167
  %325 = load i32, i32* %arrayidx10alteredBB, align 4, !dbg !167
  %326 = load i32*, i32** %arr.addr, align 8, !dbg !169
  %327 = load i32, i32* %i, align 4, !dbg !170
  %328 = load i32, i32* %k, align 4, !dbg !171
  %329 = add i32 0, 1147389537
  %330 = sub i32 %329, %327
  %331 = sub i32 %330, 1147389537
  %_ = sub i32 0, %327
  %332 = sub i32 0, %328
  %333 = sub i32 %331, %332
  %gen = add i32 %331, %328
  %334 = add i32 %327, -1909947399
  %335 = sub i32 %334, %328
  %336 = sub i32 %335, -1909947399
  %_24 = sub i32 %327, %328
  %gen25 = mul i32 %336, %328
  %_26 = shl i32 %327, %328
  %337 = add i32 0, 791716516
  %338 = sub i32 %337, %327
  %339 = sub i32 %338, 791716516
  %_27 = sub i32 0, %327
  %340 = sub i32 %339, -1400351455
  %341 = add i32 %340, %328
  %342 = add i32 %341, -1400351455
  %gen28 = add i32 %339, %328
  %343 = sub i32 0, 1471235449
  %344 = sub i32 %343, %327
  %345 = add i32 %344, 1471235449
  %_29 = sub i32 0, %327
  %346 = sub i32 0, %328
  %347 = sub i32 %345, %346
  %gen30 = add i32 %345, %328
  %_31 = shl i32 %327, %328
  %348 = sub i32 0, %327
  %349 = sub i32 0, %328
  %350 = add i32 %348, %349
  %351 = sub i32 0, %350
  %add11alteredBB = add nsw i32 %327, %328, !dbg !172
  %idxprom12alteredBB = sext i32 %351 to i64, !dbg !169
  %arrayidx13alteredBB = getelementptr inbounds i32, i32* %326, i64 %idxprom12alteredBB, !dbg !169
  %352 = load i32, i32* %arrayidx13alteredBB, align 4, !dbg !169
  %cmp14alteredBB = icmp slt i32 %325, %352, !dbg !173
  store i32 1575939078, i32* %switchVar
  br label %loopEnd

originalBB35alteredBB:                            ; preds = %loopEntry
  %353 = load i32*, i32** %arr.addr, align 8, !dbg !174
  %354 = load i32, i32* %i, align 4, !dbg !176
  %idxprom16alteredBB = sext i32 %354 to i64, !dbg !174
  %arrayidx17alteredBB = getelementptr inbounds i32, i32* %353, i64 %idxprom16alteredBB, !dbg !174
  %355 = load i32*, i32** %arr.addr, align 8, !dbg !177
  %356 = load i32, i32* %i, align 4, !dbg !178
  %357 = load i32, i32* %k, align 4, !dbg !179
  %358 = sub i32 0, %356
  %359 = add i32 0, %358
  %_36 = sub i32 0, %356
  %360 = sub i32 0, %357
  %361 = sub i32 %359, %360
  %gen37 = add i32 %359, %357
  %362 = add i32 0, 2087810734
  %363 = sub i32 %362, %356
  %364 = sub i32 %363, 2087810734
  %_38 = sub i32 0, %356
  %365 = add i32 %364, 147303634
  %366 = add i32 %365, %357
  %367 = sub i32 %366, 147303634
  %gen39 = add i32 %364, %357
  %_40 = shl i32 %356, %357
  %368 = add i32 %356, 137805544
  %369 = add i32 %368, %357
  %370 = sub i32 %369, 137805544
  %add18alteredBB = add nsw i32 %356, %357, !dbg !180
  %idxprom19alteredBB = sext i32 %370 to i64, !dbg !177
  %arrayidx20alteredBB = getelementptr inbounds i32, i32* %355, i64 %idxprom19alteredBB, !dbg !177
  call void @swap(i32* %arrayidx17alteredBB, i32* %arrayidx20alteredBB), !dbg !181
  store i32 -1181185939, i32* %switchVar
  br label %loopEnd

originalBB44alteredBB:                            ; preds = %loopEntry
  store i32 1141584730, i32* %switchVar
  br label %loopEnd

originalBB48alteredBB:                            ; preds = %loopEntry
  %371 = load i32*, i32** %arr.addr, align 8, !dbg !183
  %372 = load i32, i32* %low.addr, align 4, !dbg !184
  %373 = load i32, i32* %k, align 4, !dbg !185
  %374 = load i32, i32* %dir.addr, align 4, !dbg !186
  call void @bitonic_merge(i32* %371, i32 %372, i32 %373, i32 %374), !dbg !187
  %375 = load i32*, i32** %arr.addr, align 8, !dbg !188
  %376 = load i32, i32* %low.addr, align 4, !dbg !189
  %377 = load i32, i32* %k, align 4, !dbg !190
  %378 = sub i32 0, %377
  %379 = add i32 %376, %378
  %_49 = sub i32 %376, %377
  %gen50 = mul i32 %379, %377
  %380 = sub i32 0, %376
  %381 = add i32 0, %380
  %_51 = sub i32 0, %376
  %382 = sub i32 0, %381
  %383 = sub i32 0, %377
  %384 = add i32 %382, %383
  %385 = sub i32 0, %384
  %gen52 = add i32 %381, %377
  %_53 = shl i32 %376, %377
  %386 = sub i32 0, %377
  %387 = add i32 %376, %386
  %_54 = sub i32 %376, %377
  %gen55 = mul i32 %387, %377
  %388 = sub i32 0, %376
  %389 = add i32 0, %388
  %_56 = sub i32 0, %376
  %390 = sub i32 %389, -310410361
  %391 = add i32 %390, %377
  %392 = add i32 %391, -310410361
  %gen57 = add i32 %389, %377
  %393 = sub i32 %376, 284154384
  %394 = add i32 %393, %377
  %395 = add i32 %394, 284154384
  %add22alteredBB = add nsw i32 %376, %377, !dbg !191
  %396 = load i32, i32* %k, align 4, !dbg !192
  %397 = load i32, i32* %dir.addr, align 4, !dbg !193
  call void @bitonic_merge(i32* %375, i32 %395, i32 %396, i32 %397), !dbg !194
  store i32 1887878175, i32* %switchVar
  br label %loopEnd

originalBB61alteredBB:                            ; preds = %loopEntry
  store i32 1037690213, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB61alteredBB, %originalBB48alteredBB, %originalBB44alteredBB, %originalBB35alteredBB, %originalBB23alteredBB, %originalBBalteredBB, %originalBB61, %return, %originalBBpart259, %originalBB48, %for.end, %for.inc, %originalBBpart246, %originalBB44, %if.end21, %originalBBpart242, %originalBB35, %if.then15, %originalBBpart233, %originalBB23, %land.lhs.true8, %lor.lhs.false, %land.lhs.true, %originalBBpart2, %originalBB, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define internal void @swap(i32* %a, i32* %b) #0 !dbg !196 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !199, metadata !DIExpression()), !dbg !200
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !201, metadata !DIExpression()), !dbg !202
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !203, metadata !DIExpression()), !dbg !204
  %0 = load i32*, i32** %a.addr, align 8, !dbg !205
  %1 = load i32, i32* %0, align 4, !dbg !206
  store i32 %1, i32* %tmp, align 4, !dbg !204
  %2 = load i32*, i32** %b.addr, align 8, !dbg !207
  %3 = load i32, i32* %2, align 4, !dbg !208
  %4 = load i32*, i32** %a.addr, align 8, !dbg !209
  store i32 %3, i32* %4, align 4, !dbg !210
  %5 = load i32, i32* %tmp, align 4, !dbg !211
  %6 = load i32*, i32** %b.addr, align 8, !dbg !212
  store i32 %5, i32* %6, align 4, !dbg !213
  ret void, !dbg !214
}

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bitonic_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bitonic_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 58, type: !16, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 58, type: !7)
!22 = !DILocation(line: 58, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 58, type: !18)
!24 = !DILocation(line: 58, column: 26, scope: !15)
!25 = !DILocation(line: 59, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 59, column: 9)
!27 = !DILocation(line: 59, column: 14, scope: !26)
!28 = !DILocation(line: 59, column: 20, scope: !26)
!29 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 61, type: !7)
!30 = !DILocation(line: 61, column: 9, scope: !15)
!31 = !DILocation(line: 61, column: 13, scope: !15)
!32 = !DILocation(line: 61, column: 18, scope: !15)
!33 = !DILocation(line: 63, column: 26, scope: !34)
!34 = distinct !DILexicalBlock(scope: !15, file: !10, line: 63, column: 9)
!35 = !DILocation(line: 63, column: 10, scope: !34)
!36 = !DILocation(line: 64, column: 9, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !10, line: 63, column: 30)
!38 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 67, type: !6)
!39 = !DILocation(line: 67, column: 10, scope: !15)
!40 = !DILocation(line: 67, column: 46, scope: !15)
!41 = !DILocation(line: 67, column: 31, scope: !15)
!42 = !DILocation(line: 67, column: 48, scope: !15)
!43 = !DILocation(line: 67, column: 24, scope: !15)
!44 = !DILocation(line: 67, column: 17, scope: !15)
!45 = !DILocation(line: 68, column: 10, scope: !46)
!46 = distinct !DILexicalBlock(scope: !15, file: !10, line: 68, column: 9)
!47 = !DILocation(line: 68, column: 16, scope: !46)
!48 = !DILocalVariable(name: "i", scope: !49, file: !10, line: 70, type: !7)
!49 = distinct !DILexicalBlock(scope: !15, file: !10, line: 70, column: 5)
!50 = !DILocation(line: 70, column: 14, scope: !49)
!51 = !DILocation(line: 70, column: 21, scope: !52)
!52 = distinct !DILexicalBlock(scope: !49, file: !10, line: 70, column: 5)
!53 = !DILocation(line: 70, column: 25, scope: !52)
!54 = !DILocation(line: 70, column: 23, scope: !52)
!55 = !DILocation(line: 71, column: 24, scope: !56)
!56 = distinct !DILexicalBlock(scope: !52, file: !10, line: 70, column: 33)
!57 = !DILocation(line: 71, column: 29, scope: !56)
!58 = !DILocation(line: 71, column: 31, scope: !56)
!59 = !DILocation(line: 71, column: 19, scope: !56)
!60 = !DILocation(line: 71, column: 9, scope: !56)
!61 = !DILocation(line: 71, column: 14, scope: !56)
!62 = !DILocation(line: 71, column: 17, scope: !56)
!63 = !DILocation(line: 70, column: 29, scope: !52)
!64 = !DILocation(line: 74, column: 18, scope: !15)
!65 = !DILocation(line: 74, column: 27, scope: !15)
!66 = !DILocation(line: 74, column: 5, scope: !15)
!67 = !DILocation(line: 76, column: 14, scope: !15)
!68 = !DILocation(line: 76, column: 12, scope: !15)
!69 = !DILocation(line: 78, column: 10, scope: !15)
!70 = !DILocation(line: 78, column: 5, scope: !15)
!71 = !DILocation(line: 80, column: 5, scope: !15)
!72 = !DILocation(line: 81, column: 5, scope: !15)
!73 = !DILocation(line: 82, column: 1, scope: !15)
!74 = distinct !DISubprogram(name: "is_power_of_two", scope: !10, file: !10, line: 54, type: !75, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!75 = !DISubroutineType(types: !76)
!76 = !{!7, !7}
!77 = !DILocalVariable(name: "n", arg: 1, scope: !74, file: !10, line: 54, type: !7)
!78 = !DILocation(line: 54, column: 32, scope: !74)
!79 = !DILocation(line: 55, column: 13, scope: !74)
!80 = !DILocation(line: 55, column: 15, scope: !74)
!81 = !DILocation(line: 55, column: 25, scope: !74)
!82 = !DILocation(line: 55, column: 30, scope: !74)
!83 = !DILocation(line: 55, column: 32, scope: !74)
!84 = !DILocation(line: 55, column: 27, scope: !74)
!85 = !DILocation(line: 55, column: 38, scope: !74)
!86 = !DILocation(line: 55, column: 20, scope: !74)
!87 = !DILocation(line: 55, column: 5, scope: !74)
!88 = !DILocalVariable(name: "n", arg: 1, scope: !89, file: !10, line: 54, type: !7)
!89 = distinct !DISubprogram(name: "is_power_of_two", scope: !10, file: !10, line: 54, type: !75, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !90, retainedNodes: !4)
!90 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !91, splitDebugInlining: false, nameTableKind: None)
!91 = !{!92}
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(name: "result", scope: !90, file: !10, line: 16, type: !7, isLocal: false, isDefinition: true)
!94 = distinct !DISubprogram(name: "bitonic_sort", scope: !10, file: !10, line: 44, type: !95, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!95 = !DISubroutineType(types: !96)
!96 = !{null, !6, !7, !7, !7}
!97 = !DILocalVariable(name: "arr", arg: 1, scope: !94, file: !10, line: 44, type: !6)
!98 = !DILocation(line: 44, column: 31, scope: !94)
!99 = !DILocalVariable(name: "low", arg: 2, scope: !94, file: !10, line: 44, type: !7)
!100 = !DILocation(line: 44, column: 40, scope: !94)
!101 = !DILocalVariable(name: "count", arg: 3, scope: !94, file: !10, line: 44, type: !7)
!102 = !DILocation(line: 44, column: 49, scope: !94)
!103 = !DILocalVariable(name: "dir", arg: 4, scope: !94, file: !10, line: 44, type: !7)
!104 = !DILocation(line: 44, column: 60, scope: !94)
!105 = !DILocation(line: 45, column: 9, scope: !106)
!106 = distinct !DILexicalBlock(scope: !94, file: !10, line: 45, column: 9)
!107 = !DILocation(line: 45, column: 15, scope: !106)
!108 = !DILocalVariable(name: "k", scope: !94, file: !10, line: 47, type: !7)
!109 = !DILocation(line: 47, column: 9, scope: !94)
!110 = !DILocation(line: 47, column: 13, scope: !94)
!111 = !DILocation(line: 47, column: 19, scope: !94)
!112 = !DILocation(line: 49, column: 18, scope: !94)
!113 = !DILocation(line: 49, column: 23, scope: !94)
!114 = !DILocation(line: 49, column: 28, scope: !94)
!115 = !DILocation(line: 49, column: 5, scope: !94)
!116 = !DILocation(line: 50, column: 18, scope: !94)
!117 = !DILocation(line: 50, column: 23, scope: !94)
!118 = !DILocation(line: 50, column: 29, scope: !94)
!119 = !DILocation(line: 50, column: 27, scope: !94)
!120 = !DILocation(line: 50, column: 32, scope: !94)
!121 = !DILocation(line: 50, column: 5, scope: !94)
!122 = !DILocation(line: 51, column: 19, scope: !94)
!123 = !DILocation(line: 51, column: 24, scope: !94)
!124 = !DILocation(line: 51, column: 29, scope: !94)
!125 = !DILocation(line: 51, column: 36, scope: !94)
!126 = !DILocation(line: 51, column: 5, scope: !94)
!127 = !DILocation(line: 52, column: 1, scope: !94)
!128 = distinct !DISubprogram(name: "bitonic_merge", scope: !10, file: !10, line: 29, type: !95, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!129 = !DILocalVariable(name: "arr", arg: 1, scope: !128, file: !10, line: 29, type: !6)
!130 = !DILocation(line: 29, column: 32, scope: !128)
!131 = !DILocalVariable(name: "low", arg: 2, scope: !128, file: !10, line: 29, type: !7)
!132 = !DILocation(line: 29, column: 41, scope: !128)
!133 = !DILocalVariable(name: "count", arg: 3, scope: !128, file: !10, line: 29, type: !7)
!134 = !DILocation(line: 29, column: 50, scope: !128)
!135 = !DILocalVariable(name: "dir", arg: 4, scope: !128, file: !10, line: 29, type: !7)
!136 = !DILocation(line: 29, column: 61, scope: !128)
!137 = !DILocation(line: 30, column: 9, scope: !138)
!138 = distinct !DILexicalBlock(scope: !128, file: !10, line: 30, column: 9)
!139 = !DILocation(line: 30, column: 15, scope: !138)
!140 = !DILocalVariable(name: "k", scope: !128, file: !10, line: 32, type: !7)
!141 = !DILocation(line: 32, column: 9, scope: !128)
!142 = !DILocation(line: 32, column: 13, scope: !128)
!143 = !DILocation(line: 32, column: 19, scope: !128)
!144 = !DILocalVariable(name: "i", scope: !145, file: !10, line: 33, type: !7)
!145 = distinct !DILexicalBlock(scope: !128, file: !10, line: 33, column: 5)
!146 = !DILocation(line: 33, column: 14, scope: !145)
!147 = !DILocation(line: 33, column: 18, scope: !145)
!148 = !DILocation(line: 33, column: 23, scope: !149)
!149 = distinct !DILexicalBlock(scope: !145, file: !10, line: 33, column: 5)
!150 = !DILocation(line: 33, column: 27, scope: !149)
!151 = !DILocation(line: 33, column: 33, scope: !149)
!152 = !DILocation(line: 33, column: 31, scope: !149)
!153 = !DILocation(line: 33, column: 25, scope: !149)
!154 = !DILocation(line: 34, column: 14, scope: !155)
!155 = distinct !DILexicalBlock(scope: !156, file: !10, line: 34, column: 13)
!156 = distinct !DILexicalBlock(scope: !149, file: !10, line: 33, column: 41)
!157 = !DILocation(line: 34, column: 18, scope: !155)
!158 = !DILocation(line: 34, column: 26, scope: !155)
!159 = !DILocation(line: 34, column: 30, scope: !155)
!160 = !DILocation(line: 34, column: 35, scope: !155)
!161 = !DILocation(line: 34, column: 39, scope: !155)
!162 = !DILocation(line: 34, column: 43, scope: !155)
!163 = !DILocation(line: 34, column: 41, scope: !155)
!164 = !DILocation(line: 34, column: 33, scope: !155)
!165 = !DILocation(line: 35, column: 14, scope: !155)
!166 = !DILocation(line: 35, column: 18, scope: !155)
!167 = !DILocation(line: 35, column: 26, scope: !155)
!168 = !DILocation(line: 35, column: 30, scope: !155)
!169 = !DILocation(line: 35, column: 35, scope: !155)
!170 = !DILocation(line: 35, column: 39, scope: !155)
!171 = !DILocation(line: 35, column: 43, scope: !155)
!172 = !DILocation(line: 35, column: 41, scope: !155)
!173 = !DILocation(line: 35, column: 33, scope: !155)
!174 = !DILocation(line: 36, column: 19, scope: !175)
!175 = distinct !DILexicalBlock(scope: !155, file: !10, line: 35, column: 48)
!176 = !DILocation(line: 36, column: 23, scope: !175)
!177 = !DILocation(line: 36, column: 28, scope: !175)
!178 = !DILocation(line: 36, column: 32, scope: !175)
!179 = !DILocation(line: 36, column: 36, scope: !175)
!180 = !DILocation(line: 36, column: 34, scope: !175)
!181 = !DILocation(line: 36, column: 13, scope: !175)
!182 = !DILocation(line: 33, column: 37, scope: !149)
!183 = !DILocation(line: 40, column: 19, scope: !128)
!184 = !DILocation(line: 40, column: 24, scope: !128)
!185 = !DILocation(line: 40, column: 29, scope: !128)
!186 = !DILocation(line: 40, column: 32, scope: !128)
!187 = !DILocation(line: 40, column: 5, scope: !128)
!188 = !DILocation(line: 41, column: 19, scope: !128)
!189 = !DILocation(line: 41, column: 24, scope: !128)
!190 = !DILocation(line: 41, column: 30, scope: !128)
!191 = !DILocation(line: 41, column: 28, scope: !128)
!192 = !DILocation(line: 41, column: 33, scope: !128)
!193 = !DILocation(line: 41, column: 36, scope: !128)
!194 = !DILocation(line: 41, column: 5, scope: !128)
!195 = !DILocation(line: 42, column: 1, scope: !128)
!196 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 23, type: !197, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!197 = !DISubroutineType(types: !198)
!198 = !{null, !6, !6}
!199 = !DILocalVariable(name: "a", arg: 1, scope: !196, file: !10, line: 23, type: !6)
!200 = !DILocation(line: 23, column: 23, scope: !196)
!201 = !DILocalVariable(name: "b", arg: 2, scope: !196, file: !10, line: 23, type: !6)
!202 = !DILocation(line: 23, column: 31, scope: !196)
!203 = !DILocalVariable(name: "tmp", scope: !196, file: !10, line: 24, type: !7)
!204 = !DILocation(line: 24, column: 9, scope: !196)
!205 = !DILocation(line: 24, column: 16, scope: !196)
!206 = !DILocation(line: 24, column: 15, scope: !196)
!207 = !DILocation(line: 25, column: 11, scope: !196)
!208 = !DILocation(line: 25, column: 10, scope: !196)
!209 = !DILocation(line: 25, column: 6, scope: !196)
!210 = !DILocation(line: 25, column: 8, scope: !196)
!211 = !DILocation(line: 26, column: 10, scope: !196)
!212 = !DILocation(line: 26, column: 6, scope: !196)
!213 = !DILocation(line: 26, column: 8, scope: !196)
!214 = !DILocation(line: 27, column: 1, scope: !196)

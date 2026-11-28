; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/radix_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/radix_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !16 {
entry:
  %cmp106.reg2mem = alloca i1
  %cmp57.reg2mem = alloca i1
  %cmp44.reg2mem = alloca i1
  %cmp30.reg2mem = alloca i1
  %cmp20.reg2mem = alloca i1
  %tobool.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %tmp = alloca i32*, align 8
  %i = alloca i32, align 4
  %count = alloca [256 x i32], align 16
  %byte = alloca i32, align 4
  %i18 = alloca i32, align 4
  %i28 = alloca i32, align 4
  %key = alloca i32, align 4
  %digit = alloca i32, align 4
  %sum = alloca i32, align 4
  %i42 = alloca i32, align 4
  %c = alloca i32, align 4
  %i55 = alloca i32, align 4
  %key60 = alloca i32, align 4
  %digit63 = alloca i32, align 4
  %i77 = alloca i32, align 4
  %first_neg = alloca i32, align 4
  %i92 = alloca i32, align 4
  %idx = alloca i32, align 4
  %i109 = alloca i32, align 4
  %i122 = alloca i32, align 4
  %i135 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !22, metadata !DIExpression()), !dbg !23
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !24, metadata !DIExpression()), !dbg !25
  %0 = load i32, i32* %argc.addr, align 4, !dbg !26
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1744028394, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar260 = load i32, i32* %switchVar
  switch i32 %switchVar260, label %switchDefault [
    i32 -1744028394, label %first
    i32 446185965, label %if.then
    i32 -280770073, label %originalBB
    i32 -691868798, label %originalBBpart2
    i32 -467371825, label %if.end
    i32 321877047, label %originalBB150
    i32 -1317695077, label %originalBBpart2164
    i32 1283738081, label %if.then1
    i32 -1716963905, label %if.end2
    i32 -1381872939, label %if.then7
    i32 1343764309, label %if.end8
    i32 -761234732, label %for.cond
    i32 -1946168005, label %for.body
    i32 170394647, label %originalBB166
    i32 1251372236, label %originalBBpart2176
    i32 997838188, label %for.inc
    i32 2111699314, label %for.end
    i32 -1729228921, label %for.cond14
    i32 1752270271, label %for.body17
    i32 -738622156, label %for.cond19
    i32 1517834944, label %originalBB178
    i32 -64533260, label %originalBBpart2180
    i32 628350667, label %for.body22
    i32 439844528, label %for.inc25
    i32 -1737212830, label %originalBB182
    i32 251211522, label %originalBBpart2186
    i32 1309201741, label %for.end27
    i32 -1961363912, label %for.cond29
    i32 -1496928193, label %originalBB188
    i32 819872642, label %originalBBpart2190
    i32 420418337, label %for.body32
    i32 -2138371664, label %for.inc39
    i32 1547746493, label %for.end41
    i32 -24660068, label %originalBB192
    i32 -556279019, label %originalBBpart2194
    i32 1270754205, label %for.cond43
    i32 -243246289, label %originalBB196
    i32 -979123571, label %originalBBpart2198
    i32 1114178905, label %for.body46
    i32 -232329068, label %for.inc52
    i32 -105530444, label %for.end54
    i32 -865125624, label %originalBB200
    i32 365913279, label %originalBBpart2202
    i32 295808223, label %for.cond56
    i32 -204849605, label %originalBB204
    i32 827561294, label %originalBBpart2206
    i32 1751908395, label %for.body59
    i32 1679424812, label %for.inc74
    i32 1271718246, label %for.end76
    i32 1236697444, label %originalBB208
    i32 -716847593, label %originalBBpart2210
    i32 -994366512, label %for.cond78
    i32 47920254, label %for.body81
    i32 -1115426079, label %for.inc86
    i32 1517307040, label %for.end88
    i32 -438990015, label %for.inc89
    i32 1535041112, label %originalBB212
    i32 1746942579, label %originalBBpart2221
    i32 -1619195342, label %for.end91
    i32 -758427667, label %for.cond93
    i32 630936386, label %for.body96
    i32 1635368983, label %if.then101
    i32 -2086267235, label %if.end102
    i32 710550846, label %originalBB223
    i32 1467978570, label %originalBBpart2225
    i32 -379318517, label %for.inc103
    i32 -1677050264, label %for.end105
    i32 -1942128615, label %originalBB227
    i32 1600870126, label %originalBBpart2229
    i32 -450964503, label %if.then108
    i32 402807093, label %for.cond110
    i32 -607151112, label %for.body113
    i32 1101493936, label %originalBB231
    i32 -1917057230, label %originalBBpart2237
    i32 1859000637, label %for.inc119
    i32 803774410, label %originalBB239
    i32 -400715103, label %originalBBpart2250
    i32 -1384494025, label %for.end121
    i32 1440381245, label %for.cond123
    i32 -1896940664, label %for.body126
    i32 1931794877, label %for.inc132
    i32 571888754, label %for.end134
    i32 -542873207, label %originalBB252
    i32 -1121947634, label %originalBBpart2254
    i32 -1730756006, label %for.cond136
    i32 801949514, label %for.body139
    i32 -686297803, label %for.inc144
    i32 1818050504, label %for.end146
    i32 1968122623, label %if.end147
    i32 1652860703, label %originalBB256
    i32 -1625915184, label %originalBBpart2258
    i32 -1070408772, label %return
    i32 331340383, label %originalBBalteredBB
    i32 -134246146, label %originalBB150alteredBB
    i32 981915525, label %originalBB166alteredBB
    i32 -923912733, label %originalBB178alteredBB
    i32 1979292596, label %originalBB182alteredBB
    i32 -503381838, label %originalBB188alteredBB
    i32 -1986516812, label %originalBB192alteredBB
    i32 -1663147662, label %originalBB196alteredBB
    i32 -98854996, label %originalBB200alteredBB
    i32 -216583135, label %originalBB204alteredBB
    i32 -1218431752, label %originalBB208alteredBB
    i32 -293014209, label %originalBB212alteredBB
    i32 -152663100, label %originalBB223alteredBB
    i32 21257529, label %originalBB227alteredBB
    i32 1902119136, label %originalBB231alteredBB
    i32 -200228777, label %originalBB239alteredBB
    i32 -1647748617, label %originalBB252alteredBB
    i32 1640516148, label %originalBB256alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !28
  %1 = select i1 %cmp, i32 446185965, i32 -467371825
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = add i32 %2, -1487685735
  %5 = sub i32 %4, 1
  %6 = sub i32 %5, -1487685735
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 -280770073, i32 331340383
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !29
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 0, 1
  %20 = add i32 %17, %19
  %21 = sub i32 %17, 1
  %22 = mul i32 %17, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %18, 10
  %26 = xor i1 %24, true
  %27 = xor i1 %25, true
  %28 = xor i1 false, true
  %29 = and i1 %26, false
  %30 = and i1 %24, %28
  %31 = and i1 %27, false
  %32 = and i1 %25, %28
  %33 = or i1 %29, %30
  %34 = or i1 %31, %32
  %35 = xor i1 %33, %34
  %36 = or i1 %26, %27
  %37 = xor i1 %36, true
  %38 = or i1 false, %28
  %39 = and i1 %37, %38
  %40 = or i1 %35, %39
  %41 = or i1 %24, %25
  %42 = select i1 %40, i32 -691868798, i32 331340383
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1070408772, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !31, metadata !DIExpression()), !dbg !32
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = add i32 %43, 636963058
  %46 = sub i32 %45, 1
  %47 = sub i32 %46, 636963058
  %48 = sub i32 %43, 1
  %49 = mul i32 %43, %47
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %44, 10
  %53 = and i1 %51, %52
  %54 = xor i1 %51, %52
  %55 = or i1 %53, %54
  %56 = or i1 %51, %52
  %57 = select i1 %55, i32 321877047, i32 -134246146
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBB150:                                    ; preds = %loopEntry
  %58 = load i32, i32* %argc.addr, align 4, !dbg !33
  %59 = sub i32 %58, -63501064
  %60 = sub i32 %59, 1
  %61 = add i32 %60, -63501064
  %sub = sub nsw i32 %58, 1, !dbg !34
  store i32 %61, i32* %n, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32** %data, metadata !35, metadata !DIExpression()), !dbg !36
  %62 = load i32, i32* %n, align 4, !dbg !37
  %conv = sext i32 %62 to i64, !dbg !38
  %mul = mul i64 %conv, 4, !dbg !39
  %call = call i8* @malloc(i64 %mul), !dbg !40
  %63 = bitcast i8* %call to i32*, !dbg !41
  store i32* %63, i32** %data, align 8, !dbg !36
  %64 = load i32*, i32** %data, align 8, !dbg !42
  %tobool = icmp ne i32* %64, null, !dbg !42
  store i1 %tobool, i1* %tobool.reg2mem
  %65 = load i32, i32* @x
  %66 = load i32, i32* @y
  %67 = sub i32 0, 1
  %68 = add i32 %65, %67
  %69 = sub i32 %65, 1
  %70 = mul i32 %65, %68
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %66, 10
  %74 = and i1 %72, %73
  %75 = xor i1 %72, %73
  %76 = or i1 %74, %75
  %77 = or i1 %72, %73
  %78 = select i1 %76, i32 -1317695077, i32 -134246146
  store i32 %78, i32* %switchVar
  br label %loopEnd

originalBBpart2164:                               ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %79 = select i1 %tobool.reload, i32 -1716963905, i32 1283738081
  store i32 %79, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !44
  store i32 -1070408772, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32** %tmp, metadata !45, metadata !DIExpression()), !dbg !46
  %80 = load i32, i32* %n, align 4, !dbg !47
  %conv3 = sext i32 %80 to i64, !dbg !48
  %mul4 = mul i64 %conv3, 4, !dbg !49
  %call5 = call i8* @malloc(i64 %mul4), !dbg !50
  %81 = bitcast i8* %call5 to i32*, !dbg !51
  store i32* %81, i32** %tmp, align 8, !dbg !46
  %82 = load i32*, i32** %tmp, align 8, !dbg !52
  %tobool6 = icmp ne i32* %82, null, !dbg !52
  %83 = select i1 %tobool6, i32 1343764309, i32 -1381872939
  store i32 %83, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %84 = load i32*, i32** %data, align 8, !dbg !54
  %85 = bitcast i32* %84 to i8*, !dbg !54
  call void @free(i8* %85), !dbg !56
  store i32 1, i32* %retval, align 4, !dbg !57
  store i32 -1070408772, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !58, metadata !DIExpression()), !dbg !60
  store i32 0, i32* %i, align 4, !dbg !60
  store i32 -761234732, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %86 = load i32, i32* %i, align 4, !dbg !61
  %87 = load i32, i32* %n, align 4, !dbg !63
  %cmp9 = icmp slt i32 %86, %87, !dbg !64
  %88 = select i1 %cmp9, i32 -1946168005, i32 2111699314
  store i32 %88, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %89 = load i32, i32* @x
  %90 = load i32, i32* @y
  %91 = add i32 %89, -1468540043
  %92 = sub i32 %91, 1
  %93 = sub i32 %92, -1468540043
  %94 = sub i32 %89, 1
  %95 = mul i32 %89, %93
  %96 = urem i32 %95, 2
  %97 = icmp eq i32 %96, 0
  %98 = icmp slt i32 %90, 10
  %99 = xor i1 %97, true
  %100 = xor i1 %98, true
  %101 = xor i1 true, true
  %102 = and i1 %99, true
  %103 = and i1 %97, %101
  %104 = and i1 %100, true
  %105 = and i1 %98, %101
  %106 = or i1 %102, %103
  %107 = or i1 %104, %105
  %108 = xor i1 %106, %107
  %109 = or i1 %99, %100
  %110 = xor i1 %109, true
  %111 = or i1 true, %101
  %112 = and i1 %110, %111
  %113 = or i1 %108, %112
  %114 = or i1 %97, %98
  %115 = select i1 %113, i32 170394647, i32 981915525
  store i32 %115, i32* %switchVar
  br label %loopEnd

originalBB166:                                    ; preds = %loopEntry
  %116 = load i8**, i8*** %argv.addr, align 8, !dbg !65
  %117 = load i32, i32* %i, align 4, !dbg !67
  %118 = sub i32 0, 1
  %119 = sub i32 %117, %118
  %add = add nsw i32 %117, 1, !dbg !68
  %idxprom = sext i32 %119 to i64, !dbg !65
  %arrayidx = getelementptr inbounds i8*, i8** %116, i64 %idxprom, !dbg !65
  %120 = load i8*, i8** %arrayidx, align 8, !dbg !65
  %call11 = call i32 @atoi(i8* %120), !dbg !69
  %121 = load i32*, i32** %data, align 8, !dbg !70
  %122 = load i32, i32* %i, align 4, !dbg !71
  %idxprom12 = sext i32 %122 to i64, !dbg !70
  %arrayidx13 = getelementptr inbounds i32, i32* %121, i64 %idxprom12, !dbg !70
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !72
  %123 = load i32, i32* @x
  %124 = load i32, i32* @y
  %125 = sub i32 %123, -1264874828
  %126 = sub i32 %125, 1
  %127 = add i32 %126, -1264874828
  %128 = sub i32 %123, 1
  %129 = mul i32 %123, %127
  %130 = urem i32 %129, 2
  %131 = icmp eq i32 %130, 0
  %132 = icmp slt i32 %124, 10
  %133 = and i1 %131, %132
  %134 = xor i1 %131, %132
  %135 = or i1 %133, %134
  %136 = or i1 %131, %132
  %137 = select i1 %135, i32 1251372236, i32 981915525
  store i32 %137, i32* %switchVar
  br label %loopEnd

originalBBpart2176:                               ; preds = %loopEntry
  store i32 997838188, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %138 = load i32, i32* %i, align 4, !dbg !73
  %139 = sub i32 0, 1
  %140 = sub i32 %138, %139
  %inc = add nsw i32 %138, 1, !dbg !73
  store i32 %140, i32* %i, align 4, !dbg !73
  store i32 -761234732, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata [256 x i32]* %count, metadata !74, metadata !DIExpression()), !dbg !78
  call void @llvm.dbg.declare(metadata i32* %byte, metadata !79, metadata !DIExpression()), !dbg !81
  store i32 0, i32* %byte, align 4, !dbg !81
  store i32 -1729228921, i32* %switchVar
  br label %loopEnd

for.cond14:                                       ; preds = %loopEntry
  %141 = load i32, i32* %byte, align 4, !dbg !82
  %cmp15 = icmp slt i32 %141, 4, !dbg !84
  %142 = select i1 %cmp15, i32 1752270271, i32 -1619195342
  store i32 %142, i32* %switchVar
  br label %loopEnd

for.body17:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i18, metadata !85, metadata !DIExpression()), !dbg !88
  store i32 0, i32* %i18, align 4, !dbg !88
  store i32 -738622156, i32* %switchVar
  br label %loopEnd

for.cond19:                                       ; preds = %loopEntry
  %143 = load i32, i32* @x
  %144 = load i32, i32* @y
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
  %168 = select i1 %166, i32 1517834944, i32 -923912733
  store i32 %168, i32* %switchVar
  br label %loopEnd

originalBB178:                                    ; preds = %loopEntry
  %169 = load i32, i32* %i18, align 4, !dbg !89
  %cmp20 = icmp slt i32 %169, 256, !dbg !91
  store i1 %cmp20, i1* %cmp20.reg2mem
  %170 = load i32, i32* @x
  %171 = load i32, i32* @y
  %172 = sub i32 0, 1
  %173 = add i32 %170, %172
  %174 = sub i32 %170, 1
  %175 = mul i32 %170, %173
  %176 = urem i32 %175, 2
  %177 = icmp eq i32 %176, 0
  %178 = icmp slt i32 %171, 10
  %179 = xor i1 %177, true
  %180 = xor i1 %178, true
  %181 = xor i1 false, true
  %182 = and i1 %179, false
  %183 = and i1 %177, %181
  %184 = and i1 %180, false
  %185 = and i1 %178, %181
  %186 = or i1 %182, %183
  %187 = or i1 %184, %185
  %188 = xor i1 %186, %187
  %189 = or i1 %179, %180
  %190 = xor i1 %189, true
  %191 = or i1 false, %181
  %192 = and i1 %190, %191
  %193 = or i1 %188, %192
  %194 = or i1 %177, %178
  %195 = select i1 %193, i32 -64533260, i32 -923912733
  store i32 %195, i32* %switchVar
  br label %loopEnd

originalBBpart2180:                               ; preds = %loopEntry
  %cmp20.reload = load volatile i1, i1* %cmp20.reg2mem
  %196 = select i1 %cmp20.reload, i32 628350667, i32 1309201741
  store i32 %196, i32* %switchVar
  br label %loopEnd

for.body22:                                       ; preds = %loopEntry
  %197 = load i32, i32* %i18, align 4, !dbg !92
  %idxprom23 = sext i32 %197 to i64, !dbg !93
  %arrayidx24 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom23, !dbg !93
  store i32 0, i32* %arrayidx24, align 4, !dbg !94
  store i32 439844528, i32* %switchVar
  br label %loopEnd

for.inc25:                                        ; preds = %loopEntry
  %198 = load i32, i32* @x
  %199 = load i32, i32* @y
  %200 = add i32 %198, -1896257609
  %201 = sub i32 %200, 1
  %202 = sub i32 %201, -1896257609
  %203 = sub i32 %198, 1
  %204 = mul i32 %198, %202
  %205 = urem i32 %204, 2
  %206 = icmp eq i32 %205, 0
  %207 = icmp slt i32 %199, 10
  %208 = xor i1 %206, true
  %209 = xor i1 %207, true
  %210 = xor i1 false, true
  %211 = and i1 %208, false
  %212 = and i1 %206, %210
  %213 = and i1 %209, false
  %214 = and i1 %207, %210
  %215 = or i1 %211, %212
  %216 = or i1 %213, %214
  %217 = xor i1 %215, %216
  %218 = or i1 %208, %209
  %219 = xor i1 %218, true
  %220 = or i1 false, %210
  %221 = and i1 %219, %220
  %222 = or i1 %217, %221
  %223 = or i1 %206, %207
  %224 = select i1 %222, i32 -1737212830, i32 1979292596
  store i32 %224, i32* %switchVar
  br label %loopEnd

originalBB182:                                    ; preds = %loopEntry
  %225 = load i32, i32* %i18, align 4, !dbg !95
  %226 = add i32 %225, -1191339548
  %227 = add i32 %226, 1
  %228 = sub i32 %227, -1191339548
  %inc26 = add nsw i32 %225, 1, !dbg !95
  store i32 %228, i32* %i18, align 4, !dbg !95
  %229 = load i32, i32* @x
  %230 = load i32, i32* @y
  %231 = sub i32 %229, 706705197
  %232 = sub i32 %231, 1
  %233 = add i32 %232, 706705197
  %234 = sub i32 %229, 1
  %235 = mul i32 %229, %233
  %236 = urem i32 %235, 2
  %237 = icmp eq i32 %236, 0
  %238 = icmp slt i32 %230, 10
  %239 = xor i1 %237, true
  %240 = xor i1 %238, true
  %241 = xor i1 true, true
  %242 = and i1 %239, true
  %243 = and i1 %237, %241
  %244 = and i1 %240, true
  %245 = and i1 %238, %241
  %246 = or i1 %242, %243
  %247 = or i1 %244, %245
  %248 = xor i1 %246, %247
  %249 = or i1 %239, %240
  %250 = xor i1 %249, true
  %251 = or i1 true, %241
  %252 = and i1 %250, %251
  %253 = or i1 %248, %252
  %254 = or i1 %237, %238
  %255 = select i1 %253, i32 251211522, i32 1979292596
  store i32 %255, i32* %switchVar
  br label %loopEnd

originalBBpart2186:                               ; preds = %loopEntry
  store i32 -738622156, i32* %switchVar
  br label %loopEnd

for.end27:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i28, metadata !96, metadata !DIExpression()), !dbg !98
  store i32 0, i32* %i28, align 4, !dbg !98
  store i32 -1961363912, i32* %switchVar
  br label %loopEnd

for.cond29:                                       ; preds = %loopEntry
  %256 = load i32, i32* @x
  %257 = load i32, i32* @y
  %258 = sub i32 0, 1
  %259 = add i32 %256, %258
  %260 = sub i32 %256, 1
  %261 = mul i32 %256, %259
  %262 = urem i32 %261, 2
  %263 = icmp eq i32 %262, 0
  %264 = icmp slt i32 %257, 10
  %265 = and i1 %263, %264
  %266 = xor i1 %263, %264
  %267 = or i1 %265, %266
  %268 = or i1 %263, %264
  %269 = select i1 %267, i32 -1496928193, i32 -503381838
  store i32 %269, i32* %switchVar
  br label %loopEnd

originalBB188:                                    ; preds = %loopEntry
  %270 = load i32, i32* %i28, align 4, !dbg !99
  %271 = load i32, i32* %n, align 4, !dbg !101
  %cmp30 = icmp slt i32 %270, %271, !dbg !102
  store i1 %cmp30, i1* %cmp30.reg2mem
  %272 = load i32, i32* @x
  %273 = load i32, i32* @y
  %274 = sub i32 0, 1
  %275 = add i32 %272, %274
  %276 = sub i32 %272, 1
  %277 = mul i32 %272, %275
  %278 = urem i32 %277, 2
  %279 = icmp eq i32 %278, 0
  %280 = icmp slt i32 %273, 10
  %281 = and i1 %279, %280
  %282 = xor i1 %279, %280
  %283 = or i1 %281, %282
  %284 = or i1 %279, %280
  %285 = select i1 %283, i32 819872642, i32 -503381838
  store i32 %285, i32* %switchVar
  br label %loopEnd

originalBBpart2190:                               ; preds = %loopEntry
  %cmp30.reload = load volatile i1, i1* %cmp30.reg2mem
  %286 = select i1 %cmp30.reload, i32 420418337, i32 1547746493
  store i32 %286, i32* %switchVar
  br label %loopEnd

for.body32:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %key, metadata !103, metadata !DIExpression()), !dbg !105
  %287 = load i32*, i32** %data, align 8, !dbg !106
  %288 = load i32, i32* %i28, align 4, !dbg !107
  %idxprom33 = sext i32 %288 to i64, !dbg !106
  %arrayidx34 = getelementptr inbounds i32, i32* %287, i64 %idxprom33, !dbg !106
  %289 = load i32, i32* %arrayidx34, align 4, !dbg !106
  store i32 %289, i32* %key, align 4, !dbg !105
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !108, metadata !DIExpression()), !dbg !109
  %290 = load i32, i32* %key, align 4, !dbg !110
  %291 = load i32, i32* %byte, align 4, !dbg !111
  %mul35 = mul nsw i32 %291, 8, !dbg !112
  %shr = lshr i32 %290, %mul35, !dbg !113
  %292 = xor i32 %shr, -1
  %293 = xor i32 255, -1
  %294 = xor i32 1056874164, -1
  %295 = or i32 %292, %293
  %296 = or i32 1056874164, %294
  %297 = xor i32 %295, -1
  %298 = and i32 %297, %296
  %and = and i32 %shr, 255, !dbg !114
  store i32 %298, i32* %digit, align 4, !dbg !109
  %299 = load i32, i32* %digit, align 4, !dbg !115
  %idxprom36 = zext i32 %299 to i64, !dbg !116
  %arrayidx37 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom36, !dbg !116
  %300 = load i32, i32* %arrayidx37, align 4, !dbg !117
  %301 = sub i32 0, %300
  %302 = sub i32 0, 1
  %303 = add i32 %301, %302
  %304 = sub i32 0, %303
  %inc38 = add nsw i32 %300, 1, !dbg !117
  store i32 %304, i32* %arrayidx37, align 4, !dbg !117
  store i32 -2138371664, i32* %switchVar
  br label %loopEnd

for.inc39:                                        ; preds = %loopEntry
  %305 = load i32, i32* %i28, align 4, !dbg !118
  %306 = sub i32 0, %305
  %307 = sub i32 0, 1
  %308 = add i32 %306, %307
  %309 = sub i32 0, %308
  %inc40 = add nsw i32 %305, 1, !dbg !118
  store i32 %309, i32* %i28, align 4, !dbg !118
  store i32 -1961363912, i32* %switchVar
  br label %loopEnd

for.end41:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !119, metadata !DIExpression()), !dbg !120
  %310 = load i32, i32* @x
  %311 = load i32, i32* @y
  %312 = add i32 %310, 748349113
  %313 = sub i32 %312, 1
  %314 = sub i32 %313, 748349113
  %315 = sub i32 %310, 1
  %316 = mul i32 %310, %314
  %317 = urem i32 %316, 2
  %318 = icmp eq i32 %317, 0
  %319 = icmp slt i32 %311, 10
  %320 = xor i1 %318, true
  %321 = xor i1 %319, true
  %322 = xor i1 true, true
  %323 = and i1 %320, true
  %324 = and i1 %318, %322
  %325 = and i1 %321, true
  %326 = and i1 %319, %322
  %327 = or i1 %323, %324
  %328 = or i1 %325, %326
  %329 = xor i1 %327, %328
  %330 = or i1 %320, %321
  %331 = xor i1 %330, true
  %332 = or i1 true, %322
  %333 = and i1 %331, %332
  %334 = or i1 %329, %333
  %335 = or i1 %318, %319
  %336 = select i1 %334, i32 -24660068, i32 -1986516812
  store i32 %336, i32* %switchVar
  br label %loopEnd

originalBB192:                                    ; preds = %loopEntry
  store i32 0, i32* %sum, align 4, !dbg !120
  call void @llvm.dbg.declare(metadata i32* %i42, metadata !121, metadata !DIExpression()), !dbg !123
  store i32 0, i32* %i42, align 4, !dbg !123
  %337 = load i32, i32* @x
  %338 = load i32, i32* @y
  %339 = sub i32 %337, 1147967505
  %340 = sub i32 %339, 1
  %341 = add i32 %340, 1147967505
  %342 = sub i32 %337, 1
  %343 = mul i32 %337, %341
  %344 = urem i32 %343, 2
  %345 = icmp eq i32 %344, 0
  %346 = icmp slt i32 %338, 10
  %347 = xor i1 %345, true
  %348 = xor i1 %346, true
  %349 = xor i1 true, true
  %350 = and i1 %347, true
  %351 = and i1 %345, %349
  %352 = and i1 %348, true
  %353 = and i1 %346, %349
  %354 = or i1 %350, %351
  %355 = or i1 %352, %353
  %356 = xor i1 %354, %355
  %357 = or i1 %347, %348
  %358 = xor i1 %357, true
  %359 = or i1 true, %349
  %360 = and i1 %358, %359
  %361 = or i1 %356, %360
  %362 = or i1 %345, %346
  %363 = select i1 %361, i32 -556279019, i32 -1986516812
  store i32 %363, i32* %switchVar
  br label %loopEnd

originalBBpart2194:                               ; preds = %loopEntry
  store i32 1270754205, i32* %switchVar
  br label %loopEnd

for.cond43:                                       ; preds = %loopEntry
  %364 = load i32, i32* @x
  %365 = load i32, i32* @y
  %366 = sub i32 0, 1
  %367 = add i32 %364, %366
  %368 = sub i32 %364, 1
  %369 = mul i32 %364, %367
  %370 = urem i32 %369, 2
  %371 = icmp eq i32 %370, 0
  %372 = icmp slt i32 %365, 10
  %373 = xor i1 %371, true
  %374 = xor i1 %372, true
  %375 = xor i1 false, true
  %376 = and i1 %373, false
  %377 = and i1 %371, %375
  %378 = and i1 %374, false
  %379 = and i1 %372, %375
  %380 = or i1 %376, %377
  %381 = or i1 %378, %379
  %382 = xor i1 %380, %381
  %383 = or i1 %373, %374
  %384 = xor i1 %383, true
  %385 = or i1 false, %375
  %386 = and i1 %384, %385
  %387 = or i1 %382, %386
  %388 = or i1 %371, %372
  %389 = select i1 %387, i32 -243246289, i32 -1663147662
  store i32 %389, i32* %switchVar
  br label %loopEnd

originalBB196:                                    ; preds = %loopEntry
  %390 = load i32, i32* %i42, align 4, !dbg !124
  %cmp44 = icmp slt i32 %390, 256, !dbg !126
  store i1 %cmp44, i1* %cmp44.reg2mem
  %391 = load i32, i32* @x
  %392 = load i32, i32* @y
  %393 = sub i32 %391, 2095853242
  %394 = sub i32 %393, 1
  %395 = add i32 %394, 2095853242
  %396 = sub i32 %391, 1
  %397 = mul i32 %391, %395
  %398 = urem i32 %397, 2
  %399 = icmp eq i32 %398, 0
  %400 = icmp slt i32 %392, 10
  %401 = xor i1 %399, true
  %402 = xor i1 %400, true
  %403 = xor i1 false, true
  %404 = and i1 %401, false
  %405 = and i1 %399, %403
  %406 = and i1 %402, false
  %407 = and i1 %400, %403
  %408 = or i1 %404, %405
  %409 = or i1 %406, %407
  %410 = xor i1 %408, %409
  %411 = or i1 %401, %402
  %412 = xor i1 %411, true
  %413 = or i1 false, %403
  %414 = and i1 %412, %413
  %415 = or i1 %410, %414
  %416 = or i1 %399, %400
  %417 = select i1 %415, i32 -979123571, i32 -1663147662
  store i32 %417, i32* %switchVar
  br label %loopEnd

originalBBpart2198:                               ; preds = %loopEntry
  %cmp44.reload = load volatile i1, i1* %cmp44.reg2mem
  %418 = select i1 %cmp44.reload, i32 1114178905, i32 -105530444
  store i32 %418, i32* %switchVar
  br label %loopEnd

for.body46:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %c, metadata !127, metadata !DIExpression()), !dbg !129
  %419 = load i32, i32* %i42, align 4, !dbg !130
  %idxprom47 = sext i32 %419 to i64, !dbg !131
  %arrayidx48 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom47, !dbg !131
  %420 = load i32, i32* %arrayidx48, align 4, !dbg !131
  store i32 %420, i32* %c, align 4, !dbg !129
  %421 = load i32, i32* %sum, align 4, !dbg !132
  %422 = load i32, i32* %i42, align 4, !dbg !133
  %idxprom49 = sext i32 %422 to i64, !dbg !134
  %arrayidx50 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom49, !dbg !134
  store i32 %421, i32* %arrayidx50, align 4, !dbg !135
  %423 = load i32, i32* %c, align 4, !dbg !136
  %424 = load i32, i32* %sum, align 4, !dbg !137
  %425 = add i32 %424, -901773311
  %426 = add i32 %425, %423
  %427 = sub i32 %426, -901773311
  %add51 = add nsw i32 %424, %423, !dbg !137
  store i32 %427, i32* %sum, align 4, !dbg !137
  store i32 -232329068, i32* %switchVar
  br label %loopEnd

for.inc52:                                        ; preds = %loopEntry
  %428 = load i32, i32* %i42, align 4, !dbg !138
  %429 = sub i32 0, 1
  %430 = sub i32 %428, %429
  %inc53 = add nsw i32 %428, 1, !dbg !138
  store i32 %430, i32* %i42, align 4, !dbg !138
  store i32 1270754205, i32* %switchVar
  br label %loopEnd

for.end54:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i55, metadata !139, metadata !DIExpression()), !dbg !141
  %431 = load i32, i32* @x
  %432 = load i32, i32* @y
  %433 = sub i32 %431, -951498900
  %434 = sub i32 %433, 1
  %435 = add i32 %434, -951498900
  %436 = sub i32 %431, 1
  %437 = mul i32 %431, %435
  %438 = urem i32 %437, 2
  %439 = icmp eq i32 %438, 0
  %440 = icmp slt i32 %432, 10
  %441 = xor i1 %439, true
  %442 = xor i1 %440, true
  %443 = xor i1 false, true
  %444 = and i1 %441, false
  %445 = and i1 %439, %443
  %446 = and i1 %442, false
  %447 = and i1 %440, %443
  %448 = or i1 %444, %445
  %449 = or i1 %446, %447
  %450 = xor i1 %448, %449
  %451 = or i1 %441, %442
  %452 = xor i1 %451, true
  %453 = or i1 false, %443
  %454 = and i1 %452, %453
  %455 = or i1 %450, %454
  %456 = or i1 %439, %440
  %457 = select i1 %455, i32 -865125624, i32 -98854996
  store i32 %457, i32* %switchVar
  br label %loopEnd

originalBB200:                                    ; preds = %loopEntry
  store i32 0, i32* %i55, align 4, !dbg !141
  %458 = load i32, i32* @x
  %459 = load i32, i32* @y
  %460 = sub i32 0, 1
  %461 = add i32 %458, %460
  %462 = sub i32 %458, 1
  %463 = mul i32 %458, %461
  %464 = urem i32 %463, 2
  %465 = icmp eq i32 %464, 0
  %466 = icmp slt i32 %459, 10
  %467 = and i1 %465, %466
  %468 = xor i1 %465, %466
  %469 = or i1 %467, %468
  %470 = or i1 %465, %466
  %471 = select i1 %469, i32 365913279, i32 -98854996
  store i32 %471, i32* %switchVar
  br label %loopEnd

originalBBpart2202:                               ; preds = %loopEntry
  store i32 295808223, i32* %switchVar
  br label %loopEnd

for.cond56:                                       ; preds = %loopEntry
  %472 = load i32, i32* @x
  %473 = load i32, i32* @y
  %474 = sub i32 %472, 2096040540
  %475 = sub i32 %474, 1
  %476 = add i32 %475, 2096040540
  %477 = sub i32 %472, 1
  %478 = mul i32 %472, %476
  %479 = urem i32 %478, 2
  %480 = icmp eq i32 %479, 0
  %481 = icmp slt i32 %473, 10
  %482 = and i1 %480, %481
  %483 = xor i1 %480, %481
  %484 = or i1 %482, %483
  %485 = or i1 %480, %481
  %486 = select i1 %484, i32 -204849605, i32 -216583135
  store i32 %486, i32* %switchVar
  br label %loopEnd

originalBB204:                                    ; preds = %loopEntry
  %487 = load i32, i32* %i55, align 4, !dbg !142
  %488 = load i32, i32* %n, align 4, !dbg !144
  %cmp57 = icmp slt i32 %487, %488, !dbg !145
  store i1 %cmp57, i1* %cmp57.reg2mem
  %489 = load i32, i32* @x
  %490 = load i32, i32* @y
  %491 = sub i32 %489, -1387001299
  %492 = sub i32 %491, 1
  %493 = add i32 %492, -1387001299
  %494 = sub i32 %489, 1
  %495 = mul i32 %489, %493
  %496 = urem i32 %495, 2
  %497 = icmp eq i32 %496, 0
  %498 = icmp slt i32 %490, 10
  %499 = xor i1 %497, true
  %500 = xor i1 %498, true
  %501 = xor i1 false, true
  %502 = and i1 %499, false
  %503 = and i1 %497, %501
  %504 = and i1 %500, false
  %505 = and i1 %498, %501
  %506 = or i1 %502, %503
  %507 = or i1 %504, %505
  %508 = xor i1 %506, %507
  %509 = or i1 %499, %500
  %510 = xor i1 %509, true
  %511 = or i1 false, %501
  %512 = and i1 %510, %511
  %513 = or i1 %508, %512
  %514 = or i1 %497, %498
  %515 = select i1 %513, i32 827561294, i32 -216583135
  store i32 %515, i32* %switchVar
  br label %loopEnd

originalBBpart2206:                               ; preds = %loopEntry
  %cmp57.reload = load volatile i1, i1* %cmp57.reg2mem
  %516 = select i1 %cmp57.reload, i32 1751908395, i32 1271718246
  store i32 %516, i32* %switchVar
  br label %loopEnd

for.body59:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %key60, metadata !146, metadata !DIExpression()), !dbg !148
  %517 = load i32*, i32** %data, align 8, !dbg !149
  %518 = load i32, i32* %i55, align 4, !dbg !150
  %idxprom61 = sext i32 %518 to i64, !dbg !149
  %arrayidx62 = getelementptr inbounds i32, i32* %517, i64 %idxprom61, !dbg !149
  %519 = load i32, i32* %arrayidx62, align 4, !dbg !149
  store i32 %519, i32* %key60, align 4, !dbg !148
  call void @llvm.dbg.declare(metadata i32* %digit63, metadata !151, metadata !DIExpression()), !dbg !152
  %520 = load i32, i32* %key60, align 4, !dbg !153
  %521 = load i32, i32* %byte, align 4, !dbg !154
  %mul64 = mul nsw i32 %521, 8, !dbg !155
  %shr65 = lshr i32 %520, %mul64, !dbg !156
  %522 = xor i32 %shr65, -1
  %523 = xor i32 255, -1
  %524 = xor i32 -436817480, -1
  %525 = or i32 %522, %523
  %526 = or i32 -436817480, %524
  %527 = xor i32 %525, -1
  %528 = and i32 %527, %526
  %and66 = and i32 %shr65, 255, !dbg !157
  store i32 %528, i32* %digit63, align 4, !dbg !152
  %529 = load i32*, i32** %data, align 8, !dbg !158
  %530 = load i32, i32* %i55, align 4, !dbg !159
  %idxprom67 = sext i32 %530 to i64, !dbg !158
  %arrayidx68 = getelementptr inbounds i32, i32* %529, i64 %idxprom67, !dbg !158
  %531 = load i32, i32* %arrayidx68, align 4, !dbg !158
  %532 = load i32*, i32** %tmp, align 8, !dbg !160
  %533 = load i32, i32* %digit63, align 4, !dbg !161
  %idxprom69 = zext i32 %533 to i64, !dbg !162
  %arrayidx70 = getelementptr inbounds [256 x i32], [256 x i32]* %count, i64 0, i64 %idxprom69, !dbg !162
  %534 = load i32, i32* %arrayidx70, align 4, !dbg !163
  %535 = sub i32 0, 1
  %536 = sub i32 %534, %535
  %inc71 = add nsw i32 %534, 1, !dbg !163
  store i32 %536, i32* %arrayidx70, align 4, !dbg !163
  %idxprom72 = sext i32 %534 to i64, !dbg !160
  %arrayidx73 = getelementptr inbounds i32, i32* %532, i64 %idxprom72, !dbg !160
  store i32 %531, i32* %arrayidx73, align 4, !dbg !164
  store i32 1679424812, i32* %switchVar
  br label %loopEnd

for.inc74:                                        ; preds = %loopEntry
  %537 = load i32, i32* %i55, align 4, !dbg !165
  %538 = sub i32 %537, -878285380
  %539 = add i32 %538, 1
  %540 = add i32 %539, -878285380
  %inc75 = add nsw i32 %537, 1, !dbg !165
  store i32 %540, i32* %i55, align 4, !dbg !165
  store i32 295808223, i32* %switchVar
  br label %loopEnd

for.end76:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i77, metadata !166, metadata !DIExpression()), !dbg !168
  %541 = load i32, i32* @x
  %542 = load i32, i32* @y
  %543 = sub i32 %541, -448254921
  %544 = sub i32 %543, 1
  %545 = add i32 %544, -448254921
  %546 = sub i32 %541, 1
  %547 = mul i32 %541, %545
  %548 = urem i32 %547, 2
  %549 = icmp eq i32 %548, 0
  %550 = icmp slt i32 %542, 10
  %551 = xor i1 %549, true
  %552 = xor i1 %550, true
  %553 = xor i1 true, true
  %554 = and i1 %551, true
  %555 = and i1 %549, %553
  %556 = and i1 %552, true
  %557 = and i1 %550, %553
  %558 = or i1 %554, %555
  %559 = or i1 %556, %557
  %560 = xor i1 %558, %559
  %561 = or i1 %551, %552
  %562 = xor i1 %561, true
  %563 = or i1 true, %553
  %564 = and i1 %562, %563
  %565 = or i1 %560, %564
  %566 = or i1 %549, %550
  %567 = select i1 %565, i32 1236697444, i32 -1218431752
  store i32 %567, i32* %switchVar
  br label %loopEnd

originalBB208:                                    ; preds = %loopEntry
  store i32 0, i32* %i77, align 4, !dbg !168
  %568 = load i32, i32* @x
  %569 = load i32, i32* @y
  %570 = sub i32 %568, 572707567
  %571 = sub i32 %570, 1
  %572 = add i32 %571, 572707567
  %573 = sub i32 %568, 1
  %574 = mul i32 %568, %572
  %575 = urem i32 %574, 2
  %576 = icmp eq i32 %575, 0
  %577 = icmp slt i32 %569, 10
  %578 = xor i1 %576, true
  %579 = xor i1 %577, true
  %580 = xor i1 false, true
  %581 = and i1 %578, false
  %582 = and i1 %576, %580
  %583 = and i1 %579, false
  %584 = and i1 %577, %580
  %585 = or i1 %581, %582
  %586 = or i1 %583, %584
  %587 = xor i1 %585, %586
  %588 = or i1 %578, %579
  %589 = xor i1 %588, true
  %590 = or i1 false, %580
  %591 = and i1 %589, %590
  %592 = or i1 %587, %591
  %593 = or i1 %576, %577
  %594 = select i1 %592, i32 -716847593, i32 -1218431752
  store i32 %594, i32* %switchVar
  br label %loopEnd

originalBBpart2210:                               ; preds = %loopEntry
  store i32 -994366512, i32* %switchVar
  br label %loopEnd

for.cond78:                                       ; preds = %loopEntry
  %595 = load i32, i32* %i77, align 4, !dbg !169
  %596 = load i32, i32* %n, align 4, !dbg !171
  %cmp79 = icmp slt i32 %595, %596, !dbg !172
  %597 = select i1 %cmp79, i32 47920254, i32 1517307040
  store i32 %597, i32* %switchVar
  br label %loopEnd

for.body81:                                       ; preds = %loopEntry
  %598 = load i32*, i32** %tmp, align 8, !dbg !173
  %599 = load i32, i32* %i77, align 4, !dbg !175
  %idxprom82 = sext i32 %599 to i64, !dbg !173
  %arrayidx83 = getelementptr inbounds i32, i32* %598, i64 %idxprom82, !dbg !173
  %600 = load i32, i32* %arrayidx83, align 4, !dbg !173
  %601 = load i32*, i32** %data, align 8, !dbg !176
  %602 = load i32, i32* %i77, align 4, !dbg !177
  %idxprom84 = sext i32 %602 to i64, !dbg !176
  %arrayidx85 = getelementptr inbounds i32, i32* %601, i64 %idxprom84, !dbg !176
  store i32 %600, i32* %arrayidx85, align 4, !dbg !178
  store i32 -1115426079, i32* %switchVar
  br label %loopEnd

for.inc86:                                        ; preds = %loopEntry
  %603 = load i32, i32* %i77, align 4, !dbg !179
  %604 = add i32 %603, 1702650792
  %605 = add i32 %604, 1
  %606 = sub i32 %605, 1702650792
  %inc87 = add nsw i32 %603, 1, !dbg !179
  store i32 %606, i32* %i77, align 4, !dbg !179
  store i32 -994366512, i32* %switchVar
  br label %loopEnd

for.end88:                                        ; preds = %loopEntry
  store i32 -438990015, i32* %switchVar
  br label %loopEnd

for.inc89:                                        ; preds = %loopEntry
  %607 = load i32, i32* @x
  %608 = load i32, i32* @y
  %609 = sub i32 %607, 1853249777
  %610 = sub i32 %609, 1
  %611 = add i32 %610, 1853249777
  %612 = sub i32 %607, 1
  %613 = mul i32 %607, %611
  %614 = urem i32 %613, 2
  %615 = icmp eq i32 %614, 0
  %616 = icmp slt i32 %608, 10
  %617 = and i1 %615, %616
  %618 = xor i1 %615, %616
  %619 = or i1 %617, %618
  %620 = or i1 %615, %616
  %621 = select i1 %619, i32 1535041112, i32 -293014209
  store i32 %621, i32* %switchVar
  br label %loopEnd

originalBB212:                                    ; preds = %loopEntry
  %622 = load i32, i32* %byte, align 4, !dbg !180
  %623 = sub i32 %622, 1521312088
  %624 = add i32 %623, 1
  %625 = add i32 %624, 1521312088
  %inc90 = add nsw i32 %622, 1, !dbg !180
  store i32 %625, i32* %byte, align 4, !dbg !180
  %626 = load i32, i32* @x
  %627 = load i32, i32* @y
  %628 = sub i32 0, 1
  %629 = add i32 %626, %628
  %630 = sub i32 %626, 1
  %631 = mul i32 %626, %629
  %632 = urem i32 %631, 2
  %633 = icmp eq i32 %632, 0
  %634 = icmp slt i32 %627, 10
  %635 = and i1 %633, %634
  %636 = xor i1 %633, %634
  %637 = or i1 %635, %636
  %638 = or i1 %633, %634
  %639 = select i1 %637, i32 1746942579, i32 -293014209
  store i32 %639, i32* %switchVar
  br label %loopEnd

originalBBpart2221:                               ; preds = %loopEntry
  store i32 -1729228921, i32* %switchVar
  br label %loopEnd

for.end91:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %first_neg, metadata !181, metadata !DIExpression()), !dbg !182
  store i32 -1, i32* %first_neg, align 4, !dbg !182
  call void @llvm.dbg.declare(metadata i32* %i92, metadata !183, metadata !DIExpression()), !dbg !185
  store i32 0, i32* %i92, align 4, !dbg !185
  store i32 -758427667, i32* %switchVar
  br label %loopEnd

for.cond93:                                       ; preds = %loopEntry
  %640 = load i32, i32* %i92, align 4, !dbg !186
  %641 = load i32, i32* %n, align 4, !dbg !188
  %cmp94 = icmp slt i32 %640, %641, !dbg !189
  %642 = select i1 %cmp94, i32 630936386, i32 -1677050264
  store i32 %642, i32* %switchVar
  br label %loopEnd

for.body96:                                       ; preds = %loopEntry
  %643 = load i32*, i32** %data, align 8, !dbg !190
  %644 = load i32, i32* %i92, align 4, !dbg !193
  %idxprom97 = sext i32 %644 to i64, !dbg !190
  %arrayidx98 = getelementptr inbounds i32, i32* %643, i64 %idxprom97, !dbg !190
  %645 = load i32, i32* %arrayidx98, align 4, !dbg !190
  %cmp99 = icmp slt i32 %645, 0, !dbg !194
  %646 = select i1 %cmp99, i32 1635368983, i32 -2086267235
  store i32 %646, i32* %switchVar
  br label %loopEnd

if.then101:                                       ; preds = %loopEntry
  %647 = load i32, i32* %i92, align 4, !dbg !195
  store i32 %647, i32* %first_neg, align 4, !dbg !197
  store i32 -1677050264, i32* %switchVar
  br label %loopEnd

if.end102:                                        ; preds = %loopEntry
  %648 = load i32, i32* @x
  %649 = load i32, i32* @y
  %650 = add i32 %648, -1325627891
  %651 = sub i32 %650, 1
  %652 = sub i32 %651, -1325627891
  %653 = sub i32 %648, 1
  %654 = mul i32 %648, %652
  %655 = urem i32 %654, 2
  %656 = icmp eq i32 %655, 0
  %657 = icmp slt i32 %649, 10
  %658 = xor i1 %656, true
  %659 = xor i1 %657, true
  %660 = xor i1 true, true
  %661 = and i1 %658, true
  %662 = and i1 %656, %660
  %663 = and i1 %659, true
  %664 = and i1 %657, %660
  %665 = or i1 %661, %662
  %666 = or i1 %663, %664
  %667 = xor i1 %665, %666
  %668 = or i1 %658, %659
  %669 = xor i1 %668, true
  %670 = or i1 true, %660
  %671 = and i1 %669, %670
  %672 = or i1 %667, %671
  %673 = or i1 %656, %657
  %674 = select i1 %672, i32 710550846, i32 -152663100
  store i32 %674, i32* %switchVar
  br label %loopEnd

originalBB223:                                    ; preds = %loopEntry
  %675 = load i32, i32* @x
  %676 = load i32, i32* @y
  %677 = add i32 %675, 1174559297
  %678 = sub i32 %677, 1
  %679 = sub i32 %678, 1174559297
  %680 = sub i32 %675, 1
  %681 = mul i32 %675, %679
  %682 = urem i32 %681, 2
  %683 = icmp eq i32 %682, 0
  %684 = icmp slt i32 %676, 10
  %685 = and i1 %683, %684
  %686 = xor i1 %683, %684
  %687 = or i1 %685, %686
  %688 = or i1 %683, %684
  %689 = select i1 %687, i32 1467978570, i32 -152663100
  store i32 %689, i32* %switchVar
  br label %loopEnd

originalBBpart2225:                               ; preds = %loopEntry
  store i32 -379318517, i32* %switchVar
  br label %loopEnd

for.inc103:                                       ; preds = %loopEntry
  %690 = load i32, i32* %i92, align 4, !dbg !198
  %691 = sub i32 0, 1
  %692 = sub i32 %690, %691
  %inc104 = add nsw i32 %690, 1, !dbg !198
  store i32 %692, i32* %i92, align 4, !dbg !198
  store i32 -758427667, i32* %switchVar
  br label %loopEnd

for.end105:                                       ; preds = %loopEntry
  %693 = load i32, i32* @x
  %694 = load i32, i32* @y
  %695 = add i32 %693, 1339606283
  %696 = sub i32 %695, 1
  %697 = sub i32 %696, 1339606283
  %698 = sub i32 %693, 1
  %699 = mul i32 %693, %697
  %700 = urem i32 %699, 2
  %701 = icmp eq i32 %700, 0
  %702 = icmp slt i32 %694, 10
  %703 = and i1 %701, %702
  %704 = xor i1 %701, %702
  %705 = or i1 %703, %704
  %706 = or i1 %701, %702
  %707 = select i1 %705, i32 -1942128615, i32 21257529
  store i32 %707, i32* %switchVar
  br label %loopEnd

originalBB227:                                    ; preds = %loopEntry
  %708 = load i32, i32* %first_neg, align 4, !dbg !199
  %cmp106 = icmp sgt i32 %708, 0, !dbg !201
  store i1 %cmp106, i1* %cmp106.reg2mem
  %709 = load i32, i32* @x
  %710 = load i32, i32* @y
  %711 = sub i32 %709, -575070685
  %712 = sub i32 %711, 1
  %713 = add i32 %712, -575070685
  %714 = sub i32 %709, 1
  %715 = mul i32 %709, %713
  %716 = urem i32 %715, 2
  %717 = icmp eq i32 %716, 0
  %718 = icmp slt i32 %710, 10
  %719 = and i1 %717, %718
  %720 = xor i1 %717, %718
  %721 = or i1 %719, %720
  %722 = or i1 %717, %718
  %723 = select i1 %721, i32 1600870126, i32 21257529
  store i32 %723, i32* %switchVar
  br label %loopEnd

originalBBpart2229:                               ; preds = %loopEntry
  %cmp106.reload = load volatile i1, i1* %cmp106.reg2mem
  %724 = select i1 %cmp106.reload, i32 -450964503, i32 1968122623
  store i32 %724, i32* %switchVar
  br label %loopEnd

if.then108:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %idx, metadata !202, metadata !DIExpression()), !dbg !204
  store i32 0, i32* %idx, align 4, !dbg !204
  call void @llvm.dbg.declare(metadata i32* %i109, metadata !205, metadata !DIExpression()), !dbg !207
  %725 = load i32, i32* %first_neg, align 4, !dbg !208
  store i32 %725, i32* %i109, align 4, !dbg !207
  store i32 402807093, i32* %switchVar
  br label %loopEnd

for.cond110:                                      ; preds = %loopEntry
  %726 = load i32, i32* %i109, align 4, !dbg !209
  %727 = load i32, i32* %n, align 4, !dbg !211
  %cmp111 = icmp slt i32 %726, %727, !dbg !212
  %728 = select i1 %cmp111, i32 -607151112, i32 -1384494025
  store i32 %728, i32* %switchVar
  br label %loopEnd

for.body113:                                      ; preds = %loopEntry
  %729 = load i32, i32* @x
  %730 = load i32, i32* @y
  %731 = sub i32 0, 1
  %732 = add i32 %729, %731
  %733 = sub i32 %729, 1
  %734 = mul i32 %729, %732
  %735 = urem i32 %734, 2
  %736 = icmp eq i32 %735, 0
  %737 = icmp slt i32 %730, 10
  %738 = xor i1 %736, true
  %739 = xor i1 %737, true
  %740 = xor i1 false, true
  %741 = and i1 %738, false
  %742 = and i1 %736, %740
  %743 = and i1 %739, false
  %744 = and i1 %737, %740
  %745 = or i1 %741, %742
  %746 = or i1 %743, %744
  %747 = xor i1 %745, %746
  %748 = or i1 %738, %739
  %749 = xor i1 %748, true
  %750 = or i1 false, %740
  %751 = and i1 %749, %750
  %752 = or i1 %747, %751
  %753 = or i1 %736, %737
  %754 = select i1 %752, i32 1101493936, i32 1902119136
  store i32 %754, i32* %switchVar
  br label %loopEnd

originalBB231:                                    ; preds = %loopEntry
  %755 = load i32*, i32** %data, align 8, !dbg !213
  %756 = load i32, i32* %i109, align 4, !dbg !214
  %idxprom114 = sext i32 %756 to i64, !dbg !213
  %arrayidx115 = getelementptr inbounds i32, i32* %755, i64 %idxprom114, !dbg !213
  %757 = load i32, i32* %arrayidx115, align 4, !dbg !213
  %758 = load i32*, i32** %tmp, align 8, !dbg !215
  %759 = load i32, i32* %idx, align 4, !dbg !216
  %760 = add i32 %759, -1135322839
  %761 = add i32 %760, 1
  %762 = sub i32 %761, -1135322839
  %inc116 = add nsw i32 %759, 1, !dbg !216
  store i32 %762, i32* %idx, align 4, !dbg !216
  %idxprom117 = sext i32 %759 to i64, !dbg !215
  %arrayidx118 = getelementptr inbounds i32, i32* %758, i64 %idxprom117, !dbg !215
  store i32 %757, i32* %arrayidx118, align 4, !dbg !217
  %763 = load i32, i32* @x
  %764 = load i32, i32* @y
  %765 = sub i32 0, 1
  %766 = add i32 %763, %765
  %767 = sub i32 %763, 1
  %768 = mul i32 %763, %766
  %769 = urem i32 %768, 2
  %770 = icmp eq i32 %769, 0
  %771 = icmp slt i32 %764, 10
  %772 = xor i1 %770, true
  %773 = xor i1 %771, true
  %774 = xor i1 true, true
  %775 = and i1 %772, true
  %776 = and i1 %770, %774
  %777 = and i1 %773, true
  %778 = and i1 %771, %774
  %779 = or i1 %775, %776
  %780 = or i1 %777, %778
  %781 = xor i1 %779, %780
  %782 = or i1 %772, %773
  %783 = xor i1 %782, true
  %784 = or i1 true, %774
  %785 = and i1 %783, %784
  %786 = or i1 %781, %785
  %787 = or i1 %770, %771
  %788 = select i1 %786, i32 -1917057230, i32 1902119136
  store i32 %788, i32* %switchVar
  br label %loopEnd

originalBBpart2237:                               ; preds = %loopEntry
  store i32 1859000637, i32* %switchVar
  br label %loopEnd

for.inc119:                                       ; preds = %loopEntry
  %789 = load i32, i32* @x
  %790 = load i32, i32* @y
  %791 = sub i32 0, 1
  %792 = add i32 %789, %791
  %793 = sub i32 %789, 1
  %794 = mul i32 %789, %792
  %795 = urem i32 %794, 2
  %796 = icmp eq i32 %795, 0
  %797 = icmp slt i32 %790, 10
  %798 = and i1 %796, %797
  %799 = xor i1 %796, %797
  %800 = or i1 %798, %799
  %801 = or i1 %796, %797
  %802 = select i1 %800, i32 803774410, i32 -200228777
  store i32 %802, i32* %switchVar
  br label %loopEnd

originalBB239:                                    ; preds = %loopEntry
  %803 = load i32, i32* %i109, align 4, !dbg !218
  %804 = sub i32 0, 1
  %805 = sub i32 %803, %804
  %inc120 = add nsw i32 %803, 1, !dbg !218
  store i32 %805, i32* %i109, align 4, !dbg !218
  %806 = load i32, i32* @x
  %807 = load i32, i32* @y
  %808 = add i32 %806, -566554864
  %809 = sub i32 %808, 1
  %810 = sub i32 %809, -566554864
  %811 = sub i32 %806, 1
  %812 = mul i32 %806, %810
  %813 = urem i32 %812, 2
  %814 = icmp eq i32 %813, 0
  %815 = icmp slt i32 %807, 10
  %816 = xor i1 %814, true
  %817 = xor i1 %815, true
  %818 = xor i1 true, true
  %819 = and i1 %816, true
  %820 = and i1 %814, %818
  %821 = and i1 %817, true
  %822 = and i1 %815, %818
  %823 = or i1 %819, %820
  %824 = or i1 %821, %822
  %825 = xor i1 %823, %824
  %826 = or i1 %816, %817
  %827 = xor i1 %826, true
  %828 = or i1 true, %818
  %829 = and i1 %827, %828
  %830 = or i1 %825, %829
  %831 = or i1 %814, %815
  %832 = select i1 %830, i32 -400715103, i32 -200228777
  store i32 %832, i32* %switchVar
  br label %loopEnd

originalBBpart2250:                               ; preds = %loopEntry
  store i32 402807093, i32* %switchVar
  br label %loopEnd

for.end121:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i122, metadata !219, metadata !DIExpression()), !dbg !221
  store i32 0, i32* %i122, align 4, !dbg !221
  store i32 1440381245, i32* %switchVar
  br label %loopEnd

for.cond123:                                      ; preds = %loopEntry
  %833 = load i32, i32* %i122, align 4, !dbg !222
  %834 = load i32, i32* %first_neg, align 4, !dbg !224
  %cmp124 = icmp slt i32 %833, %834, !dbg !225
  %835 = select i1 %cmp124, i32 -1896940664, i32 571888754
  store i32 %835, i32* %switchVar
  br label %loopEnd

for.body126:                                      ; preds = %loopEntry
  %836 = load i32*, i32** %data, align 8, !dbg !226
  %837 = load i32, i32* %i122, align 4, !dbg !227
  %idxprom127 = sext i32 %837 to i64, !dbg !226
  %arrayidx128 = getelementptr inbounds i32, i32* %836, i64 %idxprom127, !dbg !226
  %838 = load i32, i32* %arrayidx128, align 4, !dbg !226
  %839 = load i32*, i32** %tmp, align 8, !dbg !228
  %840 = load i32, i32* %idx, align 4, !dbg !229
  %841 = sub i32 0, %840
  %842 = sub i32 0, 1
  %843 = add i32 %841, %842
  %844 = sub i32 0, %843
  %inc129 = add nsw i32 %840, 1, !dbg !229
  store i32 %844, i32* %idx, align 4, !dbg !229
  %idxprom130 = sext i32 %840 to i64, !dbg !228
  %arrayidx131 = getelementptr inbounds i32, i32* %839, i64 %idxprom130, !dbg !228
  store i32 %838, i32* %arrayidx131, align 4, !dbg !230
  store i32 1931794877, i32* %switchVar
  br label %loopEnd

for.inc132:                                       ; preds = %loopEntry
  %845 = load i32, i32* %i122, align 4, !dbg !231
  %846 = add i32 %845, 75295351
  %847 = add i32 %846, 1
  %848 = sub i32 %847, 75295351
  %inc133 = add nsw i32 %845, 1, !dbg !231
  store i32 %848, i32* %i122, align 4, !dbg !231
  store i32 1440381245, i32* %switchVar
  br label %loopEnd

for.end134:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i135, metadata !232, metadata !DIExpression()), !dbg !234
  %849 = load i32, i32* @x
  %850 = load i32, i32* @y
  %851 = sub i32 0, 1
  %852 = add i32 %849, %851
  %853 = sub i32 %849, 1
  %854 = mul i32 %849, %852
  %855 = urem i32 %854, 2
  %856 = icmp eq i32 %855, 0
  %857 = icmp slt i32 %850, 10
  %858 = and i1 %856, %857
  %859 = xor i1 %856, %857
  %860 = or i1 %858, %859
  %861 = or i1 %856, %857
  %862 = select i1 %860, i32 -542873207, i32 -1647748617
  store i32 %862, i32* %switchVar
  br label %loopEnd

originalBB252:                                    ; preds = %loopEntry
  store i32 0, i32* %i135, align 4, !dbg !234
  %863 = load i32, i32* @x
  %864 = load i32, i32* @y
  %865 = sub i32 0, 1
  %866 = add i32 %863, %865
  %867 = sub i32 %863, 1
  %868 = mul i32 %863, %866
  %869 = urem i32 %868, 2
  %870 = icmp eq i32 %869, 0
  %871 = icmp slt i32 %864, 10
  %872 = and i1 %870, %871
  %873 = xor i1 %870, %871
  %874 = or i1 %872, %873
  %875 = or i1 %870, %871
  %876 = select i1 %874, i32 -1121947634, i32 -1647748617
  store i32 %876, i32* %switchVar
  br label %loopEnd

originalBBpart2254:                               ; preds = %loopEntry
  store i32 -1730756006, i32* %switchVar
  br label %loopEnd

for.cond136:                                      ; preds = %loopEntry
  %877 = load i32, i32* %i135, align 4, !dbg !235
  %878 = load i32, i32* %n, align 4, !dbg !237
  %cmp137 = icmp slt i32 %877, %878, !dbg !238
  %879 = select i1 %cmp137, i32 801949514, i32 1818050504
  store i32 %879, i32* %switchVar
  br label %loopEnd

for.body139:                                      ; preds = %loopEntry
  %880 = load i32*, i32** %tmp, align 8, !dbg !239
  %881 = load i32, i32* %i135, align 4, !dbg !240
  %idxprom140 = sext i32 %881 to i64, !dbg !239
  %arrayidx141 = getelementptr inbounds i32, i32* %880, i64 %idxprom140, !dbg !239
  %882 = load i32, i32* %arrayidx141, align 4, !dbg !239
  %883 = load i32*, i32** %data, align 8, !dbg !241
  %884 = load i32, i32* %i135, align 4, !dbg !242
  %idxprom142 = sext i32 %884 to i64, !dbg !241
  %arrayidx143 = getelementptr inbounds i32, i32* %883, i64 %idxprom142, !dbg !241
  store i32 %882, i32* %arrayidx143, align 4, !dbg !243
  store i32 -686297803, i32* %switchVar
  br label %loopEnd

for.inc144:                                       ; preds = %loopEntry
  %885 = load i32, i32* %i135, align 4, !dbg !244
  %886 = sub i32 %885, 1601433702
  %887 = add i32 %886, 1
  %888 = add i32 %887, 1601433702
  %inc145 = add nsw i32 %885, 1, !dbg !244
  store i32 %888, i32* %i135, align 4, !dbg !244
  store i32 -1730756006, i32* %switchVar
  br label %loopEnd

for.end146:                                       ; preds = %loopEntry
  store i32 1968122623, i32* %switchVar
  br label %loopEnd

if.end147:                                        ; preds = %loopEntry
  %889 = load i32, i32* @x
  %890 = load i32, i32* @y
  %891 = add i32 %889, -1293612899
  %892 = sub i32 %891, 1
  %893 = sub i32 %892, -1293612899
  %894 = sub i32 %889, 1
  %895 = mul i32 %889, %893
  %896 = urem i32 %895, 2
  %897 = icmp eq i32 %896, 0
  %898 = icmp slt i32 %890, 10
  %899 = and i1 %897, %898
  %900 = xor i1 %897, %898
  %901 = or i1 %899, %900
  %902 = or i1 %897, %898
  %903 = select i1 %901, i32 1652860703, i32 1640516148
  store i32 %903, i32* %switchVar
  br label %loopEnd

originalBB256:                                    ; preds = %loopEntry
  %904 = load i32*, i32** %data, align 8, !dbg !245
  %arrayidx148 = getelementptr inbounds i32, i32* %904, i64 0, !dbg !245
  %905 = load i32, i32* %arrayidx148, align 4, !dbg !245
  store i32 %905, i32* @result, align 4, !dbg !246
  %906 = load i32*, i32** %tmp, align 8, !dbg !247
  %907 = bitcast i32* %906 to i8*, !dbg !247
  call void @free(i8* %907), !dbg !248
  %908 = load i32*, i32** %data, align 8, !dbg !249
  %909 = bitcast i32* %908 to i8*, !dbg !249
  call void @free(i8* %909), !dbg !250
  %call149 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !251
  store i32 0, i32* %retval, align 4, !dbg !252
  %910 = load i32, i32* @x
  %911 = load i32, i32* @y
  %912 = sub i32 %910, -1895710954
  %913 = sub i32 %912, 1
  %914 = add i32 %913, -1895710954
  %915 = sub i32 %910, 1
  %916 = mul i32 %910, %914
  %917 = urem i32 %916, 2
  %918 = icmp eq i32 %917, 0
  %919 = icmp slt i32 %911, 10
  %920 = xor i1 %918, true
  %921 = xor i1 %919, true
  %922 = xor i1 true, true
  %923 = and i1 %920, true
  %924 = and i1 %918, %922
  %925 = and i1 %921, true
  %926 = and i1 %919, %922
  %927 = or i1 %923, %924
  %928 = or i1 %925, %926
  %929 = xor i1 %927, %928
  %930 = or i1 %920, %921
  %931 = xor i1 %930, true
  %932 = or i1 true, %922
  %933 = and i1 %931, %932
  %934 = or i1 %929, %933
  %935 = or i1 %918, %919
  %936 = select i1 %934, i32 -1625915184, i32 1640516148
  store i32 %936, i32* %switchVar
  br label %loopEnd

originalBBpart2258:                               ; preds = %loopEntry
  store i32 -1070408772, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %937 = load i32, i32* %retval, align 4, !dbg !253
  ret i32 %937, !dbg !253

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !29
  store i32 -280770073, i32* %switchVar
  br label %loopEnd

originalBB150alteredBB:                           ; preds = %loopEntry
  %938 = load i32, i32* %argc.addr, align 4, !dbg !33
  %_ = shl i32 %938, 1
  %_151 = shl i32 %938, 1
  %939 = sub i32 %938, 1725642137
  %940 = sub i32 %939, 1
  %941 = add i32 %940, 1725642137
  %_152 = sub i32 %938, 1
  %gen = mul i32 %941, 1
  %942 = add i32 %938, -1227288027
  %943 = sub i32 %942, 1
  %944 = sub i32 %943, -1227288027
  %_153 = sub i32 %938, 1
  %gen154 = mul i32 %944, 1
  %945 = sub i32 0, 1197462514
  %946 = sub i32 %945, %938
  %947 = add i32 %946, 1197462514
  %_155 = sub i32 0, %938
  %948 = sub i32 0, %947
  %949 = sub i32 0, 1
  %950 = add i32 %948, %949
  %951 = sub i32 0, %950
  %gen156 = add i32 %947, 1
  %952 = add i32 0, -1116484871
  %953 = sub i32 %952, %938
  %954 = sub i32 %953, -1116484871
  %_157 = sub i32 0, %938
  %955 = add i32 %954, 1953557333
  %956 = add i32 %955, 1
  %957 = sub i32 %956, 1953557333
  %gen158 = add i32 %954, 1
  %958 = sub i32 0, -1768135746
  %959 = sub i32 %958, %938
  %960 = add i32 %959, -1768135746
  %_159 = sub i32 0, %938
  %961 = sub i32 0, %960
  %962 = sub i32 0, 1
  %963 = add i32 %961, %962
  %964 = sub i32 0, %963
  %gen160 = add i32 %960, 1
  %965 = add i32 %938, 1292181498
  %966 = sub i32 %965, 1
  %967 = sub i32 %966, 1292181498
  %subalteredBB = sub nsw i32 %938, 1, !dbg !34
  store i32 %967, i32* %n, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata !4, metadata !254, metadata !DIExpression()), !dbg !36
  %968 = load i32, i32* %n, align 4, !dbg !37
  %convalteredBB = sext i32 %968 to i64, !dbg !38
  %969 = sub i64 0, %convalteredBB
  %970 = add i64 0, %969
  %_161 = sub i64 0, %convalteredBB
  %971 = sub i64 %970, 3929982774396089226
  %972 = add i64 %971, 4
  %973 = add i64 %972, 3929982774396089226
  %gen162 = add i64 %970, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !39
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !40
  %974 = bitcast i8* %callalteredBB to i32*, !dbg !41
  store i32* %974, i32** %data, align 8, !dbg !36
  %975 = load i32*, i32** %data, align 8, !dbg !42
  %toboolalteredBB = icmp ne i32* %975, null, !dbg !42
  store i32 321877047, i32* %switchVar
  br label %loopEnd

originalBB166alteredBB:                           ; preds = %loopEntry
  %976 = load i8**, i8*** %argv.addr, align 8, !dbg !65
  %977 = load i32, i32* %i, align 4, !dbg !67
  %978 = add i32 0, 1086118646
  %979 = sub i32 %978, %977
  %980 = sub i32 %979, 1086118646
  %_167 = sub i32 0, %977
  %981 = add i32 %980, 1210113687
  %982 = add i32 %981, 1
  %983 = sub i32 %982, 1210113687
  %gen168 = add i32 %980, 1
  %984 = sub i32 0, %977
  %985 = add i32 0, %984
  %_169 = sub i32 0, %977
  %986 = sub i32 0, %985
  %987 = sub i32 0, 1
  %988 = add i32 %986, %987
  %989 = sub i32 0, %988
  %gen170 = add i32 %985, 1
  %990 = add i32 %977, 2003491837
  %991 = sub i32 %990, 1
  %992 = sub i32 %991, 2003491837
  %_171 = sub i32 %977, 1
  %gen172 = mul i32 %992, 1
  %993 = add i32 0, 1920851659
  %994 = sub i32 %993, %977
  %995 = sub i32 %994, 1920851659
  %_173 = sub i32 0, %977
  %996 = add i32 %995, -1825168616
  %997 = add i32 %996, 1
  %998 = sub i32 %997, -1825168616
  %gen174 = add i32 %995, 1
  %999 = add i32 %977, 506512129
  %1000 = add i32 %999, 1
  %1001 = sub i32 %1000, 506512129
  %addalteredBB = add nsw i32 %977, 1, !dbg !68
  %idxpromalteredBB = sext i32 %1001 to i64, !dbg !65
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %976, i64 %idxpromalteredBB, !dbg !65
  %1002 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !65
  %call11alteredBB = call i32 @atoi(i8* %1002), !dbg !69
  %1003 = load i32*, i32** %data, align 8, !dbg !70
  %1004 = load i32, i32* %i, align 4, !dbg !71
  %idxprom12alteredBB = sext i32 %1004 to i64, !dbg !70
  %arrayidx13alteredBB = getelementptr inbounds i32, i32* %1003, i64 %idxprom12alteredBB, !dbg !70
  store i32 %call11alteredBB, i32* %arrayidx13alteredBB, align 4, !dbg !72
  store i32 170394647, i32* %switchVar
  br label %loopEnd

originalBB178alteredBB:                           ; preds = %loopEntry
  %1005 = load i32, i32* %i18, align 4, !dbg !89
  %cmp20alteredBB = icmp slt i32 %1005, 256, !dbg !91
  store i32 1517834944, i32* %switchVar
  br label %loopEnd

originalBB182alteredBB:                           ; preds = %loopEntry
  %1006 = load i32, i32* %i18, align 4, !dbg !95
  %1007 = sub i32 %1006, 2078162839
  %1008 = sub i32 %1007, 1
  %1009 = add i32 %1008, 2078162839
  %_183 = sub i32 %1006, 1
  %gen184 = mul i32 %1009, 1
  %1010 = add i32 %1006, 677759996
  %1011 = add i32 %1010, 1
  %1012 = sub i32 %1011, 677759996
  %inc26alteredBB = add nsw i32 %1006, 1, !dbg !95
  store i32 %1012, i32* %i18, align 4, !dbg !95
  store i32 -1737212830, i32* %switchVar
  br label %loopEnd

originalBB188alteredBB:                           ; preds = %loopEntry
  %1013 = load i32, i32* %i28, align 4, !dbg !99
  %1014 = load i32, i32* %n, align 4, !dbg !101
  %cmp30alteredBB = icmp slt i32 %1013, %1014, !dbg !102
  store i32 -1496928193, i32* %switchVar
  br label %loopEnd

originalBB192alteredBB:                           ; preds = %loopEntry
  store i32 0, i32* %sum, align 4, !dbg !120
  call void @llvm.dbg.declare(metadata !4, metadata !260, metadata !DIExpression()), !dbg !123
  store i32 0, i32* %i42, align 4, !dbg !123
  store i32 -24660068, i32* %switchVar
  br label %loopEnd

originalBB196alteredBB:                           ; preds = %loopEntry
  %1015 = load i32, i32* %i42, align 4, !dbg !124
  %cmp44alteredBB = icmp slt i32 %1015, 256, !dbg !126
  store i32 -243246289, i32* %switchVar
  br label %loopEnd

originalBB200alteredBB:                           ; preds = %loopEntry
  store i32 0, i32* %i55, align 4, !dbg !141
  store i32 -865125624, i32* %switchVar
  br label %loopEnd

originalBB204alteredBB:                           ; preds = %loopEntry
  %1016 = load i32, i32* %i55, align 4, !dbg !142
  %1017 = load i32, i32* %n, align 4, !dbg !144
  %cmp57alteredBB = icmp slt i32 %1016, %1017, !dbg !145
  store i32 -204849605, i32* %switchVar
  br label %loopEnd

originalBB208alteredBB:                           ; preds = %loopEntry
  store i32 0, i32* %i77, align 4, !dbg !168
  store i32 1236697444, i32* %switchVar
  br label %loopEnd

originalBB212alteredBB:                           ; preds = %loopEntry
  %1018 = load i32, i32* %byte, align 4, !dbg !180
  %_213 = shl i32 %1018, 1
  %_214 = shl i32 %1018, 1
  %1019 = sub i32 0, 1
  %1020 = add i32 %1018, %1019
  %_215 = sub i32 %1018, 1
  %gen216 = mul i32 %1020, 1
  %1021 = sub i32 0, %1018
  %1022 = add i32 0, %1021
  %_217 = sub i32 0, %1018
  %1023 = sub i32 0, %1022
  %1024 = sub i32 0, 1
  %1025 = add i32 %1023, %1024
  %1026 = sub i32 0, %1025
  %gen218 = add i32 %1022, 1
  %_219 = shl i32 %1018, 1
  %1027 = sub i32 0, 1
  %1028 = sub i32 %1018, %1027
  %inc90alteredBB = add nsw i32 %1018, 1, !dbg !180
  store i32 %1028, i32* %byte, align 4, !dbg !180
  store i32 1535041112, i32* %switchVar
  br label %loopEnd

originalBB223alteredBB:                           ; preds = %loopEntry
  store i32 710550846, i32* %switchVar
  br label %loopEnd

originalBB227alteredBB:                           ; preds = %loopEntry
  %1029 = load i32, i32* %first_neg, align 4, !dbg !199
  %cmp106alteredBB = icmp sgt i32 %1029, 0, !dbg !201
  store i32 -1942128615, i32* %switchVar
  br label %loopEnd

originalBB231alteredBB:                           ; preds = %loopEntry
  %1030 = load i32*, i32** %data, align 8, !dbg !213
  %1031 = load i32, i32* %i109, align 4, !dbg !214
  %idxprom114alteredBB = sext i32 %1031 to i64, !dbg !213
  %arrayidx115alteredBB = getelementptr inbounds i32, i32* %1030, i64 %idxprom114alteredBB, !dbg !213
  %1032 = load i32, i32* %arrayidx115alteredBB, align 4, !dbg !213
  %1033 = load i32*, i32** %tmp, align 8, !dbg !215
  %1034 = load i32, i32* %idx, align 4, !dbg !216
  %_232 = shl i32 %1034, 1
  %_233 = shl i32 %1034, 1
  %1035 = sub i32 %1034, -1955440495
  %1036 = sub i32 %1035, 1
  %1037 = add i32 %1036, -1955440495
  %_234 = sub i32 %1034, 1
  %gen235 = mul i32 %1037, 1
  %1038 = sub i32 0, %1034
  %1039 = sub i32 0, 1
  %1040 = add i32 %1038, %1039
  %1041 = sub i32 0, %1040
  %inc116alteredBB = add nsw i32 %1034, 1, !dbg !216
  store i32 %1041, i32* %idx, align 4, !dbg !216
  %idxprom117alteredBB = sext i32 %1034 to i64, !dbg !215
  %arrayidx118alteredBB = getelementptr inbounds i32, i32* %1033, i64 %idxprom117alteredBB, !dbg !215
  store i32 %1032, i32* %arrayidx118alteredBB, align 4, !dbg !217
  store i32 1101493936, i32* %switchVar
  br label %loopEnd

originalBB239alteredBB:                           ; preds = %loopEntry
  %1042 = load i32, i32* %i109, align 4, !dbg !218
  %1043 = sub i32 %1042, 881016127
  %1044 = sub i32 %1043, 1
  %1045 = add i32 %1044, 881016127
  %_240 = sub i32 %1042, 1
  %gen241 = mul i32 %1045, 1
  %_242 = shl i32 %1042, 1
  %1046 = add i32 0, -1085182617
  %1047 = sub i32 %1046, %1042
  %1048 = sub i32 %1047, -1085182617
  %_243 = sub i32 0, %1042
  %1049 = sub i32 0, 1
  %1050 = sub i32 %1048, %1049
  %gen244 = add i32 %1048, 1
  %_245 = shl i32 %1042, 1
  %1051 = sub i32 %1042, -41998414
  %1052 = sub i32 %1051, 1
  %1053 = add i32 %1052, -41998414
  %_246 = sub i32 %1042, 1
  %gen247 = mul i32 %1053, 1
  %_248 = shl i32 %1042, 1
  %1054 = sub i32 %1042, 249927577
  %1055 = add i32 %1054, 1
  %1056 = add i32 %1055, 249927577
  %inc120alteredBB = add nsw i32 %1042, 1, !dbg !218
  store i32 %1056, i32* %i109, align 4, !dbg !218
  store i32 803774410, i32* %switchVar
  br label %loopEnd

originalBB252alteredBB:                           ; preds = %loopEntry
  store i32 0, i32* %i135, align 4, !dbg !234
  store i32 -542873207, i32* %switchVar
  br label %loopEnd

originalBB256alteredBB:                           ; preds = %loopEntry
  %1057 = load i32*, i32** %data, align 8, !dbg !245
  %arrayidx148alteredBB = getelementptr inbounds i32, i32* %1057, i64 0, !dbg !245
  %1058 = load i32, i32* %arrayidx148alteredBB, align 4, !dbg !245
  store i32 %1058, i32* @result, align 4, !dbg !246
  %1059 = load i32*, i32** %tmp, align 8, !dbg !247
  %1060 = bitcast i32* %1059 to i8*, !dbg !247
  call void @free(i8* %1060), !dbg !248
  %1061 = load i32*, i32** %data, align 8, !dbg !249
  %1062 = bitcast i32* %1061 to i8*, !dbg !249
  call void @free(i8* %1062), !dbg !250
  %call149alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !251
  store i32 0, i32* %retval, align 4, !dbg !252
  store i32 1652860703, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB256alteredBB, %originalBB252alteredBB, %originalBB239alteredBB, %originalBB231alteredBB, %originalBB227alteredBB, %originalBB223alteredBB, %originalBB212alteredBB, %originalBB208alteredBB, %originalBB204alteredBB, %originalBB200alteredBB, %originalBB196alteredBB, %originalBB192alteredBB, %originalBB188alteredBB, %originalBB182alteredBB, %originalBB178alteredBB, %originalBB166alteredBB, %originalBB150alteredBB, %originalBBalteredBB, %originalBBpart2258, %originalBB256, %if.end147, %for.end146, %for.inc144, %for.body139, %for.cond136, %originalBBpart2254, %originalBB252, %for.end134, %for.inc132, %for.body126, %for.cond123, %for.end121, %originalBBpart2250, %originalBB239, %for.inc119, %originalBBpart2237, %originalBB231, %for.body113, %for.cond110, %if.then108, %originalBBpart2229, %originalBB227, %for.end105, %for.inc103, %originalBBpart2225, %originalBB223, %if.end102, %if.then101, %for.body96, %for.cond93, %for.end91, %originalBBpart2221, %originalBB212, %for.inc89, %for.end88, %for.inc86, %for.body81, %for.cond78, %originalBBpart2210, %originalBB208, %for.end76, %for.inc74, %for.body59, %originalBBpart2206, %originalBB204, %for.cond56, %originalBBpart2202, %originalBB200, %for.end54, %for.inc52, %for.body46, %originalBBpart2198, %originalBB196, %for.cond43, %originalBBpart2194, %originalBB192, %for.end41, %for.inc39, %for.body32, %originalBBpart2190, %originalBB188, %for.cond29, %for.end27, %originalBBpart2186, %originalBB182, %for.inc25, %for.body22, %originalBBpart2180, %originalBB178, %for.cond19, %for.body17, %for.cond14, %for.end, %for.inc, %originalBBpart2176, %originalBB166, %for.body, %for.cond, %if.end8, %if.then7, %if.end2, %if.then1, %originalBBpart2164, %originalBB150, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!12, !13, !14}
!llvm.ident = !{!15}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !11, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !10, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/radix_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!10 = !{!0}
!11 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/radix_sort.c", directory: "/CC-Artifact")
!12 = !{i32 7, !"Dwarf Version", i32 4}
!13 = !{i32 2, !"Debug Info Version", i32 3}
!14 = !{i32 1, !"wchar_size", i32 4}
!15 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!16 = distinct !DISubprogram(name: "main", scope: !11, file: !11, line: 24, type: !17, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{!7, !7, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!22 = !DILocalVariable(name: "argc", arg: 1, scope: !16, file: !11, line: 24, type: !7)
!23 = !DILocation(line: 24, column: 14, scope: !16)
!24 = !DILocalVariable(name: "argv", arg: 2, scope: !16, file: !11, line: 24, type: !19)
!25 = !DILocation(line: 24, column: 26, scope: !16)
!26 = !DILocation(line: 26, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !16, file: !11, line: 26, column: 9)
!28 = !DILocation(line: 26, column: 14, scope: !27)
!29 = !DILocation(line: 27, column: 9, scope: !30)
!30 = distinct !DILexicalBlock(scope: !27, file: !11, line: 26, column: 20)
!31 = !DILocalVariable(name: "n", scope: !16, file: !11, line: 30, type: !7)
!32 = !DILocation(line: 30, column: 9, scope: !16)
!33 = !DILocation(line: 30, column: 13, scope: !16)
!34 = !DILocation(line: 30, column: 18, scope: !16)
!35 = !DILocalVariable(name: "data", scope: !16, file: !11, line: 32, type: !6)
!36 = !DILocation(line: 32, column: 10, scope: !16)
!37 = !DILocation(line: 32, column: 46, scope: !16)
!38 = !DILocation(line: 32, column: 31, scope: !16)
!39 = !DILocation(line: 32, column: 48, scope: !16)
!40 = !DILocation(line: 32, column: 24, scope: !16)
!41 = !DILocation(line: 32, column: 17, scope: !16)
!42 = !DILocation(line: 33, column: 10, scope: !43)
!43 = distinct !DILexicalBlock(scope: !16, file: !11, line: 33, column: 9)
!44 = !DILocation(line: 33, column: 16, scope: !43)
!45 = !DILocalVariable(name: "tmp", scope: !16, file: !11, line: 35, type: !6)
!46 = !DILocation(line: 35, column: 10, scope: !16)
!47 = !DILocation(line: 35, column: 45, scope: !16)
!48 = !DILocation(line: 35, column: 30, scope: !16)
!49 = !DILocation(line: 35, column: 47, scope: !16)
!50 = !DILocation(line: 35, column: 23, scope: !16)
!51 = !DILocation(line: 35, column: 16, scope: !16)
!52 = !DILocation(line: 36, column: 10, scope: !53)
!53 = distinct !DILexicalBlock(scope: !16, file: !11, line: 36, column: 9)
!54 = !DILocation(line: 37, column: 14, scope: !55)
!55 = distinct !DILexicalBlock(scope: !53, file: !11, line: 36, column: 15)
!56 = !DILocation(line: 37, column: 9, scope: !55)
!57 = !DILocation(line: 38, column: 9, scope: !55)
!58 = !DILocalVariable(name: "i", scope: !59, file: !11, line: 41, type: !7)
!59 = distinct !DILexicalBlock(scope: !16, file: !11, line: 41, column: 5)
!60 = !DILocation(line: 41, column: 14, scope: !59)
!61 = !DILocation(line: 41, column: 21, scope: !62)
!62 = distinct !DILexicalBlock(scope: !59, file: !11, line: 41, column: 5)
!63 = !DILocation(line: 41, column: 25, scope: !62)
!64 = !DILocation(line: 41, column: 23, scope: !62)
!65 = !DILocation(line: 42, column: 24, scope: !66)
!66 = distinct !DILexicalBlock(scope: !62, file: !11, line: 41, column: 33)
!67 = !DILocation(line: 42, column: 29, scope: !66)
!68 = !DILocation(line: 42, column: 31, scope: !66)
!69 = !DILocation(line: 42, column: 19, scope: !66)
!70 = !DILocation(line: 42, column: 9, scope: !66)
!71 = !DILocation(line: 42, column: 14, scope: !66)
!72 = !DILocation(line: 42, column: 17, scope: !66)
!73 = !DILocation(line: 41, column: 28, scope: !62)
!74 = !DILocalVariable(name: "count", scope: !16, file: !11, line: 45, type: !75)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 8192, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 256)
!78 = !DILocation(line: 45, column: 9, scope: !16)
!79 = !DILocalVariable(name: "byte", scope: !80, file: !11, line: 46, type: !7)
!80 = distinct !DILexicalBlock(scope: !16, file: !11, line: 46, column: 5)
!81 = !DILocation(line: 46, column: 14, scope: !80)
!82 = !DILocation(line: 46, column: 24, scope: !83)
!83 = distinct !DILexicalBlock(scope: !80, file: !11, line: 46, column: 5)
!84 = !DILocation(line: 46, column: 29, scope: !83)
!85 = !DILocalVariable(name: "i", scope: !86, file: !11, line: 47, type: !7)
!86 = distinct !DILexicalBlock(scope: !87, file: !11, line: 47, column: 9)
!87 = distinct !DILexicalBlock(scope: !83, file: !11, line: 46, column: 42)
!88 = !DILocation(line: 47, column: 18, scope: !86)
!89 = !DILocation(line: 47, column: 25, scope: !90)
!90 = distinct !DILexicalBlock(scope: !86, file: !11, line: 47, column: 9)
!91 = !DILocation(line: 47, column: 27, scope: !90)
!92 = !DILocation(line: 47, column: 45, scope: !90)
!93 = !DILocation(line: 47, column: 39, scope: !90)
!94 = !DILocation(line: 47, column: 48, scope: !90)
!95 = !DILocation(line: 47, column: 34, scope: !90)
!96 = !DILocalVariable(name: "i", scope: !97, file: !11, line: 49, type: !7)
!97 = distinct !DILexicalBlock(scope: !87, file: !11, line: 49, column: 9)
!98 = !DILocation(line: 49, column: 18, scope: !97)
!99 = !DILocation(line: 49, column: 25, scope: !100)
!100 = distinct !DILexicalBlock(scope: !97, file: !11, line: 49, column: 9)
!101 = !DILocation(line: 49, column: 29, scope: !100)
!102 = !DILocation(line: 49, column: 27, scope: !100)
!103 = !DILocalVariable(name: "key", scope: !104, file: !11, line: 50, type: !9)
!104 = distinct !DILexicalBlock(scope: !100, file: !11, line: 49, column: 37)
!105 = !DILocation(line: 50, column: 26, scope: !104)
!106 = !DILocation(line: 50, column: 46, scope: !104)
!107 = !DILocation(line: 50, column: 51, scope: !104)
!108 = !DILocalVariable(name: "digit", scope: !104, file: !11, line: 51, type: !9)
!109 = !DILocation(line: 51, column: 26, scope: !104)
!110 = !DILocation(line: 51, column: 35, scope: !104)
!111 = !DILocation(line: 51, column: 43, scope: !104)
!112 = !DILocation(line: 51, column: 48, scope: !104)
!113 = !DILocation(line: 51, column: 39, scope: !104)
!114 = !DILocation(line: 51, column: 54, scope: !104)
!115 = !DILocation(line: 52, column: 19, scope: !104)
!116 = !DILocation(line: 52, column: 13, scope: !104)
!117 = !DILocation(line: 52, column: 25, scope: !104)
!118 = !DILocation(line: 49, column: 32, scope: !100)
!119 = !DILocalVariable(name: "sum", scope: !87, file: !11, line: 55, type: !7)
!120 = !DILocation(line: 55, column: 13, scope: !87)
!121 = !DILocalVariable(name: "i", scope: !122, file: !11, line: 56, type: !7)
!122 = distinct !DILexicalBlock(scope: !87, file: !11, line: 56, column: 9)
!123 = !DILocation(line: 56, column: 18, scope: !122)
!124 = !DILocation(line: 56, column: 25, scope: !125)
!125 = distinct !DILexicalBlock(scope: !122, file: !11, line: 56, column: 9)
!126 = !DILocation(line: 56, column: 27, scope: !125)
!127 = !DILocalVariable(name: "c", scope: !128, file: !11, line: 57, type: !7)
!128 = distinct !DILexicalBlock(scope: !125, file: !11, line: 56, column: 39)
!129 = !DILocation(line: 57, column: 17, scope: !128)
!130 = !DILocation(line: 57, column: 27, scope: !128)
!131 = !DILocation(line: 57, column: 21, scope: !128)
!132 = !DILocation(line: 58, column: 24, scope: !128)
!133 = !DILocation(line: 58, column: 19, scope: !128)
!134 = !DILocation(line: 58, column: 13, scope: !128)
!135 = !DILocation(line: 58, column: 22, scope: !128)
!136 = !DILocation(line: 59, column: 20, scope: !128)
!137 = !DILocation(line: 59, column: 17, scope: !128)
!138 = !DILocation(line: 56, column: 34, scope: !125)
!139 = !DILocalVariable(name: "i", scope: !140, file: !11, line: 62, type: !7)
!140 = distinct !DILexicalBlock(scope: !87, file: !11, line: 62, column: 9)
!141 = !DILocation(line: 62, column: 18, scope: !140)
!142 = !DILocation(line: 62, column: 25, scope: !143)
!143 = distinct !DILexicalBlock(scope: !140, file: !11, line: 62, column: 9)
!144 = !DILocation(line: 62, column: 29, scope: !143)
!145 = !DILocation(line: 62, column: 27, scope: !143)
!146 = !DILocalVariable(name: "key", scope: !147, file: !11, line: 63, type: !9)
!147 = distinct !DILexicalBlock(scope: !143, file: !11, line: 62, column: 37)
!148 = !DILocation(line: 63, column: 26, scope: !147)
!149 = !DILocation(line: 63, column: 46, scope: !147)
!150 = !DILocation(line: 63, column: 51, scope: !147)
!151 = !DILocalVariable(name: "digit", scope: !147, file: !11, line: 64, type: !9)
!152 = !DILocation(line: 64, column: 26, scope: !147)
!153 = !DILocation(line: 64, column: 35, scope: !147)
!154 = !DILocation(line: 64, column: 43, scope: !147)
!155 = !DILocation(line: 64, column: 48, scope: !147)
!156 = !DILocation(line: 64, column: 39, scope: !147)
!157 = !DILocation(line: 64, column: 54, scope: !147)
!158 = !DILocation(line: 65, column: 35, scope: !147)
!159 = !DILocation(line: 65, column: 40, scope: !147)
!160 = !DILocation(line: 65, column: 13, scope: !147)
!161 = !DILocation(line: 65, column: 23, scope: !147)
!162 = !DILocation(line: 65, column: 17, scope: !147)
!163 = !DILocation(line: 65, column: 29, scope: !147)
!164 = !DILocation(line: 65, column: 33, scope: !147)
!165 = !DILocation(line: 62, column: 32, scope: !143)
!166 = !DILocalVariable(name: "i", scope: !167, file: !11, line: 68, type: !7)
!167 = distinct !DILexicalBlock(scope: !87, file: !11, line: 68, column: 9)
!168 = !DILocation(line: 68, column: 18, scope: !167)
!169 = !DILocation(line: 68, column: 25, scope: !170)
!170 = distinct !DILexicalBlock(scope: !167, file: !11, line: 68, column: 9)
!171 = !DILocation(line: 68, column: 29, scope: !170)
!172 = !DILocation(line: 68, column: 27, scope: !170)
!173 = !DILocation(line: 69, column: 23, scope: !174)
!174 = distinct !DILexicalBlock(scope: !170, file: !11, line: 68, column: 37)
!175 = !DILocation(line: 69, column: 27, scope: !174)
!176 = !DILocation(line: 69, column: 13, scope: !174)
!177 = !DILocation(line: 69, column: 18, scope: !174)
!178 = !DILocation(line: 69, column: 21, scope: !174)
!179 = !DILocation(line: 68, column: 32, scope: !170)
!180 = !DILocation(line: 46, column: 34, scope: !83)
!181 = !DILocalVariable(name: "first_neg", scope: !16, file: !11, line: 73, type: !7)
!182 = !DILocation(line: 73, column: 9, scope: !16)
!183 = !DILocalVariable(name: "i", scope: !184, file: !11, line: 74, type: !7)
!184 = distinct !DILexicalBlock(scope: !16, file: !11, line: 74, column: 5)
!185 = !DILocation(line: 74, column: 14, scope: !184)
!186 = !DILocation(line: 74, column: 21, scope: !187)
!187 = distinct !DILexicalBlock(scope: !184, file: !11, line: 74, column: 5)
!188 = !DILocation(line: 74, column: 25, scope: !187)
!189 = !DILocation(line: 74, column: 23, scope: !187)
!190 = !DILocation(line: 75, column: 13, scope: !191)
!191 = distinct !DILexicalBlock(scope: !192, file: !11, line: 75, column: 13)
!192 = distinct !DILexicalBlock(scope: !187, file: !11, line: 74, column: 33)
!193 = !DILocation(line: 75, column: 18, scope: !191)
!194 = !DILocation(line: 75, column: 21, scope: !191)
!195 = !DILocation(line: 76, column: 25, scope: !196)
!196 = distinct !DILexicalBlock(scope: !191, file: !11, line: 75, column: 26)
!197 = !DILocation(line: 76, column: 23, scope: !196)
!198 = !DILocation(line: 74, column: 28, scope: !187)
!199 = !DILocation(line: 81, column: 9, scope: !200)
!200 = distinct !DILexicalBlock(scope: !16, file: !11, line: 81, column: 9)
!201 = !DILocation(line: 81, column: 19, scope: !200)
!202 = !DILocalVariable(name: "idx", scope: !203, file: !11, line: 82, type: !7)
!203 = distinct !DILexicalBlock(scope: !200, file: !11, line: 81, column: 24)
!204 = !DILocation(line: 82, column: 13, scope: !203)
!205 = !DILocalVariable(name: "i", scope: !206, file: !11, line: 83, type: !7)
!206 = distinct !DILexicalBlock(scope: !203, file: !11, line: 83, column: 9)
!207 = !DILocation(line: 83, column: 18, scope: !206)
!208 = !DILocation(line: 83, column: 22, scope: !206)
!209 = !DILocation(line: 83, column: 33, scope: !210)
!210 = distinct !DILexicalBlock(scope: !206, file: !11, line: 83, column: 9)
!211 = !DILocation(line: 83, column: 37, scope: !210)
!212 = !DILocation(line: 83, column: 35, scope: !210)
!213 = !DILocation(line: 83, column: 58, scope: !210)
!214 = !DILocation(line: 83, column: 63, scope: !210)
!215 = !DILocation(line: 83, column: 45, scope: !210)
!216 = !DILocation(line: 83, column: 52, scope: !210)
!217 = !DILocation(line: 83, column: 56, scope: !210)
!218 = !DILocation(line: 83, column: 40, scope: !210)
!219 = !DILocalVariable(name: "i", scope: !220, file: !11, line: 84, type: !7)
!220 = distinct !DILexicalBlock(scope: !203, file: !11, line: 84, column: 9)
!221 = !DILocation(line: 84, column: 18, scope: !220)
!222 = !DILocation(line: 84, column: 25, scope: !223)
!223 = distinct !DILexicalBlock(scope: !220, file: !11, line: 84, column: 9)
!224 = !DILocation(line: 84, column: 29, scope: !223)
!225 = !DILocation(line: 84, column: 27, scope: !223)
!226 = !DILocation(line: 84, column: 58, scope: !223)
!227 = !DILocation(line: 84, column: 63, scope: !223)
!228 = !DILocation(line: 84, column: 45, scope: !223)
!229 = !DILocation(line: 84, column: 52, scope: !223)
!230 = !DILocation(line: 84, column: 56, scope: !223)
!231 = !DILocation(line: 84, column: 40, scope: !223)
!232 = !DILocalVariable(name: "i", scope: !233, file: !11, line: 85, type: !7)
!233 = distinct !DILexicalBlock(scope: !203, file: !11, line: 85, column: 9)
!234 = !DILocation(line: 85, column: 18, scope: !233)
!235 = !DILocation(line: 85, column: 25, scope: !236)
!236 = distinct !DILexicalBlock(scope: !233, file: !11, line: 85, column: 9)
!237 = !DILocation(line: 85, column: 29, scope: !236)
!238 = !DILocation(line: 85, column: 27, scope: !236)
!239 = !DILocation(line: 85, column: 47, scope: !236)
!240 = !DILocation(line: 85, column: 51, scope: !236)
!241 = !DILocation(line: 85, column: 37, scope: !236)
!242 = !DILocation(line: 85, column: 42, scope: !236)
!243 = !DILocation(line: 85, column: 45, scope: !236)
!244 = !DILocation(line: 85, column: 32, scope: !236)
!245 = !DILocation(line: 88, column: 14, scope: !16)
!246 = !DILocation(line: 88, column: 12, scope: !16)
!247 = !DILocation(line: 90, column: 10, scope: !16)
!248 = !DILocation(line: 90, column: 5, scope: !16)
!249 = !DILocation(line: 91, column: 10, scope: !16)
!250 = !DILocation(line: 91, column: 5, scope: !16)
!251 = !DILocation(line: 93, column: 5, scope: !16)
!252 = !DILocation(line: 94, column: 5, scope: !16)
!253 = !DILocation(line: 95, column: 1, scope: !16)
!254 = !DILocalVariable(name: "data", scope: !255, file: !11, line: 32, type: !6)
!255 = distinct !DISubprogram(name: "main", scope: !11, file: !11, line: 24, type: !17, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !256, retainedNodes: !4)
!256 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !257, splitDebugInlining: false, nameTableKind: None)
!257 = !{!258}
!258 = !DIGlobalVariableExpression(var: !259, expr: !DIExpression())
!259 = distinct !DIGlobalVariable(name: "result", scope: !256, file: !11, line: 17, type: !7, isLocal: false, isDefinition: true)
!260 = !DILocalVariable(name: "i", scope: !261, file: !11, line: 56, type: !7)
!261 = distinct !DILexicalBlock(scope: !262, file: !11, line: 56, column: 9)
!262 = distinct !DILexicalBlock(scope: !263, file: !11, line: 46, column: 42)
!263 = distinct !DILexicalBlock(scope: !264, file: !11, line: 46, column: 5)
!264 = distinct !DILexicalBlock(scope: !265, file: !11, line: 46, column: 5)
!265 = distinct !DISubprogram(name: "main", scope: !11, file: !11, line: 24, type: !17, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !266, retainedNodes: !4)
!266 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !267, splitDebugInlining: false, nameTableKind: None)
!267 = !{!268}
!268 = !DIGlobalVariableExpression(var: !269, expr: !DIExpression())
!269 = distinct !DIGlobalVariable(name: "result", scope: !266, file: !11, line: 17, type: !7, isLocal: false, isDefinition: true)

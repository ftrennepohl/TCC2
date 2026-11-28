; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/max_subarray_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/max_subarray_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp.reg2mem = alloca i1
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %global_max.reg2mem = alloca i32*
  %current_max.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem53 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, 277669820
  %3 = sub i32 %2, 1
  %4 = add i32 %3, 277669820
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem53
  %switchVar = alloca i32
  store i32 817950785, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar52 = load i32, i32* %switchVar
  switch i32 %switchVar52, label %switchDefault [
    i32 817950785, label %first
    i32 14501405, label %originalBB
    i32 -1091489095, label %originalBBpart2
    i32 284120781, label %if.then
    i32 -37349896, label %originalBB12
    i32 1318923163, label %originalBBpart214
    i32 1078228959, label %if.end
    i32 610735854, label %for.cond
    i32 1005240453, label %for.body
    i32 -1944775336, label %if.then5
    i32 -1536857474, label %originalBB16
    i32 -1878566120, label %originalBBpart223
    i32 -2020614891, label %if.else
    i32 1226377945, label %originalBB25
    i32 -971941367, label %originalBBpart227
    i32 1475905189, label %if.end7
    i32 1772219790, label %if.then9
    i32 966362770, label %if.end10
    i32 -232315341, label %originalBB29
    i32 -1288091564, label %originalBBpart231
    i32 57622023, label %for.inc
    i32 -789882985, label %originalBB33
    i32 -737058616, label %originalBBpart246
    i32 110438946, label %for.end
    i32 -2079408417, label %originalBB48
    i32 -690422301, label %originalBBpart250
    i32 -1315477579, label %return
    i32 -2061704107, label %originalBBalteredBB
    i32 1696776416, label %originalBB12alteredBB
    i32 -974811301, label %originalBB16alteredBB
    i32 1068440938, label %originalBB25alteredBB
    i32 963075232, label %originalBB29alteredBB
    i32 1828642983, label %originalBB33alteredBB
    i32 1006693270, label %originalBB48alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload54 = load volatile i1, i1* %.reg2mem53
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload54, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, true
  %16 = and i1 %.reload54, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload54
  %26 = select i1 %24, i32 14501405, i32 -2061704107
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %current_max = alloca i32, align 4
  store i32* %current_max, i32** %current_max.reg2mem
  %global_max = alloca i32, align 4
  store i32* %global_max, i32** %global_max.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %retval.reload59 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload59, align 4
  %argc.addr.reload61 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload61, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload63 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload63, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload60 = load volatile i32*, i32** %argc.addr.reg2mem
  %27 = load i32, i32* %argc.addr.reload60, align 4, !dbg !22
  %cmp = icmp sle i32 %27, 1, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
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
  %41 = select i1 %39, i32 -1091489095, i32 -2061704107
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %42 = select i1 %cmp.reload, i32 284120781, i32 1078228959
  store i32 %42, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = add i32 %43, -2004776134
  %46 = sub i32 %45, 1
  %47 = sub i32 %46, -2004776134
  %48 = sub i32 %43, 1
  %49 = mul i32 %43, %47
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %44, 10
  %53 = and i1 %51, %52
  %54 = xor i1 %51, %52
  %55 = or i1 %53, %54
  %56 = or i1 %51, %52
  %57 = select i1 %55, i32 -37349896, i32 1696776416
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  %retval.reload58 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload58, align 4, !dbg !25
  %58 = load i32, i32* @x
  %59 = load i32, i32* @y
  %60 = sub i32 %58, -1106906295
  %61 = sub i32 %60, 1
  %62 = add i32 %61, -1106906295
  %63 = sub i32 %58, 1
  %64 = mul i32 %58, %62
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %59, 10
  %68 = xor i1 %66, true
  %69 = xor i1 %67, true
  %70 = xor i1 true, true
  %71 = and i1 %68, true
  %72 = and i1 %66, %70
  %73 = and i1 %69, true
  %74 = and i1 %67, %70
  %75 = or i1 %71, %72
  %76 = or i1 %73, %74
  %77 = xor i1 %75, %76
  %78 = or i1 %68, %69
  %79 = xor i1 %78, true
  %80 = or i1 true, %70
  %81 = and i1 %79, %80
  %82 = or i1 %77, %81
  %83 = or i1 %66, %67
  %84 = select i1 %82, i32 1318923163, i32 1696776416
  store i32 %84, i32* %switchVar
  br label %loopEnd

originalBBpart214:                                ; preds = %loopEntry
  store i32 -1315477579, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %current_max, metadata !27, metadata !DIExpression()), !dbg !28
  %argv.addr.reload62 = load volatile i8***, i8**** %argv.addr.reg2mem
  %85 = load i8**, i8*** %argv.addr.reload62, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %85, i64 1, !dbg !29
  %86 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %86), !dbg !30
  %current_max.reload73 = load volatile i32*, i32** %current_max.reg2mem
  store i32 %call, i32* %current_max.reload73, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %global_max, metadata !31, metadata !DIExpression()), !dbg !32
  %current_max.reload72 = load volatile i32*, i32** %current_max.reg2mem
  %87 = load i32, i32* %current_max.reload72, align 4, !dbg !33
  %global_max.reload77 = load volatile i32*, i32** %global_max.reg2mem
  store i32 %87, i32* %global_max.reload77, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !34, metadata !DIExpression()), !dbg !36
  %i.reload83 = load volatile i32*, i32** %i.reg2mem
  store i32 2, i32* %i.reload83, align 4, !dbg !36
  store i32 610735854, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload82 = load volatile i32*, i32** %i.reg2mem
  %88 = load i32, i32* %i.reload82, align 4, !dbg !37
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %89 = load i32, i32* %argc.addr.reload, align 4, !dbg !39
  %cmp1 = icmp slt i32 %88, %89, !dbg !40
  %90 = select i1 %cmp1, i32 1005240453, i32 110438946
  store i32 %90, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !41, metadata !DIExpression()), !dbg !43
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %91 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !44
  %i.reload81 = load volatile i32*, i32** %i.reg2mem
  %92 = load i32, i32* %i.reload81, align 4, !dbg !45
  %idxprom = sext i32 %92 to i64, !dbg !44
  %arrayidx2 = getelementptr inbounds i8*, i8** %91, i64 %idxprom, !dbg !44
  %93 = load i8*, i8** %arrayidx2, align 8, !dbg !44
  %call3 = call i32 @atoi(i8* %93), !dbg !46
  %value.reload89 = load volatile i32*, i32** %value.reg2mem
  store i32 %call3, i32* %value.reload89, align 4, !dbg !43
  %current_max.reload71 = load volatile i32*, i32** %current_max.reg2mem
  %94 = load i32, i32* %current_max.reload71, align 4, !dbg !47
  %value.reload88 = load volatile i32*, i32** %value.reg2mem
  %95 = load i32, i32* %value.reload88, align 4, !dbg !49
  %96 = add i32 %94, -1387333396
  %97 = add i32 %96, %95
  %98 = sub i32 %97, -1387333396
  %add = add nsw i32 %94, %95, !dbg !50
  %value.reload87 = load volatile i32*, i32** %value.reg2mem
  %99 = load i32, i32* %value.reload87, align 4, !dbg !51
  %cmp4 = icmp sgt i32 %98, %99, !dbg !52
  %100 = select i1 %cmp4, i32 -1944775336, i32 -2020614891
  store i32 %100, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %101 = load i32, i32* @x
  %102 = load i32, i32* @y
  %103 = sub i32 0, 1
  %104 = add i32 %101, %103
  %105 = sub i32 %101, 1
  %106 = mul i32 %101, %104
  %107 = urem i32 %106, 2
  %108 = icmp eq i32 %107, 0
  %109 = icmp slt i32 %102, 10
  %110 = xor i1 %108, true
  %111 = xor i1 %109, true
  %112 = xor i1 false, true
  %113 = and i1 %110, false
  %114 = and i1 %108, %112
  %115 = and i1 %111, false
  %116 = and i1 %109, %112
  %117 = or i1 %113, %114
  %118 = or i1 %115, %116
  %119 = xor i1 %117, %118
  %120 = or i1 %110, %111
  %121 = xor i1 %120, true
  %122 = or i1 false, %112
  %123 = and i1 %121, %122
  %124 = or i1 %119, %123
  %125 = or i1 %108, %109
  %126 = select i1 %124, i32 -1536857474, i32 -974811301
  store i32 %126, i32* %switchVar
  br label %loopEnd

originalBB16:                                     ; preds = %loopEntry
  %current_max.reload70 = load volatile i32*, i32** %current_max.reg2mem
  %127 = load i32, i32* %current_max.reload70, align 4, !dbg !53
  %value.reload86 = load volatile i32*, i32** %value.reg2mem
  %128 = load i32, i32* %value.reload86, align 4, !dbg !55
  %129 = sub i32 %127, -209122160
  %130 = add i32 %129, %128
  %131 = add i32 %130, -209122160
  %add6 = add nsw i32 %127, %128, !dbg !56
  %current_max.reload69 = load volatile i32*, i32** %current_max.reg2mem
  store i32 %131, i32* %current_max.reload69, align 4, !dbg !57
  %132 = load i32, i32* @x
  %133 = load i32, i32* @y
  %134 = add i32 %132, -1626903625
  %135 = sub i32 %134, 1
  %136 = sub i32 %135, -1626903625
  %137 = sub i32 %132, 1
  %138 = mul i32 %132, %136
  %139 = urem i32 %138, 2
  %140 = icmp eq i32 %139, 0
  %141 = icmp slt i32 %133, 10
  %142 = and i1 %140, %141
  %143 = xor i1 %140, %141
  %144 = or i1 %142, %143
  %145 = or i1 %140, %141
  %146 = select i1 %144, i32 -1878566120, i32 -974811301
  store i32 %146, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  store i32 1475905189, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %147 = load i32, i32* @x
  %148 = load i32, i32* @y
  %149 = add i32 %147, 850588105
  %150 = sub i32 %149, 1
  %151 = sub i32 %150, 850588105
  %152 = sub i32 %147, 1
  %153 = mul i32 %147, %151
  %154 = urem i32 %153, 2
  %155 = icmp eq i32 %154, 0
  %156 = icmp slt i32 %148, 10
  %157 = xor i1 %155, true
  %158 = xor i1 %156, true
  %159 = xor i1 false, true
  %160 = and i1 %157, false
  %161 = and i1 %155, %159
  %162 = and i1 %158, false
  %163 = and i1 %156, %159
  %164 = or i1 %160, %161
  %165 = or i1 %162, %163
  %166 = xor i1 %164, %165
  %167 = or i1 %157, %158
  %168 = xor i1 %167, true
  %169 = or i1 false, %159
  %170 = and i1 %168, %169
  %171 = or i1 %166, %170
  %172 = or i1 %155, %156
  %173 = select i1 %171, i32 1226377945, i32 1068440938
  store i32 %173, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  %value.reload85 = load volatile i32*, i32** %value.reg2mem
  %174 = load i32, i32* %value.reload85, align 4, !dbg !58
  %current_max.reload68 = load volatile i32*, i32** %current_max.reg2mem
  store i32 %174, i32* %current_max.reload68, align 4, !dbg !60
  %175 = load i32, i32* @x
  %176 = load i32, i32* @y
  %177 = sub i32 0, 1
  %178 = add i32 %175, %177
  %179 = sub i32 %175, 1
  %180 = mul i32 %175, %178
  %181 = urem i32 %180, 2
  %182 = icmp eq i32 %181, 0
  %183 = icmp slt i32 %176, 10
  %184 = xor i1 %182, true
  %185 = xor i1 %183, true
  %186 = xor i1 true, true
  %187 = and i1 %184, true
  %188 = and i1 %182, %186
  %189 = and i1 %185, true
  %190 = and i1 %183, %186
  %191 = or i1 %187, %188
  %192 = or i1 %189, %190
  %193 = xor i1 %191, %192
  %194 = or i1 %184, %185
  %195 = xor i1 %194, true
  %196 = or i1 true, %186
  %197 = and i1 %195, %196
  %198 = or i1 %193, %197
  %199 = or i1 %182, %183
  %200 = select i1 %198, i32 -971941367, i32 1068440938
  store i32 %200, i32* %switchVar
  br label %loopEnd

originalBBpart227:                                ; preds = %loopEntry
  store i32 1475905189, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  %current_max.reload67 = load volatile i32*, i32** %current_max.reg2mem
  %201 = load i32, i32* %current_max.reload67, align 4, !dbg !61
  %global_max.reload76 = load volatile i32*, i32** %global_max.reg2mem
  %202 = load i32, i32* %global_max.reload76, align 4, !dbg !63
  %cmp8 = icmp sgt i32 %201, %202, !dbg !64
  %203 = select i1 %cmp8, i32 1772219790, i32 966362770
  store i32 %203, i32* %switchVar
  br label %loopEnd

if.then9:                                         ; preds = %loopEntry
  %current_max.reload66 = load volatile i32*, i32** %current_max.reg2mem
  %204 = load i32, i32* %current_max.reload66, align 4, !dbg !65
  %global_max.reload75 = load volatile i32*, i32** %global_max.reg2mem
  store i32 %204, i32* %global_max.reload75, align 4, !dbg !67
  store i32 966362770, i32* %switchVar
  br label %loopEnd

if.end10:                                         ; preds = %loopEntry
  %205 = load i32, i32* @x
  %206 = load i32, i32* @y
  %207 = sub i32 %205, 800836368
  %208 = sub i32 %207, 1
  %209 = add i32 %208, 800836368
  %210 = sub i32 %205, 1
  %211 = mul i32 %205, %209
  %212 = urem i32 %211, 2
  %213 = icmp eq i32 %212, 0
  %214 = icmp slt i32 %206, 10
  %215 = and i1 %213, %214
  %216 = xor i1 %213, %214
  %217 = or i1 %215, %216
  %218 = or i1 %213, %214
  %219 = select i1 %217, i32 -232315341, i32 963075232
  store i32 %219, i32* %switchVar
  br label %loopEnd

originalBB29:                                     ; preds = %loopEntry
  %220 = load i32, i32* @x
  %221 = load i32, i32* @y
  %222 = sub i32 %220, 1213036554
  %223 = sub i32 %222, 1
  %224 = add i32 %223, 1213036554
  %225 = sub i32 %220, 1
  %226 = mul i32 %220, %224
  %227 = urem i32 %226, 2
  %228 = icmp eq i32 %227, 0
  %229 = icmp slt i32 %221, 10
  %230 = xor i1 %228, true
  %231 = xor i1 %229, true
  %232 = xor i1 false, true
  %233 = and i1 %230, false
  %234 = and i1 %228, %232
  %235 = and i1 %231, false
  %236 = and i1 %229, %232
  %237 = or i1 %233, %234
  %238 = or i1 %235, %236
  %239 = xor i1 %237, %238
  %240 = or i1 %230, %231
  %241 = xor i1 %240, true
  %242 = or i1 false, %232
  %243 = and i1 %241, %242
  %244 = or i1 %239, %243
  %245 = or i1 %228, %229
  %246 = select i1 %244, i32 -1288091564, i32 963075232
  store i32 %246, i32* %switchVar
  br label %loopEnd

originalBBpart231:                                ; preds = %loopEntry
  store i32 57622023, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %247 = load i32, i32* @x
  %248 = load i32, i32* @y
  %249 = sub i32 %247, -1058501905
  %250 = sub i32 %249, 1
  %251 = add i32 %250, -1058501905
  %252 = sub i32 %247, 1
  %253 = mul i32 %247, %251
  %254 = urem i32 %253, 2
  %255 = icmp eq i32 %254, 0
  %256 = icmp slt i32 %248, 10
  %257 = and i1 %255, %256
  %258 = xor i1 %255, %256
  %259 = or i1 %257, %258
  %260 = or i1 %255, %256
  %261 = select i1 %259, i32 -789882985, i32 1828642983
  store i32 %261, i32* %switchVar
  br label %loopEnd

originalBB33:                                     ; preds = %loopEntry
  %i.reload80 = load volatile i32*, i32** %i.reg2mem
  %262 = load i32, i32* %i.reload80, align 4, !dbg !68
  %263 = sub i32 %262, 947848900
  %264 = add i32 %263, 1
  %265 = add i32 %264, 947848900
  %inc = add nsw i32 %262, 1, !dbg !68
  %i.reload79 = load volatile i32*, i32** %i.reg2mem
  store i32 %265, i32* %i.reload79, align 4, !dbg !68
  %266 = load i32, i32* @x
  %267 = load i32, i32* @y
  %268 = sub i32 0, 1
  %269 = add i32 %266, %268
  %270 = sub i32 %266, 1
  %271 = mul i32 %266, %269
  %272 = urem i32 %271, 2
  %273 = icmp eq i32 %272, 0
  %274 = icmp slt i32 %267, 10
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
  %291 = select i1 %289, i32 -737058616, i32 1828642983
  store i32 %291, i32* %switchVar
  br label %loopEnd

originalBBpart246:                                ; preds = %loopEntry
  store i32 610735854, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %292 = load i32, i32* @x
  %293 = load i32, i32* @y
  %294 = sub i32 %292, 1955002160
  %295 = sub i32 %294, 1
  %296 = add i32 %295, 1955002160
  %297 = sub i32 %292, 1
  %298 = mul i32 %292, %296
  %299 = urem i32 %298, 2
  %300 = icmp eq i32 %299, 0
  %301 = icmp slt i32 %293, 10
  %302 = xor i1 %300, true
  %303 = xor i1 %301, true
  %304 = xor i1 false, true
  %305 = and i1 %302, false
  %306 = and i1 %300, %304
  %307 = and i1 %303, false
  %308 = and i1 %301, %304
  %309 = or i1 %305, %306
  %310 = or i1 %307, %308
  %311 = xor i1 %309, %310
  %312 = or i1 %302, %303
  %313 = xor i1 %312, true
  %314 = or i1 false, %304
  %315 = and i1 %313, %314
  %316 = or i1 %311, %315
  %317 = or i1 %300, %301
  %318 = select i1 %316, i32 -2079408417, i32 1006693270
  store i32 %318, i32* %switchVar
  br label %loopEnd

originalBB48:                                     ; preds = %loopEntry
  %global_max.reload74 = load volatile i32*, i32** %global_max.reg2mem
  %319 = load i32, i32* %global_max.reload74, align 4, !dbg !69
  store i32 %319, i32* @result, align 4, !dbg !70
  %call11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !71
  %retval.reload57 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload57, align 4, !dbg !72
  %320 = load i32, i32* @x
  %321 = load i32, i32* @y
  %322 = sub i32 0, 1
  %323 = add i32 %320, %322
  %324 = sub i32 %320, 1
  %325 = mul i32 %320, %323
  %326 = urem i32 %325, 2
  %327 = icmp eq i32 %326, 0
  %328 = icmp slt i32 %321, 10
  %329 = and i1 %327, %328
  %330 = xor i1 %327, %328
  %331 = or i1 %329, %330
  %332 = or i1 %327, %328
  %333 = select i1 %331, i32 -690422301, i32 1006693270
  store i32 %333, i32* %switchVar
  br label %loopEnd

originalBBpart250:                                ; preds = %loopEntry
  store i32 -1315477579, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload56 = load volatile i32*, i32** %retval.reg2mem
  %334 = load i32, i32* %retval.reload56, align 4, !dbg !73
  ret i32 %334, !dbg !73

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %current_maxalteredBB = alloca i32, align 4
  %global_maxalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !74, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !80, metadata !DIExpression()), !dbg !21
  %335 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %335, 1, !dbg !24
  store i32 14501405, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  %retval.reload55 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload55, align 4, !dbg !25
  store i32 -37349896, i32* %switchVar
  br label %loopEnd

originalBB16alteredBB:                            ; preds = %loopEntry
  %current_max.reload65 = load volatile i32*, i32** %current_max.reg2mem
  %336 = load i32, i32* %current_max.reload65, align 4, !dbg !53
  %value.reload84 = load volatile i32*, i32** %value.reg2mem
  %337 = load i32, i32* %value.reload84, align 4, !dbg !55
  %_ = shl i32 %336, %337
  %_17 = shl i32 %336, %337
  %338 = add i32 %336, -692336803
  %339 = sub i32 %338, %337
  %340 = sub i32 %339, -692336803
  %_18 = sub i32 %336, %337
  %gen = mul i32 %340, %337
  %_19 = shl i32 %336, %337
  %341 = sub i32 %336, -724022310
  %342 = sub i32 %341, %337
  %343 = add i32 %342, -724022310
  %_20 = sub i32 %336, %337
  %gen21 = mul i32 %343, %337
  %344 = sub i32 0, %336
  %345 = sub i32 0, %337
  %346 = add i32 %344, %345
  %347 = sub i32 0, %346
  %add6alteredBB = add nsw i32 %336, %337, !dbg !56
  %current_max.reload64 = load volatile i32*, i32** %current_max.reg2mem
  store i32 %347, i32* %current_max.reload64, align 4, !dbg !57
  store i32 -1536857474, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %348 = load i32, i32* %value.reload, align 4, !dbg !58
  %current_max.reload = load volatile i32*, i32** %current_max.reg2mem
  store i32 %348, i32* %current_max.reload, align 4, !dbg !60
  store i32 1226377945, i32* %switchVar
  br label %loopEnd

originalBB29alteredBB:                            ; preds = %loopEntry
  store i32 -232315341, i32* %switchVar
  br label %loopEnd

originalBB33alteredBB:                            ; preds = %loopEntry
  %i.reload78 = load volatile i32*, i32** %i.reg2mem
  %349 = load i32, i32* %i.reload78, align 4, !dbg !68
  %_34 = shl i32 %349, 1
  %_35 = shl i32 %349, 1
  %_36 = shl i32 %349, 1
  %350 = sub i32 0, %349
  %351 = add i32 0, %350
  %_37 = sub i32 0, %349
  %352 = add i32 %351, -203355721
  %353 = add i32 %352, 1
  %354 = sub i32 %353, -203355721
  %gen38 = add i32 %351, 1
  %355 = add i32 0, 1716352163
  %356 = sub i32 %355, %349
  %357 = sub i32 %356, 1716352163
  %_39 = sub i32 0, %349
  %358 = sub i32 %357, -505951722
  %359 = add i32 %358, 1
  %360 = add i32 %359, -505951722
  %gen40 = add i32 %357, 1
  %361 = add i32 %349, -645447816
  %362 = sub i32 %361, 1
  %363 = sub i32 %362, -645447816
  %_41 = sub i32 %349, 1
  %gen42 = mul i32 %363, 1
  %364 = add i32 %349, -1766728213
  %365 = sub i32 %364, 1
  %366 = sub i32 %365, -1766728213
  %_43 = sub i32 %349, 1
  %gen44 = mul i32 %366, 1
  %367 = add i32 %349, -1011830467
  %368 = add i32 %367, 1
  %369 = sub i32 %368, -1011830467
  %incalteredBB = add nsw i32 %349, 1, !dbg !68
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %369, i32* %i.reload, align 4, !dbg !68
  store i32 -789882985, i32* %switchVar
  br label %loopEnd

originalBB48alteredBB:                            ; preds = %loopEntry
  %global_max.reload = load volatile i32*, i32** %global_max.reg2mem
  %370 = load i32, i32* %global_max.reload, align 4, !dbg !69
  store i32 %370, i32* @result, align 4, !dbg !70
  %call11alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !71
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload, align 4, !dbg !72
  store i32 -2079408417, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB48alteredBB, %originalBB33alteredBB, %originalBB29alteredBB, %originalBB25alteredBB, %originalBB16alteredBB, %originalBB12alteredBB, %originalBBalteredBB, %originalBBpart250, %originalBB48, %for.end, %originalBBpart246, %originalBB33, %for.inc, %originalBBpart231, %originalBB29, %if.end10, %if.then9, %if.end7, %originalBBpart227, %originalBB25, %if.else, %originalBBpart223, %originalBB16, %if.then5, %for.body, %for.cond, %if.end, %originalBBpart214, %originalBB12, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/max_subarray_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/max_subarray_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 25, type: !7)
!19 = !DILocation(line: 25, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 25, type: !15)
!21 = !DILocation(line: 25, column: 26, scope: !12)
!22 = !DILocation(line: 26, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!24 = !DILocation(line: 26, column: 14, scope: !23)
!25 = !DILocation(line: 27, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 26, column: 20)
!27 = !DILocalVariable(name: "current_max", scope: !12, file: !6, line: 30, type: !7)
!28 = !DILocation(line: 30, column: 9, scope: !12)
!29 = !DILocation(line: 30, column: 28, scope: !12)
!30 = !DILocation(line: 30, column: 23, scope: !12)
!31 = !DILocalVariable(name: "global_max", scope: !12, file: !6, line: 31, type: !7)
!32 = !DILocation(line: 31, column: 9, scope: !12)
!33 = !DILocation(line: 31, column: 22, scope: !12)
!34 = !DILocalVariable(name: "i", scope: !35, file: !6, line: 33, type: !7)
!35 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!36 = !DILocation(line: 33, column: 14, scope: !35)
!37 = !DILocation(line: 33, column: 21, scope: !38)
!38 = distinct !DILexicalBlock(scope: !35, file: !6, line: 33, column: 5)
!39 = !DILocation(line: 33, column: 25, scope: !38)
!40 = !DILocation(line: 33, column: 23, scope: !38)
!41 = !DILocalVariable(name: "value", scope: !42, file: !6, line: 34, type: !7)
!42 = distinct !DILexicalBlock(scope: !38, file: !6, line: 33, column: 36)
!43 = !DILocation(line: 34, column: 13, scope: !42)
!44 = !DILocation(line: 34, column: 26, scope: !42)
!45 = !DILocation(line: 34, column: 31, scope: !42)
!46 = !DILocation(line: 34, column: 21, scope: !42)
!47 = !DILocation(line: 35, column: 13, scope: !48)
!48 = distinct !DILexicalBlock(scope: !42, file: !6, line: 35, column: 13)
!49 = !DILocation(line: 35, column: 27, scope: !48)
!50 = !DILocation(line: 35, column: 25, scope: !48)
!51 = !DILocation(line: 35, column: 35, scope: !48)
!52 = !DILocation(line: 35, column: 33, scope: !48)
!53 = !DILocation(line: 36, column: 27, scope: !54)
!54 = distinct !DILexicalBlock(scope: !48, file: !6, line: 35, column: 42)
!55 = !DILocation(line: 36, column: 41, scope: !54)
!56 = !DILocation(line: 36, column: 39, scope: !54)
!57 = !DILocation(line: 36, column: 25, scope: !54)
!58 = !DILocation(line: 38, column: 27, scope: !59)
!59 = distinct !DILexicalBlock(scope: !48, file: !6, line: 37, column: 16)
!60 = !DILocation(line: 38, column: 25, scope: !59)
!61 = !DILocation(line: 40, column: 13, scope: !62)
!62 = distinct !DILexicalBlock(scope: !42, file: !6, line: 40, column: 13)
!63 = !DILocation(line: 40, column: 27, scope: !62)
!64 = !DILocation(line: 40, column: 25, scope: !62)
!65 = !DILocation(line: 41, column: 26, scope: !66)
!66 = distinct !DILexicalBlock(scope: !62, file: !6, line: 40, column: 39)
!67 = !DILocation(line: 41, column: 24, scope: !66)
!68 = !DILocation(line: 33, column: 31, scope: !38)
!69 = !DILocation(line: 46, column: 14, scope: !12)
!70 = !DILocation(line: 46, column: 12, scope: !12)
!71 = !DILocation(line: 48, column: 5, scope: !12)
!72 = !DILocation(line: 50, column: 5, scope: !12)
!73 = !DILocation(line: 51, column: 1, scope: !12)
!74 = !DILocalVariable(name: "argc", arg: 1, scope: !75, file: !6, line: 25, type: !7)
!75 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !76, retainedNodes: !4)
!76 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !77, splitDebugInlining: false, nameTableKind: None)
!77 = !{!78}
!78 = !DIGlobalVariableExpression(var: !79, expr: !DIExpression())
!79 = distinct !DIGlobalVariable(name: "result", scope: !76, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!80 = !DILocalVariable(name: "argv", arg: 2, scope: !75, file: !6, line: 25, type: !15)

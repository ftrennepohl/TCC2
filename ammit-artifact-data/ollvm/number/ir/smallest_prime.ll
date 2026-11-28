; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_prime(i32 %n) #0 !dbg !12 {
entry:
  %cmp9.reg2mem = alloca i1
  %cmp7.reg2mem = alloca i1
  %cmp1.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %i.reg2mem = alloca i32*
  %n.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem54 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, 1313999786
  %3 = sub i32 %2, 1
  %4 = add i32 %3, 1313999786
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem54
  %switchVar = alloca i32
  store i32 1934978989, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar53 = load i32, i32* %switchVar
  switch i32 %switchVar53, label %switchDefault [
    i32 1934978989, label %first
    i32 331988792, label %originalBB
    i32 -1737802262, label %originalBBpart2
    i32 -1378654950, label %if.then
    i32 -71625484, label %originalBB12
    i32 -2018088074, label %originalBBpart214
    i32 -2144362093, label %if.end
    i32 1288210445, label %originalBB16
    i32 -2018345682, label %originalBBpart218
    i32 -883785774, label %if.then2
    i32 -496356729, label %if.end3
    i32 1344708036, label %if.then5
    i32 -418554666, label %if.end6
    i32 1311973762, label %originalBB20
    i32 1059262082, label %originalBBpart222
    i32 1630938043, label %for.cond
    i32 1889590027, label %originalBB24
    i32 -1364725544, label %originalBBpart234
    i32 832196934, label %for.body
    i32 -1150672725, label %originalBB36
    i32 -151723795, label %originalBBpart243
    i32 -1502795191, label %if.then10
    i32 907829289, label %originalBB45
    i32 -580677502, label %originalBBpart247
    i32 1434667886, label %if.end11
    i32 -247626664, label %originalBB49
    i32 43378079, label %originalBBpart251
    i32 -134520598, label %for.inc
    i32 1321923856, label %for.end
    i32 1654056180, label %return
    i32 1943260232, label %originalBBalteredBB
    i32 305456673, label %originalBB12alteredBB
    i32 645326644, label %originalBB16alteredBB
    i32 -247423612, label %originalBB20alteredBB
    i32 -904980907, label %originalBB24alteredBB
    i32 -1847634067, label %originalBB36alteredBB
    i32 -1358787791, label %originalBB45alteredBB
    i32 -1142414564, label %originalBB49alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload55 = load volatile i1, i1* %.reg2mem54
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload55, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, true
  %16 = and i1 %.reload55, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload55
  %26 = select i1 %24, i32 331988792, i32 1943260232
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %n.addr = alloca i32, align 4
  store i32* %n.addr, i32** %n.addr.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %n.addr.reload70 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %n, i32* %n.addr.reload70, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %n.addr.reload69 = load volatile i32*, i32** %n.addr.reg2mem
  %27 = load i32, i32* %n.addr.reload69, align 4, !dbg !17
  %cmp = icmp sle i32 %27, 1, !dbg !19
  store i1 %cmp, i1* %cmp.reg2mem
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = add i32 %28, 862321294
  %31 = sub i32 %30, 1
  %32 = sub i32 %31, 862321294
  %33 = sub i32 %28, 1
  %34 = mul i32 %28, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %29, 10
  %38 = xor i1 %36, true
  %39 = xor i1 %37, true
  %40 = xor i1 true, true
  %41 = and i1 %38, true
  %42 = and i1 %36, %40
  %43 = and i1 %39, true
  %44 = and i1 %37, %40
  %45 = or i1 %41, %42
  %46 = or i1 %43, %44
  %47 = xor i1 %45, %46
  %48 = or i1 %38, %39
  %49 = xor i1 %48, true
  %50 = or i1 true, %40
  %51 = and i1 %49, %50
  %52 = or i1 %47, %51
  %53 = or i1 %36, %37
  %54 = select i1 %52, i32 -1737802262, i32 1943260232
  store i32 %54, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %55 = select i1 %cmp.reload, i32 -1378654950, i32 -2144362093
  store i32 %55, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %56 = load i32, i32* @x
  %57 = load i32, i32* @y
  %58 = sub i32 0, 1
  %59 = add i32 %56, %58
  %60 = sub i32 %56, 1
  %61 = mul i32 %56, %59
  %62 = urem i32 %61, 2
  %63 = icmp eq i32 %62, 0
  %64 = icmp slt i32 %57, 10
  %65 = xor i1 %63, true
  %66 = xor i1 %64, true
  %67 = xor i1 true, true
  %68 = and i1 %65, true
  %69 = and i1 %63, %67
  %70 = and i1 %66, true
  %71 = and i1 %64, %67
  %72 = or i1 %68, %69
  %73 = or i1 %70, %71
  %74 = xor i1 %72, %73
  %75 = or i1 %65, %66
  %76 = xor i1 %75, true
  %77 = or i1 true, %67
  %78 = and i1 %76, %77
  %79 = or i1 %74, %78
  %80 = or i1 %63, %64
  %81 = select i1 %79, i32 -71625484, i32 305456673
  store i32 %81, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  %retval.reload62 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload62, align 4, !dbg !20
  %82 = load i32, i32* @x
  %83 = load i32, i32* @y
  %84 = add i32 %82, -484662494
  %85 = sub i32 %84, 1
  %86 = sub i32 %85, -484662494
  %87 = sub i32 %82, 1
  %88 = mul i32 %82, %86
  %89 = urem i32 %88, 2
  %90 = icmp eq i32 %89, 0
  %91 = icmp slt i32 %83, 10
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
  %108 = select i1 %106, i32 -2018088074, i32 305456673
  store i32 %108, i32* %switchVar
  br label %loopEnd

originalBBpart214:                                ; preds = %loopEntry
  store i32 1654056180, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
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
  %122 = select i1 %120, i32 1288210445, i32 645326644
  store i32 %122, i32* %switchVar
  br label %loopEnd

originalBB16:                                     ; preds = %loopEntry
  %n.addr.reload68 = load volatile i32*, i32** %n.addr.reg2mem
  %123 = load i32, i32* %n.addr.reload68, align 4, !dbg !22
  %cmp1 = icmp eq i32 %123, 2, !dbg !24
  store i1 %cmp1, i1* %cmp1.reg2mem
  %124 = load i32, i32* @x
  %125 = load i32, i32* @y
  %126 = add i32 %124, 731221361
  %127 = sub i32 %126, 1
  %128 = sub i32 %127, 731221361
  %129 = sub i32 %124, 1
  %130 = mul i32 %124, %128
  %131 = urem i32 %130, 2
  %132 = icmp eq i32 %131, 0
  %133 = icmp slt i32 %125, 10
  %134 = xor i1 %132, true
  %135 = xor i1 %133, true
  %136 = xor i1 false, true
  %137 = and i1 %134, false
  %138 = and i1 %132, %136
  %139 = and i1 %135, false
  %140 = and i1 %133, %136
  %141 = or i1 %137, %138
  %142 = or i1 %139, %140
  %143 = xor i1 %141, %142
  %144 = or i1 %134, %135
  %145 = xor i1 %144, true
  %146 = or i1 false, %136
  %147 = and i1 %145, %146
  %148 = or i1 %143, %147
  %149 = or i1 %132, %133
  %150 = select i1 %148, i32 -2018345682, i32 645326644
  store i32 %150, i32* %switchVar
  br label %loopEnd

originalBBpart218:                                ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %151 = select i1 %cmp1.reload, i32 -883785774, i32 -496356729
  store i32 %151, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  %retval.reload61 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload61, align 4, !dbg !25
  store i32 1654056180, i32* %switchVar
  br label %loopEnd

if.end3:                                          ; preds = %loopEntry
  %n.addr.reload67 = load volatile i32*, i32** %n.addr.reg2mem
  %152 = load i32, i32* %n.addr.reload67, align 4, !dbg !27
  %rem = srem i32 %152, 2, !dbg !29
  %cmp4 = icmp eq i32 %rem, 0, !dbg !30
  %153 = select i1 %cmp4, i32 1344708036, i32 -418554666
  store i32 %153, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %retval.reload60 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload60, align 4, !dbg !31
  store i32 1654056180, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !33, metadata !DIExpression()), !dbg !35
  %154 = load i32, i32* @x
  %155 = load i32, i32* @y
  %156 = sub i32 0, 1
  %157 = add i32 %154, %156
  %158 = sub i32 %154, 1
  %159 = mul i32 %154, %157
  %160 = urem i32 %159, 2
  %161 = icmp eq i32 %160, 0
  %162 = icmp slt i32 %155, 10
  %163 = xor i1 %161, true
  %164 = xor i1 %162, true
  %165 = xor i1 true, true
  %166 = and i1 %163, true
  %167 = and i1 %161, %165
  %168 = and i1 %164, true
  %169 = and i1 %162, %165
  %170 = or i1 %166, %167
  %171 = or i1 %168, %169
  %172 = xor i1 %170, %171
  %173 = or i1 %163, %164
  %174 = xor i1 %173, true
  %175 = or i1 true, %165
  %176 = and i1 %174, %175
  %177 = or i1 %172, %176
  %178 = or i1 %161, %162
  %179 = select i1 %177, i32 1311973762, i32 -247423612
  store i32 %179, i32* %switchVar
  br label %loopEnd

originalBB20:                                     ; preds = %loopEntry
  %i.reload79 = load volatile i32*, i32** %i.reg2mem
  store i32 3, i32* %i.reload79, align 4, !dbg !35
  %180 = load i32, i32* @x
  %181 = load i32, i32* @y
  %182 = sub i32 0, 1
  %183 = add i32 %180, %182
  %184 = sub i32 %180, 1
  %185 = mul i32 %180, %183
  %186 = urem i32 %185, 2
  %187 = icmp eq i32 %186, 0
  %188 = icmp slt i32 %181, 10
  %189 = and i1 %187, %188
  %190 = xor i1 %187, %188
  %191 = or i1 %189, %190
  %192 = or i1 %187, %188
  %193 = select i1 %191, i32 1059262082, i32 -247423612
  store i32 %193, i32* %switchVar
  br label %loopEnd

originalBBpart222:                                ; preds = %loopEntry
  store i32 1630938043, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %194 = load i32, i32* @x
  %195 = load i32, i32* @y
  %196 = add i32 %194, -1859526164
  %197 = sub i32 %196, 1
  %198 = sub i32 %197, -1859526164
  %199 = sub i32 %194, 1
  %200 = mul i32 %194, %198
  %201 = urem i32 %200, 2
  %202 = icmp eq i32 %201, 0
  %203 = icmp slt i32 %195, 10
  %204 = and i1 %202, %203
  %205 = xor i1 %202, %203
  %206 = or i1 %204, %205
  %207 = or i1 %202, %203
  %208 = select i1 %206, i32 1889590027, i32 -904980907
  store i32 %208, i32* %switchVar
  br label %loopEnd

originalBB24:                                     ; preds = %loopEntry
  %i.reload78 = load volatile i32*, i32** %i.reg2mem
  %209 = load i32, i32* %i.reload78, align 4, !dbg !36
  %i.reload77 = load volatile i32*, i32** %i.reg2mem
  %210 = load i32, i32* %i.reload77, align 4, !dbg !38
  %mul = mul nsw i32 %209, %210, !dbg !39
  %n.addr.reload66 = load volatile i32*, i32** %n.addr.reg2mem
  %211 = load i32, i32* %n.addr.reload66, align 4, !dbg !40
  %cmp7 = icmp sle i32 %mul, %211, !dbg !41
  store i1 %cmp7, i1* %cmp7.reg2mem
  %212 = load i32, i32* @x
  %213 = load i32, i32* @y
  %214 = sub i32 %212, -622525013
  %215 = sub i32 %214, 1
  %216 = add i32 %215, -622525013
  %217 = sub i32 %212, 1
  %218 = mul i32 %212, %216
  %219 = urem i32 %218, 2
  %220 = icmp eq i32 %219, 0
  %221 = icmp slt i32 %213, 10
  %222 = xor i1 %220, true
  %223 = xor i1 %221, true
  %224 = xor i1 true, true
  %225 = and i1 %222, true
  %226 = and i1 %220, %224
  %227 = and i1 %223, true
  %228 = and i1 %221, %224
  %229 = or i1 %225, %226
  %230 = or i1 %227, %228
  %231 = xor i1 %229, %230
  %232 = or i1 %222, %223
  %233 = xor i1 %232, true
  %234 = or i1 true, %224
  %235 = and i1 %233, %234
  %236 = or i1 %231, %235
  %237 = or i1 %220, %221
  %238 = select i1 %236, i32 -1364725544, i32 -904980907
  store i32 %238, i32* %switchVar
  br label %loopEnd

originalBBpart234:                                ; preds = %loopEntry
  %cmp7.reload = load volatile i1, i1* %cmp7.reg2mem
  %239 = select i1 %cmp7.reload, i32 832196934, i32 1321923856
  store i32 %239, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %240 = load i32, i32* @x
  %241 = load i32, i32* @y
  %242 = add i32 %240, 1190249702
  %243 = sub i32 %242, 1
  %244 = sub i32 %243, 1190249702
  %245 = sub i32 %240, 1
  %246 = mul i32 %240, %244
  %247 = urem i32 %246, 2
  %248 = icmp eq i32 %247, 0
  %249 = icmp slt i32 %241, 10
  %250 = and i1 %248, %249
  %251 = xor i1 %248, %249
  %252 = or i1 %250, %251
  %253 = or i1 %248, %249
  %254 = select i1 %252, i32 -1150672725, i32 -1847634067
  store i32 %254, i32* %switchVar
  br label %loopEnd

originalBB36:                                     ; preds = %loopEntry
  %n.addr.reload65 = load volatile i32*, i32** %n.addr.reg2mem
  %255 = load i32, i32* %n.addr.reload65, align 4, !dbg !42
  %i.reload76 = load volatile i32*, i32** %i.reg2mem
  %256 = load i32, i32* %i.reload76, align 4, !dbg !45
  %rem8 = srem i32 %255, %256, !dbg !46
  %cmp9 = icmp eq i32 %rem8, 0, !dbg !47
  store i1 %cmp9, i1* %cmp9.reg2mem
  %257 = load i32, i32* @x
  %258 = load i32, i32* @y
  %259 = sub i32 0, 1
  %260 = add i32 %257, %259
  %261 = sub i32 %257, 1
  %262 = mul i32 %257, %260
  %263 = urem i32 %262, 2
  %264 = icmp eq i32 %263, 0
  %265 = icmp slt i32 %258, 10
  %266 = and i1 %264, %265
  %267 = xor i1 %264, %265
  %268 = or i1 %266, %267
  %269 = or i1 %264, %265
  %270 = select i1 %268, i32 -151723795, i32 -1847634067
  store i32 %270, i32* %switchVar
  br label %loopEnd

originalBBpart243:                                ; preds = %loopEntry
  %cmp9.reload = load volatile i1, i1* %cmp9.reg2mem
  %271 = select i1 %cmp9.reload, i32 -1502795191, i32 1434667886
  store i32 %271, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  %272 = load i32, i32* @x
  %273 = load i32, i32* @y
  %274 = sub i32 0, 1
  %275 = add i32 %272, %274
  %276 = sub i32 %272, 1
  %277 = mul i32 %272, %275
  %278 = urem i32 %277, 2
  %279 = icmp eq i32 %278, 0
  %280 = icmp slt i32 %273, 10
  %281 = xor i1 %279, true
  %282 = xor i1 %280, true
  %283 = xor i1 true, true
  %284 = and i1 %281, true
  %285 = and i1 %279, %283
  %286 = and i1 %282, true
  %287 = and i1 %280, %283
  %288 = or i1 %284, %285
  %289 = or i1 %286, %287
  %290 = xor i1 %288, %289
  %291 = or i1 %281, %282
  %292 = xor i1 %291, true
  %293 = or i1 true, %283
  %294 = and i1 %292, %293
  %295 = or i1 %290, %294
  %296 = or i1 %279, %280
  %297 = select i1 %295, i32 907829289, i32 -1358787791
  store i32 %297, i32* %switchVar
  br label %loopEnd

originalBB45:                                     ; preds = %loopEntry
  %retval.reload59 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload59, align 4, !dbg !48
  %298 = load i32, i32* @x
  %299 = load i32, i32* @y
  %300 = sub i32 0, 1
  %301 = add i32 %298, %300
  %302 = sub i32 %298, 1
  %303 = mul i32 %298, %301
  %304 = urem i32 %303, 2
  %305 = icmp eq i32 %304, 0
  %306 = icmp slt i32 %299, 10
  %307 = xor i1 %305, true
  %308 = xor i1 %306, true
  %309 = xor i1 true, true
  %310 = and i1 %307, true
  %311 = and i1 %305, %309
  %312 = and i1 %308, true
  %313 = and i1 %306, %309
  %314 = or i1 %310, %311
  %315 = or i1 %312, %313
  %316 = xor i1 %314, %315
  %317 = or i1 %307, %308
  %318 = xor i1 %317, true
  %319 = or i1 true, %309
  %320 = and i1 %318, %319
  %321 = or i1 %316, %320
  %322 = or i1 %305, %306
  %323 = select i1 %321, i32 -580677502, i32 -1358787791
  store i32 %323, i32* %switchVar
  br label %loopEnd

originalBBpart247:                                ; preds = %loopEntry
  store i32 1654056180, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  %324 = load i32, i32* @x
  %325 = load i32, i32* @y
  %326 = sub i32 %324, 443513358
  %327 = sub i32 %326, 1
  %328 = add i32 %327, 443513358
  %329 = sub i32 %324, 1
  %330 = mul i32 %324, %328
  %331 = urem i32 %330, 2
  %332 = icmp eq i32 %331, 0
  %333 = icmp slt i32 %325, 10
  %334 = xor i1 %332, true
  %335 = xor i1 %333, true
  %336 = xor i1 true, true
  %337 = and i1 %334, true
  %338 = and i1 %332, %336
  %339 = and i1 %335, true
  %340 = and i1 %333, %336
  %341 = or i1 %337, %338
  %342 = or i1 %339, %340
  %343 = xor i1 %341, %342
  %344 = or i1 %334, %335
  %345 = xor i1 %344, true
  %346 = or i1 true, %336
  %347 = and i1 %345, %346
  %348 = or i1 %343, %347
  %349 = or i1 %332, %333
  %350 = select i1 %348, i32 -247626664, i32 -1142414564
  store i32 %350, i32* %switchVar
  br label %loopEnd

originalBB49:                                     ; preds = %loopEntry
  %351 = load i32, i32* @x
  %352 = load i32, i32* @y
  %353 = sub i32 0, 1
  %354 = add i32 %351, %353
  %355 = sub i32 %351, 1
  %356 = mul i32 %351, %354
  %357 = urem i32 %356, 2
  %358 = icmp eq i32 %357, 0
  %359 = icmp slt i32 %352, 10
  %360 = and i1 %358, %359
  %361 = xor i1 %358, %359
  %362 = or i1 %360, %361
  %363 = or i1 %358, %359
  %364 = select i1 %362, i32 43378079, i32 -1142414564
  store i32 %364, i32* %switchVar
  br label %loopEnd

originalBBpart251:                                ; preds = %loopEntry
  store i32 -134520598, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload75 = load volatile i32*, i32** %i.reg2mem
  %365 = load i32, i32* %i.reload75, align 4, !dbg !50
  %366 = sub i32 %365, -583384313
  %367 = add i32 %366, 2
  %368 = add i32 %367, -583384313
  %add = add nsw i32 %365, 2, !dbg !50
  %i.reload74 = load volatile i32*, i32** %i.reg2mem
  store i32 %368, i32* %i.reload74, align 4, !dbg !50
  store i32 1630938043, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %retval.reload58 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload58, align 4, !dbg !51
  store i32 1654056180, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload57 = load volatile i32*, i32** %retval.reg2mem
  %369 = load i32, i32* %retval.reload57, align 4, !dbg !52
  ret i32 %369, !dbg !52

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %n.addralteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !53, metadata !DIExpression()), !dbg !16
  %370 = load i32, i32* %n.addralteredBB, align 4, !dbg !17
  %cmpalteredBB = icmp sle i32 %370, 1, !dbg !19
  store i32 331988792, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  %retval.reload56 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload56, align 4, !dbg !20
  store i32 -71625484, i32* %switchVar
  br label %loopEnd

originalBB16alteredBB:                            ; preds = %loopEntry
  %n.addr.reload64 = load volatile i32*, i32** %n.addr.reg2mem
  %371 = load i32, i32* %n.addr.reload64, align 4, !dbg !22
  %cmp1alteredBB = icmp eq i32 %371, 2, !dbg !24
  store i32 1288210445, i32* %switchVar
  br label %loopEnd

originalBB20alteredBB:                            ; preds = %loopEntry
  %i.reload73 = load volatile i32*, i32** %i.reg2mem
  store i32 3, i32* %i.reload73, align 4, !dbg !35
  store i32 1311973762, i32* %switchVar
  br label %loopEnd

originalBB24alteredBB:                            ; preds = %loopEntry
  %i.reload72 = load volatile i32*, i32** %i.reg2mem
  %372 = load i32, i32* %i.reload72, align 4, !dbg !36
  %i.reload71 = load volatile i32*, i32** %i.reg2mem
  %373 = load i32, i32* %i.reload71, align 4, !dbg !38
  %374 = sub i32 0, %373
  %375 = add i32 %372, %374
  %_ = sub i32 %372, %373
  %gen = mul i32 %375, %373
  %376 = sub i32 0, %372
  %377 = add i32 0, %376
  %_25 = sub i32 0, %372
  %378 = add i32 %377, -1857973595
  %379 = add i32 %378, %373
  %380 = sub i32 %379, -1857973595
  %gen26 = add i32 %377, %373
  %381 = sub i32 0, %372
  %382 = add i32 0, %381
  %_27 = sub i32 0, %372
  %383 = sub i32 0, %373
  %384 = sub i32 %382, %383
  %gen28 = add i32 %382, %373
  %385 = add i32 0, 1800741486
  %386 = sub i32 %385, %372
  %387 = sub i32 %386, 1800741486
  %_29 = sub i32 0, %372
  %388 = sub i32 %387, -2056834881
  %389 = add i32 %388, %373
  %390 = add i32 %389, -2056834881
  %gen30 = add i32 %387, %373
  %391 = sub i32 %372, -2125980584
  %392 = sub i32 %391, %373
  %393 = add i32 %392, -2125980584
  %_31 = sub i32 %372, %373
  %gen32 = mul i32 %393, %373
  %mulalteredBB = mul nsw i32 %372, %373, !dbg !39
  %n.addr.reload63 = load volatile i32*, i32** %n.addr.reg2mem
  %394 = load i32, i32* %n.addr.reload63, align 4, !dbg !40
  %cmp7alteredBB = icmp sle i32 %mulalteredBB, %394, !dbg !41
  store i32 1889590027, i32* %switchVar
  br label %loopEnd

originalBB36alteredBB:                            ; preds = %loopEntry
  %n.addr.reload = load volatile i32*, i32** %n.addr.reg2mem
  %395 = load i32, i32* %n.addr.reload, align 4, !dbg !42
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %396 = load i32, i32* %i.reload, align 4, !dbg !45
  %_37 = shl i32 %395, %396
  %397 = sub i32 0, %395
  %398 = add i32 0, %397
  %_38 = sub i32 0, %395
  %399 = sub i32 %398, -1234634290
  %400 = add i32 %399, %396
  %401 = add i32 %400, -1234634290
  %gen39 = add i32 %398, %396
  %402 = sub i32 0, %395
  %403 = add i32 0, %402
  %_40 = sub i32 0, %395
  %404 = sub i32 0, %403
  %405 = sub i32 0, %396
  %406 = add i32 %404, %405
  %407 = sub i32 0, %406
  %gen41 = add i32 %403, %396
  %rem8alteredBB = srem i32 %395, %396, !dbg !46
  %cmp9alteredBB = icmp eq i32 %rem8alteredBB, 0, !dbg !47
  store i32 -1150672725, i32* %switchVar
  br label %loopEnd

originalBB45alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload, align 4, !dbg !48
  store i32 907829289, i32* %switchVar
  br label %loopEnd

originalBB49alteredBB:                            ; preds = %loopEntry
  store i32 -247626664, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB49alteredBB, %originalBB45alteredBB, %originalBB36alteredBB, %originalBB24alteredBB, %originalBB20alteredBB, %originalBB16alteredBB, %originalBB12alteredBB, %originalBBalteredBB, %for.end, %for.inc, %originalBBpart251, %originalBB49, %if.end11, %originalBBpart247, %originalBB45, %if.then10, %originalBBpart243, %originalBB36, %for.body, %originalBBpart234, %originalBB24, %for.cond, %originalBBpart222, %originalBB20, %if.end6, %if.then5, %if.end3, %if.then2, %originalBBpart218, %originalBB16, %if.end, %originalBBpart214, %originalBB12, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !59 {
entry:
  %cmp5.reg2mem = alloca i1
  %cmp1.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %found.reg2mem = alloca i32*
  %smallest_prime.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem40 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = add i32 %0, 821395572
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, 821395572
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem40
  %switchVar = alloca i32
  store i32 -615302448, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar39 = load i32, i32* %switchVar
  switch i32 %switchVar39, label %switchDefault [
    i32 -615302448, label %first
    i32 -472682437, label %originalBB
    i32 -99712614, label %originalBBpart2
    i32 -665706495, label %if.then
    i32 810854169, label %originalBB13
    i32 -154789405, label %originalBBpart215
    i32 -204980303, label %if.end
    i32 2033715290, label %for.cond
    i32 1740563194, label %originalBB17
    i32 -1681873634, label %originalBBpart219
    i32 137955593, label %for.body
    i32 1275079429, label %if.then3
    i32 1050522019, label %lor.lhs.false
    i32 972696937, label %originalBB21
    i32 -1776575669, label %originalBBpart223
    i32 -2018967186, label %if.then6
    i32 -2112572346, label %originalBB25
    i32 454326744, label %originalBBpart227
    i32 88301572, label %if.end7
    i32 -1193610039, label %if.end8
    i32 1966043911, label %for.inc
    i32 1770368115, label %originalBB29
    i32 -2066957331, label %originalBBpart237
    i32 -829689722, label %for.end
    i32 -1393091416, label %if.then10
    i32 -544051284, label %if.else
    i32 440364503, label %if.end11
    i32 1460573275, label %return
    i32 -144450577, label %originalBBalteredBB
    i32 -1001732775, label %originalBB13alteredBB
    i32 -1920814048, label %originalBB17alteredBB
    i32 392737575, label %originalBB21alteredBB
    i32 1130095024, label %originalBB25alteredBB
    i32 1385431963, label %originalBB29alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload41 = load volatile i1, i1* %.reg2mem40
  %10 = and i1 %.reload, %.reload41
  %11 = xor i1 %.reload, %.reload41
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload41
  %14 = select i1 %12, i32 -472682437, i32 -144450577
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %smallest_prime = alloca i32, align 4
  store i32* %smallest_prime, i32** %smallest_prime.reg2mem
  %found = alloca i32, align 4
  store i32* %found, i32** %found.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %retval.reload45 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload45, align 4
  %argc.addr.reload48 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload48, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !65, metadata !DIExpression()), !dbg !66
  %argv.addr.reload49 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload49, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !67, metadata !DIExpression()), !dbg !68
  %argc.addr.reload47 = load volatile i32*, i32** %argc.addr.reg2mem
  %15 = load i32, i32* %argc.addr.reload47, align 4, !dbg !69
  %cmp = icmp sle i32 %15, 1, !dbg !71
  store i1 %cmp, i1* %cmp.reg2mem
  %16 = load i32, i32* @x.1
  %17 = load i32, i32* @y.2
  %18 = sub i32 0, 1
  %19 = add i32 %16, %18
  %20 = sub i32 %16, 1
  %21 = mul i32 %16, %19
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %17, 10
  %25 = and i1 %23, %24
  %26 = xor i1 %23, %24
  %27 = or i1 %25, %26
  %28 = or i1 %23, %24
  %29 = select i1 %27, i32 -99712614, i32 -144450577
  store i32 %29, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %30 = select i1 %cmp.reload, i32 -665706495, i32 -204980303
  store i32 %30, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %31 = load i32, i32* @x.1
  %32 = load i32, i32* @y.2
  %33 = add i32 %31, 1909875460
  %34 = sub i32 %33, 1
  %35 = sub i32 %34, 1909875460
  %36 = sub i32 %31, 1
  %37 = mul i32 %31, %35
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %32, 10
  %41 = and i1 %39, %40
  %42 = xor i1 %39, %40
  %43 = or i1 %41, %42
  %44 = or i1 %39, %40
  %45 = select i1 %43, i32 810854169, i32 -1001732775
  store i32 %45, i32* %switchVar
  br label %loopEnd

originalBB13:                                     ; preds = %loopEntry
  %retval.reload44 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload44, align 4, !dbg !72
  %46 = load i32, i32* @x.1
  %47 = load i32, i32* @y.2
  %48 = sub i32 0, 1
  %49 = add i32 %46, %48
  %50 = sub i32 %46, 1
  %51 = mul i32 %46, %49
  %52 = urem i32 %51, 2
  %53 = icmp eq i32 %52, 0
  %54 = icmp slt i32 %47, 10
  %55 = xor i1 %53, true
  %56 = xor i1 %54, true
  %57 = xor i1 false, true
  %58 = and i1 %55, false
  %59 = and i1 %53, %57
  %60 = and i1 %56, false
  %61 = and i1 %54, %57
  %62 = or i1 %58, %59
  %63 = or i1 %60, %61
  %64 = xor i1 %62, %63
  %65 = or i1 %55, %56
  %66 = xor i1 %65, true
  %67 = or i1 false, %57
  %68 = and i1 %66, %67
  %69 = or i1 %64, %68
  %70 = or i1 %53, %54
  %71 = select i1 %69, i32 -154789405, i32 -1001732775
  store i32 %71, i32* %switchVar
  br label %loopEnd

originalBBpart215:                                ; preds = %loopEntry
  store i32 1460573275, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %smallest_prime, metadata !74, metadata !DIExpression()), !dbg !75
  %smallest_prime.reload54 = load volatile i32*, i32** %smallest_prime.reg2mem
  store i32 0, i32* %smallest_prime.reload54, align 4, !dbg !75
  call void @llvm.dbg.declare(metadata i32* %found, metadata !76, metadata !DIExpression()), !dbg !77
  %found.reload58 = load volatile i32*, i32** %found.reg2mem
  store i32 0, i32* %found.reload58, align 4, !dbg !77
  call void @llvm.dbg.declare(metadata i32* %i, metadata !78, metadata !DIExpression()), !dbg !80
  %i.reload65 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload65, align 4, !dbg !80
  store i32 2033715290, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %72 = load i32, i32* @x.1
  %73 = load i32, i32* @y.2
  %74 = add i32 %72, -1786786126
  %75 = sub i32 %74, 1
  %76 = sub i32 %75, -1786786126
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
  %98 = select i1 %96, i32 1740563194, i32 -1920814048
  store i32 %98, i32* %switchVar
  br label %loopEnd

originalBB17:                                     ; preds = %loopEntry
  %i.reload64 = load volatile i32*, i32** %i.reg2mem
  %99 = load i32, i32* %i.reload64, align 4, !dbg !81
  %argc.addr.reload46 = load volatile i32*, i32** %argc.addr.reg2mem
  %100 = load i32, i32* %argc.addr.reload46, align 4, !dbg !83
  %cmp1 = icmp slt i32 %99, %100, !dbg !84
  store i1 %cmp1, i1* %cmp1.reg2mem
  %101 = load i32, i32* @x.1
  %102 = load i32, i32* @y.2
  %103 = sub i32 %101, -1666997610
  %104 = sub i32 %103, 1
  %105 = add i32 %104, -1666997610
  %106 = sub i32 %101, 1
  %107 = mul i32 %101, %105
  %108 = urem i32 %107, 2
  %109 = icmp eq i32 %108, 0
  %110 = icmp slt i32 %102, 10
  %111 = xor i1 %109, true
  %112 = xor i1 %110, true
  %113 = xor i1 true, true
  %114 = and i1 %111, true
  %115 = and i1 %109, %113
  %116 = and i1 %112, true
  %117 = and i1 %110, %113
  %118 = or i1 %114, %115
  %119 = or i1 %116, %117
  %120 = xor i1 %118, %119
  %121 = or i1 %111, %112
  %122 = xor i1 %121, true
  %123 = or i1 true, %113
  %124 = and i1 %122, %123
  %125 = or i1 %120, %124
  %126 = or i1 %109, %110
  %127 = select i1 %125, i32 -1681873634, i32 -1920814048
  store i32 %127, i32* %switchVar
  br label %loopEnd

originalBBpart219:                                ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %128 = select i1 %cmp1.reload, i32 137955593, i32 -829689722
  store i32 %128, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !85, metadata !DIExpression()), !dbg !87
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %129 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !88
  %i.reload63 = load volatile i32*, i32** %i.reg2mem
  %130 = load i32, i32* %i.reload63, align 4, !dbg !89
  %idxprom = sext i32 %130 to i64, !dbg !88
  %arrayidx = getelementptr inbounds i8*, i8** %129, i64 %idxprom, !dbg !88
  %131 = load i8*, i8** %arrayidx, align 8, !dbg !88
  %call = call i32 @atoi(i8* %131), !dbg !90
  %value.reload70 = load volatile i32*, i32** %value.reg2mem
  store i32 %call, i32* %value.reload70, align 4, !dbg !87
  %value.reload69 = load volatile i32*, i32** %value.reg2mem
  %132 = load i32, i32* %value.reload69, align 4, !dbg !91
  %call2 = call i32 @is_prime(i32 %132), !dbg !93
  %tobool = icmp ne i32 %call2, 0, !dbg !93
  %133 = select i1 %tobool, i32 1275079429, i32 -1193610039
  store i32 %133, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %found.reload57 = load volatile i32*, i32** %found.reg2mem
  %134 = load i32, i32* %found.reload57, align 4, !dbg !94
  %tobool4 = icmp ne i32 %134, 0, !dbg !94
  %135 = select i1 %tobool4, i32 1050522019, i32 -2018967186
  store i32 %135, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %136 = load i32, i32* @x.1
  %137 = load i32, i32* @y.2
  %138 = add i32 %136, 756834450
  %139 = sub i32 %138, 1
  %140 = sub i32 %139, 756834450
  %141 = sub i32 %136, 1
  %142 = mul i32 %136, %140
  %143 = urem i32 %142, 2
  %144 = icmp eq i32 %143, 0
  %145 = icmp slt i32 %137, 10
  %146 = and i1 %144, %145
  %147 = xor i1 %144, %145
  %148 = or i1 %146, %147
  %149 = or i1 %144, %145
  %150 = select i1 %148, i32 972696937, i32 392737575
  store i32 %150, i32* %switchVar
  br label %loopEnd

originalBB21:                                     ; preds = %loopEntry
  %value.reload68 = load volatile i32*, i32** %value.reg2mem
  %151 = load i32, i32* %value.reload68, align 4, !dbg !97
  %smallest_prime.reload53 = load volatile i32*, i32** %smallest_prime.reg2mem
  %152 = load i32, i32* %smallest_prime.reload53, align 4, !dbg !98
  %cmp5 = icmp slt i32 %151, %152, !dbg !99
  store i1 %cmp5, i1* %cmp5.reg2mem
  %153 = load i32, i32* @x.1
  %154 = load i32, i32* @y.2
  %155 = sub i32 %153, 277279065
  %156 = sub i32 %155, 1
  %157 = add i32 %156, 277279065
  %158 = sub i32 %153, 1
  %159 = mul i32 %153, %157
  %160 = urem i32 %159, 2
  %161 = icmp eq i32 %160, 0
  %162 = icmp slt i32 %154, 10
  %163 = and i1 %161, %162
  %164 = xor i1 %161, %162
  %165 = or i1 %163, %164
  %166 = or i1 %161, %162
  %167 = select i1 %165, i32 -1776575669, i32 392737575
  store i32 %167, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  %cmp5.reload = load volatile i1, i1* %cmp5.reg2mem
  %168 = select i1 %cmp5.reload, i32 -2018967186, i32 88301572
  store i32 %168, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  %169 = load i32, i32* @x.1
  %170 = load i32, i32* @y.2
  %171 = add i32 %169, -2144879471
  %172 = sub i32 %171, 1
  %173 = sub i32 %172, -2144879471
  %174 = sub i32 %169, 1
  %175 = mul i32 %169, %173
  %176 = urem i32 %175, 2
  %177 = icmp eq i32 %176, 0
  %178 = icmp slt i32 %170, 10
  %179 = and i1 %177, %178
  %180 = xor i1 %177, %178
  %181 = or i1 %179, %180
  %182 = or i1 %177, %178
  %183 = select i1 %181, i32 -2112572346, i32 1130095024
  store i32 %183, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  %value.reload67 = load volatile i32*, i32** %value.reg2mem
  %184 = load i32, i32* %value.reload67, align 4, !dbg !100
  %smallest_prime.reload52 = load volatile i32*, i32** %smallest_prime.reg2mem
  store i32 %184, i32* %smallest_prime.reload52, align 4, !dbg !102
  %found.reload56 = load volatile i32*, i32** %found.reg2mem
  store i32 1, i32* %found.reload56, align 4, !dbg !103
  %185 = load i32, i32* @x.1
  %186 = load i32, i32* @y.2
  %187 = add i32 %185, -1254068874
  %188 = sub i32 %187, 1
  %189 = sub i32 %188, -1254068874
  %190 = sub i32 %185, 1
  %191 = mul i32 %185, %189
  %192 = urem i32 %191, 2
  %193 = icmp eq i32 %192, 0
  %194 = icmp slt i32 %186, 10
  %195 = and i1 %193, %194
  %196 = xor i1 %193, %194
  %197 = or i1 %195, %196
  %198 = or i1 %193, %194
  %199 = select i1 %197, i32 454326744, i32 1130095024
  store i32 %199, i32* %switchVar
  br label %loopEnd

originalBBpart227:                                ; preds = %loopEntry
  store i32 88301572, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  store i32 -1193610039, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  store i32 1966043911, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %200 = load i32, i32* @x.1
  %201 = load i32, i32* @y.2
  %202 = sub i32 %200, 351154650
  %203 = sub i32 %202, 1
  %204 = add i32 %203, 351154650
  %205 = sub i32 %200, 1
  %206 = mul i32 %200, %204
  %207 = urem i32 %206, 2
  %208 = icmp eq i32 %207, 0
  %209 = icmp slt i32 %201, 10
  %210 = xor i1 %208, true
  %211 = xor i1 %209, true
  %212 = xor i1 true, true
  %213 = and i1 %210, true
  %214 = and i1 %208, %212
  %215 = and i1 %211, true
  %216 = and i1 %209, %212
  %217 = or i1 %213, %214
  %218 = or i1 %215, %216
  %219 = xor i1 %217, %218
  %220 = or i1 %210, %211
  %221 = xor i1 %220, true
  %222 = or i1 true, %212
  %223 = and i1 %221, %222
  %224 = or i1 %219, %223
  %225 = or i1 %208, %209
  %226 = select i1 %224, i32 1770368115, i32 1385431963
  store i32 %226, i32* %switchVar
  br label %loopEnd

originalBB29:                                     ; preds = %loopEntry
  %i.reload62 = load volatile i32*, i32** %i.reg2mem
  %227 = load i32, i32* %i.reload62, align 4, !dbg !104
  %228 = sub i32 0, %227
  %229 = sub i32 0, 1
  %230 = add i32 %228, %229
  %231 = sub i32 0, %230
  %inc = add nsw i32 %227, 1, !dbg !104
  %i.reload61 = load volatile i32*, i32** %i.reg2mem
  store i32 %231, i32* %i.reload61, align 4, !dbg !104
  %232 = load i32, i32* @x.1
  %233 = load i32, i32* @y.2
  %234 = sub i32 %232, 1906761322
  %235 = sub i32 %234, 1
  %236 = add i32 %235, 1906761322
  %237 = sub i32 %232, 1
  %238 = mul i32 %232, %236
  %239 = urem i32 %238, 2
  %240 = icmp eq i32 %239, 0
  %241 = icmp slt i32 %233, 10
  %242 = and i1 %240, %241
  %243 = xor i1 %240, %241
  %244 = or i1 %242, %243
  %245 = or i1 %240, %241
  %246 = select i1 %244, i32 -2066957331, i32 1385431963
  store i32 %246, i32* %switchVar
  br label %loopEnd

originalBBpart237:                                ; preds = %loopEntry
  store i32 2033715290, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %found.reload55 = load volatile i32*, i32** %found.reg2mem
  %247 = load i32, i32* %found.reload55, align 4, !dbg !105
  %tobool9 = icmp ne i32 %247, 0, !dbg !105
  %248 = select i1 %tobool9, i32 -1393091416, i32 -544051284
  store i32 %248, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  %smallest_prime.reload51 = load volatile i32*, i32** %smallest_prime.reg2mem
  %249 = load i32, i32* %smallest_prime.reload51, align 4, !dbg !107
  store i32 %249, i32* @result, align 4, !dbg !109
  store i32 440364503, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  store i32 -1, i32* @result, align 4, !dbg !110
  store i32 440364503, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  %call12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !112
  %retval.reload43 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload43, align 4, !dbg !113
  store i32 1460573275, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload42 = load volatile i32*, i32** %retval.reg2mem
  %250 = load i32, i32* %retval.reload42, align 4, !dbg !114
  ret i32 %250, !dbg !114

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %smallest_primealteredBB = alloca i32, align 4
  %foundalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !115, metadata !DIExpression()), !dbg !66
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !121, metadata !DIExpression()), !dbg !68
  %251 = load i32, i32* %argc.addralteredBB, align 4, !dbg !69
  %cmpalteredBB = icmp sle i32 %251, 1, !dbg !71
  store i32 -472682437, i32* %switchVar
  br label %loopEnd

originalBB13alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload, align 4, !dbg !72
  store i32 810854169, i32* %switchVar
  br label %loopEnd

originalBB17alteredBB:                            ; preds = %loopEntry
  %i.reload60 = load volatile i32*, i32** %i.reg2mem
  %252 = load i32, i32* %i.reload60, align 4, !dbg !81
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %253 = load i32, i32* %argc.addr.reload, align 4, !dbg !83
  %cmp1alteredBB = icmp slt i32 %252, %253, !dbg !84
  store i32 1740563194, i32* %switchVar
  br label %loopEnd

originalBB21alteredBB:                            ; preds = %loopEntry
  %value.reload66 = load volatile i32*, i32** %value.reg2mem
  %254 = load i32, i32* %value.reload66, align 4, !dbg !97
  %smallest_prime.reload50 = load volatile i32*, i32** %smallest_prime.reg2mem
  %255 = load i32, i32* %smallest_prime.reload50, align 4, !dbg !98
  %cmp5alteredBB = icmp slt i32 %254, %255, !dbg !99
  store i32 972696937, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %256 = load i32, i32* %value.reload, align 4, !dbg !100
  %smallest_prime.reload = load volatile i32*, i32** %smallest_prime.reg2mem
  store i32 %256, i32* %smallest_prime.reload, align 4, !dbg !102
  %found.reload = load volatile i32*, i32** %found.reg2mem
  store i32 1, i32* %found.reload, align 4, !dbg !103
  store i32 -2112572346, i32* %switchVar
  br label %loopEnd

originalBB29alteredBB:                            ; preds = %loopEntry
  %i.reload59 = load volatile i32*, i32** %i.reg2mem
  %257 = load i32, i32* %i.reload59, align 4, !dbg !104
  %258 = sub i32 0, %257
  %259 = add i32 0, %258
  %_ = sub i32 0, %257
  %260 = sub i32 0, 1
  %261 = sub i32 %259, %260
  %gen = add i32 %259, 1
  %262 = sub i32 0, 1
  %263 = add i32 %257, %262
  %_30 = sub i32 %257, 1
  %gen31 = mul i32 %263, 1
  %264 = sub i32 0, -781333864
  %265 = sub i32 %264, %257
  %266 = add i32 %265, -781333864
  %_32 = sub i32 0, %257
  %267 = sub i32 0, 1
  %268 = sub i32 %266, %267
  %gen33 = add i32 %266, 1
  %269 = add i32 %257, 1693542615
  %270 = sub i32 %269, 1
  %271 = sub i32 %270, 1693542615
  %_34 = sub i32 %257, 1
  %gen35 = mul i32 %271, 1
  %272 = sub i32 0, 1
  %273 = sub i32 %257, %272
  %incalteredBB = add nsw i32 %257, 1, !dbg !104
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %273, i32* %i.reload, align 4, !dbg !104
  store i32 1770368115, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB29alteredBB, %originalBB25alteredBB, %originalBB21alteredBB, %originalBB17alteredBB, %originalBB13alteredBB, %originalBBalteredBB, %if.end11, %if.else, %if.then10, %for.end, %originalBBpart237, %originalBB29, %for.inc, %if.end8, %if.end7, %originalBBpart227, %originalBB25, %if.then6, %originalBBpart223, %originalBB21, %lor.lhs.false, %if.then3, %for.body, %originalBBpart219, %originalBB17, %for.cond, %if.end, %originalBBpart215, %originalBB13, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/smallest_prime.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_prime", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 18, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 24, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 17)
!22 = !DILocation(line: 26, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!24 = !DILocation(line: 26, column: 11, scope: !23)
!25 = !DILocation(line: 27, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 26, column: 17)
!27 = !DILocation(line: 29, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 9)
!29 = !DILocation(line: 29, column: 11, scope: !28)
!30 = !DILocation(line: 29, column: 15, scope: !28)
!31 = !DILocation(line: 30, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !28, file: !6, line: 29, column: 21)
!33 = !DILocalVariable(name: "i", scope: !34, file: !6, line: 32, type: !7)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 32, column: 5)
!35 = !DILocation(line: 32, column: 14, scope: !34)
!36 = !DILocation(line: 32, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !6, line: 32, column: 5)
!38 = !DILocation(line: 32, column: 25, scope: !37)
!39 = !DILocation(line: 32, column: 23, scope: !37)
!40 = !DILocation(line: 32, column: 30, scope: !37)
!41 = !DILocation(line: 32, column: 27, scope: !37)
!42 = !DILocation(line: 33, column: 13, scope: !43)
!43 = distinct !DILexicalBlock(scope: !44, file: !6, line: 33, column: 13)
!44 = distinct !DILexicalBlock(scope: !37, file: !6, line: 32, column: 41)
!45 = !DILocation(line: 33, column: 17, scope: !43)
!46 = !DILocation(line: 33, column: 15, scope: !43)
!47 = !DILocation(line: 33, column: 19, scope: !43)
!48 = !DILocation(line: 34, column: 13, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 33, column: 25)
!50 = !DILocation(line: 32, column: 35, scope: !37)
!51 = !DILocation(line: 37, column: 5, scope: !12)
!52 = !DILocation(line: 38, column: 1, scope: !12)
!53 = !DILocalVariable(name: "n", arg: 1, scope: !54, file: !6, line: 22, type: !7)
!54 = distinct !DISubprogram(name: "is_prime", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !55, retainedNodes: !4)
!55 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !56, splitDebugInlining: false, nameTableKind: None)
!56 = !{!57}
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(name: "result", scope: !55, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!59 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 40, type: !60, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!60 = !DISubroutineType(types: !61)
!61 = !{!7, !7, !62}
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!64 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!65 = !DILocalVariable(name: "argc", arg: 1, scope: !59, file: !6, line: 40, type: !7)
!66 = !DILocation(line: 40, column: 14, scope: !59)
!67 = !DILocalVariable(name: "argv", arg: 2, scope: !59, file: !6, line: 40, type: !62)
!68 = !DILocation(line: 40, column: 26, scope: !59)
!69 = !DILocation(line: 41, column: 9, scope: !70)
!70 = distinct !DILexicalBlock(scope: !59, file: !6, line: 41, column: 9)
!71 = !DILocation(line: 41, column: 14, scope: !70)
!72 = !DILocation(line: 42, column: 9, scope: !73)
!73 = distinct !DILexicalBlock(scope: !70, file: !6, line: 41, column: 20)
!74 = !DILocalVariable(name: "smallest_prime", scope: !59, file: !6, line: 45, type: !7)
!75 = !DILocation(line: 45, column: 9, scope: !59)
!76 = !DILocalVariable(name: "found", scope: !59, file: !6, line: 46, type: !7)
!77 = !DILocation(line: 46, column: 9, scope: !59)
!78 = !DILocalVariable(name: "i", scope: !79, file: !6, line: 48, type: !7)
!79 = distinct !DILexicalBlock(scope: !59, file: !6, line: 48, column: 5)
!80 = !DILocation(line: 48, column: 14, scope: !79)
!81 = !DILocation(line: 48, column: 21, scope: !82)
!82 = distinct !DILexicalBlock(scope: !79, file: !6, line: 48, column: 5)
!83 = !DILocation(line: 48, column: 25, scope: !82)
!84 = !DILocation(line: 48, column: 23, scope: !82)
!85 = !DILocalVariable(name: "value", scope: !86, file: !6, line: 49, type: !7)
!86 = distinct !DILexicalBlock(scope: !82, file: !6, line: 48, column: 36)
!87 = !DILocation(line: 49, column: 13, scope: !86)
!88 = !DILocation(line: 49, column: 26, scope: !86)
!89 = !DILocation(line: 49, column: 31, scope: !86)
!90 = !DILocation(line: 49, column: 21, scope: !86)
!91 = !DILocation(line: 50, column: 22, scope: !92)
!92 = distinct !DILexicalBlock(scope: !86, file: !6, line: 50, column: 13)
!93 = !DILocation(line: 50, column: 13, scope: !92)
!94 = !DILocation(line: 51, column: 18, scope: !95)
!95 = distinct !DILexicalBlock(scope: !96, file: !6, line: 51, column: 17)
!96 = distinct !DILexicalBlock(scope: !92, file: !6, line: 50, column: 30)
!97 = !DILocation(line: 51, column: 27, scope: !95)
!98 = !DILocation(line: 51, column: 35, scope: !95)
!99 = !DILocation(line: 51, column: 33, scope: !95)
!100 = !DILocation(line: 52, column: 34, scope: !101)
!101 = distinct !DILexicalBlock(scope: !95, file: !6, line: 51, column: 51)
!102 = !DILocation(line: 52, column: 32, scope: !101)
!103 = !DILocation(line: 53, column: 23, scope: !101)
!104 = !DILocation(line: 48, column: 31, scope: !82)
!105 = !DILocation(line: 58, column: 9, scope: !106)
!106 = distinct !DILexicalBlock(scope: !59, file: !6, line: 58, column: 9)
!107 = !DILocation(line: 59, column: 18, scope: !108)
!108 = distinct !DILexicalBlock(scope: !106, file: !6, line: 58, column: 16)
!109 = !DILocation(line: 59, column: 16, scope: !108)
!110 = !DILocation(line: 61, column: 16, scope: !111)
!111 = distinct !DILexicalBlock(scope: !106, file: !6, line: 60, column: 12)
!112 = !DILocation(line: 64, column: 5, scope: !59)
!113 = !DILocation(line: 66, column: 5, scope: !59)
!114 = !DILocation(line: 67, column: 1, scope: !59)
!115 = !DILocalVariable(name: "argc", arg: 1, scope: !116, file: !6, line: 40, type: !7)
!116 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 40, type: !60, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !117, retainedNodes: !4)
!117 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !118, splitDebugInlining: false, nameTableKind: None)
!118 = !{!119}
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(name: "result", scope: !117, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!121 = !DILocalVariable(name: "argv", arg: 2, scope: !116, file: !6, line: 40, type: !62)

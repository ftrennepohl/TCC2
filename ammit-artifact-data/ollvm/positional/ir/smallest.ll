; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/smallest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/smallest.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp4.reg2mem = alloca i1
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %min = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1867293500, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar36 = load i32, i32* %switchVar
  switch i32 %switchVar36, label %switchDefault [
    i32 1867293500, label %first
    i32 -54473478, label %if.then
    i32 -420087224, label %originalBB
    i32 -1125569633, label %originalBBpart2
    i32 -1864750400, label %if.end
    i32 1618297367, label %originalBB8
    i32 -1690158266, label %originalBBpart210
    i32 788731046, label %for.cond
    i32 1058312909, label %originalBB12
    i32 1564966938, label %originalBBpart214
    i32 -1542936697, label %for.body
    i32 1764968946, label %originalBB16
    i32 2003257188, label %originalBBpart218
    i32 1824050759, label %if.then5
    i32 -1582688846, label %if.end6
    i32 465206762, label %originalBB20
    i32 -1260790746, label %originalBBpart222
    i32 -263443018, label %for.inc
    i32 -1494922635, label %originalBB24
    i32 -915270460, label %originalBBpart230
    i32 543360449, label %for.end
    i32 -977820760, label %originalBB32
    i32 -1047454718, label %originalBBpart234
    i32 2034374169, label %return
    i32 -325129823, label %originalBBalteredBB
    i32 -569296016, label %originalBB8alteredBB
    i32 -1335880320, label %originalBB12alteredBB
    i32 -446462465, label %originalBB16alteredBB
    i32 -1329262440, label %originalBB20alteredBB
    i32 -2061460944, label %originalBB24alteredBB
    i32 1477740561, label %originalBB32alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -54473478, i32 -1864750400
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, -651655009
  %5 = sub i32 %4, 1
  %6 = add i32 %5, -651655009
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
  %28 = select i1 %26, i32 -420087224, i32 -325129823
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = add i32 %29, 1924580916
  %32 = sub i32 %31, 1
  %33 = sub i32 %32, 1924580916
  %34 = sub i32 %29, 1
  %35 = mul i32 %29, %33
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %30, 10
  %39 = and i1 %37, %38
  %40 = xor i1 %37, %38
  %41 = or i1 %39, %40
  %42 = or i1 %37, %38
  %43 = select i1 %41, i32 -1125569633, i32 -325129823
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 2034374169, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min, metadata !27, metadata !DIExpression()), !dbg !28
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = sub i32 %44, 958001229
  %47 = sub i32 %46, 1
  %48 = add i32 %47, 958001229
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
  %70 = select i1 %68, i32 1618297367, i32 -569296016
  store i32 %70, i32* %switchVar
  br label %loopEnd

originalBB8:                                      ; preds = %loopEntry
  %71 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %71, i64 1, !dbg !29
  %72 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %72), !dbg !30
  store i32 %call, i32* %min, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !31, metadata !DIExpression()), !dbg !33
  store i32 2, i32* %i, align 4, !dbg !33
  %73 = load i32, i32* @x
  %74 = load i32, i32* @y
  %75 = sub i32 0, 1
  %76 = add i32 %73, %75
  %77 = sub i32 %73, 1
  %78 = mul i32 %73, %76
  %79 = urem i32 %78, 2
  %80 = icmp eq i32 %79, 0
  %81 = icmp slt i32 %74, 10
  %82 = and i1 %80, %81
  %83 = xor i1 %80, %81
  %84 = or i1 %82, %83
  %85 = or i1 %80, %81
  %86 = select i1 %84, i32 -1690158266, i32 -569296016
  store i32 %86, i32* %switchVar
  br label %loopEnd

originalBBpart210:                                ; preds = %loopEntry
  store i32 788731046, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %87 = load i32, i32* @x
  %88 = load i32, i32* @y
  %89 = sub i32 0, 1
  %90 = add i32 %87, %89
  %91 = sub i32 %87, 1
  %92 = mul i32 %87, %90
  %93 = urem i32 %92, 2
  %94 = icmp eq i32 %93, 0
  %95 = icmp slt i32 %88, 10
  %96 = and i1 %94, %95
  %97 = xor i1 %94, %95
  %98 = or i1 %96, %97
  %99 = or i1 %94, %95
  %100 = select i1 %98, i32 1058312909, i32 -1335880320
  store i32 %100, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  %101 = load i32, i32* %i, align 4, !dbg !34
  %102 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %101, %102, !dbg !37
  store i1 %cmp1, i1* %cmp1.reg2mem
  %103 = load i32, i32* @x
  %104 = load i32, i32* @y
  %105 = sub i32 %103, -896906043
  %106 = sub i32 %105, 1
  %107 = add i32 %106, -896906043
  %108 = sub i32 %103, 1
  %109 = mul i32 %103, %107
  %110 = urem i32 %109, 2
  %111 = icmp eq i32 %110, 0
  %112 = icmp slt i32 %104, 10
  %113 = xor i1 %111, true
  %114 = xor i1 %112, true
  %115 = xor i1 false, true
  %116 = and i1 %113, false
  %117 = and i1 %111, %115
  %118 = and i1 %114, false
  %119 = and i1 %112, %115
  %120 = or i1 %116, %117
  %121 = or i1 %118, %119
  %122 = xor i1 %120, %121
  %123 = or i1 %113, %114
  %124 = xor i1 %123, true
  %125 = or i1 false, %115
  %126 = and i1 %124, %125
  %127 = or i1 %122, %126
  %128 = or i1 %111, %112
  %129 = select i1 %127, i32 1564966938, i32 -1335880320
  store i32 %129, i32* %switchVar
  br label %loopEnd

originalBBpart214:                                ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %130 = select i1 %cmp1.reload, i32 -1542936697, i32 543360449
  store i32 %130, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !38, metadata !DIExpression()), !dbg !40
  %131 = load i32, i32* @x
  %132 = load i32, i32* @y
  %133 = add i32 %131, -370836785
  %134 = sub i32 %133, 1
  %135 = sub i32 %134, -370836785
  %136 = sub i32 %131, 1
  %137 = mul i32 %131, %135
  %138 = urem i32 %137, 2
  %139 = icmp eq i32 %138, 0
  %140 = icmp slt i32 %132, 10
  %141 = and i1 %139, %140
  %142 = xor i1 %139, %140
  %143 = or i1 %141, %142
  %144 = or i1 %139, %140
  %145 = select i1 %143, i32 1764968946, i32 -446462465
  store i32 %145, i32* %switchVar
  br label %loopEnd

originalBB16:                                     ; preds = %loopEntry
  %146 = load i8**, i8*** %argv.addr, align 8, !dbg !41
  %147 = load i32, i32* %i, align 4, !dbg !42
  %idxprom = sext i32 %147 to i64, !dbg !41
  %arrayidx2 = getelementptr inbounds i8*, i8** %146, i64 %idxprom, !dbg !41
  %148 = load i8*, i8** %arrayidx2, align 8, !dbg !41
  %call3 = call i32 @atoi(i8* %148), !dbg !43
  store i32 %call3, i32* %value, align 4, !dbg !40
  %149 = load i32, i32* %value, align 4, !dbg !44
  %150 = load i32, i32* %min, align 4, !dbg !46
  %cmp4 = icmp slt i32 %149, %150, !dbg !47
  store i1 %cmp4, i1* %cmp4.reg2mem
  %151 = load i32, i32* @x
  %152 = load i32, i32* @y
  %153 = sub i32 %151, 1564572954
  %154 = sub i32 %153, 1
  %155 = add i32 %154, 1564572954
  %156 = sub i32 %151, 1
  %157 = mul i32 %151, %155
  %158 = urem i32 %157, 2
  %159 = icmp eq i32 %158, 0
  %160 = icmp slt i32 %152, 10
  %161 = xor i1 %159, true
  %162 = xor i1 %160, true
  %163 = xor i1 false, true
  %164 = and i1 %161, false
  %165 = and i1 %159, %163
  %166 = and i1 %162, false
  %167 = and i1 %160, %163
  %168 = or i1 %164, %165
  %169 = or i1 %166, %167
  %170 = xor i1 %168, %169
  %171 = or i1 %161, %162
  %172 = xor i1 %171, true
  %173 = or i1 false, %163
  %174 = and i1 %172, %173
  %175 = or i1 %170, %174
  %176 = or i1 %159, %160
  %177 = select i1 %175, i32 2003257188, i32 -446462465
  store i32 %177, i32* %switchVar
  br label %loopEnd

originalBBpart218:                                ; preds = %loopEntry
  %cmp4.reload = load volatile i1, i1* %cmp4.reg2mem
  %178 = select i1 %cmp4.reload, i32 1824050759, i32 -1582688846
  store i32 %178, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %179 = load i32, i32* %value, align 4, !dbg !48
  store i32 %179, i32* %min, align 4, !dbg !50
  store i32 -1582688846, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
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
  %193 = select i1 %191, i32 465206762, i32 -1329262440
  store i32 %193, i32* %switchVar
  br label %loopEnd

originalBB20:                                     ; preds = %loopEntry
  %194 = load i32, i32* @x
  %195 = load i32, i32* @y
  %196 = add i32 %194, -1733275017
  %197 = sub i32 %196, 1
  %198 = sub i32 %197, -1733275017
  %199 = sub i32 %194, 1
  %200 = mul i32 %194, %198
  %201 = urem i32 %200, 2
  %202 = icmp eq i32 %201, 0
  %203 = icmp slt i32 %195, 10
  %204 = xor i1 %202, true
  %205 = xor i1 %203, true
  %206 = xor i1 true, true
  %207 = and i1 %204, true
  %208 = and i1 %202, %206
  %209 = and i1 %205, true
  %210 = and i1 %203, %206
  %211 = or i1 %207, %208
  %212 = or i1 %209, %210
  %213 = xor i1 %211, %212
  %214 = or i1 %204, %205
  %215 = xor i1 %214, true
  %216 = or i1 true, %206
  %217 = and i1 %215, %216
  %218 = or i1 %213, %217
  %219 = or i1 %202, %203
  %220 = select i1 %218, i32 -1260790746, i32 -1329262440
  store i32 %220, i32* %switchVar
  br label %loopEnd

originalBBpart222:                                ; preds = %loopEntry
  store i32 -263443018, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %221 = load i32, i32* @x
  %222 = load i32, i32* @y
  %223 = sub i32 0, 1
  %224 = add i32 %221, %223
  %225 = sub i32 %221, 1
  %226 = mul i32 %221, %224
  %227 = urem i32 %226, 2
  %228 = icmp eq i32 %227, 0
  %229 = icmp slt i32 %222, 10
  %230 = xor i1 %228, true
  %231 = xor i1 %229, true
  %232 = xor i1 true, true
  %233 = and i1 %230, true
  %234 = and i1 %228, %232
  %235 = and i1 %231, true
  %236 = and i1 %229, %232
  %237 = or i1 %233, %234
  %238 = or i1 %235, %236
  %239 = xor i1 %237, %238
  %240 = or i1 %230, %231
  %241 = xor i1 %240, true
  %242 = or i1 true, %232
  %243 = and i1 %241, %242
  %244 = or i1 %239, %243
  %245 = or i1 %228, %229
  %246 = select i1 %244, i32 -1494922635, i32 -2061460944
  store i32 %246, i32* %switchVar
  br label %loopEnd

originalBB24:                                     ; preds = %loopEntry
  %247 = load i32, i32* %i, align 4, !dbg !51
  %248 = sub i32 0, 1
  %249 = sub i32 %247, %248
  %inc = add nsw i32 %247, 1, !dbg !51
  store i32 %249, i32* %i, align 4, !dbg !51
  %250 = load i32, i32* @x
  %251 = load i32, i32* @y
  %252 = add i32 %250, -307902547
  %253 = sub i32 %252, 1
  %254 = sub i32 %253, -307902547
  %255 = sub i32 %250, 1
  %256 = mul i32 %250, %254
  %257 = urem i32 %256, 2
  %258 = icmp eq i32 %257, 0
  %259 = icmp slt i32 %251, 10
  %260 = xor i1 %258, true
  %261 = xor i1 %259, true
  %262 = xor i1 true, true
  %263 = and i1 %260, true
  %264 = and i1 %258, %262
  %265 = and i1 %261, true
  %266 = and i1 %259, %262
  %267 = or i1 %263, %264
  %268 = or i1 %265, %266
  %269 = xor i1 %267, %268
  %270 = or i1 %260, %261
  %271 = xor i1 %270, true
  %272 = or i1 true, %262
  %273 = and i1 %271, %272
  %274 = or i1 %269, %273
  %275 = or i1 %258, %259
  %276 = select i1 %274, i32 -915270460, i32 -2061460944
  store i32 %276, i32* %switchVar
  br label %loopEnd

originalBBpart230:                                ; preds = %loopEntry
  store i32 788731046, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %277 = load i32, i32* @x
  %278 = load i32, i32* @y
  %279 = sub i32 0, 1
  %280 = add i32 %277, %279
  %281 = sub i32 %277, 1
  %282 = mul i32 %277, %280
  %283 = urem i32 %282, 2
  %284 = icmp eq i32 %283, 0
  %285 = icmp slt i32 %278, 10
  %286 = and i1 %284, %285
  %287 = xor i1 %284, %285
  %288 = or i1 %286, %287
  %289 = or i1 %284, %285
  %290 = select i1 %288, i32 -977820760, i32 1477740561
  store i32 %290, i32* %switchVar
  br label %loopEnd

originalBB32:                                     ; preds = %loopEntry
  %291 = load i32, i32* %min, align 4, !dbg !52
  store i32 %291, i32* @result, align 4, !dbg !53
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !54
  store i32 0, i32* %retval, align 4, !dbg !55
  %292 = load i32, i32* @x
  %293 = load i32, i32* @y
  %294 = sub i32 %292, 18869973
  %295 = sub i32 %294, 1
  %296 = add i32 %295, 18869973
  %297 = sub i32 %292, 1
  %298 = mul i32 %292, %296
  %299 = urem i32 %298, 2
  %300 = icmp eq i32 %299, 0
  %301 = icmp slt i32 %293, 10
  %302 = and i1 %300, %301
  %303 = xor i1 %300, %301
  %304 = or i1 %302, %303
  %305 = or i1 %300, %301
  %306 = select i1 %304, i32 -1047454718, i32 1477740561
  store i32 %306, i32* %switchVar
  br label %loopEnd

originalBBpart234:                                ; preds = %loopEntry
  store i32 2034374169, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %307 = load i32, i32* %retval, align 4, !dbg !56
  ret i32 %307, !dbg !56

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -420087224, i32* %switchVar
  br label %loopEnd

originalBB8alteredBB:                             ; preds = %loopEntry
  %308 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %308, i64 1, !dbg !29
  %309 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !29
  %callalteredBB = call i32 @atoi(i8* %309), !dbg !30
  store i32 %callalteredBB, i32* %min, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !57, metadata !DIExpression()), !dbg !33
  store i32 2, i32* %i, align 4, !dbg !33
  store i32 1618297367, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  %310 = load i32, i32* %i, align 4, !dbg !34
  %311 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1alteredBB = icmp slt i32 %310, %311, !dbg !37
  store i32 1058312909, i32* %switchVar
  br label %loopEnd

originalBB16alteredBB:                            ; preds = %loopEntry
  %312 = load i8**, i8*** %argv.addr, align 8, !dbg !41
  %313 = load i32, i32* %i, align 4, !dbg !42
  %idxpromalteredBB = sext i32 %313 to i64, !dbg !41
  %arrayidx2alteredBB = getelementptr inbounds i8*, i8** %312, i64 %idxpromalteredBB, !dbg !41
  %314 = load i8*, i8** %arrayidx2alteredBB, align 8, !dbg !41
  %call3alteredBB = call i32 @atoi(i8* %314), !dbg !43
  store i32 %call3alteredBB, i32* %value, align 4, !dbg !40
  %315 = load i32, i32* %value, align 4, !dbg !44
  %316 = load i32, i32* %min, align 4, !dbg !46
  %cmp4alteredBB = icmp slt i32 %315, %316, !dbg !47
  store i32 1764968946, i32* %switchVar
  br label %loopEnd

originalBB20alteredBB:                            ; preds = %loopEntry
  store i32 465206762, i32* %switchVar
  br label %loopEnd

originalBB24alteredBB:                            ; preds = %loopEntry
  %317 = load i32, i32* %i, align 4, !dbg !51
  %318 = sub i32 0, %317
  %319 = add i32 0, %318
  %_ = sub i32 0, %317
  %320 = add i32 %319, 1863176161
  %321 = add i32 %320, 1
  %322 = sub i32 %321, 1863176161
  %gen = add i32 %319, 1
  %323 = sub i32 %317, -1846925830
  %324 = sub i32 %323, 1
  %325 = add i32 %324, -1846925830
  %_25 = sub i32 %317, 1
  %gen26 = mul i32 %325, 1
  %326 = add i32 %317, -696092338
  %327 = sub i32 %326, 1
  %328 = sub i32 %327, -696092338
  %_27 = sub i32 %317, 1
  %gen28 = mul i32 %328, 1
  %329 = sub i32 0, 1
  %330 = sub i32 %317, %329
  %incalteredBB = add nsw i32 %317, 1, !dbg !51
  store i32 %330, i32* %i, align 4, !dbg !51
  store i32 -1494922635, i32* %switchVar
  br label %loopEnd

originalBB32alteredBB:                            ; preds = %loopEntry
  %331 = load i32, i32* %min, align 4, !dbg !52
  store i32 %331, i32* @result, align 4, !dbg !53
  %call7alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !54
  store i32 0, i32* %retval, align 4, !dbg !55
  store i32 -977820760, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB32alteredBB, %originalBB24alteredBB, %originalBB20alteredBB, %originalBB16alteredBB, %originalBB12alteredBB, %originalBB8alteredBB, %originalBBalteredBB, %originalBBpart234, %originalBB32, %for.end, %originalBBpart230, %originalBB24, %for.inc, %originalBBpart222, %originalBB20, %if.end6, %if.then5, %originalBBpart218, %originalBB16, %for.body, %originalBBpart214, %originalBB12, %for.cond, %originalBBpart210, %originalBB8, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/smallest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/smallest.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 21, type: !7)
!19 = !DILocation(line: 21, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 21, type: !15)
!21 = !DILocation(line: 21, column: 26, scope: !12)
!22 = !DILocation(line: 22, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 22, column: 9)
!24 = !DILocation(line: 22, column: 14, scope: !23)
!25 = !DILocation(line: 23, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 22, column: 20)
!27 = !DILocalVariable(name: "min", scope: !12, file: !6, line: 26, type: !7)
!28 = !DILocation(line: 26, column: 9, scope: !12)
!29 = !DILocation(line: 26, column: 20, scope: !12)
!30 = !DILocation(line: 26, column: 15, scope: !12)
!31 = !DILocalVariable(name: "i", scope: !32, file: !6, line: 28, type: !7)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 28, column: 5)
!33 = !DILocation(line: 28, column: 14, scope: !32)
!34 = !DILocation(line: 28, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !32, file: !6, line: 28, column: 5)
!36 = !DILocation(line: 28, column: 25, scope: !35)
!37 = !DILocation(line: 28, column: 23, scope: !35)
!38 = !DILocalVariable(name: "value", scope: !39, file: !6, line: 29, type: !7)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 28, column: 36)
!40 = !DILocation(line: 29, column: 13, scope: !39)
!41 = !DILocation(line: 29, column: 26, scope: !39)
!42 = !DILocation(line: 29, column: 31, scope: !39)
!43 = !DILocation(line: 29, column: 21, scope: !39)
!44 = !DILocation(line: 30, column: 13, scope: !45)
!45 = distinct !DILexicalBlock(scope: !39, file: !6, line: 30, column: 13)
!46 = !DILocation(line: 30, column: 21, scope: !45)
!47 = !DILocation(line: 30, column: 19, scope: !45)
!48 = !DILocation(line: 31, column: 19, scope: !49)
!49 = distinct !DILexicalBlock(scope: !45, file: !6, line: 30, column: 26)
!50 = !DILocation(line: 31, column: 17, scope: !49)
!51 = !DILocation(line: 28, column: 31, scope: !35)
!52 = !DILocation(line: 36, column: 14, scope: !12)
!53 = !DILocation(line: 36, column: 12, scope: !12)
!54 = !DILocation(line: 38, column: 5, scope: !12)
!55 = !DILocation(line: 40, column: 5, scope: !12)
!56 = !DILocation(line: 41, column: 1, scope: !12)
!57 = !DILocalVariable(name: "i", scope: !58, file: !6, line: 28, type: !7)
!58 = distinct !DILexicalBlock(scope: !59, file: !6, line: 28, column: 5)
!59 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !60, retainedNodes: !4)
!60 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !61, splitDebugInlining: false, nameTableKind: None)
!61 = !{!62}
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "result", scope: !60, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)

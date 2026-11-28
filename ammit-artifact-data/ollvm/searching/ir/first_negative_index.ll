; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/first_negative_index.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/first_negative_index.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp2.reg2mem = alloca i1
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %found_index = alloca i32, align 4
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
  store i32 867128595, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar31 = load i32, i32* %switchVar
  switch i32 %switchVar31, label %switchDefault [
    i32 867128595, label %first
    i32 -585523772, label %if.then
    i32 -1422314004, label %if.end
    i32 -716468574, label %originalBB
    i32 -1125900770, label %originalBBpart2
    i32 -1973037152, label %for.cond
    i32 1246628774, label %originalBB6
    i32 -66515810, label %originalBBpart28
    i32 -1409419113, label %for.body
    i32 1773359439, label %originalBB10
    i32 -1126875020, label %originalBBpart212
    i32 1520386725, label %if.then3
    i32 -577407237, label %if.end4
    i32 -509435911, label %originalBB14
    i32 -2121334077, label %originalBBpart216
    i32 -1580984533, label %for.inc
    i32 -389007970, label %originalBB18
    i32 847439016, label %originalBBpart225
    i32 1934669497, label %for.end
    i32 -337733878, label %originalBB27
    i32 -1832549976, label %originalBBpart229
    i32 -2139646558, label %return
    i32 -1621765156, label %originalBBalteredBB
    i32 1063404131, label %originalBB6alteredBB
    i32 -489834168, label %originalBB10alteredBB
    i32 57297023, label %originalBB14alteredBB
    i32 319446312, label %originalBB18alteredBB
    i32 1164748903, label %originalBB27alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -585523772, i32 -1422314004
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -2139646558, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %found_index, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, 1847217770
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 1847217770
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = xor i1 %10, true
  %13 = xor i1 %11, true
  %14 = xor i1 true, true
  %15 = and i1 %12, true
  %16 = and i1 %10, %14
  %17 = and i1 %13, true
  %18 = and i1 %11, %14
  %19 = or i1 %15, %16
  %20 = or i1 %17, %18
  %21 = xor i1 %19, %20
  %22 = or i1 %12, %13
  %23 = xor i1 %22, true
  %24 = or i1 true, %14
  %25 = and i1 %23, %24
  %26 = or i1 %21, %25
  %27 = or i1 %10, %11
  %28 = select i1 %26, i32 -716468574, i32 -1621765156
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 -1, i32* %found_index, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %i, align 4, !dbg !31
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 %29, -1217425545
  %32 = sub i32 %31, 1
  %33 = add i32 %32, -1217425545
  %34 = sub i32 %29, 1
  %35 = mul i32 %29, %33
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %30, 10
  %39 = xor i1 %37, true
  %40 = xor i1 %38, true
  %41 = xor i1 false, true
  %42 = and i1 %39, false
  %43 = and i1 %37, %41
  %44 = and i1 %40, false
  %45 = and i1 %38, %41
  %46 = or i1 %42, %43
  %47 = or i1 %44, %45
  %48 = xor i1 %46, %47
  %49 = or i1 %39, %40
  %50 = xor i1 %49, true
  %51 = or i1 false, %41
  %52 = and i1 %50, %51
  %53 = or i1 %48, %52
  %54 = or i1 %37, %38
  %55 = select i1 %53, i32 -1125900770, i32 -1621765156
  store i32 %55, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1973037152, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %56 = load i32, i32* @x
  %57 = load i32, i32* @y
  %58 = add i32 %56, -1272857615
  %59 = sub i32 %58, 1
  %60 = sub i32 %59, -1272857615
  %61 = sub i32 %56, 1
  %62 = mul i32 %56, %60
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %57, 10
  %66 = and i1 %64, %65
  %67 = xor i1 %64, %65
  %68 = or i1 %66, %67
  %69 = or i1 %64, %65
  %70 = select i1 %68, i32 1246628774, i32 1063404131
  store i32 %70, i32* %switchVar
  br label %loopEnd

originalBB6:                                      ; preds = %loopEntry
  %71 = load i32, i32* %i, align 4, !dbg !32
  %72 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1 = icmp slt i32 %71, %72, !dbg !35
  store i1 %cmp1, i1* %cmp1.reg2mem
  %73 = load i32, i32* @x
  %74 = load i32, i32* @y
  %75 = sub i32 0, 1
  %76 = add i32 %73, %75
  %77 = sub i32 %73, 1
  %78 = mul i32 %73, %76
  %79 = urem i32 %78, 2
  %80 = icmp eq i32 %79, 0
  %81 = icmp slt i32 %74, 10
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
  %98 = select i1 %96, i32 -66515810, i32 1063404131
  store i32 %98, i32* %switchVar
  br label %loopEnd

originalBBpart28:                                 ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %99 = select i1 %cmp1.reload, i32 -1409419113, i32 1934669497
  store i32 %99, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !36, metadata !DIExpression()), !dbg !38
  %100 = load i32, i32* @x
  %101 = load i32, i32* @y
  %102 = sub i32 %100, 1670201295
  %103 = sub i32 %102, 1
  %104 = add i32 %103, 1670201295
  %105 = sub i32 %100, 1
  %106 = mul i32 %100, %104
  %107 = urem i32 %106, 2
  %108 = icmp eq i32 %107, 0
  %109 = icmp slt i32 %101, 10
  %110 = xor i1 %108, true
  %111 = xor i1 %109, true
  %112 = xor i1 true, true
  %113 = and i1 %110, true
  %114 = and i1 %108, %112
  %115 = and i1 %111, true
  %116 = and i1 %109, %112
  %117 = or i1 %113, %114
  %118 = or i1 %115, %116
  %119 = xor i1 %117, %118
  %120 = or i1 %110, %111
  %121 = xor i1 %120, true
  %122 = or i1 true, %112
  %123 = and i1 %121, %122
  %124 = or i1 %119, %123
  %125 = or i1 %108, %109
  %126 = select i1 %124, i32 1773359439, i32 -489834168
  store i32 %126, i32* %switchVar
  br label %loopEnd

originalBB10:                                     ; preds = %loopEntry
  %127 = load i8**, i8*** %argv.addr, align 8, !dbg !39
  %128 = load i32, i32* %i, align 4, !dbg !40
  %idxprom = sext i32 %128 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %127, i64 %idxprom, !dbg !39
  %129 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %129), !dbg !41
  store i32 %call, i32* %value, align 4, !dbg !38
  %130 = load i32, i32* %value, align 4, !dbg !42
  %cmp2 = icmp slt i32 %130, 0, !dbg !44
  store i1 %cmp2, i1* %cmp2.reg2mem
  %131 = load i32, i32* @x
  %132 = load i32, i32* @y
  %133 = sub i32 0, 1
  %134 = add i32 %131, %133
  %135 = sub i32 %131, 1
  %136 = mul i32 %131, %134
  %137 = urem i32 %136, 2
  %138 = icmp eq i32 %137, 0
  %139 = icmp slt i32 %132, 10
  %140 = xor i1 %138, true
  %141 = xor i1 %139, true
  %142 = xor i1 true, true
  %143 = and i1 %140, true
  %144 = and i1 %138, %142
  %145 = and i1 %141, true
  %146 = and i1 %139, %142
  %147 = or i1 %143, %144
  %148 = or i1 %145, %146
  %149 = xor i1 %147, %148
  %150 = or i1 %140, %141
  %151 = xor i1 %150, true
  %152 = or i1 true, %142
  %153 = and i1 %151, %152
  %154 = or i1 %149, %153
  %155 = or i1 %138, %139
  %156 = select i1 %154, i32 -1126875020, i32 -489834168
  store i32 %156, i32* %switchVar
  br label %loopEnd

originalBBpart212:                                ; preds = %loopEntry
  %cmp2.reload = load volatile i1, i1* %cmp2.reg2mem
  %157 = select i1 %cmp2.reload, i32 1520386725, i32 -577407237
  store i32 %157, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %158 = load i32, i32* %i, align 4, !dbg !45
  %159 = sub i32 %158, 1680795799
  %160 = sub i32 %159, 1
  %161 = add i32 %160, 1680795799
  %sub = sub nsw i32 %158, 1, !dbg !47
  store i32 %161, i32* %found_index, align 4, !dbg !48
  store i32 1934669497, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  %162 = load i32, i32* @x
  %163 = load i32, i32* @y
  %164 = sub i32 0, 1
  %165 = add i32 %162, %164
  %166 = sub i32 %162, 1
  %167 = mul i32 %162, %165
  %168 = urem i32 %167, 2
  %169 = icmp eq i32 %168, 0
  %170 = icmp slt i32 %163, 10
  %171 = and i1 %169, %170
  %172 = xor i1 %169, %170
  %173 = or i1 %171, %172
  %174 = or i1 %169, %170
  %175 = select i1 %173, i32 -509435911, i32 57297023
  store i32 %175, i32* %switchVar
  br label %loopEnd

originalBB14:                                     ; preds = %loopEntry
  %176 = load i32, i32* @x
  %177 = load i32, i32* @y
  %178 = add i32 %176, 1942547041
  %179 = sub i32 %178, 1
  %180 = sub i32 %179, 1942547041
  %181 = sub i32 %176, 1
  %182 = mul i32 %176, %180
  %183 = urem i32 %182, 2
  %184 = icmp eq i32 %183, 0
  %185 = icmp slt i32 %177, 10
  %186 = xor i1 %184, true
  %187 = xor i1 %185, true
  %188 = xor i1 true, true
  %189 = and i1 %186, true
  %190 = and i1 %184, %188
  %191 = and i1 %187, true
  %192 = and i1 %185, %188
  %193 = or i1 %189, %190
  %194 = or i1 %191, %192
  %195 = xor i1 %193, %194
  %196 = or i1 %186, %187
  %197 = xor i1 %196, true
  %198 = or i1 true, %188
  %199 = and i1 %197, %198
  %200 = or i1 %195, %199
  %201 = or i1 %184, %185
  %202 = select i1 %200, i32 -2121334077, i32 57297023
  store i32 %202, i32* %switchVar
  br label %loopEnd

originalBBpart216:                                ; preds = %loopEntry
  store i32 -1580984533, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %203 = load i32, i32* @x
  %204 = load i32, i32* @y
  %205 = sub i32 0, 1
  %206 = add i32 %203, %205
  %207 = sub i32 %203, 1
  %208 = mul i32 %203, %206
  %209 = urem i32 %208, 2
  %210 = icmp eq i32 %209, 0
  %211 = icmp slt i32 %204, 10
  %212 = and i1 %210, %211
  %213 = xor i1 %210, %211
  %214 = or i1 %212, %213
  %215 = or i1 %210, %211
  %216 = select i1 %214, i32 -389007970, i32 319446312
  store i32 %216, i32* %switchVar
  br label %loopEnd

originalBB18:                                     ; preds = %loopEntry
  %217 = load i32, i32* %i, align 4, !dbg !49
  %218 = sub i32 %217, -1428429781
  %219 = add i32 %218, 1
  %220 = add i32 %219, -1428429781
  %inc = add nsw i32 %217, 1, !dbg !49
  store i32 %220, i32* %i, align 4, !dbg !49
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
  %246 = select i1 %244, i32 847439016, i32 319446312
  store i32 %246, i32* %switchVar
  br label %loopEnd

originalBBpart225:                                ; preds = %loopEntry
  store i32 -1973037152, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %247 = load i32, i32* @x
  %248 = load i32, i32* @y
  %249 = sub i32 %247, 603413782
  %250 = sub i32 %249, 1
  %251 = add i32 %250, 603413782
  %252 = sub i32 %247, 1
  %253 = mul i32 %247, %251
  %254 = urem i32 %253, 2
  %255 = icmp eq i32 %254, 0
  %256 = icmp slt i32 %248, 10
  %257 = xor i1 %255, true
  %258 = xor i1 %256, true
  %259 = xor i1 true, true
  %260 = and i1 %257, true
  %261 = and i1 %255, %259
  %262 = and i1 %258, true
  %263 = and i1 %256, %259
  %264 = or i1 %260, %261
  %265 = or i1 %262, %263
  %266 = xor i1 %264, %265
  %267 = or i1 %257, %258
  %268 = xor i1 %267, true
  %269 = or i1 true, %259
  %270 = and i1 %268, %269
  %271 = or i1 %266, %270
  %272 = or i1 %255, %256
  %273 = select i1 %271, i32 -337733878, i32 1164748903
  store i32 %273, i32* %switchVar
  br label %loopEnd

originalBB27:                                     ; preds = %loopEntry
  %274 = load i32, i32* %found_index, align 4, !dbg !50
  store i32 %274, i32* @result, align 4, !dbg !51
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !52
  store i32 0, i32* %retval, align 4, !dbg !53
  %275 = load i32, i32* @x
  %276 = load i32, i32* @y
  %277 = add i32 %275, 2038499332
  %278 = sub i32 %277, 1
  %279 = sub i32 %278, 2038499332
  %280 = sub i32 %275, 1
  %281 = mul i32 %275, %279
  %282 = urem i32 %281, 2
  %283 = icmp eq i32 %282, 0
  %284 = icmp slt i32 %276, 10
  %285 = and i1 %283, %284
  %286 = xor i1 %283, %284
  %287 = or i1 %285, %286
  %288 = or i1 %283, %284
  %289 = select i1 %287, i32 -1832549976, i32 1164748903
  store i32 %289, i32* %switchVar
  br label %loopEnd

originalBBpart229:                                ; preds = %loopEntry
  store i32 -2139646558, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %290 = load i32, i32* %retval, align 4, !dbg !54
  ret i32 %290, !dbg !54

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 -1, i32* %found_index, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !55, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %i, align 4, !dbg !31
  store i32 -716468574, i32* %switchVar
  br label %loopEnd

originalBB6alteredBB:                             ; preds = %loopEntry
  %291 = load i32, i32* %i, align 4, !dbg !32
  %292 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1alteredBB = icmp slt i32 %291, %292, !dbg !35
  store i32 1246628774, i32* %switchVar
  br label %loopEnd

originalBB10alteredBB:                            ; preds = %loopEntry
  %293 = load i8**, i8*** %argv.addr, align 8, !dbg !39
  %294 = load i32, i32* %i, align 4, !dbg !40
  %idxpromalteredBB = sext i32 %294 to i64, !dbg !39
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %293, i64 %idxpromalteredBB, !dbg !39
  %295 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !39
  %callalteredBB = call i32 @atoi(i8* %295), !dbg !41
  store i32 %callalteredBB, i32* %value, align 4, !dbg !38
  %296 = load i32, i32* %value, align 4, !dbg !42
  %cmp2alteredBB = icmp slt i32 %296, 0, !dbg !44
  store i32 1773359439, i32* %switchVar
  br label %loopEnd

originalBB14alteredBB:                            ; preds = %loopEntry
  store i32 -509435911, i32* %switchVar
  br label %loopEnd

originalBB18alteredBB:                            ; preds = %loopEntry
  %297 = load i32, i32* %i, align 4, !dbg !49
  %298 = add i32 0, -1845704471
  %299 = sub i32 %298, %297
  %300 = sub i32 %299, -1845704471
  %_ = sub i32 0, %297
  %301 = sub i32 0, 1
  %302 = sub i32 %300, %301
  %gen = add i32 %300, 1
  %_19 = shl i32 %297, 1
  %303 = sub i32 0, 1
  %304 = add i32 %297, %303
  %_20 = sub i32 %297, 1
  %gen21 = mul i32 %304, 1
  %305 = add i32 0, -506089014
  %306 = sub i32 %305, %297
  %307 = sub i32 %306, -506089014
  %_22 = sub i32 0, %297
  %308 = add i32 %307, -1019655439
  %309 = add i32 %308, 1
  %310 = sub i32 %309, -1019655439
  %gen23 = add i32 %307, 1
  %311 = sub i32 0, 1
  %312 = sub i32 %297, %311
  %incalteredBB = add nsw i32 %297, 1, !dbg !49
  store i32 %312, i32* %i, align 4, !dbg !49
  store i32 -389007970, i32* %switchVar
  br label %loopEnd

originalBB27alteredBB:                            ; preds = %loopEntry
  %313 = load i32, i32* %found_index, align 4, !dbg !50
  store i32 %313, i32* @result, align 4, !dbg !51
  %call5alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !52
  store i32 0, i32* %retval, align 4, !dbg !53
  store i32 -337733878, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB27alteredBB, %originalBB18alteredBB, %originalBB14alteredBB, %originalBB10alteredBB, %originalBB6alteredBB, %originalBBalteredBB, %originalBBpart229, %originalBB27, %for.end, %originalBBpart225, %originalBB18, %for.inc, %originalBBpart216, %originalBB14, %if.end4, %if.then3, %originalBBpart212, %originalBB10, %for.body, %originalBBpart28, %originalBB6, %for.cond, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/first_negative_index.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/first_negative_index.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!19 = !DILocation(line: 26, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 26, type: !15)
!21 = !DILocation(line: 26, column: 26, scope: !12)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 14, scope: !23)
!25 = !DILocation(line: 28, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 20)
!27 = !DILocalVariable(name: "found_index", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 33, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!31 = !DILocation(line: 33, column: 14, scope: !30)
!32 = !DILocation(line: 33, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 33, column: 5)
!34 = !DILocation(line: 33, column: 25, scope: !33)
!35 = !DILocation(line: 33, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 34, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 33, column: 36)
!38 = !DILocation(line: 34, column: 13, scope: !37)
!39 = !DILocation(line: 34, column: 26, scope: !37)
!40 = !DILocation(line: 34, column: 31, scope: !37)
!41 = !DILocation(line: 34, column: 21, scope: !37)
!42 = !DILocation(line: 35, column: 13, scope: !43)
!43 = distinct !DILexicalBlock(scope: !37, file: !6, line: 35, column: 13)
!44 = !DILocation(line: 35, column: 19, scope: !43)
!45 = !DILocation(line: 36, column: 27, scope: !46)
!46 = distinct !DILexicalBlock(scope: !43, file: !6, line: 35, column: 24)
!47 = !DILocation(line: 36, column: 29, scope: !46)
!48 = !DILocation(line: 36, column: 25, scope: !46)
!49 = !DILocation(line: 33, column: 31, scope: !33)
!50 = !DILocation(line: 42, column: 14, scope: !12)
!51 = !DILocation(line: 42, column: 12, scope: !12)
!52 = !DILocation(line: 44, column: 5, scope: !12)
!53 = !DILocation(line: 46, column: 5, scope: !12)
!54 = !DILocation(line: 47, column: 1, scope: !12)
!55 = !DILocalVariable(name: "i", scope: !56, file: !6, line: 33, type: !7)
!56 = distinct !DILexicalBlock(scope: !57, file: !6, line: 33, column: 5)
!57 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !58, retainedNodes: !4)
!58 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !59, splitDebugInlining: false, nameTableKind: None)
!59 = !{!60}
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(name: "result", scope: !58, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)

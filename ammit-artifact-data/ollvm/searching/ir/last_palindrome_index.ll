; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %last_index = alloca i32, align 4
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
  store i32 -1966769767, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar34 = load i32, i32* %switchVar
  switch i32 %switchVar34, label %switchDefault [
    i32 -1966769767, label %first
    i32 38309226, label %if.then
    i32 1527328170, label %originalBB
    i32 -1687824493, label %originalBBpart2
    i32 -563256491, label %if.end
    i32 -15214178, label %originalBB6
    i32 672865579, label %originalBBpart28
    i32 -120021849, label %for.cond
    i32 -1293911702, label %originalBB10
    i32 925179305, label %originalBBpart212
    i32 1171261486, label %for.body
    i32 -1227416222, label %if.then3
    i32 -1025743000, label %originalBB14
    i32 463649095, label %originalBBpart216
    i32 1537008020, label %if.end4
    i32 2115119343, label %for.inc
    i32 -1627586823, label %originalBB18
    i32 723680832, label %originalBBpart228
    i32 1029020828, label %for.end
    i32 309859120, label %originalBB30
    i32 164537686, label %originalBBpart232
    i32 -477938042, label %return
    i32 1575098930, label %originalBBalteredBB
    i32 2018227448, label %originalBB6alteredBB
    i32 -979368507, label %originalBB10alteredBB
    i32 -1274358616, label %originalBB14alteredBB
    i32 -1707752483, label %originalBB18alteredBB
    i32 1897009927, label %originalBB30alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 38309226, i32 -563256491
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = add i32 %2, -1929159433
  %5 = sub i32 %4, 1
  %6 = sub i32 %5, -1929159433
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
  %28 = select i1 %26, i32 1527328170, i32 1575098930
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 %29, -500202965
  %32 = sub i32 %31, 1
  %33 = add i32 %32, -500202965
  %34 = sub i32 %29, 1
  %35 = mul i32 %29, %33
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %30, 10
  %39 = and i1 %37, %38
  %40 = xor i1 %37, %38
  %41 = or i1 %39, %40
  %42 = or i1 %37, %38
  %43 = select i1 %41, i32 -1687824493, i32 1575098930
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -477938042, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %last_index, metadata !27, metadata !DIExpression()), !dbg !28
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = add i32 %44, -1630125699
  %47 = sub i32 %46, 1
  %48 = sub i32 %47, -1630125699
  %49 = sub i32 %44, 1
  %50 = mul i32 %44, %48
  %51 = urem i32 %50, 2
  %52 = icmp eq i32 %51, 0
  %53 = icmp slt i32 %45, 10
  %54 = and i1 %52, %53
  %55 = xor i1 %52, %53
  %56 = or i1 %54, %55
  %57 = or i1 %52, %53
  %58 = select i1 %56, i32 -15214178, i32 2018227448
  store i32 %58, i32* %switchVar
  br label %loopEnd

originalBB6:                                      ; preds = %loopEntry
  store i32 -1, i32* %last_index, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %i, align 4, !dbg !31
  %59 = load i32, i32* @x
  %60 = load i32, i32* @y
  %61 = add i32 %59, -1830447009
  %62 = sub i32 %61, 1
  %63 = sub i32 %62, -1830447009
  %64 = sub i32 %59, 1
  %65 = mul i32 %59, %63
  %66 = urem i32 %65, 2
  %67 = icmp eq i32 %66, 0
  %68 = icmp slt i32 %60, 10
  %69 = and i1 %67, %68
  %70 = xor i1 %67, %68
  %71 = or i1 %69, %70
  %72 = or i1 %67, %68
  %73 = select i1 %71, i32 672865579, i32 2018227448
  store i32 %73, i32* %switchVar
  br label %loopEnd

originalBBpart28:                                 ; preds = %loopEntry
  store i32 -120021849, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %74 = load i32, i32* @x
  %75 = load i32, i32* @y
  %76 = sub i32 %74, 2121867659
  %77 = sub i32 %76, 1
  %78 = add i32 %77, 2121867659
  %79 = sub i32 %74, 1
  %80 = mul i32 %74, %78
  %81 = urem i32 %80, 2
  %82 = icmp eq i32 %81, 0
  %83 = icmp slt i32 %75, 10
  %84 = xor i1 %82, true
  %85 = xor i1 %83, true
  %86 = xor i1 true, true
  %87 = and i1 %84, true
  %88 = and i1 %82, %86
  %89 = and i1 %85, true
  %90 = and i1 %83, %86
  %91 = or i1 %87, %88
  %92 = or i1 %89, %90
  %93 = xor i1 %91, %92
  %94 = or i1 %84, %85
  %95 = xor i1 %94, true
  %96 = or i1 true, %86
  %97 = and i1 %95, %96
  %98 = or i1 %93, %97
  %99 = or i1 %82, %83
  %100 = select i1 %98, i32 -1293911702, i32 -979368507
  store i32 %100, i32* %switchVar
  br label %loopEnd

originalBB10:                                     ; preds = %loopEntry
  %101 = load i32, i32* %i, align 4, !dbg !32
  %102 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1 = icmp slt i32 %101, %102, !dbg !35
  store i1 %cmp1, i1* %cmp1.reg2mem
  %103 = load i32, i32* @x
  %104 = load i32, i32* @y
  %105 = sub i32 %103, 1765801422
  %106 = sub i32 %105, 1
  %107 = add i32 %106, 1765801422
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
  %129 = select i1 %127, i32 925179305, i32 -979368507
  store i32 %129, i32* %switchVar
  br label %loopEnd

originalBBpart212:                                ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %130 = select i1 %cmp1.reload, i32 1171261486, i32 1029020828
  store i32 %130, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !36, metadata !DIExpression()), !dbg !38
  %131 = load i8**, i8*** %argv.addr, align 8, !dbg !39
  %132 = load i32, i32* %i, align 4, !dbg !40
  %idxprom = sext i32 %132 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %131, i64 %idxprom, !dbg !39
  %133 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %133), !dbg !41
  store i32 %call, i32* %value, align 4, !dbg !38
  %134 = load i32, i32* %value, align 4, !dbg !42
  %call2 = call i32 @is_palindrome(i32 %134), !dbg !44
  %tobool = icmp ne i32 %call2, 0, !dbg !44
  %135 = select i1 %tobool, i32 -1227416222, i32 1537008020
  store i32 %135, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %136 = load i32, i32* @x
  %137 = load i32, i32* @y
  %138 = sub i32 %136, 1467832719
  %139 = sub i32 %138, 1
  %140 = add i32 %139, 1467832719
  %141 = sub i32 %136, 1
  %142 = mul i32 %136, %140
  %143 = urem i32 %142, 2
  %144 = icmp eq i32 %143, 0
  %145 = icmp slt i32 %137, 10
  %146 = and i1 %144, %145
  %147 = xor i1 %144, %145
  %148 = or i1 %146, %147
  %149 = or i1 %144, %145
  %150 = select i1 %148, i32 -1025743000, i32 -1274358616
  store i32 %150, i32* %switchVar
  br label %loopEnd

originalBB14:                                     ; preds = %loopEntry
  %151 = load i32, i32* %i, align 4, !dbg !45
  %152 = add i32 %151, -1600069112
  %153 = sub i32 %152, 1
  %154 = sub i32 %153, -1600069112
  %sub = sub nsw i32 %151, 1, !dbg !47
  store i32 %154, i32* %last_index, align 4, !dbg !48
  %155 = load i32, i32* @x
  %156 = load i32, i32* @y
  %157 = sub i32 0, 1
  %158 = add i32 %155, %157
  %159 = sub i32 %155, 1
  %160 = mul i32 %155, %158
  %161 = urem i32 %160, 2
  %162 = icmp eq i32 %161, 0
  %163 = icmp slt i32 %156, 10
  %164 = xor i1 %162, true
  %165 = xor i1 %163, true
  %166 = xor i1 true, true
  %167 = and i1 %164, true
  %168 = and i1 %162, %166
  %169 = and i1 %165, true
  %170 = and i1 %163, %166
  %171 = or i1 %167, %168
  %172 = or i1 %169, %170
  %173 = xor i1 %171, %172
  %174 = or i1 %164, %165
  %175 = xor i1 %174, true
  %176 = or i1 true, %166
  %177 = and i1 %175, %176
  %178 = or i1 %173, %177
  %179 = or i1 %162, %163
  %180 = select i1 %178, i32 463649095, i32 -1274358616
  store i32 %180, i32* %switchVar
  br label %loopEnd

originalBBpart216:                                ; preds = %loopEntry
  store i32 1537008020, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 2115119343, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %181 = load i32, i32* @x
  %182 = load i32, i32* @y
  %183 = sub i32 %181, -597246041
  %184 = sub i32 %183, 1
  %185 = add i32 %184, -597246041
  %186 = sub i32 %181, 1
  %187 = mul i32 %181, %185
  %188 = urem i32 %187, 2
  %189 = icmp eq i32 %188, 0
  %190 = icmp slt i32 %182, 10
  %191 = xor i1 %189, true
  %192 = xor i1 %190, true
  %193 = xor i1 true, true
  %194 = and i1 %191, true
  %195 = and i1 %189, %193
  %196 = and i1 %192, true
  %197 = and i1 %190, %193
  %198 = or i1 %194, %195
  %199 = or i1 %196, %197
  %200 = xor i1 %198, %199
  %201 = or i1 %191, %192
  %202 = xor i1 %201, true
  %203 = or i1 true, %193
  %204 = and i1 %202, %203
  %205 = or i1 %200, %204
  %206 = or i1 %189, %190
  %207 = select i1 %205, i32 -1627586823, i32 -1707752483
  store i32 %207, i32* %switchVar
  br label %loopEnd

originalBB18:                                     ; preds = %loopEntry
  %208 = load i32, i32* %i, align 4, !dbg !49
  %209 = add i32 %208, -2124430734
  %210 = add i32 %209, 1
  %211 = sub i32 %210, -2124430734
  %inc = add nsw i32 %208, 1, !dbg !49
  store i32 %211, i32* %i, align 4, !dbg !49
  %212 = load i32, i32* @x
  %213 = load i32, i32* @y
  %214 = add i32 %212, 1676832139
  %215 = sub i32 %214, 1
  %216 = sub i32 %215, 1676832139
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
  %238 = select i1 %236, i32 723680832, i32 -1707752483
  store i32 %238, i32* %switchVar
  br label %loopEnd

originalBBpart228:                                ; preds = %loopEntry
  store i32 -120021849, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %239 = load i32, i32* @x
  %240 = load i32, i32* @y
  %241 = sub i32 %239, -21307698
  %242 = sub i32 %241, 1
  %243 = add i32 %242, -21307698
  %244 = sub i32 %239, 1
  %245 = mul i32 %239, %243
  %246 = urem i32 %245, 2
  %247 = icmp eq i32 %246, 0
  %248 = icmp slt i32 %240, 10
  %249 = xor i1 %247, true
  %250 = xor i1 %248, true
  %251 = xor i1 true, true
  %252 = and i1 %249, true
  %253 = and i1 %247, %251
  %254 = and i1 %250, true
  %255 = and i1 %248, %251
  %256 = or i1 %252, %253
  %257 = or i1 %254, %255
  %258 = xor i1 %256, %257
  %259 = or i1 %249, %250
  %260 = xor i1 %259, true
  %261 = or i1 true, %251
  %262 = and i1 %260, %261
  %263 = or i1 %258, %262
  %264 = or i1 %247, %248
  %265 = select i1 %263, i32 309859120, i32 1897009927
  store i32 %265, i32* %switchVar
  br label %loopEnd

originalBB30:                                     ; preds = %loopEntry
  %266 = load i32, i32* %last_index, align 4, !dbg !50
  store i32 %266, i32* @result, align 4, !dbg !51
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !52
  store i32 0, i32* %retval, align 4, !dbg !53
  %267 = load i32, i32* @x
  %268 = load i32, i32* @y
  %269 = sub i32 0, 1
  %270 = add i32 %267, %269
  %271 = sub i32 %267, 1
  %272 = mul i32 %267, %270
  %273 = urem i32 %272, 2
  %274 = icmp eq i32 %273, 0
  %275 = icmp slt i32 %268, 10
  %276 = xor i1 %274, true
  %277 = xor i1 %275, true
  %278 = xor i1 true, true
  %279 = and i1 %276, true
  %280 = and i1 %274, %278
  %281 = and i1 %277, true
  %282 = and i1 %275, %278
  %283 = or i1 %279, %280
  %284 = or i1 %281, %282
  %285 = xor i1 %283, %284
  %286 = or i1 %276, %277
  %287 = xor i1 %286, true
  %288 = or i1 true, %278
  %289 = and i1 %287, %288
  %290 = or i1 %285, %289
  %291 = or i1 %274, %275
  %292 = select i1 %290, i32 164537686, i32 1897009927
  store i32 %292, i32* %switchVar
  br label %loopEnd

originalBBpart232:                                ; preds = %loopEntry
  store i32 -477938042, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %293 = load i32, i32* %retval, align 4, !dbg !54
  ret i32 %293, !dbg !54

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 1527328170, i32* %switchVar
  br label %loopEnd

originalBB6alteredBB:                             ; preds = %loopEntry
  store i32 -1, i32* %last_index, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !55, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %i, align 4, !dbg !31
  store i32 -15214178, i32* %switchVar
  br label %loopEnd

originalBB10alteredBB:                            ; preds = %loopEntry
  %294 = load i32, i32* %i, align 4, !dbg !32
  %295 = load i32, i32* %argc.addr, align 4, !dbg !34
  %cmp1alteredBB = icmp slt i32 %294, %295, !dbg !35
  store i32 -1293911702, i32* %switchVar
  br label %loopEnd

originalBB14alteredBB:                            ; preds = %loopEntry
  %296 = load i32, i32* %i, align 4, !dbg !45
  %297 = add i32 %296, -58377184
  %298 = sub i32 %297, 1
  %299 = sub i32 %298, -58377184
  %subalteredBB = sub nsw i32 %296, 1, !dbg !47
  store i32 %299, i32* %last_index, align 4, !dbg !48
  store i32 -1025743000, i32* %switchVar
  br label %loopEnd

originalBB18alteredBB:                            ; preds = %loopEntry
  %300 = load i32, i32* %i, align 4, !dbg !49
  %301 = sub i32 %300, 970551711
  %302 = sub i32 %301, 1
  %303 = add i32 %302, 970551711
  %_ = sub i32 %300, 1
  %gen = mul i32 %303, 1
  %304 = sub i32 0, 1
  %305 = add i32 %300, %304
  %_19 = sub i32 %300, 1
  %gen20 = mul i32 %305, 1
  %306 = add i32 0, 431056859
  %307 = sub i32 %306, %300
  %308 = sub i32 %307, 431056859
  %_21 = sub i32 0, %300
  %309 = sub i32 0, %308
  %310 = sub i32 0, 1
  %311 = add i32 %309, %310
  %312 = sub i32 0, %311
  %gen22 = add i32 %308, 1
  %313 = sub i32 0, 1
  %314 = add i32 %300, %313
  %_23 = sub i32 %300, 1
  %gen24 = mul i32 %314, 1
  %315 = sub i32 0, 1
  %316 = add i32 %300, %315
  %_25 = sub i32 %300, 1
  %gen26 = mul i32 %316, 1
  %317 = sub i32 0, 1
  %318 = sub i32 %300, %317
  %incalteredBB = add nsw i32 %300, 1, !dbg !49
  store i32 %318, i32* %i, align 4, !dbg !49
  store i32 -1627586823, i32* %switchVar
  br label %loopEnd

originalBB30alteredBB:                            ; preds = %loopEntry
  %319 = load i32, i32* %last_index, align 4, !dbg !50
  store i32 %319, i32* @result, align 4, !dbg !51
  %call5alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !52
  store i32 0, i32* %retval, align 4, !dbg !53
  store i32 309859120, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB30alteredBB, %originalBB18alteredBB, %originalBB14alteredBB, %originalBB10alteredBB, %originalBB6alteredBB, %originalBBalteredBB, %originalBBpart232, %originalBB30, %for.end, %originalBBpart228, %originalBB18, %for.inc, %if.end4, %originalBBpart216, %originalBB14, %if.then3, %for.body, %originalBBpart212, %originalBB10, %for.cond, %originalBBpart28, %originalBB6, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @is_palindrome(i32 %n) #0 !dbg !62 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %original = alloca i32, align 4
  %reversed = alloca i32, align 4
  %digit = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !65, metadata !DIExpression()), !dbg !66
  %0 = load i32, i32* %n.addr, align 4, !dbg !67
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1087912578, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 1087912578, label %first
    i32 1071195735, label %if.then
    i32 82428847, label %originalBB
    i32 -1360668525, label %originalBBpart2
    i32 1246634705, label %if.end
    i32 -1996438435, label %originalBB3
    i32 -1117536489, label %originalBBpart25
    i32 -710551903, label %while.cond
    i32 -1090341630, label %while.body
    i32 -726924246, label %while.end
    i32 -1228150989, label %return
    i32 -2054491303, label %originalBBalteredBB
    i32 781645806, label %originalBB3alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 0, !dbg !69
  %1 = select i1 %cmp, i32 1071195735, i32 1246634705
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
  %4 = sub i32 %2, -102989712
  %5 = sub i32 %4, 1
  %6 = add i32 %5, -102989712
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 82428847, i32 -2054491303
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !70
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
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
  %42 = select i1 %40, i32 -1360668525, i32 -2054491303
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1228150989, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %original, metadata !72, metadata !DIExpression()), !dbg !73
  %43 = load i32, i32* @x.1
  %44 = load i32, i32* @y.2
  %45 = sub i32 %43, -818368216
  %46 = sub i32 %45, 1
  %47 = add i32 %46, -818368216
  %48 = sub i32 %43, 1
  %49 = mul i32 %43, %47
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %44, 10
  %53 = and i1 %51, %52
  %54 = xor i1 %51, %52
  %55 = or i1 %53, %54
  %56 = or i1 %51, %52
  %57 = select i1 %55, i32 -1996438435, i32 781645806
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBB3:                                      ; preds = %loopEntry
  %58 = load i32, i32* %n.addr, align 4, !dbg !74
  store i32 %58, i32* %original, align 4, !dbg !73
  call void @llvm.dbg.declare(metadata i32* %reversed, metadata !75, metadata !DIExpression()), !dbg !76
  store i32 0, i32* %reversed, align 4, !dbg !76
  %59 = load i32, i32* @x.1
  %60 = load i32, i32* @y.2
  %61 = add i32 %59, -931373456
  %62 = sub i32 %61, 1
  %63 = sub i32 %62, -931373456
  %64 = sub i32 %59, 1
  %65 = mul i32 %59, %63
  %66 = urem i32 %65, 2
  %67 = icmp eq i32 %66, 0
  %68 = icmp slt i32 %60, 10
  %69 = and i1 %67, %68
  %70 = xor i1 %67, %68
  %71 = or i1 %69, %70
  %72 = or i1 %67, %68
  %73 = select i1 %71, i32 -1117536489, i32 781645806
  store i32 %73, i32* %switchVar
  br label %loopEnd

originalBBpart25:                                 ; preds = %loopEntry
  store i32 -710551903, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %74 = load i32, i32* %n.addr, align 4, !dbg !77
  %cmp1 = icmp sgt i32 %74, 0, !dbg !78
  %75 = select i1 %cmp1, i32 -1090341630, i32 -726924246
  store i32 %75, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !79, metadata !DIExpression()), !dbg !81
  %76 = load i32, i32* %n.addr, align 4, !dbg !82
  %rem = srem i32 %76, 10, !dbg !83
  store i32 %rem, i32* %digit, align 4, !dbg !81
  %77 = load i32, i32* %reversed, align 4, !dbg !84
  %mul = mul nsw i32 %77, 10, !dbg !85
  %78 = load i32, i32* %digit, align 4, !dbg !86
  %79 = add i32 %mul, -71445636
  %80 = add i32 %79, %78
  %81 = sub i32 %80, -71445636
  %add = add nsw i32 %mul, %78, !dbg !87
  store i32 %81, i32* %reversed, align 4, !dbg !88
  %82 = load i32, i32* %n.addr, align 4, !dbg !89
  %div = sdiv i32 %82, 10, !dbg !89
  store i32 %div, i32* %n.addr, align 4, !dbg !89
  store i32 -710551903, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %83 = load i32, i32* %original, align 4, !dbg !90
  %84 = load i32, i32* %reversed, align 4, !dbg !91
  %cmp2 = icmp eq i32 %83, %84, !dbg !92
  %conv = zext i1 %cmp2 to i32, !dbg !92
  store i32 %conv, i32* %retval, align 4, !dbg !93
  store i32 -1228150989, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %85 = load i32, i32* %retval, align 4, !dbg !94
  ret i32 %85, !dbg !94

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !70
  store i32 82428847, i32* %switchVar
  br label %loopEnd

originalBB3alteredBB:                             ; preds = %loopEntry
  %86 = load i32, i32* %n.addr, align 4, !dbg !74
  store i32 %86, i32* %original, align 4, !dbg !73
  call void @llvm.dbg.declare(metadata !4, metadata !95, metadata !DIExpression()), !dbg !76
  store i32 0, i32* %reversed, align 4, !dbg !76
  store i32 -1996438435, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB3alteredBB, %originalBBalteredBB, %while.end, %while.body, %while.cond, %originalBBpart25, %originalBB3, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/last_palindrome_index.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 43, type: !13, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 43, type: !7)
!19 = !DILocation(line: 43, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 43, type: !15)
!21 = !DILocation(line: 43, column: 26, scope: !12)
!22 = !DILocation(line: 44, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 44, column: 9)
!24 = !DILocation(line: 44, column: 14, scope: !23)
!25 = !DILocation(line: 45, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 44, column: 20)
!27 = !DILocalVariable(name: "last_index", scope: !12, file: !6, line: 48, type: !7)
!28 = !DILocation(line: 48, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 50, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 50, column: 5)
!31 = !DILocation(line: 50, column: 14, scope: !30)
!32 = !DILocation(line: 50, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 50, column: 5)
!34 = !DILocation(line: 50, column: 25, scope: !33)
!35 = !DILocation(line: 50, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 51, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 50, column: 36)
!38 = !DILocation(line: 51, column: 13, scope: !37)
!39 = !DILocation(line: 51, column: 26, scope: !37)
!40 = !DILocation(line: 51, column: 31, scope: !37)
!41 = !DILocation(line: 51, column: 21, scope: !37)
!42 = !DILocation(line: 52, column: 27, scope: !43)
!43 = distinct !DILexicalBlock(scope: !37, file: !6, line: 52, column: 13)
!44 = !DILocation(line: 52, column: 13, scope: !43)
!45 = !DILocation(line: 53, column: 26, scope: !46)
!46 = distinct !DILexicalBlock(scope: !43, file: !6, line: 52, column: 35)
!47 = !DILocation(line: 53, column: 28, scope: !46)
!48 = !DILocation(line: 53, column: 24, scope: !46)
!49 = !DILocation(line: 50, column: 31, scope: !33)
!50 = !DILocation(line: 58, column: 14, scope: !12)
!51 = !DILocation(line: 58, column: 12, scope: !12)
!52 = !DILocation(line: 60, column: 5, scope: !12)
!53 = !DILocation(line: 62, column: 5, scope: !12)
!54 = !DILocation(line: 63, column: 1, scope: !12)
!55 = !DILocalVariable(name: "i", scope: !56, file: !6, line: 50, type: !7)
!56 = distinct !DILexicalBlock(scope: !57, file: !6, line: 50, column: 5)
!57 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 43, type: !13, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !58, retainedNodes: !4)
!58 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !59, splitDebugInlining: false, nameTableKind: None)
!59 = !{!60}
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(name: "result", scope: !58, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!62 = distinct !DISubprogram(name: "is_palindrome", scope: !6, file: !6, line: 29, type: !63, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!63 = !DISubroutineType(types: !64)
!64 = !{!7, !7}
!65 = !DILocalVariable(name: "n", arg: 1, scope: !62, file: !6, line: 29, type: !7)
!66 = !DILocation(line: 29, column: 30, scope: !62)
!67 = !DILocation(line: 30, column: 9, scope: !68)
!68 = distinct !DILexicalBlock(scope: !62, file: !6, line: 30, column: 9)
!69 = !DILocation(line: 30, column: 11, scope: !68)
!70 = !DILocation(line: 31, column: 9, scope: !71)
!71 = distinct !DILexicalBlock(scope: !68, file: !6, line: 30, column: 16)
!72 = !DILocalVariable(name: "original", scope: !62, file: !6, line: 33, type: !7)
!73 = !DILocation(line: 33, column: 9, scope: !62)
!74 = !DILocation(line: 33, column: 20, scope: !62)
!75 = !DILocalVariable(name: "reversed", scope: !62, file: !6, line: 34, type: !7)
!76 = !DILocation(line: 34, column: 9, scope: !62)
!77 = !DILocation(line: 35, column: 12, scope: !62)
!78 = !DILocation(line: 35, column: 14, scope: !62)
!79 = !DILocalVariable(name: "digit", scope: !80, file: !6, line: 36, type: !7)
!80 = distinct !DILexicalBlock(scope: !62, file: !6, line: 35, column: 19)
!81 = !DILocation(line: 36, column: 13, scope: !80)
!82 = !DILocation(line: 36, column: 21, scope: !80)
!83 = !DILocation(line: 36, column: 23, scope: !80)
!84 = !DILocation(line: 37, column: 20, scope: !80)
!85 = !DILocation(line: 37, column: 29, scope: !80)
!86 = !DILocation(line: 37, column: 36, scope: !80)
!87 = !DILocation(line: 37, column: 34, scope: !80)
!88 = !DILocation(line: 37, column: 18, scope: !80)
!89 = !DILocation(line: 38, column: 11, scope: !80)
!90 = !DILocation(line: 40, column: 12, scope: !62)
!91 = !DILocation(line: 40, column: 24, scope: !62)
!92 = !DILocation(line: 40, column: 21, scope: !62)
!93 = !DILocation(line: 40, column: 5, scope: !62)
!94 = !DILocation(line: 41, column: 1, scope: !62)
!95 = !DILocalVariable(name: "reversed", scope: !96, file: !6, line: 34, type: !7)
!96 = distinct !DISubprogram(name: "is_palindrome", scope: !6, file: !6, line: 29, type: !63, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !97, retainedNodes: !4)
!97 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !98, splitDebugInlining: false, nameTableKind: None)
!98 = !{!99}
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(name: "result", scope: !97, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)

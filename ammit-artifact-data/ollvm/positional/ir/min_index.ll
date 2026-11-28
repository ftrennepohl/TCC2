; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/min_index.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_index.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem29 = alloca i32
  %cmp4.reg2mem = alloca i1
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %min_value = alloca i32, align 4
  %min_index = alloca i32, align 4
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
  store i32 439498389, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar28 = load i32, i32* %switchVar
  switch i32 %switchVar28, label %switchDefault [
    i32 439498389, label %first
    i32 -171100836, label %if.then
    i32 273929949, label %originalBB
    i32 -1556587534, label %originalBBpart2
    i32 -2028260773, label %if.end
    i32 600853937, label %originalBB8
    i32 2120698079, label %originalBBpart210
    i32 1513265121, label %for.cond
    i32 390169471, label %originalBB12
    i32 2098049946, label %originalBBpart214
    i32 -652652364, label %for.body
    i32 1628606938, label %originalBB16
    i32 -177732663, label %originalBBpart218
    i32 -1867773942, label %if.then5
    i32 1029671303, label %if.end6
    i32 1800226495, label %for.inc
    i32 -1289449462, label %for.end
    i32 -2000423953, label %originalBB20
    i32 -1461985110, label %originalBBpart222
    i32 -341859656, label %return
    i32 -923092400, label %originalBB24
    i32 -1572259089, label %originalBBpart226
    i32 1491922123, label %originalBBalteredBB
    i32 1166350433, label %originalBB8alteredBB
    i32 33037254, label %originalBB12alteredBB
    i32 -1463538115, label %originalBB16alteredBB
    i32 -2022106343, label %originalBB20alteredBB
    i32 -454716880, label %originalBB24alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -171100836, i32 -2028260773
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 0, 1
  %5 = add i32 %2, %4
  %6 = sub i32 %2, 1
  %7 = mul i32 %2, %5
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %3, 10
  %11 = and i1 %9, %10
  %12 = xor i1 %9, %10
  %13 = or i1 %11, %12
  %14 = or i1 %9, %10
  %15 = select i1 %13, i32 273929949, i32 1491922123
  store i32 %15, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = add i32 %16, 1040230919
  %19 = sub i32 %18, 1
  %20 = sub i32 %19, 1040230919
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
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
  %42 = select i1 %40, i32 -1556587534, i32 1491922123
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -341859656, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min_value, metadata !27, metadata !DIExpression()), !dbg !28
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 0, 1
  %46 = add i32 %43, %45
  %47 = sub i32 %43, 1
  %48 = mul i32 %43, %46
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %44, 10
  %52 = xor i1 %50, true
  %53 = xor i1 %51, true
  %54 = xor i1 false, true
  %55 = and i1 %52, false
  %56 = and i1 %50, %54
  %57 = and i1 %53, false
  %58 = and i1 %51, %54
  %59 = or i1 %55, %56
  %60 = or i1 %57, %58
  %61 = xor i1 %59, %60
  %62 = or i1 %52, %53
  %63 = xor i1 %62, true
  %64 = or i1 false, %54
  %65 = and i1 %63, %64
  %66 = or i1 %61, %65
  %67 = or i1 %50, %51
  %68 = select i1 %66, i32 600853937, i32 1166350433
  store i32 %68, i32* %switchVar
  br label %loopEnd

originalBB8:                                      ; preds = %loopEntry
  %69 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %69, i64 1, !dbg !29
  %70 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %70), !dbg !30
  store i32 %call, i32* %min_value, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %min_index, metadata !31, metadata !DIExpression()), !dbg !32
  store i32 0, i32* %min_index, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !33, metadata !DIExpression()), !dbg !35
  store i32 2, i32* %i, align 4, !dbg !35
  %71 = load i32, i32* @x
  %72 = load i32, i32* @y
  %73 = sub i32 %71, -560862531
  %74 = sub i32 %73, 1
  %75 = add i32 %74, -560862531
  %76 = sub i32 %71, 1
  %77 = mul i32 %71, %75
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %72, 10
  %81 = xor i1 %79, true
  %82 = xor i1 %80, true
  %83 = xor i1 true, true
  %84 = and i1 %81, true
  %85 = and i1 %79, %83
  %86 = and i1 %82, true
  %87 = and i1 %80, %83
  %88 = or i1 %84, %85
  %89 = or i1 %86, %87
  %90 = xor i1 %88, %89
  %91 = or i1 %81, %82
  %92 = xor i1 %91, true
  %93 = or i1 true, %83
  %94 = and i1 %92, %93
  %95 = or i1 %90, %94
  %96 = or i1 %79, %80
  %97 = select i1 %95, i32 2120698079, i32 1166350433
  store i32 %97, i32* %switchVar
  br label %loopEnd

originalBBpart210:                                ; preds = %loopEntry
  store i32 1513265121, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %98 = load i32, i32* @x
  %99 = load i32, i32* @y
  %100 = add i32 %98, 1654042703
  %101 = sub i32 %100, 1
  %102 = sub i32 %101, 1654042703
  %103 = sub i32 %98, 1
  %104 = mul i32 %98, %102
  %105 = urem i32 %104, 2
  %106 = icmp eq i32 %105, 0
  %107 = icmp slt i32 %99, 10
  %108 = and i1 %106, %107
  %109 = xor i1 %106, %107
  %110 = or i1 %108, %109
  %111 = or i1 %106, %107
  %112 = select i1 %110, i32 390169471, i32 33037254
  store i32 %112, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  %113 = load i32, i32* %i, align 4, !dbg !36
  %114 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp1 = icmp slt i32 %113, %114, !dbg !39
  store i1 %cmp1, i1* %cmp1.reg2mem
  %115 = load i32, i32* @x
  %116 = load i32, i32* @y
  %117 = add i32 %115, 337461173
  %118 = sub i32 %117, 1
  %119 = sub i32 %118, 337461173
  %120 = sub i32 %115, 1
  %121 = mul i32 %115, %119
  %122 = urem i32 %121, 2
  %123 = icmp eq i32 %122, 0
  %124 = icmp slt i32 %116, 10
  %125 = xor i1 %123, true
  %126 = xor i1 %124, true
  %127 = xor i1 true, true
  %128 = and i1 %125, true
  %129 = and i1 %123, %127
  %130 = and i1 %126, true
  %131 = and i1 %124, %127
  %132 = or i1 %128, %129
  %133 = or i1 %130, %131
  %134 = xor i1 %132, %133
  %135 = or i1 %125, %126
  %136 = xor i1 %135, true
  %137 = or i1 true, %127
  %138 = and i1 %136, %137
  %139 = or i1 %134, %138
  %140 = or i1 %123, %124
  %141 = select i1 %139, i32 2098049946, i32 33037254
  store i32 %141, i32* %switchVar
  br label %loopEnd

originalBBpart214:                                ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %142 = select i1 %cmp1.reload, i32 -652652364, i32 -1289449462
  store i32 %142, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !40, metadata !DIExpression()), !dbg !42
  %143 = load i32, i32* @x
  %144 = load i32, i32* @y
  %145 = add i32 %143, -2082536613
  %146 = sub i32 %145, 1
  %147 = sub i32 %146, -2082536613
  %148 = sub i32 %143, 1
  %149 = mul i32 %143, %147
  %150 = urem i32 %149, 2
  %151 = icmp eq i32 %150, 0
  %152 = icmp slt i32 %144, 10
  %153 = xor i1 %151, true
  %154 = xor i1 %152, true
  %155 = xor i1 true, true
  %156 = and i1 %153, true
  %157 = and i1 %151, %155
  %158 = and i1 %154, true
  %159 = and i1 %152, %155
  %160 = or i1 %156, %157
  %161 = or i1 %158, %159
  %162 = xor i1 %160, %161
  %163 = or i1 %153, %154
  %164 = xor i1 %163, true
  %165 = or i1 true, %155
  %166 = and i1 %164, %165
  %167 = or i1 %162, %166
  %168 = or i1 %151, %152
  %169 = select i1 %167, i32 1628606938, i32 -1463538115
  store i32 %169, i32* %switchVar
  br label %loopEnd

originalBB16:                                     ; preds = %loopEntry
  %170 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %171 = load i32, i32* %i, align 4, !dbg !44
  %idxprom = sext i32 %171 to i64, !dbg !43
  %arrayidx2 = getelementptr inbounds i8*, i8** %170, i64 %idxprom, !dbg !43
  %172 = load i8*, i8** %arrayidx2, align 8, !dbg !43
  %call3 = call i32 @atoi(i8* %172), !dbg !45
  store i32 %call3, i32* %value, align 4, !dbg !42
  %173 = load i32, i32* %value, align 4, !dbg !46
  %174 = load i32, i32* %min_value, align 4, !dbg !48
  %cmp4 = icmp slt i32 %173, %174, !dbg !49
  store i1 %cmp4, i1* %cmp4.reg2mem
  %175 = load i32, i32* @x
  %176 = load i32, i32* @y
  %177 = add i32 %175, -130228437
  %178 = sub i32 %177, 1
  %179 = sub i32 %178, -130228437
  %180 = sub i32 %175, 1
  %181 = mul i32 %175, %179
  %182 = urem i32 %181, 2
  %183 = icmp eq i32 %182, 0
  %184 = icmp slt i32 %176, 10
  %185 = and i1 %183, %184
  %186 = xor i1 %183, %184
  %187 = or i1 %185, %186
  %188 = or i1 %183, %184
  %189 = select i1 %187, i32 -177732663, i32 -1463538115
  store i32 %189, i32* %switchVar
  br label %loopEnd

originalBBpart218:                                ; preds = %loopEntry
  %cmp4.reload = load volatile i1, i1* %cmp4.reg2mem
  %190 = select i1 %cmp4.reload, i32 -1867773942, i32 1029671303
  store i32 %190, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %191 = load i32, i32* %value, align 4, !dbg !50
  store i32 %191, i32* %min_value, align 4, !dbg !52
  %192 = load i32, i32* %i, align 4, !dbg !53
  %193 = add i32 %192, -393638644
  %194 = sub i32 %193, 1
  %195 = sub i32 %194, -393638644
  %sub = sub nsw i32 %192, 1, !dbg !54
  store i32 %195, i32* %min_index, align 4, !dbg !55
  store i32 1029671303, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  store i32 1800226495, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %196 = load i32, i32* %i, align 4, !dbg !56
  %197 = sub i32 0, 1
  %198 = sub i32 %196, %197
  %inc = add nsw i32 %196, 1, !dbg !56
  store i32 %198, i32* %i, align 4, !dbg !56
  store i32 1513265121, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %199 = load i32, i32* @x
  %200 = load i32, i32* @y
  %201 = add i32 %199, -967126450
  %202 = sub i32 %201, 1
  %203 = sub i32 %202, -967126450
  %204 = sub i32 %199, 1
  %205 = mul i32 %199, %203
  %206 = urem i32 %205, 2
  %207 = icmp eq i32 %206, 0
  %208 = icmp slt i32 %200, 10
  %209 = and i1 %207, %208
  %210 = xor i1 %207, %208
  %211 = or i1 %209, %210
  %212 = or i1 %207, %208
  %213 = select i1 %211, i32 -2000423953, i32 -2022106343
  store i32 %213, i32* %switchVar
  br label %loopEnd

originalBB20:                                     ; preds = %loopEntry
  %214 = load i32, i32* %min_index, align 4, !dbg !57
  store i32 %214, i32* @result, align 4, !dbg !58
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !59
  store i32 0, i32* %retval, align 4, !dbg !60
  %215 = load i32, i32* @x
  %216 = load i32, i32* @y
  %217 = sub i32 %215, -825875499
  %218 = sub i32 %217, 1
  %219 = add i32 %218, -825875499
  %220 = sub i32 %215, 1
  %221 = mul i32 %215, %219
  %222 = urem i32 %221, 2
  %223 = icmp eq i32 %222, 0
  %224 = icmp slt i32 %216, 10
  %225 = xor i1 %223, true
  %226 = xor i1 %224, true
  %227 = xor i1 false, true
  %228 = and i1 %225, false
  %229 = and i1 %223, %227
  %230 = and i1 %226, false
  %231 = and i1 %224, %227
  %232 = or i1 %228, %229
  %233 = or i1 %230, %231
  %234 = xor i1 %232, %233
  %235 = or i1 %225, %226
  %236 = xor i1 %235, true
  %237 = or i1 false, %227
  %238 = and i1 %236, %237
  %239 = or i1 %234, %238
  %240 = or i1 %223, %224
  %241 = select i1 %239, i32 -1461985110, i32 -2022106343
  store i32 %241, i32* %switchVar
  br label %loopEnd

originalBBpart222:                                ; preds = %loopEntry
  store i32 -341859656, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %242 = load i32, i32* @x
  %243 = load i32, i32* @y
  %244 = add i32 %242, 1965315315
  %245 = sub i32 %244, 1
  %246 = sub i32 %245, 1965315315
  %247 = sub i32 %242, 1
  %248 = mul i32 %242, %246
  %249 = urem i32 %248, 2
  %250 = icmp eq i32 %249, 0
  %251 = icmp slt i32 %243, 10
  %252 = xor i1 %250, true
  %253 = xor i1 %251, true
  %254 = xor i1 true, true
  %255 = and i1 %252, true
  %256 = and i1 %250, %254
  %257 = and i1 %253, true
  %258 = and i1 %251, %254
  %259 = or i1 %255, %256
  %260 = or i1 %257, %258
  %261 = xor i1 %259, %260
  %262 = or i1 %252, %253
  %263 = xor i1 %262, true
  %264 = or i1 true, %254
  %265 = and i1 %263, %264
  %266 = or i1 %261, %265
  %267 = or i1 %250, %251
  %268 = select i1 %266, i32 -923092400, i32 -454716880
  store i32 %268, i32* %switchVar
  br label %loopEnd

originalBB24:                                     ; preds = %loopEntry
  %269 = load i32, i32* %retval, align 4, !dbg !61
  store i32 %269, i32* %.reg2mem29
  %270 = load i32, i32* @x
  %271 = load i32, i32* @y
  %272 = sub i32 %270, 1541525205
  %273 = sub i32 %272, 1
  %274 = add i32 %273, 1541525205
  %275 = sub i32 %270, 1
  %276 = mul i32 %270, %274
  %277 = urem i32 %276, 2
  %278 = icmp eq i32 %277, 0
  %279 = icmp slt i32 %271, 10
  %280 = and i1 %278, %279
  %281 = xor i1 %278, %279
  %282 = or i1 %280, %281
  %283 = or i1 %278, %279
  %284 = select i1 %282, i32 -1572259089, i32 -454716880
  store i32 %284, i32* %switchVar
  br label %loopEnd

originalBBpart226:                                ; preds = %loopEntry
  %.reload30 = load volatile i32, i32* %.reg2mem29
  ret i32 %.reload30, !dbg !61

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 273929949, i32* %switchVar
  br label %loopEnd

originalBB8alteredBB:                             ; preds = %loopEntry
  %285 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %285, i64 1, !dbg !29
  %286 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !29
  %callalteredBB = call i32 @atoi(i8* %286), !dbg !30
  store i32 %callalteredBB, i32* %min_value, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !62, metadata !DIExpression()), !dbg !32
  store i32 0, i32* %min_index, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata !4, metadata !68, metadata !DIExpression()), !dbg !35
  store i32 2, i32* %i, align 4, !dbg !35
  store i32 600853937, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  %287 = load i32, i32* %i, align 4, !dbg !36
  %288 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp1alteredBB = icmp slt i32 %287, %288, !dbg !39
  store i32 390169471, i32* %switchVar
  br label %loopEnd

originalBB16alteredBB:                            ; preds = %loopEntry
  %289 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %290 = load i32, i32* %i, align 4, !dbg !44
  %idxpromalteredBB = sext i32 %290 to i64, !dbg !43
  %arrayidx2alteredBB = getelementptr inbounds i8*, i8** %289, i64 %idxpromalteredBB, !dbg !43
  %291 = load i8*, i8** %arrayidx2alteredBB, align 8, !dbg !43
  %call3alteredBB = call i32 @atoi(i8* %291), !dbg !45
  store i32 %call3alteredBB, i32* %value, align 4, !dbg !42
  %292 = load i32, i32* %value, align 4, !dbg !46
  %293 = load i32, i32* %min_value, align 4, !dbg !48
  %cmp4alteredBB = icmp slt i32 %292, %293, !dbg !49
  store i32 1628606938, i32* %switchVar
  br label %loopEnd

originalBB20alteredBB:                            ; preds = %loopEntry
  %294 = load i32, i32* %min_index, align 4, !dbg !57
  store i32 %294, i32* @result, align 4, !dbg !58
  %call7alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !59
  store i32 0, i32* %retval, align 4, !dbg !60
  store i32 -2000423953, i32* %switchVar
  br label %loopEnd

originalBB24alteredBB:                            ; preds = %loopEntry
  %295 = load i32, i32* %retval, align 4, !dbg !61
  store i32 -923092400, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB24alteredBB, %originalBB20alteredBB, %originalBB16alteredBB, %originalBB12alteredBB, %originalBB8alteredBB, %originalBBalteredBB, %originalBB24, %return, %originalBBpart222, %originalBB20, %for.end, %for.inc, %if.end6, %if.then5, %originalBBpart218, %originalBB16, %for.body, %originalBBpart214, %originalBB12, %for.cond, %originalBBpart210, %originalBB8, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_index.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/min_index.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "min_value", scope: !12, file: !6, line: 26, type: !7)
!28 = !DILocation(line: 26, column: 9, scope: !12)
!29 = !DILocation(line: 26, column: 26, scope: !12)
!30 = !DILocation(line: 26, column: 21, scope: !12)
!31 = !DILocalVariable(name: "min_index", scope: !12, file: !6, line: 27, type: !7)
!32 = !DILocation(line: 27, column: 9, scope: !12)
!33 = !DILocalVariable(name: "i", scope: !34, file: !6, line: 29, type: !7)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 5)
!35 = !DILocation(line: 29, column: 14, scope: !34)
!36 = !DILocation(line: 29, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !6, line: 29, column: 5)
!38 = !DILocation(line: 29, column: 25, scope: !37)
!39 = !DILocation(line: 29, column: 23, scope: !37)
!40 = !DILocalVariable(name: "value", scope: !41, file: !6, line: 30, type: !7)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 29, column: 36)
!42 = !DILocation(line: 30, column: 13, scope: !41)
!43 = !DILocation(line: 30, column: 26, scope: !41)
!44 = !DILocation(line: 30, column: 31, scope: !41)
!45 = !DILocation(line: 30, column: 21, scope: !41)
!46 = !DILocation(line: 31, column: 13, scope: !47)
!47 = distinct !DILexicalBlock(scope: !41, file: !6, line: 31, column: 13)
!48 = !DILocation(line: 31, column: 21, scope: !47)
!49 = !DILocation(line: 31, column: 19, scope: !47)
!50 = !DILocation(line: 32, column: 25, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !6, line: 31, column: 32)
!52 = !DILocation(line: 32, column: 23, scope: !51)
!53 = !DILocation(line: 33, column: 25, scope: !51)
!54 = !DILocation(line: 33, column: 27, scope: !51)
!55 = !DILocation(line: 33, column: 23, scope: !51)
!56 = !DILocation(line: 29, column: 31, scope: !37)
!57 = !DILocation(line: 37, column: 14, scope: !12)
!58 = !DILocation(line: 37, column: 12, scope: !12)
!59 = !DILocation(line: 39, column: 5, scope: !12)
!60 = !DILocation(line: 40, column: 5, scope: !12)
!61 = !DILocation(line: 41, column: 1, scope: !12)
!62 = !DILocalVariable(name: "min_index", scope: !63, file: !6, line: 27, type: !7)
!63 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !64, retainedNodes: !4)
!64 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !65, splitDebugInlining: false, nameTableKind: None)
!65 = !{!66}
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "result", scope: !64, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!68 = !DILocalVariable(name: "i", scope: !69, file: !6, line: 29, type: !7)
!69 = distinct !DILexicalBlock(scope: !63, file: !6, line: 29, column: 5)

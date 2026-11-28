; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/local_minima.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/local_minima.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp9.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %left = alloca i32, align 4
  %current = alloca i32, align 4
  %right = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -25800996, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar66 = load i32, i32* %switchVar
  switch i32 %switchVar66, label %switchDefault [
    i32 -25800996, label %first
    i32 -1945807338, label %if.then
    i32 -1560193718, label %originalBB
    i32 -217965088, label %originalBBpart2
    i32 -1241888316, label %if.end
    i32 1008117081, label %originalBB15
    i32 -829110832, label %originalBBpart217
    i32 2092422821, label %for.cond
    i32 -1550105319, label %for.body
    i32 -497944140, label %originalBB19
    i32 -1430671546, label %originalBBpart244
    i32 1224415918, label %land.lhs.true
    i32 -395030318, label %if.then11
    i32 -897038236, label %originalBB46
    i32 1385759037, label %originalBBpart258
    i32 954430961, label %if.end12
    i32 -260313363, label %for.inc
    i32 1336438707, label %originalBB60
    i32 1094502143, label %originalBBpart264
    i32 483209306, label %for.end
    i32 -817792924, label %return
    i32 1291850579, label %originalBBalteredBB
    i32 2111959517, label %originalBB15alteredBB
    i32 1452511715, label %originalBB19alteredBB
    i32 585221763, label %originalBB46alteredBB
    i32 -1240963403, label %originalBB60alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 3, !dbg !24
  %1 = select i1 %cmp, i32 -1945807338, i32 -1241888316
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, -552329880
  %5 = sub i32 %4, 1
  %6 = add i32 %5, -552329880
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 -1560193718, i32 1291850579
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, -1980196218
  %20 = sub i32 %19, 1
  %21 = add i32 %20, -1980196218
  %22 = sub i32 %17, 1
  %23 = mul i32 %17, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %18, 10
  %27 = xor i1 %25, true
  %28 = xor i1 %26, true
  %29 = xor i1 true, true
  %30 = and i1 %27, true
  %31 = and i1 %25, %29
  %32 = and i1 %28, true
  %33 = and i1 %26, %29
  %34 = or i1 %30, %31
  %35 = or i1 %32, %33
  %36 = xor i1 %34, %35
  %37 = or i1 %27, %28
  %38 = xor i1 %37, true
  %39 = or i1 true, %29
  %40 = and i1 %38, %39
  %41 = or i1 %36, %40
  %42 = or i1 %25, %26
  %43 = select i1 %41, i32 -217965088, i32 1291850579
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -817792924, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !27, metadata !DIExpression()), !dbg !28
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = sub i32 %44, 1466788988
  %47 = sub i32 %46, 1
  %48 = add i32 %47, 1466788988
  %49 = sub i32 %44, 1
  %50 = mul i32 %44, %48
  %51 = urem i32 %50, 2
  %52 = icmp eq i32 %51, 0
  %53 = icmp slt i32 %45, 10
  %54 = xor i1 %52, true
  %55 = xor i1 %53, true
  %56 = xor i1 false, true
  %57 = and i1 %54, false
  %58 = and i1 %52, %56
  %59 = and i1 %55, false
  %60 = and i1 %53, %56
  %61 = or i1 %57, %58
  %62 = or i1 %59, %60
  %63 = xor i1 %61, %62
  %64 = or i1 %54, %55
  %65 = xor i1 %64, true
  %66 = or i1 false, %56
  %67 = and i1 %65, %66
  %68 = or i1 %63, %67
  %69 = or i1 %52, %53
  %70 = select i1 %68, i32 1008117081, i32 2111959517
  store i32 %70, i32* %switchVar
  br label %loopEnd

originalBB15:                                     ; preds = %loopEntry
  store i32 0, i32* %count, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 2, i32* %i, align 4, !dbg !31
  %71 = load i32, i32* @x
  %72 = load i32, i32* @y
  %73 = add i32 %71, 723842962
  %74 = sub i32 %73, 1
  %75 = sub i32 %74, 723842962
  %76 = sub i32 %71, 1
  %77 = mul i32 %71, %75
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %72, 10
  %81 = xor i1 %79, true
  %82 = xor i1 %80, true
  %83 = xor i1 false, true
  %84 = and i1 %81, false
  %85 = and i1 %79, %83
  %86 = and i1 %82, false
  %87 = and i1 %80, %83
  %88 = or i1 %84, %85
  %89 = or i1 %86, %87
  %90 = xor i1 %88, %89
  %91 = or i1 %81, %82
  %92 = xor i1 %91, true
  %93 = or i1 false, %83
  %94 = and i1 %92, %93
  %95 = or i1 %90, %94
  %96 = or i1 %79, %80
  %97 = select i1 %95, i32 -829110832, i32 2111959517
  store i32 %97, i32* %switchVar
  br label %loopEnd

originalBBpart217:                                ; preds = %loopEntry
  store i32 2092422821, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %98 = load i32, i32* %i, align 4, !dbg !32
  %99 = load i32, i32* %argc.addr, align 4, !dbg !34
  %100 = add i32 %99, -1714672403
  %101 = sub i32 %100, 1
  %102 = sub i32 %101, -1714672403
  %sub = sub nsw i32 %99, 1, !dbg !35
  %cmp1 = icmp slt i32 %98, %102, !dbg !36
  %103 = select i1 %cmp1, i32 -1550105319, i32 483209306
  store i32 %103, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %left, metadata !37, metadata !DIExpression()), !dbg !39
  %104 = load i32, i32* @x
  %105 = load i32, i32* @y
  %106 = add i32 %104, 178078550
  %107 = sub i32 %106, 1
  %108 = sub i32 %107, 178078550
  %109 = sub i32 %104, 1
  %110 = mul i32 %104, %108
  %111 = urem i32 %110, 2
  %112 = icmp eq i32 %111, 0
  %113 = icmp slt i32 %105, 10
  %114 = xor i1 %112, true
  %115 = xor i1 %113, true
  %116 = xor i1 false, true
  %117 = and i1 %114, false
  %118 = and i1 %112, %116
  %119 = and i1 %115, false
  %120 = and i1 %113, %116
  %121 = or i1 %117, %118
  %122 = or i1 %119, %120
  %123 = xor i1 %121, %122
  %124 = or i1 %114, %115
  %125 = xor i1 %124, true
  %126 = or i1 false, %116
  %127 = and i1 %125, %126
  %128 = or i1 %123, %127
  %129 = or i1 %112, %113
  %130 = select i1 %128, i32 -497944140, i32 1452511715
  store i32 %130, i32* %switchVar
  br label %loopEnd

originalBB19:                                     ; preds = %loopEntry
  %131 = load i8**, i8*** %argv.addr, align 8, !dbg !40
  %132 = load i32, i32* %i, align 4, !dbg !41
  %133 = add i32 %132, -1925984827
  %134 = sub i32 %133, 1
  %135 = sub i32 %134, -1925984827
  %sub2 = sub nsw i32 %132, 1, !dbg !42
  %idxprom = sext i32 %135 to i64, !dbg !40
  %arrayidx = getelementptr inbounds i8*, i8** %131, i64 %idxprom, !dbg !40
  %136 = load i8*, i8** %arrayidx, align 8, !dbg !40
  %call = call i32 @atoi(i8* %136), !dbg !43
  store i32 %call, i32* %left, align 4, !dbg !39
  call void @llvm.dbg.declare(metadata i32* %current, metadata !44, metadata !DIExpression()), !dbg !45
  %137 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %138 = load i32, i32* %i, align 4, !dbg !47
  %idxprom3 = sext i32 %138 to i64, !dbg !46
  %arrayidx4 = getelementptr inbounds i8*, i8** %137, i64 %idxprom3, !dbg !46
  %139 = load i8*, i8** %arrayidx4, align 8, !dbg !46
  %call5 = call i32 @atoi(i8* %139), !dbg !48
  store i32 %call5, i32* %current, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata i32* %right, metadata !49, metadata !DIExpression()), !dbg !50
  %140 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %141 = load i32, i32* %i, align 4, !dbg !52
  %142 = sub i32 0, %141
  %143 = sub i32 0, 1
  %144 = add i32 %142, %143
  %145 = sub i32 0, %144
  %add = add nsw i32 %141, 1, !dbg !53
  %idxprom6 = sext i32 %145 to i64, !dbg !51
  %arrayidx7 = getelementptr inbounds i8*, i8** %140, i64 %idxprom6, !dbg !51
  %146 = load i8*, i8** %arrayidx7, align 8, !dbg !51
  %call8 = call i32 @atoi(i8* %146), !dbg !54
  store i32 %call8, i32* %right, align 4, !dbg !50
  %147 = load i32, i32* %current, align 4, !dbg !55
  %148 = load i32, i32* %left, align 4, !dbg !57
  %cmp9 = icmp slt i32 %147, %148, !dbg !58
  store i1 %cmp9, i1* %cmp9.reg2mem
  %149 = load i32, i32* @x
  %150 = load i32, i32* @y
  %151 = sub i32 %149, 1292528732
  %152 = sub i32 %151, 1
  %153 = add i32 %152, 1292528732
  %154 = sub i32 %149, 1
  %155 = mul i32 %149, %153
  %156 = urem i32 %155, 2
  %157 = icmp eq i32 %156, 0
  %158 = icmp slt i32 %150, 10
  %159 = xor i1 %157, true
  %160 = xor i1 %158, true
  %161 = xor i1 true, true
  %162 = and i1 %159, true
  %163 = and i1 %157, %161
  %164 = and i1 %160, true
  %165 = and i1 %158, %161
  %166 = or i1 %162, %163
  %167 = or i1 %164, %165
  %168 = xor i1 %166, %167
  %169 = or i1 %159, %160
  %170 = xor i1 %169, true
  %171 = or i1 true, %161
  %172 = and i1 %170, %171
  %173 = or i1 %168, %172
  %174 = or i1 %157, %158
  %175 = select i1 %173, i32 -1430671546, i32 1452511715
  store i32 %175, i32* %switchVar
  br label %loopEnd

originalBBpart244:                                ; preds = %loopEntry
  %cmp9.reload = load volatile i1, i1* %cmp9.reg2mem
  %176 = select i1 %cmp9.reload, i32 1224415918, i32 954430961
  store i32 %176, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %177 = load i32, i32* %current, align 4, !dbg !59
  %178 = load i32, i32* %right, align 4, !dbg !60
  %cmp10 = icmp slt i32 %177, %178, !dbg !61
  %179 = select i1 %cmp10, i32 -395030318, i32 954430961
  store i32 %179, i32* %switchVar
  br label %loopEnd

if.then11:                                        ; preds = %loopEntry
  %180 = load i32, i32* @x
  %181 = load i32, i32* @y
  %182 = sub i32 %180, -1215890406
  %183 = sub i32 %182, 1
  %184 = add i32 %183, -1215890406
  %185 = sub i32 %180, 1
  %186 = mul i32 %180, %184
  %187 = urem i32 %186, 2
  %188 = icmp eq i32 %187, 0
  %189 = icmp slt i32 %181, 10
  %190 = and i1 %188, %189
  %191 = xor i1 %188, %189
  %192 = or i1 %190, %191
  %193 = or i1 %188, %189
  %194 = select i1 %192, i32 -897038236, i32 585221763
  store i32 %194, i32* %switchVar
  br label %loopEnd

originalBB46:                                     ; preds = %loopEntry
  %195 = load i32, i32* %count, align 4, !dbg !62
  %196 = sub i32 0, %195
  %197 = sub i32 0, 1
  %198 = add i32 %196, %197
  %199 = sub i32 0, %198
  %inc = add nsw i32 %195, 1, !dbg !62
  store i32 %199, i32* %count, align 4, !dbg !62
  %200 = load i32, i32* @x
  %201 = load i32, i32* @y
  %202 = add i32 %200, -897042155
  %203 = sub i32 %202, 1
  %204 = sub i32 %203, -897042155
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
  %226 = select i1 %224, i32 1385759037, i32 585221763
  store i32 %226, i32* %switchVar
  br label %loopEnd

originalBBpart258:                                ; preds = %loopEntry
  store i32 954430961, i32* %switchVar
  br label %loopEnd

if.end12:                                         ; preds = %loopEntry
  store i32 -260313363, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %227 = load i32, i32* @x
  %228 = load i32, i32* @y
  %229 = sub i32 0, 1
  %230 = add i32 %227, %229
  %231 = sub i32 %227, 1
  %232 = mul i32 %227, %230
  %233 = urem i32 %232, 2
  %234 = icmp eq i32 %233, 0
  %235 = icmp slt i32 %228, 10
  %236 = xor i1 %234, true
  %237 = xor i1 %235, true
  %238 = xor i1 false, true
  %239 = and i1 %236, false
  %240 = and i1 %234, %238
  %241 = and i1 %237, false
  %242 = and i1 %235, %238
  %243 = or i1 %239, %240
  %244 = or i1 %241, %242
  %245 = xor i1 %243, %244
  %246 = or i1 %236, %237
  %247 = xor i1 %246, true
  %248 = or i1 false, %238
  %249 = and i1 %247, %248
  %250 = or i1 %245, %249
  %251 = or i1 %234, %235
  %252 = select i1 %250, i32 1336438707, i32 -1240963403
  store i32 %252, i32* %switchVar
  br label %loopEnd

originalBB60:                                     ; preds = %loopEntry
  %253 = load i32, i32* %i, align 4, !dbg !64
  %254 = sub i32 0, %253
  %255 = sub i32 0, 1
  %256 = add i32 %254, %255
  %257 = sub i32 0, %256
  %inc13 = add nsw i32 %253, 1, !dbg !64
  store i32 %257, i32* %i, align 4, !dbg !64
  %258 = load i32, i32* @x
  %259 = load i32, i32* @y
  %260 = sub i32 %258, -406349025
  %261 = sub i32 %260, 1
  %262 = add i32 %261, -406349025
  %263 = sub i32 %258, 1
  %264 = mul i32 %258, %262
  %265 = urem i32 %264, 2
  %266 = icmp eq i32 %265, 0
  %267 = icmp slt i32 %259, 10
  %268 = and i1 %266, %267
  %269 = xor i1 %266, %267
  %270 = or i1 %268, %269
  %271 = or i1 %266, %267
  %272 = select i1 %270, i32 1094502143, i32 -1240963403
  store i32 %272, i32* %switchVar
  br label %loopEnd

originalBBpart264:                                ; preds = %loopEntry
  store i32 2092422821, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %273 = load i32, i32* %count, align 4, !dbg !65
  store i32 %273, i32* @result, align 4, !dbg !66
  %call14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !67
  store i32 0, i32* %retval, align 4, !dbg !68
  store i32 -817792924, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %274 = load i32, i32* %retval, align 4, !dbg !69
  ret i32 %274, !dbg !69

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1560193718, i32* %switchVar
  br label %loopEnd

originalBB15alteredBB:                            ; preds = %loopEntry
  store i32 0, i32* %count, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !70, metadata !DIExpression()), !dbg !31
  store i32 2, i32* %i, align 4, !dbg !31
  store i32 1008117081, i32* %switchVar
  br label %loopEnd

originalBB19alteredBB:                            ; preds = %loopEntry
  %275 = load i8**, i8*** %argv.addr, align 8, !dbg !40
  %276 = load i32, i32* %i, align 4, !dbg !41
  %277 = sub i32 0, 1
  %278 = add i32 %276, %277
  %_ = sub i32 %276, 1
  %gen = mul i32 %278, 1
  %279 = sub i32 %276, -333869168
  %280 = sub i32 %279, 1
  %281 = add i32 %280, -333869168
  %_20 = sub i32 %276, 1
  %gen21 = mul i32 %281, 1
  %282 = add i32 0, -2141739338
  %283 = sub i32 %282, %276
  %284 = sub i32 %283, -2141739338
  %_22 = sub i32 0, %276
  %285 = sub i32 %284, -1727811752
  %286 = add i32 %285, 1
  %287 = add i32 %286, -1727811752
  %gen23 = add i32 %284, 1
  %_24 = shl i32 %276, 1
  %288 = add i32 0, -960468261
  %289 = sub i32 %288, %276
  %290 = sub i32 %289, -960468261
  %_25 = sub i32 0, %276
  %291 = sub i32 %290, 295787151
  %292 = add i32 %291, 1
  %293 = add i32 %292, 295787151
  %gen26 = add i32 %290, 1
  %294 = sub i32 0, %276
  %295 = add i32 0, %294
  %_27 = sub i32 0, %276
  %296 = sub i32 0, 1
  %297 = sub i32 %295, %296
  %gen28 = add i32 %295, 1
  %298 = add i32 0, -1693582012
  %299 = sub i32 %298, %276
  %300 = sub i32 %299, -1693582012
  %_29 = sub i32 0, %276
  %301 = sub i32 0, %300
  %302 = sub i32 0, 1
  %303 = add i32 %301, %302
  %304 = sub i32 0, %303
  %gen30 = add i32 %300, 1
  %305 = sub i32 0, 1
  %306 = add i32 %276, %305
  %sub2alteredBB = sub nsw i32 %276, 1, !dbg !42
  %idxpromalteredBB = sext i32 %306 to i64, !dbg !40
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %275, i64 %idxpromalteredBB, !dbg !40
  %307 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !40
  %callalteredBB = call i32 @atoi(i8* %307), !dbg !43
  store i32 %callalteredBB, i32* %left, align 4, !dbg !39
  call void @llvm.dbg.declare(metadata !4, metadata !77, metadata !DIExpression()), !dbg !45
  %308 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %309 = load i32, i32* %i, align 4, !dbg !47
  %idxprom3alteredBB = sext i32 %309 to i64, !dbg !46
  %arrayidx4alteredBB = getelementptr inbounds i8*, i8** %308, i64 %idxprom3alteredBB, !dbg !46
  %310 = load i8*, i8** %arrayidx4alteredBB, align 8, !dbg !46
  %call5alteredBB = call i32 @atoi(i8* %310), !dbg !48
  store i32 %call5alteredBB, i32* %current, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata !4, metadata !86, metadata !DIExpression()), !dbg !50
  %311 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %312 = load i32, i32* %i, align 4, !dbg !52
  %313 = add i32 %312, 342435837
  %314 = sub i32 %313, 1
  %315 = sub i32 %314, 342435837
  %_31 = sub i32 %312, 1
  %gen32 = mul i32 %315, 1
  %_33 = shl i32 %312, 1
  %_34 = shl i32 %312, 1
  %_35 = shl i32 %312, 1
  %316 = add i32 %312, 395235314
  %317 = sub i32 %316, 1
  %318 = sub i32 %317, 395235314
  %_36 = sub i32 %312, 1
  %gen37 = mul i32 %318, 1
  %_38 = shl i32 %312, 1
  %319 = sub i32 0, 2073743935
  %320 = sub i32 %319, %312
  %321 = add i32 %320, 2073743935
  %_39 = sub i32 0, %312
  %322 = sub i32 0, %321
  %323 = sub i32 0, 1
  %324 = add i32 %322, %323
  %325 = sub i32 0, %324
  %gen40 = add i32 %321, 1
  %326 = sub i32 0, 2072979208
  %327 = sub i32 %326, %312
  %328 = add i32 %327, 2072979208
  %_41 = sub i32 0, %312
  %329 = sub i32 %328, -1903124627
  %330 = add i32 %329, 1
  %331 = add i32 %330, -1903124627
  %gen42 = add i32 %328, 1
  %332 = add i32 %312, -1126028352
  %333 = add i32 %332, 1
  %334 = sub i32 %333, -1126028352
  %addalteredBB = add nsw i32 %312, 1, !dbg !53
  %idxprom6alteredBB = sext i32 %334 to i64, !dbg !51
  %arrayidx7alteredBB = getelementptr inbounds i8*, i8** %311, i64 %idxprom6alteredBB, !dbg !51
  %335 = load i8*, i8** %arrayidx7alteredBB, align 8, !dbg !51
  %call8alteredBB = call i32 @atoi(i8* %335), !dbg !54
  store i32 %call8alteredBB, i32* %right, align 4, !dbg !50
  %336 = load i32, i32* %current, align 4, !dbg !55
  %337 = load i32, i32* %left, align 4, !dbg !57
  %cmp9alteredBB = icmp slt i32 %336, %337, !dbg !58
  store i32 -497944140, i32* %switchVar
  br label %loopEnd

originalBB46alteredBB:                            ; preds = %loopEntry
  %338 = load i32, i32* %count, align 4, !dbg !62
  %339 = sub i32 0, 1
  %340 = add i32 %338, %339
  %_47 = sub i32 %338, 1
  %gen48 = mul i32 %340, 1
  %341 = add i32 %338, 219923419
  %342 = sub i32 %341, 1
  %343 = sub i32 %342, 219923419
  %_49 = sub i32 %338, 1
  %gen50 = mul i32 %343, 1
  %_51 = shl i32 %338, 1
  %_52 = shl i32 %338, 1
  %_53 = shl i32 %338, 1
  %_54 = shl i32 %338, 1
  %344 = sub i32 0, 1
  %345 = add i32 %338, %344
  %_55 = sub i32 %338, 1
  %gen56 = mul i32 %345, 1
  %346 = sub i32 %338, -1022677868
  %347 = add i32 %346, 1
  %348 = add i32 %347, -1022677868
  %incalteredBB = add nsw i32 %338, 1, !dbg !62
  store i32 %348, i32* %count, align 4, !dbg !62
  store i32 -897038236, i32* %switchVar
  br label %loopEnd

originalBB60alteredBB:                            ; preds = %loopEntry
  %349 = load i32, i32* %i, align 4, !dbg !64
  %350 = sub i32 0, %349
  %351 = add i32 0, %350
  %_61 = sub i32 0, %349
  %352 = sub i32 %351, 346715230
  %353 = add i32 %352, 1
  %354 = add i32 %353, 346715230
  %gen62 = add i32 %351, 1
  %355 = sub i32 %349, 1719234088
  %356 = add i32 %355, 1
  %357 = add i32 %356, 1719234088
  %inc13alteredBB = add nsw i32 %349, 1, !dbg !64
  store i32 %357, i32* %i, align 4, !dbg !64
  store i32 1336438707, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB60alteredBB, %originalBB46alteredBB, %originalBB19alteredBB, %originalBB15alteredBB, %originalBBalteredBB, %for.end, %originalBBpart264, %originalBB60, %for.inc, %if.end12, %originalBBpart258, %originalBB46, %if.then11, %land.lhs.true, %originalBBpart244, %originalBB19, %for.body, %for.cond, %originalBBpart217, %originalBB15, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/local_minima.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/local_minima.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 30, type: !7)
!28 = !DILocation(line: 30, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 32, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 32, column: 5)
!31 = !DILocation(line: 32, column: 14, scope: !30)
!32 = !DILocation(line: 32, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 32, column: 5)
!34 = !DILocation(line: 32, column: 25, scope: !33)
!35 = !DILocation(line: 32, column: 30, scope: !33)
!36 = !DILocation(line: 32, column: 23, scope: !33)
!37 = !DILocalVariable(name: "left", scope: !38, file: !6, line: 33, type: !7)
!38 = distinct !DILexicalBlock(scope: !33, file: !6, line: 32, column: 40)
!39 = !DILocation(line: 33, column: 13, scope: !38)
!40 = !DILocation(line: 33, column: 25, scope: !38)
!41 = !DILocation(line: 33, column: 30, scope: !38)
!42 = !DILocation(line: 33, column: 32, scope: !38)
!43 = !DILocation(line: 33, column: 20, scope: !38)
!44 = !DILocalVariable(name: "current", scope: !38, file: !6, line: 34, type: !7)
!45 = !DILocation(line: 34, column: 13, scope: !38)
!46 = !DILocation(line: 34, column: 28, scope: !38)
!47 = !DILocation(line: 34, column: 33, scope: !38)
!48 = !DILocation(line: 34, column: 23, scope: !38)
!49 = !DILocalVariable(name: "right", scope: !38, file: !6, line: 35, type: !7)
!50 = !DILocation(line: 35, column: 13, scope: !38)
!51 = !DILocation(line: 35, column: 26, scope: !38)
!52 = !DILocation(line: 35, column: 31, scope: !38)
!53 = !DILocation(line: 35, column: 33, scope: !38)
!54 = !DILocation(line: 35, column: 21, scope: !38)
!55 = !DILocation(line: 37, column: 13, scope: !56)
!56 = distinct !DILexicalBlock(scope: !38, file: !6, line: 37, column: 13)
!57 = !DILocation(line: 37, column: 23, scope: !56)
!58 = !DILocation(line: 37, column: 21, scope: !56)
!59 = !DILocation(line: 37, column: 31, scope: !56)
!60 = !DILocation(line: 37, column: 41, scope: !56)
!61 = !DILocation(line: 37, column: 39, scope: !56)
!62 = !DILocation(line: 38, column: 18, scope: !63)
!63 = distinct !DILexicalBlock(scope: !56, file: !6, line: 37, column: 48)
!64 = !DILocation(line: 32, column: 35, scope: !33)
!65 = !DILocation(line: 42, column: 14, scope: !12)
!66 = !DILocation(line: 42, column: 12, scope: !12)
!67 = !DILocation(line: 44, column: 5, scope: !12)
!68 = !DILocation(line: 46, column: 5, scope: !12)
!69 = !DILocation(line: 47, column: 1, scope: !12)
!70 = !DILocalVariable(name: "i", scope: !71, file: !6, line: 32, type: !7)
!71 = distinct !DILexicalBlock(scope: !72, file: !6, line: 32, column: 5)
!72 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !73, retainedNodes: !4)
!73 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !74, splitDebugInlining: false, nameTableKind: None)
!74 = !{!75}
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(name: "result", scope: !73, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!77 = !DILocalVariable(name: "current", scope: !78, file: !6, line: 34, type: !7)
!78 = distinct !DILexicalBlock(scope: !79, file: !6, line: 32, column: 40)
!79 = distinct !DILexicalBlock(scope: !80, file: !6, line: 32, column: 5)
!80 = distinct !DILexicalBlock(scope: !81, file: !6, line: 32, column: 5)
!81 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !82, retainedNodes: !4)
!82 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !83, splitDebugInlining: false, nameTableKind: None)
!83 = !{!84}
!84 = !DIGlobalVariableExpression(var: !85, expr: !DIExpression())
!85 = distinct !DIGlobalVariable(name: "result", scope: !82, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!86 = !DILocalVariable(name: "right", scope: !78, file: !6, line: 35, type: !7)

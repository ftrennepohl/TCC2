; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/minmax.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/minmax.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp6.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %min = alloca i32, align 4
  %max = alloca i32, align 4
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
  store i32 -247826685, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar33 = load i32, i32* %switchVar
  switch i32 %switchVar33, label %switchDefault [
    i32 -247826685, label %first
    i32 -1808723208, label %if.then
    i32 -218344207, label %if.end
    i32 1718994690, label %originalBB
    i32 453431509, label %originalBBpart2
    i32 -915108998, label %for.cond
    i32 -905914142, label %for.body
    i32 -1350462130, label %if.then5
    i32 -1124767212, label %if.else
    i32 46489870, label %originalBB11
    i32 -1476242331, label %originalBBpart213
    i32 -1081253877, label %if.then7
    i32 -2057386446, label %originalBB15
    i32 -1587677782, label %originalBBpart217
    i32 152642087, label %if.end8
    i32 -1937760903, label %if.end9
    i32 -18484924, label %for.inc
    i32 -473760730, label %for.end
    i32 388290396, label %originalBB19
    i32 -1360910, label %originalBBpart231
    i32 -1729167241, label %return
    i32 913630557, label %originalBBalteredBB
    i32 -966501616, label %originalBB11alteredBB
    i32 570237322, label %originalBB15alteredBB
    i32 -1138903113, label %originalBB19alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -1808723208, i32 -218344207
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1729167241, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, 267114186
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 267114186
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
  %28 = select i1 %26, i32 1718994690, i32 913630557
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %29 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %29, i64 1, !dbg !29
  %30 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %30), !dbg !30
  store i32 %call, i32* %min, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %max, metadata !31, metadata !DIExpression()), !dbg !32
  %31 = load i32, i32* %min, align 4, !dbg !33
  store i32 %31, i32* %max, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !34, metadata !DIExpression()), !dbg !36
  store i32 2, i32* %i, align 4, !dbg !36
  %32 = load i32, i32* @x
  %33 = load i32, i32* @y
  %34 = add i32 %32, -384152161
  %35 = sub i32 %34, 1
  %36 = sub i32 %35, -384152161
  %37 = sub i32 %32, 1
  %38 = mul i32 %32, %36
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %33, 10
  %42 = xor i1 %40, true
  %43 = xor i1 %41, true
  %44 = xor i1 true, true
  %45 = and i1 %42, true
  %46 = and i1 %40, %44
  %47 = and i1 %43, true
  %48 = and i1 %41, %44
  %49 = or i1 %45, %46
  %50 = or i1 %47, %48
  %51 = xor i1 %49, %50
  %52 = or i1 %42, %43
  %53 = xor i1 %52, true
  %54 = or i1 true, %44
  %55 = and i1 %53, %54
  %56 = or i1 %51, %55
  %57 = or i1 %40, %41
  %58 = select i1 %56, i32 453431509, i32 913630557
  store i32 %58, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -915108998, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %59 = load i32, i32* %i, align 4, !dbg !37
  %60 = load i32, i32* %argc.addr, align 4, !dbg !39
  %cmp1 = icmp slt i32 %59, %60, !dbg !40
  %61 = select i1 %cmp1, i32 -905914142, i32 -473760730
  store i32 %61, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !41, metadata !DIExpression()), !dbg !43
  %62 = load i8**, i8*** %argv.addr, align 8, !dbg !44
  %63 = load i32, i32* %i, align 4, !dbg !45
  %idxprom = sext i32 %63 to i64, !dbg !44
  %arrayidx2 = getelementptr inbounds i8*, i8** %62, i64 %idxprom, !dbg !44
  %64 = load i8*, i8** %arrayidx2, align 8, !dbg !44
  %call3 = call i32 @atoi(i8* %64), !dbg !46
  store i32 %call3, i32* %value, align 4, !dbg !43
  %65 = load i32, i32* %value, align 4, !dbg !47
  %66 = load i32, i32* %min, align 4, !dbg !49
  %cmp4 = icmp slt i32 %65, %66, !dbg !50
  %67 = select i1 %cmp4, i32 -1350462130, i32 -1124767212
  store i32 %67, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %68 = load i32, i32* %value, align 4, !dbg !51
  store i32 %68, i32* %min, align 4, !dbg !53
  store i32 -1937760903, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %69 = load i32, i32* @x
  %70 = load i32, i32* @y
  %71 = add i32 %69, -517075324
  %72 = sub i32 %71, 1
  %73 = sub i32 %72, -517075324
  %74 = sub i32 %69, 1
  %75 = mul i32 %69, %73
  %76 = urem i32 %75, 2
  %77 = icmp eq i32 %76, 0
  %78 = icmp slt i32 %70, 10
  %79 = xor i1 %77, true
  %80 = xor i1 %78, true
  %81 = xor i1 false, true
  %82 = and i1 %79, false
  %83 = and i1 %77, %81
  %84 = and i1 %80, false
  %85 = and i1 %78, %81
  %86 = or i1 %82, %83
  %87 = or i1 %84, %85
  %88 = xor i1 %86, %87
  %89 = or i1 %79, %80
  %90 = xor i1 %89, true
  %91 = or i1 false, %81
  %92 = and i1 %90, %91
  %93 = or i1 %88, %92
  %94 = or i1 %77, %78
  %95 = select i1 %93, i32 46489870, i32 -966501616
  store i32 %95, i32* %switchVar
  br label %loopEnd

originalBB11:                                     ; preds = %loopEntry
  %96 = load i32, i32* %value, align 4, !dbg !54
  %97 = load i32, i32* %max, align 4, !dbg !56
  %cmp6 = icmp sgt i32 %96, %97, !dbg !57
  store i1 %cmp6, i1* %cmp6.reg2mem
  %98 = load i32, i32* @x
  %99 = load i32, i32* @y
  %100 = add i32 %98, -163719061
  %101 = sub i32 %100, 1
  %102 = sub i32 %101, -163719061
  %103 = sub i32 %98, 1
  %104 = mul i32 %98, %102
  %105 = urem i32 %104, 2
  %106 = icmp eq i32 %105, 0
  %107 = icmp slt i32 %99, 10
  %108 = and i1 %106, %107
  %109 = xor i1 %106, %107
  %110 = or i1 %108, %109
  %111 = or i1 %106, %107
  %112 = select i1 %110, i32 -1476242331, i32 -966501616
  store i32 %112, i32* %switchVar
  br label %loopEnd

originalBBpart213:                                ; preds = %loopEntry
  %cmp6.reload = load volatile i1, i1* %cmp6.reg2mem
  %113 = select i1 %cmp6.reload, i32 -1081253877, i32 152642087
  store i32 %113, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %114 = load i32, i32* @x
  %115 = load i32, i32* @y
  %116 = sub i32 %114, 210783800
  %117 = sub i32 %116, 1
  %118 = add i32 %117, 210783800
  %119 = sub i32 %114, 1
  %120 = mul i32 %114, %118
  %121 = urem i32 %120, 2
  %122 = icmp eq i32 %121, 0
  %123 = icmp slt i32 %115, 10
  %124 = xor i1 %122, true
  %125 = xor i1 %123, true
  %126 = xor i1 false, true
  %127 = and i1 %124, false
  %128 = and i1 %122, %126
  %129 = and i1 %125, false
  %130 = and i1 %123, %126
  %131 = or i1 %127, %128
  %132 = or i1 %129, %130
  %133 = xor i1 %131, %132
  %134 = or i1 %124, %125
  %135 = xor i1 %134, true
  %136 = or i1 false, %126
  %137 = and i1 %135, %136
  %138 = or i1 %133, %137
  %139 = or i1 %122, %123
  %140 = select i1 %138, i32 -2057386446, i32 570237322
  store i32 %140, i32* %switchVar
  br label %loopEnd

originalBB15:                                     ; preds = %loopEntry
  %141 = load i32, i32* %value, align 4, !dbg !58
  store i32 %141, i32* %max, align 4, !dbg !60
  %142 = load i32, i32* @x
  %143 = load i32, i32* @y
  %144 = sub i32 %142, 994776808
  %145 = sub i32 %144, 1
  %146 = add i32 %145, 994776808
  %147 = sub i32 %142, 1
  %148 = mul i32 %142, %146
  %149 = urem i32 %148, 2
  %150 = icmp eq i32 %149, 0
  %151 = icmp slt i32 %143, 10
  %152 = and i1 %150, %151
  %153 = xor i1 %150, %151
  %154 = or i1 %152, %153
  %155 = or i1 %150, %151
  %156 = select i1 %154, i32 -1587677782, i32 570237322
  store i32 %156, i32* %switchVar
  br label %loopEnd

originalBBpart217:                                ; preds = %loopEntry
  store i32 152642087, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  store i32 -1937760903, i32* %switchVar
  br label %loopEnd

if.end9:                                          ; preds = %loopEntry
  store i32 -18484924, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %157 = load i32, i32* %i, align 4, !dbg !61
  %158 = sub i32 0, 1
  %159 = sub i32 %157, %158
  %inc = add nsw i32 %157, 1, !dbg !61
  store i32 %159, i32* %i, align 4, !dbg !61
  store i32 -915108998, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %160 = load i32, i32* @x
  %161 = load i32, i32* @y
  %162 = sub i32 %160, -907717069
  %163 = sub i32 %162, 1
  %164 = add i32 %163, -907717069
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
  %186 = select i1 %184, i32 388290396, i32 -1138903113
  store i32 %186, i32* %switchVar
  br label %loopEnd

originalBB19:                                     ; preds = %loopEntry
  %187 = load i32, i32* %max, align 4, !dbg !62
  %shl = shl i32 %187, 16, !dbg !63
  %188 = load i32, i32* %min, align 4, !dbg !64
  %189 = xor i32 %188, -1
  %190 = xor i32 65535, -1
  %191 = xor i32 751663497, -1
  %192 = or i32 %189, %190
  %193 = or i32 751663497, %191
  %194 = xor i32 %192, -1
  %195 = and i32 %194, %193
  %and = and i32 %188, 65535, !dbg !65
  %196 = and i32 %shl, %195
  %197 = xor i32 %shl, %195
  %198 = or i32 %196, %197
  %or = or i32 %shl, %195, !dbg !66
  store i32 %198, i32* @result, align 4, !dbg !67
  %call10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !68
  store i32 0, i32* %retval, align 4, !dbg !69
  %199 = load i32, i32* @x
  %200 = load i32, i32* @y
  %201 = sub i32 %199, 1931863728
  %202 = sub i32 %201, 1
  %203 = add i32 %202, 1931863728
  %204 = sub i32 %199, 1
  %205 = mul i32 %199, %203
  %206 = urem i32 %205, 2
  %207 = icmp eq i32 %206, 0
  %208 = icmp slt i32 %200, 10
  %209 = xor i1 %207, true
  %210 = xor i1 %208, true
  %211 = xor i1 false, true
  %212 = and i1 %209, false
  %213 = and i1 %207, %211
  %214 = and i1 %210, false
  %215 = and i1 %208, %211
  %216 = or i1 %212, %213
  %217 = or i1 %214, %215
  %218 = xor i1 %216, %217
  %219 = or i1 %209, %210
  %220 = xor i1 %219, true
  %221 = or i1 false, %211
  %222 = and i1 %220, %221
  %223 = or i1 %218, %222
  %224 = or i1 %207, %208
  %225 = select i1 %223, i32 -1360910, i32 -1138903113
  store i32 %225, i32* %switchVar
  br label %loopEnd

originalBBpart231:                                ; preds = %loopEntry
  store i32 -1729167241, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %226 = load i32, i32* %retval, align 4, !dbg !70
  ret i32 %226, !dbg !70

originalBBalteredBB:                              ; preds = %loopEntry
  %227 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %227, i64 1, !dbg !29
  %228 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !29
  %callalteredBB = call i32 @atoi(i8* %228), !dbg !30
  store i32 %callalteredBB, i32* %min, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !71, metadata !DIExpression()), !dbg !32
  %229 = load i32, i32* %min, align 4, !dbg !33
  store i32 %229, i32* %max, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata !4, metadata !77, metadata !DIExpression()), !dbg !36
  store i32 2, i32* %i, align 4, !dbg !36
  store i32 1718994690, i32* %switchVar
  br label %loopEnd

originalBB11alteredBB:                            ; preds = %loopEntry
  %230 = load i32, i32* %value, align 4, !dbg !54
  %231 = load i32, i32* %max, align 4, !dbg !56
  %cmp6alteredBB = icmp sgt i32 %230, %231, !dbg !57
  store i32 46489870, i32* %switchVar
  br label %loopEnd

originalBB15alteredBB:                            ; preds = %loopEntry
  %232 = load i32, i32* %value, align 4, !dbg !58
  store i32 %232, i32* %max, align 4, !dbg !60
  store i32 -2057386446, i32* %switchVar
  br label %loopEnd

originalBB19alteredBB:                            ; preds = %loopEntry
  %233 = load i32, i32* %max, align 4, !dbg !62
  %234 = sub i32 %233, 1216406971
  %235 = sub i32 %234, 16
  %236 = add i32 %235, 1216406971
  %_ = sub i32 %233, 16
  %gen = mul i32 %236, 16
  %shlalteredBB = shl i32 %233, 16, !dbg !63
  %237 = load i32, i32* %min, align 4, !dbg !64
  %_20 = shl i32 %237, 65535
  %238 = sub i32 0, 1002504604
  %239 = sub i32 %238, %237
  %240 = add i32 %239, 1002504604
  %_21 = sub i32 0, %237
  %241 = sub i32 0, %240
  %242 = sub i32 0, 65535
  %243 = add i32 %241, %242
  %244 = sub i32 0, %243
  %gen22 = add i32 %240, 65535
  %245 = add i32 0, 123068691
  %246 = sub i32 %245, %237
  %247 = sub i32 %246, 123068691
  %_23 = sub i32 0, %237
  %248 = add i32 %247, 1386611128
  %249 = add i32 %248, 65535
  %250 = sub i32 %249, 1386611128
  %gen24 = add i32 %247, 65535
  %251 = sub i32 0, -936034826
  %252 = sub i32 %251, %237
  %253 = add i32 %252, -936034826
  %_25 = sub i32 0, %237
  %254 = add i32 %253, 1549340870
  %255 = add i32 %254, 65535
  %256 = sub i32 %255, 1549340870
  %gen26 = add i32 %253, 65535
  %_27 = shl i32 %237, 65535
  %257 = xor i32 65535, -1
  %258 = xor i32 %237, %257
  %259 = and i32 %258, %237
  %andalteredBB = and i32 %237, 65535, !dbg !65
  %260 = sub i32 0, %shlalteredBB
  %261 = add i32 0, %260
  %_28 = sub i32 0, %shlalteredBB
  %262 = sub i32 0, %261
  %263 = sub i32 0, %259
  %264 = add i32 %262, %263
  %265 = sub i32 0, %264
  %gen29 = add i32 %261, %259
  %266 = xor i32 %shlalteredBB, -1
  %267 = xor i32 %259, -1
  %268 = xor i32 134864887, -1
  %269 = and i32 %266, 134864887
  %270 = and i32 %shlalteredBB, %268
  %271 = and i32 %267, 134864887
  %272 = and i32 %259, %268
  %273 = or i32 %269, %270
  %274 = or i32 %271, %272
  %275 = xor i32 %273, %274
  %276 = or i32 %266, %267
  %277 = xor i32 %276, -1
  %278 = or i32 134864887, %268
  %279 = and i32 %277, %278
  %280 = or i32 %275, %279
  %oralteredBB = or i32 %shlalteredBB, %259, !dbg !66
  store i32 %280, i32* @result, align 4, !dbg !67
  %call10alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !68
  store i32 0, i32* %retval, align 4, !dbg !69
  store i32 388290396, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB19alteredBB, %originalBB15alteredBB, %originalBB11alteredBB, %originalBBalteredBB, %originalBBpart231, %originalBB19, %for.end, %for.inc, %if.end9, %if.end8, %originalBBpart217, %originalBB15, %if.then7, %originalBBpart213, %originalBB11, %if.else, %if.then5, %for.body, %for.cond, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/minmax.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/minmax.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 23, type: !7)
!19 = !DILocation(line: 23, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 23, type: !15)
!21 = !DILocation(line: 23, column: 26, scope: !12)
!22 = !DILocation(line: 24, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 24, column: 9)
!24 = !DILocation(line: 24, column: 14, scope: !23)
!25 = !DILocation(line: 25, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 24, column: 20)
!27 = !DILocalVariable(name: "min", scope: !12, file: !6, line: 28, type: !7)
!28 = !DILocation(line: 28, column: 9, scope: !12)
!29 = !DILocation(line: 28, column: 20, scope: !12)
!30 = !DILocation(line: 28, column: 15, scope: !12)
!31 = !DILocalVariable(name: "max", scope: !12, file: !6, line: 29, type: !7)
!32 = !DILocation(line: 29, column: 9, scope: !12)
!33 = !DILocation(line: 29, column: 15, scope: !12)
!34 = !DILocalVariable(name: "i", scope: !35, file: !6, line: 31, type: !7)
!35 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 5)
!36 = !DILocation(line: 31, column: 14, scope: !35)
!37 = !DILocation(line: 31, column: 21, scope: !38)
!38 = distinct !DILexicalBlock(scope: !35, file: !6, line: 31, column: 5)
!39 = !DILocation(line: 31, column: 25, scope: !38)
!40 = !DILocation(line: 31, column: 23, scope: !38)
!41 = !DILocalVariable(name: "value", scope: !42, file: !6, line: 32, type: !7)
!42 = distinct !DILexicalBlock(scope: !38, file: !6, line: 31, column: 36)
!43 = !DILocation(line: 32, column: 13, scope: !42)
!44 = !DILocation(line: 32, column: 26, scope: !42)
!45 = !DILocation(line: 32, column: 31, scope: !42)
!46 = !DILocation(line: 32, column: 21, scope: !42)
!47 = !DILocation(line: 33, column: 13, scope: !48)
!48 = distinct !DILexicalBlock(scope: !42, file: !6, line: 33, column: 13)
!49 = !DILocation(line: 33, column: 21, scope: !48)
!50 = !DILocation(line: 33, column: 19, scope: !48)
!51 = !DILocation(line: 34, column: 19, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !6, line: 33, column: 26)
!53 = !DILocation(line: 34, column: 17, scope: !52)
!54 = !DILocation(line: 35, column: 20, scope: !55)
!55 = distinct !DILexicalBlock(scope: !48, file: !6, line: 35, column: 20)
!56 = !DILocation(line: 35, column: 28, scope: !55)
!57 = !DILocation(line: 35, column: 26, scope: !55)
!58 = !DILocation(line: 36, column: 19, scope: !59)
!59 = distinct !DILexicalBlock(scope: !55, file: !6, line: 35, column: 33)
!60 = !DILocation(line: 36, column: 17, scope: !59)
!61 = !DILocation(line: 31, column: 31, scope: !38)
!62 = !DILocation(line: 41, column: 15, scope: !12)
!63 = !DILocation(line: 41, column: 19, scope: !12)
!64 = !DILocation(line: 41, column: 29, scope: !12)
!65 = !DILocation(line: 41, column: 33, scope: !12)
!66 = !DILocation(line: 41, column: 26, scope: !12)
!67 = !DILocation(line: 41, column: 12, scope: !12)
!68 = !DILocation(line: 43, column: 5, scope: !12)
!69 = !DILocation(line: 45, column: 5, scope: !12)
!70 = !DILocation(line: 46, column: 1, scope: !12)
!71 = !DILocalVariable(name: "max", scope: !72, file: !6, line: 29, type: !7)
!72 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !73, retainedNodes: !4)
!73 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !74, splitDebugInlining: false, nameTableKind: None)
!74 = !{!75}
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(name: "result", scope: !73, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!77 = !DILocalVariable(name: "i", scope: !78, file: !6, line: 31, type: !7)
!78 = distinct !DILexicalBlock(scope: !72, file: !6, line: 31, column: 5)

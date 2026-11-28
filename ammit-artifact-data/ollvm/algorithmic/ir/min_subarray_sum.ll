; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/min_subarray_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/min_subarray_sum.c"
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
  %global_min.reg2mem = alloca i32*
  %current_min.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem44 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, -1323709087
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -1323709087
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem44
  %switchVar = alloca i32
  store i32 -1516485446, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar43 = load i32, i32* %switchVar
  switch i32 %switchVar43, label %switchDefault [
    i32 -1516485446, label %first
    i32 -1831531442, label %originalBB
    i32 1716371161, label %originalBBpart2
    i32 889172919, label %if.then
    i32 -66820820, label %if.end
    i32 -1885676206, label %originalBB12
    i32 26837829, label %originalBBpart214
    i32 1567011927, label %for.cond
    i32 -1033223097, label %for.body
    i32 1163468857, label %if.then5
    i32 -1296378876, label %originalBB16
    i32 1228473634, label %originalBBpart229
    i32 211647510, label %if.else
    i32 -278094582, label %originalBB31
    i32 -361818244, label %originalBBpart233
    i32 -726619998, label %if.end7
    i32 -1156995810, label %if.then9
    i32 -1234078185, label %originalBB35
    i32 -1861764664, label %originalBBpart237
    i32 -1732164461, label %if.end10
    i32 1322252638, label %for.inc
    i32 683430077, label %for.end
    i32 -1481909273, label %originalBB39
    i32 452078573, label %originalBBpart241
    i32 1588198411, label %return
    i32 1075059619, label %originalBBalteredBB
    i32 990509877, label %originalBB12alteredBB
    i32 1075234445, label %originalBB16alteredBB
    i32 -828119238, label %originalBB31alteredBB
    i32 -1036209598, label %originalBB35alteredBB
    i32 -462253624, label %originalBB39alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload45 = load volatile i1, i1* %.reg2mem44
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload45, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, true
  %16 = and i1 %.reload45, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload45
  %26 = select i1 %24, i32 -1831531442, i32 1075059619
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %current_min = alloca i32, align 4
  store i32* %current_min, i32** %current_min.reg2mem
  %global_min = alloca i32, align 4
  store i32* %global_min, i32** %global_min.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %retval.reload49 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload49, align 4
  %argc.addr.reload51 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload51, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload54 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload54, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload50 = load volatile i32*, i32** %argc.addr.reg2mem
  %27 = load i32, i32* %argc.addr.reload50, align 4, !dbg !22
  %cmp = icmp sle i32 %27, 1, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = add i32 %28, -1260116040
  %31 = sub i32 %30, 1
  %32 = sub i32 %31, -1260116040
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
  %54 = select i1 %52, i32 1716371161, i32 1075059619
  store i32 %54, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %55 = select i1 %cmp.reload, i32 889172919, i32 -66820820
  store i32 %55, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload48 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload48, align 4, !dbg !25
  store i32 1588198411, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %current_min, metadata !27, metadata !DIExpression()), !dbg !28
  %56 = load i32, i32* @x
  %57 = load i32, i32* @y
  %58 = sub i32 %56, -707715851
  %59 = sub i32 %58, 1
  %60 = add i32 %59, -707715851
  %61 = sub i32 %56, 1
  %62 = mul i32 %56, %60
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %57, 10
  %66 = and i1 %64, %65
  %67 = xor i1 %64, %65
  %68 = or i1 %66, %67
  %69 = or i1 %64, %65
  %70 = select i1 %68, i32 -1885676206, i32 990509877
  store i32 %70, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  %argv.addr.reload53 = load volatile i8***, i8**** %argv.addr.reg2mem
  %71 = load i8**, i8*** %argv.addr.reload53, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %71, i64 1, !dbg !29
  %72 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %72), !dbg !30
  %current_min.reload67 = load volatile i32*, i32** %current_min.reg2mem
  store i32 %call, i32* %current_min.reload67, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %global_min, metadata !31, metadata !DIExpression()), !dbg !32
  %current_min.reload66 = load volatile i32*, i32** %current_min.reg2mem
  %73 = load i32, i32* %current_min.reload66, align 4, !dbg !33
  %global_min.reload73 = load volatile i32*, i32** %global_min.reg2mem
  store i32 %73, i32* %global_min.reload73, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !34, metadata !DIExpression()), !dbg !36
  %i.reload78 = load volatile i32*, i32** %i.reg2mem
  store i32 2, i32* %i.reload78, align 4, !dbg !36
  %74 = load i32, i32* @x
  %75 = load i32, i32* @y
  %76 = sub i32 %74, -709284579
  %77 = sub i32 %76, 1
  %78 = add i32 %77, -709284579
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
  %100 = select i1 %98, i32 26837829, i32 990509877
  store i32 %100, i32* %switchVar
  br label %loopEnd

originalBBpart214:                                ; preds = %loopEntry
  store i32 1567011927, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload77 = load volatile i32*, i32** %i.reg2mem
  %101 = load i32, i32* %i.reload77, align 4, !dbg !37
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %102 = load i32, i32* %argc.addr.reload, align 4, !dbg !39
  %cmp1 = icmp slt i32 %101, %102, !dbg !40
  %103 = select i1 %cmp1, i32 -1033223097, i32 683430077
  store i32 %103, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !41, metadata !DIExpression()), !dbg !43
  %argv.addr.reload52 = load volatile i8***, i8**** %argv.addr.reg2mem
  %104 = load i8**, i8*** %argv.addr.reload52, align 8, !dbg !44
  %i.reload76 = load volatile i32*, i32** %i.reg2mem
  %105 = load i32, i32* %i.reload76, align 4, !dbg !45
  %idxprom = sext i32 %105 to i64, !dbg !44
  %arrayidx2 = getelementptr inbounds i8*, i8** %104, i64 %idxprom, !dbg !44
  %106 = load i8*, i8** %arrayidx2, align 8, !dbg !44
  %call3 = call i32 @atoi(i8* %106), !dbg !46
  %value.reload84 = load volatile i32*, i32** %value.reg2mem
  store i32 %call3, i32* %value.reload84, align 4, !dbg !43
  %current_min.reload65 = load volatile i32*, i32** %current_min.reg2mem
  %107 = load i32, i32* %current_min.reload65, align 4, !dbg !47
  %value.reload83 = load volatile i32*, i32** %value.reg2mem
  %108 = load i32, i32* %value.reload83, align 4, !dbg !49
  %109 = add i32 %107, -1352233097
  %110 = add i32 %109, %108
  %111 = sub i32 %110, -1352233097
  %add = add nsw i32 %107, %108, !dbg !50
  %value.reload82 = load volatile i32*, i32** %value.reg2mem
  %112 = load i32, i32* %value.reload82, align 4, !dbg !51
  %cmp4 = icmp slt i32 %111, %112, !dbg !52
  %113 = select i1 %cmp4, i32 1163468857, i32 211647510
  store i32 %113, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %114 = load i32, i32* @x
  %115 = load i32, i32* @y
  %116 = sub i32 %114, -1508292308
  %117 = sub i32 %116, 1
  %118 = add i32 %117, -1508292308
  %119 = sub i32 %114, 1
  %120 = mul i32 %114, %118
  %121 = urem i32 %120, 2
  %122 = icmp eq i32 %121, 0
  %123 = icmp slt i32 %115, 10
  %124 = and i1 %122, %123
  %125 = xor i1 %122, %123
  %126 = or i1 %124, %125
  %127 = or i1 %122, %123
  %128 = select i1 %126, i32 -1296378876, i32 1075234445
  store i32 %128, i32* %switchVar
  br label %loopEnd

originalBB16:                                     ; preds = %loopEntry
  %current_min.reload64 = load volatile i32*, i32** %current_min.reg2mem
  %129 = load i32, i32* %current_min.reload64, align 4, !dbg !53
  %value.reload81 = load volatile i32*, i32** %value.reg2mem
  %130 = load i32, i32* %value.reload81, align 4, !dbg !55
  %131 = add i32 %129, -797517714
  %132 = add i32 %131, %130
  %133 = sub i32 %132, -797517714
  %add6 = add nsw i32 %129, %130, !dbg !56
  %current_min.reload63 = load volatile i32*, i32** %current_min.reg2mem
  store i32 %133, i32* %current_min.reload63, align 4, !dbg !57
  %134 = load i32, i32* @x
  %135 = load i32, i32* @y
  %136 = sub i32 %134, 253851965
  %137 = sub i32 %136, 1
  %138 = add i32 %137, 253851965
  %139 = sub i32 %134, 1
  %140 = mul i32 %134, %138
  %141 = urem i32 %140, 2
  %142 = icmp eq i32 %141, 0
  %143 = icmp slt i32 %135, 10
  %144 = xor i1 %142, true
  %145 = xor i1 %143, true
  %146 = xor i1 false, true
  %147 = and i1 %144, false
  %148 = and i1 %142, %146
  %149 = and i1 %145, false
  %150 = and i1 %143, %146
  %151 = or i1 %147, %148
  %152 = or i1 %149, %150
  %153 = xor i1 %151, %152
  %154 = or i1 %144, %145
  %155 = xor i1 %154, true
  %156 = or i1 false, %146
  %157 = and i1 %155, %156
  %158 = or i1 %153, %157
  %159 = or i1 %142, %143
  %160 = select i1 %158, i32 1228473634, i32 1075234445
  store i32 %160, i32* %switchVar
  br label %loopEnd

originalBBpart229:                                ; preds = %loopEntry
  store i32 -726619998, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %161 = load i32, i32* @x
  %162 = load i32, i32* @y
  %163 = add i32 %161, -348796875
  %164 = sub i32 %163, 1
  %165 = sub i32 %164, -348796875
  %166 = sub i32 %161, 1
  %167 = mul i32 %161, %165
  %168 = urem i32 %167, 2
  %169 = icmp eq i32 %168, 0
  %170 = icmp slt i32 %162, 10
  %171 = xor i1 %169, true
  %172 = xor i1 %170, true
  %173 = xor i1 true, true
  %174 = and i1 %171, true
  %175 = and i1 %169, %173
  %176 = and i1 %172, true
  %177 = and i1 %170, %173
  %178 = or i1 %174, %175
  %179 = or i1 %176, %177
  %180 = xor i1 %178, %179
  %181 = or i1 %171, %172
  %182 = xor i1 %181, true
  %183 = or i1 true, %173
  %184 = and i1 %182, %183
  %185 = or i1 %180, %184
  %186 = or i1 %169, %170
  %187 = select i1 %185, i32 -278094582, i32 -828119238
  store i32 %187, i32* %switchVar
  br label %loopEnd

originalBB31:                                     ; preds = %loopEntry
  %value.reload80 = load volatile i32*, i32** %value.reg2mem
  %188 = load i32, i32* %value.reload80, align 4, !dbg !58
  %current_min.reload62 = load volatile i32*, i32** %current_min.reg2mem
  store i32 %188, i32* %current_min.reload62, align 4, !dbg !60
  %189 = load i32, i32* @x
  %190 = load i32, i32* @y
  %191 = add i32 %189, 1143634196
  %192 = sub i32 %191, 1
  %193 = sub i32 %192, 1143634196
  %194 = sub i32 %189, 1
  %195 = mul i32 %189, %193
  %196 = urem i32 %195, 2
  %197 = icmp eq i32 %196, 0
  %198 = icmp slt i32 %190, 10
  %199 = xor i1 %197, true
  %200 = xor i1 %198, true
  %201 = xor i1 false, true
  %202 = and i1 %199, false
  %203 = and i1 %197, %201
  %204 = and i1 %200, false
  %205 = and i1 %198, %201
  %206 = or i1 %202, %203
  %207 = or i1 %204, %205
  %208 = xor i1 %206, %207
  %209 = or i1 %199, %200
  %210 = xor i1 %209, true
  %211 = or i1 false, %201
  %212 = and i1 %210, %211
  %213 = or i1 %208, %212
  %214 = or i1 %197, %198
  %215 = select i1 %213, i32 -361818244, i32 -828119238
  store i32 %215, i32* %switchVar
  br label %loopEnd

originalBBpart233:                                ; preds = %loopEntry
  store i32 -726619998, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  %current_min.reload61 = load volatile i32*, i32** %current_min.reg2mem
  %216 = load i32, i32* %current_min.reload61, align 4, !dbg !61
  %global_min.reload72 = load volatile i32*, i32** %global_min.reg2mem
  %217 = load i32, i32* %global_min.reload72, align 4, !dbg !63
  %cmp8 = icmp slt i32 %216, %217, !dbg !64
  %218 = select i1 %cmp8, i32 -1156995810, i32 -1732164461
  store i32 %218, i32* %switchVar
  br label %loopEnd

if.then9:                                         ; preds = %loopEntry
  %219 = load i32, i32* @x
  %220 = load i32, i32* @y
  %221 = add i32 %219, 487224540
  %222 = sub i32 %221, 1
  %223 = sub i32 %222, 487224540
  %224 = sub i32 %219, 1
  %225 = mul i32 %219, %223
  %226 = urem i32 %225, 2
  %227 = icmp eq i32 %226, 0
  %228 = icmp slt i32 %220, 10
  %229 = xor i1 %227, true
  %230 = xor i1 %228, true
  %231 = xor i1 false, true
  %232 = and i1 %229, false
  %233 = and i1 %227, %231
  %234 = and i1 %230, false
  %235 = and i1 %228, %231
  %236 = or i1 %232, %233
  %237 = or i1 %234, %235
  %238 = xor i1 %236, %237
  %239 = or i1 %229, %230
  %240 = xor i1 %239, true
  %241 = or i1 false, %231
  %242 = and i1 %240, %241
  %243 = or i1 %238, %242
  %244 = or i1 %227, %228
  %245 = select i1 %243, i32 -1234078185, i32 -1036209598
  store i32 %245, i32* %switchVar
  br label %loopEnd

originalBB35:                                     ; preds = %loopEntry
  %current_min.reload60 = load volatile i32*, i32** %current_min.reg2mem
  %246 = load i32, i32* %current_min.reload60, align 4, !dbg !65
  %global_min.reload71 = load volatile i32*, i32** %global_min.reg2mem
  store i32 %246, i32* %global_min.reload71, align 4, !dbg !67
  %247 = load i32, i32* @x
  %248 = load i32, i32* @y
  %249 = sub i32 0, 1
  %250 = add i32 %247, %249
  %251 = sub i32 %247, 1
  %252 = mul i32 %247, %250
  %253 = urem i32 %252, 2
  %254 = icmp eq i32 %253, 0
  %255 = icmp slt i32 %248, 10
  %256 = xor i1 %254, true
  %257 = xor i1 %255, true
  %258 = xor i1 false, true
  %259 = and i1 %256, false
  %260 = and i1 %254, %258
  %261 = and i1 %257, false
  %262 = and i1 %255, %258
  %263 = or i1 %259, %260
  %264 = or i1 %261, %262
  %265 = xor i1 %263, %264
  %266 = or i1 %256, %257
  %267 = xor i1 %266, true
  %268 = or i1 false, %258
  %269 = and i1 %267, %268
  %270 = or i1 %265, %269
  %271 = or i1 %254, %255
  %272 = select i1 %270, i32 -1861764664, i32 -1036209598
  store i32 %272, i32* %switchVar
  br label %loopEnd

originalBBpart237:                                ; preds = %loopEntry
  store i32 -1732164461, i32* %switchVar
  br label %loopEnd

if.end10:                                         ; preds = %loopEntry
  store i32 1322252638, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload75 = load volatile i32*, i32** %i.reg2mem
  %273 = load i32, i32* %i.reload75, align 4, !dbg !68
  %274 = sub i32 0, 1
  %275 = sub i32 %273, %274
  %inc = add nsw i32 %273, 1, !dbg !68
  %i.reload74 = load volatile i32*, i32** %i.reg2mem
  store i32 %275, i32* %i.reload74, align 4, !dbg !68
  store i32 1567011927, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %276 = load i32, i32* @x
  %277 = load i32, i32* @y
  %278 = add i32 %276, 1640038966
  %279 = sub i32 %278, 1
  %280 = sub i32 %279, 1640038966
  %281 = sub i32 %276, 1
  %282 = mul i32 %276, %280
  %283 = urem i32 %282, 2
  %284 = icmp eq i32 %283, 0
  %285 = icmp slt i32 %277, 10
  %286 = and i1 %284, %285
  %287 = xor i1 %284, %285
  %288 = or i1 %286, %287
  %289 = or i1 %284, %285
  %290 = select i1 %288, i32 -1481909273, i32 -462253624
  store i32 %290, i32* %switchVar
  br label %loopEnd

originalBB39:                                     ; preds = %loopEntry
  %global_min.reload70 = load volatile i32*, i32** %global_min.reg2mem
  %291 = load i32, i32* %global_min.reload70, align 4, !dbg !69
  store i32 %291, i32* @result, align 4, !dbg !70
  %call11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !71
  %retval.reload47 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload47, align 4, !dbg !72
  %292 = load i32, i32* @x
  %293 = load i32, i32* @y
  %294 = sub i32 %292, -2003464153
  %295 = sub i32 %294, 1
  %296 = add i32 %295, -2003464153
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
  %318 = select i1 %316, i32 452078573, i32 -462253624
  store i32 %318, i32* %switchVar
  br label %loopEnd

originalBBpart241:                                ; preds = %loopEntry
  store i32 1588198411, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload46 = load volatile i32*, i32** %retval.reg2mem
  %319 = load i32, i32* %retval.reload46, align 4, !dbg !73
  ret i32 %319, !dbg !73

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %current_minalteredBB = alloca i32, align 4
  %global_minalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !74, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !80, metadata !DIExpression()), !dbg !21
  %320 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %320, 1, !dbg !24
  store i32 -1831531442, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %321 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !29
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %321, i64 1, !dbg !29
  %322 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !29
  %callalteredBB = call i32 @atoi(i8* %322), !dbg !30
  %current_min.reload59 = load volatile i32*, i32** %current_min.reg2mem
  store i32 %callalteredBB, i32* %current_min.reload59, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !81, metadata !DIExpression()), !dbg !32
  %current_min.reload58 = load volatile i32*, i32** %current_min.reg2mem
  %323 = load i32, i32* %current_min.reload58, align 4, !dbg !33
  %global_min.reload69 = load volatile i32*, i32** %global_min.reg2mem
  store i32 %323, i32* %global_min.reload69, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata !4, metadata !87, metadata !DIExpression()), !dbg !36
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 2, i32* %i.reload, align 4, !dbg !36
  store i32 -1885676206, i32* %switchVar
  br label %loopEnd

originalBB16alteredBB:                            ; preds = %loopEntry
  %current_min.reload57 = load volatile i32*, i32** %current_min.reg2mem
  %324 = load i32, i32* %current_min.reload57, align 4, !dbg !53
  %value.reload79 = load volatile i32*, i32** %value.reg2mem
  %325 = load i32, i32* %value.reload79, align 4, !dbg !55
  %326 = sub i32 %324, 683486221
  %327 = sub i32 %326, %325
  %328 = add i32 %327, 683486221
  %_ = sub i32 %324, %325
  %gen = mul i32 %328, %325
  %329 = add i32 %324, -469662850
  %330 = sub i32 %329, %325
  %331 = sub i32 %330, -469662850
  %_17 = sub i32 %324, %325
  %gen18 = mul i32 %331, %325
  %332 = sub i32 %324, -1291739130
  %333 = sub i32 %332, %325
  %334 = add i32 %333, -1291739130
  %_19 = sub i32 %324, %325
  %gen20 = mul i32 %334, %325
  %335 = sub i32 %324, -1551595095
  %336 = sub i32 %335, %325
  %337 = add i32 %336, -1551595095
  %_21 = sub i32 %324, %325
  %gen22 = mul i32 %337, %325
  %_23 = shl i32 %324, %325
  %338 = add i32 %324, 895613976
  %339 = sub i32 %338, %325
  %340 = sub i32 %339, 895613976
  %_24 = sub i32 %324, %325
  %gen25 = mul i32 %340, %325
  %341 = add i32 %324, 910017890
  %342 = sub i32 %341, %325
  %343 = sub i32 %342, 910017890
  %_26 = sub i32 %324, %325
  %gen27 = mul i32 %343, %325
  %344 = sub i32 0, %324
  %345 = sub i32 0, %325
  %346 = add i32 %344, %345
  %347 = sub i32 0, %346
  %add6alteredBB = add nsw i32 %324, %325, !dbg !56
  %current_min.reload56 = load volatile i32*, i32** %current_min.reg2mem
  store i32 %347, i32* %current_min.reload56, align 4, !dbg !57
  store i32 -1296378876, i32* %switchVar
  br label %loopEnd

originalBB31alteredBB:                            ; preds = %loopEntry
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %348 = load i32, i32* %value.reload, align 4, !dbg !58
  %current_min.reload55 = load volatile i32*, i32** %current_min.reg2mem
  store i32 %348, i32* %current_min.reload55, align 4, !dbg !60
  store i32 -278094582, i32* %switchVar
  br label %loopEnd

originalBB35alteredBB:                            ; preds = %loopEntry
  %current_min.reload = load volatile i32*, i32** %current_min.reg2mem
  %349 = load i32, i32* %current_min.reload, align 4, !dbg !65
  %global_min.reload68 = load volatile i32*, i32** %global_min.reg2mem
  store i32 %349, i32* %global_min.reload68, align 4, !dbg !67
  store i32 -1234078185, i32* %switchVar
  br label %loopEnd

originalBB39alteredBB:                            ; preds = %loopEntry
  %global_min.reload = load volatile i32*, i32** %global_min.reg2mem
  %350 = load i32, i32* %global_min.reload, align 4, !dbg !69
  store i32 %350, i32* @result, align 4, !dbg !70
  %call11alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !71
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload, align 4, !dbg !72
  store i32 -1481909273, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB39alteredBB, %originalBB35alteredBB, %originalBB31alteredBB, %originalBB16alteredBB, %originalBB12alteredBB, %originalBBalteredBB, %originalBBpart241, %originalBB39, %for.end, %for.inc, %if.end10, %originalBBpart237, %originalBB35, %if.then9, %if.end7, %originalBBpart233, %originalBB31, %if.else, %originalBBpart229, %originalBB16, %if.then5, %for.body, %for.cond, %originalBBpart214, %originalBB12, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/min_subarray_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/min_subarray_sum.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "current_min", scope: !12, file: !6, line: 30, type: !7)
!28 = !DILocation(line: 30, column: 9, scope: !12)
!29 = !DILocation(line: 30, column: 28, scope: !12)
!30 = !DILocation(line: 30, column: 23, scope: !12)
!31 = !DILocalVariable(name: "global_min", scope: !12, file: !6, line: 31, type: !7)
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
!81 = !DILocalVariable(name: "global_min", scope: !82, file: !6, line: 31, type: !7)
!82 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !83, retainedNodes: !4)
!83 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !84, splitDebugInlining: false, nameTableKind: None)
!84 = !{!85}
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(name: "result", scope: !83, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!87 = !DILocalVariable(name: "i", scope: !88, file: !6, line: 33, type: !7)
!88 = distinct !DILexicalBlock(scope: !82, file: !6, line: 33, column: 5)

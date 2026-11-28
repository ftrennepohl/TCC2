; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32 }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_prime(i32 %n) #0 !dbg !18 {
entry:
  %.reg2mem84 = alloca i32
  %cmp5.reg2mem = alloca i1
  %cmp1.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %i.reg2mem = alloca i32*
  %n.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem58 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, -1409505344
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -1409505344
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem58
  %switchVar = alloca i32
  store i32 1725526762, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar57 = load i32, i32* %switchVar
  switch i32 %switchVar57, label %switchDefault [
    i32 1725526762, label %first
    i32 -2126568140, label %originalBB
    i32 151445101, label %originalBBpart2
    i32 1247501023, label %if.then
    i32 190116154, label %if.end
    i32 698110426, label %originalBB13
    i32 1141531386, label %originalBBpart215
    i32 1389076401, label %lor.lhs.false
    i32 904966341, label %if.then3
    i32 -599613462, label %if.end4
    i32 -1462716470, label %originalBB17
    i32 -847689762, label %originalBBpart222
    i32 -566845409, label %if.then6
    i32 2036779824, label %originalBB24
    i32 -1022777372, label %originalBBpart226
    i32 247373356, label %if.end7
    i32 -72073882, label %originalBB28
    i32 -854801964, label %originalBBpart230
    i32 -1906569604, label %for.cond
    i32 -1616599550, label %for.body
    i32 1135302112, label %if.then11
    i32 128084896, label %originalBB32
    i32 84599898, label %originalBBpart234
    i32 -1896310571, label %if.end12
    i32 -2088740094, label %for.inc
    i32 1352457017, label %originalBB36
    i32 -360159044, label %originalBBpart251
    i32 912446010, label %for.end
    i32 -151044685, label %return
    i32 2135590940, label %originalBB53
    i32 31007294, label %originalBBpart255
    i32 -1232706209, label %originalBBalteredBB
    i32 256455480, label %originalBB13alteredBB
    i32 1881520897, label %originalBB17alteredBB
    i32 -2106621049, label %originalBB24alteredBB
    i32 838761064, label %originalBB28alteredBB
    i32 -804487324, label %originalBB32alteredBB
    i32 -1730958101, label %originalBB36alteredBB
    i32 1862810160, label %originalBB53alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload59 = load volatile i1, i1* %.reg2mem58
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload59, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, true
  %16 = and i1 %.reload59, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload59
  %26 = select i1 %24, i32 -2126568140, i32 -1232706209
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %n.addr = alloca i32, align 4
  store i32* %n.addr, i32** %n.addr.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %n.addr.reload75 = load volatile i32*, i32** %n.addr.reg2mem
  store i32 %n, i32* %n.addr.reload75, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !21, metadata !DIExpression()), !dbg !22
  %n.addr.reload74 = load volatile i32*, i32** %n.addr.reg2mem
  %27 = load i32, i32* %n.addr.reload74, align 4, !dbg !23
  %cmp = icmp slt i32 %27, 2, !dbg !25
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
  %41 = select i1 %39, i32 151445101, i32 -1232706209
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %42 = select i1 %cmp.reload, i32 1247501023, i32 190116154
  store i32 %42, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload67 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload67, align 4, !dbg !26
  store i32 -151044685, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 0, 1
  %46 = add i32 %43, %45
  %47 = sub i32 %43, 1
  %48 = mul i32 %43, %46
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %44, 10
  %52 = and i1 %50, %51
  %53 = xor i1 %50, %51
  %54 = or i1 %52, %53
  %55 = or i1 %50, %51
  %56 = select i1 %54, i32 698110426, i32 256455480
  store i32 %56, i32* %switchVar
  br label %loopEnd

originalBB13:                                     ; preds = %loopEntry
  %n.addr.reload73 = load volatile i32*, i32** %n.addr.reg2mem
  %57 = load i32, i32* %n.addr.reload73, align 4, !dbg !27
  %cmp1 = icmp eq i32 %57, 2, !dbg !29
  store i1 %cmp1, i1* %cmp1.reg2mem
  %58 = load i32, i32* @x
  %59 = load i32, i32* @y
  %60 = sub i32 %58, 843729682
  %61 = sub i32 %60, 1
  %62 = add i32 %61, 843729682
  %63 = sub i32 %58, 1
  %64 = mul i32 %58, %62
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %59, 10
  %68 = and i1 %66, %67
  %69 = xor i1 %66, %67
  %70 = or i1 %68, %69
  %71 = or i1 %66, %67
  %72 = select i1 %70, i32 1141531386, i32 256455480
  store i32 %72, i32* %switchVar
  br label %loopEnd

originalBBpart215:                                ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %73 = select i1 %cmp1.reload, i32 904966341, i32 1389076401
  store i32 %73, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %n.addr.reload72 = load volatile i32*, i32** %n.addr.reg2mem
  %74 = load i32, i32* %n.addr.reload72, align 4, !dbg !30
  %cmp2 = icmp eq i32 %74, 3, !dbg !31
  %75 = select i1 %cmp2, i32 904966341, i32 -599613462
  store i32 %75, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %retval.reload66 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload66, align 4, !dbg !32
  store i32 -151044685, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  %76 = load i32, i32* @x
  %77 = load i32, i32* @y
  %78 = add i32 %76, -50175964
  %79 = sub i32 %78, 1
  %80 = sub i32 %79, -50175964
  %81 = sub i32 %76, 1
  %82 = mul i32 %76, %80
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %77, 10
  %86 = and i1 %84, %85
  %87 = xor i1 %84, %85
  %88 = or i1 %86, %87
  %89 = or i1 %84, %85
  %90 = select i1 %88, i32 -1462716470, i32 1881520897
  store i32 %90, i32* %switchVar
  br label %loopEnd

originalBB17:                                     ; preds = %loopEntry
  %n.addr.reload71 = load volatile i32*, i32** %n.addr.reg2mem
  %91 = load i32, i32* %n.addr.reload71, align 4, !dbg !33
  %rem = srem i32 %91, 2, !dbg !35
  %cmp5 = icmp eq i32 %rem, 0, !dbg !36
  store i1 %cmp5, i1* %cmp5.reg2mem
  %92 = load i32, i32* @x
  %93 = load i32, i32* @y
  %94 = add i32 %92, -555841754
  %95 = sub i32 %94, 1
  %96 = sub i32 %95, -555841754
  %97 = sub i32 %92, 1
  %98 = mul i32 %92, %96
  %99 = urem i32 %98, 2
  %100 = icmp eq i32 %99, 0
  %101 = icmp slt i32 %93, 10
  %102 = and i1 %100, %101
  %103 = xor i1 %100, %101
  %104 = or i1 %102, %103
  %105 = or i1 %100, %101
  %106 = select i1 %104, i32 -847689762, i32 1881520897
  store i32 %106, i32* %switchVar
  br label %loopEnd

originalBBpart222:                                ; preds = %loopEntry
  %cmp5.reload = load volatile i1, i1* %cmp5.reg2mem
  %107 = select i1 %cmp5.reload, i32 -566845409, i32 247373356
  store i32 %107, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  %108 = load i32, i32* @x
  %109 = load i32, i32* @y
  %110 = sub i32 0, 1
  %111 = add i32 %108, %110
  %112 = sub i32 %108, 1
  %113 = mul i32 %108, %111
  %114 = urem i32 %113, 2
  %115 = icmp eq i32 %114, 0
  %116 = icmp slt i32 %109, 10
  %117 = xor i1 %115, true
  %118 = xor i1 %116, true
  %119 = xor i1 true, true
  %120 = and i1 %117, true
  %121 = and i1 %115, %119
  %122 = and i1 %118, true
  %123 = and i1 %116, %119
  %124 = or i1 %120, %121
  %125 = or i1 %122, %123
  %126 = xor i1 %124, %125
  %127 = or i1 %117, %118
  %128 = xor i1 %127, true
  %129 = or i1 true, %119
  %130 = and i1 %128, %129
  %131 = or i1 %126, %130
  %132 = or i1 %115, %116
  %133 = select i1 %131, i32 2036779824, i32 -2106621049
  store i32 %133, i32* %switchVar
  br label %loopEnd

originalBB24:                                     ; preds = %loopEntry
  %retval.reload65 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload65, align 4, !dbg !37
  %134 = load i32, i32* @x
  %135 = load i32, i32* @y
  %136 = sub i32 %134, 873266112
  %137 = sub i32 %136, 1
  %138 = add i32 %137, 873266112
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
  %160 = select i1 %158, i32 -1022777372, i32 -2106621049
  store i32 %160, i32* %switchVar
  br label %loopEnd

originalBBpart226:                                ; preds = %loopEntry
  store i32 -151044685, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !38, metadata !DIExpression()), !dbg !40
  %161 = load i32, i32* @x
  %162 = load i32, i32* @y
  %163 = sub i32 0, 1
  %164 = add i32 %161, %163
  %165 = sub i32 %161, 1
  %166 = mul i32 %161, %164
  %167 = urem i32 %166, 2
  %168 = icmp eq i32 %167, 0
  %169 = icmp slt i32 %162, 10
  %170 = xor i1 %168, true
  %171 = xor i1 %169, true
  %172 = xor i1 true, true
  %173 = and i1 %170, true
  %174 = and i1 %168, %172
  %175 = and i1 %171, true
  %176 = and i1 %169, %172
  %177 = or i1 %173, %174
  %178 = or i1 %175, %176
  %179 = xor i1 %177, %178
  %180 = or i1 %170, %171
  %181 = xor i1 %180, true
  %182 = or i1 true, %172
  %183 = and i1 %181, %182
  %184 = or i1 %179, %183
  %185 = or i1 %168, %169
  %186 = select i1 %184, i32 -72073882, i32 838761064
  store i32 %186, i32* %switchVar
  br label %loopEnd

originalBB28:                                     ; preds = %loopEntry
  %i.reload83 = load volatile i32*, i32** %i.reg2mem
  store i32 3, i32* %i.reload83, align 4, !dbg !40
  %187 = load i32, i32* @x
  %188 = load i32, i32* @y
  %189 = add i32 %187, -1455395796
  %190 = sub i32 %189, 1
  %191 = sub i32 %190, -1455395796
  %192 = sub i32 %187, 1
  %193 = mul i32 %187, %191
  %194 = urem i32 %193, 2
  %195 = icmp eq i32 %194, 0
  %196 = icmp slt i32 %188, 10
  %197 = xor i1 %195, true
  %198 = xor i1 %196, true
  %199 = xor i1 false, true
  %200 = and i1 %197, false
  %201 = and i1 %195, %199
  %202 = and i1 %198, false
  %203 = and i1 %196, %199
  %204 = or i1 %200, %201
  %205 = or i1 %202, %203
  %206 = xor i1 %204, %205
  %207 = or i1 %197, %198
  %208 = xor i1 %207, true
  %209 = or i1 false, %199
  %210 = and i1 %208, %209
  %211 = or i1 %206, %210
  %212 = or i1 %195, %196
  %213 = select i1 %211, i32 -854801964, i32 838761064
  store i32 %213, i32* %switchVar
  br label %loopEnd

originalBBpart230:                                ; preds = %loopEntry
  store i32 -1906569604, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload82 = load volatile i32*, i32** %i.reg2mem
  %214 = load i32, i32* %i.reload82, align 4, !dbg !41
  %i.reload81 = load volatile i32*, i32** %i.reg2mem
  %215 = load i32, i32* %i.reload81, align 4, !dbg !43
  %mul = mul nsw i32 %214, %215, !dbg !44
  %n.addr.reload70 = load volatile i32*, i32** %n.addr.reg2mem
  %216 = load i32, i32* %n.addr.reload70, align 4, !dbg !45
  %cmp8 = icmp sle i32 %mul, %216, !dbg !46
  %217 = select i1 %cmp8, i32 -1616599550, i32 912446010
  store i32 %217, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %n.addr.reload69 = load volatile i32*, i32** %n.addr.reg2mem
  %218 = load i32, i32* %n.addr.reload69, align 4, !dbg !47
  %i.reload80 = load volatile i32*, i32** %i.reg2mem
  %219 = load i32, i32* %i.reload80, align 4, !dbg !50
  %rem9 = srem i32 %218, %219, !dbg !51
  %cmp10 = icmp eq i32 %rem9, 0, !dbg !52
  %220 = select i1 %cmp10, i32 1135302112, i32 -1896310571
  store i32 %220, i32* %switchVar
  br label %loopEnd

if.then11:                                        ; preds = %loopEntry
  %221 = load i32, i32* @x
  %222 = load i32, i32* @y
  %223 = add i32 %221, 858129078
  %224 = sub i32 %223, 1
  %225 = sub i32 %224, 858129078
  %226 = sub i32 %221, 1
  %227 = mul i32 %221, %225
  %228 = urem i32 %227, 2
  %229 = icmp eq i32 %228, 0
  %230 = icmp slt i32 %222, 10
  %231 = xor i1 %229, true
  %232 = xor i1 %230, true
  %233 = xor i1 false, true
  %234 = and i1 %231, false
  %235 = and i1 %229, %233
  %236 = and i1 %232, false
  %237 = and i1 %230, %233
  %238 = or i1 %234, %235
  %239 = or i1 %236, %237
  %240 = xor i1 %238, %239
  %241 = or i1 %231, %232
  %242 = xor i1 %241, true
  %243 = or i1 false, %233
  %244 = and i1 %242, %243
  %245 = or i1 %240, %244
  %246 = or i1 %229, %230
  %247 = select i1 %245, i32 128084896, i32 -804487324
  store i32 %247, i32* %switchVar
  br label %loopEnd

originalBB32:                                     ; preds = %loopEntry
  %retval.reload64 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload64, align 4, !dbg !53
  %248 = load i32, i32* @x
  %249 = load i32, i32* @y
  %250 = sub i32 0, 1
  %251 = add i32 %248, %250
  %252 = sub i32 %248, 1
  %253 = mul i32 %248, %251
  %254 = urem i32 %253, 2
  %255 = icmp eq i32 %254, 0
  %256 = icmp slt i32 %249, 10
  %257 = xor i1 %255, true
  %258 = xor i1 %256, true
  %259 = xor i1 false, true
  %260 = and i1 %257, false
  %261 = and i1 %255, %259
  %262 = and i1 %258, false
  %263 = and i1 %256, %259
  %264 = or i1 %260, %261
  %265 = or i1 %262, %263
  %266 = xor i1 %264, %265
  %267 = or i1 %257, %258
  %268 = xor i1 %267, true
  %269 = or i1 false, %259
  %270 = and i1 %268, %269
  %271 = or i1 %266, %270
  %272 = or i1 %255, %256
  %273 = select i1 %271, i32 84599898, i32 -804487324
  store i32 %273, i32* %switchVar
  br label %loopEnd

originalBBpart234:                                ; preds = %loopEntry
  store i32 -151044685, i32* %switchVar
  br label %loopEnd

if.end12:                                         ; preds = %loopEntry
  store i32 -2088740094, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %274 = load i32, i32* @x
  %275 = load i32, i32* @y
  %276 = add i32 %274, -509718894
  %277 = sub i32 %276, 1
  %278 = sub i32 %277, -509718894
  %279 = sub i32 %274, 1
  %280 = mul i32 %274, %278
  %281 = urem i32 %280, 2
  %282 = icmp eq i32 %281, 0
  %283 = icmp slt i32 %275, 10
  %284 = and i1 %282, %283
  %285 = xor i1 %282, %283
  %286 = or i1 %284, %285
  %287 = or i1 %282, %283
  %288 = select i1 %286, i32 1352457017, i32 -1730958101
  store i32 %288, i32* %switchVar
  br label %loopEnd

originalBB36:                                     ; preds = %loopEntry
  %i.reload79 = load volatile i32*, i32** %i.reg2mem
  %289 = load i32, i32* %i.reload79, align 4, !dbg !54
  %290 = sub i32 0, 2
  %291 = sub i32 %289, %290
  %add = add nsw i32 %289, 2, !dbg !54
  %i.reload78 = load volatile i32*, i32** %i.reg2mem
  store i32 %291, i32* %i.reload78, align 4, !dbg !54
  %292 = load i32, i32* @x
  %293 = load i32, i32* @y
  %294 = add i32 %292, -518301154
  %295 = sub i32 %294, 1
  %296 = sub i32 %295, -518301154
  %297 = sub i32 %292, 1
  %298 = mul i32 %292, %296
  %299 = urem i32 %298, 2
  %300 = icmp eq i32 %299, 0
  %301 = icmp slt i32 %293, 10
  %302 = and i1 %300, %301
  %303 = xor i1 %300, %301
  %304 = or i1 %302, %303
  %305 = or i1 %300, %301
  %306 = select i1 %304, i32 -360159044, i32 -1730958101
  store i32 %306, i32* %switchVar
  br label %loopEnd

originalBBpart251:                                ; preds = %loopEntry
  store i32 -1906569604, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %retval.reload63 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload63, align 4, !dbg !55
  store i32 -151044685, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %307 = load i32, i32* @x
  %308 = load i32, i32* @y
  %309 = sub i32 0, 1
  %310 = add i32 %307, %309
  %311 = sub i32 %307, 1
  %312 = mul i32 %307, %310
  %313 = urem i32 %312, 2
  %314 = icmp eq i32 %313, 0
  %315 = icmp slt i32 %308, 10
  %316 = and i1 %314, %315
  %317 = xor i1 %314, %315
  %318 = or i1 %316, %317
  %319 = or i1 %314, %315
  %320 = select i1 %318, i32 2135590940, i32 1862810160
  store i32 %320, i32* %switchVar
  br label %loopEnd

originalBB53:                                     ; preds = %loopEntry
  %retval.reload62 = load volatile i32*, i32** %retval.reg2mem
  %321 = load i32, i32* %retval.reload62, align 4, !dbg !56
  store i32 %321, i32* %.reg2mem84
  %322 = load i32, i32* @x
  %323 = load i32, i32* @y
  %324 = add i32 %322, -1221778314
  %325 = sub i32 %324, 1
  %326 = sub i32 %325, -1221778314
  %327 = sub i32 %322, 1
  %328 = mul i32 %322, %326
  %329 = urem i32 %328, 2
  %330 = icmp eq i32 %329, 0
  %331 = icmp slt i32 %323, 10
  %332 = and i1 %330, %331
  %333 = xor i1 %330, %331
  %334 = or i1 %332, %333
  %335 = or i1 %330, %331
  %336 = select i1 %334, i32 31007294, i32 1862810160
  store i32 %336, i32* %switchVar
  br label %loopEnd

originalBBpart255:                                ; preds = %loopEntry
  %.reload85 = load volatile i32, i32* %.reg2mem84
  ret i32 %.reload85, !dbg !56

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %n.addralteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !57, metadata !DIExpression()), !dbg !22
  %337 = load i32, i32* %n.addralteredBB, align 4, !dbg !23
  %cmpalteredBB = icmp slt i32 %337, 2, !dbg !25
  store i32 -2126568140, i32* %switchVar
  br label %loopEnd

originalBB13alteredBB:                            ; preds = %loopEntry
  %n.addr.reload68 = load volatile i32*, i32** %n.addr.reg2mem
  %338 = load i32, i32* %n.addr.reload68, align 4, !dbg !27
  %cmp1alteredBB = icmp eq i32 %338, 2, !dbg !29
  store i32 698110426, i32* %switchVar
  br label %loopEnd

originalBB17alteredBB:                            ; preds = %loopEntry
  %n.addr.reload = load volatile i32*, i32** %n.addr.reg2mem
  %339 = load i32, i32* %n.addr.reload, align 4, !dbg !33
  %_ = shl i32 %339, 2
  %340 = sub i32 0, %339
  %341 = add i32 0, %340
  %_18 = sub i32 0, %339
  %342 = sub i32 0, %341
  %343 = sub i32 0, 2
  %344 = add i32 %342, %343
  %345 = sub i32 0, %344
  %gen = add i32 %341, 2
  %346 = sub i32 0, 2
  %347 = add i32 %339, %346
  %_19 = sub i32 %339, 2
  %gen20 = mul i32 %347, 2
  %remalteredBB = srem i32 %339, 2, !dbg !35
  %cmp5alteredBB = icmp eq i32 %remalteredBB, 0, !dbg !36
  store i32 -1462716470, i32* %switchVar
  br label %loopEnd

originalBB24alteredBB:                            ; preds = %loopEntry
  %retval.reload61 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload61, align 4, !dbg !37
  store i32 2036779824, i32* %switchVar
  br label %loopEnd

originalBB28alteredBB:                            ; preds = %loopEntry
  %i.reload77 = load volatile i32*, i32** %i.reg2mem
  store i32 3, i32* %i.reload77, align 4, !dbg !40
  store i32 -72073882, i32* %switchVar
  br label %loopEnd

originalBB32alteredBB:                            ; preds = %loopEntry
  %retval.reload60 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload60, align 4, !dbg !53
  store i32 128084896, i32* %switchVar
  br label %loopEnd

originalBB36alteredBB:                            ; preds = %loopEntry
  %i.reload76 = load volatile i32*, i32** %i.reg2mem
  %348 = load i32, i32* %i.reload76, align 4, !dbg !54
  %349 = sub i32 0, 2
  %350 = add i32 %348, %349
  %_37 = sub i32 %348, 2
  %gen38 = mul i32 %350, 2
  %_39 = shl i32 %348, 2
  %351 = sub i32 0, 822152316
  %352 = sub i32 %351, %348
  %353 = add i32 %352, 822152316
  %_40 = sub i32 0, %348
  %354 = sub i32 0, %353
  %355 = sub i32 0, 2
  %356 = add i32 %354, %355
  %357 = sub i32 0, %356
  %gen41 = add i32 %353, 2
  %358 = sub i32 0, 2
  %359 = add i32 %348, %358
  %_42 = sub i32 %348, 2
  %gen43 = mul i32 %359, 2
  %_44 = shl i32 %348, 2
  %360 = sub i32 0, 2
  %361 = add i32 %348, %360
  %_45 = sub i32 %348, 2
  %gen46 = mul i32 %361, 2
  %_47 = shl i32 %348, 2
  %362 = add i32 0, -448998461
  %363 = sub i32 %362, %348
  %364 = sub i32 %363, -448998461
  %_48 = sub i32 0, %348
  %365 = sub i32 %364, -131421614
  %366 = add i32 %365, 2
  %367 = add i32 %366, -131421614
  %gen49 = add i32 %364, 2
  %368 = add i32 %348, -1665850881
  %369 = add i32 %368, 2
  %370 = sub i32 %369, -1665850881
  %addalteredBB = add nsw i32 %348, 2, !dbg !54
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %370, i32* %i.reload, align 4, !dbg !54
  store i32 1352457017, i32* %switchVar
  br label %loopEnd

originalBB53alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %371 = load i32, i32* %retval.reload, align 4, !dbg !56
  store i32 2135590940, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB53alteredBB, %originalBB36alteredBB, %originalBB32alteredBB, %originalBB28alteredBB, %originalBB24alteredBB, %originalBB17alteredBB, %originalBB13alteredBB, %originalBBalteredBB, %originalBB53, %return, %for.end, %originalBBpart251, %originalBB36, %for.inc, %if.end12, %originalBBpart234, %originalBB32, %if.then11, %for.body, %for.cond, %originalBBpart230, %originalBB28, %if.end7, %originalBBpart226, %originalBB24, %if.then6, %originalBBpart222, %originalBB17, %if.end4, %if.then3, %lor.lhs.false, %originalBBpart215, %originalBB13, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !69 {
entry:
  %.reg2mem85 = alloca i32
  %cmp35.reg2mem = alloca i1
  %cmp13.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %hist = alloca %struct.Pair*, align 8
  %hist_size = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %found = alloca i32, align 4
  %j = alloca i32, align 4
  %prime_freq_count = alloca i32, align 4
  %i33 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !75, metadata !DIExpression()), !dbg !76
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !77, metadata !DIExpression()), !dbg !78
  %0 = load i32, i32* %argc.addr, align 4, !dbg !79
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -379120370, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar84 = load i32, i32* %switchVar
  switch i32 %switchVar84, label %switchDefault [
    i32 -379120370, label %first
    i32 -1235031068, label %if.then
    i32 1809092196, label %originalBB
    i32 -1549276512, label %originalBBpart2
    i32 -921544094, label %if.end
    i32 -310885959, label %if.then1
    i32 -396428526, label %if.end2
    i32 -1617567061, label %for.cond
    i32 1328369053, label %for.body
    i32 -238657489, label %originalBB50
    i32 58604857, label %originalBBpart252
    i32 11145884, label %for.cond6
    i32 982071003, label %for.body9
    i32 -1163812598, label %originalBB54
    i32 -1391006190, label %originalBBpart256
    i32 -707146380, label %if.then15
    i32 -554276266, label %if.end18
    i32 418452357, label %originalBB58
    i32 -180395472, label %originalBBpart260
    i32 -1672967379, label %for.inc
    i32 -496278977, label %for.end
    i32 -51076840, label %if.then21
    i32 625396650, label %originalBB62
    i32 1140234573, label %originalBBpart274
    i32 -2075665221, label %if.end29
    i32 1030518277, label %for.inc30
    i32 -590411885, label %for.end32
    i32 614696319, label %for.cond34
    i32 -184486643, label %originalBB76
    i32 -791132114, label %originalBBpart278
    i32 2079312982, label %for.body37
    i32 -959294675, label %if.then43
    i32 -1755133028, label %if.end45
    i32 -1336176175, label %for.inc46
    i32 -2092493129, label %for.end48
    i32 -1625929079, label %return
    i32 832011304, label %originalBB80
    i32 18124571, label %originalBBpart282
    i32 1493174015, label %originalBBalteredBB
    i32 731081042, label %originalBB50alteredBB
    i32 -943163305, label %originalBB54alteredBB
    i32 -749273406, label %originalBB58alteredBB
    i32 -2094496945, label %originalBB62alteredBB
    i32 -1777849087, label %originalBB76alteredBB
    i32 -1898765150, label %originalBB80alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !81
  %1 = select i1 %cmp, i32 -1235031068, i32 -921544094
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
  %4 = sub i32 0, 1
  %5 = add i32 %2, %4
  %6 = sub i32 %2, 1
  %7 = mul i32 %2, %5
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %3, 10
  %11 = xor i1 %9, true
  %12 = xor i1 %10, true
  %13 = xor i1 true, true
  %14 = and i1 %11, true
  %15 = and i1 %9, %13
  %16 = and i1 %12, true
  %17 = and i1 %10, %13
  %18 = or i1 %14, %15
  %19 = or i1 %16, %17
  %20 = xor i1 %18, %19
  %21 = or i1 %11, %12
  %22 = xor i1 %21, true
  %23 = or i1 true, %13
  %24 = and i1 %22, %23
  %25 = or i1 %20, %24
  %26 = or i1 %9, %10
  %27 = select i1 %25, i32 1809092196, i32 1493174015
  store i32 %27, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !82
  %28 = load i32, i32* @x.1
  %29 = load i32, i32* @y.2
  %30 = add i32 %28, 543665401
  %31 = sub i32 %30, 1
  %32 = sub i32 %31, 543665401
  %33 = sub i32 %28, 1
  %34 = mul i32 %28, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %29, 10
  %38 = and i1 %36, %37
  %39 = xor i1 %36, %37
  %40 = or i1 %38, %39
  %41 = or i1 %36, %37
  %42 = select i1 %40, i32 -1549276512, i32 1493174015
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1625929079, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata %struct.Pair** %hist, metadata !84, metadata !DIExpression()), !dbg !85
  %43 = load i32, i32* %argc.addr, align 4, !dbg !86
  %44 = sub i32 %43, 1680561201
  %45 = sub i32 %44, 1
  %46 = add i32 %45, 1680561201
  %sub = sub nsw i32 %43, 1, !dbg !87
  %conv = sext i32 %46 to i64, !dbg !88
  %mul = mul i64 %conv, 8, !dbg !89
  %call = call i8* @malloc(i64 %mul), !dbg !90
  %47 = bitcast i8* %call to %struct.Pair*, !dbg !91
  store %struct.Pair* %47, %struct.Pair** %hist, align 8, !dbg !85
  %48 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !92
  %tobool = icmp ne %struct.Pair* %48, null, !dbg !92
  %49 = select i1 %tobool, i32 -396428526, i32 -310885959
  store i32 %49, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !94
  store i32 -1625929079, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %hist_size, metadata !96, metadata !DIExpression()), !dbg !97
  store i32 0, i32* %hist_size, align 4, !dbg !97
  call void @llvm.dbg.declare(metadata i32* %i, metadata !98, metadata !DIExpression()), !dbg !100
  store i32 1, i32* %i, align 4, !dbg !100
  store i32 -1617567061, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %50 = load i32, i32* %i, align 4, !dbg !101
  %51 = load i32, i32* %argc.addr, align 4, !dbg !103
  %cmp3 = icmp slt i32 %50, %51, !dbg !104
  %52 = select i1 %cmp3, i32 1328369053, i32 -590411885
  store i32 %52, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !105, metadata !DIExpression()), !dbg !107
  %53 = load i32, i32* @x.1
  %54 = load i32, i32* @y.2
  %55 = sub i32 0, 1
  %56 = add i32 %53, %55
  %57 = sub i32 %53, 1
  %58 = mul i32 %53, %56
  %59 = urem i32 %58, 2
  %60 = icmp eq i32 %59, 0
  %61 = icmp slt i32 %54, 10
  %62 = xor i1 %60, true
  %63 = xor i1 %61, true
  %64 = xor i1 false, true
  %65 = and i1 %62, false
  %66 = and i1 %60, %64
  %67 = and i1 %63, false
  %68 = and i1 %61, %64
  %69 = or i1 %65, %66
  %70 = or i1 %67, %68
  %71 = xor i1 %69, %70
  %72 = or i1 %62, %63
  %73 = xor i1 %72, true
  %74 = or i1 false, %64
  %75 = and i1 %73, %74
  %76 = or i1 %71, %75
  %77 = or i1 %60, %61
  %78 = select i1 %76, i32 -238657489, i32 731081042
  store i32 %78, i32* %switchVar
  br label %loopEnd

originalBB50:                                     ; preds = %loopEntry
  %79 = load i8**, i8*** %argv.addr, align 8, !dbg !108
  %80 = load i32, i32* %i, align 4, !dbg !109
  %idxprom = sext i32 %80 to i64, !dbg !108
  %arrayidx = getelementptr inbounds i8*, i8** %79, i64 %idxprom, !dbg !108
  %81 = load i8*, i8** %arrayidx, align 8, !dbg !108
  %call5 = call i32 @atoi(i8* %81), !dbg !110
  store i32 %call5, i32* %value, align 4, !dbg !107
  call void @llvm.dbg.declare(metadata i32* %found, metadata !111, metadata !DIExpression()), !dbg !112
  store i32 0, i32* %found, align 4, !dbg !112
  call void @llvm.dbg.declare(metadata i32* %j, metadata !113, metadata !DIExpression()), !dbg !115
  store i32 0, i32* %j, align 4, !dbg !115
  %82 = load i32, i32* @x.1
  %83 = load i32, i32* @y.2
  %84 = add i32 %82, 1942986674
  %85 = sub i32 %84, 1
  %86 = sub i32 %85, 1942986674
  %87 = sub i32 %82, 1
  %88 = mul i32 %82, %86
  %89 = urem i32 %88, 2
  %90 = icmp eq i32 %89, 0
  %91 = icmp slt i32 %83, 10
  %92 = and i1 %90, %91
  %93 = xor i1 %90, %91
  %94 = or i1 %92, %93
  %95 = or i1 %90, %91
  %96 = select i1 %94, i32 58604857, i32 731081042
  store i32 %96, i32* %switchVar
  br label %loopEnd

originalBBpart252:                                ; preds = %loopEntry
  store i32 11145884, i32* %switchVar
  br label %loopEnd

for.cond6:                                        ; preds = %loopEntry
  %97 = load i32, i32* %j, align 4, !dbg !116
  %98 = load i32, i32* %hist_size, align 4, !dbg !118
  %cmp7 = icmp slt i32 %97, %98, !dbg !119
  %99 = select i1 %cmp7, i32 982071003, i32 -496278977
  store i32 %99, i32* %switchVar
  br label %loopEnd

for.body9:                                        ; preds = %loopEntry
  %100 = load i32, i32* @x.1
  %101 = load i32, i32* @y.2
  %102 = sub i32 0, 1
  %103 = add i32 %100, %102
  %104 = sub i32 %100, 1
  %105 = mul i32 %100, %103
  %106 = urem i32 %105, 2
  %107 = icmp eq i32 %106, 0
  %108 = icmp slt i32 %101, 10
  %109 = xor i1 %107, true
  %110 = xor i1 %108, true
  %111 = xor i1 true, true
  %112 = and i1 %109, true
  %113 = and i1 %107, %111
  %114 = and i1 %110, true
  %115 = and i1 %108, %111
  %116 = or i1 %112, %113
  %117 = or i1 %114, %115
  %118 = xor i1 %116, %117
  %119 = or i1 %109, %110
  %120 = xor i1 %119, true
  %121 = or i1 true, %111
  %122 = and i1 %120, %121
  %123 = or i1 %118, %122
  %124 = or i1 %107, %108
  %125 = select i1 %123, i32 -1163812598, i32 -943163305
  store i32 %125, i32* %switchVar
  br label %loopEnd

originalBB54:                                     ; preds = %loopEntry
  %126 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !120
  %127 = load i32, i32* %j, align 4, !dbg !123
  %idxprom10 = sext i32 %127 to i64, !dbg !120
  %arrayidx11 = getelementptr inbounds %struct.Pair, %struct.Pair* %126, i64 %idxprom10, !dbg !120
  %value12 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11, i32 0, i32 0, !dbg !124
  %128 = load i32, i32* %value12, align 4, !dbg !124
  %129 = load i32, i32* %value, align 4, !dbg !125
  %cmp13 = icmp eq i32 %128, %129, !dbg !126
  store i1 %cmp13, i1* %cmp13.reg2mem
  %130 = load i32, i32* @x.1
  %131 = load i32, i32* @y.2
  %132 = sub i32 %130, 1742665369
  %133 = sub i32 %132, 1
  %134 = add i32 %133, 1742665369
  %135 = sub i32 %130, 1
  %136 = mul i32 %130, %134
  %137 = urem i32 %136, 2
  %138 = icmp eq i32 %137, 0
  %139 = icmp slt i32 %131, 10
  %140 = and i1 %138, %139
  %141 = xor i1 %138, %139
  %142 = or i1 %140, %141
  %143 = or i1 %138, %139
  %144 = select i1 %142, i32 -1391006190, i32 -943163305
  store i32 %144, i32* %switchVar
  br label %loopEnd

originalBBpart256:                                ; preds = %loopEntry
  %cmp13.reload = load volatile i1, i1* %cmp13.reg2mem
  %145 = select i1 %cmp13.reload, i32 -707146380, i32 -554276266
  store i32 %145, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %146 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !127
  %147 = load i32, i32* %j, align 4, !dbg !129
  %idxprom16 = sext i32 %147 to i64, !dbg !127
  %arrayidx17 = getelementptr inbounds %struct.Pair, %struct.Pair* %146, i64 %idxprom16, !dbg !127
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17, i32 0, i32 1, !dbg !130
  %148 = load i32, i32* %count, align 4, !dbg !131
  %149 = sub i32 %148, -743723493
  %150 = add i32 %149, 1
  %151 = add i32 %150, -743723493
  %inc = add nsw i32 %148, 1, !dbg !131
  store i32 %151, i32* %count, align 4, !dbg !131
  store i32 1, i32* %found, align 4, !dbg !132
  store i32 -496278977, i32* %switchVar
  br label %loopEnd

if.end18:                                         ; preds = %loopEntry
  %152 = load i32, i32* @x.1
  %153 = load i32, i32* @y.2
  %154 = sub i32 %152, -764322825
  %155 = sub i32 %154, 1
  %156 = add i32 %155, -764322825
  %157 = sub i32 %152, 1
  %158 = mul i32 %152, %156
  %159 = urem i32 %158, 2
  %160 = icmp eq i32 %159, 0
  %161 = icmp slt i32 %153, 10
  %162 = xor i1 %160, true
  %163 = xor i1 %161, true
  %164 = xor i1 false, true
  %165 = and i1 %162, false
  %166 = and i1 %160, %164
  %167 = and i1 %163, false
  %168 = and i1 %161, %164
  %169 = or i1 %165, %166
  %170 = or i1 %167, %168
  %171 = xor i1 %169, %170
  %172 = or i1 %162, %163
  %173 = xor i1 %172, true
  %174 = or i1 false, %164
  %175 = and i1 %173, %174
  %176 = or i1 %171, %175
  %177 = or i1 %160, %161
  %178 = select i1 %176, i32 418452357, i32 -749273406
  store i32 %178, i32* %switchVar
  br label %loopEnd

originalBB58:                                     ; preds = %loopEntry
  %179 = load i32, i32* @x.1
  %180 = load i32, i32* @y.2
  %181 = sub i32 %179, -261581420
  %182 = sub i32 %181, 1
  %183 = add i32 %182, -261581420
  %184 = sub i32 %179, 1
  %185 = mul i32 %179, %183
  %186 = urem i32 %185, 2
  %187 = icmp eq i32 %186, 0
  %188 = icmp slt i32 %180, 10
  %189 = and i1 %187, %188
  %190 = xor i1 %187, %188
  %191 = or i1 %189, %190
  %192 = or i1 %187, %188
  %193 = select i1 %191, i32 -180395472, i32 -749273406
  store i32 %193, i32* %switchVar
  br label %loopEnd

originalBBpart260:                                ; preds = %loopEntry
  store i32 -1672967379, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %194 = load i32, i32* %j, align 4, !dbg !133
  %195 = sub i32 0, 1
  %196 = sub i32 %194, %195
  %inc19 = add nsw i32 %194, 1, !dbg !133
  store i32 %196, i32* %j, align 4, !dbg !133
  store i32 11145884, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %197 = load i32, i32* %found, align 4, !dbg !134
  %tobool20 = icmp ne i32 %197, 0, !dbg !134
  %198 = select i1 %tobool20, i32 -2075665221, i32 -51076840
  store i32 %198, i32* %switchVar
  br label %loopEnd

if.then21:                                        ; preds = %loopEntry
  %199 = load i32, i32* @x.1
  %200 = load i32, i32* @y.2
  %201 = add i32 %199, 1854877882
  %202 = sub i32 %201, 1
  %203 = sub i32 %202, 1854877882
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
  %225 = select i1 %223, i32 625396650, i32 -2094496945
  store i32 %225, i32* %switchVar
  br label %loopEnd

originalBB62:                                     ; preds = %loopEntry
  %226 = load i32, i32* %value, align 4, !dbg !136
  %227 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !138
  %228 = load i32, i32* %hist_size, align 4, !dbg !139
  %idxprom22 = sext i32 %228 to i64, !dbg !138
  %arrayidx23 = getelementptr inbounds %struct.Pair, %struct.Pair* %227, i64 %idxprom22, !dbg !138
  %value24 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23, i32 0, i32 0, !dbg !140
  store i32 %226, i32* %value24, align 4, !dbg !141
  %229 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !142
  %230 = load i32, i32* %hist_size, align 4, !dbg !143
  %idxprom25 = sext i32 %230 to i64, !dbg !142
  %arrayidx26 = getelementptr inbounds %struct.Pair, %struct.Pair* %229, i64 %idxprom25, !dbg !142
  %count27 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26, i32 0, i32 1, !dbg !144
  store i32 1, i32* %count27, align 4, !dbg !145
  %231 = load i32, i32* %hist_size, align 4, !dbg !146
  %232 = sub i32 %231, -798241614
  %233 = add i32 %232, 1
  %234 = add i32 %233, -798241614
  %inc28 = add nsw i32 %231, 1, !dbg !146
  store i32 %234, i32* %hist_size, align 4, !dbg !146
  %235 = load i32, i32* @x.1
  %236 = load i32, i32* @y.2
  %237 = sub i32 %235, 2003225995
  %238 = sub i32 %237, 1
  %239 = add i32 %238, 2003225995
  %240 = sub i32 %235, 1
  %241 = mul i32 %235, %239
  %242 = urem i32 %241, 2
  %243 = icmp eq i32 %242, 0
  %244 = icmp slt i32 %236, 10
  %245 = and i1 %243, %244
  %246 = xor i1 %243, %244
  %247 = or i1 %245, %246
  %248 = or i1 %243, %244
  %249 = select i1 %247, i32 1140234573, i32 -2094496945
  store i32 %249, i32* %switchVar
  br label %loopEnd

originalBBpart274:                                ; preds = %loopEntry
  store i32 -2075665221, i32* %switchVar
  br label %loopEnd

if.end29:                                         ; preds = %loopEntry
  store i32 1030518277, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %250 = load i32, i32* %i, align 4, !dbg !147
  %251 = add i32 %250, -1246894136
  %252 = add i32 %251, 1
  %253 = sub i32 %252, -1246894136
  %inc31 = add nsw i32 %250, 1, !dbg !147
  store i32 %253, i32* %i, align 4, !dbg !147
  store i32 -1617567061, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %prime_freq_count, metadata !148, metadata !DIExpression()), !dbg !149
  store i32 0, i32* %prime_freq_count, align 4, !dbg !149
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !150, metadata !DIExpression()), !dbg !152
  store i32 0, i32* %i33, align 4, !dbg !152
  store i32 614696319, i32* %switchVar
  br label %loopEnd

for.cond34:                                       ; preds = %loopEntry
  %254 = load i32, i32* @x.1
  %255 = load i32, i32* @y.2
  %256 = sub i32 0, 1
  %257 = add i32 %254, %256
  %258 = sub i32 %254, 1
  %259 = mul i32 %254, %257
  %260 = urem i32 %259, 2
  %261 = icmp eq i32 %260, 0
  %262 = icmp slt i32 %255, 10
  %263 = xor i1 %261, true
  %264 = xor i1 %262, true
  %265 = xor i1 false, true
  %266 = and i1 %263, false
  %267 = and i1 %261, %265
  %268 = and i1 %264, false
  %269 = and i1 %262, %265
  %270 = or i1 %266, %267
  %271 = or i1 %268, %269
  %272 = xor i1 %270, %271
  %273 = or i1 %263, %264
  %274 = xor i1 %273, true
  %275 = or i1 false, %265
  %276 = and i1 %274, %275
  %277 = or i1 %272, %276
  %278 = or i1 %261, %262
  %279 = select i1 %277, i32 -184486643, i32 -1777849087
  store i32 %279, i32* %switchVar
  br label %loopEnd

originalBB76:                                     ; preds = %loopEntry
  %280 = load i32, i32* %i33, align 4, !dbg !153
  %281 = load i32, i32* %hist_size, align 4, !dbg !155
  %cmp35 = icmp slt i32 %280, %281, !dbg !156
  store i1 %cmp35, i1* %cmp35.reg2mem
  %282 = load i32, i32* @x.1
  %283 = load i32, i32* @y.2
  %284 = sub i32 %282, 846387895
  %285 = sub i32 %284, 1
  %286 = add i32 %285, 846387895
  %287 = sub i32 %282, 1
  %288 = mul i32 %282, %286
  %289 = urem i32 %288, 2
  %290 = icmp eq i32 %289, 0
  %291 = icmp slt i32 %283, 10
  %292 = and i1 %290, %291
  %293 = xor i1 %290, %291
  %294 = or i1 %292, %293
  %295 = or i1 %290, %291
  %296 = select i1 %294, i32 -791132114, i32 -1777849087
  store i32 %296, i32* %switchVar
  br label %loopEnd

originalBBpart278:                                ; preds = %loopEntry
  %cmp35.reload = load volatile i1, i1* %cmp35.reg2mem
  %297 = select i1 %cmp35.reload, i32 2079312982, i32 -2092493129
  store i32 %297, i32* %switchVar
  br label %loopEnd

for.body37:                                       ; preds = %loopEntry
  %298 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !157
  %299 = load i32, i32* %i33, align 4, !dbg !160
  %idxprom38 = sext i32 %299 to i64, !dbg !157
  %arrayidx39 = getelementptr inbounds %struct.Pair, %struct.Pair* %298, i64 %idxprom38, !dbg !157
  %count40 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx39, i32 0, i32 1, !dbg !161
  %300 = load i32, i32* %count40, align 4, !dbg !161
  %call41 = call i32 @is_prime(i32 %300), !dbg !162
  %tobool42 = icmp ne i32 %call41, 0, !dbg !162
  %301 = select i1 %tobool42, i32 -959294675, i32 -1755133028
  store i32 %301, i32* %switchVar
  br label %loopEnd

if.then43:                                        ; preds = %loopEntry
  %302 = load i32, i32* %prime_freq_count, align 4, !dbg !163
  %303 = add i32 %302, -280747876
  %304 = add i32 %303, 1
  %305 = sub i32 %304, -280747876
  %inc44 = add nsw i32 %302, 1, !dbg !163
  store i32 %305, i32* %prime_freq_count, align 4, !dbg !163
  store i32 -1755133028, i32* %switchVar
  br label %loopEnd

if.end45:                                         ; preds = %loopEntry
  store i32 -1336176175, i32* %switchVar
  br label %loopEnd

for.inc46:                                        ; preds = %loopEntry
  %306 = load i32, i32* %i33, align 4, !dbg !165
  %307 = add i32 %306, 284893924
  %308 = add i32 %307, 1
  %309 = sub i32 %308, 284893924
  %inc47 = add nsw i32 %306, 1, !dbg !165
  store i32 %309, i32* %i33, align 4, !dbg !165
  store i32 614696319, i32* %switchVar
  br label %loopEnd

for.end48:                                        ; preds = %loopEntry
  %310 = load i32, i32* %prime_freq_count, align 4, !dbg !166
  store i32 %310, i32* @result, align 4, !dbg !167
  %311 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !168
  %312 = bitcast %struct.Pair* %311 to i8*, !dbg !168
  call void @free(i8* %312), !dbg !169
  %call49 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !170
  store i32 0, i32* %retval, align 4, !dbg !171
  store i32 -1625929079, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %313 = load i32, i32* @x.1
  %314 = load i32, i32* @y.2
  %315 = sub i32 0, 1
  %316 = add i32 %313, %315
  %317 = sub i32 %313, 1
  %318 = mul i32 %313, %316
  %319 = urem i32 %318, 2
  %320 = icmp eq i32 %319, 0
  %321 = icmp slt i32 %314, 10
  %322 = xor i1 %320, true
  %323 = xor i1 %321, true
  %324 = xor i1 true, true
  %325 = and i1 %322, true
  %326 = and i1 %320, %324
  %327 = and i1 %323, true
  %328 = and i1 %321, %324
  %329 = or i1 %325, %326
  %330 = or i1 %327, %328
  %331 = xor i1 %329, %330
  %332 = or i1 %322, %323
  %333 = xor i1 %332, true
  %334 = or i1 true, %324
  %335 = and i1 %333, %334
  %336 = or i1 %331, %335
  %337 = or i1 %320, %321
  %338 = select i1 %336, i32 832011304, i32 -1898765150
  store i32 %338, i32* %switchVar
  br label %loopEnd

originalBB80:                                     ; preds = %loopEntry
  %339 = load i32, i32* %retval, align 4, !dbg !172
  store i32 %339, i32* %.reg2mem85
  %340 = load i32, i32* @x.1
  %341 = load i32, i32* @y.2
  %342 = sub i32 %340, -1397656099
  %343 = sub i32 %342, 1
  %344 = add i32 %343, -1397656099
  %345 = sub i32 %340, 1
  %346 = mul i32 %340, %344
  %347 = urem i32 %346, 2
  %348 = icmp eq i32 %347, 0
  %349 = icmp slt i32 %341, 10
  %350 = and i1 %348, %349
  %351 = xor i1 %348, %349
  %352 = or i1 %350, %351
  %353 = or i1 %348, %349
  %354 = select i1 %352, i32 18124571, i32 -1898765150
  store i32 %354, i32* %switchVar
  br label %loopEnd

originalBBpart282:                                ; preds = %loopEntry
  %.reload86 = load volatile i32, i32* %.reg2mem85
  ret i32 %.reload86, !dbg !172

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !82
  store i32 1809092196, i32* %switchVar
  br label %loopEnd

originalBB50alteredBB:                            ; preds = %loopEntry
  %355 = load i8**, i8*** %argv.addr, align 8, !dbg !108
  %356 = load i32, i32* %i, align 4, !dbg !109
  %idxpromalteredBB = sext i32 %356 to i64, !dbg !108
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %355, i64 %idxpromalteredBB, !dbg !108
  %357 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !108
  %call5alteredBB = call i32 @atoi(i8* %357), !dbg !110
  store i32 %call5alteredBB, i32* %value, align 4, !dbg !107
  call void @llvm.dbg.declare(metadata !4, metadata !173, metadata !DIExpression()), !dbg !112
  store i32 0, i32* %found, align 4, !dbg !112
  call void @llvm.dbg.declare(metadata !4, metadata !188, metadata !DIExpression()), !dbg !115
  store i32 0, i32* %j, align 4, !dbg !115
  store i32 -238657489, i32* %switchVar
  br label %loopEnd

originalBB54alteredBB:                            ; preds = %loopEntry
  %358 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !120
  %359 = load i32, i32* %j, align 4, !dbg !123
  %idxprom10alteredBB = sext i32 %359 to i64, !dbg !120
  %arrayidx11alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %358, i64 %idxprom10alteredBB, !dbg !120
  %value12alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11alteredBB, i32 0, i32 0, !dbg !124
  %360 = load i32, i32* %value12alteredBB, align 4, !dbg !124
  %361 = load i32, i32* %value, align 4, !dbg !125
  %cmp13alteredBB = icmp eq i32 %360, %361, !dbg !126
  store i32 -1163812598, i32* %switchVar
  br label %loopEnd

originalBB58alteredBB:                            ; preds = %loopEntry
  store i32 418452357, i32* %switchVar
  br label %loopEnd

originalBB62alteredBB:                            ; preds = %loopEntry
  %362 = load i32, i32* %value, align 4, !dbg !136
  %363 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !138
  %364 = load i32, i32* %hist_size, align 4, !dbg !139
  %idxprom22alteredBB = sext i32 %364 to i64, !dbg !138
  %arrayidx23alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %363, i64 %idxprom22alteredBB, !dbg !138
  %value24alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23alteredBB, i32 0, i32 0, !dbg !140
  store i32 %362, i32* %value24alteredBB, align 4, !dbg !141
  %365 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !142
  %366 = load i32, i32* %hist_size, align 4, !dbg !143
  %idxprom25alteredBB = sext i32 %366 to i64, !dbg !142
  %arrayidx26alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %365, i64 %idxprom25alteredBB, !dbg !142
  %count27alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26alteredBB, i32 0, i32 1, !dbg !144
  store i32 1, i32* %count27alteredBB, align 4, !dbg !145
  %367 = load i32, i32* %hist_size, align 4, !dbg !146
  %_ = shl i32 %367, 1
  %368 = sub i32 0, 1
  %369 = add i32 %367, %368
  %_63 = sub i32 %367, 1
  %gen = mul i32 %369, 1
  %370 = sub i32 0, %367
  %371 = add i32 0, %370
  %_64 = sub i32 0, %367
  %372 = add i32 %371, -1295999468
  %373 = add i32 %372, 1
  %374 = sub i32 %373, -1295999468
  %gen65 = add i32 %371, 1
  %375 = add i32 %367, -1881726972
  %376 = sub i32 %375, 1
  %377 = sub i32 %376, -1881726972
  %_66 = sub i32 %367, 1
  %gen67 = mul i32 %377, 1
  %378 = sub i32 0, -295617167
  %379 = sub i32 %378, %367
  %380 = add i32 %379, -295617167
  %_68 = sub i32 0, %367
  %381 = add i32 %380, 966042951
  %382 = add i32 %381, 1
  %383 = sub i32 %382, 966042951
  %gen69 = add i32 %380, 1
  %384 = add i32 0, 833598039
  %385 = sub i32 %384, %367
  %386 = sub i32 %385, 833598039
  %_70 = sub i32 0, %367
  %387 = sub i32 0, 1
  %388 = sub i32 %386, %387
  %gen71 = add i32 %386, 1
  %_72 = shl i32 %367, 1
  %389 = sub i32 %367, -716771030
  %390 = add i32 %389, 1
  %391 = add i32 %390, -716771030
  %inc28alteredBB = add nsw i32 %367, 1, !dbg !146
  store i32 %391, i32* %hist_size, align 4, !dbg !146
  store i32 625396650, i32* %switchVar
  br label %loopEnd

originalBB76alteredBB:                            ; preds = %loopEntry
  %392 = load i32, i32* %i33, align 4, !dbg !153
  %393 = load i32, i32* %hist_size, align 4, !dbg !155
  %cmp35alteredBB = icmp slt i32 %392, %393, !dbg !156
  store i32 -184486643, i32* %switchVar
  br label %loopEnd

originalBB80alteredBB:                            ; preds = %loopEntry
  %394 = load i32, i32* %retval, align 4, !dbg !172
  store i32 832011304, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB80alteredBB, %originalBB76alteredBB, %originalBB62alteredBB, %originalBB58alteredBB, %originalBB54alteredBB, %originalBB50alteredBB, %originalBBalteredBB, %originalBB80, %return, %for.end48, %for.inc46, %if.end45, %if.then43, %for.body37, %originalBBpart278, %originalBB76, %for.cond34, %for.end32, %for.inc30, %if.end29, %originalBBpart274, %originalBB62, %if.then21, %for.end, %for.inc, %originalBBpart260, %originalBB58, %if.end18, %if.then15, %originalBBpart256, %originalBB54, %for.body9, %for.cond6, %originalBBpart252, %originalBB50, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!14, !15, !16}
!llvm.ident = !{!17}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !{!0}
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "is_prime", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!11, !11}
!21 = !DILocalVariable(name: "n", arg: 1, scope: !18, file: !8, line: 32, type: !11)
!22 = !DILocation(line: 32, column: 18, scope: !18)
!23 = !DILocation(line: 33, column: 9, scope: !24)
!24 = distinct !DILexicalBlock(scope: !18, file: !8, line: 33, column: 9)
!25 = !DILocation(line: 33, column: 11, scope: !24)
!26 = !DILocation(line: 33, column: 16, scope: !24)
!27 = !DILocation(line: 34, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !18, file: !8, line: 34, column: 9)
!29 = !DILocation(line: 34, column: 11, scope: !28)
!30 = !DILocation(line: 34, column: 19, scope: !28)
!31 = !DILocation(line: 34, column: 21, scope: !28)
!32 = !DILocation(line: 34, column: 27, scope: !28)
!33 = !DILocation(line: 35, column: 9, scope: !34)
!34 = distinct !DILexicalBlock(scope: !18, file: !8, line: 35, column: 9)
!35 = !DILocation(line: 35, column: 11, scope: !34)
!36 = !DILocation(line: 35, column: 15, scope: !34)
!37 = !DILocation(line: 35, column: 21, scope: !34)
!38 = !DILocalVariable(name: "i", scope: !39, file: !8, line: 36, type: !11)
!39 = distinct !DILexicalBlock(scope: !18, file: !8, line: 36, column: 5)
!40 = !DILocation(line: 36, column: 14, scope: !39)
!41 = !DILocation(line: 36, column: 21, scope: !42)
!42 = distinct !DILexicalBlock(scope: !39, file: !8, line: 36, column: 5)
!43 = !DILocation(line: 36, column: 25, scope: !42)
!44 = !DILocation(line: 36, column: 23, scope: !42)
!45 = !DILocation(line: 36, column: 30, scope: !42)
!46 = !DILocation(line: 36, column: 27, scope: !42)
!47 = !DILocation(line: 37, column: 13, scope: !48)
!48 = distinct !DILexicalBlock(scope: !49, file: !8, line: 37, column: 13)
!49 = distinct !DILexicalBlock(scope: !42, file: !8, line: 36, column: 41)
!50 = !DILocation(line: 37, column: 17, scope: !48)
!51 = !DILocation(line: 37, column: 15, scope: !48)
!52 = !DILocation(line: 37, column: 19, scope: !48)
!53 = !DILocation(line: 37, column: 25, scope: !48)
!54 = !DILocation(line: 36, column: 35, scope: !42)
!55 = !DILocation(line: 39, column: 5, scope: !18)
!56 = !DILocation(line: 40, column: 1, scope: !18)
!57 = !DILocalVariable(name: "n", arg: 1, scope: !58, file: !8, line: 32, type: !11)
!58 = distinct !DISubprogram(name: "is_prime", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !59, retainedNodes: !4)
!59 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !60, globals: !66, splitDebugInlining: false, nameTableKind: None)
!60 = !{!61}
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!62 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !63)
!63 = !{!64, !65}
!64 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !62, file: !8, line: 28, baseType: !11, size: 32)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !62, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!66 = !{!67}
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "result", scope: !59, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!69 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 42, type: !70, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!70 = !DISubroutineType(types: !71)
!71 = !{!11, !11, !72}
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 64)
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!74 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!75 = !DILocalVariable(name: "argc", arg: 1, scope: !69, file: !8, line: 42, type: !11)
!76 = !DILocation(line: 42, column: 14, scope: !69)
!77 = !DILocalVariable(name: "argv", arg: 2, scope: !69, file: !8, line: 42, type: !72)
!78 = !DILocation(line: 42, column: 26, scope: !69)
!79 = !DILocation(line: 43, column: 9, scope: !80)
!80 = distinct !DILexicalBlock(scope: !69, file: !8, line: 43, column: 9)
!81 = !DILocation(line: 43, column: 14, scope: !80)
!82 = !DILocation(line: 44, column: 9, scope: !83)
!83 = distinct !DILexicalBlock(scope: !80, file: !8, line: 43, column: 20)
!84 = !DILocalVariable(name: "hist", scope: !69, file: !8, line: 48, type: !6)
!85 = !DILocation(line: 48, column: 18, scope: !69)
!86 = !DILocation(line: 48, column: 48, scope: !69)
!87 = !DILocation(line: 48, column: 53, scope: !69)
!88 = !DILocation(line: 48, column: 47, scope: !69)
!89 = !DILocation(line: 48, column: 58, scope: !69)
!90 = !DILocation(line: 48, column: 40, scope: !69)
!91 = !DILocation(line: 48, column: 25, scope: !69)
!92 = !DILocation(line: 49, column: 10, scope: !93)
!93 = distinct !DILexicalBlock(scope: !69, file: !8, line: 49, column: 9)
!94 = !DILocation(line: 50, column: 9, scope: !95)
!95 = distinct !DILexicalBlock(scope: !93, file: !8, line: 49, column: 16)
!96 = !DILocalVariable(name: "hist_size", scope: !69, file: !8, line: 53, type: !11)
!97 = !DILocation(line: 53, column: 9, scope: !69)
!98 = !DILocalVariable(name: "i", scope: !99, file: !8, line: 55, type: !11)
!99 = distinct !DILexicalBlock(scope: !69, file: !8, line: 55, column: 5)
!100 = !DILocation(line: 55, column: 14, scope: !99)
!101 = !DILocation(line: 55, column: 21, scope: !102)
!102 = distinct !DILexicalBlock(scope: !99, file: !8, line: 55, column: 5)
!103 = !DILocation(line: 55, column: 25, scope: !102)
!104 = !DILocation(line: 55, column: 23, scope: !102)
!105 = !DILocalVariable(name: "value", scope: !106, file: !8, line: 56, type: !11)
!106 = distinct !DILexicalBlock(scope: !102, file: !8, line: 55, column: 36)
!107 = !DILocation(line: 56, column: 13, scope: !106)
!108 = !DILocation(line: 56, column: 26, scope: !106)
!109 = !DILocation(line: 56, column: 31, scope: !106)
!110 = !DILocation(line: 56, column: 21, scope: !106)
!111 = !DILocalVariable(name: "found", scope: !106, file: !8, line: 57, type: !11)
!112 = !DILocation(line: 57, column: 13, scope: !106)
!113 = !DILocalVariable(name: "j", scope: !114, file: !8, line: 58, type: !11)
!114 = distinct !DILexicalBlock(scope: !106, file: !8, line: 58, column: 9)
!115 = !DILocation(line: 58, column: 18, scope: !114)
!116 = !DILocation(line: 58, column: 25, scope: !117)
!117 = distinct !DILexicalBlock(scope: !114, file: !8, line: 58, column: 9)
!118 = !DILocation(line: 58, column: 29, scope: !117)
!119 = !DILocation(line: 58, column: 27, scope: !117)
!120 = !DILocation(line: 59, column: 17, scope: !121)
!121 = distinct !DILexicalBlock(scope: !122, file: !8, line: 59, column: 17)
!122 = distinct !DILexicalBlock(scope: !117, file: !8, line: 58, column: 45)
!123 = !DILocation(line: 59, column: 22, scope: !121)
!124 = !DILocation(line: 59, column: 25, scope: !121)
!125 = !DILocation(line: 59, column: 34, scope: !121)
!126 = !DILocation(line: 59, column: 31, scope: !121)
!127 = !DILocation(line: 60, column: 17, scope: !128)
!128 = distinct !DILexicalBlock(scope: !121, file: !8, line: 59, column: 41)
!129 = !DILocation(line: 60, column: 22, scope: !128)
!130 = !DILocation(line: 60, column: 25, scope: !128)
!131 = !DILocation(line: 60, column: 30, scope: !128)
!132 = !DILocation(line: 61, column: 23, scope: !128)
!133 = !DILocation(line: 58, column: 40, scope: !117)
!134 = !DILocation(line: 65, column: 14, scope: !135)
!135 = distinct !DILexicalBlock(scope: !106, file: !8, line: 65, column: 13)
!136 = !DILocation(line: 66, column: 37, scope: !137)
!137 = distinct !DILexicalBlock(scope: !135, file: !8, line: 65, column: 21)
!138 = !DILocation(line: 66, column: 13, scope: !137)
!139 = !DILocation(line: 66, column: 18, scope: !137)
!140 = !DILocation(line: 66, column: 29, scope: !137)
!141 = !DILocation(line: 66, column: 35, scope: !137)
!142 = !DILocation(line: 67, column: 13, scope: !137)
!143 = !DILocation(line: 67, column: 18, scope: !137)
!144 = !DILocation(line: 67, column: 29, scope: !137)
!145 = !DILocation(line: 67, column: 35, scope: !137)
!146 = !DILocation(line: 68, column: 22, scope: !137)
!147 = !DILocation(line: 55, column: 31, scope: !102)
!148 = !DILocalVariable(name: "prime_freq_count", scope: !69, file: !8, line: 73, type: !11)
!149 = !DILocation(line: 73, column: 9, scope: !69)
!150 = !DILocalVariable(name: "i", scope: !151, file: !8, line: 74, type: !11)
!151 = distinct !DILexicalBlock(scope: !69, file: !8, line: 74, column: 5)
!152 = !DILocation(line: 74, column: 14, scope: !151)
!153 = !DILocation(line: 74, column: 21, scope: !154)
!154 = distinct !DILexicalBlock(scope: !151, file: !8, line: 74, column: 5)
!155 = !DILocation(line: 74, column: 25, scope: !154)
!156 = !DILocation(line: 74, column: 23, scope: !154)
!157 = !DILocation(line: 75, column: 22, scope: !158)
!158 = distinct !DILexicalBlock(scope: !159, file: !8, line: 75, column: 13)
!159 = distinct !DILexicalBlock(scope: !154, file: !8, line: 74, column: 41)
!160 = !DILocation(line: 75, column: 27, scope: !158)
!161 = !DILocation(line: 75, column: 30, scope: !158)
!162 = !DILocation(line: 75, column: 13, scope: !158)
!163 = !DILocation(line: 76, column: 29, scope: !164)
!164 = distinct !DILexicalBlock(scope: !158, file: !8, line: 75, column: 38)
!165 = !DILocation(line: 74, column: 36, scope: !154)
!166 = !DILocation(line: 80, column: 14, scope: !69)
!167 = !DILocation(line: 80, column: 12, scope: !69)
!168 = !DILocation(line: 82, column: 10, scope: !69)
!169 = !DILocation(line: 82, column: 5, scope: !69)
!170 = !DILocation(line: 84, column: 5, scope: !69)
!171 = !DILocation(line: 86, column: 5, scope: !69)
!172 = !DILocation(line: 87, column: 1, scope: !69)
!173 = !DILocalVariable(name: "found", scope: !174, file: !8, line: 57, type: !11)
!174 = distinct !DILexicalBlock(scope: !175, file: !8, line: 55, column: 36)
!175 = distinct !DILexicalBlock(scope: !176, file: !8, line: 55, column: 5)
!176 = distinct !DILexicalBlock(scope: !177, file: !8, line: 55, column: 5)
!177 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 42, type: !70, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !178, retainedNodes: !4)
!178 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !179, globals: !185, splitDebugInlining: false, nameTableKind: None)
!179 = !{!180}
!180 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !181, size: 64)
!181 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !182)
!182 = !{!183, !184}
!183 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !181, file: !8, line: 28, baseType: !11, size: 32)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !181, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!185 = !{!186}
!186 = !DIGlobalVariableExpression(var: !187, expr: !DIExpression())
!187 = distinct !DIGlobalVariable(name: "result", scope: !178, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!188 = !DILocalVariable(name: "j", scope: !189, file: !8, line: 58, type: !11)
!189 = distinct !DILexicalBlock(scope: !174, file: !8, line: 58, column: 9)

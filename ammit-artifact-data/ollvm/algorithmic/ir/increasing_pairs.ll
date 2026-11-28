; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_pairs.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_pairs.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %.reg2mem88 = alloca i32
  %cmp15.reg2mem = alloca i1
  %cmp3.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %count = alloca i64, align 8
  %i8 = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1341909743, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar87 = load i32, i32* %switchVar
  switch i32 %switchVar87, label %switchDefault [
    i32 -1341909743, label %first
    i32 1531079134, label %if.then
    i32 -1927567346, label %originalBB
    i32 1721967835, label %originalBBpart2
    i32 -726652589, label %if.end
    i32 -1917148665, label %if.then1
    i32 1919609182, label %if.end2
    i32 -403986592, label %originalBB35
    i32 -1705572048, label %originalBBpart237
    i32 2119249344, label %for.cond
    i32 -1728065340, label %originalBB39
    i32 796560362, label %originalBBpart241
    i32 1070246178, label %for.body
    i32 1133399746, label %for.inc
    i32 -1702606197, label %for.end
    i32 1095290256, label %for.cond9
    i32 -1346920100, label %for.body12
    i32 -316907730, label %originalBB43
    i32 -1638897828, label %originalBBpart249
    i32 1753812418, label %for.cond14
    i32 -1622402263, label %originalBB51
    i32 -904029574, label %originalBBpart253
    i32 1481176849, label %for.body17
    i32 -444373977, label %if.then24
    i32 1593709509, label %if.end26
    i32 998159362, label %for.inc27
    i32 2005971484, label %originalBB55
    i32 -769332471, label %originalBBpart263
    i32 -2145814051, label %for.end29
    i32 -973948138, label %for.inc30
    i32 759049266, label %originalBB65
    i32 -403624022, label %originalBBpart281
    i32 -842922746, label %for.end32
    i32 -1574138959, label %return
    i32 1225394034, label %originalBB83
    i32 -589817639, label %originalBBpart285
    i32 -1094791690, label %originalBBalteredBB
    i32 -373505105, label %originalBB35alteredBB
    i32 -1045010840, label %originalBB39alteredBB
    i32 -636454415, label %originalBB43alteredBB
    i32 -1413697282, label %originalBB51alteredBB
    i32 -351811321, label %originalBB55alteredBB
    i32 -253152087, label %originalBB65alteredBB
    i32 1740231650, label %originalBB83alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !26
  %1 = select i1 %cmp, i32 1531079134, i32 -726652589
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = add i32 %2, -2028240287
  %5 = sub i32 %4, 1
  %6 = sub i32 %5, -2028240287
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
  %28 = select i1 %26, i32 -1927567346, i32 -1094791690
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 %29, -640340476
  %32 = sub i32 %31, 1
  %33 = add i32 %32, -640340476
  %34 = sub i32 %29, 1
  %35 = mul i32 %29, %33
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %30, 10
  %39 = and i1 %37, %38
  %40 = xor i1 %37, %38
  %41 = or i1 %39, %40
  %42 = or i1 %37, %38
  %43 = select i1 %41, i32 1721967835, i32 -1094791690
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1574138959, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !29, metadata !DIExpression()), !dbg !30
  %44 = load i32, i32* %argc.addr, align 4, !dbg !31
  %45 = add i32 %44, -356154341
  %46 = sub i32 %45, 1
  %47 = sub i32 %46, -356154341
  %sub = sub nsw i32 %44, 1, !dbg !32
  store i32 %47, i32* %n, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !33, metadata !DIExpression()), !dbg !34
  %48 = load i32, i32* %n, align 4, !dbg !35
  %conv = sext i32 %48 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %49 = bitcast i8* %call to i32*, !dbg !38
  store i32* %49, i32** %arr, align 8, !dbg !34
  %50 = load i32*, i32** %arr, align 8, !dbg !39
  %tobool = icmp ne i32* %50, null, !dbg !39
  %51 = select i1 %tobool, i32 1919609182, i32 -1917148665
  store i32 %51, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 -1574138959, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !43, metadata !DIExpression()), !dbg !45
  %52 = load i32, i32* @x
  %53 = load i32, i32* @y
  %54 = sub i32 0, 1
  %55 = add i32 %52, %54
  %56 = sub i32 %52, 1
  %57 = mul i32 %52, %55
  %58 = urem i32 %57, 2
  %59 = icmp eq i32 %58, 0
  %60 = icmp slt i32 %53, 10
  %61 = xor i1 %59, true
  %62 = xor i1 %60, true
  %63 = xor i1 true, true
  %64 = and i1 %61, true
  %65 = and i1 %59, %63
  %66 = and i1 %62, true
  %67 = and i1 %60, %63
  %68 = or i1 %64, %65
  %69 = or i1 %66, %67
  %70 = xor i1 %68, %69
  %71 = or i1 %61, %62
  %72 = xor i1 %71, true
  %73 = or i1 true, %63
  %74 = and i1 %72, %73
  %75 = or i1 %70, %74
  %76 = or i1 %59, %60
  %77 = select i1 %75, i32 -403986592, i32 -373505105
  store i32 %77, i32* %switchVar
  br label %loopEnd

originalBB35:                                     ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !45
  %78 = load i32, i32* @x
  %79 = load i32, i32* @y
  %80 = sub i32 %78, 1805267578
  %81 = sub i32 %80, 1
  %82 = add i32 %81, 1805267578
  %83 = sub i32 %78, 1
  %84 = mul i32 %78, %82
  %85 = urem i32 %84, 2
  %86 = icmp eq i32 %85, 0
  %87 = icmp slt i32 %79, 10
  %88 = xor i1 %86, true
  %89 = xor i1 %87, true
  %90 = xor i1 true, true
  %91 = and i1 %88, true
  %92 = and i1 %86, %90
  %93 = and i1 %89, true
  %94 = and i1 %87, %90
  %95 = or i1 %91, %92
  %96 = or i1 %93, %94
  %97 = xor i1 %95, %96
  %98 = or i1 %88, %89
  %99 = xor i1 %98, true
  %100 = or i1 true, %90
  %101 = and i1 %99, %100
  %102 = or i1 %97, %101
  %103 = or i1 %86, %87
  %104 = select i1 %102, i32 -1705572048, i32 -373505105
  store i32 %104, i32* %switchVar
  br label %loopEnd

originalBBpart237:                                ; preds = %loopEntry
  store i32 2119249344, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %105 = load i32, i32* @x
  %106 = load i32, i32* @y
  %107 = add i32 %105, 1864736303
  %108 = sub i32 %107, 1
  %109 = sub i32 %108, 1864736303
  %110 = sub i32 %105, 1
  %111 = mul i32 %105, %109
  %112 = urem i32 %111, 2
  %113 = icmp eq i32 %112, 0
  %114 = icmp slt i32 %106, 10
  %115 = and i1 %113, %114
  %116 = xor i1 %113, %114
  %117 = or i1 %115, %116
  %118 = or i1 %113, %114
  %119 = select i1 %117, i32 -1728065340, i32 -1045010840
  store i32 %119, i32* %switchVar
  br label %loopEnd

originalBB39:                                     ; preds = %loopEntry
  %120 = load i32, i32* %i, align 4, !dbg !46
  %121 = load i32, i32* %n, align 4, !dbg !48
  %cmp3 = icmp slt i32 %120, %121, !dbg !49
  store i1 %cmp3, i1* %cmp3.reg2mem
  %122 = load i32, i32* @x
  %123 = load i32, i32* @y
  %124 = sub i32 %122, -891974330
  %125 = sub i32 %124, 1
  %126 = add i32 %125, -891974330
  %127 = sub i32 %122, 1
  %128 = mul i32 %122, %126
  %129 = urem i32 %128, 2
  %130 = icmp eq i32 %129, 0
  %131 = icmp slt i32 %123, 10
  %132 = and i1 %130, %131
  %133 = xor i1 %130, %131
  %134 = or i1 %132, %133
  %135 = or i1 %130, %131
  %136 = select i1 %134, i32 796560362, i32 -1045010840
  store i32 %136, i32* %switchVar
  br label %loopEnd

originalBBpart241:                                ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %137 = select i1 %cmp3.reload, i32 1070246178, i32 -1702606197
  store i32 %137, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %138 = load i8**, i8*** %argv.addr, align 8, !dbg !50
  %139 = load i32, i32* %i, align 4, !dbg !52
  %140 = sub i32 0, 1
  %141 = sub i32 %139, %140
  %add = add nsw i32 %139, 1, !dbg !53
  %idxprom = sext i32 %141 to i64, !dbg !50
  %arrayidx = getelementptr inbounds i8*, i8** %138, i64 %idxprom, !dbg !50
  %142 = load i8*, i8** %arrayidx, align 8, !dbg !50
  %call5 = call i32 @atoi(i8* %142), !dbg !54
  %143 = load i32*, i32** %arr, align 8, !dbg !55
  %144 = load i32, i32* %i, align 4, !dbg !56
  %idxprom6 = sext i32 %144 to i64, !dbg !55
  %arrayidx7 = getelementptr inbounds i32, i32* %143, i64 %idxprom6, !dbg !55
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !57
  store i32 1133399746, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %145 = load i32, i32* %i, align 4, !dbg !58
  %146 = sub i32 %145, 1383997069
  %147 = add i32 %146, 1
  %148 = add i32 %147, 1383997069
  %inc = add nsw i32 %145, 1, !dbg !58
  store i32 %148, i32* %i, align 4, !dbg !58
  store i32 2119249344, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i64* %count, metadata !59, metadata !DIExpression()), !dbg !61
  store i64 0, i64* %count, align 8, !dbg !61
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !62, metadata !DIExpression()), !dbg !64
  store i32 0, i32* %i8, align 4, !dbg !64
  store i32 1095290256, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %149 = load i32, i32* %i8, align 4, !dbg !65
  %150 = load i32, i32* %n, align 4, !dbg !67
  %cmp10 = icmp slt i32 %149, %150, !dbg !68
  %151 = select i1 %cmp10, i32 -1346920100, i32 -842922746
  store i32 %151, i32* %switchVar
  br label %loopEnd

for.body12:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !69, metadata !DIExpression()), !dbg !72
  %152 = load i32, i32* @x
  %153 = load i32, i32* @y
  %154 = sub i32 %152, 103625680
  %155 = sub i32 %154, 1
  %156 = add i32 %155, 103625680
  %157 = sub i32 %152, 1
  %158 = mul i32 %152, %156
  %159 = urem i32 %158, 2
  %160 = icmp eq i32 %159, 0
  %161 = icmp slt i32 %153, 10
  %162 = xor i1 %160, true
  %163 = xor i1 %161, true
  %164 = xor i1 true, true
  %165 = and i1 %162, true
  %166 = and i1 %160, %164
  %167 = and i1 %163, true
  %168 = and i1 %161, %164
  %169 = or i1 %165, %166
  %170 = or i1 %167, %168
  %171 = xor i1 %169, %170
  %172 = or i1 %162, %163
  %173 = xor i1 %172, true
  %174 = or i1 true, %164
  %175 = and i1 %173, %174
  %176 = or i1 %171, %175
  %177 = or i1 %160, %161
  %178 = select i1 %176, i32 -316907730, i32 -636454415
  store i32 %178, i32* %switchVar
  br label %loopEnd

originalBB43:                                     ; preds = %loopEntry
  %179 = load i32, i32* %i8, align 4, !dbg !73
  %180 = sub i32 0, %179
  %181 = sub i32 0, 1
  %182 = add i32 %180, %181
  %183 = sub i32 0, %182
  %add13 = add nsw i32 %179, 1, !dbg !74
  store i32 %183, i32* %j, align 4, !dbg !72
  %184 = load i32, i32* @x
  %185 = load i32, i32* @y
  %186 = add i32 %184, 1441014010
  %187 = sub i32 %186, 1
  %188 = sub i32 %187, 1441014010
  %189 = sub i32 %184, 1
  %190 = mul i32 %184, %188
  %191 = urem i32 %190, 2
  %192 = icmp eq i32 %191, 0
  %193 = icmp slt i32 %185, 10
  %194 = and i1 %192, %193
  %195 = xor i1 %192, %193
  %196 = or i1 %194, %195
  %197 = or i1 %192, %193
  %198 = select i1 %196, i32 -1638897828, i32 -636454415
  store i32 %198, i32* %switchVar
  br label %loopEnd

originalBBpart249:                                ; preds = %loopEntry
  store i32 1753812418, i32* %switchVar
  br label %loopEnd

for.cond14:                                       ; preds = %loopEntry
  %199 = load i32, i32* @x
  %200 = load i32, i32* @y
  %201 = sub i32 0, 1
  %202 = add i32 %199, %201
  %203 = sub i32 %199, 1
  %204 = mul i32 %199, %202
  %205 = urem i32 %204, 2
  %206 = icmp eq i32 %205, 0
  %207 = icmp slt i32 %200, 10
  %208 = xor i1 %206, true
  %209 = xor i1 %207, true
  %210 = xor i1 false, true
  %211 = and i1 %208, false
  %212 = and i1 %206, %210
  %213 = and i1 %209, false
  %214 = and i1 %207, %210
  %215 = or i1 %211, %212
  %216 = or i1 %213, %214
  %217 = xor i1 %215, %216
  %218 = or i1 %208, %209
  %219 = xor i1 %218, true
  %220 = or i1 false, %210
  %221 = and i1 %219, %220
  %222 = or i1 %217, %221
  %223 = or i1 %206, %207
  %224 = select i1 %222, i32 -1622402263, i32 -1413697282
  store i32 %224, i32* %switchVar
  br label %loopEnd

originalBB51:                                     ; preds = %loopEntry
  %225 = load i32, i32* %j, align 4, !dbg !75
  %226 = load i32, i32* %n, align 4, !dbg !77
  %cmp15 = icmp slt i32 %225, %226, !dbg !78
  store i1 %cmp15, i1* %cmp15.reg2mem
  %227 = load i32, i32* @x
  %228 = load i32, i32* @y
  %229 = add i32 %227, 401355840
  %230 = sub i32 %229, 1
  %231 = sub i32 %230, 401355840
  %232 = sub i32 %227, 1
  %233 = mul i32 %227, %231
  %234 = urem i32 %233, 2
  %235 = icmp eq i32 %234, 0
  %236 = icmp slt i32 %228, 10
  %237 = and i1 %235, %236
  %238 = xor i1 %235, %236
  %239 = or i1 %237, %238
  %240 = or i1 %235, %236
  %241 = select i1 %239, i32 -904029574, i32 -1413697282
  store i32 %241, i32* %switchVar
  br label %loopEnd

originalBBpart253:                                ; preds = %loopEntry
  %cmp15.reload = load volatile i1, i1* %cmp15.reg2mem
  %242 = select i1 %cmp15.reload, i32 1481176849, i32 -2145814051
  store i32 %242, i32* %switchVar
  br label %loopEnd

for.body17:                                       ; preds = %loopEntry
  %243 = load i32*, i32** %arr, align 8, !dbg !79
  %244 = load i32, i32* %i8, align 4, !dbg !82
  %idxprom18 = sext i32 %244 to i64, !dbg !79
  %arrayidx19 = getelementptr inbounds i32, i32* %243, i64 %idxprom18, !dbg !79
  %245 = load i32, i32* %arrayidx19, align 4, !dbg !79
  %246 = load i32*, i32** %arr, align 8, !dbg !83
  %247 = load i32, i32* %j, align 4, !dbg !84
  %idxprom20 = sext i32 %247 to i64, !dbg !83
  %arrayidx21 = getelementptr inbounds i32, i32* %246, i64 %idxprom20, !dbg !83
  %248 = load i32, i32* %arrayidx21, align 4, !dbg !83
  %cmp22 = icmp slt i32 %245, %248, !dbg !85
  %249 = select i1 %cmp22, i32 -444373977, i32 1593709509
  store i32 %249, i32* %switchVar
  br label %loopEnd

if.then24:                                        ; preds = %loopEntry
  %250 = load i64, i64* %count, align 8, !dbg !86
  %251 = add i64 %250, 1356250291187627572
  %252 = add i64 %251, 1
  %253 = sub i64 %252, 1356250291187627572
  %inc25 = add nsw i64 %250, 1, !dbg !86
  store i64 %253, i64* %count, align 8, !dbg !86
  store i32 1593709509, i32* %switchVar
  br label %loopEnd

if.end26:                                         ; preds = %loopEntry
  store i32 998159362, i32* %switchVar
  br label %loopEnd

for.inc27:                                        ; preds = %loopEntry
  %254 = load i32, i32* @x
  %255 = load i32, i32* @y
  %256 = sub i32 0, 1
  %257 = add i32 %254, %256
  %258 = sub i32 %254, 1
  %259 = mul i32 %254, %257
  %260 = urem i32 %259, 2
  %261 = icmp eq i32 %260, 0
  %262 = icmp slt i32 %255, 10
  %263 = and i1 %261, %262
  %264 = xor i1 %261, %262
  %265 = or i1 %263, %264
  %266 = or i1 %261, %262
  %267 = select i1 %265, i32 2005971484, i32 -351811321
  store i32 %267, i32* %switchVar
  br label %loopEnd

originalBB55:                                     ; preds = %loopEntry
  %268 = load i32, i32* %j, align 4, !dbg !88
  %269 = sub i32 %268, -232294288
  %270 = add i32 %269, 1
  %271 = add i32 %270, -232294288
  %inc28 = add nsw i32 %268, 1, !dbg !88
  store i32 %271, i32* %j, align 4, !dbg !88
  %272 = load i32, i32* @x
  %273 = load i32, i32* @y
  %274 = sub i32 %272, -1198304407
  %275 = sub i32 %274, 1
  %276 = add i32 %275, -1198304407
  %277 = sub i32 %272, 1
  %278 = mul i32 %272, %276
  %279 = urem i32 %278, 2
  %280 = icmp eq i32 %279, 0
  %281 = icmp slt i32 %273, 10
  %282 = xor i1 %280, true
  %283 = xor i1 %281, true
  %284 = xor i1 true, true
  %285 = and i1 %282, true
  %286 = and i1 %280, %284
  %287 = and i1 %283, true
  %288 = and i1 %281, %284
  %289 = or i1 %285, %286
  %290 = or i1 %287, %288
  %291 = xor i1 %289, %290
  %292 = or i1 %282, %283
  %293 = xor i1 %292, true
  %294 = or i1 true, %284
  %295 = and i1 %293, %294
  %296 = or i1 %291, %295
  %297 = or i1 %280, %281
  %298 = select i1 %296, i32 -769332471, i32 -351811321
  store i32 %298, i32* %switchVar
  br label %loopEnd

originalBBpart263:                                ; preds = %loopEntry
  store i32 1753812418, i32* %switchVar
  br label %loopEnd

for.end29:                                        ; preds = %loopEntry
  store i32 -973948138, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %299 = load i32, i32* @x
  %300 = load i32, i32* @y
  %301 = sub i32 %299, 867941374
  %302 = sub i32 %301, 1
  %303 = add i32 %302, 867941374
  %304 = sub i32 %299, 1
  %305 = mul i32 %299, %303
  %306 = urem i32 %305, 2
  %307 = icmp eq i32 %306, 0
  %308 = icmp slt i32 %300, 10
  %309 = xor i1 %307, true
  %310 = xor i1 %308, true
  %311 = xor i1 false, true
  %312 = and i1 %309, false
  %313 = and i1 %307, %311
  %314 = and i1 %310, false
  %315 = and i1 %308, %311
  %316 = or i1 %312, %313
  %317 = or i1 %314, %315
  %318 = xor i1 %316, %317
  %319 = or i1 %309, %310
  %320 = xor i1 %319, true
  %321 = or i1 false, %311
  %322 = and i1 %320, %321
  %323 = or i1 %318, %322
  %324 = or i1 %307, %308
  %325 = select i1 %323, i32 759049266, i32 -253152087
  store i32 %325, i32* %switchVar
  br label %loopEnd

originalBB65:                                     ; preds = %loopEntry
  %326 = load i32, i32* %i8, align 4, !dbg !89
  %327 = sub i32 0, %326
  %328 = sub i32 0, 1
  %329 = add i32 %327, %328
  %330 = sub i32 0, %329
  %inc31 = add nsw i32 %326, 1, !dbg !89
  store i32 %330, i32* %i8, align 4, !dbg !89
  %331 = load i32, i32* @x
  %332 = load i32, i32* @y
  %333 = add i32 %331, 1032483909
  %334 = sub i32 %333, 1
  %335 = sub i32 %334, 1032483909
  %336 = sub i32 %331, 1
  %337 = mul i32 %331, %335
  %338 = urem i32 %337, 2
  %339 = icmp eq i32 %338, 0
  %340 = icmp slt i32 %332, 10
  %341 = and i1 %339, %340
  %342 = xor i1 %339, %340
  %343 = or i1 %341, %342
  %344 = or i1 %339, %340
  %345 = select i1 %343, i32 -403624022, i32 -253152087
  store i32 %345, i32* %switchVar
  br label %loopEnd

originalBBpart281:                                ; preds = %loopEntry
  store i32 1095290256, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  %346 = load i64, i64* %count, align 8, !dbg !90
  %conv33 = trunc i64 %346 to i32, !dbg !91
  store i32 %conv33, i32* @result, align 4, !dbg !92
  %347 = load i32*, i32** %arr, align 8, !dbg !93
  %348 = bitcast i32* %347 to i8*, !dbg !93
  call void @free(i8* %348), !dbg !94
  %call34 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !95
  store i32 0, i32* %retval, align 4, !dbg !96
  store i32 -1574138959, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %349 = load i32, i32* @x
  %350 = load i32, i32* @y
  %351 = add i32 %349, 1035828251
  %352 = sub i32 %351, 1
  %353 = sub i32 %352, 1035828251
  %354 = sub i32 %349, 1
  %355 = mul i32 %349, %353
  %356 = urem i32 %355, 2
  %357 = icmp eq i32 %356, 0
  %358 = icmp slt i32 %350, 10
  %359 = xor i1 %357, true
  %360 = xor i1 %358, true
  %361 = xor i1 false, true
  %362 = and i1 %359, false
  %363 = and i1 %357, %361
  %364 = and i1 %360, false
  %365 = and i1 %358, %361
  %366 = or i1 %362, %363
  %367 = or i1 %364, %365
  %368 = xor i1 %366, %367
  %369 = or i1 %359, %360
  %370 = xor i1 %369, true
  %371 = or i1 false, %361
  %372 = and i1 %370, %371
  %373 = or i1 %368, %372
  %374 = or i1 %357, %358
  %375 = select i1 %373, i32 1225394034, i32 1740231650
  store i32 %375, i32* %switchVar
  br label %loopEnd

originalBB83:                                     ; preds = %loopEntry
  %376 = load i32, i32* %retval, align 4, !dbg !97
  store i32 %376, i32* %.reg2mem88
  %377 = load i32, i32* @x
  %378 = load i32, i32* @y
  %379 = sub i32 0, 1
  %380 = add i32 %377, %379
  %381 = sub i32 %377, 1
  %382 = mul i32 %377, %380
  %383 = urem i32 %382, 2
  %384 = icmp eq i32 %383, 0
  %385 = icmp slt i32 %378, 10
  %386 = xor i1 %384, true
  %387 = xor i1 %385, true
  %388 = xor i1 true, true
  %389 = and i1 %386, true
  %390 = and i1 %384, %388
  %391 = and i1 %387, true
  %392 = and i1 %385, %388
  %393 = or i1 %389, %390
  %394 = or i1 %391, %392
  %395 = xor i1 %393, %394
  %396 = or i1 %386, %387
  %397 = xor i1 %396, true
  %398 = or i1 true, %388
  %399 = and i1 %397, %398
  %400 = or i1 %395, %399
  %401 = or i1 %384, %385
  %402 = select i1 %400, i32 -589817639, i32 1740231650
  store i32 %402, i32* %switchVar
  br label %loopEnd

originalBBpart285:                                ; preds = %loopEntry
  %.reload89 = load volatile i32, i32* %.reg2mem88
  ret i32 %.reload89, !dbg !97

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 -1927567346, i32* %switchVar
  br label %loopEnd

originalBB35alteredBB:                            ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !45
  store i32 -403986592, i32* %switchVar
  br label %loopEnd

originalBB39alteredBB:                            ; preds = %loopEntry
  %403 = load i32, i32* %i, align 4, !dbg !46
  %404 = load i32, i32* %n, align 4, !dbg !48
  %cmp3alteredBB = icmp slt i32 %403, %404, !dbg !49
  store i32 -1728065340, i32* %switchVar
  br label %loopEnd

originalBB43alteredBB:                            ; preds = %loopEntry
  %405 = load i32, i32* %i8, align 4, !dbg !73
  %406 = sub i32 0, 387272593
  %407 = sub i32 %406, %405
  %408 = add i32 %407, 387272593
  %_ = sub i32 0, %405
  %409 = sub i32 0, 1
  %410 = sub i32 %408, %409
  %gen = add i32 %408, 1
  %_44 = shl i32 %405, 1
  %_45 = shl i32 %405, 1
  %411 = add i32 %405, -1285504623
  %412 = sub i32 %411, 1
  %413 = sub i32 %412, -1285504623
  %_46 = sub i32 %405, 1
  %gen47 = mul i32 %413, 1
  %414 = sub i32 %405, -479401684
  %415 = add i32 %414, 1
  %416 = add i32 %415, -479401684
  %add13alteredBB = add nsw i32 %405, 1, !dbg !74
  store i32 %416, i32* %j, align 4, !dbg !72
  store i32 -316907730, i32* %switchVar
  br label %loopEnd

originalBB51alteredBB:                            ; preds = %loopEntry
  %417 = load i32, i32* %j, align 4, !dbg !75
  %418 = load i32, i32* %n, align 4, !dbg !77
  %cmp15alteredBB = icmp slt i32 %417, %418, !dbg !78
  store i32 -1622402263, i32* %switchVar
  br label %loopEnd

originalBB55alteredBB:                            ; preds = %loopEntry
  %419 = load i32, i32* %j, align 4, !dbg !88
  %420 = sub i32 0, 393002918
  %421 = sub i32 %420, %419
  %422 = add i32 %421, 393002918
  %_56 = sub i32 0, %419
  %423 = sub i32 0, 1
  %424 = sub i32 %422, %423
  %gen57 = add i32 %422, 1
  %425 = sub i32 0, 1
  %426 = add i32 %419, %425
  %_58 = sub i32 %419, 1
  %gen59 = mul i32 %426, 1
  %427 = add i32 0, 631322337
  %428 = sub i32 %427, %419
  %429 = sub i32 %428, 631322337
  %_60 = sub i32 0, %419
  %430 = sub i32 0, %429
  %431 = sub i32 0, 1
  %432 = add i32 %430, %431
  %433 = sub i32 0, %432
  %gen61 = add i32 %429, 1
  %434 = sub i32 0, %419
  %435 = sub i32 0, 1
  %436 = add i32 %434, %435
  %437 = sub i32 0, %436
  %inc28alteredBB = add nsw i32 %419, 1, !dbg !88
  store i32 %437, i32* %j, align 4, !dbg !88
  store i32 2005971484, i32* %switchVar
  br label %loopEnd

originalBB65alteredBB:                            ; preds = %loopEntry
  %438 = load i32, i32* %i8, align 4, !dbg !89
  %439 = add i32 %438, -1015885152
  %440 = sub i32 %439, 1
  %441 = sub i32 %440, -1015885152
  %_66 = sub i32 %438, 1
  %gen67 = mul i32 %441, 1
  %442 = add i32 0, -1162046045
  %443 = sub i32 %442, %438
  %444 = sub i32 %443, -1162046045
  %_68 = sub i32 0, %438
  %445 = sub i32 0, 1
  %446 = sub i32 %444, %445
  %gen69 = add i32 %444, 1
  %447 = add i32 %438, 573321826
  %448 = sub i32 %447, 1
  %449 = sub i32 %448, 573321826
  %_70 = sub i32 %438, 1
  %gen71 = mul i32 %449, 1
  %450 = sub i32 %438, -724537137
  %451 = sub i32 %450, 1
  %452 = add i32 %451, -724537137
  %_72 = sub i32 %438, 1
  %gen73 = mul i32 %452, 1
  %453 = sub i32 0, 1
  %454 = add i32 %438, %453
  %_74 = sub i32 %438, 1
  %gen75 = mul i32 %454, 1
  %455 = sub i32 0, 1665729758
  %456 = sub i32 %455, %438
  %457 = add i32 %456, 1665729758
  %_76 = sub i32 0, %438
  %458 = sub i32 %457, -503330636
  %459 = add i32 %458, 1
  %460 = add i32 %459, -503330636
  %gen77 = add i32 %457, 1
  %461 = add i32 %438, -1210650135
  %462 = sub i32 %461, 1
  %463 = sub i32 %462, -1210650135
  %_78 = sub i32 %438, 1
  %gen79 = mul i32 %463, 1
  %464 = sub i32 0, %438
  %465 = sub i32 0, 1
  %466 = add i32 %464, %465
  %467 = sub i32 0, %466
  %inc31alteredBB = add nsw i32 %438, 1, !dbg !89
  store i32 %467, i32* %i8, align 4, !dbg !89
  store i32 759049266, i32* %switchVar
  br label %loopEnd

originalBB83alteredBB:                            ; preds = %loopEntry
  %468 = load i32, i32* %retval, align 4, !dbg !97
  store i32 1225394034, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB83alteredBB, %originalBB65alteredBB, %originalBB55alteredBB, %originalBB51alteredBB, %originalBB43alteredBB, %originalBB39alteredBB, %originalBB35alteredBB, %originalBBalteredBB, %originalBB83, %return, %for.end32, %originalBBpart281, %originalBB65, %for.inc30, %for.end29, %originalBBpart263, %originalBB55, %for.inc27, %if.end26, %if.then24, %for.body17, %originalBBpart253, %originalBB51, %for.cond14, %originalBBpart249, %originalBB43, %for.body12, %for.cond9, %for.end, %for.inc, %for.body, %originalBBpart241, %originalBB39, %for.cond, %originalBBpart237, %originalBB35, %if.end2, %if.then1, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_pairs.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/increasing_pairs.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 27, type: !7)
!21 = !DILocation(line: 27, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 27, type: !17)
!23 = !DILocation(line: 27, column: 26, scope: !14)
!24 = !DILocation(line: 28, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 28, column: 9)
!26 = !DILocation(line: 28, column: 14, scope: !25)
!27 = !DILocation(line: 29, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !9, line: 28, column: 20)
!29 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 32, type: !7)
!30 = !DILocation(line: 32, column: 9, scope: !14)
!31 = !DILocation(line: 32, column: 13, scope: !14)
!32 = !DILocation(line: 32, column: 18, scope: !14)
!33 = !DILocalVariable(name: "arr", scope: !14, file: !9, line: 33, type: !6)
!34 = !DILocation(line: 33, column: 10, scope: !14)
!35 = !DILocation(line: 33, column: 30, scope: !14)
!36 = !DILocation(line: 33, column: 32, scope: !14)
!37 = !DILocation(line: 33, column: 23, scope: !14)
!38 = !DILocation(line: 33, column: 16, scope: !14)
!39 = !DILocation(line: 34, column: 10, scope: !40)
!40 = distinct !DILexicalBlock(scope: !14, file: !9, line: 34, column: 9)
!41 = !DILocation(line: 35, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !40, file: !9, line: 34, column: 15)
!43 = !DILocalVariable(name: "i", scope: !44, file: !9, line: 38, type: !7)
!44 = distinct !DILexicalBlock(scope: !14, file: !9, line: 38, column: 5)
!45 = !DILocation(line: 38, column: 14, scope: !44)
!46 = !DILocation(line: 38, column: 21, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !9, line: 38, column: 5)
!48 = !DILocation(line: 38, column: 25, scope: !47)
!49 = !DILocation(line: 38, column: 23, scope: !47)
!50 = !DILocation(line: 39, column: 23, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !9, line: 38, column: 33)
!52 = !DILocation(line: 39, column: 28, scope: !51)
!53 = !DILocation(line: 39, column: 30, scope: !51)
!54 = !DILocation(line: 39, column: 18, scope: !51)
!55 = !DILocation(line: 39, column: 9, scope: !51)
!56 = !DILocation(line: 39, column: 13, scope: !51)
!57 = !DILocation(line: 39, column: 16, scope: !51)
!58 = !DILocation(line: 38, column: 28, scope: !47)
!59 = !DILocalVariable(name: "count", scope: !14, file: !9, line: 42, type: !60)
!60 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!61 = !DILocation(line: 42, column: 10, scope: !14)
!62 = !DILocalVariable(name: "i", scope: !63, file: !9, line: 43, type: !7)
!63 = distinct !DILexicalBlock(scope: !14, file: !9, line: 43, column: 5)
!64 = !DILocation(line: 43, column: 14, scope: !63)
!65 = !DILocation(line: 43, column: 21, scope: !66)
!66 = distinct !DILexicalBlock(scope: !63, file: !9, line: 43, column: 5)
!67 = !DILocation(line: 43, column: 25, scope: !66)
!68 = !DILocation(line: 43, column: 23, scope: !66)
!69 = !DILocalVariable(name: "j", scope: !70, file: !9, line: 44, type: !7)
!70 = distinct !DILexicalBlock(scope: !71, file: !9, line: 44, column: 9)
!71 = distinct !DILexicalBlock(scope: !66, file: !9, line: 43, column: 33)
!72 = !DILocation(line: 44, column: 18, scope: !70)
!73 = !DILocation(line: 44, column: 22, scope: !70)
!74 = !DILocation(line: 44, column: 24, scope: !70)
!75 = !DILocation(line: 44, column: 29, scope: !76)
!76 = distinct !DILexicalBlock(scope: !70, file: !9, line: 44, column: 9)
!77 = !DILocation(line: 44, column: 33, scope: !76)
!78 = !DILocation(line: 44, column: 31, scope: !76)
!79 = !DILocation(line: 45, column: 17, scope: !80)
!80 = distinct !DILexicalBlock(scope: !81, file: !9, line: 45, column: 17)
!81 = distinct !DILexicalBlock(scope: !76, file: !9, line: 44, column: 41)
!82 = !DILocation(line: 45, column: 21, scope: !80)
!83 = !DILocation(line: 45, column: 26, scope: !80)
!84 = !DILocation(line: 45, column: 30, scope: !80)
!85 = !DILocation(line: 45, column: 24, scope: !80)
!86 = !DILocation(line: 46, column: 22, scope: !87)
!87 = distinct !DILexicalBlock(scope: !80, file: !9, line: 45, column: 34)
!88 = !DILocation(line: 44, column: 36, scope: !76)
!89 = !DILocation(line: 43, column: 28, scope: !66)
!90 = !DILocation(line: 51, column: 19, scope: !14)
!91 = !DILocation(line: 51, column: 14, scope: !14)
!92 = !DILocation(line: 51, column: 12, scope: !14)
!93 = !DILocation(line: 53, column: 10, scope: !14)
!94 = !DILocation(line: 53, column: 5, scope: !14)
!95 = !DILocation(line: 55, column: 5, scope: !14)
!96 = !DILocation(line: 56, column: 5, scope: !14)
!97 = !DILocation(line: 57, column: 1, scope: !14)

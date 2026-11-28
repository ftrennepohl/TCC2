; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/duplicates.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/duplicates.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %.reg2mem92 = alloca i32
  %tobool.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %values = alloca i32*, align 8
  %i = alloca i32, align 4
  %duplicates = alloca i32, align 4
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
  store i32 -1837862880, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar91 = load i32, i32* %switchVar
  switch i32 %switchVar91, label %switchDefault [
    i32 -1837862880, label %first
    i32 1544037320, label %if.then
    i32 1390046848, label %originalBB
    i32 -1285766696, label %originalBBpart2
    i32 472667413, label %if.end
    i32 -545602716, label %originalBB34
    i32 -943938677, label %originalBBpart246
    i32 1707640904, label %if.then1
    i32 -806320220, label %originalBB48
    i32 -1550516876, label %originalBBpart250
    i32 -2133479925, label %if.end2
    i32 580861021, label %for.cond
    i32 252614293, label %for.body
    i32 -802475587, label %for.inc
    i32 760536747, label %for.end
    i32 -209333715, label %originalBB52
    i32 -1397201800, label %originalBBpart254
    i32 453872321, label %for.cond9
    i32 654554578, label %for.body12
    i32 1199367838, label %originalBB56
    i32 38664412, label %originalBBpart260
    i32 1416664984, label %for.cond14
    i32 -1104578259, label %for.body17
    i32 -1069718780, label %if.then24
    i32 1298577511, label %originalBB62
    i32 -153195746, label %originalBBpart276
    i32 1077664798, label %if.end26
    i32 1638445987, label %for.inc27
    i32 -640780602, label %originalBB78
    i32 166643131, label %originalBBpart285
    i32 -1759295817, label %for.end29
    i32 478885565, label %for.inc30
    i32 170310208, label %for.end32
    i32 -356156182, label %return
    i32 1084792360, label %originalBB87
    i32 1907025003, label %originalBBpart289
    i32 -2097919875, label %originalBBalteredBB
    i32 2069758953, label %originalBB34alteredBB
    i32 -321378316, label %originalBB48alteredBB
    i32 409462105, label %originalBB52alteredBB
    i32 1882944099, label %originalBB56alteredBB
    i32 1529209632, label %originalBB62alteredBB
    i32 -464924290, label %originalBB78alteredBB
    i32 1341790914, label %originalBB87alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !26
  %1 = select i1 %cmp, i32 1544037320, i32 472667413
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, 1409694133
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 1409694133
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
  %28 = select i1 %26, i32 1390046848, i32 -2097919875
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 %29, -1924535077
  %32 = sub i32 %31, 1
  %33 = add i32 %32, -1924535077
  %34 = sub i32 %29, 1
  %35 = mul i32 %29, %33
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %30, 10
  %39 = and i1 %37, %38
  %40 = xor i1 %37, %38
  %41 = or i1 %39, %40
  %42 = or i1 %37, %38
  %43 = select i1 %41, i32 -1285766696, i32 -2097919875
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -356156182, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !29, metadata !DIExpression()), !dbg !30
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = add i32 %44, -1241014518
  %47 = sub i32 %46, 1
  %48 = sub i32 %47, -1241014518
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
  %70 = select i1 %68, i32 -545602716, i32 2069758953
  store i32 %70, i32* %switchVar
  br label %loopEnd

originalBB34:                                     ; preds = %loopEntry
  %71 = load i32, i32* %argc.addr, align 4, !dbg !31
  %72 = sub i32 0, 1
  %73 = add i32 %71, %72
  %sub = sub nsw i32 %71, 1, !dbg !32
  store i32 %73, i32* %count, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %values, metadata !33, metadata !DIExpression()), !dbg !34
  %74 = load i32, i32* %count, align 4, !dbg !35
  %conv = sext i32 %74 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %75 = bitcast i8* %call to i32*, !dbg !38
  store i32* %75, i32** %values, align 8, !dbg !34
  %76 = load i32*, i32** %values, align 8, !dbg !39
  %tobool = icmp ne i32* %76, null, !dbg !39
  store i1 %tobool, i1* %tobool.reg2mem
  %77 = load i32, i32* @x
  %78 = load i32, i32* @y
  %79 = sub i32 0, 1
  %80 = add i32 %77, %79
  %81 = sub i32 %77, 1
  %82 = mul i32 %77, %80
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %78, 10
  %86 = xor i1 %84, true
  %87 = xor i1 %85, true
  %88 = xor i1 false, true
  %89 = and i1 %86, false
  %90 = and i1 %84, %88
  %91 = and i1 %87, false
  %92 = and i1 %85, %88
  %93 = or i1 %89, %90
  %94 = or i1 %91, %92
  %95 = xor i1 %93, %94
  %96 = or i1 %86, %87
  %97 = xor i1 %96, true
  %98 = or i1 false, %88
  %99 = and i1 %97, %98
  %100 = or i1 %95, %99
  %101 = or i1 %84, %85
  %102 = select i1 %100, i32 -943938677, i32 2069758953
  store i32 %102, i32* %switchVar
  br label %loopEnd

originalBBpart246:                                ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %103 = select i1 %tobool.reload, i32 -2133479925, i32 1707640904
  store i32 %103, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %104 = load i32, i32* @x
  %105 = load i32, i32* @y
  %106 = sub i32 %104, 1758698157
  %107 = sub i32 %106, 1
  %108 = add i32 %107, 1758698157
  %109 = sub i32 %104, 1
  %110 = mul i32 %104, %108
  %111 = urem i32 %110, 2
  %112 = icmp eq i32 %111, 0
  %113 = icmp slt i32 %105, 10
  %114 = and i1 %112, %113
  %115 = xor i1 %112, %113
  %116 = or i1 %114, %115
  %117 = or i1 %112, %113
  %118 = select i1 %116, i32 -806320220, i32 -321378316
  store i32 %118, i32* %switchVar
  br label %loopEnd

originalBB48:                                     ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  %119 = load i32, i32* @x
  %120 = load i32, i32* @y
  %121 = sub i32 0, 1
  %122 = add i32 %119, %121
  %123 = sub i32 %119, 1
  %124 = mul i32 %119, %122
  %125 = urem i32 %124, 2
  %126 = icmp eq i32 %125, 0
  %127 = icmp slt i32 %120, 10
  %128 = and i1 %126, %127
  %129 = xor i1 %126, %127
  %130 = or i1 %128, %129
  %131 = or i1 %126, %127
  %132 = select i1 %130, i32 -1550516876, i32 -321378316
  store i32 %132, i32* %switchVar
  br label %loopEnd

originalBBpart250:                                ; preds = %loopEntry
  store i32 -356156182, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !43, metadata !DIExpression()), !dbg !45
  store i32 0, i32* %i, align 4, !dbg !45
  store i32 580861021, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %133 = load i32, i32* %i, align 4, !dbg !46
  %134 = load i32, i32* %count, align 4, !dbg !48
  %cmp3 = icmp slt i32 %133, %134, !dbg !49
  %135 = select i1 %cmp3, i32 252614293, i32 760536747
  store i32 %135, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %136 = load i8**, i8*** %argv.addr, align 8, !dbg !50
  %137 = load i32, i32* %i, align 4, !dbg !52
  %138 = sub i32 %137, -1968112665
  %139 = add i32 %138, 1
  %140 = add i32 %139, -1968112665
  %add = add nsw i32 %137, 1, !dbg !53
  %idxprom = sext i32 %140 to i64, !dbg !50
  %arrayidx = getelementptr inbounds i8*, i8** %136, i64 %idxprom, !dbg !50
  %141 = load i8*, i8** %arrayidx, align 8, !dbg !50
  %call5 = call i32 @atoi(i8* %141), !dbg !54
  %142 = load i32*, i32** %values, align 8, !dbg !55
  %143 = load i32, i32* %i, align 4, !dbg !56
  %idxprom6 = sext i32 %143 to i64, !dbg !55
  %arrayidx7 = getelementptr inbounds i32, i32* %142, i64 %idxprom6, !dbg !55
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !57
  store i32 -802475587, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %144 = load i32, i32* %i, align 4, !dbg !58
  %145 = sub i32 0, %144
  %146 = sub i32 0, 1
  %147 = add i32 %145, %146
  %148 = sub i32 0, %147
  %inc = add nsw i32 %144, 1, !dbg !58
  store i32 %148, i32* %i, align 4, !dbg !58
  store i32 580861021, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %duplicates, metadata !59, metadata !DIExpression()), !dbg !60
  %149 = load i32, i32* @x
  %150 = load i32, i32* @y
  %151 = add i32 %149, -1760498964
  %152 = sub i32 %151, 1
  %153 = sub i32 %152, -1760498964
  %154 = sub i32 %149, 1
  %155 = mul i32 %149, %153
  %156 = urem i32 %155, 2
  %157 = icmp eq i32 %156, 0
  %158 = icmp slt i32 %150, 10
  %159 = and i1 %157, %158
  %160 = xor i1 %157, %158
  %161 = or i1 %159, %160
  %162 = or i1 %157, %158
  %163 = select i1 %161, i32 -209333715, i32 409462105
  store i32 %163, i32* %switchVar
  br label %loopEnd

originalBB52:                                     ; preds = %loopEntry
  store i32 0, i32* %duplicates, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !61, metadata !DIExpression()), !dbg !63
  store i32 0, i32* %i8, align 4, !dbg !63
  %164 = load i32, i32* @x
  %165 = load i32, i32* @y
  %166 = sub i32 0, 1
  %167 = add i32 %164, %166
  %168 = sub i32 %164, 1
  %169 = mul i32 %164, %167
  %170 = urem i32 %169, 2
  %171 = icmp eq i32 %170, 0
  %172 = icmp slt i32 %165, 10
  %173 = and i1 %171, %172
  %174 = xor i1 %171, %172
  %175 = or i1 %173, %174
  %176 = or i1 %171, %172
  %177 = select i1 %175, i32 -1397201800, i32 409462105
  store i32 %177, i32* %switchVar
  br label %loopEnd

originalBBpart254:                                ; preds = %loopEntry
  store i32 453872321, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %178 = load i32, i32* %i8, align 4, !dbg !64
  %179 = load i32, i32* %count, align 4, !dbg !66
  %cmp10 = icmp slt i32 %178, %179, !dbg !67
  %180 = select i1 %cmp10, i32 654554578, i32 170310208
  store i32 %180, i32* %switchVar
  br label %loopEnd

for.body12:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !68, metadata !DIExpression()), !dbg !71
  %181 = load i32, i32* @x
  %182 = load i32, i32* @y
  %183 = add i32 %181, -1048219256
  %184 = sub i32 %183, 1
  %185 = sub i32 %184, -1048219256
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
  %207 = select i1 %205, i32 1199367838, i32 1882944099
  store i32 %207, i32* %switchVar
  br label %loopEnd

originalBB56:                                     ; preds = %loopEntry
  %208 = load i32, i32* %i8, align 4, !dbg !72
  %209 = add i32 %208, 1685659016
  %210 = add i32 %209, 1
  %211 = sub i32 %210, 1685659016
  %add13 = add nsw i32 %208, 1, !dbg !73
  store i32 %211, i32* %j, align 4, !dbg !71
  %212 = load i32, i32* @x
  %213 = load i32, i32* @y
  %214 = add i32 %212, 1374650819
  %215 = sub i32 %214, 1
  %216 = sub i32 %215, 1374650819
  %217 = sub i32 %212, 1
  %218 = mul i32 %212, %216
  %219 = urem i32 %218, 2
  %220 = icmp eq i32 %219, 0
  %221 = icmp slt i32 %213, 10
  %222 = xor i1 %220, true
  %223 = xor i1 %221, true
  %224 = xor i1 false, true
  %225 = and i1 %222, false
  %226 = and i1 %220, %224
  %227 = and i1 %223, false
  %228 = and i1 %221, %224
  %229 = or i1 %225, %226
  %230 = or i1 %227, %228
  %231 = xor i1 %229, %230
  %232 = or i1 %222, %223
  %233 = xor i1 %232, true
  %234 = or i1 false, %224
  %235 = and i1 %233, %234
  %236 = or i1 %231, %235
  %237 = or i1 %220, %221
  %238 = select i1 %236, i32 38664412, i32 1882944099
  store i32 %238, i32* %switchVar
  br label %loopEnd

originalBBpart260:                                ; preds = %loopEntry
  store i32 1416664984, i32* %switchVar
  br label %loopEnd

for.cond14:                                       ; preds = %loopEntry
  %239 = load i32, i32* %j, align 4, !dbg !74
  %240 = load i32, i32* %count, align 4, !dbg !76
  %cmp15 = icmp slt i32 %239, %240, !dbg !77
  %241 = select i1 %cmp15, i32 -1104578259, i32 -1759295817
  store i32 %241, i32* %switchVar
  br label %loopEnd

for.body17:                                       ; preds = %loopEntry
  %242 = load i32*, i32** %values, align 8, !dbg !78
  %243 = load i32, i32* %i8, align 4, !dbg !81
  %idxprom18 = sext i32 %243 to i64, !dbg !78
  %arrayidx19 = getelementptr inbounds i32, i32* %242, i64 %idxprom18, !dbg !78
  %244 = load i32, i32* %arrayidx19, align 4, !dbg !78
  %245 = load i32*, i32** %values, align 8, !dbg !82
  %246 = load i32, i32* %j, align 4, !dbg !83
  %idxprom20 = sext i32 %246 to i64, !dbg !82
  %arrayidx21 = getelementptr inbounds i32, i32* %245, i64 %idxprom20, !dbg !82
  %247 = load i32, i32* %arrayidx21, align 4, !dbg !82
  %cmp22 = icmp eq i32 %244, %247, !dbg !84
  %248 = select i1 %cmp22, i32 -1069718780, i32 1077664798
  store i32 %248, i32* %switchVar
  br label %loopEnd

if.then24:                                        ; preds = %loopEntry
  %249 = load i32, i32* @x
  %250 = load i32, i32* @y
  %251 = add i32 %249, 389448213
  %252 = sub i32 %251, 1
  %253 = sub i32 %252, 389448213
  %254 = sub i32 %249, 1
  %255 = mul i32 %249, %253
  %256 = urem i32 %255, 2
  %257 = icmp eq i32 %256, 0
  %258 = icmp slt i32 %250, 10
  %259 = and i1 %257, %258
  %260 = xor i1 %257, %258
  %261 = or i1 %259, %260
  %262 = or i1 %257, %258
  %263 = select i1 %261, i32 1298577511, i32 1529209632
  store i32 %263, i32* %switchVar
  br label %loopEnd

originalBB62:                                     ; preds = %loopEntry
  %264 = load i32, i32* %duplicates, align 4, !dbg !85
  %265 = add i32 %264, 193504795
  %266 = add i32 %265, 1
  %267 = sub i32 %266, 193504795
  %inc25 = add nsw i32 %264, 1, !dbg !85
  store i32 %267, i32* %duplicates, align 4, !dbg !85
  %268 = load i32, i32* @x
  %269 = load i32, i32* @y
  %270 = add i32 %268, 291973308
  %271 = sub i32 %270, 1
  %272 = sub i32 %271, 291973308
  %273 = sub i32 %268, 1
  %274 = mul i32 %268, %272
  %275 = urem i32 %274, 2
  %276 = icmp eq i32 %275, 0
  %277 = icmp slt i32 %269, 10
  %278 = and i1 %276, %277
  %279 = xor i1 %276, %277
  %280 = or i1 %278, %279
  %281 = or i1 %276, %277
  %282 = select i1 %280, i32 -153195746, i32 1529209632
  store i32 %282, i32* %switchVar
  br label %loopEnd

originalBBpart276:                                ; preds = %loopEntry
  store i32 -1759295817, i32* %switchVar
  br label %loopEnd

if.end26:                                         ; preds = %loopEntry
  store i32 1638445987, i32* %switchVar
  br label %loopEnd

for.inc27:                                        ; preds = %loopEntry
  %283 = load i32, i32* @x
  %284 = load i32, i32* @y
  %285 = sub i32 0, 1
  %286 = add i32 %283, %285
  %287 = sub i32 %283, 1
  %288 = mul i32 %283, %286
  %289 = urem i32 %288, 2
  %290 = icmp eq i32 %289, 0
  %291 = icmp slt i32 %284, 10
  %292 = and i1 %290, %291
  %293 = xor i1 %290, %291
  %294 = or i1 %292, %293
  %295 = or i1 %290, %291
  %296 = select i1 %294, i32 -640780602, i32 -464924290
  store i32 %296, i32* %switchVar
  br label %loopEnd

originalBB78:                                     ; preds = %loopEntry
  %297 = load i32, i32* %j, align 4, !dbg !87
  %298 = sub i32 0, %297
  %299 = sub i32 0, 1
  %300 = add i32 %298, %299
  %301 = sub i32 0, %300
  %inc28 = add nsw i32 %297, 1, !dbg !87
  store i32 %301, i32* %j, align 4, !dbg !87
  %302 = load i32, i32* @x
  %303 = load i32, i32* @y
  %304 = sub i32 %302, -923901733
  %305 = sub i32 %304, 1
  %306 = add i32 %305, -923901733
  %307 = sub i32 %302, 1
  %308 = mul i32 %302, %306
  %309 = urem i32 %308, 2
  %310 = icmp eq i32 %309, 0
  %311 = icmp slt i32 %303, 10
  %312 = and i1 %310, %311
  %313 = xor i1 %310, %311
  %314 = or i1 %312, %313
  %315 = or i1 %310, %311
  %316 = select i1 %314, i32 166643131, i32 -464924290
  store i32 %316, i32* %switchVar
  br label %loopEnd

originalBBpart285:                                ; preds = %loopEntry
  store i32 1416664984, i32* %switchVar
  br label %loopEnd

for.end29:                                        ; preds = %loopEntry
  store i32 478885565, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %317 = load i32, i32* %i8, align 4, !dbg !88
  %318 = sub i32 %317, -152754979
  %319 = add i32 %318, 1
  %320 = add i32 %319, -152754979
  %inc31 = add nsw i32 %317, 1, !dbg !88
  store i32 %320, i32* %i8, align 4, !dbg !88
  store i32 453872321, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  %321 = load i32, i32* %duplicates, align 4, !dbg !89
  store i32 %321, i32* @result, align 4, !dbg !90
  %322 = load i32*, i32** %values, align 8, !dbg !91
  %323 = bitcast i32* %322 to i8*, !dbg !91
  call void @free(i8* %323), !dbg !92
  %call33 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !93
  store i32 0, i32* %retval, align 4, !dbg !94
  store i32 -356156182, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %324 = load i32, i32* @x
  %325 = load i32, i32* @y
  %326 = sub i32 %324, 232620932
  %327 = sub i32 %326, 1
  %328 = add i32 %327, 232620932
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
  %350 = select i1 %348, i32 1084792360, i32 1341790914
  store i32 %350, i32* %switchVar
  br label %loopEnd

originalBB87:                                     ; preds = %loopEntry
  %351 = load i32, i32* %retval, align 4, !dbg !95
  store i32 %351, i32* %.reg2mem92
  %352 = load i32, i32* @x
  %353 = load i32, i32* @y
  %354 = sub i32 0, 1
  %355 = add i32 %352, %354
  %356 = sub i32 %352, 1
  %357 = mul i32 %352, %355
  %358 = urem i32 %357, 2
  %359 = icmp eq i32 %358, 0
  %360 = icmp slt i32 %353, 10
  %361 = and i1 %359, %360
  %362 = xor i1 %359, %360
  %363 = or i1 %361, %362
  %364 = or i1 %359, %360
  %365 = select i1 %363, i32 1907025003, i32 1341790914
  store i32 %365, i32* %switchVar
  br label %loopEnd

originalBBpart289:                                ; preds = %loopEntry
  %.reload93 = load volatile i32, i32* %.reg2mem92
  ret i32 %.reload93, !dbg !95

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 1390046848, i32* %switchVar
  br label %loopEnd

originalBB34alteredBB:                            ; preds = %loopEntry
  %366 = load i32, i32* %argc.addr, align 4, !dbg !31
  %367 = sub i32 %366, -2106772237
  %368 = sub i32 %367, 1
  %369 = add i32 %368, -2106772237
  %_ = sub i32 %366, 1
  %gen = mul i32 %369, 1
  %370 = sub i32 0, 697335316
  %371 = sub i32 %370, %366
  %372 = add i32 %371, 697335316
  %_35 = sub i32 0, %366
  %373 = add i32 %372, 2056981784
  %374 = add i32 %373, 1
  %375 = sub i32 %374, 2056981784
  %gen36 = add i32 %372, 1
  %376 = sub i32 %366, 1245383333
  %377 = sub i32 %376, 1
  %378 = add i32 %377, 1245383333
  %subalteredBB = sub nsw i32 %366, 1, !dbg !32
  store i32 %378, i32* %count, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata !4, metadata !96, metadata !DIExpression()), !dbg !34
  %379 = load i32, i32* %count, align 4, !dbg !35
  %convalteredBB = sext i32 %379 to i64, !dbg !35
  %380 = sub i64 0, 4
  %381 = add i64 %convalteredBB, %380
  %_37 = sub i64 %convalteredBB, 4
  %gen38 = mul i64 %381, 4
  %382 = sub i64 0, 4
  %383 = add i64 %convalteredBB, %382
  %_39 = sub i64 %convalteredBB, 4
  %gen40 = mul i64 %383, 4
  %384 = sub i64 %convalteredBB, 5151490781831289471
  %385 = sub i64 %384, 4
  %386 = add i64 %385, 5151490781831289471
  %_41 = sub i64 %convalteredBB, 4
  %gen42 = mul i64 %386, 4
  %387 = sub i64 %convalteredBB, -8057861116992747396
  %388 = sub i64 %387, 4
  %389 = add i64 %388, -8057861116992747396
  %_43 = sub i64 %convalteredBB, 4
  %gen44 = mul i64 %389, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !36
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !37
  %390 = bitcast i8* %callalteredBB to i32*, !dbg !38
  store i32* %390, i32** %values, align 8, !dbg !34
  %391 = load i32*, i32** %values, align 8, !dbg !39
  %toboolalteredBB = icmp ne i32* %391, null, !dbg !39
  store i32 -545602716, i32* %switchVar
  br label %loopEnd

originalBB48alteredBB:                            ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 -806320220, i32* %switchVar
  br label %loopEnd

originalBB52alteredBB:                            ; preds = %loopEntry
  store i32 0, i32* %duplicates, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata !4, metadata !102, metadata !DIExpression()), !dbg !63
  store i32 0, i32* %i8, align 4, !dbg !63
  store i32 -209333715, i32* %switchVar
  br label %loopEnd

originalBB56alteredBB:                            ; preds = %loopEntry
  %392 = load i32, i32* %i8, align 4, !dbg !72
  %393 = sub i32 0, -824546999
  %394 = sub i32 %393, %392
  %395 = add i32 %394, -824546999
  %_57 = sub i32 0, %392
  %396 = sub i32 0, 1
  %397 = sub i32 %395, %396
  %gen58 = add i32 %395, 1
  %398 = sub i32 0, %392
  %399 = sub i32 0, 1
  %400 = add i32 %398, %399
  %401 = sub i32 0, %400
  %add13alteredBB = add nsw i32 %392, 1, !dbg !73
  store i32 %401, i32* %j, align 4, !dbg !71
  store i32 1199367838, i32* %switchVar
  br label %loopEnd

originalBB62alteredBB:                            ; preds = %loopEntry
  %402 = load i32, i32* %duplicates, align 4, !dbg !85
  %403 = sub i32 0, 1
  %404 = add i32 %402, %403
  %_63 = sub i32 %402, 1
  %gen64 = mul i32 %404, 1
  %405 = add i32 0, -1674850195
  %406 = sub i32 %405, %402
  %407 = sub i32 %406, -1674850195
  %_65 = sub i32 0, %402
  %408 = sub i32 0, %407
  %409 = sub i32 0, 1
  %410 = add i32 %408, %409
  %411 = sub i32 0, %410
  %gen66 = add i32 %407, 1
  %412 = sub i32 0, -395412489
  %413 = sub i32 %412, %402
  %414 = add i32 %413, -395412489
  %_67 = sub i32 0, %402
  %415 = sub i32 0, %414
  %416 = sub i32 0, 1
  %417 = add i32 %415, %416
  %418 = sub i32 0, %417
  %gen68 = add i32 %414, 1
  %419 = sub i32 %402, 661356840
  %420 = sub i32 %419, 1
  %421 = add i32 %420, 661356840
  %_69 = sub i32 %402, 1
  %gen70 = mul i32 %421, 1
  %422 = sub i32 0, 1
  %423 = add i32 %402, %422
  %_71 = sub i32 %402, 1
  %gen72 = mul i32 %423, 1
  %424 = add i32 0, 949954382
  %425 = sub i32 %424, %402
  %426 = sub i32 %425, 949954382
  %_73 = sub i32 0, %402
  %427 = sub i32 0, %426
  %428 = sub i32 0, 1
  %429 = add i32 %427, %428
  %430 = sub i32 0, %429
  %gen74 = add i32 %426, 1
  %431 = add i32 %402, 420497243
  %432 = add i32 %431, 1
  %433 = sub i32 %432, 420497243
  %inc25alteredBB = add nsw i32 %402, 1, !dbg !85
  store i32 %433, i32* %duplicates, align 4, !dbg !85
  store i32 1298577511, i32* %switchVar
  br label %loopEnd

originalBB78alteredBB:                            ; preds = %loopEntry
  %434 = load i32, i32* %j, align 4, !dbg !87
  %435 = add i32 %434, -1730140032
  %436 = sub i32 %435, 1
  %437 = sub i32 %436, -1730140032
  %_79 = sub i32 %434, 1
  %gen80 = mul i32 %437, 1
  %_81 = shl i32 %434, 1
  %438 = add i32 0, -1392382098
  %439 = sub i32 %438, %434
  %440 = sub i32 %439, -1392382098
  %_82 = sub i32 0, %434
  %441 = sub i32 0, %440
  %442 = sub i32 0, 1
  %443 = add i32 %441, %442
  %444 = sub i32 0, %443
  %gen83 = add i32 %440, 1
  %445 = sub i32 0, %434
  %446 = sub i32 0, 1
  %447 = add i32 %445, %446
  %448 = sub i32 0, %447
  %inc28alteredBB = add nsw i32 %434, 1, !dbg !87
  store i32 %448, i32* %j, align 4, !dbg !87
  store i32 -640780602, i32* %switchVar
  br label %loopEnd

originalBB87alteredBB:                            ; preds = %loopEntry
  %449 = load i32, i32* %retval, align 4, !dbg !95
  store i32 1084792360, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB87alteredBB, %originalBB78alteredBB, %originalBB62alteredBB, %originalBB56alteredBB, %originalBB52alteredBB, %originalBB48alteredBB, %originalBB34alteredBB, %originalBBalteredBB, %originalBB87, %return, %for.end32, %for.inc30, %for.end29, %originalBBpart285, %originalBB78, %for.inc27, %if.end26, %originalBBpart276, %originalBB62, %if.then24, %for.body17, %for.cond14, %originalBBpart260, %originalBB56, %for.body12, %for.cond9, %originalBBpart254, %originalBB52, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %originalBBpart250, %originalBB48, %if.then1, %originalBBpart246, %originalBB34, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/duplicates.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/duplicates.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 24, type: !7)
!21 = !DILocation(line: 24, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 24, type: !17)
!23 = !DILocation(line: 24, column: 26, scope: !14)
!24 = !DILocation(line: 25, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 25, column: 9)
!26 = !DILocation(line: 25, column: 14, scope: !25)
!27 = !DILocation(line: 26, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !9, line: 25, column: 20)
!29 = !DILocalVariable(name: "count", scope: !14, file: !9, line: 29, type: !7)
!30 = !DILocation(line: 29, column: 9, scope: !14)
!31 = !DILocation(line: 29, column: 17, scope: !14)
!32 = !DILocation(line: 29, column: 22, scope: !14)
!33 = !DILocalVariable(name: "values", scope: !14, file: !9, line: 30, type: !6)
!34 = !DILocation(line: 30, column: 10, scope: !14)
!35 = !DILocation(line: 30, column: 33, scope: !14)
!36 = !DILocation(line: 30, column: 39, scope: !14)
!37 = !DILocation(line: 30, column: 26, scope: !14)
!38 = !DILocation(line: 30, column: 19, scope: !14)
!39 = !DILocation(line: 31, column: 10, scope: !40)
!40 = distinct !DILexicalBlock(scope: !14, file: !9, line: 31, column: 9)
!41 = !DILocation(line: 32, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !40, file: !9, line: 31, column: 18)
!43 = !DILocalVariable(name: "i", scope: !44, file: !9, line: 36, type: !7)
!44 = distinct !DILexicalBlock(scope: !14, file: !9, line: 36, column: 5)
!45 = !DILocation(line: 36, column: 14, scope: !44)
!46 = !DILocation(line: 36, column: 21, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !9, line: 36, column: 5)
!48 = !DILocation(line: 36, column: 25, scope: !47)
!49 = !DILocation(line: 36, column: 23, scope: !47)
!50 = !DILocation(line: 37, column: 26, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !9, line: 36, column: 37)
!52 = !DILocation(line: 37, column: 31, scope: !51)
!53 = !DILocation(line: 37, column: 33, scope: !51)
!54 = !DILocation(line: 37, column: 21, scope: !51)
!55 = !DILocation(line: 37, column: 9, scope: !51)
!56 = !DILocation(line: 37, column: 16, scope: !51)
!57 = !DILocation(line: 37, column: 19, scope: !51)
!58 = !DILocation(line: 36, column: 32, scope: !47)
!59 = !DILocalVariable(name: "duplicates", scope: !14, file: !9, line: 40, type: !7)
!60 = !DILocation(line: 40, column: 9, scope: !14)
!61 = !DILocalVariable(name: "i", scope: !62, file: !9, line: 43, type: !7)
!62 = distinct !DILexicalBlock(scope: !14, file: !9, line: 43, column: 5)
!63 = !DILocation(line: 43, column: 14, scope: !62)
!64 = !DILocation(line: 43, column: 21, scope: !65)
!65 = distinct !DILexicalBlock(scope: !62, file: !9, line: 43, column: 5)
!66 = !DILocation(line: 43, column: 25, scope: !65)
!67 = !DILocation(line: 43, column: 23, scope: !65)
!68 = !DILocalVariable(name: "j", scope: !69, file: !9, line: 44, type: !7)
!69 = distinct !DILexicalBlock(scope: !70, file: !9, line: 44, column: 9)
!70 = distinct !DILexicalBlock(scope: !65, file: !9, line: 43, column: 37)
!71 = !DILocation(line: 44, column: 18, scope: !69)
!72 = !DILocation(line: 44, column: 22, scope: !69)
!73 = !DILocation(line: 44, column: 24, scope: !69)
!74 = !DILocation(line: 44, column: 29, scope: !75)
!75 = distinct !DILexicalBlock(scope: !69, file: !9, line: 44, column: 9)
!76 = !DILocation(line: 44, column: 33, scope: !75)
!77 = !DILocation(line: 44, column: 31, scope: !75)
!78 = !DILocation(line: 45, column: 17, scope: !79)
!79 = distinct !DILexicalBlock(scope: !80, file: !9, line: 45, column: 17)
!80 = distinct !DILexicalBlock(scope: !75, file: !9, line: 44, column: 45)
!81 = !DILocation(line: 45, column: 24, scope: !79)
!82 = !DILocation(line: 45, column: 30, scope: !79)
!83 = !DILocation(line: 45, column: 37, scope: !79)
!84 = !DILocation(line: 45, column: 27, scope: !79)
!85 = !DILocation(line: 46, column: 27, scope: !86)
!86 = distinct !DILexicalBlock(scope: !79, file: !9, line: 45, column: 41)
!87 = !DILocation(line: 44, column: 40, scope: !75)
!88 = !DILocation(line: 43, column: 32, scope: !65)
!89 = !DILocation(line: 52, column: 14, scope: !14)
!90 = !DILocation(line: 52, column: 12, scope: !14)
!91 = !DILocation(line: 54, column: 10, scope: !14)
!92 = !DILocation(line: 54, column: 5, scope: !14)
!93 = !DILocation(line: 56, column: 5, scope: !14)
!94 = !DILocation(line: 58, column: 5, scope: !14)
!95 = !DILocation(line: 59, column: 1, scope: !14)
!96 = !DILocalVariable(name: "values", scope: !97, file: !9, line: 30, type: !6)
!97 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !98, retainedNodes: !4)
!98 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !99, splitDebugInlining: false, nameTableKind: None)
!99 = !{!100}
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(name: "result", scope: !98, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!102 = !DILocalVariable(name: "i", scope: !103, file: !9, line: 43, type: !7)
!103 = distinct !DILexicalBlock(scope: !104, file: !9, line: 43, column: 5)
!104 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !4)
!105 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !106, splitDebugInlining: false, nameTableKind: None)
!106 = !{!107}
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(name: "result", scope: !105, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)

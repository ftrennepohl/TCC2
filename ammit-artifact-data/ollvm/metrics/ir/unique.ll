; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %.reg2mem70 = alloca i32
  %cmp10.reg2mem = alloca i1
  %cmp3.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %values = alloca i32*, align 8
  %i = alloca i32, align 4
  %unique_count = alloca i32, align 4
  %i8 = alloca i32, align 4
  %is_unique = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 997662388, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar69 = load i32, i32* %switchVar
  switch i32 %switchVar69, label %switchDefault [
    i32 997662388, label %first
    i32 -1454020289, label %if.then
    i32 502604878, label %if.end
    i32 1557541919, label %if.then1
    i32 2096258669, label %if.end2
    i32 1673977254, label %for.cond
    i32 1405592736, label %originalBB
    i32 -1085380284, label %originalBBpart2
    i32 -1600112672, label %for.body
    i32 -1577480034, label %originalBB36
    i32 -121431667, label %originalBBpart247
    i32 -1141226660, label %for.inc
    i32 -640141996, label %for.end
    i32 -1527680963, label %originalBB49
    i32 1780938178, label %originalBBpart251
    i32 -1469464122, label %for.cond9
    i32 1843634040, label %originalBB53
    i32 -212377803, label %originalBBpart255
    i32 -985064631, label %for.body12
    i32 -1796764499, label %originalBB57
    i32 766507651, label %originalBBpart259
    i32 1584556272, label %for.cond13
    i32 629138697, label %for.body16
    i32 -1210302472, label %if.then23
    i32 809198554, label %originalBB61
    i32 566623458, label %originalBBpart263
    i32 1430381763, label %if.end24
    i32 726018613, label %for.inc25
    i32 1047021110, label %for.end27
    i32 -382242960, label %if.then29
    i32 194612639, label %if.end31
    i32 1677305284, label %for.inc32
    i32 -1812177541, label %for.end34
    i32 1698999741, label %return
    i32 604219035, label %originalBB65
    i32 10852598, label %originalBBpart267
    i32 -361393493, label %originalBBalteredBB
    i32 1201626072, label %originalBB36alteredBB
    i32 -2035227672, label %originalBB49alteredBB
    i32 -1411296440, label %originalBB53alteredBB
    i32 -1246267274, label %originalBB57alteredBB
    i32 -1109882185, label %originalBB61alteredBB
    i32 -820271175, label %originalBB65alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !26
  %1 = select i1 %cmp, i32 -1454020289, i32 502604878
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 1698999741, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !29, metadata !DIExpression()), !dbg !30
  %2 = load i32, i32* %argc.addr, align 4, !dbg !31
  %3 = sub i32 0, 1
  %4 = add i32 %2, %3
  %sub = sub nsw i32 %2, 1, !dbg !32
  store i32 %4, i32* %count, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %values, metadata !33, metadata !DIExpression()), !dbg !34
  %5 = load i32, i32* %count, align 4, !dbg !35
  %conv = sext i32 %5 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %6 = bitcast i8* %call to i32*, !dbg !38
  store i32* %6, i32** %values, align 8, !dbg !34
  %7 = load i32*, i32** %values, align 8, !dbg !39
  %tobool = icmp ne i32* %7, null, !dbg !39
  %8 = select i1 %tobool, i32 2096258669, i32 1557541919
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 1698999741, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !43, metadata !DIExpression()), !dbg !45
  store i32 0, i32* %i, align 4, !dbg !45
  store i32 1673977254, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %9 = load i32, i32* @x
  %10 = load i32, i32* @y
  %11 = add i32 %9, -1274102101
  %12 = sub i32 %11, 1
  %13 = sub i32 %12, -1274102101
  %14 = sub i32 %9, 1
  %15 = mul i32 %9, %13
  %16 = urem i32 %15, 2
  %17 = icmp eq i32 %16, 0
  %18 = icmp slt i32 %10, 10
  %19 = xor i1 %17, true
  %20 = xor i1 %18, true
  %21 = xor i1 false, true
  %22 = and i1 %19, false
  %23 = and i1 %17, %21
  %24 = and i1 %20, false
  %25 = and i1 %18, %21
  %26 = or i1 %22, %23
  %27 = or i1 %24, %25
  %28 = xor i1 %26, %27
  %29 = or i1 %19, %20
  %30 = xor i1 %29, true
  %31 = or i1 false, %21
  %32 = and i1 %30, %31
  %33 = or i1 %28, %32
  %34 = or i1 %17, %18
  %35 = select i1 %33, i32 1405592736, i32 -361393493
  store i32 %35, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %36 = load i32, i32* %i, align 4, !dbg !46
  %37 = load i32, i32* %count, align 4, !dbg !48
  %cmp3 = icmp slt i32 %36, %37, !dbg !49
  store i1 %cmp3, i1* %cmp3.reg2mem
  %38 = load i32, i32* @x
  %39 = load i32, i32* @y
  %40 = sub i32 0, 1
  %41 = add i32 %38, %40
  %42 = sub i32 %38, 1
  %43 = mul i32 %38, %41
  %44 = urem i32 %43, 2
  %45 = icmp eq i32 %44, 0
  %46 = icmp slt i32 %39, 10
  %47 = xor i1 %45, true
  %48 = xor i1 %46, true
  %49 = xor i1 true, true
  %50 = and i1 %47, true
  %51 = and i1 %45, %49
  %52 = and i1 %48, true
  %53 = and i1 %46, %49
  %54 = or i1 %50, %51
  %55 = or i1 %52, %53
  %56 = xor i1 %54, %55
  %57 = or i1 %47, %48
  %58 = xor i1 %57, true
  %59 = or i1 true, %49
  %60 = and i1 %58, %59
  %61 = or i1 %56, %60
  %62 = or i1 %45, %46
  %63 = select i1 %61, i32 -1085380284, i32 -361393493
  store i32 %63, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %64 = select i1 %cmp3.reload, i32 -1600112672, i32 -640141996
  store i32 %64, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %65 = load i32, i32* @x
  %66 = load i32, i32* @y
  %67 = sub i32 0, 1
  %68 = add i32 %65, %67
  %69 = sub i32 %65, 1
  %70 = mul i32 %65, %68
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %66, 10
  %74 = xor i1 %72, true
  %75 = xor i1 %73, true
  %76 = xor i1 false, true
  %77 = and i1 %74, false
  %78 = and i1 %72, %76
  %79 = and i1 %75, false
  %80 = and i1 %73, %76
  %81 = or i1 %77, %78
  %82 = or i1 %79, %80
  %83 = xor i1 %81, %82
  %84 = or i1 %74, %75
  %85 = xor i1 %84, true
  %86 = or i1 false, %76
  %87 = and i1 %85, %86
  %88 = or i1 %83, %87
  %89 = or i1 %72, %73
  %90 = select i1 %88, i32 -1577480034, i32 1201626072
  store i32 %90, i32* %switchVar
  br label %loopEnd

originalBB36:                                     ; preds = %loopEntry
  %91 = load i8**, i8*** %argv.addr, align 8, !dbg !50
  %92 = load i32, i32* %i, align 4, !dbg !52
  %93 = add i32 %92, 1946413378
  %94 = add i32 %93, 1
  %95 = sub i32 %94, 1946413378
  %add = add nsw i32 %92, 1, !dbg !53
  %idxprom = sext i32 %95 to i64, !dbg !50
  %arrayidx = getelementptr inbounds i8*, i8** %91, i64 %idxprom, !dbg !50
  %96 = load i8*, i8** %arrayidx, align 8, !dbg !50
  %call5 = call i32 @atoi(i8* %96), !dbg !54
  %97 = load i32*, i32** %values, align 8, !dbg !55
  %98 = load i32, i32* %i, align 4, !dbg !56
  %idxprom6 = sext i32 %98 to i64, !dbg !55
  %arrayidx7 = getelementptr inbounds i32, i32* %97, i64 %idxprom6, !dbg !55
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !57
  %99 = load i32, i32* @x
  %100 = load i32, i32* @y
  %101 = add i32 %99, -429488326
  %102 = sub i32 %101, 1
  %103 = sub i32 %102, -429488326
  %104 = sub i32 %99, 1
  %105 = mul i32 %99, %103
  %106 = urem i32 %105, 2
  %107 = icmp eq i32 %106, 0
  %108 = icmp slt i32 %100, 10
  %109 = xor i1 %107, true
  %110 = xor i1 %108, true
  %111 = xor i1 false, true
  %112 = and i1 %109, false
  %113 = and i1 %107, %111
  %114 = and i1 %110, false
  %115 = and i1 %108, %111
  %116 = or i1 %112, %113
  %117 = or i1 %114, %115
  %118 = xor i1 %116, %117
  %119 = or i1 %109, %110
  %120 = xor i1 %119, true
  %121 = or i1 false, %111
  %122 = and i1 %120, %121
  %123 = or i1 %118, %122
  %124 = or i1 %107, %108
  %125 = select i1 %123, i32 -121431667, i32 1201626072
  store i32 %125, i32* %switchVar
  br label %loopEnd

originalBBpart247:                                ; preds = %loopEntry
  store i32 -1141226660, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %126 = load i32, i32* %i, align 4, !dbg !58
  %127 = add i32 %126, 1401808755
  %128 = add i32 %127, 1
  %129 = sub i32 %128, 1401808755
  %inc = add nsw i32 %126, 1, !dbg !58
  store i32 %129, i32* %i, align 4, !dbg !58
  store i32 1673977254, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %unique_count, metadata !59, metadata !DIExpression()), !dbg !60
  %130 = load i32, i32* @x
  %131 = load i32, i32* @y
  %132 = add i32 %130, -1098086856
  %133 = sub i32 %132, 1
  %134 = sub i32 %133, -1098086856
  %135 = sub i32 %130, 1
  %136 = mul i32 %130, %134
  %137 = urem i32 %136, 2
  %138 = icmp eq i32 %137, 0
  %139 = icmp slt i32 %131, 10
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
  %156 = select i1 %154, i32 -1527680963, i32 -2035227672
  store i32 %156, i32* %switchVar
  br label %loopEnd

originalBB49:                                     ; preds = %loopEntry
  store i32 0, i32* %unique_count, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !61, metadata !DIExpression()), !dbg !63
  store i32 0, i32* %i8, align 4, !dbg !63
  %157 = load i32, i32* @x
  %158 = load i32, i32* @y
  %159 = sub i32 0, 1
  %160 = add i32 %157, %159
  %161 = sub i32 %157, 1
  %162 = mul i32 %157, %160
  %163 = urem i32 %162, 2
  %164 = icmp eq i32 %163, 0
  %165 = icmp slt i32 %158, 10
  %166 = and i1 %164, %165
  %167 = xor i1 %164, %165
  %168 = or i1 %166, %167
  %169 = or i1 %164, %165
  %170 = select i1 %168, i32 1780938178, i32 -2035227672
  store i32 %170, i32* %switchVar
  br label %loopEnd

originalBBpart251:                                ; preds = %loopEntry
  store i32 -1469464122, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %171 = load i32, i32* @x
  %172 = load i32, i32* @y
  %173 = sub i32 0, 1
  %174 = add i32 %171, %173
  %175 = sub i32 %171, 1
  %176 = mul i32 %171, %174
  %177 = urem i32 %176, 2
  %178 = icmp eq i32 %177, 0
  %179 = icmp slt i32 %172, 10
  %180 = xor i1 %178, true
  %181 = xor i1 %179, true
  %182 = xor i1 true, true
  %183 = and i1 %180, true
  %184 = and i1 %178, %182
  %185 = and i1 %181, true
  %186 = and i1 %179, %182
  %187 = or i1 %183, %184
  %188 = or i1 %185, %186
  %189 = xor i1 %187, %188
  %190 = or i1 %180, %181
  %191 = xor i1 %190, true
  %192 = or i1 true, %182
  %193 = and i1 %191, %192
  %194 = or i1 %189, %193
  %195 = or i1 %178, %179
  %196 = select i1 %194, i32 1843634040, i32 -1411296440
  store i32 %196, i32* %switchVar
  br label %loopEnd

originalBB53:                                     ; preds = %loopEntry
  %197 = load i32, i32* %i8, align 4, !dbg !64
  %198 = load i32, i32* %count, align 4, !dbg !66
  %cmp10 = icmp slt i32 %197, %198, !dbg !67
  store i1 %cmp10, i1* %cmp10.reg2mem
  %199 = load i32, i32* @x
  %200 = load i32, i32* @y
  %201 = sub i32 %199, 854370912
  %202 = sub i32 %201, 1
  %203 = add i32 %202, 854370912
  %204 = sub i32 %199, 1
  %205 = mul i32 %199, %203
  %206 = urem i32 %205, 2
  %207 = icmp eq i32 %206, 0
  %208 = icmp slt i32 %200, 10
  %209 = and i1 %207, %208
  %210 = xor i1 %207, %208
  %211 = or i1 %209, %210
  %212 = or i1 %207, %208
  %213 = select i1 %211, i32 -212377803, i32 -1411296440
  store i32 %213, i32* %switchVar
  br label %loopEnd

originalBBpart255:                                ; preds = %loopEntry
  %cmp10.reload = load volatile i1, i1* %cmp10.reg2mem
  %214 = select i1 %cmp10.reload, i32 -985064631, i32 -1812177541
  store i32 %214, i32* %switchVar
  br label %loopEnd

for.body12:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %is_unique, metadata !68, metadata !DIExpression()), !dbg !70
  %215 = load i32, i32* @x
  %216 = load i32, i32* @y
  %217 = sub i32 %215, -2133220614
  %218 = sub i32 %217, 1
  %219 = add i32 %218, -2133220614
  %220 = sub i32 %215, 1
  %221 = mul i32 %215, %219
  %222 = urem i32 %221, 2
  %223 = icmp eq i32 %222, 0
  %224 = icmp slt i32 %216, 10
  %225 = xor i1 %223, true
  %226 = xor i1 %224, true
  %227 = xor i1 true, true
  %228 = and i1 %225, true
  %229 = and i1 %223, %227
  %230 = and i1 %226, true
  %231 = and i1 %224, %227
  %232 = or i1 %228, %229
  %233 = or i1 %230, %231
  %234 = xor i1 %232, %233
  %235 = or i1 %225, %226
  %236 = xor i1 %235, true
  %237 = or i1 true, %227
  %238 = and i1 %236, %237
  %239 = or i1 %234, %238
  %240 = or i1 %223, %224
  %241 = select i1 %239, i32 -1796764499, i32 -1246267274
  store i32 %241, i32* %switchVar
  br label %loopEnd

originalBB57:                                     ; preds = %loopEntry
  store i32 1, i32* %is_unique, align 4, !dbg !70
  call void @llvm.dbg.declare(metadata i32* %j, metadata !71, metadata !DIExpression()), !dbg !73
  store i32 0, i32* %j, align 4, !dbg !73
  %242 = load i32, i32* @x
  %243 = load i32, i32* @y
  %244 = add i32 %242, -743031041
  %245 = sub i32 %244, 1
  %246 = sub i32 %245, -743031041
  %247 = sub i32 %242, 1
  %248 = mul i32 %242, %246
  %249 = urem i32 %248, 2
  %250 = icmp eq i32 %249, 0
  %251 = icmp slt i32 %243, 10
  %252 = xor i1 %250, true
  %253 = xor i1 %251, true
  %254 = xor i1 false, true
  %255 = and i1 %252, false
  %256 = and i1 %250, %254
  %257 = and i1 %253, false
  %258 = and i1 %251, %254
  %259 = or i1 %255, %256
  %260 = or i1 %257, %258
  %261 = xor i1 %259, %260
  %262 = or i1 %252, %253
  %263 = xor i1 %262, true
  %264 = or i1 false, %254
  %265 = and i1 %263, %264
  %266 = or i1 %261, %265
  %267 = or i1 %250, %251
  %268 = select i1 %266, i32 766507651, i32 -1246267274
  store i32 %268, i32* %switchVar
  br label %loopEnd

originalBBpart259:                                ; preds = %loopEntry
  store i32 1584556272, i32* %switchVar
  br label %loopEnd

for.cond13:                                       ; preds = %loopEntry
  %269 = load i32, i32* %j, align 4, !dbg !74
  %270 = load i32, i32* %i8, align 4, !dbg !76
  %cmp14 = icmp slt i32 %269, %270, !dbg !77
  %271 = select i1 %cmp14, i32 629138697, i32 1047021110
  store i32 %271, i32* %switchVar
  br label %loopEnd

for.body16:                                       ; preds = %loopEntry
  %272 = load i32*, i32** %values, align 8, !dbg !78
  %273 = load i32, i32* %i8, align 4, !dbg !81
  %idxprom17 = sext i32 %273 to i64, !dbg !78
  %arrayidx18 = getelementptr inbounds i32, i32* %272, i64 %idxprom17, !dbg !78
  %274 = load i32, i32* %arrayidx18, align 4, !dbg !78
  %275 = load i32*, i32** %values, align 8, !dbg !82
  %276 = load i32, i32* %j, align 4, !dbg !83
  %idxprom19 = sext i32 %276 to i64, !dbg !82
  %arrayidx20 = getelementptr inbounds i32, i32* %275, i64 %idxprom19, !dbg !82
  %277 = load i32, i32* %arrayidx20, align 4, !dbg !82
  %cmp21 = icmp eq i32 %274, %277, !dbg !84
  %278 = select i1 %cmp21, i32 -1210302472, i32 1430381763
  store i32 %278, i32* %switchVar
  br label %loopEnd

if.then23:                                        ; preds = %loopEntry
  %279 = load i32, i32* @x
  %280 = load i32, i32* @y
  %281 = sub i32 %279, -2080029567
  %282 = sub i32 %281, 1
  %283 = add i32 %282, -2080029567
  %284 = sub i32 %279, 1
  %285 = mul i32 %279, %283
  %286 = urem i32 %285, 2
  %287 = icmp eq i32 %286, 0
  %288 = icmp slt i32 %280, 10
  %289 = and i1 %287, %288
  %290 = xor i1 %287, %288
  %291 = or i1 %289, %290
  %292 = or i1 %287, %288
  %293 = select i1 %291, i32 809198554, i32 -1109882185
  store i32 %293, i32* %switchVar
  br label %loopEnd

originalBB61:                                     ; preds = %loopEntry
  store i32 0, i32* %is_unique, align 4, !dbg !85
  %294 = load i32, i32* @x
  %295 = load i32, i32* @y
  %296 = add i32 %294, -402968672
  %297 = sub i32 %296, 1
  %298 = sub i32 %297, -402968672
  %299 = sub i32 %294, 1
  %300 = mul i32 %294, %298
  %301 = urem i32 %300, 2
  %302 = icmp eq i32 %301, 0
  %303 = icmp slt i32 %295, 10
  %304 = and i1 %302, %303
  %305 = xor i1 %302, %303
  %306 = or i1 %304, %305
  %307 = or i1 %302, %303
  %308 = select i1 %306, i32 566623458, i32 -1109882185
  store i32 %308, i32* %switchVar
  br label %loopEnd

originalBBpart263:                                ; preds = %loopEntry
  store i32 1047021110, i32* %switchVar
  br label %loopEnd

if.end24:                                         ; preds = %loopEntry
  store i32 726018613, i32* %switchVar
  br label %loopEnd

for.inc25:                                        ; preds = %loopEntry
  %309 = load i32, i32* %j, align 4, !dbg !87
  %310 = add i32 %309, 2092213702
  %311 = add i32 %310, 1
  %312 = sub i32 %311, 2092213702
  %inc26 = add nsw i32 %309, 1, !dbg !87
  store i32 %312, i32* %j, align 4, !dbg !87
  store i32 1584556272, i32* %switchVar
  br label %loopEnd

for.end27:                                        ; preds = %loopEntry
  %313 = load i32, i32* %is_unique, align 4, !dbg !88
  %tobool28 = icmp ne i32 %313, 0, !dbg !88
  %314 = select i1 %tobool28, i32 -382242960, i32 194612639
  store i32 %314, i32* %switchVar
  br label %loopEnd

if.then29:                                        ; preds = %loopEntry
  %315 = load i32, i32* %unique_count, align 4, !dbg !90
  %316 = sub i32 0, 1
  %317 = sub i32 %315, %316
  %inc30 = add nsw i32 %315, 1, !dbg !90
  store i32 %317, i32* %unique_count, align 4, !dbg !90
  store i32 194612639, i32* %switchVar
  br label %loopEnd

if.end31:                                         ; preds = %loopEntry
  store i32 1677305284, i32* %switchVar
  br label %loopEnd

for.inc32:                                        ; preds = %loopEntry
  %318 = load i32, i32* %i8, align 4, !dbg !92
  %319 = sub i32 0, 1
  %320 = sub i32 %318, %319
  %inc33 = add nsw i32 %318, 1, !dbg !92
  store i32 %320, i32* %i8, align 4, !dbg !92
  store i32 -1469464122, i32* %switchVar
  br label %loopEnd

for.end34:                                        ; preds = %loopEntry
  %321 = load i32, i32* %unique_count, align 4, !dbg !93
  store i32 %321, i32* @result, align 4, !dbg !94
  %322 = load i32*, i32** %values, align 8, !dbg !95
  %323 = bitcast i32* %322 to i8*, !dbg !95
  call void @free(i8* %323), !dbg !96
  %call35 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !97
  store i32 0, i32* %retval, align 4, !dbg !98
  store i32 1698999741, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %324 = load i32, i32* @x
  %325 = load i32, i32* @y
  %326 = sub i32 %324, -1222031297
  %327 = sub i32 %326, 1
  %328 = add i32 %327, -1222031297
  %329 = sub i32 %324, 1
  %330 = mul i32 %324, %328
  %331 = urem i32 %330, 2
  %332 = icmp eq i32 %331, 0
  %333 = icmp slt i32 %325, 10
  %334 = xor i1 %332, true
  %335 = xor i1 %333, true
  %336 = xor i1 false, true
  %337 = and i1 %334, false
  %338 = and i1 %332, %336
  %339 = and i1 %335, false
  %340 = and i1 %333, %336
  %341 = or i1 %337, %338
  %342 = or i1 %339, %340
  %343 = xor i1 %341, %342
  %344 = or i1 %334, %335
  %345 = xor i1 %344, true
  %346 = or i1 false, %336
  %347 = and i1 %345, %346
  %348 = or i1 %343, %347
  %349 = or i1 %332, %333
  %350 = select i1 %348, i32 604219035, i32 -820271175
  store i32 %350, i32* %switchVar
  br label %loopEnd

originalBB65:                                     ; preds = %loopEntry
  %351 = load i32, i32* %retval, align 4, !dbg !99
  store i32 %351, i32* %.reg2mem70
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
  %365 = select i1 %363, i32 10852598, i32 -820271175
  store i32 %365, i32* %switchVar
  br label %loopEnd

originalBBpart267:                                ; preds = %loopEntry
  %.reload71 = load volatile i32, i32* %.reg2mem70
  ret i32 %.reload71, !dbg !99

originalBBalteredBB:                              ; preds = %loopEntry
  %366 = load i32, i32* %i, align 4, !dbg !46
  %367 = load i32, i32* %count, align 4, !dbg !48
  %cmp3alteredBB = icmp slt i32 %366, %367, !dbg !49
  store i32 1405592736, i32* %switchVar
  br label %loopEnd

originalBB36alteredBB:                            ; preds = %loopEntry
  %368 = load i8**, i8*** %argv.addr, align 8, !dbg !50
  %369 = load i32, i32* %i, align 4, !dbg !52
  %_ = shl i32 %369, 1
  %370 = sub i32 0, %369
  %371 = add i32 0, %370
  %_37 = sub i32 0, %369
  %372 = sub i32 %371, 352745896
  %373 = add i32 %372, 1
  %374 = add i32 %373, 352745896
  %gen = add i32 %371, 1
  %375 = add i32 0, -55957071
  %376 = sub i32 %375, %369
  %377 = sub i32 %376, -55957071
  %_38 = sub i32 0, %369
  %378 = sub i32 %377, 1296835215
  %379 = add i32 %378, 1
  %380 = add i32 %379, 1296835215
  %gen39 = add i32 %377, 1
  %381 = sub i32 %369, -1685744250
  %382 = sub i32 %381, 1
  %383 = add i32 %382, -1685744250
  %_40 = sub i32 %369, 1
  %gen41 = mul i32 %383, 1
  %384 = add i32 0, -393835146
  %385 = sub i32 %384, %369
  %386 = sub i32 %385, -393835146
  %_42 = sub i32 0, %369
  %387 = sub i32 0, 1
  %388 = sub i32 %386, %387
  %gen43 = add i32 %386, 1
  %389 = sub i32 %369, 187031795
  %390 = sub i32 %389, 1
  %391 = add i32 %390, 187031795
  %_44 = sub i32 %369, 1
  %gen45 = mul i32 %391, 1
  %392 = sub i32 0, %369
  %393 = sub i32 0, 1
  %394 = add i32 %392, %393
  %395 = sub i32 0, %394
  %addalteredBB = add nsw i32 %369, 1, !dbg !53
  %idxpromalteredBB = sext i32 %395 to i64, !dbg !50
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %368, i64 %idxpromalteredBB, !dbg !50
  %396 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !50
  %call5alteredBB = call i32 @atoi(i8* %396), !dbg !54
  %397 = load i32*, i32** %values, align 8, !dbg !55
  %398 = load i32, i32* %i, align 4, !dbg !56
  %idxprom6alteredBB = sext i32 %398 to i64, !dbg !55
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %397, i64 %idxprom6alteredBB, !dbg !55
  store i32 %call5alteredBB, i32* %arrayidx7alteredBB, align 4, !dbg !57
  store i32 -1577480034, i32* %switchVar
  br label %loopEnd

originalBB49alteredBB:                            ; preds = %loopEntry
  store i32 0, i32* %unique_count, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata !4, metadata !100, metadata !DIExpression()), !dbg !63
  store i32 0, i32* %i8, align 4, !dbg !63
  store i32 -1527680963, i32* %switchVar
  br label %loopEnd

originalBB53alteredBB:                            ; preds = %loopEntry
  %399 = load i32, i32* %i8, align 4, !dbg !64
  %400 = load i32, i32* %count, align 4, !dbg !66
  %cmp10alteredBB = icmp slt i32 %399, %400, !dbg !67
  store i32 1843634040, i32* %switchVar
  br label %loopEnd

originalBB57alteredBB:                            ; preds = %loopEntry
  store i32 1, i32* %is_unique, align 4, !dbg !70
  call void @llvm.dbg.declare(metadata !4, metadata !107, metadata !DIExpression()), !dbg !73
  store i32 0, i32* %j, align 4, !dbg !73
  store i32 -1796764499, i32* %switchVar
  br label %loopEnd

originalBB61alteredBB:                            ; preds = %loopEntry
  store i32 0, i32* %is_unique, align 4, !dbg !85
  store i32 809198554, i32* %switchVar
  br label %loopEnd

originalBB65alteredBB:                            ; preds = %loopEntry
  %401 = load i32, i32* %retval, align 4, !dbg !99
  store i32 604219035, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB65alteredBB, %originalBB61alteredBB, %originalBB57alteredBB, %originalBB53alteredBB, %originalBB49alteredBB, %originalBB36alteredBB, %originalBBalteredBB, %originalBB65, %return, %for.end34, %for.inc32, %if.end31, %if.then29, %for.end27, %for.inc25, %if.end24, %originalBBpart263, %originalBB61, %if.then23, %for.body16, %for.cond13, %originalBBpart259, %originalBB57, %for.body12, %originalBBpart255, %originalBB53, %for.cond9, %originalBBpart251, %originalBB49, %for.end, %for.inc, %originalBBpart247, %originalBB36, %for.body, %originalBBpart2, %originalBB, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/unique.c", directory: "/CC-Artifact")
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
!59 = !DILocalVariable(name: "unique_count", scope: !14, file: !9, line: 40, type: !7)
!60 = !DILocation(line: 40, column: 9, scope: !14)
!61 = !DILocalVariable(name: "i", scope: !62, file: !9, line: 43, type: !7)
!62 = distinct !DILexicalBlock(scope: !14, file: !9, line: 43, column: 5)
!63 = !DILocation(line: 43, column: 14, scope: !62)
!64 = !DILocation(line: 43, column: 21, scope: !65)
!65 = distinct !DILexicalBlock(scope: !62, file: !9, line: 43, column: 5)
!66 = !DILocation(line: 43, column: 25, scope: !65)
!67 = !DILocation(line: 43, column: 23, scope: !65)
!68 = !DILocalVariable(name: "is_unique", scope: !69, file: !9, line: 44, type: !7)
!69 = distinct !DILexicalBlock(scope: !65, file: !9, line: 43, column: 37)
!70 = !DILocation(line: 44, column: 13, scope: !69)
!71 = !DILocalVariable(name: "j", scope: !72, file: !9, line: 45, type: !7)
!72 = distinct !DILexicalBlock(scope: !69, file: !9, line: 45, column: 9)
!73 = !DILocation(line: 45, column: 18, scope: !72)
!74 = !DILocation(line: 45, column: 25, scope: !75)
!75 = distinct !DILexicalBlock(scope: !72, file: !9, line: 45, column: 9)
!76 = !DILocation(line: 45, column: 29, scope: !75)
!77 = !DILocation(line: 45, column: 27, scope: !75)
!78 = !DILocation(line: 46, column: 17, scope: !79)
!79 = distinct !DILexicalBlock(scope: !80, file: !9, line: 46, column: 17)
!80 = distinct !DILexicalBlock(scope: !75, file: !9, line: 45, column: 37)
!81 = !DILocation(line: 46, column: 24, scope: !79)
!82 = !DILocation(line: 46, column: 30, scope: !79)
!83 = !DILocation(line: 46, column: 37, scope: !79)
!84 = !DILocation(line: 46, column: 27, scope: !79)
!85 = !DILocation(line: 47, column: 27, scope: !86)
!86 = distinct !DILexicalBlock(scope: !79, file: !9, line: 46, column: 41)
!87 = !DILocation(line: 45, column: 32, scope: !75)
!88 = !DILocation(line: 51, column: 13, scope: !89)
!89 = distinct !DILexicalBlock(scope: !69, file: !9, line: 51, column: 13)
!90 = !DILocation(line: 52, column: 25, scope: !91)
!91 = distinct !DILexicalBlock(scope: !89, file: !9, line: 51, column: 24)
!92 = !DILocation(line: 43, column: 32, scope: !65)
!93 = !DILocation(line: 56, column: 14, scope: !14)
!94 = !DILocation(line: 56, column: 12, scope: !14)
!95 = !DILocation(line: 58, column: 10, scope: !14)
!96 = !DILocation(line: 58, column: 5, scope: !14)
!97 = !DILocation(line: 60, column: 5, scope: !14)
!98 = !DILocation(line: 62, column: 5, scope: !14)
!99 = !DILocation(line: 63, column: 1, scope: !14)
!100 = !DILocalVariable(name: "i", scope: !101, file: !9, line: 43, type: !7)
!101 = distinct !DILexicalBlock(scope: !102, file: !9, line: 43, column: 5)
!102 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !103, retainedNodes: !4)
!103 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !104, splitDebugInlining: false, nameTableKind: None)
!104 = !{!105}
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(name: "result", scope: !103, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!107 = !DILocalVariable(name: "j", scope: !108, file: !9, line: 45, type: !7)
!108 = distinct !DILexicalBlock(scope: !109, file: !9, line: 45, column: 9)
!109 = distinct !DILexicalBlock(scope: !110, file: !9, line: 43, column: 37)
!110 = distinct !DILexicalBlock(scope: !111, file: !9, line: 43, column: 5)
!111 = distinct !DILexicalBlock(scope: !112, file: !9, line: 43, column: 5)
!112 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !113, retainedNodes: !4)
!113 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !114, splitDebugInlining: false, nameTableKind: None)
!114 = !{!115}
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(name: "result", scope: !113, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)

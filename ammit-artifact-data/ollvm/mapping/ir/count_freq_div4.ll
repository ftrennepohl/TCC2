; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_freq_div4.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_freq_div4.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32 }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !18 {
entry:
  %cmp13.reg2mem = alloca i1
  %cmp7.reg2mem = alloca i1
  %cmp3.reg2mem = alloca i1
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
  %count_div4 = alloca i32, align 4
  %i33 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !24, metadata !DIExpression()), !dbg !25
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !26, metadata !DIExpression()), !dbg !27
  %0 = load i32, i32* %argc.addr, align 4, !dbg !28
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -103615733, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar110 = load i32, i32* %switchVar
  switch i32 %switchVar110, label %switchDefault [
    i32 -103615733, label %first
    i32 -742992179, label %if.then
    i32 -413674915, label %originalBB
    i32 110195823, label %originalBBpart2
    i32 748846777, label %if.end
    i32 1304625506, label %if.then1
    i32 -518204315, label %if.end2
    i32 1578510101, label %for.cond
    i32 1091718424, label %originalBB50
    i32 -1249304803, label %originalBBpart252
    i32 1771259767, label %for.body
    i32 -447420008, label %for.cond6
    i32 1741227130, label %originalBB54
    i32 1021913385, label %originalBBpart256
    i32 888545970, label %for.body9
    i32 -1113958205, label %originalBB58
    i32 1895038979, label %originalBBpart260
    i32 369424288, label %if.then15
    i32 -1305708273, label %if.end18
    i32 -443582349, label %for.inc
    i32 172384269, label %originalBB62
    i32 1187243024, label %originalBBpart265
    i32 115959638, label %for.end
    i32 1736532918, label %if.then21
    i32 1346084011, label %originalBB67
    i32 -1051870465, label %originalBBpart281
    i32 279843462, label %if.end29
    i32 402137953, label %for.inc30
    i32 -1524733835, label %originalBB83
    i32 377523428, label %originalBBpart2101
    i32 -1115763600, label %for.end32
    i32 -1442609098, label %for.cond34
    i32 -511186005, label %for.body37
    i32 -1842763265, label %if.then43
    i32 491678874, label %originalBB103
    i32 -1575165557, label %originalBBpart2108
    i32 -1273516992, label %if.end45
    i32 -1503733169, label %for.inc46
    i32 -598687260, label %for.end48
    i32 -274160864, label %return
    i32 -448830648, label %originalBBalteredBB
    i32 904895215, label %originalBB50alteredBB
    i32 -1202897966, label %originalBB54alteredBB
    i32 -44179219, label %originalBB58alteredBB
    i32 -1394300042, label %originalBB62alteredBB
    i32 1685199146, label %originalBB67alteredBB
    i32 939126811, label %originalBB83alteredBB
    i32 765806155, label %originalBB103alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !30
  %1 = select i1 %cmp, i32 -742992179, i32 748846777
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = add i32 %2, -1890965400
  %5 = sub i32 %4, 1
  %6 = sub i32 %5, -1890965400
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
  %28 = select i1 %26, i32 -413674915, i32 -448830648
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !31
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 0, 1
  %32 = add i32 %29, %31
  %33 = sub i32 %29, 1
  %34 = mul i32 %29, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %30, 10
  %38 = xor i1 %36, true
  %39 = xor i1 %37, true
  %40 = xor i1 false, true
  %41 = and i1 %38, false
  %42 = and i1 %36, %40
  %43 = and i1 %39, false
  %44 = and i1 %37, %40
  %45 = or i1 %41, %42
  %46 = or i1 %43, %44
  %47 = xor i1 %45, %46
  %48 = or i1 %38, %39
  %49 = xor i1 %48, true
  %50 = or i1 false, %40
  %51 = and i1 %49, %50
  %52 = or i1 %47, %51
  %53 = or i1 %36, %37
  %54 = select i1 %52, i32 110195823, i32 -448830648
  store i32 %54, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -274160864, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata %struct.Pair** %hist, metadata !33, metadata !DIExpression()), !dbg !34
  %55 = load i32, i32* %argc.addr, align 4, !dbg !35
  %56 = sub i32 %55, 1479929881
  %57 = sub i32 %56, 1
  %58 = add i32 %57, 1479929881
  %sub = sub nsw i32 %55, 1, !dbg !36
  %conv = sext i32 %58 to i64, !dbg !37
  %mul = mul i64 %conv, 8, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %59 = bitcast i8* %call to %struct.Pair*, !dbg !40
  store %struct.Pair* %59, %struct.Pair** %hist, align 8, !dbg !34
  %60 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !41
  %tobool = icmp ne %struct.Pair* %60, null, !dbg !41
  %61 = select i1 %tobool, i32 -518204315, i32 1304625506
  store i32 %61, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !43
  store i32 -274160864, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %hist_size, metadata !45, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %hist_size, align 4, !dbg !46
  call void @llvm.dbg.declare(metadata i32* %i, metadata !47, metadata !DIExpression()), !dbg !49
  store i32 1, i32* %i, align 4, !dbg !49
  store i32 1578510101, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %62 = load i32, i32* @x
  %63 = load i32, i32* @y
  %64 = sub i32 0, 1
  %65 = add i32 %62, %64
  %66 = sub i32 %62, 1
  %67 = mul i32 %62, %65
  %68 = urem i32 %67, 2
  %69 = icmp eq i32 %68, 0
  %70 = icmp slt i32 %63, 10
  %71 = xor i1 %69, true
  %72 = xor i1 %70, true
  %73 = xor i1 true, true
  %74 = and i1 %71, true
  %75 = and i1 %69, %73
  %76 = and i1 %72, true
  %77 = and i1 %70, %73
  %78 = or i1 %74, %75
  %79 = or i1 %76, %77
  %80 = xor i1 %78, %79
  %81 = or i1 %71, %72
  %82 = xor i1 %81, true
  %83 = or i1 true, %73
  %84 = and i1 %82, %83
  %85 = or i1 %80, %84
  %86 = or i1 %69, %70
  %87 = select i1 %85, i32 1091718424, i32 904895215
  store i32 %87, i32* %switchVar
  br label %loopEnd

originalBB50:                                     ; preds = %loopEntry
  %88 = load i32, i32* %i, align 4, !dbg !50
  %89 = load i32, i32* %argc.addr, align 4, !dbg !52
  %cmp3 = icmp slt i32 %88, %89, !dbg !53
  store i1 %cmp3, i1* %cmp3.reg2mem
  %90 = load i32, i32* @x
  %91 = load i32, i32* @y
  %92 = add i32 %90, 1051227751
  %93 = sub i32 %92, 1
  %94 = sub i32 %93, 1051227751
  %95 = sub i32 %90, 1
  %96 = mul i32 %90, %94
  %97 = urem i32 %96, 2
  %98 = icmp eq i32 %97, 0
  %99 = icmp slt i32 %91, 10
  %100 = xor i1 %98, true
  %101 = xor i1 %99, true
  %102 = xor i1 false, true
  %103 = and i1 %100, false
  %104 = and i1 %98, %102
  %105 = and i1 %101, false
  %106 = and i1 %99, %102
  %107 = or i1 %103, %104
  %108 = or i1 %105, %106
  %109 = xor i1 %107, %108
  %110 = or i1 %100, %101
  %111 = xor i1 %110, true
  %112 = or i1 false, %102
  %113 = and i1 %111, %112
  %114 = or i1 %109, %113
  %115 = or i1 %98, %99
  %116 = select i1 %114, i32 -1249304803, i32 904895215
  store i32 %116, i32* %switchVar
  br label %loopEnd

originalBBpart252:                                ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %117 = select i1 %cmp3.reload, i32 1771259767, i32 -1115763600
  store i32 %117, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !54, metadata !DIExpression()), !dbg !56
  %118 = load i8**, i8*** %argv.addr, align 8, !dbg !57
  %119 = load i32, i32* %i, align 4, !dbg !58
  %idxprom = sext i32 %119 to i64, !dbg !57
  %arrayidx = getelementptr inbounds i8*, i8** %118, i64 %idxprom, !dbg !57
  %120 = load i8*, i8** %arrayidx, align 8, !dbg !57
  %call5 = call i32 @atoi(i8* %120), !dbg !59
  store i32 %call5, i32* %value, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata i32* %found, metadata !60, metadata !DIExpression()), !dbg !61
  store i32 0, i32* %found, align 4, !dbg !61
  call void @llvm.dbg.declare(metadata i32* %j, metadata !62, metadata !DIExpression()), !dbg !64
  store i32 0, i32* %j, align 4, !dbg !64
  store i32 -447420008, i32* %switchVar
  br label %loopEnd

for.cond6:                                        ; preds = %loopEntry
  %121 = load i32, i32* @x
  %122 = load i32, i32* @y
  %123 = sub i32 %121, 520397543
  %124 = sub i32 %123, 1
  %125 = add i32 %124, 520397543
  %126 = sub i32 %121, 1
  %127 = mul i32 %121, %125
  %128 = urem i32 %127, 2
  %129 = icmp eq i32 %128, 0
  %130 = icmp slt i32 %122, 10
  %131 = and i1 %129, %130
  %132 = xor i1 %129, %130
  %133 = or i1 %131, %132
  %134 = or i1 %129, %130
  %135 = select i1 %133, i32 1741227130, i32 -1202897966
  store i32 %135, i32* %switchVar
  br label %loopEnd

originalBB54:                                     ; preds = %loopEntry
  %136 = load i32, i32* %j, align 4, !dbg !65
  %137 = load i32, i32* %hist_size, align 4, !dbg !67
  %cmp7 = icmp slt i32 %136, %137, !dbg !68
  store i1 %cmp7, i1* %cmp7.reg2mem
  %138 = load i32, i32* @x
  %139 = load i32, i32* @y
  %140 = sub i32 %138, 152883326
  %141 = sub i32 %140, 1
  %142 = add i32 %141, 152883326
  %143 = sub i32 %138, 1
  %144 = mul i32 %138, %142
  %145 = urem i32 %144, 2
  %146 = icmp eq i32 %145, 0
  %147 = icmp slt i32 %139, 10
  %148 = xor i1 %146, true
  %149 = xor i1 %147, true
  %150 = xor i1 false, true
  %151 = and i1 %148, false
  %152 = and i1 %146, %150
  %153 = and i1 %149, false
  %154 = and i1 %147, %150
  %155 = or i1 %151, %152
  %156 = or i1 %153, %154
  %157 = xor i1 %155, %156
  %158 = or i1 %148, %149
  %159 = xor i1 %158, true
  %160 = or i1 false, %150
  %161 = and i1 %159, %160
  %162 = or i1 %157, %161
  %163 = or i1 %146, %147
  %164 = select i1 %162, i32 1021913385, i32 -1202897966
  store i32 %164, i32* %switchVar
  br label %loopEnd

originalBBpart256:                                ; preds = %loopEntry
  %cmp7.reload = load volatile i1, i1* %cmp7.reg2mem
  %165 = select i1 %cmp7.reload, i32 888545970, i32 115959638
  store i32 %165, i32* %switchVar
  br label %loopEnd

for.body9:                                        ; preds = %loopEntry
  %166 = load i32, i32* @x
  %167 = load i32, i32* @y
  %168 = add i32 %166, 1059020481
  %169 = sub i32 %168, 1
  %170 = sub i32 %169, 1059020481
  %171 = sub i32 %166, 1
  %172 = mul i32 %166, %170
  %173 = urem i32 %172, 2
  %174 = icmp eq i32 %173, 0
  %175 = icmp slt i32 %167, 10
  %176 = xor i1 %174, true
  %177 = xor i1 %175, true
  %178 = xor i1 false, true
  %179 = and i1 %176, false
  %180 = and i1 %174, %178
  %181 = and i1 %177, false
  %182 = and i1 %175, %178
  %183 = or i1 %179, %180
  %184 = or i1 %181, %182
  %185 = xor i1 %183, %184
  %186 = or i1 %176, %177
  %187 = xor i1 %186, true
  %188 = or i1 false, %178
  %189 = and i1 %187, %188
  %190 = or i1 %185, %189
  %191 = or i1 %174, %175
  %192 = select i1 %190, i32 -1113958205, i32 -44179219
  store i32 %192, i32* %switchVar
  br label %loopEnd

originalBB58:                                     ; preds = %loopEntry
  %193 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !69
  %194 = load i32, i32* %j, align 4, !dbg !72
  %idxprom10 = sext i32 %194 to i64, !dbg !69
  %arrayidx11 = getelementptr inbounds %struct.Pair, %struct.Pair* %193, i64 %idxprom10, !dbg !69
  %value12 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11, i32 0, i32 0, !dbg !73
  %195 = load i32, i32* %value12, align 4, !dbg !73
  %196 = load i32, i32* %value, align 4, !dbg !74
  %cmp13 = icmp eq i32 %195, %196, !dbg !75
  store i1 %cmp13, i1* %cmp13.reg2mem
  %197 = load i32, i32* @x
  %198 = load i32, i32* @y
  %199 = sub i32 0, 1
  %200 = add i32 %197, %199
  %201 = sub i32 %197, 1
  %202 = mul i32 %197, %200
  %203 = urem i32 %202, 2
  %204 = icmp eq i32 %203, 0
  %205 = icmp slt i32 %198, 10
  %206 = xor i1 %204, true
  %207 = xor i1 %205, true
  %208 = xor i1 false, true
  %209 = and i1 %206, false
  %210 = and i1 %204, %208
  %211 = and i1 %207, false
  %212 = and i1 %205, %208
  %213 = or i1 %209, %210
  %214 = or i1 %211, %212
  %215 = xor i1 %213, %214
  %216 = or i1 %206, %207
  %217 = xor i1 %216, true
  %218 = or i1 false, %208
  %219 = and i1 %217, %218
  %220 = or i1 %215, %219
  %221 = or i1 %204, %205
  %222 = select i1 %220, i32 1895038979, i32 -44179219
  store i32 %222, i32* %switchVar
  br label %loopEnd

originalBBpart260:                                ; preds = %loopEntry
  %cmp13.reload = load volatile i1, i1* %cmp13.reg2mem
  %223 = select i1 %cmp13.reload, i32 369424288, i32 -1305708273
  store i32 %223, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %224 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !76
  %225 = load i32, i32* %j, align 4, !dbg !78
  %idxprom16 = sext i32 %225 to i64, !dbg !76
  %arrayidx17 = getelementptr inbounds %struct.Pair, %struct.Pair* %224, i64 %idxprom16, !dbg !76
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17, i32 0, i32 1, !dbg !79
  %226 = load i32, i32* %count, align 4, !dbg !80
  %227 = sub i32 0, %226
  %228 = sub i32 0, 1
  %229 = add i32 %227, %228
  %230 = sub i32 0, %229
  %inc = add nsw i32 %226, 1, !dbg !80
  store i32 %230, i32* %count, align 4, !dbg !80
  store i32 1, i32* %found, align 4, !dbg !81
  store i32 115959638, i32* %switchVar
  br label %loopEnd

if.end18:                                         ; preds = %loopEntry
  store i32 -443582349, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %231 = load i32, i32* @x
  %232 = load i32, i32* @y
  %233 = sub i32 0, 1
  %234 = add i32 %231, %233
  %235 = sub i32 %231, 1
  %236 = mul i32 %231, %234
  %237 = urem i32 %236, 2
  %238 = icmp eq i32 %237, 0
  %239 = icmp slt i32 %232, 10
  %240 = and i1 %238, %239
  %241 = xor i1 %238, %239
  %242 = or i1 %240, %241
  %243 = or i1 %238, %239
  %244 = select i1 %242, i32 172384269, i32 -1394300042
  store i32 %244, i32* %switchVar
  br label %loopEnd

originalBB62:                                     ; preds = %loopEntry
  %245 = load i32, i32* %j, align 4, !dbg !82
  %246 = sub i32 0, 1
  %247 = sub i32 %245, %246
  %inc19 = add nsw i32 %245, 1, !dbg !82
  store i32 %247, i32* %j, align 4, !dbg !82
  %248 = load i32, i32* @x
  %249 = load i32, i32* @y
  %250 = sub i32 0, 1
  %251 = add i32 %248, %250
  %252 = sub i32 %248, 1
  %253 = mul i32 %248, %251
  %254 = urem i32 %253, 2
  %255 = icmp eq i32 %254, 0
  %256 = icmp slt i32 %249, 10
  %257 = and i1 %255, %256
  %258 = xor i1 %255, %256
  %259 = or i1 %257, %258
  %260 = or i1 %255, %256
  %261 = select i1 %259, i32 1187243024, i32 -1394300042
  store i32 %261, i32* %switchVar
  br label %loopEnd

originalBBpart265:                                ; preds = %loopEntry
  store i32 -447420008, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %262 = load i32, i32* %found, align 4, !dbg !83
  %tobool20 = icmp ne i32 %262, 0, !dbg !83
  %263 = select i1 %tobool20, i32 279843462, i32 1736532918
  store i32 %263, i32* %switchVar
  br label %loopEnd

if.then21:                                        ; preds = %loopEntry
  %264 = load i32, i32* @x
  %265 = load i32, i32* @y
  %266 = sub i32 %264, -1160420325
  %267 = sub i32 %266, 1
  %268 = add i32 %267, -1160420325
  %269 = sub i32 %264, 1
  %270 = mul i32 %264, %268
  %271 = urem i32 %270, 2
  %272 = icmp eq i32 %271, 0
  %273 = icmp slt i32 %265, 10
  %274 = xor i1 %272, true
  %275 = xor i1 %273, true
  %276 = xor i1 false, true
  %277 = and i1 %274, false
  %278 = and i1 %272, %276
  %279 = and i1 %275, false
  %280 = and i1 %273, %276
  %281 = or i1 %277, %278
  %282 = or i1 %279, %280
  %283 = xor i1 %281, %282
  %284 = or i1 %274, %275
  %285 = xor i1 %284, true
  %286 = or i1 false, %276
  %287 = and i1 %285, %286
  %288 = or i1 %283, %287
  %289 = or i1 %272, %273
  %290 = select i1 %288, i32 1346084011, i32 1685199146
  store i32 %290, i32* %switchVar
  br label %loopEnd

originalBB67:                                     ; preds = %loopEntry
  %291 = load i32, i32* %value, align 4, !dbg !85
  %292 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !87
  %293 = load i32, i32* %hist_size, align 4, !dbg !88
  %idxprom22 = sext i32 %293 to i64, !dbg !87
  %arrayidx23 = getelementptr inbounds %struct.Pair, %struct.Pair* %292, i64 %idxprom22, !dbg !87
  %value24 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23, i32 0, i32 0, !dbg !89
  store i32 %291, i32* %value24, align 4, !dbg !90
  %294 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !91
  %295 = load i32, i32* %hist_size, align 4, !dbg !92
  %idxprom25 = sext i32 %295 to i64, !dbg !91
  %arrayidx26 = getelementptr inbounds %struct.Pair, %struct.Pair* %294, i64 %idxprom25, !dbg !91
  %count27 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26, i32 0, i32 1, !dbg !93
  store i32 1, i32* %count27, align 4, !dbg !94
  %296 = load i32, i32* %hist_size, align 4, !dbg !95
  %297 = sub i32 %296, -2007318048
  %298 = add i32 %297, 1
  %299 = add i32 %298, -2007318048
  %inc28 = add nsw i32 %296, 1, !dbg !95
  store i32 %299, i32* %hist_size, align 4, !dbg !95
  %300 = load i32, i32* @x
  %301 = load i32, i32* @y
  %302 = add i32 %300, -1357171193
  %303 = sub i32 %302, 1
  %304 = sub i32 %303, -1357171193
  %305 = sub i32 %300, 1
  %306 = mul i32 %300, %304
  %307 = urem i32 %306, 2
  %308 = icmp eq i32 %307, 0
  %309 = icmp slt i32 %301, 10
  %310 = xor i1 %308, true
  %311 = xor i1 %309, true
  %312 = xor i1 true, true
  %313 = and i1 %310, true
  %314 = and i1 %308, %312
  %315 = and i1 %311, true
  %316 = and i1 %309, %312
  %317 = or i1 %313, %314
  %318 = or i1 %315, %316
  %319 = xor i1 %317, %318
  %320 = or i1 %310, %311
  %321 = xor i1 %320, true
  %322 = or i1 true, %312
  %323 = and i1 %321, %322
  %324 = or i1 %319, %323
  %325 = or i1 %308, %309
  %326 = select i1 %324, i32 -1051870465, i32 1685199146
  store i32 %326, i32* %switchVar
  br label %loopEnd

originalBBpart281:                                ; preds = %loopEntry
  store i32 279843462, i32* %switchVar
  br label %loopEnd

if.end29:                                         ; preds = %loopEntry
  store i32 402137953, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %327 = load i32, i32* @x
  %328 = load i32, i32* @y
  %329 = sub i32 %327, -316051549
  %330 = sub i32 %329, 1
  %331 = add i32 %330, -316051549
  %332 = sub i32 %327, 1
  %333 = mul i32 %327, %331
  %334 = urem i32 %333, 2
  %335 = icmp eq i32 %334, 0
  %336 = icmp slt i32 %328, 10
  %337 = xor i1 %335, true
  %338 = xor i1 %336, true
  %339 = xor i1 true, true
  %340 = and i1 %337, true
  %341 = and i1 %335, %339
  %342 = and i1 %338, true
  %343 = and i1 %336, %339
  %344 = or i1 %340, %341
  %345 = or i1 %342, %343
  %346 = xor i1 %344, %345
  %347 = or i1 %337, %338
  %348 = xor i1 %347, true
  %349 = or i1 true, %339
  %350 = and i1 %348, %349
  %351 = or i1 %346, %350
  %352 = or i1 %335, %336
  %353 = select i1 %351, i32 -1524733835, i32 939126811
  store i32 %353, i32* %switchVar
  br label %loopEnd

originalBB83:                                     ; preds = %loopEntry
  %354 = load i32, i32* %i, align 4, !dbg !96
  %355 = sub i32 0, 1
  %356 = sub i32 %354, %355
  %inc31 = add nsw i32 %354, 1, !dbg !96
  store i32 %356, i32* %i, align 4, !dbg !96
  %357 = load i32, i32* @x
  %358 = load i32, i32* @y
  %359 = sub i32 0, 1
  %360 = add i32 %357, %359
  %361 = sub i32 %357, 1
  %362 = mul i32 %357, %360
  %363 = urem i32 %362, 2
  %364 = icmp eq i32 %363, 0
  %365 = icmp slt i32 %358, 10
  %366 = xor i1 %364, true
  %367 = xor i1 %365, true
  %368 = xor i1 true, true
  %369 = and i1 %366, true
  %370 = and i1 %364, %368
  %371 = and i1 %367, true
  %372 = and i1 %365, %368
  %373 = or i1 %369, %370
  %374 = or i1 %371, %372
  %375 = xor i1 %373, %374
  %376 = or i1 %366, %367
  %377 = xor i1 %376, true
  %378 = or i1 true, %368
  %379 = and i1 %377, %378
  %380 = or i1 %375, %379
  %381 = or i1 %364, %365
  %382 = select i1 %380, i32 377523428, i32 939126811
  store i32 %382, i32* %switchVar
  br label %loopEnd

originalBBpart2101:                               ; preds = %loopEntry
  store i32 1578510101, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count_div4, metadata !97, metadata !DIExpression()), !dbg !98
  store i32 0, i32* %count_div4, align 4, !dbg !98
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !99, metadata !DIExpression()), !dbg !101
  store i32 0, i32* %i33, align 4, !dbg !101
  store i32 -1442609098, i32* %switchVar
  br label %loopEnd

for.cond34:                                       ; preds = %loopEntry
  %383 = load i32, i32* %i33, align 4, !dbg !102
  %384 = load i32, i32* %hist_size, align 4, !dbg !104
  %cmp35 = icmp slt i32 %383, %384, !dbg !105
  %385 = select i1 %cmp35, i32 -511186005, i32 -598687260
  store i32 %385, i32* %switchVar
  br label %loopEnd

for.body37:                                       ; preds = %loopEntry
  %386 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !106
  %387 = load i32, i32* %i33, align 4, !dbg !109
  %idxprom38 = sext i32 %387 to i64, !dbg !106
  %arrayidx39 = getelementptr inbounds %struct.Pair, %struct.Pair* %386, i64 %idxprom38, !dbg !106
  %count40 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx39, i32 0, i32 1, !dbg !110
  %388 = load i32, i32* %count40, align 4, !dbg !110
  %rem = srem i32 %388, 4, !dbg !111
  %cmp41 = icmp eq i32 %rem, 0, !dbg !112
  %389 = select i1 %cmp41, i32 -1842763265, i32 -1273516992
  store i32 %389, i32* %switchVar
  br label %loopEnd

if.then43:                                        ; preds = %loopEntry
  %390 = load i32, i32* @x
  %391 = load i32, i32* @y
  %392 = sub i32 0, 1
  %393 = add i32 %390, %392
  %394 = sub i32 %390, 1
  %395 = mul i32 %390, %393
  %396 = urem i32 %395, 2
  %397 = icmp eq i32 %396, 0
  %398 = icmp slt i32 %391, 10
  %399 = xor i1 %397, true
  %400 = xor i1 %398, true
  %401 = xor i1 false, true
  %402 = and i1 %399, false
  %403 = and i1 %397, %401
  %404 = and i1 %400, false
  %405 = and i1 %398, %401
  %406 = or i1 %402, %403
  %407 = or i1 %404, %405
  %408 = xor i1 %406, %407
  %409 = or i1 %399, %400
  %410 = xor i1 %409, true
  %411 = or i1 false, %401
  %412 = and i1 %410, %411
  %413 = or i1 %408, %412
  %414 = or i1 %397, %398
  %415 = select i1 %413, i32 491678874, i32 765806155
  store i32 %415, i32* %switchVar
  br label %loopEnd

originalBB103:                                    ; preds = %loopEntry
  %416 = load i32, i32* %count_div4, align 4, !dbg !113
  %417 = sub i32 0, %416
  %418 = sub i32 0, 1
  %419 = add i32 %417, %418
  %420 = sub i32 0, %419
  %inc44 = add nsw i32 %416, 1, !dbg !113
  store i32 %420, i32* %count_div4, align 4, !dbg !113
  %421 = load i32, i32* @x
  %422 = load i32, i32* @y
  %423 = sub i32 %421, -506552712
  %424 = sub i32 %423, 1
  %425 = add i32 %424, -506552712
  %426 = sub i32 %421, 1
  %427 = mul i32 %421, %425
  %428 = urem i32 %427, 2
  %429 = icmp eq i32 %428, 0
  %430 = icmp slt i32 %422, 10
  %431 = and i1 %429, %430
  %432 = xor i1 %429, %430
  %433 = or i1 %431, %432
  %434 = or i1 %429, %430
  %435 = select i1 %433, i32 -1575165557, i32 765806155
  store i32 %435, i32* %switchVar
  br label %loopEnd

originalBBpart2108:                               ; preds = %loopEntry
  store i32 -1273516992, i32* %switchVar
  br label %loopEnd

if.end45:                                         ; preds = %loopEntry
  store i32 -1503733169, i32* %switchVar
  br label %loopEnd

for.inc46:                                        ; preds = %loopEntry
  %436 = load i32, i32* %i33, align 4, !dbg !115
  %437 = sub i32 0, 1
  %438 = sub i32 %436, %437
  %inc47 = add nsw i32 %436, 1, !dbg !115
  store i32 %438, i32* %i33, align 4, !dbg !115
  store i32 -1442609098, i32* %switchVar
  br label %loopEnd

for.end48:                                        ; preds = %loopEntry
  %439 = load i32, i32* %count_div4, align 4, !dbg !116
  store i32 %439, i32* @result, align 4, !dbg !117
  %440 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !118
  %441 = bitcast %struct.Pair* %440 to i8*, !dbg !118
  call void @free(i8* %441), !dbg !119
  %call49 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !120
  store i32 0, i32* %retval, align 4, !dbg !121
  store i32 -274160864, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %442 = load i32, i32* %retval, align 4, !dbg !122
  ret i32 %442, !dbg !122

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !31
  store i32 -413674915, i32* %switchVar
  br label %loopEnd

originalBB50alteredBB:                            ; preds = %loopEntry
  %443 = load i32, i32* %i, align 4, !dbg !50
  %444 = load i32, i32* %argc.addr, align 4, !dbg !52
  %cmp3alteredBB = icmp slt i32 %443, %444, !dbg !53
  store i32 1091718424, i32* %switchVar
  br label %loopEnd

originalBB54alteredBB:                            ; preds = %loopEntry
  %445 = load i32, i32* %j, align 4, !dbg !65
  %446 = load i32, i32* %hist_size, align 4, !dbg !67
  %cmp7alteredBB = icmp slt i32 %445, %446, !dbg !68
  store i32 1741227130, i32* %switchVar
  br label %loopEnd

originalBB58alteredBB:                            ; preds = %loopEntry
  %447 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !69
  %448 = load i32, i32* %j, align 4, !dbg !72
  %idxprom10alteredBB = sext i32 %448 to i64, !dbg !69
  %arrayidx11alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %447, i64 %idxprom10alteredBB, !dbg !69
  %value12alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11alteredBB, i32 0, i32 0, !dbg !73
  %449 = load i32, i32* %value12alteredBB, align 4, !dbg !73
  %450 = load i32, i32* %value, align 4, !dbg !74
  %cmp13alteredBB = icmp eq i32 %449, %450, !dbg !75
  store i32 -1113958205, i32* %switchVar
  br label %loopEnd

originalBB62alteredBB:                            ; preds = %loopEntry
  %451 = load i32, i32* %j, align 4, !dbg !82
  %452 = sub i32 0, %451
  %453 = add i32 0, %452
  %_ = sub i32 0, %451
  %454 = add i32 %453, 33870065
  %455 = add i32 %454, 1
  %456 = sub i32 %455, 33870065
  %gen = add i32 %453, 1
  %_63 = shl i32 %451, 1
  %457 = add i32 %451, -1301782704
  %458 = add i32 %457, 1
  %459 = sub i32 %458, -1301782704
  %inc19alteredBB = add nsw i32 %451, 1, !dbg !82
  store i32 %459, i32* %j, align 4, !dbg !82
  store i32 172384269, i32* %switchVar
  br label %loopEnd

originalBB67alteredBB:                            ; preds = %loopEntry
  %460 = load i32, i32* %value, align 4, !dbg !85
  %461 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !87
  %462 = load i32, i32* %hist_size, align 4, !dbg !88
  %idxprom22alteredBB = sext i32 %462 to i64, !dbg !87
  %arrayidx23alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %461, i64 %idxprom22alteredBB, !dbg !87
  %value24alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23alteredBB, i32 0, i32 0, !dbg !89
  store i32 %460, i32* %value24alteredBB, align 4, !dbg !90
  %463 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !91
  %464 = load i32, i32* %hist_size, align 4, !dbg !92
  %idxprom25alteredBB = sext i32 %464 to i64, !dbg !91
  %arrayidx26alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %463, i64 %idxprom25alteredBB, !dbg !91
  %count27alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26alteredBB, i32 0, i32 1, !dbg !93
  store i32 1, i32* %count27alteredBB, align 4, !dbg !94
  %465 = load i32, i32* %hist_size, align 4, !dbg !95
  %466 = sub i32 %465, -379181309
  %467 = sub i32 %466, 1
  %468 = add i32 %467, -379181309
  %_68 = sub i32 %465, 1
  %gen69 = mul i32 %468, 1
  %469 = sub i32 0, %465
  %470 = add i32 0, %469
  %_70 = sub i32 0, %465
  %471 = add i32 %470, 1094044044
  %472 = add i32 %471, 1
  %473 = sub i32 %472, 1094044044
  %gen71 = add i32 %470, 1
  %_72 = shl i32 %465, 1
  %474 = sub i32 0, 1323322691
  %475 = sub i32 %474, %465
  %476 = add i32 %475, 1323322691
  %_73 = sub i32 0, %465
  %477 = sub i32 0, 1
  %478 = sub i32 %476, %477
  %gen74 = add i32 %476, 1
  %479 = sub i32 0, -1568653908
  %480 = sub i32 %479, %465
  %481 = add i32 %480, -1568653908
  %_75 = sub i32 0, %465
  %482 = sub i32 0, %481
  %483 = sub i32 0, 1
  %484 = add i32 %482, %483
  %485 = sub i32 0, %484
  %gen76 = add i32 %481, 1
  %486 = add i32 0, -427890761
  %487 = sub i32 %486, %465
  %488 = sub i32 %487, -427890761
  %_77 = sub i32 0, %465
  %489 = sub i32 %488, 594033770
  %490 = add i32 %489, 1
  %491 = add i32 %490, 594033770
  %gen78 = add i32 %488, 1
  %_79 = shl i32 %465, 1
  %492 = sub i32 0, %465
  %493 = sub i32 0, 1
  %494 = add i32 %492, %493
  %495 = sub i32 0, %494
  %inc28alteredBB = add nsw i32 %465, 1, !dbg !95
  store i32 %495, i32* %hist_size, align 4, !dbg !95
  store i32 1346084011, i32* %switchVar
  br label %loopEnd

originalBB83alteredBB:                            ; preds = %loopEntry
  %496 = load i32, i32* %i, align 4, !dbg !96
  %497 = add i32 %496, -476443245
  %498 = sub i32 %497, 1
  %499 = sub i32 %498, -476443245
  %_84 = sub i32 %496, 1
  %gen85 = mul i32 %499, 1
  %500 = add i32 %496, -2101179139
  %501 = sub i32 %500, 1
  %502 = sub i32 %501, -2101179139
  %_86 = sub i32 %496, 1
  %gen87 = mul i32 %502, 1
  %503 = sub i32 0, 1
  %504 = add i32 %496, %503
  %_88 = sub i32 %496, 1
  %gen89 = mul i32 %504, 1
  %505 = sub i32 0, %496
  %506 = add i32 0, %505
  %_90 = sub i32 0, %496
  %507 = sub i32 %506, -385712530
  %508 = add i32 %507, 1
  %509 = add i32 %508, -385712530
  %gen91 = add i32 %506, 1
  %510 = sub i32 %496, -1199353083
  %511 = sub i32 %510, 1
  %512 = add i32 %511, -1199353083
  %_92 = sub i32 %496, 1
  %gen93 = mul i32 %512, 1
  %513 = add i32 0, -1137301256
  %514 = sub i32 %513, %496
  %515 = sub i32 %514, -1137301256
  %_94 = sub i32 0, %496
  %516 = sub i32 %515, -977723850
  %517 = add i32 %516, 1
  %518 = add i32 %517, -977723850
  %gen95 = add i32 %515, 1
  %_96 = shl i32 %496, 1
  %_97 = shl i32 %496, 1
  %519 = sub i32 %496, -1447409911
  %520 = sub i32 %519, 1
  %521 = add i32 %520, -1447409911
  %_98 = sub i32 %496, 1
  %gen99 = mul i32 %521, 1
  %522 = add i32 %496, 294521995
  %523 = add i32 %522, 1
  %524 = sub i32 %523, 294521995
  %inc31alteredBB = add nsw i32 %496, 1, !dbg !96
  store i32 %524, i32* %i, align 4, !dbg !96
  store i32 -1524733835, i32* %switchVar
  br label %loopEnd

originalBB103alteredBB:                           ; preds = %loopEntry
  %525 = load i32, i32* %count_div4, align 4, !dbg !113
  %_104 = shl i32 %525, 1
  %526 = sub i32 0, %525
  %527 = add i32 0, %526
  %_105 = sub i32 0, %525
  %528 = add i32 %527, -176889372
  %529 = add i32 %528, 1
  %530 = sub i32 %529, -176889372
  %gen106 = add i32 %527, 1
  %531 = sub i32 0, %525
  %532 = sub i32 0, 1
  %533 = add i32 %531, %532
  %534 = sub i32 0, %533
  %inc44alteredBB = add nsw i32 %525, 1, !dbg !113
  store i32 %534, i32* %count_div4, align 4, !dbg !113
  store i32 491678874, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB103alteredBB, %originalBB83alteredBB, %originalBB67alteredBB, %originalBB62alteredBB, %originalBB58alteredBB, %originalBB54alteredBB, %originalBB50alteredBB, %originalBBalteredBB, %for.end48, %for.inc46, %if.end45, %originalBBpart2108, %originalBB103, %if.then43, %for.body37, %for.cond34, %for.end32, %originalBBpart2101, %originalBB83, %for.inc30, %if.end29, %originalBBpart281, %originalBB67, %if.then21, %for.end, %originalBBpart265, %originalBB62, %for.inc, %if.end18, %if.then15, %originalBBpart260, %originalBB58, %for.body9, %originalBBpart256, %originalBB54, %for.cond6, %for.body, %originalBBpart252, %originalBB50, %for.cond, %if.end2, %if.then1, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!llvm.module.flags = !{!14, !15, !16}
!llvm.ident = !{!17}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_freq_div4.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/count_freq_div4.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !{!0}
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!11, !11, !21}
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!24 = !DILocalVariable(name: "argc", arg: 1, scope: !18, file: !8, line: 32, type: !11)
!25 = !DILocation(line: 32, column: 14, scope: !18)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !18, file: !8, line: 32, type: !21)
!27 = !DILocation(line: 32, column: 26, scope: !18)
!28 = !DILocation(line: 33, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !18, file: !8, line: 33, column: 9)
!30 = !DILocation(line: 33, column: 14, scope: !29)
!31 = !DILocation(line: 34, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !29, file: !8, line: 33, column: 20)
!33 = !DILocalVariable(name: "hist", scope: !18, file: !8, line: 38, type: !6)
!34 = !DILocation(line: 38, column: 18, scope: !18)
!35 = !DILocation(line: 38, column: 48, scope: !18)
!36 = !DILocation(line: 38, column: 53, scope: !18)
!37 = !DILocation(line: 38, column: 47, scope: !18)
!38 = !DILocation(line: 38, column: 58, scope: !18)
!39 = !DILocation(line: 38, column: 40, scope: !18)
!40 = !DILocation(line: 38, column: 25, scope: !18)
!41 = !DILocation(line: 39, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !18, file: !8, line: 39, column: 9)
!43 = !DILocation(line: 40, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !42, file: !8, line: 39, column: 16)
!45 = !DILocalVariable(name: "hist_size", scope: !18, file: !8, line: 43, type: !11)
!46 = !DILocation(line: 43, column: 9, scope: !18)
!47 = !DILocalVariable(name: "i", scope: !48, file: !8, line: 45, type: !11)
!48 = distinct !DILexicalBlock(scope: !18, file: !8, line: 45, column: 5)
!49 = !DILocation(line: 45, column: 14, scope: !48)
!50 = !DILocation(line: 45, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !8, line: 45, column: 5)
!52 = !DILocation(line: 45, column: 25, scope: !51)
!53 = !DILocation(line: 45, column: 23, scope: !51)
!54 = !DILocalVariable(name: "value", scope: !55, file: !8, line: 46, type: !11)
!55 = distinct !DILexicalBlock(scope: !51, file: !8, line: 45, column: 36)
!56 = !DILocation(line: 46, column: 13, scope: !55)
!57 = !DILocation(line: 46, column: 26, scope: !55)
!58 = !DILocation(line: 46, column: 31, scope: !55)
!59 = !DILocation(line: 46, column: 21, scope: !55)
!60 = !DILocalVariable(name: "found", scope: !55, file: !8, line: 47, type: !11)
!61 = !DILocation(line: 47, column: 13, scope: !55)
!62 = !DILocalVariable(name: "j", scope: !63, file: !8, line: 48, type: !11)
!63 = distinct !DILexicalBlock(scope: !55, file: !8, line: 48, column: 9)
!64 = !DILocation(line: 48, column: 18, scope: !63)
!65 = !DILocation(line: 48, column: 25, scope: !66)
!66 = distinct !DILexicalBlock(scope: !63, file: !8, line: 48, column: 9)
!67 = !DILocation(line: 48, column: 29, scope: !66)
!68 = !DILocation(line: 48, column: 27, scope: !66)
!69 = !DILocation(line: 49, column: 17, scope: !70)
!70 = distinct !DILexicalBlock(scope: !71, file: !8, line: 49, column: 17)
!71 = distinct !DILexicalBlock(scope: !66, file: !8, line: 48, column: 45)
!72 = !DILocation(line: 49, column: 22, scope: !70)
!73 = !DILocation(line: 49, column: 25, scope: !70)
!74 = !DILocation(line: 49, column: 34, scope: !70)
!75 = !DILocation(line: 49, column: 31, scope: !70)
!76 = !DILocation(line: 50, column: 17, scope: !77)
!77 = distinct !DILexicalBlock(scope: !70, file: !8, line: 49, column: 41)
!78 = !DILocation(line: 50, column: 22, scope: !77)
!79 = !DILocation(line: 50, column: 25, scope: !77)
!80 = !DILocation(line: 50, column: 30, scope: !77)
!81 = !DILocation(line: 51, column: 23, scope: !77)
!82 = !DILocation(line: 48, column: 40, scope: !66)
!83 = !DILocation(line: 55, column: 14, scope: !84)
!84 = distinct !DILexicalBlock(scope: !55, file: !8, line: 55, column: 13)
!85 = !DILocation(line: 56, column: 37, scope: !86)
!86 = distinct !DILexicalBlock(scope: !84, file: !8, line: 55, column: 21)
!87 = !DILocation(line: 56, column: 13, scope: !86)
!88 = !DILocation(line: 56, column: 18, scope: !86)
!89 = !DILocation(line: 56, column: 29, scope: !86)
!90 = !DILocation(line: 56, column: 35, scope: !86)
!91 = !DILocation(line: 57, column: 13, scope: !86)
!92 = !DILocation(line: 57, column: 18, scope: !86)
!93 = !DILocation(line: 57, column: 29, scope: !86)
!94 = !DILocation(line: 57, column: 35, scope: !86)
!95 = !DILocation(line: 58, column: 22, scope: !86)
!96 = !DILocation(line: 45, column: 31, scope: !51)
!97 = !DILocalVariable(name: "count_div4", scope: !18, file: !8, line: 63, type: !11)
!98 = !DILocation(line: 63, column: 9, scope: !18)
!99 = !DILocalVariable(name: "i", scope: !100, file: !8, line: 64, type: !11)
!100 = distinct !DILexicalBlock(scope: !18, file: !8, line: 64, column: 5)
!101 = !DILocation(line: 64, column: 14, scope: !100)
!102 = !DILocation(line: 64, column: 21, scope: !103)
!103 = distinct !DILexicalBlock(scope: !100, file: !8, line: 64, column: 5)
!104 = !DILocation(line: 64, column: 25, scope: !103)
!105 = !DILocation(line: 64, column: 23, scope: !103)
!106 = !DILocation(line: 65, column: 13, scope: !107)
!107 = distinct !DILexicalBlock(scope: !108, file: !8, line: 65, column: 13)
!108 = distinct !DILexicalBlock(scope: !103, file: !8, line: 64, column: 41)
!109 = !DILocation(line: 65, column: 18, scope: !107)
!110 = !DILocation(line: 65, column: 21, scope: !107)
!111 = !DILocation(line: 65, column: 27, scope: !107)
!112 = !DILocation(line: 65, column: 31, scope: !107)
!113 = !DILocation(line: 66, column: 23, scope: !114)
!114 = distinct !DILexicalBlock(scope: !107, file: !8, line: 65, column: 37)
!115 = !DILocation(line: 64, column: 36, scope: !103)
!116 = !DILocation(line: 70, column: 14, scope: !18)
!117 = !DILocation(line: 70, column: 12, scope: !18)
!118 = !DILocation(line: 72, column: 10, scope: !18)
!119 = !DILocation(line: 72, column: 5, scope: !18)
!120 = !DILocation(line: 74, column: 5, scope: !18)
!121 = !DILocation(line: 76, column: 5, scope: !18)
!122 = !DILocation(line: 77, column: 1, scope: !18)

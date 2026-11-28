; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/insertion_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/insertion_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %.reg2mem81 = alloca i32
  %cmp16.reg2mem = alloca i1
  %tobool.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  %i8 = alloca i32, align 4
  %key = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1876020272, i32* %switchVar
  %.reg2mem83 = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar80 = load i32, i32* %switchVar
  switch i32 %switchVar80, label %switchDefault [
    i32 -1876020272, label %first
    i32 1502670310, label %if.then
    i32 1478283459, label %if.end
    i32 -128946878, label %originalBB
    i32 -1994413155, label %originalBBpart2
    i32 -1418473455, label %if.then1
    i32 1909603580, label %if.end2
    i32 -946801601, label %originalBB50
    i32 1607446673, label %originalBBpart252
    i32 -948638171, label %for.cond
    i32 -518959610, label %for.body
    i32 -1519682478, label %for.inc
    i32 -1292985508, label %originalBB54
    i32 1685091524, label %originalBBpart262
    i32 -780940672, label %for.end
    i32 1528163250, label %originalBB64
    i32 -1368687222, label %originalBBpart266
    i32 785812236, label %for.cond9
    i32 416493025, label %for.body12
    i32 1279726980, label %while.cond
    i32 -1361458271, label %originalBB68
    i32 -629093194, label %originalBBpart270
    i32 1438490693, label %land.rhs
    i32 -512777417, label %land.end
    i32 -1189384112, label %while.body
    i32 1089416612, label %while.end
    i32 1470438249, label %for.inc30
    i32 654145615, label %for.end32
    i32 -1038526111, label %originalBB72
    i32 -402436995, label %originalBBpart274
    i32 1874700991, label %return
    i32 1283801458, label %originalBB76
    i32 935774726, label %originalBBpart278
    i32 -157963629, label %originalBBalteredBB
    i32 -743320280, label %originalBB50alteredBB
    i32 -839024185, label %originalBB54alteredBB
    i32 -179134301, label %originalBB64alteredBB
    i32 793140441, label %originalBB68alteredBB
    i32 270552516, label %originalBB72alteredBB
    i32 -1113805201, label %originalBB76alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 1502670310, i32 1478283459
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 1874700991, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 0, 1
  %5 = add i32 %2, %4
  %6 = sub i32 %2, 1
  %7 = mul i32 %2, %5
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %3, 10
  %11 = xor i1 %9, true
  %12 = xor i1 %10, true
  %13 = xor i1 false, true
  %14 = and i1 %11, false
  %15 = and i1 %9, %13
  %16 = and i1 %12, false
  %17 = and i1 %10, %13
  %18 = or i1 %14, %15
  %19 = or i1 %16, %17
  %20 = xor i1 %18, %19
  %21 = or i1 %11, %12
  %22 = xor i1 %21, true
  %23 = or i1 false, %13
  %24 = and i1 %22, %23
  %25 = or i1 %20, %24
  %26 = or i1 %9, %10
  %27 = select i1 %25, i32 -128946878, i32 -157963629
  store i32 %27, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %28 = load i32, i32* %argc.addr, align 4, !dbg !32
  %29 = add i32 %28, -1397948753
  %30 = sub i32 %29, 1
  %31 = sub i32 %30, -1397948753
  %sub = sub nsw i32 %28, 1, !dbg !33
  store i32 %31, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %data, metadata !34, metadata !DIExpression()), !dbg !35
  %32 = load i32, i32* %n, align 4, !dbg !36
  %conv = sext i32 %32 to i64, !dbg !37
  %mul = mul i64 %conv, 4, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %33 = bitcast i8* %call to i32*, !dbg !40
  store i32* %33, i32** %data, align 8, !dbg !35
  %34 = load i32*, i32** %data, align 8, !dbg !41
  %tobool = icmp ne i32* %34, null, !dbg !41
  store i1 %tobool, i1* %tobool.reg2mem
  %35 = load i32, i32* @x
  %36 = load i32, i32* @y
  %37 = sub i32 %35, 1757830560
  %38 = sub i32 %37, 1
  %39 = add i32 %38, 1757830560
  %40 = sub i32 %35, 1
  %41 = mul i32 %35, %39
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %36, 10
  %45 = xor i1 %43, true
  %46 = xor i1 %44, true
  %47 = xor i1 false, true
  %48 = and i1 %45, false
  %49 = and i1 %43, %47
  %50 = and i1 %46, false
  %51 = and i1 %44, %47
  %52 = or i1 %48, %49
  %53 = or i1 %50, %51
  %54 = xor i1 %52, %53
  %55 = or i1 %45, %46
  %56 = xor i1 %55, true
  %57 = or i1 false, %47
  %58 = and i1 %56, %57
  %59 = or i1 %54, %58
  %60 = or i1 %43, %44
  %61 = select i1 %59, i32 -1994413155, i32 -157963629
  store i32 %61, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %62 = select i1 %tobool.reload, i32 1909603580, i32 -1418473455
  store i32 %62, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !43
  store i32 1874700991, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  %63 = load i32, i32* @x
  %64 = load i32, i32* @y
  %65 = add i32 %63, 2074656786
  %66 = sub i32 %65, 1
  %67 = sub i32 %66, 2074656786
  %68 = sub i32 %63, 1
  %69 = mul i32 %63, %67
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %64, 10
  %73 = and i1 %71, %72
  %74 = xor i1 %71, %72
  %75 = or i1 %73, %74
  %76 = or i1 %71, %72
  %77 = select i1 %75, i32 -946801601, i32 -743320280
  store i32 %77, i32* %switchVar
  br label %loopEnd

originalBB50:                                     ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !46
  %78 = load i32, i32* @x
  %79 = load i32, i32* @y
  %80 = sub i32 0, 1
  %81 = add i32 %78, %80
  %82 = sub i32 %78, 1
  %83 = mul i32 %78, %81
  %84 = urem i32 %83, 2
  %85 = icmp eq i32 %84, 0
  %86 = icmp slt i32 %79, 10
  %87 = and i1 %85, %86
  %88 = xor i1 %85, %86
  %89 = or i1 %87, %88
  %90 = or i1 %85, %86
  %91 = select i1 %89, i32 1607446673, i32 -743320280
  store i32 %91, i32* %switchVar
  br label %loopEnd

originalBBpart252:                                ; preds = %loopEntry
  store i32 -948638171, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %92 = load i32, i32* %i, align 4, !dbg !47
  %93 = load i32, i32* %n, align 4, !dbg !49
  %cmp3 = icmp slt i32 %92, %93, !dbg !50
  %94 = select i1 %cmp3, i32 -518959610, i32 -780940672
  store i32 %94, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %95 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %96 = load i32, i32* %i, align 4, !dbg !53
  %97 = add i32 %96, -462080729
  %98 = add i32 %97, 1
  %99 = sub i32 %98, -462080729
  %add = add nsw i32 %96, 1, !dbg !54
  %idxprom = sext i32 %99 to i64, !dbg !51
  %arrayidx = getelementptr inbounds i8*, i8** %95, i64 %idxprom, !dbg !51
  %100 = load i8*, i8** %arrayidx, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %100), !dbg !55
  %101 = load i32*, i32** %data, align 8, !dbg !56
  %102 = load i32, i32* %i, align 4, !dbg !57
  %idxprom6 = sext i32 %102 to i64, !dbg !56
  %arrayidx7 = getelementptr inbounds i32, i32* %101, i64 %idxprom6, !dbg !56
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !58
  store i32 -1519682478, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %103 = load i32, i32* @x
  %104 = load i32, i32* @y
  %105 = sub i32 0, 1
  %106 = add i32 %103, %105
  %107 = sub i32 %103, 1
  %108 = mul i32 %103, %106
  %109 = urem i32 %108, 2
  %110 = icmp eq i32 %109, 0
  %111 = icmp slt i32 %104, 10
  %112 = and i1 %110, %111
  %113 = xor i1 %110, %111
  %114 = or i1 %112, %113
  %115 = or i1 %110, %111
  %116 = select i1 %114, i32 -1292985508, i32 -839024185
  store i32 %116, i32* %switchVar
  br label %loopEnd

originalBB54:                                     ; preds = %loopEntry
  %117 = load i32, i32* %i, align 4, !dbg !59
  %118 = add i32 %117, -377742467
  %119 = add i32 %118, 1
  %120 = sub i32 %119, -377742467
  %inc = add nsw i32 %117, 1, !dbg !59
  store i32 %120, i32* %i, align 4, !dbg !59
  %121 = load i32, i32* @x
  %122 = load i32, i32* @y
  %123 = add i32 %121, -560509715
  %124 = sub i32 %123, 1
  %125 = sub i32 %124, -560509715
  %126 = sub i32 %121, 1
  %127 = mul i32 %121, %125
  %128 = urem i32 %127, 2
  %129 = icmp eq i32 %128, 0
  %130 = icmp slt i32 %122, 10
  %131 = xor i1 %129, true
  %132 = xor i1 %130, true
  %133 = xor i1 true, true
  %134 = and i1 %131, true
  %135 = and i1 %129, %133
  %136 = and i1 %132, true
  %137 = and i1 %130, %133
  %138 = or i1 %134, %135
  %139 = or i1 %136, %137
  %140 = xor i1 %138, %139
  %141 = or i1 %131, %132
  %142 = xor i1 %141, true
  %143 = or i1 true, %133
  %144 = and i1 %142, %143
  %145 = or i1 %140, %144
  %146 = or i1 %129, %130
  %147 = select i1 %145, i32 1685091524, i32 -839024185
  store i32 %147, i32* %switchVar
  br label %loopEnd

originalBBpart262:                                ; preds = %loopEntry
  store i32 -948638171, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !60, metadata !DIExpression()), !dbg !62
  %148 = load i32, i32* @x
  %149 = load i32, i32* @y
  %150 = sub i32 0, 1
  %151 = add i32 %148, %150
  %152 = sub i32 %148, 1
  %153 = mul i32 %148, %151
  %154 = urem i32 %153, 2
  %155 = icmp eq i32 %154, 0
  %156 = icmp slt i32 %149, 10
  %157 = xor i1 %155, true
  %158 = xor i1 %156, true
  %159 = xor i1 false, true
  %160 = and i1 %157, false
  %161 = and i1 %155, %159
  %162 = and i1 %158, false
  %163 = and i1 %156, %159
  %164 = or i1 %160, %161
  %165 = or i1 %162, %163
  %166 = xor i1 %164, %165
  %167 = or i1 %157, %158
  %168 = xor i1 %167, true
  %169 = or i1 false, %159
  %170 = and i1 %168, %169
  %171 = or i1 %166, %170
  %172 = or i1 %155, %156
  %173 = select i1 %171, i32 1528163250, i32 -179134301
  store i32 %173, i32* %switchVar
  br label %loopEnd

originalBB64:                                     ; preds = %loopEntry
  store i32 1, i32* %i8, align 4, !dbg !62
  %174 = load i32, i32* @x
  %175 = load i32, i32* @y
  %176 = sub i32 0, 1
  %177 = add i32 %174, %176
  %178 = sub i32 %174, 1
  %179 = mul i32 %174, %177
  %180 = urem i32 %179, 2
  %181 = icmp eq i32 %180, 0
  %182 = icmp slt i32 %175, 10
  %183 = and i1 %181, %182
  %184 = xor i1 %181, %182
  %185 = or i1 %183, %184
  %186 = or i1 %181, %182
  %187 = select i1 %185, i32 -1368687222, i32 -179134301
  store i32 %187, i32* %switchVar
  br label %loopEnd

originalBBpart266:                                ; preds = %loopEntry
  store i32 785812236, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %188 = load i32, i32* %i8, align 4, !dbg !63
  %189 = load i32, i32* %n, align 4, !dbg !65
  %cmp10 = icmp slt i32 %188, %189, !dbg !66
  %190 = select i1 %cmp10, i32 416493025, i32 654145615
  store i32 %190, i32* %switchVar
  br label %loopEnd

for.body12:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %key, metadata !67, metadata !DIExpression()), !dbg !69
  %191 = load i32*, i32** %data, align 8, !dbg !70
  %192 = load i32, i32* %i8, align 4, !dbg !71
  %idxprom13 = sext i32 %192 to i64, !dbg !70
  %arrayidx14 = getelementptr inbounds i32, i32* %191, i64 %idxprom13, !dbg !70
  %193 = load i32, i32* %arrayidx14, align 4, !dbg !70
  store i32 %193, i32* %key, align 4, !dbg !69
  call void @llvm.dbg.declare(metadata i32* %j, metadata !72, metadata !DIExpression()), !dbg !73
  %194 = load i32, i32* %i8, align 4, !dbg !74
  %195 = sub i32 %194, 1195890848
  %196 = sub i32 %195, 1
  %197 = add i32 %196, 1195890848
  %sub15 = sub nsw i32 %194, 1, !dbg !75
  store i32 %197, i32* %j, align 4, !dbg !73
  store i32 1279726980, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %198 = load i32, i32* @x
  %199 = load i32, i32* @y
  %200 = sub i32 %198, 987611509
  %201 = sub i32 %200, 1
  %202 = add i32 %201, 987611509
  %203 = sub i32 %198, 1
  %204 = mul i32 %198, %202
  %205 = urem i32 %204, 2
  %206 = icmp eq i32 %205, 0
  %207 = icmp slt i32 %199, 10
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
  %224 = select i1 %222, i32 -1361458271, i32 793140441
  store i32 %224, i32* %switchVar
  br label %loopEnd

originalBB68:                                     ; preds = %loopEntry
  %225 = load i32, i32* %j, align 4, !dbg !76
  %cmp16 = icmp sge i32 %225, 0, !dbg !77
  store i1 %cmp16, i1* %cmp16.reg2mem
  %226 = load i32, i32* @x
  %227 = load i32, i32* @y
  %228 = sub i32 0, 1
  %229 = add i32 %226, %228
  %230 = sub i32 %226, 1
  %231 = mul i32 %226, %229
  %232 = urem i32 %231, 2
  %233 = icmp eq i32 %232, 0
  %234 = icmp slt i32 %227, 10
  %235 = and i1 %233, %234
  %236 = xor i1 %233, %234
  %237 = or i1 %235, %236
  %238 = or i1 %233, %234
  %239 = select i1 %237, i32 -629093194, i32 793140441
  store i32 %239, i32* %switchVar
  br label %loopEnd

originalBBpart270:                                ; preds = %loopEntry
  %cmp16.reload = load volatile i1, i1* %cmp16.reg2mem
  %240 = select i1 %cmp16.reload, i32 1438490693, i32 -512777417
  store i32 %240, i32* %switchVar
  store i1 false, i1* %.reg2mem83
  br label %loopEnd

land.rhs:                                         ; preds = %loopEntry
  %241 = load i32*, i32** %data, align 8, !dbg !78
  %242 = load i32, i32* %j, align 4, !dbg !79
  %idxprom18 = sext i32 %242 to i64, !dbg !78
  %arrayidx19 = getelementptr inbounds i32, i32* %241, i64 %idxprom18, !dbg !78
  %243 = load i32, i32* %arrayidx19, align 4, !dbg !78
  %244 = load i32, i32* %key, align 4, !dbg !80
  %cmp20 = icmp sgt i32 %243, %244, !dbg !81
  store i32 -512777417, i32* %switchVar
  store i1 %cmp20, i1* %.reg2mem83
  br label %loopEnd

land.end:                                         ; preds = %loopEntry
  %.reload84 = load i1, i1* %.reg2mem83
  %245 = select i1 %.reload84, i32 -1189384112, i32 1089416612
  store i32 %245, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %246 = load i32*, i32** %data, align 8, !dbg !82
  %247 = load i32, i32* %j, align 4, !dbg !84
  %idxprom22 = sext i32 %247 to i64, !dbg !82
  %arrayidx23 = getelementptr inbounds i32, i32* %246, i64 %idxprom22, !dbg !82
  %248 = load i32, i32* %arrayidx23, align 4, !dbg !82
  %249 = load i32*, i32** %data, align 8, !dbg !85
  %250 = load i32, i32* %j, align 4, !dbg !86
  %251 = sub i32 0, 1
  %252 = sub i32 %250, %251
  %add24 = add nsw i32 %250, 1, !dbg !87
  %idxprom25 = sext i32 %252 to i64, !dbg !85
  %arrayidx26 = getelementptr inbounds i32, i32* %249, i64 %idxprom25, !dbg !85
  store i32 %248, i32* %arrayidx26, align 4, !dbg !88
  %253 = load i32, i32* %j, align 4, !dbg !89
  %254 = add i32 %253, 929583602
  %255 = add i32 %254, -1
  %256 = sub i32 %255, 929583602
  %dec = add nsw i32 %253, -1, !dbg !89
  store i32 %256, i32* %j, align 4, !dbg !89
  store i32 1279726980, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %257 = load i32, i32* %key, align 4, !dbg !90
  %258 = load i32*, i32** %data, align 8, !dbg !91
  %259 = load i32, i32* %j, align 4, !dbg !92
  %260 = sub i32 %259, -262374664
  %261 = add i32 %260, 1
  %262 = add i32 %261, -262374664
  %add27 = add nsw i32 %259, 1, !dbg !93
  %idxprom28 = sext i32 %262 to i64, !dbg !91
  %arrayidx29 = getelementptr inbounds i32, i32* %258, i64 %idxprom28, !dbg !91
  store i32 %257, i32* %arrayidx29, align 4, !dbg !94
  store i32 1470438249, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %263 = load i32, i32* %i8, align 4, !dbg !95
  %264 = sub i32 0, 1
  %265 = sub i32 %263, %264
  %inc31 = add nsw i32 %263, 1, !dbg !95
  store i32 %265, i32* %i8, align 4, !dbg !95
  store i32 785812236, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  %266 = load i32, i32* @x
  %267 = load i32, i32* @y
  %268 = sub i32 0, 1
  %269 = add i32 %266, %268
  %270 = sub i32 %266, 1
  %271 = mul i32 %266, %269
  %272 = urem i32 %271, 2
  %273 = icmp eq i32 %272, 0
  %274 = icmp slt i32 %267, 10
  %275 = and i1 %273, %274
  %276 = xor i1 %273, %274
  %277 = or i1 %275, %276
  %278 = or i1 %273, %274
  %279 = select i1 %277, i32 -1038526111, i32 270552516
  store i32 %279, i32* %switchVar
  br label %loopEnd

originalBB72:                                     ; preds = %loopEntry
  %280 = load i32*, i32** %data, align 8, !dbg !96
  %arrayidx33 = getelementptr inbounds i32, i32* %280, i64 0, !dbg !96
  %281 = load i32, i32* %arrayidx33, align 4, !dbg !96
  store i32 %281, i32* @result, align 4, !dbg !97
  %282 = load i32*, i32** %data, align 8, !dbg !98
  %283 = bitcast i32* %282 to i8*, !dbg !98
  call void @free(i8* %283), !dbg !99
  %call34 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !100
  store i32 0, i32* %retval, align 4, !dbg !101
  %284 = load i32, i32* @x
  %285 = load i32, i32* @y
  %286 = sub i32 %284, -2022945861
  %287 = sub i32 %286, 1
  %288 = add i32 %287, -2022945861
  %289 = sub i32 %284, 1
  %290 = mul i32 %284, %288
  %291 = urem i32 %290, 2
  %292 = icmp eq i32 %291, 0
  %293 = icmp slt i32 %285, 10
  %294 = xor i1 %292, true
  %295 = xor i1 %293, true
  %296 = xor i1 true, true
  %297 = and i1 %294, true
  %298 = and i1 %292, %296
  %299 = and i1 %295, true
  %300 = and i1 %293, %296
  %301 = or i1 %297, %298
  %302 = or i1 %299, %300
  %303 = xor i1 %301, %302
  %304 = or i1 %294, %295
  %305 = xor i1 %304, true
  %306 = or i1 true, %296
  %307 = and i1 %305, %306
  %308 = or i1 %303, %307
  %309 = or i1 %292, %293
  %310 = select i1 %308, i32 -402436995, i32 270552516
  store i32 %310, i32* %switchVar
  br label %loopEnd

originalBBpart274:                                ; preds = %loopEntry
  store i32 1874700991, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %311 = load i32, i32* @x
  %312 = load i32, i32* @y
  %313 = add i32 %311, 1748957858
  %314 = sub i32 %313, 1
  %315 = sub i32 %314, 1748957858
  %316 = sub i32 %311, 1
  %317 = mul i32 %311, %315
  %318 = urem i32 %317, 2
  %319 = icmp eq i32 %318, 0
  %320 = icmp slt i32 %312, 10
  %321 = xor i1 %319, true
  %322 = xor i1 %320, true
  %323 = xor i1 true, true
  %324 = and i1 %321, true
  %325 = and i1 %319, %323
  %326 = and i1 %322, true
  %327 = and i1 %320, %323
  %328 = or i1 %324, %325
  %329 = or i1 %326, %327
  %330 = xor i1 %328, %329
  %331 = or i1 %321, %322
  %332 = xor i1 %331, true
  %333 = or i1 true, %323
  %334 = and i1 %332, %333
  %335 = or i1 %330, %334
  %336 = or i1 %319, %320
  %337 = select i1 %335, i32 1283801458, i32 -1113805201
  store i32 %337, i32* %switchVar
  br label %loopEnd

originalBB76:                                     ; preds = %loopEntry
  %338 = load i32, i32* %retval, align 4, !dbg !102
  store i32 %338, i32* %.reg2mem81
  %339 = load i32, i32* @x
  %340 = load i32, i32* @y
  %341 = sub i32 %339, 2135229473
  %342 = sub i32 %341, 1
  %343 = add i32 %342, 2135229473
  %344 = sub i32 %339, 1
  %345 = mul i32 %339, %343
  %346 = urem i32 %345, 2
  %347 = icmp eq i32 %346, 0
  %348 = icmp slt i32 %340, 10
  %349 = xor i1 %347, true
  %350 = xor i1 %348, true
  %351 = xor i1 true, true
  %352 = and i1 %349, true
  %353 = and i1 %347, %351
  %354 = and i1 %350, true
  %355 = and i1 %348, %351
  %356 = or i1 %352, %353
  %357 = or i1 %354, %355
  %358 = xor i1 %356, %357
  %359 = or i1 %349, %350
  %360 = xor i1 %359, true
  %361 = or i1 true, %351
  %362 = and i1 %360, %361
  %363 = or i1 %358, %362
  %364 = or i1 %347, %348
  %365 = select i1 %363, i32 935774726, i32 -1113805201
  store i32 %365, i32* %switchVar
  br label %loopEnd

originalBBpart278:                                ; preds = %loopEntry
  %.reload82 = load volatile i32, i32* %.reg2mem81
  ret i32 %.reload82, !dbg !102

originalBBalteredBB:                              ; preds = %loopEntry
  %366 = load i32, i32* %argc.addr, align 4, !dbg !32
  %367 = add i32 %366, -720319827
  %368 = sub i32 %367, 1
  %369 = sub i32 %368, -720319827
  %_ = sub i32 %366, 1
  %gen = mul i32 %369, 1
  %_35 = shl i32 %366, 1
  %370 = sub i32 %366, -485722178
  %371 = sub i32 %370, 1
  %372 = add i32 %371, -485722178
  %_36 = sub i32 %366, 1
  %gen37 = mul i32 %372, 1
  %373 = sub i32 0, 1451103636
  %374 = sub i32 %373, %366
  %375 = add i32 %374, 1451103636
  %_38 = sub i32 0, %366
  %376 = sub i32 0, 1
  %377 = sub i32 %375, %376
  %gen39 = add i32 %375, 1
  %378 = add i32 %366, -744623406
  %379 = sub i32 %378, 1
  %380 = sub i32 %379, -744623406
  %subalteredBB = sub nsw i32 %366, 1, !dbg !33
  store i32 %380, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !103, metadata !DIExpression()), !dbg !35
  %381 = load i32, i32* %n, align 4, !dbg !36
  %convalteredBB = sext i32 %381 to i64, !dbg !37
  %382 = sub i64 0, %convalteredBB
  %383 = add i64 0, %382
  %_40 = sub i64 0, %convalteredBB
  %384 = sub i64 0, 4
  %385 = sub i64 %383, %384
  %gen41 = add i64 %383, 4
  %386 = sub i64 0, %convalteredBB
  %387 = add i64 0, %386
  %_42 = sub i64 0, %convalteredBB
  %388 = add i64 %387, -1125358320002320621
  %389 = add i64 %388, 4
  %390 = sub i64 %389, -1125358320002320621
  %gen43 = add i64 %387, 4
  %391 = sub i64 %convalteredBB, 3778858521621793895
  %392 = sub i64 %391, 4
  %393 = add i64 %392, 3778858521621793895
  %_44 = sub i64 %convalteredBB, 4
  %gen45 = mul i64 %393, 4
  %_46 = shl i64 %convalteredBB, 4
  %394 = sub i64 0, %convalteredBB
  %395 = add i64 0, %394
  %_47 = sub i64 0, %convalteredBB
  %396 = sub i64 0, %395
  %397 = sub i64 0, 4
  %398 = add i64 %396, %397
  %399 = sub i64 0, %398
  %gen48 = add i64 %395, 4
  %_49 = shl i64 %convalteredBB, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !38
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !39
  %400 = bitcast i8* %callalteredBB to i32*, !dbg !40
  store i32* %400, i32** %data, align 8, !dbg !35
  %401 = load i32*, i32** %data, align 8, !dbg !41
  %toboolalteredBB = icmp ne i32* %401, null, !dbg !41
  store i32 -128946878, i32* %switchVar
  br label %loopEnd

originalBB50alteredBB:                            ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !46
  store i32 -946801601, i32* %switchVar
  br label %loopEnd

originalBB54alteredBB:                            ; preds = %loopEntry
  %402 = load i32, i32* %i, align 4, !dbg !59
  %403 = add i32 %402, -685976491
  %404 = sub i32 %403, 1
  %405 = sub i32 %404, -685976491
  %_55 = sub i32 %402, 1
  %gen56 = mul i32 %405, 1
  %406 = add i32 0, -1325967395
  %407 = sub i32 %406, %402
  %408 = sub i32 %407, -1325967395
  %_57 = sub i32 0, %402
  %409 = sub i32 0, 1
  %410 = sub i32 %408, %409
  %gen58 = add i32 %408, 1
  %411 = sub i32 0, 1
  %412 = add i32 %402, %411
  %_59 = sub i32 %402, 1
  %gen60 = mul i32 %412, 1
  %413 = sub i32 0, 1
  %414 = sub i32 %402, %413
  %incalteredBB = add nsw i32 %402, 1, !dbg !59
  store i32 %414, i32* %i, align 4, !dbg !59
  store i32 -1292985508, i32* %switchVar
  br label %loopEnd

originalBB64alteredBB:                            ; preds = %loopEntry
  store i32 1, i32* %i8, align 4, !dbg !62
  store i32 1528163250, i32* %switchVar
  br label %loopEnd

originalBB68alteredBB:                            ; preds = %loopEntry
  %415 = load i32, i32* %j, align 4, !dbg !76
  %cmp16alteredBB = icmp sge i32 %415, 0, !dbg !77
  store i32 -1361458271, i32* %switchVar
  br label %loopEnd

originalBB72alteredBB:                            ; preds = %loopEntry
  %416 = load i32*, i32** %data, align 8, !dbg !96
  %arrayidx33alteredBB = getelementptr inbounds i32, i32* %416, i64 0, !dbg !96
  %417 = load i32, i32* %arrayidx33alteredBB, align 4, !dbg !96
  store i32 %417, i32* @result, align 4, !dbg !97
  %418 = load i32*, i32** %data, align 8, !dbg !98
  %419 = bitcast i32* %418 to i8*, !dbg !98
  call void @free(i8* %419), !dbg !99
  %call34alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !100
  store i32 0, i32* %retval, align 4, !dbg !101
  store i32 -1038526111, i32* %switchVar
  br label %loopEnd

originalBB76alteredBB:                            ; preds = %loopEntry
  %420 = load i32, i32* %retval, align 4, !dbg !102
  store i32 1283801458, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB76alteredBB, %originalBB72alteredBB, %originalBB68alteredBB, %originalBB64alteredBB, %originalBB54alteredBB, %originalBB50alteredBB, %originalBBalteredBB, %originalBB76, %return, %originalBBpart274, %originalBB72, %for.end32, %for.inc30, %while.end, %while.body, %land.end, %land.rhs, %originalBBpart270, %originalBB68, %while.cond, %for.body12, %for.cond9, %originalBBpart266, %originalBB64, %for.end, %originalBBpart262, %originalBB54, %for.inc, %for.body, %for.cond, %originalBBpart252, %originalBB50, %if.end2, %if.then1, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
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
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/insertion_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/insertion_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 21, type: !7)
!22 = !DILocation(line: 21, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 21, type: !18)
!24 = !DILocation(line: 21, column: 26, scope: !15)
!25 = !DILocation(line: 23, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 23, column: 9)
!27 = !DILocation(line: 23, column: 14, scope: !26)
!28 = !DILocation(line: 24, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !10, line: 23, column: 20)
!30 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 27, type: !7)
!31 = !DILocation(line: 27, column: 9, scope: !15)
!32 = !DILocation(line: 27, column: 13, scope: !15)
!33 = !DILocation(line: 27, column: 18, scope: !15)
!34 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 30, type: !6)
!35 = !DILocation(line: 30, column: 10, scope: !15)
!36 = !DILocation(line: 30, column: 46, scope: !15)
!37 = !DILocation(line: 30, column: 31, scope: !15)
!38 = !DILocation(line: 30, column: 48, scope: !15)
!39 = !DILocation(line: 30, column: 24, scope: !15)
!40 = !DILocation(line: 30, column: 17, scope: !15)
!41 = !DILocation(line: 31, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !15, file: !10, line: 31, column: 9)
!43 = !DILocation(line: 31, column: 16, scope: !42)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 34, type: !7)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 5)
!46 = !DILocation(line: 34, column: 14, scope: !45)
!47 = !DILocation(line: 34, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !10, line: 34, column: 5)
!49 = !DILocation(line: 34, column: 25, scope: !48)
!50 = !DILocation(line: 34, column: 23, scope: !48)
!51 = !DILocation(line: 35, column: 24, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !10, line: 34, column: 33)
!53 = !DILocation(line: 35, column: 29, scope: !52)
!54 = !DILocation(line: 35, column: 31, scope: !52)
!55 = !DILocation(line: 35, column: 19, scope: !52)
!56 = !DILocation(line: 35, column: 9, scope: !52)
!57 = !DILocation(line: 35, column: 14, scope: !52)
!58 = !DILocation(line: 35, column: 17, scope: !52)
!59 = !DILocation(line: 34, column: 28, scope: !48)
!60 = !DILocalVariable(name: "i", scope: !61, file: !10, line: 39, type: !7)
!61 = distinct !DILexicalBlock(scope: !15, file: !10, line: 39, column: 5)
!62 = !DILocation(line: 39, column: 14, scope: !61)
!63 = !DILocation(line: 39, column: 21, scope: !64)
!64 = distinct !DILexicalBlock(scope: !61, file: !10, line: 39, column: 5)
!65 = !DILocation(line: 39, column: 25, scope: !64)
!66 = !DILocation(line: 39, column: 23, scope: !64)
!67 = !DILocalVariable(name: "key", scope: !68, file: !10, line: 40, type: !7)
!68 = distinct !DILexicalBlock(scope: !64, file: !10, line: 39, column: 33)
!69 = !DILocation(line: 40, column: 13, scope: !68)
!70 = !DILocation(line: 40, column: 19, scope: !68)
!71 = !DILocation(line: 40, column: 24, scope: !68)
!72 = !DILocalVariable(name: "j", scope: !68, file: !10, line: 41, type: !7)
!73 = !DILocation(line: 41, column: 13, scope: !68)
!74 = !DILocation(line: 41, column: 19, scope: !68)
!75 = !DILocation(line: 41, column: 21, scope: !68)
!76 = !DILocation(line: 43, column: 16, scope: !68)
!77 = !DILocation(line: 43, column: 18, scope: !68)
!78 = !DILocation(line: 43, column: 26, scope: !68)
!79 = !DILocation(line: 43, column: 31, scope: !68)
!80 = !DILocation(line: 43, column: 36, scope: !68)
!81 = !DILocation(line: 43, column: 34, scope: !68)
!82 = !DILocation(line: 44, column: 27, scope: !83)
!83 = distinct !DILexicalBlock(scope: !68, file: !10, line: 43, column: 41)
!84 = !DILocation(line: 44, column: 32, scope: !83)
!85 = !DILocation(line: 44, column: 13, scope: !83)
!86 = !DILocation(line: 44, column: 18, scope: !83)
!87 = !DILocation(line: 44, column: 20, scope: !83)
!88 = !DILocation(line: 44, column: 25, scope: !83)
!89 = !DILocation(line: 45, column: 13, scope: !83)
!90 = !DILocation(line: 47, column: 23, scope: !68)
!91 = !DILocation(line: 47, column: 9, scope: !68)
!92 = !DILocation(line: 47, column: 14, scope: !68)
!93 = !DILocation(line: 47, column: 16, scope: !68)
!94 = !DILocation(line: 47, column: 21, scope: !68)
!95 = !DILocation(line: 39, column: 28, scope: !64)
!96 = !DILocation(line: 51, column: 14, scope: !15)
!97 = !DILocation(line: 51, column: 12, scope: !15)
!98 = !DILocation(line: 53, column: 10, scope: !15)
!99 = !DILocation(line: 53, column: 5, scope: !15)
!100 = !DILocation(line: 55, column: 5, scope: !15)
!101 = !DILocation(line: 56, column: 5, scope: !15)
!102 = !DILocation(line: 57, column: 1, scope: !15)
!103 = !DILocalVariable(name: "data", scope: !104, file: !10, line: 30, type: !6)
!104 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !105, retainedNodes: !4)
!105 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !106, splitDebugInlining: false, nameTableKind: None)
!106 = !{!107}
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(name: "result", scope: !105, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)

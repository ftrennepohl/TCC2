; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %cmp25.reg2mem = alloca i1
  %cmp17.reg2mem = alloca i1
  %cmp3.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %min = alloca i32, align 4
  %max = alloca i32, align 4
  %i10 = alloca i32, align 4
  %range = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -14740573, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar82 = load i32, i32* %switchVar
  switch i32 %switchVar82, label %switchDefault [
    i32 -14740573, label %first
    i32 635350438, label %if.then
    i32 712825177, label %if.end
    i32 1415539079, label %if.then1
    i32 1943936845, label %if.end2
    i32 -1070218148, label %originalBB
    i32 -1478576863, label %originalBBpart2
    i32 1513633945, label %for.cond
    i32 -751378803, label %originalBB36
    i32 -83060214, label %originalBBpart238
    i32 -861530594, label %for.body
    i32 1313007138, label %originalBB40
    i32 -631003551, label %originalBBpart245
    i32 1768021055, label %for.inc
    i32 1214179948, label %for.end
    i32 1495562013, label %for.cond11
    i32 -1470242316, label %for.body14
    i32 -1426054865, label %originalBB47
    i32 1309894085, label %originalBBpart249
    i32 117386820, label %if.then19
    i32 1023107358, label %originalBB51
    i32 -1564853732, label %originalBBpart253
    i32 -2070598232, label %if.end22
    i32 1403807196, label %originalBB55
    i32 1623529517, label %originalBBpart257
    i32 -221290205, label %if.then27
    i32 1287533833, label %if.end30
    i32 -1208489896, label %for.inc31
    i32 -559579361, label %originalBB59
    i32 -940309615, label %originalBBpart280
    i32 -999288849, label %for.end33
    i32 -2049807781, label %return
    i32 1771865093, label %originalBBalteredBB
    i32 889454973, label %originalBB36alteredBB
    i32 -432113528, label %originalBB40alteredBB
    i32 1219612824, label %originalBB47alteredBB
    i32 -211346946, label %originalBB51alteredBB
    i32 -178377491, label %originalBB55alteredBB
    i32 391960747, label %originalBB59alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !26
  %1 = select i1 %cmp, i32 635350438, i32 712825177
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 -2049807781, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !29, metadata !DIExpression()), !dbg !30
  %2 = load i32, i32* %argc.addr, align 4, !dbg !31
  %3 = sub i32 0, 1
  %4 = add i32 %2, %3
  %sub = sub nsw i32 %2, 1, !dbg !32
  store i32 %4, i32* %n, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !33, metadata !DIExpression()), !dbg !34
  %5 = load i32, i32* %n, align 4, !dbg !35
  %conv = sext i32 %5 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %6 = bitcast i8* %call to i32*, !dbg !38
  store i32* %6, i32** %arr, align 8, !dbg !34
  %7 = load i32*, i32** %arr, align 8, !dbg !39
  %tobool = icmp ne i32* %7, null, !dbg !39
  %8 = select i1 %tobool, i32 1943936845, i32 1415539079
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 -2049807781, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !43, metadata !DIExpression()), !dbg !45
  %9 = load i32, i32* @x
  %10 = load i32, i32* @y
  %11 = add i32 %9, -1785175602
  %12 = sub i32 %11, 1
  %13 = sub i32 %12, -1785175602
  %14 = sub i32 %9, 1
  %15 = mul i32 %9, %13
  %16 = urem i32 %15, 2
  %17 = icmp eq i32 %16, 0
  %18 = icmp slt i32 %10, 10
  %19 = and i1 %17, %18
  %20 = xor i1 %17, %18
  %21 = or i1 %19, %20
  %22 = or i1 %17, %18
  %23 = select i1 %21, i32 -1070218148, i32 1771865093
  store i32 %23, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !45
  %24 = load i32, i32* @x
  %25 = load i32, i32* @y
  %26 = add i32 %24, -1171773707
  %27 = sub i32 %26, 1
  %28 = sub i32 %27, -1171773707
  %29 = sub i32 %24, 1
  %30 = mul i32 %24, %28
  %31 = urem i32 %30, 2
  %32 = icmp eq i32 %31, 0
  %33 = icmp slt i32 %25, 10
  %34 = xor i1 %32, true
  %35 = xor i1 %33, true
  %36 = xor i1 true, true
  %37 = and i1 %34, true
  %38 = and i1 %32, %36
  %39 = and i1 %35, true
  %40 = and i1 %33, %36
  %41 = or i1 %37, %38
  %42 = or i1 %39, %40
  %43 = xor i1 %41, %42
  %44 = or i1 %34, %35
  %45 = xor i1 %44, true
  %46 = or i1 true, %36
  %47 = and i1 %45, %46
  %48 = or i1 %43, %47
  %49 = or i1 %32, %33
  %50 = select i1 %48, i32 -1478576863, i32 1771865093
  store i32 %50, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1513633945, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = sub i32 0, 1
  %54 = add i32 %51, %53
  %55 = sub i32 %51, 1
  %56 = mul i32 %51, %54
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %52, 10
  %60 = xor i1 %58, true
  %61 = xor i1 %59, true
  %62 = xor i1 true, true
  %63 = and i1 %60, true
  %64 = and i1 %58, %62
  %65 = and i1 %61, true
  %66 = and i1 %59, %62
  %67 = or i1 %63, %64
  %68 = or i1 %65, %66
  %69 = xor i1 %67, %68
  %70 = or i1 %60, %61
  %71 = xor i1 %70, true
  %72 = or i1 true, %62
  %73 = and i1 %71, %72
  %74 = or i1 %69, %73
  %75 = or i1 %58, %59
  %76 = select i1 %74, i32 -751378803, i32 889454973
  store i32 %76, i32* %switchVar
  br label %loopEnd

originalBB36:                                     ; preds = %loopEntry
  %77 = load i32, i32* %i, align 4, !dbg !46
  %78 = load i32, i32* %n, align 4, !dbg !48
  %cmp3 = icmp slt i32 %77, %78, !dbg !49
  store i1 %cmp3, i1* %cmp3.reg2mem
  %79 = load i32, i32* @x
  %80 = load i32, i32* @y
  %81 = sub i32 %79, 1036638019
  %82 = sub i32 %81, 1
  %83 = add i32 %82, 1036638019
  %84 = sub i32 %79, 1
  %85 = mul i32 %79, %83
  %86 = urem i32 %85, 2
  %87 = icmp eq i32 %86, 0
  %88 = icmp slt i32 %80, 10
  %89 = and i1 %87, %88
  %90 = xor i1 %87, %88
  %91 = or i1 %89, %90
  %92 = or i1 %87, %88
  %93 = select i1 %91, i32 -83060214, i32 889454973
  store i32 %93, i32* %switchVar
  br label %loopEnd

originalBBpart238:                                ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %94 = select i1 %cmp3.reload, i32 -861530594, i32 1214179948
  store i32 %94, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %95 = load i32, i32* @x
  %96 = load i32, i32* @y
  %97 = sub i32 %95, -636383636
  %98 = sub i32 %97, 1
  %99 = add i32 %98, -636383636
  %100 = sub i32 %95, 1
  %101 = mul i32 %95, %99
  %102 = urem i32 %101, 2
  %103 = icmp eq i32 %102, 0
  %104 = icmp slt i32 %96, 10
  %105 = and i1 %103, %104
  %106 = xor i1 %103, %104
  %107 = or i1 %105, %106
  %108 = or i1 %103, %104
  %109 = select i1 %107, i32 1313007138, i32 -432113528
  store i32 %109, i32* %switchVar
  br label %loopEnd

originalBB40:                                     ; preds = %loopEntry
  %110 = load i8**, i8*** %argv.addr, align 8, !dbg !50
  %111 = load i32, i32* %i, align 4, !dbg !52
  %112 = add i32 %111, 1526814626
  %113 = add i32 %112, 1
  %114 = sub i32 %113, 1526814626
  %add = add nsw i32 %111, 1, !dbg !53
  %idxprom = sext i32 %114 to i64, !dbg !50
  %arrayidx = getelementptr inbounds i8*, i8** %110, i64 %idxprom, !dbg !50
  %115 = load i8*, i8** %arrayidx, align 8, !dbg !50
  %call5 = call i32 @atoi(i8* %115), !dbg !54
  %116 = load i32*, i32** %arr, align 8, !dbg !55
  %117 = load i32, i32* %i, align 4, !dbg !56
  %idxprom6 = sext i32 %117 to i64, !dbg !55
  %arrayidx7 = getelementptr inbounds i32, i32* %116, i64 %idxprom6, !dbg !55
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !57
  %118 = load i32, i32* @x
  %119 = load i32, i32* @y
  %120 = add i32 %118, 1254384325
  %121 = sub i32 %120, 1
  %122 = sub i32 %121, 1254384325
  %123 = sub i32 %118, 1
  %124 = mul i32 %118, %122
  %125 = urem i32 %124, 2
  %126 = icmp eq i32 %125, 0
  %127 = icmp slt i32 %119, 10
  %128 = and i1 %126, %127
  %129 = xor i1 %126, %127
  %130 = or i1 %128, %129
  %131 = or i1 %126, %127
  %132 = select i1 %130, i32 -631003551, i32 -432113528
  store i32 %132, i32* %switchVar
  br label %loopEnd

originalBBpart245:                                ; preds = %loopEntry
  store i32 1768021055, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %133 = load i32, i32* %i, align 4, !dbg !58
  %134 = sub i32 0, %133
  %135 = sub i32 0, 1
  %136 = add i32 %134, %135
  %137 = sub i32 0, %136
  %inc = add nsw i32 %133, 1, !dbg !58
  store i32 %137, i32* %i, align 4, !dbg !58
  store i32 1513633945, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min, metadata !59, metadata !DIExpression()), !dbg !60
  %138 = load i32*, i32** %arr, align 8, !dbg !61
  %arrayidx8 = getelementptr inbounds i32, i32* %138, i64 0, !dbg !61
  %139 = load i32, i32* %arrayidx8, align 4, !dbg !61
  store i32 %139, i32* %min, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata i32* %max, metadata !62, metadata !DIExpression()), !dbg !63
  %140 = load i32*, i32** %arr, align 8, !dbg !64
  %arrayidx9 = getelementptr inbounds i32, i32* %140, i64 0, !dbg !64
  %141 = load i32, i32* %arrayidx9, align 4, !dbg !64
  store i32 %141, i32* %max, align 4, !dbg !63
  call void @llvm.dbg.declare(metadata i32* %i10, metadata !65, metadata !DIExpression()), !dbg !67
  store i32 1, i32* %i10, align 4, !dbg !67
  store i32 1495562013, i32* %switchVar
  br label %loopEnd

for.cond11:                                       ; preds = %loopEntry
  %142 = load i32, i32* %i10, align 4, !dbg !68
  %143 = load i32, i32* %n, align 4, !dbg !70
  %cmp12 = icmp slt i32 %142, %143, !dbg !71
  %144 = select i1 %cmp12, i32 -1470242316, i32 -999288849
  store i32 %144, i32* %switchVar
  br label %loopEnd

for.body14:                                       ; preds = %loopEntry
  %145 = load i32, i32* @x
  %146 = load i32, i32* @y
  %147 = sub i32 0, 1
  %148 = add i32 %145, %147
  %149 = sub i32 %145, 1
  %150 = mul i32 %145, %148
  %151 = urem i32 %150, 2
  %152 = icmp eq i32 %151, 0
  %153 = icmp slt i32 %146, 10
  %154 = xor i1 %152, true
  %155 = xor i1 %153, true
  %156 = xor i1 false, true
  %157 = and i1 %154, false
  %158 = and i1 %152, %156
  %159 = and i1 %155, false
  %160 = and i1 %153, %156
  %161 = or i1 %157, %158
  %162 = or i1 %159, %160
  %163 = xor i1 %161, %162
  %164 = or i1 %154, %155
  %165 = xor i1 %164, true
  %166 = or i1 false, %156
  %167 = and i1 %165, %166
  %168 = or i1 %163, %167
  %169 = or i1 %152, %153
  %170 = select i1 %168, i32 -1426054865, i32 1219612824
  store i32 %170, i32* %switchVar
  br label %loopEnd

originalBB47:                                     ; preds = %loopEntry
  %171 = load i32*, i32** %arr, align 8, !dbg !72
  %172 = load i32, i32* %i10, align 4, !dbg !75
  %idxprom15 = sext i32 %172 to i64, !dbg !72
  %arrayidx16 = getelementptr inbounds i32, i32* %171, i64 %idxprom15, !dbg !72
  %173 = load i32, i32* %arrayidx16, align 4, !dbg !72
  %174 = load i32, i32* %min, align 4, !dbg !76
  %cmp17 = icmp slt i32 %173, %174, !dbg !77
  store i1 %cmp17, i1* %cmp17.reg2mem
  %175 = load i32, i32* @x
  %176 = load i32, i32* @y
  %177 = sub i32 0, 1
  %178 = add i32 %175, %177
  %179 = sub i32 %175, 1
  %180 = mul i32 %175, %178
  %181 = urem i32 %180, 2
  %182 = icmp eq i32 %181, 0
  %183 = icmp slt i32 %176, 10
  %184 = xor i1 %182, true
  %185 = xor i1 %183, true
  %186 = xor i1 true, true
  %187 = and i1 %184, true
  %188 = and i1 %182, %186
  %189 = and i1 %185, true
  %190 = and i1 %183, %186
  %191 = or i1 %187, %188
  %192 = or i1 %189, %190
  %193 = xor i1 %191, %192
  %194 = or i1 %184, %185
  %195 = xor i1 %194, true
  %196 = or i1 true, %186
  %197 = and i1 %195, %196
  %198 = or i1 %193, %197
  %199 = or i1 %182, %183
  %200 = select i1 %198, i32 1309894085, i32 1219612824
  store i32 %200, i32* %switchVar
  br label %loopEnd

originalBBpart249:                                ; preds = %loopEntry
  %cmp17.reload = load volatile i1, i1* %cmp17.reg2mem
  %201 = select i1 %cmp17.reload, i32 117386820, i32 -2070598232
  store i32 %201, i32* %switchVar
  br label %loopEnd

if.then19:                                        ; preds = %loopEntry
  %202 = load i32, i32* @x
  %203 = load i32, i32* @y
  %204 = sub i32 0, 1
  %205 = add i32 %202, %204
  %206 = sub i32 %202, 1
  %207 = mul i32 %202, %205
  %208 = urem i32 %207, 2
  %209 = icmp eq i32 %208, 0
  %210 = icmp slt i32 %203, 10
  %211 = and i1 %209, %210
  %212 = xor i1 %209, %210
  %213 = or i1 %211, %212
  %214 = or i1 %209, %210
  %215 = select i1 %213, i32 1023107358, i32 -211346946
  store i32 %215, i32* %switchVar
  br label %loopEnd

originalBB51:                                     ; preds = %loopEntry
  %216 = load i32*, i32** %arr, align 8, !dbg !78
  %217 = load i32, i32* %i10, align 4, !dbg !80
  %idxprom20 = sext i32 %217 to i64, !dbg !78
  %arrayidx21 = getelementptr inbounds i32, i32* %216, i64 %idxprom20, !dbg !78
  %218 = load i32, i32* %arrayidx21, align 4, !dbg !78
  store i32 %218, i32* %min, align 4, !dbg !81
  %219 = load i32, i32* @x
  %220 = load i32, i32* @y
  %221 = add i32 %219, -2102194338
  %222 = sub i32 %221, 1
  %223 = sub i32 %222, -2102194338
  %224 = sub i32 %219, 1
  %225 = mul i32 %219, %223
  %226 = urem i32 %225, 2
  %227 = icmp eq i32 %226, 0
  %228 = icmp slt i32 %220, 10
  %229 = and i1 %227, %228
  %230 = xor i1 %227, %228
  %231 = or i1 %229, %230
  %232 = or i1 %227, %228
  %233 = select i1 %231, i32 -1564853732, i32 -211346946
  store i32 %233, i32* %switchVar
  br label %loopEnd

originalBBpart253:                                ; preds = %loopEntry
  store i32 -2070598232, i32* %switchVar
  br label %loopEnd

if.end22:                                         ; preds = %loopEntry
  %234 = load i32, i32* @x
  %235 = load i32, i32* @y
  %236 = add i32 %234, 81562879
  %237 = sub i32 %236, 1
  %238 = sub i32 %237, 81562879
  %239 = sub i32 %234, 1
  %240 = mul i32 %234, %238
  %241 = urem i32 %240, 2
  %242 = icmp eq i32 %241, 0
  %243 = icmp slt i32 %235, 10
  %244 = xor i1 %242, true
  %245 = xor i1 %243, true
  %246 = xor i1 false, true
  %247 = and i1 %244, false
  %248 = and i1 %242, %246
  %249 = and i1 %245, false
  %250 = and i1 %243, %246
  %251 = or i1 %247, %248
  %252 = or i1 %249, %250
  %253 = xor i1 %251, %252
  %254 = or i1 %244, %245
  %255 = xor i1 %254, true
  %256 = or i1 false, %246
  %257 = and i1 %255, %256
  %258 = or i1 %253, %257
  %259 = or i1 %242, %243
  %260 = select i1 %258, i32 1403807196, i32 -178377491
  store i32 %260, i32* %switchVar
  br label %loopEnd

originalBB55:                                     ; preds = %loopEntry
  %261 = load i32*, i32** %arr, align 8, !dbg !82
  %262 = load i32, i32* %i10, align 4, !dbg !84
  %idxprom23 = sext i32 %262 to i64, !dbg !82
  %arrayidx24 = getelementptr inbounds i32, i32* %261, i64 %idxprom23, !dbg !82
  %263 = load i32, i32* %arrayidx24, align 4, !dbg !82
  %264 = load i32, i32* %max, align 4, !dbg !85
  %cmp25 = icmp sgt i32 %263, %264, !dbg !86
  store i1 %cmp25, i1* %cmp25.reg2mem
  %265 = load i32, i32* @x
  %266 = load i32, i32* @y
  %267 = sub i32 0, 1
  %268 = add i32 %265, %267
  %269 = sub i32 %265, 1
  %270 = mul i32 %265, %268
  %271 = urem i32 %270, 2
  %272 = icmp eq i32 %271, 0
  %273 = icmp slt i32 %266, 10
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
  %290 = select i1 %288, i32 1623529517, i32 -178377491
  store i32 %290, i32* %switchVar
  br label %loopEnd

originalBBpart257:                                ; preds = %loopEntry
  %cmp25.reload = load volatile i1, i1* %cmp25.reg2mem
  %291 = select i1 %cmp25.reload, i32 -221290205, i32 1287533833
  store i32 %291, i32* %switchVar
  br label %loopEnd

if.then27:                                        ; preds = %loopEntry
  %292 = load i32*, i32** %arr, align 8, !dbg !87
  %293 = load i32, i32* %i10, align 4, !dbg !89
  %idxprom28 = sext i32 %293 to i64, !dbg !87
  %arrayidx29 = getelementptr inbounds i32, i32* %292, i64 %idxprom28, !dbg !87
  %294 = load i32, i32* %arrayidx29, align 4, !dbg !87
  store i32 %294, i32* %max, align 4, !dbg !90
  store i32 1287533833, i32* %switchVar
  br label %loopEnd

if.end30:                                         ; preds = %loopEntry
  store i32 -1208489896, i32* %switchVar
  br label %loopEnd

for.inc31:                                        ; preds = %loopEntry
  %295 = load i32, i32* @x
  %296 = load i32, i32* @y
  %297 = sub i32 0, 1
  %298 = add i32 %295, %297
  %299 = sub i32 %295, 1
  %300 = mul i32 %295, %298
  %301 = urem i32 %300, 2
  %302 = icmp eq i32 %301, 0
  %303 = icmp slt i32 %296, 10
  %304 = and i1 %302, %303
  %305 = xor i1 %302, %303
  %306 = or i1 %304, %305
  %307 = or i1 %302, %303
  %308 = select i1 %306, i32 -559579361, i32 391960747
  store i32 %308, i32* %switchVar
  br label %loopEnd

originalBB59:                                     ; preds = %loopEntry
  %309 = load i32, i32* %i10, align 4, !dbg !91
  %310 = sub i32 0, %309
  %311 = sub i32 0, 1
  %312 = add i32 %310, %311
  %313 = sub i32 0, %312
  %inc32 = add nsw i32 %309, 1, !dbg !91
  store i32 %313, i32* %i10, align 4, !dbg !91
  %314 = load i32, i32* @x
  %315 = load i32, i32* @y
  %316 = sub i32 0, 1
  %317 = add i32 %314, %316
  %318 = sub i32 %314, 1
  %319 = mul i32 %314, %317
  %320 = urem i32 %319, 2
  %321 = icmp eq i32 %320, 0
  %322 = icmp slt i32 %315, 10
  %323 = and i1 %321, %322
  %324 = xor i1 %321, %322
  %325 = or i1 %323, %324
  %326 = or i1 %321, %322
  %327 = select i1 %325, i32 -940309615, i32 391960747
  store i32 %327, i32* %switchVar
  br label %loopEnd

originalBBpart280:                                ; preds = %loopEntry
  store i32 1495562013, i32* %switchVar
  br label %loopEnd

for.end33:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %range, metadata !92, metadata !DIExpression()), !dbg !93
  %328 = load i32, i32* %max, align 4, !dbg !94
  %329 = load i32, i32* %min, align 4, !dbg !95
  %330 = sub i32 0, %329
  %331 = add i32 %328, %330
  %sub34 = sub nsw i32 %328, %329, !dbg !96
  store i32 %331, i32* %range, align 4, !dbg !93
  %332 = load i32, i32* %range, align 4, !dbg !97
  store i32 %332, i32* @result, align 4, !dbg !98
  %333 = load i32*, i32** %arr, align 8, !dbg !99
  %334 = bitcast i32* %333 to i8*, !dbg !99
  call void @free(i8* %334), !dbg !100
  %call35 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !101
  store i32 0, i32* %retval, align 4, !dbg !102
  store i32 -2049807781, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %335 = load i32, i32* %retval, align 4, !dbg !103
  ret i32 %335, !dbg !103

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %i, align 4, !dbg !45
  store i32 -1070218148, i32* %switchVar
  br label %loopEnd

originalBB36alteredBB:                            ; preds = %loopEntry
  %336 = load i32, i32* %i, align 4, !dbg !46
  %337 = load i32, i32* %n, align 4, !dbg !48
  %cmp3alteredBB = icmp slt i32 %336, %337, !dbg !49
  store i32 -751378803, i32* %switchVar
  br label %loopEnd

originalBB40alteredBB:                            ; preds = %loopEntry
  %338 = load i8**, i8*** %argv.addr, align 8, !dbg !50
  %339 = load i32, i32* %i, align 4, !dbg !52
  %340 = sub i32 %339, -2060928177
  %341 = sub i32 %340, 1
  %342 = add i32 %341, -2060928177
  %_ = sub i32 %339, 1
  %gen = mul i32 %342, 1
  %343 = sub i32 0, %339
  %344 = add i32 0, %343
  %_41 = sub i32 0, %339
  %345 = sub i32 0, 1
  %346 = sub i32 %344, %345
  %gen42 = add i32 %344, 1
  %_43 = shl i32 %339, 1
  %347 = sub i32 0, 1
  %348 = sub i32 %339, %347
  %addalteredBB = add nsw i32 %339, 1, !dbg !53
  %idxpromalteredBB = sext i32 %348 to i64, !dbg !50
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %338, i64 %idxpromalteredBB, !dbg !50
  %349 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !50
  %call5alteredBB = call i32 @atoi(i8* %349), !dbg !54
  %350 = load i32*, i32** %arr, align 8, !dbg !55
  %351 = load i32, i32* %i, align 4, !dbg !56
  %idxprom6alteredBB = sext i32 %351 to i64, !dbg !55
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %350, i64 %idxprom6alteredBB, !dbg !55
  store i32 %call5alteredBB, i32* %arrayidx7alteredBB, align 4, !dbg !57
  store i32 1313007138, i32* %switchVar
  br label %loopEnd

originalBB47alteredBB:                            ; preds = %loopEntry
  %352 = load i32*, i32** %arr, align 8, !dbg !72
  %353 = load i32, i32* %i10, align 4, !dbg !75
  %idxprom15alteredBB = sext i32 %353 to i64, !dbg !72
  %arrayidx16alteredBB = getelementptr inbounds i32, i32* %352, i64 %idxprom15alteredBB, !dbg !72
  %354 = load i32, i32* %arrayidx16alteredBB, align 4, !dbg !72
  %355 = load i32, i32* %min, align 4, !dbg !76
  %cmp17alteredBB = icmp slt i32 %354, %355, !dbg !77
  store i32 -1426054865, i32* %switchVar
  br label %loopEnd

originalBB51alteredBB:                            ; preds = %loopEntry
  %356 = load i32*, i32** %arr, align 8, !dbg !78
  %357 = load i32, i32* %i10, align 4, !dbg !80
  %idxprom20alteredBB = sext i32 %357 to i64, !dbg !78
  %arrayidx21alteredBB = getelementptr inbounds i32, i32* %356, i64 %idxprom20alteredBB, !dbg !78
  %358 = load i32, i32* %arrayidx21alteredBB, align 4, !dbg !78
  store i32 %358, i32* %min, align 4, !dbg !81
  store i32 1023107358, i32* %switchVar
  br label %loopEnd

originalBB55alteredBB:                            ; preds = %loopEntry
  %359 = load i32*, i32** %arr, align 8, !dbg !82
  %360 = load i32, i32* %i10, align 4, !dbg !84
  %idxprom23alteredBB = sext i32 %360 to i64, !dbg !82
  %arrayidx24alteredBB = getelementptr inbounds i32, i32* %359, i64 %idxprom23alteredBB, !dbg !82
  %361 = load i32, i32* %arrayidx24alteredBB, align 4, !dbg !82
  %362 = load i32, i32* %max, align 4, !dbg !85
  %cmp25alteredBB = icmp sgt i32 %361, %362, !dbg !86
  store i32 1403807196, i32* %switchVar
  br label %loopEnd

originalBB59alteredBB:                            ; preds = %loopEntry
  %363 = load i32, i32* %i10, align 4, !dbg !91
  %364 = sub i32 %363, 1344506892
  %365 = sub i32 %364, 1
  %366 = add i32 %365, 1344506892
  %_60 = sub i32 %363, 1
  %gen61 = mul i32 %366, 1
  %367 = sub i32 0, -789572638
  %368 = sub i32 %367, %363
  %369 = add i32 %368, -789572638
  %_62 = sub i32 0, %363
  %370 = sub i32 0, 1
  %371 = sub i32 %369, %370
  %gen63 = add i32 %369, 1
  %_64 = shl i32 %363, 1
  %372 = add i32 0, -956687685
  %373 = sub i32 %372, %363
  %374 = sub i32 %373, -956687685
  %_65 = sub i32 0, %363
  %375 = sub i32 0, 1
  %376 = sub i32 %374, %375
  %gen66 = add i32 %374, 1
  %377 = sub i32 %363, 1708770078
  %378 = sub i32 %377, 1
  %379 = add i32 %378, 1708770078
  %_67 = sub i32 %363, 1
  %gen68 = mul i32 %379, 1
  %380 = sub i32 0, %363
  %381 = add i32 0, %380
  %_69 = sub i32 0, %363
  %382 = sub i32 %381, 208291775
  %383 = add i32 %382, 1
  %384 = add i32 %383, 208291775
  %gen70 = add i32 %381, 1
  %385 = add i32 0, -761978907
  %386 = sub i32 %385, %363
  %387 = sub i32 %386, -761978907
  %_71 = sub i32 0, %363
  %388 = sub i32 0, %387
  %389 = sub i32 0, 1
  %390 = add i32 %388, %389
  %391 = sub i32 0, %390
  %gen72 = add i32 %387, 1
  %392 = sub i32 0, 1
  %393 = add i32 %363, %392
  %_73 = sub i32 %363, 1
  %gen74 = mul i32 %393, 1
  %394 = sub i32 0, -925242421
  %395 = sub i32 %394, %363
  %396 = add i32 %395, -925242421
  %_75 = sub i32 0, %363
  %397 = sub i32 0, %396
  %398 = sub i32 0, 1
  %399 = add i32 %397, %398
  %400 = sub i32 0, %399
  %gen76 = add i32 %396, 1
  %401 = sub i32 %363, -80218182
  %402 = sub i32 %401, 1
  %403 = add i32 %402, -80218182
  %_77 = sub i32 %363, 1
  %gen78 = mul i32 %403, 1
  %404 = sub i32 0, %363
  %405 = sub i32 0, 1
  %406 = add i32 %404, %405
  %407 = sub i32 0, %406
  %inc32alteredBB = add nsw i32 %363, 1, !dbg !91
  store i32 %407, i32* %i10, align 4, !dbg !91
  store i32 -559579361, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB59alteredBB, %originalBB55alteredBB, %originalBB51alteredBB, %originalBB47alteredBB, %originalBB40alteredBB, %originalBB36alteredBB, %originalBBalteredBB, %for.end33, %originalBBpart280, %originalBB59, %for.inc31, %if.end30, %if.then27, %originalBBpart257, %originalBB55, %if.end22, %originalBBpart253, %originalBB51, %if.then19, %originalBBpart249, %originalBB47, %for.body14, %for.cond11, %for.end, %for.inc, %originalBBpart245, %originalBB40, %for.body, %originalBBpart238, %originalBB36, %for.cond, %originalBBpart2, %originalBB, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/range.c", directory: "/CC-Artifact")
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
!29 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 29, type: !7)
!30 = !DILocation(line: 29, column: 9, scope: !14)
!31 = !DILocation(line: 29, column: 13, scope: !14)
!32 = !DILocation(line: 29, column: 18, scope: !14)
!33 = !DILocalVariable(name: "arr", scope: !14, file: !9, line: 30, type: !6)
!34 = !DILocation(line: 30, column: 10, scope: !14)
!35 = !DILocation(line: 30, column: 30, scope: !14)
!36 = !DILocation(line: 30, column: 32, scope: !14)
!37 = !DILocation(line: 30, column: 23, scope: !14)
!38 = !DILocation(line: 30, column: 16, scope: !14)
!39 = !DILocation(line: 31, column: 10, scope: !40)
!40 = distinct !DILexicalBlock(scope: !14, file: !9, line: 31, column: 9)
!41 = !DILocation(line: 32, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !40, file: !9, line: 31, column: 15)
!43 = !DILocalVariable(name: "i", scope: !44, file: !9, line: 35, type: !7)
!44 = distinct !DILexicalBlock(scope: !14, file: !9, line: 35, column: 5)
!45 = !DILocation(line: 35, column: 14, scope: !44)
!46 = !DILocation(line: 35, column: 21, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !9, line: 35, column: 5)
!48 = !DILocation(line: 35, column: 25, scope: !47)
!49 = !DILocation(line: 35, column: 23, scope: !47)
!50 = !DILocation(line: 36, column: 23, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !9, line: 35, column: 33)
!52 = !DILocation(line: 36, column: 28, scope: !51)
!53 = !DILocation(line: 36, column: 30, scope: !51)
!54 = !DILocation(line: 36, column: 18, scope: !51)
!55 = !DILocation(line: 36, column: 9, scope: !51)
!56 = !DILocation(line: 36, column: 13, scope: !51)
!57 = !DILocation(line: 36, column: 16, scope: !51)
!58 = !DILocation(line: 35, column: 28, scope: !47)
!59 = !DILocalVariable(name: "min", scope: !14, file: !9, line: 39, type: !7)
!60 = !DILocation(line: 39, column: 9, scope: !14)
!61 = !DILocation(line: 39, column: 15, scope: !14)
!62 = !DILocalVariable(name: "max", scope: !14, file: !9, line: 40, type: !7)
!63 = !DILocation(line: 40, column: 9, scope: !14)
!64 = !DILocation(line: 40, column: 15, scope: !14)
!65 = !DILocalVariable(name: "i", scope: !66, file: !9, line: 42, type: !7)
!66 = distinct !DILexicalBlock(scope: !14, file: !9, line: 42, column: 5)
!67 = !DILocation(line: 42, column: 14, scope: !66)
!68 = !DILocation(line: 42, column: 21, scope: !69)
!69 = distinct !DILexicalBlock(scope: !66, file: !9, line: 42, column: 5)
!70 = !DILocation(line: 42, column: 25, scope: !69)
!71 = !DILocation(line: 42, column: 23, scope: !69)
!72 = !DILocation(line: 43, column: 13, scope: !73)
!73 = distinct !DILexicalBlock(scope: !74, file: !9, line: 43, column: 13)
!74 = distinct !DILexicalBlock(scope: !69, file: !9, line: 42, column: 33)
!75 = !DILocation(line: 43, column: 17, scope: !73)
!76 = !DILocation(line: 43, column: 22, scope: !73)
!77 = !DILocation(line: 43, column: 20, scope: !73)
!78 = !DILocation(line: 44, column: 19, scope: !79)
!79 = distinct !DILexicalBlock(scope: !73, file: !9, line: 43, column: 27)
!80 = !DILocation(line: 44, column: 23, scope: !79)
!81 = !DILocation(line: 44, column: 17, scope: !79)
!82 = !DILocation(line: 46, column: 13, scope: !83)
!83 = distinct !DILexicalBlock(scope: !74, file: !9, line: 46, column: 13)
!84 = !DILocation(line: 46, column: 17, scope: !83)
!85 = !DILocation(line: 46, column: 22, scope: !83)
!86 = !DILocation(line: 46, column: 20, scope: !83)
!87 = !DILocation(line: 47, column: 19, scope: !88)
!88 = distinct !DILexicalBlock(scope: !83, file: !9, line: 46, column: 27)
!89 = !DILocation(line: 47, column: 23, scope: !88)
!90 = !DILocation(line: 47, column: 17, scope: !88)
!91 = !DILocation(line: 42, column: 28, scope: !69)
!92 = !DILocalVariable(name: "range", scope: !14, file: !9, line: 51, type: !7)
!93 = !DILocation(line: 51, column: 9, scope: !14)
!94 = !DILocation(line: 51, column: 17, scope: !14)
!95 = !DILocation(line: 51, column: 23, scope: !14)
!96 = !DILocation(line: 51, column: 21, scope: !14)
!97 = !DILocation(line: 52, column: 14, scope: !14)
!98 = !DILocation(line: 52, column: 12, scope: !14)
!99 = !DILocation(line: 54, column: 10, scope: !14)
!100 = !DILocation(line: 54, column: 5, scope: !14)
!101 = !DILocation(line: 56, column: 5, scope: !14)
!102 = !DILocation(line: 58, column: 5, scope: !14)
!103 = !DILocation(line: 59, column: 1, scope: !14)

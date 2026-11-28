; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp18.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %total = alloca i32, align 4
  %i = alloca i32, align 4
  %current_max = alloca i32, align 4
  %current_min = alloca i32, align 4
  %j = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1403219136, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar59 = load i32, i32* %switchVar
  switch i32 %switchVar59, label %switchDefault [
    i32 -1403219136, label %first
    i32 1451750826, label %if.then
    i32 411959456, label %if.end
    i32 1363499846, label %originalBB
    i32 1130463284, label %originalBBpart2
    i32 -2039733184, label %for.cond
    i32 395541520, label %for.body
    i32 213300325, label %originalBB29
    i32 -1913363255, label %originalBBpart231
    i32 385332749, label %for.cond5
    i32 536798558, label %for.body7
    i32 153866845, label %if.then12
    i32 -225265533, label %originalBB33
    i32 -576569328, label %originalBBpart235
    i32 1194271723, label %if.end13
    i32 -1103911694, label %if.then15
    i32 1614478814, label %if.end16
    i32 133895760, label %originalBB37
    i32 -1285467475, label %originalBBpart243
    i32 813733367, label %if.then19
    i32 1806033133, label %if.end20
    i32 1740469038, label %originalBB45
    i32 -1669235916, label %originalBBpart247
    i32 -662895300, label %for.inc
    i32 -470819551, label %originalBB49
    i32 -2125573631, label %originalBBpart253
    i32 -2074812712, label %for.end
    i32 672615647, label %originalBB55
    i32 123040454, label %originalBBpart257
    i32 1842429142, label %for.inc22
    i32 -29829294, label %for.end24
    i32 -1468672194, label %return
    i32 -897008280, label %originalBBalteredBB
    i32 -1276848907, label %originalBB29alteredBB
    i32 -282364767, label %originalBB33alteredBB
    i32 1109839875, label %originalBB37alteredBB
    i32 1573730383, label %originalBB45alteredBB
    i32 1376962338, label %originalBB49alteredBB
    i32 -368160824, label %originalBB55alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 1451750826, i32 411959456
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1468672194, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, -1609845878
  %5 = sub i32 %4, 1
  %6 = add i32 %5, -1609845878
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 1363499846, i32 -897008280
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %17 = load i32, i32* %argc.addr, align 4, !dbg !29
  %18 = sub i32 %17, 1256939136
  %19 = sub i32 %18, 1
  %20 = add i32 %19, 1256939136
  %sub = sub nsw i32 %17, 1, !dbg !30
  store i32 %20, i32* %n, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %total, metadata !31, metadata !DIExpression()), !dbg !32
  store i32 0, i32* %total, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !33, metadata !DIExpression()), !dbg !35
  store i32 1, i32* %i, align 4, !dbg !35
  %21 = load i32, i32* @x
  %22 = load i32, i32* @y
  %23 = sub i32 0, 1
  %24 = add i32 %21, %23
  %25 = sub i32 %21, 1
  %26 = mul i32 %21, %24
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %22, 10
  %30 = xor i1 %28, true
  %31 = xor i1 %29, true
  %32 = xor i1 true, true
  %33 = and i1 %30, true
  %34 = and i1 %28, %32
  %35 = and i1 %31, true
  %36 = and i1 %29, %32
  %37 = or i1 %33, %34
  %38 = or i1 %35, %36
  %39 = xor i1 %37, %38
  %40 = or i1 %30, %31
  %41 = xor i1 %40, true
  %42 = or i1 true, %32
  %43 = and i1 %41, %42
  %44 = or i1 %39, %43
  %45 = or i1 %28, %29
  %46 = select i1 %44, i32 1130463284, i32 -897008280
  store i32 %46, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -2039733184, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %47 = load i32, i32* %i, align 4, !dbg !36
  %48 = load i32, i32* %n, align 4, !dbg !38
  %cmp1 = icmp sle i32 %47, %48, !dbg !39
  %49 = select i1 %cmp1, i32 395541520, i32 -29829294
  store i32 %49, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %current_max, metadata !40, metadata !DIExpression()), !dbg !42
  %50 = load i32, i32* @x
  %51 = load i32, i32* @y
  %52 = sub i32 0, 1
  %53 = add i32 %50, %52
  %54 = sub i32 %50, 1
  %55 = mul i32 %50, %53
  %56 = urem i32 %55, 2
  %57 = icmp eq i32 %56, 0
  %58 = icmp slt i32 %51, 10
  %59 = and i1 %57, %58
  %60 = xor i1 %57, %58
  %61 = or i1 %59, %60
  %62 = or i1 %57, %58
  %63 = select i1 %61, i32 213300325, i32 -1276848907
  store i32 %63, i32* %switchVar
  br label %loopEnd

originalBB29:                                     ; preds = %loopEntry
  %64 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %65 = load i32, i32* %i, align 4, !dbg !44
  %idxprom = sext i32 %65 to i64, !dbg !43
  %arrayidx = getelementptr inbounds i8*, i8** %64, i64 %idxprom, !dbg !43
  %66 = load i8*, i8** %arrayidx, align 8, !dbg !43
  %call = call i32 @atoi(i8* %66), !dbg !45
  store i32 %call, i32* %current_max, align 4, !dbg !42
  call void @llvm.dbg.declare(metadata i32* %current_min, metadata !46, metadata !DIExpression()), !dbg !47
  %67 = load i8**, i8*** %argv.addr, align 8, !dbg !48
  %68 = load i32, i32* %i, align 4, !dbg !49
  %idxprom2 = sext i32 %68 to i64, !dbg !48
  %arrayidx3 = getelementptr inbounds i8*, i8** %67, i64 %idxprom2, !dbg !48
  %69 = load i8*, i8** %arrayidx3, align 8, !dbg !48
  %call4 = call i32 @atoi(i8* %69), !dbg !50
  store i32 %call4, i32* %current_min, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata i32* %j, metadata !51, metadata !DIExpression()), !dbg !53
  %70 = load i32, i32* %i, align 4, !dbg !54
  store i32 %70, i32* %j, align 4, !dbg !53
  %71 = load i32, i32* @x
  %72 = load i32, i32* @y
  %73 = add i32 %71, -478792164
  %74 = sub i32 %73, 1
  %75 = sub i32 %74, -478792164
  %76 = sub i32 %71, 1
  %77 = mul i32 %71, %75
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %72, 10
  %81 = xor i1 %79, true
  %82 = xor i1 %80, true
  %83 = xor i1 true, true
  %84 = and i1 %81, true
  %85 = and i1 %79, %83
  %86 = and i1 %82, true
  %87 = and i1 %80, %83
  %88 = or i1 %84, %85
  %89 = or i1 %86, %87
  %90 = xor i1 %88, %89
  %91 = or i1 %81, %82
  %92 = xor i1 %91, true
  %93 = or i1 true, %83
  %94 = and i1 %92, %93
  %95 = or i1 %90, %94
  %96 = or i1 %79, %80
  %97 = select i1 %95, i32 -1913363255, i32 -1276848907
  store i32 %97, i32* %switchVar
  br label %loopEnd

originalBBpart231:                                ; preds = %loopEntry
  store i32 385332749, i32* %switchVar
  br label %loopEnd

for.cond5:                                        ; preds = %loopEntry
  %98 = load i32, i32* %j, align 4, !dbg !55
  %99 = load i32, i32* %n, align 4, !dbg !57
  %cmp6 = icmp sle i32 %98, %99, !dbg !58
  %100 = select i1 %cmp6, i32 536798558, i32 -2074812712
  store i32 %100, i32* %switchVar
  br label %loopEnd

for.body7:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !59, metadata !DIExpression()), !dbg !61
  %101 = load i8**, i8*** %argv.addr, align 8, !dbg !62
  %102 = load i32, i32* %j, align 4, !dbg !63
  %idxprom8 = sext i32 %102 to i64, !dbg !62
  %arrayidx9 = getelementptr inbounds i8*, i8** %101, i64 %idxprom8, !dbg !62
  %103 = load i8*, i8** %arrayidx9, align 8, !dbg !62
  %call10 = call i32 @atoi(i8* %103), !dbg !64
  store i32 %call10, i32* %value, align 4, !dbg !61
  %104 = load i32, i32* %value, align 4, !dbg !65
  %105 = load i32, i32* %current_max, align 4, !dbg !67
  %cmp11 = icmp sgt i32 %104, %105, !dbg !68
  %106 = select i1 %cmp11, i32 153866845, i32 1194271723
  store i32 %106, i32* %switchVar
  br label %loopEnd

if.then12:                                        ; preds = %loopEntry
  %107 = load i32, i32* @x
  %108 = load i32, i32* @y
  %109 = sub i32 0, 1
  %110 = add i32 %107, %109
  %111 = sub i32 %107, 1
  %112 = mul i32 %107, %110
  %113 = urem i32 %112, 2
  %114 = icmp eq i32 %113, 0
  %115 = icmp slt i32 %108, 10
  %116 = and i1 %114, %115
  %117 = xor i1 %114, %115
  %118 = or i1 %116, %117
  %119 = or i1 %114, %115
  %120 = select i1 %118, i32 -225265533, i32 -282364767
  store i32 %120, i32* %switchVar
  br label %loopEnd

originalBB33:                                     ; preds = %loopEntry
  %121 = load i32, i32* %value, align 4, !dbg !69
  store i32 %121, i32* %current_max, align 4, !dbg !71
  %122 = load i32, i32* @x
  %123 = load i32, i32* @y
  %124 = add i32 %122, 1333227719
  %125 = sub i32 %124, 1
  %126 = sub i32 %125, 1333227719
  %127 = sub i32 %122, 1
  %128 = mul i32 %122, %126
  %129 = urem i32 %128, 2
  %130 = icmp eq i32 %129, 0
  %131 = icmp slt i32 %123, 10
  %132 = and i1 %130, %131
  %133 = xor i1 %130, %131
  %134 = or i1 %132, %133
  %135 = or i1 %130, %131
  %136 = select i1 %134, i32 -576569328, i32 -282364767
  store i32 %136, i32* %switchVar
  br label %loopEnd

originalBBpart235:                                ; preds = %loopEntry
  store i32 1194271723, i32* %switchVar
  br label %loopEnd

if.end13:                                         ; preds = %loopEntry
  %137 = load i32, i32* %value, align 4, !dbg !72
  %138 = load i32, i32* %current_min, align 4, !dbg !74
  %cmp14 = icmp slt i32 %137, %138, !dbg !75
  %139 = select i1 %cmp14, i32 -1103911694, i32 1614478814
  store i32 %139, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %140 = load i32, i32* %value, align 4, !dbg !76
  store i32 %140, i32* %current_min, align 4, !dbg !78
  store i32 1614478814, i32* %switchVar
  br label %loopEnd

if.end16:                                         ; preds = %loopEntry
  %141 = load i32, i32* @x
  %142 = load i32, i32* @y
  %143 = sub i32 0, 1
  %144 = add i32 %141, %143
  %145 = sub i32 %141, 1
  %146 = mul i32 %141, %144
  %147 = urem i32 %146, 2
  %148 = icmp eq i32 %147, 0
  %149 = icmp slt i32 %142, 10
  %150 = xor i1 %148, true
  %151 = xor i1 %149, true
  %152 = xor i1 false, true
  %153 = and i1 %150, false
  %154 = and i1 %148, %152
  %155 = and i1 %151, false
  %156 = and i1 %149, %152
  %157 = or i1 %153, %154
  %158 = or i1 %155, %156
  %159 = xor i1 %157, %158
  %160 = or i1 %150, %151
  %161 = xor i1 %160, true
  %162 = or i1 false, %152
  %163 = and i1 %161, %162
  %164 = or i1 %159, %163
  %165 = or i1 %148, %149
  %166 = select i1 %164, i32 133895760, i32 1109839875
  store i32 %166, i32* %switchVar
  br label %loopEnd

originalBB37:                                     ; preds = %loopEntry
  %167 = load i32, i32* %current_max, align 4, !dbg !79
  %168 = load i32, i32* %current_min, align 4, !dbg !81
  %169 = sub i32 %167, -1645451443
  %170 = sub i32 %169, %168
  %171 = add i32 %170, -1645451443
  %sub17 = sub nsw i32 %167, %168, !dbg !82
  %cmp18 = icmp sle i32 %171, 5, !dbg !83
  store i1 %cmp18, i1* %cmp18.reg2mem
  %172 = load i32, i32* @x
  %173 = load i32, i32* @y
  %174 = add i32 %172, 227336556
  %175 = sub i32 %174, 1
  %176 = sub i32 %175, 227336556
  %177 = sub i32 %172, 1
  %178 = mul i32 %172, %176
  %179 = urem i32 %178, 2
  %180 = icmp eq i32 %179, 0
  %181 = icmp slt i32 %173, 10
  %182 = xor i1 %180, true
  %183 = xor i1 %181, true
  %184 = xor i1 false, true
  %185 = and i1 %182, false
  %186 = and i1 %180, %184
  %187 = and i1 %183, false
  %188 = and i1 %181, %184
  %189 = or i1 %185, %186
  %190 = or i1 %187, %188
  %191 = xor i1 %189, %190
  %192 = or i1 %182, %183
  %193 = xor i1 %192, true
  %194 = or i1 false, %184
  %195 = and i1 %193, %194
  %196 = or i1 %191, %195
  %197 = or i1 %180, %181
  %198 = select i1 %196, i32 -1285467475, i32 1109839875
  store i32 %198, i32* %switchVar
  br label %loopEnd

originalBBpart243:                                ; preds = %loopEntry
  %cmp18.reload = load volatile i1, i1* %cmp18.reg2mem
  %199 = select i1 %cmp18.reload, i32 813733367, i32 1806033133
  store i32 %199, i32* %switchVar
  br label %loopEnd

if.then19:                                        ; preds = %loopEntry
  %200 = load i32, i32* %total, align 4, !dbg !84
  %201 = sub i32 0, %200
  %202 = sub i32 0, 1
  %203 = add i32 %201, %202
  %204 = sub i32 0, %203
  %inc = add nsw i32 %200, 1, !dbg !84
  store i32 %204, i32* %total, align 4, !dbg !84
  store i32 1806033133, i32* %switchVar
  br label %loopEnd

if.end20:                                         ; preds = %loopEntry
  %205 = load i32, i32* @x
  %206 = load i32, i32* @y
  %207 = sub i32 %205, -332422481
  %208 = sub i32 %207, 1
  %209 = add i32 %208, -332422481
  %210 = sub i32 %205, 1
  %211 = mul i32 %205, %209
  %212 = urem i32 %211, 2
  %213 = icmp eq i32 %212, 0
  %214 = icmp slt i32 %206, 10
  %215 = and i1 %213, %214
  %216 = xor i1 %213, %214
  %217 = or i1 %215, %216
  %218 = or i1 %213, %214
  %219 = select i1 %217, i32 1740469038, i32 1573730383
  store i32 %219, i32* %switchVar
  br label %loopEnd

originalBB45:                                     ; preds = %loopEntry
  %220 = load i32, i32* @x
  %221 = load i32, i32* @y
  %222 = sub i32 %220, 1226961618
  %223 = sub i32 %222, 1
  %224 = add i32 %223, 1226961618
  %225 = sub i32 %220, 1
  %226 = mul i32 %220, %224
  %227 = urem i32 %226, 2
  %228 = icmp eq i32 %227, 0
  %229 = icmp slt i32 %221, 10
  %230 = and i1 %228, %229
  %231 = xor i1 %228, %229
  %232 = or i1 %230, %231
  %233 = or i1 %228, %229
  %234 = select i1 %232, i32 -1669235916, i32 1573730383
  store i32 %234, i32* %switchVar
  br label %loopEnd

originalBBpart247:                                ; preds = %loopEntry
  store i32 -662895300, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %235 = load i32, i32* @x
  %236 = load i32, i32* @y
  %237 = add i32 %235, -1771316670
  %238 = sub i32 %237, 1
  %239 = sub i32 %238, -1771316670
  %240 = sub i32 %235, 1
  %241 = mul i32 %235, %239
  %242 = urem i32 %241, 2
  %243 = icmp eq i32 %242, 0
  %244 = icmp slt i32 %236, 10
  %245 = and i1 %243, %244
  %246 = xor i1 %243, %244
  %247 = or i1 %245, %246
  %248 = or i1 %243, %244
  %249 = select i1 %247, i32 -470819551, i32 1376962338
  store i32 %249, i32* %switchVar
  br label %loopEnd

originalBB49:                                     ; preds = %loopEntry
  %250 = load i32, i32* %j, align 4, !dbg !86
  %251 = sub i32 0, %250
  %252 = sub i32 0, 1
  %253 = add i32 %251, %252
  %254 = sub i32 0, %253
  %inc21 = add nsw i32 %250, 1, !dbg !86
  store i32 %254, i32* %j, align 4, !dbg !86
  %255 = load i32, i32* @x
  %256 = load i32, i32* @y
  %257 = sub i32 0, 1
  %258 = add i32 %255, %257
  %259 = sub i32 %255, 1
  %260 = mul i32 %255, %258
  %261 = urem i32 %260, 2
  %262 = icmp eq i32 %261, 0
  %263 = icmp slt i32 %256, 10
  %264 = and i1 %262, %263
  %265 = xor i1 %262, %263
  %266 = or i1 %264, %265
  %267 = or i1 %262, %263
  %268 = select i1 %266, i32 -2125573631, i32 1376962338
  store i32 %268, i32* %switchVar
  br label %loopEnd

originalBBpart253:                                ; preds = %loopEntry
  store i32 385332749, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %269 = load i32, i32* @x
  %270 = load i32, i32* @y
  %271 = sub i32 %269, -1740747574
  %272 = sub i32 %271, 1
  %273 = add i32 %272, -1740747574
  %274 = sub i32 %269, 1
  %275 = mul i32 %269, %273
  %276 = urem i32 %275, 2
  %277 = icmp eq i32 %276, 0
  %278 = icmp slt i32 %270, 10
  %279 = and i1 %277, %278
  %280 = xor i1 %277, %278
  %281 = or i1 %279, %280
  %282 = or i1 %277, %278
  %283 = select i1 %281, i32 672615647, i32 -368160824
  store i32 %283, i32* %switchVar
  br label %loopEnd

originalBB55:                                     ; preds = %loopEntry
  %284 = load i32, i32* @x
  %285 = load i32, i32* @y
  %286 = sub i32 0, 1
  %287 = add i32 %284, %286
  %288 = sub i32 %284, 1
  %289 = mul i32 %284, %287
  %290 = urem i32 %289, 2
  %291 = icmp eq i32 %290, 0
  %292 = icmp slt i32 %285, 10
  %293 = and i1 %291, %292
  %294 = xor i1 %291, %292
  %295 = or i1 %293, %294
  %296 = or i1 %291, %292
  %297 = select i1 %295, i32 123040454, i32 -368160824
  store i32 %297, i32* %switchVar
  br label %loopEnd

originalBBpart257:                                ; preds = %loopEntry
  store i32 1842429142, i32* %switchVar
  br label %loopEnd

for.inc22:                                        ; preds = %loopEntry
  %298 = load i32, i32* %i, align 4, !dbg !87
  %299 = sub i32 %298, -1711552577
  %300 = add i32 %299, 1
  %301 = add i32 %300, -1711552577
  %inc23 = add nsw i32 %298, 1, !dbg !87
  store i32 %301, i32* %i, align 4, !dbg !87
  store i32 -2039733184, i32* %switchVar
  br label %loopEnd

for.end24:                                        ; preds = %loopEntry
  %302 = load i32, i32* %total, align 4, !dbg !88
  store i32 %302, i32* @result, align 4, !dbg !89
  %call25 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !90
  store i32 0, i32* %retval, align 4, !dbg !91
  store i32 -1468672194, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %303 = load i32, i32* %retval, align 4, !dbg !92
  ret i32 %303, !dbg !92

originalBBalteredBB:                              ; preds = %loopEntry
  %304 = load i32, i32* %argc.addr, align 4, !dbg !29
  %305 = sub i32 0, 1
  %306 = add i32 %304, %305
  %_ = sub i32 %304, 1
  %gen = mul i32 %306, 1
  %_26 = shl i32 %304, 1
  %307 = sub i32 0, %304
  %308 = add i32 0, %307
  %_27 = sub i32 0, %304
  %309 = sub i32 0, 1
  %310 = sub i32 %308, %309
  %gen28 = add i32 %308, 1
  %311 = sub i32 %304, 1086071071
  %312 = sub i32 %311, 1
  %313 = add i32 %312, 1086071071
  %subalteredBB = sub nsw i32 %304, 1, !dbg !30
  store i32 %313, i32* %n, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !93, metadata !DIExpression()), !dbg !32
  store i32 0, i32* %total, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata !4, metadata !99, metadata !DIExpression()), !dbg !35
  store i32 1, i32* %i, align 4, !dbg !35
  store i32 1363499846, i32* %switchVar
  br label %loopEnd

originalBB29alteredBB:                            ; preds = %loopEntry
  %314 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %315 = load i32, i32* %i, align 4, !dbg !44
  %idxpromalteredBB = sext i32 %315 to i64, !dbg !43
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %314, i64 %idxpromalteredBB, !dbg !43
  %316 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !43
  %callalteredBB = call i32 @atoi(i8* %316), !dbg !45
  store i32 %callalteredBB, i32* %current_max, align 4, !dbg !42
  call void @llvm.dbg.declare(metadata !4, metadata !101, metadata !DIExpression()), !dbg !47
  %317 = load i8**, i8*** %argv.addr, align 8, !dbg !48
  %318 = load i32, i32* %i, align 4, !dbg !49
  %idxprom2alteredBB = sext i32 %318 to i64, !dbg !48
  %arrayidx3alteredBB = getelementptr inbounds i8*, i8** %317, i64 %idxprom2alteredBB, !dbg !48
  %319 = load i8*, i8** %arrayidx3alteredBB, align 8, !dbg !48
  %call4alteredBB = call i32 @atoi(i8* %319), !dbg !50
  store i32 %call4alteredBB, i32* %current_min, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata !4, metadata !110, metadata !DIExpression()), !dbg !53
  %320 = load i32, i32* %i, align 4, !dbg !54
  store i32 %320, i32* %j, align 4, !dbg !53
  store i32 213300325, i32* %switchVar
  br label %loopEnd

originalBB33alteredBB:                            ; preds = %loopEntry
  %321 = load i32, i32* %value, align 4, !dbg !69
  store i32 %321, i32* %current_max, align 4, !dbg !71
  store i32 -225265533, i32* %switchVar
  br label %loopEnd

originalBB37alteredBB:                            ; preds = %loopEntry
  %322 = load i32, i32* %current_max, align 4, !dbg !79
  %323 = load i32, i32* %current_min, align 4, !dbg !81
  %324 = sub i32 0, %323
  %325 = add i32 %322, %324
  %_38 = sub i32 %322, %323
  %gen39 = mul i32 %325, %323
  %326 = add i32 0, -325506663
  %327 = sub i32 %326, %322
  %328 = sub i32 %327, -325506663
  %_40 = sub i32 0, %322
  %329 = sub i32 %328, -1827904459
  %330 = add i32 %329, %323
  %331 = add i32 %330, -1827904459
  %gen41 = add i32 %328, %323
  %332 = add i32 %322, 1086448644
  %333 = sub i32 %332, %323
  %334 = sub i32 %333, 1086448644
  %sub17alteredBB = sub nsw i32 %322, %323, !dbg !82
  %cmp18alteredBB = icmp sle i32 %334, 5, !dbg !83
  store i32 133895760, i32* %switchVar
  br label %loopEnd

originalBB45alteredBB:                            ; preds = %loopEntry
  store i32 1740469038, i32* %switchVar
  br label %loopEnd

originalBB49alteredBB:                            ; preds = %loopEntry
  %335 = load i32, i32* %j, align 4, !dbg !86
  %336 = sub i32 %335, -1116408003
  %337 = sub i32 %336, 1
  %338 = add i32 %337, -1116408003
  %_50 = sub i32 %335, 1
  %gen51 = mul i32 %338, 1
  %339 = add i32 %335, -1426644054
  %340 = add i32 %339, 1
  %341 = sub i32 %340, -1426644054
  %inc21alteredBB = add nsw i32 %335, 1, !dbg !86
  store i32 %341, i32* %j, align 4, !dbg !86
  store i32 -470819551, i32* %switchVar
  br label %loopEnd

originalBB55alteredBB:                            ; preds = %loopEntry
  store i32 672615647, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB55alteredBB, %originalBB49alteredBB, %originalBB45alteredBB, %originalBB37alteredBB, %originalBB33alteredBB, %originalBB29alteredBB, %originalBBalteredBB, %for.end24, %for.inc22, %originalBBpart257, %originalBB55, %for.end, %originalBBpart253, %originalBB49, %for.inc, %originalBBpart247, %originalBB45, %if.end20, %if.then19, %originalBBpart243, %originalBB37, %if.end16, %if.then15, %if.end13, %originalBBpart235, %originalBB33, %if.then12, %for.body7, %for.cond5, %originalBBpart231, %originalBB29, %for.body, %for.cond, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!19 = !DILocation(line: 26, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 26, type: !15)
!21 = !DILocation(line: 26, column: 26, scope: !12)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 14, scope: !23)
!25 = !DILocation(line: 28, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 20)
!27 = !DILocalVariable(name: "n", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocation(line: 31, column: 13, scope: !12)
!30 = !DILocation(line: 31, column: 18, scope: !12)
!31 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 32, type: !7)
!32 = !DILocation(line: 32, column: 9, scope: !12)
!33 = !DILocalVariable(name: "i", scope: !34, file: !6, line: 34, type: !7)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!35 = !DILocation(line: 34, column: 14, scope: !34)
!36 = !DILocation(line: 34, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !6, line: 34, column: 5)
!38 = !DILocation(line: 34, column: 26, scope: !37)
!39 = !DILocation(line: 34, column: 23, scope: !37)
!40 = !DILocalVariable(name: "current_max", scope: !41, file: !6, line: 35, type: !7)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 34, column: 34)
!42 = !DILocation(line: 35, column: 13, scope: !41)
!43 = !DILocation(line: 35, column: 32, scope: !41)
!44 = !DILocation(line: 35, column: 37, scope: !41)
!45 = !DILocation(line: 35, column: 27, scope: !41)
!46 = !DILocalVariable(name: "current_min", scope: !41, file: !6, line: 36, type: !7)
!47 = !DILocation(line: 36, column: 13, scope: !41)
!48 = !DILocation(line: 36, column: 32, scope: !41)
!49 = !DILocation(line: 36, column: 37, scope: !41)
!50 = !DILocation(line: 36, column: 27, scope: !41)
!51 = !DILocalVariable(name: "j", scope: !52, file: !6, line: 37, type: !7)
!52 = distinct !DILexicalBlock(scope: !41, file: !6, line: 37, column: 9)
!53 = !DILocation(line: 37, column: 18, scope: !52)
!54 = !DILocation(line: 37, column: 22, scope: !52)
!55 = !DILocation(line: 37, column: 25, scope: !56)
!56 = distinct !DILexicalBlock(scope: !52, file: !6, line: 37, column: 9)
!57 = !DILocation(line: 37, column: 30, scope: !56)
!58 = !DILocation(line: 37, column: 27, scope: !56)
!59 = !DILocalVariable(name: "value", scope: !60, file: !6, line: 38, type: !7)
!60 = distinct !DILexicalBlock(scope: !56, file: !6, line: 37, column: 38)
!61 = !DILocation(line: 38, column: 17, scope: !60)
!62 = !DILocation(line: 38, column: 30, scope: !60)
!63 = !DILocation(line: 38, column: 35, scope: !60)
!64 = !DILocation(line: 38, column: 25, scope: !60)
!65 = !DILocation(line: 39, column: 17, scope: !66)
!66 = distinct !DILexicalBlock(scope: !60, file: !6, line: 39, column: 17)
!67 = !DILocation(line: 39, column: 25, scope: !66)
!68 = !DILocation(line: 39, column: 23, scope: !66)
!69 = !DILocation(line: 40, column: 31, scope: !70)
!70 = distinct !DILexicalBlock(scope: !66, file: !6, line: 39, column: 38)
!71 = !DILocation(line: 40, column: 29, scope: !70)
!72 = !DILocation(line: 42, column: 17, scope: !73)
!73 = distinct !DILexicalBlock(scope: !60, file: !6, line: 42, column: 17)
!74 = !DILocation(line: 42, column: 25, scope: !73)
!75 = !DILocation(line: 42, column: 23, scope: !73)
!76 = !DILocation(line: 43, column: 31, scope: !77)
!77 = distinct !DILexicalBlock(scope: !73, file: !6, line: 42, column: 38)
!78 = !DILocation(line: 43, column: 29, scope: !77)
!79 = !DILocation(line: 45, column: 17, scope: !80)
!80 = distinct !DILexicalBlock(scope: !60, file: !6, line: 45, column: 17)
!81 = !DILocation(line: 45, column: 31, scope: !80)
!82 = !DILocation(line: 45, column: 29, scope: !80)
!83 = !DILocation(line: 45, column: 43, scope: !80)
!84 = !DILocation(line: 46, column: 22, scope: !85)
!85 = distinct !DILexicalBlock(scope: !80, file: !6, line: 45, column: 49)
!86 = !DILocation(line: 37, column: 34, scope: !56)
!87 = !DILocation(line: 34, column: 30, scope: !37)
!88 = !DILocation(line: 52, column: 14, scope: !12)
!89 = !DILocation(line: 52, column: 12, scope: !12)
!90 = !DILocation(line: 54, column: 5, scope: !12)
!91 = !DILocation(line: 56, column: 5, scope: !12)
!92 = !DILocation(line: 57, column: 1, scope: !12)
!93 = !DILocalVariable(name: "total", scope: !94, file: !6, line: 32, type: !7)
!94 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !95, retainedNodes: !4)
!95 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !96, splitDebugInlining: false, nameTableKind: None)
!96 = !{!97}
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(name: "result", scope: !95, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!99 = !DILocalVariable(name: "i", scope: !100, file: !6, line: 34, type: !7)
!100 = distinct !DILexicalBlock(scope: !94, file: !6, line: 34, column: 5)
!101 = !DILocalVariable(name: "current_min", scope: !102, file: !6, line: 36, type: !7)
!102 = distinct !DILexicalBlock(scope: !103, file: !6, line: 34, column: 34)
!103 = distinct !DILexicalBlock(scope: !104, file: !6, line: 34, column: 5)
!104 = distinct !DILexicalBlock(scope: !105, file: !6, line: 34, column: 5)
!105 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !106, retainedNodes: !4)
!106 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !107, splitDebugInlining: false, nameTableKind: None)
!107 = !{!108}
!108 = !DIGlobalVariableExpression(var: !109, expr: !DIExpression())
!109 = distinct !DIGlobalVariable(name: "result", scope: !106, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!110 = !DILocalVariable(name: "j", scope: !111, file: !6, line: 37, type: !7)
!111 = distinct !DILexicalBlock(scope: !102, file: !6, line: 37, column: 9)

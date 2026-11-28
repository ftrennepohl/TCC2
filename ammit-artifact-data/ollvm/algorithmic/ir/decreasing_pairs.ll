; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %.reg2mem48 = alloca i32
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
  store i32 -1647517849, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar47 = load i32, i32* %switchVar
  switch i32 %switchVar47, label %switchDefault [
    i32 -1647517849, label %first
    i32 -336861849, label %if.then
    i32 -1628464036, label %if.end
    i32 2095823329, label %if.then1
    i32 -1645020586, label %if.end2
    i32 592570719, label %for.cond
    i32 -456291849, label %originalBB
    i32 589630459, label %originalBBpart2
    i32 -1211804734, label %for.body
    i32 504348468, label %originalBB35
    i32 1157974422, label %originalBBpart237
    i32 -1717563852, label %for.inc
    i32 27750606, label %for.end
    i32 -763428867, label %for.cond9
    i32 454970863, label %for.body12
    i32 791768569, label %for.cond14
    i32 -2124138611, label %for.body17
    i32 1123953253, label %if.then24
    i32 1768735395, label %if.end26
    i32 -1428268019, label %for.inc27
    i32 -110603502, label %for.end29
    i32 1282844016, label %for.inc30
    i32 -1172857766, label %for.end32
    i32 1862945434, label %originalBB39
    i32 -190319240, label %originalBBpart241
    i32 -537677547, label %return
    i32 -796097717, label %originalBB43
    i32 -109004395, label %originalBBpart245
    i32 1040200352, label %originalBBalteredBB
    i32 765234194, label %originalBB35alteredBB
    i32 -27732401, label %originalBB39alteredBB
    i32 -1610024956, label %originalBB43alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !26
  %1 = select i1 %cmp, i32 -336861849, i32 -1628464036
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 -537677547, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !29, metadata !DIExpression()), !dbg !30
  %2 = load i32, i32* %argc.addr, align 4, !dbg !31
  %3 = add i32 %2, -1722710608
  %4 = sub i32 %3, 1
  %5 = sub i32 %4, -1722710608
  %sub = sub nsw i32 %2, 1, !dbg !32
  store i32 %5, i32* %n, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !33, metadata !DIExpression()), !dbg !34
  %6 = load i32, i32* %n, align 4, !dbg !35
  %conv = sext i32 %6 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %7 = bitcast i8* %call to i32*, !dbg !38
  store i32* %7, i32** %arr, align 8, !dbg !34
  %8 = load i32*, i32** %arr, align 8, !dbg !39
  %tobool = icmp ne i32* %8, null, !dbg !39
  %9 = select i1 %tobool, i32 -1645020586, i32 2095823329
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 -537677547, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !43, metadata !DIExpression()), !dbg !45
  store i32 0, i32* %i, align 4, !dbg !45
  store i32 592570719, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %10 = load i32, i32* @x
  %11 = load i32, i32* @y
  %12 = add i32 %10, -989714335
  %13 = sub i32 %12, 1
  %14 = sub i32 %13, -989714335
  %15 = sub i32 %10, 1
  %16 = mul i32 %10, %14
  %17 = urem i32 %16, 2
  %18 = icmp eq i32 %17, 0
  %19 = icmp slt i32 %11, 10
  %20 = xor i1 %18, true
  %21 = xor i1 %19, true
  %22 = xor i1 false, true
  %23 = and i1 %20, false
  %24 = and i1 %18, %22
  %25 = and i1 %21, false
  %26 = and i1 %19, %22
  %27 = or i1 %23, %24
  %28 = or i1 %25, %26
  %29 = xor i1 %27, %28
  %30 = or i1 %20, %21
  %31 = xor i1 %30, true
  %32 = or i1 false, %22
  %33 = and i1 %31, %32
  %34 = or i1 %29, %33
  %35 = or i1 %18, %19
  %36 = select i1 %34, i32 -456291849, i32 1040200352
  store i32 %36, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %37 = load i32, i32* %i, align 4, !dbg !46
  %38 = load i32, i32* %n, align 4, !dbg !48
  %cmp3 = icmp slt i32 %37, %38, !dbg !49
  store i1 %cmp3, i1* %cmp3.reg2mem
  %39 = load i32, i32* @x
  %40 = load i32, i32* @y
  %41 = add i32 %39, -1034750075
  %42 = sub i32 %41, 1
  %43 = sub i32 %42, -1034750075
  %44 = sub i32 %39, 1
  %45 = mul i32 %39, %43
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %40, 10
  %49 = and i1 %47, %48
  %50 = xor i1 %47, %48
  %51 = or i1 %49, %50
  %52 = or i1 %47, %48
  %53 = select i1 %51, i32 589630459, i32 1040200352
  store i32 %53, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %54 = select i1 %cmp3.reload, i32 -1211804734, i32 27750606
  store i32 %54, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %55 = load i32, i32* @x
  %56 = load i32, i32* @y
  %57 = sub i32 %55, 878938483
  %58 = sub i32 %57, 1
  %59 = add i32 %58, 878938483
  %60 = sub i32 %55, 1
  %61 = mul i32 %55, %59
  %62 = urem i32 %61, 2
  %63 = icmp eq i32 %62, 0
  %64 = icmp slt i32 %56, 10
  %65 = xor i1 %63, true
  %66 = xor i1 %64, true
  %67 = xor i1 false, true
  %68 = and i1 %65, false
  %69 = and i1 %63, %67
  %70 = and i1 %66, false
  %71 = and i1 %64, %67
  %72 = or i1 %68, %69
  %73 = or i1 %70, %71
  %74 = xor i1 %72, %73
  %75 = or i1 %65, %66
  %76 = xor i1 %75, true
  %77 = or i1 false, %67
  %78 = and i1 %76, %77
  %79 = or i1 %74, %78
  %80 = or i1 %63, %64
  %81 = select i1 %79, i32 504348468, i32 765234194
  store i32 %81, i32* %switchVar
  br label %loopEnd

originalBB35:                                     ; preds = %loopEntry
  %82 = load i8**, i8*** %argv.addr, align 8, !dbg !50
  %83 = load i32, i32* %i, align 4, !dbg !52
  %84 = sub i32 %83, 1674297246
  %85 = add i32 %84, 1
  %86 = add i32 %85, 1674297246
  %add = add nsw i32 %83, 1, !dbg !53
  %idxprom = sext i32 %86 to i64, !dbg !50
  %arrayidx = getelementptr inbounds i8*, i8** %82, i64 %idxprom, !dbg !50
  %87 = load i8*, i8** %arrayidx, align 8, !dbg !50
  %call5 = call i32 @atoi(i8* %87), !dbg !54
  %88 = load i32*, i32** %arr, align 8, !dbg !55
  %89 = load i32, i32* %i, align 4, !dbg !56
  %idxprom6 = sext i32 %89 to i64, !dbg !55
  %arrayidx7 = getelementptr inbounds i32, i32* %88, i64 %idxprom6, !dbg !55
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !57
  %90 = load i32, i32* @x
  %91 = load i32, i32* @y
  %92 = add i32 %90, -43615310
  %93 = sub i32 %92, 1
  %94 = sub i32 %93, -43615310
  %95 = sub i32 %90, 1
  %96 = mul i32 %90, %94
  %97 = urem i32 %96, 2
  %98 = icmp eq i32 %97, 0
  %99 = icmp slt i32 %91, 10
  %100 = and i1 %98, %99
  %101 = xor i1 %98, %99
  %102 = or i1 %100, %101
  %103 = or i1 %98, %99
  %104 = select i1 %102, i32 1157974422, i32 765234194
  store i32 %104, i32* %switchVar
  br label %loopEnd

originalBBpart237:                                ; preds = %loopEntry
  store i32 -1717563852, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %105 = load i32, i32* %i, align 4, !dbg !58
  %106 = sub i32 0, %105
  %107 = sub i32 0, 1
  %108 = add i32 %106, %107
  %109 = sub i32 0, %108
  %inc = add nsw i32 %105, 1, !dbg !58
  store i32 %109, i32* %i, align 4, !dbg !58
  store i32 592570719, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i64* %count, metadata !59, metadata !DIExpression()), !dbg !61
  store i64 0, i64* %count, align 8, !dbg !61
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !62, metadata !DIExpression()), !dbg !64
  store i32 0, i32* %i8, align 4, !dbg !64
  store i32 -763428867, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %110 = load i32, i32* %i8, align 4, !dbg !65
  %111 = load i32, i32* %n, align 4, !dbg !67
  %cmp10 = icmp slt i32 %110, %111, !dbg !68
  %112 = select i1 %cmp10, i32 454970863, i32 -1172857766
  store i32 %112, i32* %switchVar
  br label %loopEnd

for.body12:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !69, metadata !DIExpression()), !dbg !72
  %113 = load i32, i32* %i8, align 4, !dbg !73
  %114 = sub i32 0, %113
  %115 = sub i32 0, 1
  %116 = add i32 %114, %115
  %117 = sub i32 0, %116
  %add13 = add nsw i32 %113, 1, !dbg !74
  store i32 %117, i32* %j, align 4, !dbg !72
  store i32 791768569, i32* %switchVar
  br label %loopEnd

for.cond14:                                       ; preds = %loopEntry
  %118 = load i32, i32* %j, align 4, !dbg !75
  %119 = load i32, i32* %n, align 4, !dbg !77
  %cmp15 = icmp slt i32 %118, %119, !dbg !78
  %120 = select i1 %cmp15, i32 -2124138611, i32 -110603502
  store i32 %120, i32* %switchVar
  br label %loopEnd

for.body17:                                       ; preds = %loopEntry
  %121 = load i32*, i32** %arr, align 8, !dbg !79
  %122 = load i32, i32* %i8, align 4, !dbg !82
  %idxprom18 = sext i32 %122 to i64, !dbg !79
  %arrayidx19 = getelementptr inbounds i32, i32* %121, i64 %idxprom18, !dbg !79
  %123 = load i32, i32* %arrayidx19, align 4, !dbg !79
  %124 = load i32*, i32** %arr, align 8, !dbg !83
  %125 = load i32, i32* %j, align 4, !dbg !84
  %idxprom20 = sext i32 %125 to i64, !dbg !83
  %arrayidx21 = getelementptr inbounds i32, i32* %124, i64 %idxprom20, !dbg !83
  %126 = load i32, i32* %arrayidx21, align 4, !dbg !83
  %cmp22 = icmp sgt i32 %123, %126, !dbg !85
  %127 = select i1 %cmp22, i32 1123953253, i32 1768735395
  store i32 %127, i32* %switchVar
  br label %loopEnd

if.then24:                                        ; preds = %loopEntry
  %128 = load i64, i64* %count, align 8, !dbg !86
  %129 = add i64 %128, -2403234652143156168
  %130 = add i64 %129, 1
  %131 = sub i64 %130, -2403234652143156168
  %inc25 = add nsw i64 %128, 1, !dbg !86
  store i64 %131, i64* %count, align 8, !dbg !86
  store i32 1768735395, i32* %switchVar
  br label %loopEnd

if.end26:                                         ; preds = %loopEntry
  store i32 -1428268019, i32* %switchVar
  br label %loopEnd

for.inc27:                                        ; preds = %loopEntry
  %132 = load i32, i32* %j, align 4, !dbg !88
  %133 = sub i32 0, 1
  %134 = sub i32 %132, %133
  %inc28 = add nsw i32 %132, 1, !dbg !88
  store i32 %134, i32* %j, align 4, !dbg !88
  store i32 791768569, i32* %switchVar
  br label %loopEnd

for.end29:                                        ; preds = %loopEntry
  store i32 1282844016, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %135 = load i32, i32* %i8, align 4, !dbg !89
  %136 = add i32 %135, -1195090744
  %137 = add i32 %136, 1
  %138 = sub i32 %137, -1195090744
  %inc31 = add nsw i32 %135, 1, !dbg !89
  store i32 %138, i32* %i8, align 4, !dbg !89
  store i32 -763428867, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  %139 = load i32, i32* @x
  %140 = load i32, i32* @y
  %141 = sub i32 %139, -506772
  %142 = sub i32 %141, 1
  %143 = add i32 %142, -506772
  %144 = sub i32 %139, 1
  %145 = mul i32 %139, %143
  %146 = urem i32 %145, 2
  %147 = icmp eq i32 %146, 0
  %148 = icmp slt i32 %140, 10
  %149 = xor i1 %147, true
  %150 = xor i1 %148, true
  %151 = xor i1 true, true
  %152 = and i1 %149, true
  %153 = and i1 %147, %151
  %154 = and i1 %150, true
  %155 = and i1 %148, %151
  %156 = or i1 %152, %153
  %157 = or i1 %154, %155
  %158 = xor i1 %156, %157
  %159 = or i1 %149, %150
  %160 = xor i1 %159, true
  %161 = or i1 true, %151
  %162 = and i1 %160, %161
  %163 = or i1 %158, %162
  %164 = or i1 %147, %148
  %165 = select i1 %163, i32 1862945434, i32 -27732401
  store i32 %165, i32* %switchVar
  br label %loopEnd

originalBB39:                                     ; preds = %loopEntry
  %166 = load i64, i64* %count, align 8, !dbg !90
  %conv33 = trunc i64 %166 to i32, !dbg !91
  store i32 %conv33, i32* @result, align 4, !dbg !92
  %167 = load i32*, i32** %arr, align 8, !dbg !93
  %168 = bitcast i32* %167 to i8*, !dbg !93
  call void @free(i8* %168), !dbg !94
  %call34 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !95
  store i32 0, i32* %retval, align 4, !dbg !96
  %169 = load i32, i32* @x
  %170 = load i32, i32* @y
  %171 = sub i32 0, 1
  %172 = add i32 %169, %171
  %173 = sub i32 %169, 1
  %174 = mul i32 %169, %172
  %175 = urem i32 %174, 2
  %176 = icmp eq i32 %175, 0
  %177 = icmp slt i32 %170, 10
  %178 = xor i1 %176, true
  %179 = xor i1 %177, true
  %180 = xor i1 true, true
  %181 = and i1 %178, true
  %182 = and i1 %176, %180
  %183 = and i1 %179, true
  %184 = and i1 %177, %180
  %185 = or i1 %181, %182
  %186 = or i1 %183, %184
  %187 = xor i1 %185, %186
  %188 = or i1 %178, %179
  %189 = xor i1 %188, true
  %190 = or i1 true, %180
  %191 = and i1 %189, %190
  %192 = or i1 %187, %191
  %193 = or i1 %176, %177
  %194 = select i1 %192, i32 -190319240, i32 -27732401
  store i32 %194, i32* %switchVar
  br label %loopEnd

originalBBpart241:                                ; preds = %loopEntry
  store i32 -537677547, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %195 = load i32, i32* @x
  %196 = load i32, i32* @y
  %197 = add i32 %195, -686451931
  %198 = sub i32 %197, 1
  %199 = sub i32 %198, -686451931
  %200 = sub i32 %195, 1
  %201 = mul i32 %195, %199
  %202 = urem i32 %201, 2
  %203 = icmp eq i32 %202, 0
  %204 = icmp slt i32 %196, 10
  %205 = and i1 %203, %204
  %206 = xor i1 %203, %204
  %207 = or i1 %205, %206
  %208 = or i1 %203, %204
  %209 = select i1 %207, i32 -796097717, i32 -1610024956
  store i32 %209, i32* %switchVar
  br label %loopEnd

originalBB43:                                     ; preds = %loopEntry
  %210 = load i32, i32* %retval, align 4, !dbg !97
  store i32 %210, i32* %.reg2mem48
  %211 = load i32, i32* @x
  %212 = load i32, i32* @y
  %213 = sub i32 0, 1
  %214 = add i32 %211, %213
  %215 = sub i32 %211, 1
  %216 = mul i32 %211, %214
  %217 = urem i32 %216, 2
  %218 = icmp eq i32 %217, 0
  %219 = icmp slt i32 %212, 10
  %220 = and i1 %218, %219
  %221 = xor i1 %218, %219
  %222 = or i1 %220, %221
  %223 = or i1 %218, %219
  %224 = select i1 %222, i32 -109004395, i32 -1610024956
  store i32 %224, i32* %switchVar
  br label %loopEnd

originalBBpart245:                                ; preds = %loopEntry
  %.reload49 = load volatile i32, i32* %.reg2mem48
  ret i32 %.reload49, !dbg !97

originalBBalteredBB:                              ; preds = %loopEntry
  %225 = load i32, i32* %i, align 4, !dbg !46
  %226 = load i32, i32* %n, align 4, !dbg !48
  %cmp3alteredBB = icmp slt i32 %225, %226, !dbg !49
  store i32 -456291849, i32* %switchVar
  br label %loopEnd

originalBB35alteredBB:                            ; preds = %loopEntry
  %227 = load i8**, i8*** %argv.addr, align 8, !dbg !50
  %228 = load i32, i32* %i, align 4, !dbg !52
  %229 = add i32 0, 1794669870
  %230 = sub i32 %229, %228
  %231 = sub i32 %230, 1794669870
  %_ = sub i32 0, %228
  %232 = add i32 %231, -1391565943
  %233 = add i32 %232, 1
  %234 = sub i32 %233, -1391565943
  %gen = add i32 %231, 1
  %235 = add i32 %228, 1368668828
  %236 = add i32 %235, 1
  %237 = sub i32 %236, 1368668828
  %addalteredBB = add nsw i32 %228, 1, !dbg !53
  %idxpromalteredBB = sext i32 %237 to i64, !dbg !50
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %227, i64 %idxpromalteredBB, !dbg !50
  %238 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !50
  %call5alteredBB = call i32 @atoi(i8* %238), !dbg !54
  %239 = load i32*, i32** %arr, align 8, !dbg !55
  %240 = load i32, i32* %i, align 4, !dbg !56
  %idxprom6alteredBB = sext i32 %240 to i64, !dbg !55
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %239, i64 %idxprom6alteredBB, !dbg !55
  store i32 %call5alteredBB, i32* %arrayidx7alteredBB, align 4, !dbg !57
  store i32 504348468, i32* %switchVar
  br label %loopEnd

originalBB39alteredBB:                            ; preds = %loopEntry
  %241 = load i64, i64* %count, align 8, !dbg !90
  %conv33alteredBB = trunc i64 %241 to i32, !dbg !91
  store i32 %conv33alteredBB, i32* @result, align 4, !dbg !92
  %242 = load i32*, i32** %arr, align 8, !dbg !93
  %243 = bitcast i32* %242 to i8*, !dbg !93
  call void @free(i8* %243), !dbg !94
  %call34alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !95
  store i32 0, i32* %retval, align 4, !dbg !96
  store i32 1862945434, i32* %switchVar
  br label %loopEnd

originalBB43alteredBB:                            ; preds = %loopEntry
  %244 = load i32, i32* %retval, align 4, !dbg !97
  store i32 -796097717, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB43alteredBB, %originalBB39alteredBB, %originalBB35alteredBB, %originalBBalteredBB, %originalBB43, %return, %originalBBpart241, %originalBB39, %for.end32, %for.inc30, %for.end29, %for.inc27, %if.end26, %if.then24, %for.body17, %for.cond14, %for.body12, %for.cond9, %for.end, %for.inc, %originalBBpart237, %originalBB35, %for.body, %originalBBpart2, %originalBB, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c", directory: "/CC-Artifact")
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

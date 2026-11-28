; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/gnome_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/gnome_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %.reg2mem62 = alloca i32
  %cmp17.reg2mem = alloca i1
  %tobool.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  %index = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -927409874, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar61 = load i32, i32* %switchVar
  switch i32 %switchVar61, label %switchDefault [
    i32 -927409874, label %first
    i32 -1277740652, label %if.then
    i32 107949883, label %if.end
    i32 -1119523606, label %originalBB
    i32 -1411152014, label %originalBBpart2
    i32 1504020711, label %if.then1
    i32 -1605472188, label %if.end2
    i32 990185050, label %for.cond
    i32 -510586756, label %for.body
    i32 -1884495726, label %for.inc
    i32 2025688895, label %for.end
    i32 -1062177409, label %originalBB37
    i32 2025654359, label %originalBBpart239
    i32 -1145689560, label %while.cond
    i32 1662212278, label %while.body
    i32 102945875, label %lor.lhs.false
    i32 124042391, label %originalBB41
    i32 -1533895876, label %originalBBpart255
    i32 -1127609468, label %if.then19
    i32 -2121628251, label %if.else
    i32 142795041, label %if.end26
    i32 -1525796047, label %while.end
    i32 820643430, label %return
    i32 103374399, label %originalBB57
    i32 166966883, label %originalBBpart259
    i32 -1331966652, label %originalBBalteredBB
    i32 165296932, label %originalBB37alteredBB
    i32 -79370121, label %originalBB41alteredBB
    i32 303637743, label %originalBB57alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 -1277740652, i32 107949883
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 820643430, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, 737540010
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 737540010
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 -1119523606, i32 -1331966652
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %17 = load i32, i32* %argc.addr, align 4, !dbg !32
  %18 = sub i32 %17, -1574480443
  %19 = sub i32 %18, 1
  %20 = add i32 %19, -1574480443
  %sub = sub nsw i32 %17, 1, !dbg !33
  store i32 %20, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %data, metadata !34, metadata !DIExpression()), !dbg !35
  %21 = load i32, i32* %n, align 4, !dbg !36
  %conv = sext i32 %21 to i64, !dbg !37
  %mul = mul i64 %conv, 4, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %22 = bitcast i8* %call to i32*, !dbg !40
  store i32* %22, i32** %data, align 8, !dbg !35
  %23 = load i32*, i32** %data, align 8, !dbg !41
  %tobool = icmp ne i32* %23, null, !dbg !41
  store i1 %tobool, i1* %tobool.reg2mem
  %24 = load i32, i32* @x
  %25 = load i32, i32* @y
  %26 = add i32 %24, -225751863
  %27 = sub i32 %26, 1
  %28 = sub i32 %27, -225751863
  %29 = sub i32 %24, 1
  %30 = mul i32 %24, %28
  %31 = urem i32 %30, 2
  %32 = icmp eq i32 %31, 0
  %33 = icmp slt i32 %25, 10
  %34 = xor i1 %32, true
  %35 = xor i1 %33, true
  %36 = xor i1 false, true
  %37 = and i1 %34, false
  %38 = and i1 %32, %36
  %39 = and i1 %35, false
  %40 = and i1 %33, %36
  %41 = or i1 %37, %38
  %42 = or i1 %39, %40
  %43 = xor i1 %41, %42
  %44 = or i1 %34, %35
  %45 = xor i1 %44, true
  %46 = or i1 false, %36
  %47 = and i1 %45, %46
  %48 = or i1 %43, %47
  %49 = or i1 %32, %33
  %50 = select i1 %48, i32 -1411152014, i32 -1331966652
  store i32 %50, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %51 = select i1 %tobool.reload, i32 -1605472188, i32 1504020711
  store i32 %51, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !43
  store i32 820643430, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %i, align 4, !dbg !46
  store i32 990185050, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %52 = load i32, i32* %i, align 4, !dbg !47
  %53 = load i32, i32* %n, align 4, !dbg !49
  %cmp3 = icmp slt i32 %52, %53, !dbg !50
  %54 = select i1 %cmp3, i32 -510586756, i32 2025688895
  store i32 %54, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %55 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %56 = load i32, i32* %i, align 4, !dbg !53
  %57 = sub i32 0, %56
  %58 = sub i32 0, 1
  %59 = add i32 %57, %58
  %60 = sub i32 0, %59
  %add = add nsw i32 %56, 1, !dbg !54
  %idxprom = sext i32 %60 to i64, !dbg !51
  %arrayidx = getelementptr inbounds i8*, i8** %55, i64 %idxprom, !dbg !51
  %61 = load i8*, i8** %arrayidx, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %61), !dbg !55
  %62 = load i32*, i32** %data, align 8, !dbg !56
  %63 = load i32, i32* %i, align 4, !dbg !57
  %idxprom6 = sext i32 %63 to i64, !dbg !56
  %arrayidx7 = getelementptr inbounds i32, i32* %62, i64 %idxprom6, !dbg !56
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !58
  store i32 -1884495726, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %64 = load i32, i32* %i, align 4, !dbg !59
  %65 = sub i32 0, %64
  %66 = sub i32 0, 1
  %67 = add i32 %65, %66
  %68 = sub i32 0, %67
  %inc = add nsw i32 %64, 1, !dbg !59
  store i32 %68, i32* %i, align 4, !dbg !59
  store i32 990185050, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %index, metadata !60, metadata !DIExpression()), !dbg !61
  %69 = load i32, i32* @x
  %70 = load i32, i32* @y
  %71 = add i32 %69, -1915565512
  %72 = sub i32 %71, 1
  %73 = sub i32 %72, -1915565512
  %74 = sub i32 %69, 1
  %75 = mul i32 %69, %73
  %76 = urem i32 %75, 2
  %77 = icmp eq i32 %76, 0
  %78 = icmp slt i32 %70, 10
  %79 = xor i1 %77, true
  %80 = xor i1 %78, true
  %81 = xor i1 true, true
  %82 = and i1 %79, true
  %83 = and i1 %77, %81
  %84 = and i1 %80, true
  %85 = and i1 %78, %81
  %86 = or i1 %82, %83
  %87 = or i1 %84, %85
  %88 = xor i1 %86, %87
  %89 = or i1 %79, %80
  %90 = xor i1 %89, true
  %91 = or i1 true, %81
  %92 = and i1 %90, %91
  %93 = or i1 %88, %92
  %94 = or i1 %77, %78
  %95 = select i1 %93, i32 -1062177409, i32 165296932
  store i32 %95, i32* %switchVar
  br label %loopEnd

originalBB37:                                     ; preds = %loopEntry
  store i32 0, i32* %index, align 4, !dbg !61
  %96 = load i32, i32* @x
  %97 = load i32, i32* @y
  %98 = add i32 %96, -1263199226
  %99 = sub i32 %98, 1
  %100 = sub i32 %99, -1263199226
  %101 = sub i32 %96, 1
  %102 = mul i32 %96, %100
  %103 = urem i32 %102, 2
  %104 = icmp eq i32 %103, 0
  %105 = icmp slt i32 %97, 10
  %106 = and i1 %104, %105
  %107 = xor i1 %104, %105
  %108 = or i1 %106, %107
  %109 = or i1 %104, %105
  %110 = select i1 %108, i32 2025654359, i32 165296932
  store i32 %110, i32* %switchVar
  br label %loopEnd

originalBBpart239:                                ; preds = %loopEntry
  store i32 -1145689560, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %111 = load i32, i32* %index, align 4, !dbg !62
  %112 = load i32, i32* %n, align 4, !dbg !63
  %cmp8 = icmp slt i32 %111, %112, !dbg !64
  %113 = select i1 %cmp8, i32 1662212278, i32 -1525796047
  store i32 %113, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %114 = load i32, i32* %index, align 4, !dbg !65
  %cmp10 = icmp eq i32 %114, 0, !dbg !68
  %115 = select i1 %cmp10, i32 -1127609468, i32 102945875
  store i32 %115, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %116 = load i32, i32* @x
  %117 = load i32, i32* @y
  %118 = sub i32 %116, 1797271319
  %119 = sub i32 %118, 1
  %120 = add i32 %119, 1797271319
  %121 = sub i32 %116, 1
  %122 = mul i32 %116, %120
  %123 = urem i32 %122, 2
  %124 = icmp eq i32 %123, 0
  %125 = icmp slt i32 %117, 10
  %126 = and i1 %124, %125
  %127 = xor i1 %124, %125
  %128 = or i1 %126, %127
  %129 = or i1 %124, %125
  %130 = select i1 %128, i32 124042391, i32 -79370121
  store i32 %130, i32* %switchVar
  br label %loopEnd

originalBB41:                                     ; preds = %loopEntry
  %131 = load i32*, i32** %data, align 8, !dbg !69
  %132 = load i32, i32* %index, align 4, !dbg !70
  %idxprom12 = sext i32 %132 to i64, !dbg !69
  %arrayidx13 = getelementptr inbounds i32, i32* %131, i64 %idxprom12, !dbg !69
  %133 = load i32, i32* %arrayidx13, align 4, !dbg !69
  %134 = load i32*, i32** %data, align 8, !dbg !71
  %135 = load i32, i32* %index, align 4, !dbg !72
  %136 = sub i32 %135, -245546107
  %137 = sub i32 %136, 1
  %138 = add i32 %137, -245546107
  %sub14 = sub nsw i32 %135, 1, !dbg !73
  %idxprom15 = sext i32 %138 to i64, !dbg !71
  %arrayidx16 = getelementptr inbounds i32, i32* %134, i64 %idxprom15, !dbg !71
  %139 = load i32, i32* %arrayidx16, align 4, !dbg !71
  %cmp17 = icmp sge i32 %133, %139, !dbg !74
  store i1 %cmp17, i1* %cmp17.reg2mem
  %140 = load i32, i32* @x
  %141 = load i32, i32* @y
  %142 = sub i32 %140, -519852452
  %143 = sub i32 %142, 1
  %144 = add i32 %143, -519852452
  %145 = sub i32 %140, 1
  %146 = mul i32 %140, %144
  %147 = urem i32 %146, 2
  %148 = icmp eq i32 %147, 0
  %149 = icmp slt i32 %141, 10
  %150 = and i1 %148, %149
  %151 = xor i1 %148, %149
  %152 = or i1 %150, %151
  %153 = or i1 %148, %149
  %154 = select i1 %152, i32 -1533895876, i32 -79370121
  store i32 %154, i32* %switchVar
  br label %loopEnd

originalBBpart255:                                ; preds = %loopEntry
  %cmp17.reload = load volatile i1, i1* %cmp17.reg2mem
  %155 = select i1 %cmp17.reload, i32 -1127609468, i32 -2121628251
  store i32 %155, i32* %switchVar
  br label %loopEnd

if.then19:                                        ; preds = %loopEntry
  %156 = load i32, i32* %index, align 4, !dbg !75
  %157 = add i32 %156, -1171131874
  %158 = add i32 %157, 1
  %159 = sub i32 %158, -1171131874
  %inc20 = add nsw i32 %156, 1, !dbg !75
  store i32 %159, i32* %index, align 4, !dbg !75
  store i32 142795041, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %160 = load i32*, i32** %data, align 8, !dbg !77
  %161 = load i32, i32* %index, align 4, !dbg !79
  %idxprom21 = sext i32 %161 to i64, !dbg !77
  %arrayidx22 = getelementptr inbounds i32, i32* %160, i64 %idxprom21, !dbg !77
  %162 = load i32*, i32** %data, align 8, !dbg !80
  %163 = load i32, i32* %index, align 4, !dbg !81
  %164 = sub i32 0, 1
  %165 = add i32 %163, %164
  %sub23 = sub nsw i32 %163, 1, !dbg !82
  %idxprom24 = sext i32 %165 to i64, !dbg !80
  %arrayidx25 = getelementptr inbounds i32, i32* %162, i64 %idxprom24, !dbg !80
  call void @swap(i32* %arrayidx22, i32* %arrayidx25), !dbg !83
  %166 = load i32, i32* %index, align 4, !dbg !84
  %167 = sub i32 0, %166
  %168 = sub i32 0, -1
  %169 = add i32 %167, %168
  %170 = sub i32 0, %169
  %dec = add nsw i32 %166, -1, !dbg !84
  store i32 %170, i32* %index, align 4, !dbg !84
  store i32 142795041, i32* %switchVar
  br label %loopEnd

if.end26:                                         ; preds = %loopEntry
  store i32 -1145689560, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %171 = load i32*, i32** %data, align 8, !dbg !85
  %arrayidx27 = getelementptr inbounds i32, i32* %171, i64 0, !dbg !85
  %172 = load i32, i32* %arrayidx27, align 4, !dbg !85
  store i32 %172, i32* @result, align 4, !dbg !86
  %173 = load i32*, i32** %data, align 8, !dbg !87
  %174 = bitcast i32* %173 to i8*, !dbg !87
  call void @free(i8* %174), !dbg !88
  %call28 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !89
  store i32 0, i32* %retval, align 4, !dbg !90
  store i32 820643430, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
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
  %200 = select i1 %198, i32 103374399, i32 303637743
  store i32 %200, i32* %switchVar
  br label %loopEnd

originalBB57:                                     ; preds = %loopEntry
  %201 = load i32, i32* %retval, align 4, !dbg !91
  store i32 %201, i32* %.reg2mem62
  %202 = load i32, i32* @x
  %203 = load i32, i32* @y
  %204 = sub i32 0, 1
  %205 = add i32 %202, %204
  %206 = sub i32 %202, 1
  %207 = mul i32 %202, %205
  %208 = urem i32 %207, 2
  %209 = icmp eq i32 %208, 0
  %210 = icmp slt i32 %203, 10
  %211 = xor i1 %209, true
  %212 = xor i1 %210, true
  %213 = xor i1 true, true
  %214 = and i1 %211, true
  %215 = and i1 %209, %213
  %216 = and i1 %212, true
  %217 = and i1 %210, %213
  %218 = or i1 %214, %215
  %219 = or i1 %216, %217
  %220 = xor i1 %218, %219
  %221 = or i1 %211, %212
  %222 = xor i1 %221, true
  %223 = or i1 true, %213
  %224 = and i1 %222, %223
  %225 = or i1 %220, %224
  %226 = or i1 %209, %210
  %227 = select i1 %225, i32 166966883, i32 303637743
  store i32 %227, i32* %switchVar
  br label %loopEnd

originalBBpart259:                                ; preds = %loopEntry
  %.reload63 = load volatile i32, i32* %.reg2mem62
  ret i32 %.reload63, !dbg !91

originalBBalteredBB:                              ; preds = %loopEntry
  %228 = load i32, i32* %argc.addr, align 4, !dbg !32
  %_ = shl i32 %228, 1
  %_29 = shl i32 %228, 1
  %229 = sub i32 0, 1
  %230 = add i32 %228, %229
  %subalteredBB = sub nsw i32 %228, 1, !dbg !33
  store i32 %230, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !92, metadata !DIExpression()), !dbg !35
  %231 = load i32, i32* %n, align 4, !dbg !36
  %convalteredBB = sext i32 %231 to i64, !dbg !37
  %_30 = shl i64 %convalteredBB, 4
  %_31 = shl i64 %convalteredBB, 4
  %_32 = shl i64 %convalteredBB, 4
  %232 = add i64 %convalteredBB, -2672032660333458610
  %233 = sub i64 %232, 4
  %234 = sub i64 %233, -2672032660333458610
  %_33 = sub i64 %convalteredBB, 4
  %gen = mul i64 %234, 4
  %235 = add i64 %convalteredBB, 7362659762356385713
  %236 = sub i64 %235, 4
  %237 = sub i64 %236, 7362659762356385713
  %_34 = sub i64 %convalteredBB, 4
  %gen35 = mul i64 %237, 4
  %_36 = shl i64 %convalteredBB, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !38
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !39
  %238 = bitcast i8* %callalteredBB to i32*, !dbg !40
  store i32* %238, i32** %data, align 8, !dbg !35
  %239 = load i32*, i32** %data, align 8, !dbg !41
  %toboolalteredBB = icmp ne i32* %239, null, !dbg !41
  store i32 -1119523606, i32* %switchVar
  br label %loopEnd

originalBB37alteredBB:                            ; preds = %loopEntry
  store i32 0, i32* %index, align 4, !dbg !61
  store i32 -1062177409, i32* %switchVar
  br label %loopEnd

originalBB41alteredBB:                            ; preds = %loopEntry
  %240 = load i32*, i32** %data, align 8, !dbg !69
  %241 = load i32, i32* %index, align 4, !dbg !70
  %idxprom12alteredBB = sext i32 %241 to i64, !dbg !69
  %arrayidx13alteredBB = getelementptr inbounds i32, i32* %240, i64 %idxprom12alteredBB, !dbg !69
  %242 = load i32, i32* %arrayidx13alteredBB, align 4, !dbg !69
  %243 = load i32*, i32** %data, align 8, !dbg !71
  %244 = load i32, i32* %index, align 4, !dbg !72
  %245 = sub i32 %244, 410007541
  %246 = sub i32 %245, 1
  %247 = add i32 %246, 410007541
  %_42 = sub i32 %244, 1
  %gen43 = mul i32 %247, 1
  %248 = sub i32 0, %244
  %249 = add i32 0, %248
  %_44 = sub i32 0, %244
  %250 = sub i32 0, 1
  %251 = sub i32 %249, %250
  %gen45 = add i32 %249, 1
  %252 = sub i32 0, 370938876
  %253 = sub i32 %252, %244
  %254 = add i32 %253, 370938876
  %_46 = sub i32 0, %244
  %255 = add i32 %254, 691484645
  %256 = add i32 %255, 1
  %257 = sub i32 %256, 691484645
  %gen47 = add i32 %254, 1
  %258 = add i32 0, -2114404107
  %259 = sub i32 %258, %244
  %260 = sub i32 %259, -2114404107
  %_48 = sub i32 0, %244
  %261 = sub i32 %260, 710360472
  %262 = add i32 %261, 1
  %263 = add i32 %262, 710360472
  %gen49 = add i32 %260, 1
  %264 = add i32 %244, 1167290499
  %265 = sub i32 %264, 1
  %266 = sub i32 %265, 1167290499
  %_50 = sub i32 %244, 1
  %gen51 = mul i32 %266, 1
  %267 = sub i32 0, %244
  %268 = add i32 0, %267
  %_52 = sub i32 0, %244
  %269 = sub i32 0, 1
  %270 = sub i32 %268, %269
  %gen53 = add i32 %268, 1
  %271 = sub i32 %244, -1790630285
  %272 = sub i32 %271, 1
  %273 = add i32 %272, -1790630285
  %sub14alteredBB = sub nsw i32 %244, 1, !dbg !73
  %idxprom15alteredBB = sext i32 %273 to i64, !dbg !71
  %arrayidx16alteredBB = getelementptr inbounds i32, i32* %243, i64 %idxprom15alteredBB, !dbg !71
  %274 = load i32, i32* %arrayidx16alteredBB, align 4, !dbg !71
  %cmp17alteredBB = icmp sge i32 %242, %274, !dbg !74
  store i32 124042391, i32* %switchVar
  br label %loopEnd

originalBB57alteredBB:                            ; preds = %loopEntry
  %275 = load i32, i32* %retval, align 4, !dbg !91
  store i32 103374399, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB57alteredBB, %originalBB41alteredBB, %originalBB37alteredBB, %originalBBalteredBB, %originalBB57, %return, %while.end, %if.end26, %if.else, %if.then19, %originalBBpart255, %originalBB41, %lor.lhs.false, %while.body, %while.cond, %originalBBpart239, %originalBB37, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal void @swap(i32* %a, i32* %b) #0 !dbg !98 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !101, metadata !DIExpression()), !dbg !102
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !103, metadata !DIExpression()), !dbg !104
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !105, metadata !DIExpression()), !dbg !106
  %0 = load i32*, i32** %a.addr, align 8, !dbg !107
  %1 = load i32, i32* %0, align 4, !dbg !108
  store i32 %1, i32* %tmp, align 4, !dbg !106
  %2 = load i32*, i32** %b.addr, align 8, !dbg !109
  %3 = load i32, i32* %2, align 4, !dbg !110
  %4 = load i32*, i32** %a.addr, align 8, !dbg !111
  store i32 %3, i32* %4, align 4, !dbg !112
  %5 = load i32, i32* %tmp, align 4, !dbg !113
  %6 = load i32*, i32** %b.addr, align 8, !dbg !114
  store i32 %5, i32* %6, align 4, !dbg !115
  ret void, !dbg !116
}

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/gnome_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/gnome_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 28, type: !16, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 28, type: !7)
!22 = !DILocation(line: 28, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 28, type: !18)
!24 = !DILocation(line: 28, column: 26, scope: !15)
!25 = !DILocation(line: 30, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 30, column: 9)
!27 = !DILocation(line: 30, column: 14, scope: !26)
!28 = !DILocation(line: 31, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !10, line: 30, column: 20)
!30 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 34, type: !7)
!31 = !DILocation(line: 34, column: 9, scope: !15)
!32 = !DILocation(line: 34, column: 13, scope: !15)
!33 = !DILocation(line: 34, column: 18, scope: !15)
!34 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 37, type: !6)
!35 = !DILocation(line: 37, column: 10, scope: !15)
!36 = !DILocation(line: 37, column: 46, scope: !15)
!37 = !DILocation(line: 37, column: 31, scope: !15)
!38 = !DILocation(line: 37, column: 48, scope: !15)
!39 = !DILocation(line: 37, column: 24, scope: !15)
!40 = !DILocation(line: 37, column: 17, scope: !15)
!41 = !DILocation(line: 38, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !15, file: !10, line: 38, column: 9)
!43 = !DILocation(line: 38, column: 16, scope: !42)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 41, type: !7)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 41, column: 5)
!46 = !DILocation(line: 41, column: 14, scope: !45)
!47 = !DILocation(line: 41, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !10, line: 41, column: 5)
!49 = !DILocation(line: 41, column: 25, scope: !48)
!50 = !DILocation(line: 41, column: 23, scope: !48)
!51 = !DILocation(line: 42, column: 24, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !10, line: 41, column: 33)
!53 = !DILocation(line: 42, column: 29, scope: !52)
!54 = !DILocation(line: 42, column: 31, scope: !52)
!55 = !DILocation(line: 42, column: 19, scope: !52)
!56 = !DILocation(line: 42, column: 9, scope: !52)
!57 = !DILocation(line: 42, column: 14, scope: !52)
!58 = !DILocation(line: 42, column: 17, scope: !52)
!59 = !DILocation(line: 41, column: 28, scope: !48)
!60 = !DILocalVariable(name: "index", scope: !15, file: !10, line: 46, type: !7)
!61 = !DILocation(line: 46, column: 9, scope: !15)
!62 = !DILocation(line: 47, column: 12, scope: !15)
!63 = !DILocation(line: 47, column: 20, scope: !15)
!64 = !DILocation(line: 47, column: 18, scope: !15)
!65 = !DILocation(line: 48, column: 13, scope: !66)
!66 = distinct !DILexicalBlock(scope: !67, file: !10, line: 48, column: 13)
!67 = distinct !DILexicalBlock(scope: !15, file: !10, line: 47, column: 23)
!68 = !DILocation(line: 48, column: 19, scope: !66)
!69 = !DILocation(line: 48, column: 27, scope: !66)
!70 = !DILocation(line: 48, column: 32, scope: !66)
!71 = !DILocation(line: 48, column: 42, scope: !66)
!72 = !DILocation(line: 48, column: 47, scope: !66)
!73 = !DILocation(line: 48, column: 53, scope: !66)
!74 = !DILocation(line: 48, column: 39, scope: !66)
!75 = !DILocation(line: 49, column: 13, scope: !76)
!76 = distinct !DILexicalBlock(scope: !66, file: !10, line: 48, column: 59)
!77 = !DILocation(line: 51, column: 19, scope: !78)
!78 = distinct !DILexicalBlock(scope: !66, file: !10, line: 50, column: 16)
!79 = !DILocation(line: 51, column: 24, scope: !78)
!80 = !DILocation(line: 51, column: 33, scope: !78)
!81 = !DILocation(line: 51, column: 38, scope: !78)
!82 = !DILocation(line: 51, column: 44, scope: !78)
!83 = !DILocation(line: 51, column: 13, scope: !78)
!84 = !DILocation(line: 52, column: 13, scope: !78)
!85 = !DILocation(line: 57, column: 14, scope: !15)
!86 = !DILocation(line: 57, column: 12, scope: !15)
!87 = !DILocation(line: 59, column: 10, scope: !15)
!88 = !DILocation(line: 59, column: 5, scope: !15)
!89 = !DILocation(line: 61, column: 5, scope: !15)
!90 = !DILocation(line: 62, column: 5, scope: !15)
!91 = !DILocation(line: 63, column: 1, scope: !15)
!92 = !DILocalVariable(name: "data", scope: !93, file: !10, line: 37, type: !6)
!93 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 28, type: !16, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !94, retainedNodes: !4)
!94 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !95, splitDebugInlining: false, nameTableKind: None)
!95 = !{!96}
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(name: "result", scope: !94, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!98 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 21, type: !99, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!99 = !DISubroutineType(types: !100)
!100 = !{null, !6, !6}
!101 = !DILocalVariable(name: "a", arg: 1, scope: !98, file: !10, line: 21, type: !6)
!102 = !DILocation(line: 21, column: 30, scope: !98)
!103 = !DILocalVariable(name: "b", arg: 2, scope: !98, file: !10, line: 21, type: !6)
!104 = !DILocation(line: 21, column: 38, scope: !98)
!105 = !DILocalVariable(name: "tmp", scope: !98, file: !10, line: 23, type: !7)
!106 = !DILocation(line: 23, column: 9, scope: !98)
!107 = !DILocation(line: 23, column: 16, scope: !98)
!108 = !DILocation(line: 23, column: 15, scope: !98)
!109 = !DILocation(line: 24, column: 11, scope: !98)
!110 = !DILocation(line: 24, column: 10, scope: !98)
!111 = !DILocation(line: 24, column: 6, scope: !98)
!112 = !DILocation(line: 24, column: 8, scope: !98)
!113 = !DILocation(line: 25, column: 10, scope: !98)
!114 = !DILocation(line: 25, column: 6, scope: !98)
!115 = !DILocation(line: 25, column: 8, scope: !98)
!116 = !DILocation(line: 26, column: 1, scope: !98)

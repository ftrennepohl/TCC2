; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/last_even_index.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/last_even_index.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem53 = alloca i32
  %cmp1.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %last_index.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem30 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, -540120669
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -540120669
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem30
  %switchVar = alloca i32
  store i32 -627961329, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar29 = load i32, i32* %switchVar
  switch i32 %switchVar29, label %switchDefault [
    i32 -627961329, label %first
    i32 1387552116, label %originalBB
    i32 -369074196, label %originalBBpart2
    i32 1132285343, label %if.then
    i32 -473306329, label %if.end
    i32 2134302280, label %for.cond
    i32 1910787593, label %originalBB6
    i32 -2001013151, label %originalBBpart28
    i32 -1066025356, label %for.body
    i32 -304568939, label %if.then3
    i32 961265709, label %originalBB10
    i32 41191517, label %originalBBpart219
    i32 310243065, label %if.end4
    i32 349276839, label %for.inc
    i32 1931915308, label %for.end
    i32 1903839406, label %originalBB21
    i32 32495520, label %originalBBpart223
    i32 823858939, label %return
    i32 -103317684, label %originalBB25
    i32 -826936540, label %originalBBpart227
    i32 -895484461, label %originalBBalteredBB
    i32 -1314331473, label %originalBB6alteredBB
    i32 -1796507230, label %originalBB10alteredBB
    i32 2040154933, label %originalBB21alteredBB
    i32 463424086, label %originalBB25alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload31 = load volatile i1, i1* %.reg2mem30
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload31, true
  %12 = xor i1 false, true
  %13 = and i1 %10, false
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, false
  %16 = and i1 %.reload31, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 false, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload31
  %26 = select i1 %24, i32 1387552116, i32 -895484461
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %last_index = alloca i32, align 4
  store i32* %last_index, i32** %last_index.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %retval.reload36 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload36, align 4
  %argc.addr.reload39 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload39, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload40 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload40, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload38 = load volatile i32*, i32** %argc.addr.reg2mem
  %27 = load i32, i32* %argc.addr.reload38, align 4, !dbg !22
  %cmp = icmp sle i32 %27, 1, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 %28, -1947490199
  %31 = sub i32 %30, 1
  %32 = add i32 %31, -1947490199
  %33 = sub i32 %28, 1
  %34 = mul i32 %28, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %29, 10
  %38 = xor i1 %36, true
  %39 = xor i1 %37, true
  %40 = xor i1 true, true
  %41 = and i1 %38, true
  %42 = and i1 %36, %40
  %43 = and i1 %39, true
  %44 = and i1 %37, %40
  %45 = or i1 %41, %42
  %46 = or i1 %43, %44
  %47 = xor i1 %45, %46
  %48 = or i1 %38, %39
  %49 = xor i1 %48, true
  %50 = or i1 true, %40
  %51 = and i1 %49, %50
  %52 = or i1 %47, %51
  %53 = or i1 %36, %37
  %54 = select i1 %52, i32 -369074196, i32 -895484461
  store i32 %54, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %55 = select i1 %cmp.reload, i32 1132285343, i32 -473306329
  store i32 %55, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload35 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload35, align 4, !dbg !25
  store i32 823858939, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %last_index, metadata !27, metadata !DIExpression()), !dbg !28
  %last_index.reload44 = load volatile i32*, i32** %last_index.reg2mem
  store i32 -1, i32* %last_index.reload44, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  %i.reload51 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload51, align 4, !dbg !31
  store i32 2134302280, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %56 = load i32, i32* @x
  %57 = load i32, i32* @y
  %58 = sub i32 %56, 1057311061
  %59 = sub i32 %58, 1
  %60 = add i32 %59, 1057311061
  %61 = sub i32 %56, 1
  %62 = mul i32 %56, %60
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %57, 10
  %66 = xor i1 %64, true
  %67 = xor i1 %65, true
  %68 = xor i1 true, true
  %69 = and i1 %66, true
  %70 = and i1 %64, %68
  %71 = and i1 %67, true
  %72 = and i1 %65, %68
  %73 = or i1 %69, %70
  %74 = or i1 %71, %72
  %75 = xor i1 %73, %74
  %76 = or i1 %66, %67
  %77 = xor i1 %76, true
  %78 = or i1 true, %68
  %79 = and i1 %77, %78
  %80 = or i1 %75, %79
  %81 = or i1 %64, %65
  %82 = select i1 %80, i32 1910787593, i32 -1314331473
  store i32 %82, i32* %switchVar
  br label %loopEnd

originalBB6:                                      ; preds = %loopEntry
  %i.reload50 = load volatile i32*, i32** %i.reg2mem
  %83 = load i32, i32* %i.reload50, align 4, !dbg !32
  %argc.addr.reload37 = load volatile i32*, i32** %argc.addr.reg2mem
  %84 = load i32, i32* %argc.addr.reload37, align 4, !dbg !34
  %cmp1 = icmp slt i32 %83, %84, !dbg !35
  store i1 %cmp1, i1* %cmp1.reg2mem
  %85 = load i32, i32* @x
  %86 = load i32, i32* @y
  %87 = sub i32 0, 1
  %88 = add i32 %85, %87
  %89 = sub i32 %85, 1
  %90 = mul i32 %85, %88
  %91 = urem i32 %90, 2
  %92 = icmp eq i32 %91, 0
  %93 = icmp slt i32 %86, 10
  %94 = and i1 %92, %93
  %95 = xor i1 %92, %93
  %96 = or i1 %94, %95
  %97 = or i1 %92, %93
  %98 = select i1 %96, i32 -2001013151, i32 -1314331473
  store i32 %98, i32* %switchVar
  br label %loopEnd

originalBBpart28:                                 ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %99 = select i1 %cmp1.reload, i32 -1066025356, i32 1931915308
  store i32 %99, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !36, metadata !DIExpression()), !dbg !38
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %100 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !39
  %i.reload49 = load volatile i32*, i32** %i.reg2mem
  %101 = load i32, i32* %i.reload49, align 4, !dbg !40
  %idxprom = sext i32 %101 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %100, i64 %idxprom, !dbg !39
  %102 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %102), !dbg !41
  %value.reload52 = load volatile i32*, i32** %value.reg2mem
  store i32 %call, i32* %value.reload52, align 4, !dbg !38
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %103 = load i32, i32* %value.reload, align 4, !dbg !42
  %rem = srem i32 %103, 2, !dbg !44
  %cmp2 = icmp eq i32 %rem, 0, !dbg !45
  %104 = select i1 %cmp2, i32 -304568939, i32 310243065
  store i32 %104, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %105 = load i32, i32* @x
  %106 = load i32, i32* @y
  %107 = sub i32 0, 1
  %108 = add i32 %105, %107
  %109 = sub i32 %105, 1
  %110 = mul i32 %105, %108
  %111 = urem i32 %110, 2
  %112 = icmp eq i32 %111, 0
  %113 = icmp slt i32 %106, 10
  %114 = and i1 %112, %113
  %115 = xor i1 %112, %113
  %116 = or i1 %114, %115
  %117 = or i1 %112, %113
  %118 = select i1 %116, i32 961265709, i32 -1796507230
  store i32 %118, i32* %switchVar
  br label %loopEnd

originalBB10:                                     ; preds = %loopEntry
  %i.reload48 = load volatile i32*, i32** %i.reg2mem
  %119 = load i32, i32* %i.reload48, align 4, !dbg !46
  %120 = add i32 %119, -1491585888
  %121 = sub i32 %120, 1
  %122 = sub i32 %121, -1491585888
  %sub = sub nsw i32 %119, 1, !dbg !48
  %last_index.reload43 = load volatile i32*, i32** %last_index.reg2mem
  store i32 %122, i32* %last_index.reload43, align 4, !dbg !49
  %123 = load i32, i32* @x
  %124 = load i32, i32* @y
  %125 = sub i32 %123, -1911590806
  %126 = sub i32 %125, 1
  %127 = add i32 %126, -1911590806
  %128 = sub i32 %123, 1
  %129 = mul i32 %123, %127
  %130 = urem i32 %129, 2
  %131 = icmp eq i32 %130, 0
  %132 = icmp slt i32 %124, 10
  %133 = and i1 %131, %132
  %134 = xor i1 %131, %132
  %135 = or i1 %133, %134
  %136 = or i1 %131, %132
  %137 = select i1 %135, i32 41191517, i32 -1796507230
  store i32 %137, i32* %switchVar
  br label %loopEnd

originalBBpart219:                                ; preds = %loopEntry
  store i32 310243065, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 349276839, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload47 = load volatile i32*, i32** %i.reg2mem
  %138 = load i32, i32* %i.reload47, align 4, !dbg !50
  %139 = sub i32 0, 1
  %140 = sub i32 %138, %139
  %inc = add nsw i32 %138, 1, !dbg !50
  %i.reload46 = load volatile i32*, i32** %i.reg2mem
  store i32 %140, i32* %i.reload46, align 4, !dbg !50
  store i32 2134302280, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %141 = load i32, i32* @x
  %142 = load i32, i32* @y
  %143 = add i32 %141, 605353807
  %144 = sub i32 %143, 1
  %145 = sub i32 %144, 605353807
  %146 = sub i32 %141, 1
  %147 = mul i32 %141, %145
  %148 = urem i32 %147, 2
  %149 = icmp eq i32 %148, 0
  %150 = icmp slt i32 %142, 10
  %151 = xor i1 %149, true
  %152 = xor i1 %150, true
  %153 = xor i1 true, true
  %154 = and i1 %151, true
  %155 = and i1 %149, %153
  %156 = and i1 %152, true
  %157 = and i1 %150, %153
  %158 = or i1 %154, %155
  %159 = or i1 %156, %157
  %160 = xor i1 %158, %159
  %161 = or i1 %151, %152
  %162 = xor i1 %161, true
  %163 = or i1 true, %153
  %164 = and i1 %162, %163
  %165 = or i1 %160, %164
  %166 = or i1 %149, %150
  %167 = select i1 %165, i32 1903839406, i32 2040154933
  store i32 %167, i32* %switchVar
  br label %loopEnd

originalBB21:                                     ; preds = %loopEntry
  %last_index.reload42 = load volatile i32*, i32** %last_index.reg2mem
  %168 = load i32, i32* %last_index.reload42, align 4, !dbg !51
  store i32 %168, i32* @result, align 4, !dbg !52
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !53
  %retval.reload34 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload34, align 4, !dbg !54
  %169 = load i32, i32* @x
  %170 = load i32, i32* @y
  %171 = add i32 %169, 637821604
  %172 = sub i32 %171, 1
  %173 = sub i32 %172, 637821604
  %174 = sub i32 %169, 1
  %175 = mul i32 %169, %173
  %176 = urem i32 %175, 2
  %177 = icmp eq i32 %176, 0
  %178 = icmp slt i32 %170, 10
  %179 = xor i1 %177, true
  %180 = xor i1 %178, true
  %181 = xor i1 true, true
  %182 = and i1 %179, true
  %183 = and i1 %177, %181
  %184 = and i1 %180, true
  %185 = and i1 %178, %181
  %186 = or i1 %182, %183
  %187 = or i1 %184, %185
  %188 = xor i1 %186, %187
  %189 = or i1 %179, %180
  %190 = xor i1 %189, true
  %191 = or i1 true, %181
  %192 = and i1 %190, %191
  %193 = or i1 %188, %192
  %194 = or i1 %177, %178
  %195 = select i1 %193, i32 32495520, i32 2040154933
  store i32 %195, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  store i32 823858939, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %196 = load i32, i32* @x
  %197 = load i32, i32* @y
  %198 = sub i32 %196, -1200560141
  %199 = sub i32 %198, 1
  %200 = add i32 %199, -1200560141
  %201 = sub i32 %196, 1
  %202 = mul i32 %196, %200
  %203 = urem i32 %202, 2
  %204 = icmp eq i32 %203, 0
  %205 = icmp slt i32 %197, 10
  %206 = xor i1 %204, true
  %207 = xor i1 %205, true
  %208 = xor i1 true, true
  %209 = and i1 %206, true
  %210 = and i1 %204, %208
  %211 = and i1 %207, true
  %212 = and i1 %205, %208
  %213 = or i1 %209, %210
  %214 = or i1 %211, %212
  %215 = xor i1 %213, %214
  %216 = or i1 %206, %207
  %217 = xor i1 %216, true
  %218 = or i1 true, %208
  %219 = and i1 %217, %218
  %220 = or i1 %215, %219
  %221 = or i1 %204, %205
  %222 = select i1 %220, i32 -103317684, i32 463424086
  store i32 %222, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  %retval.reload33 = load volatile i32*, i32** %retval.reg2mem
  %223 = load i32, i32* %retval.reload33, align 4, !dbg !55
  store i32 %223, i32* %.reg2mem53
  %224 = load i32, i32* @x
  %225 = load i32, i32* @y
  %226 = sub i32 %224, 403908945
  %227 = sub i32 %226, 1
  %228 = add i32 %227, 403908945
  %229 = sub i32 %224, 1
  %230 = mul i32 %224, %228
  %231 = urem i32 %230, 2
  %232 = icmp eq i32 %231, 0
  %233 = icmp slt i32 %225, 10
  %234 = and i1 %232, %233
  %235 = xor i1 %232, %233
  %236 = or i1 %234, %235
  %237 = or i1 %232, %233
  %238 = select i1 %236, i32 -826936540, i32 463424086
  store i32 %238, i32* %switchVar
  br label %loopEnd

originalBBpart227:                                ; preds = %loopEntry
  %.reload54 = load volatile i32, i32* %.reg2mem53
  ret i32 %.reload54, !dbg !55

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %last_indexalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !56, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !62, metadata !DIExpression()), !dbg !21
  %239 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %239, 1, !dbg !24
  store i32 1387552116, i32* %switchVar
  br label %loopEnd

originalBB6alteredBB:                             ; preds = %loopEntry
  %i.reload45 = load volatile i32*, i32** %i.reg2mem
  %240 = load i32, i32* %i.reload45, align 4, !dbg !32
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %241 = load i32, i32* %argc.addr.reload, align 4, !dbg !34
  %cmp1alteredBB = icmp slt i32 %240, %241, !dbg !35
  store i32 1910787593, i32* %switchVar
  br label %loopEnd

originalBB10alteredBB:                            ; preds = %loopEntry
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %242 = load i32, i32* %i.reload, align 4, !dbg !46
  %243 = sub i32 %242, -1428162899
  %244 = sub i32 %243, 1
  %245 = add i32 %244, -1428162899
  %_ = sub i32 %242, 1
  %gen = mul i32 %245, 1
  %_11 = shl i32 %242, 1
  %246 = sub i32 0, %242
  %247 = add i32 0, %246
  %_12 = sub i32 0, %242
  %248 = sub i32 0, 1
  %249 = sub i32 %247, %248
  %gen13 = add i32 %247, 1
  %250 = add i32 %242, -734811917
  %251 = sub i32 %250, 1
  %252 = sub i32 %251, -734811917
  %_14 = sub i32 %242, 1
  %gen15 = mul i32 %252, 1
  %253 = sub i32 0, -1957507699
  %254 = sub i32 %253, %242
  %255 = add i32 %254, -1957507699
  %_16 = sub i32 0, %242
  %256 = sub i32 %255, -299897927
  %257 = add i32 %256, 1
  %258 = add i32 %257, -299897927
  %gen17 = add i32 %255, 1
  %259 = sub i32 0, 1
  %260 = add i32 %242, %259
  %subalteredBB = sub nsw i32 %242, 1, !dbg !48
  %last_index.reload41 = load volatile i32*, i32** %last_index.reg2mem
  store i32 %260, i32* %last_index.reload41, align 4, !dbg !49
  store i32 961265709, i32* %switchVar
  br label %loopEnd

originalBB21alteredBB:                            ; preds = %loopEntry
  %last_index.reload = load volatile i32*, i32** %last_index.reg2mem
  %261 = load i32, i32* %last_index.reload, align 4, !dbg !51
  store i32 %261, i32* @result, align 4, !dbg !52
  %call5alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !53
  %retval.reload32 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload32, align 4, !dbg !54
  store i32 1903839406, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %262 = load i32, i32* %retval.reload, align 4, !dbg !55
  store i32 -103317684, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB25alteredBB, %originalBB21alteredBB, %originalBB10alteredBB, %originalBB6alteredBB, %originalBBalteredBB, %originalBB25, %return, %originalBBpart223, %originalBB21, %for.end, %for.inc, %if.end4, %originalBBpart219, %originalBB10, %if.then3, %for.body, %originalBBpart28, %originalBB6, %for.cond, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/last_even_index.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/last_even_index.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "last_index", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 33, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!31 = !DILocation(line: 33, column: 14, scope: !30)
!32 = !DILocation(line: 33, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 33, column: 5)
!34 = !DILocation(line: 33, column: 25, scope: !33)
!35 = !DILocation(line: 33, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 34, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 33, column: 36)
!38 = !DILocation(line: 34, column: 13, scope: !37)
!39 = !DILocation(line: 34, column: 26, scope: !37)
!40 = !DILocation(line: 34, column: 31, scope: !37)
!41 = !DILocation(line: 34, column: 21, scope: !37)
!42 = !DILocation(line: 35, column: 13, scope: !43)
!43 = distinct !DILexicalBlock(scope: !37, file: !6, line: 35, column: 13)
!44 = !DILocation(line: 35, column: 19, scope: !43)
!45 = !DILocation(line: 35, column: 23, scope: !43)
!46 = !DILocation(line: 36, column: 26, scope: !47)
!47 = distinct !DILexicalBlock(scope: !43, file: !6, line: 35, column: 29)
!48 = !DILocation(line: 36, column: 28, scope: !47)
!49 = !DILocation(line: 36, column: 24, scope: !47)
!50 = !DILocation(line: 33, column: 31, scope: !33)
!51 = !DILocation(line: 41, column: 14, scope: !12)
!52 = !DILocation(line: 41, column: 12, scope: !12)
!53 = !DILocation(line: 43, column: 5, scope: !12)
!54 = !DILocation(line: 45, column: 5, scope: !12)
!55 = !DILocation(line: 46, column: 1, scope: !12)
!56 = !DILocalVariable(name: "argc", arg: 1, scope: !57, file: !6, line: 26, type: !7)
!57 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !58, retainedNodes: !4)
!58 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !59, splitDebugInlining: false, nameTableKind: None)
!59 = !{!60}
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(name: "result", scope: !58, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!62 = !DILocalVariable(name: "argv", arg: 2, scope: !57, file: !6, line: 26, type: !15)

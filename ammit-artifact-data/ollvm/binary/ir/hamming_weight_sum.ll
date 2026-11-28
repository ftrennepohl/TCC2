; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/hamming_weight_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/hamming_weight_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp.reg2mem = alloca i1
  %hamming.reg2mem = alloca i32*
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %sum.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem27 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, 748384065
  %3 = sub i32 %2, 1
  %4 = add i32 %3, 748384065
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem27
  %switchVar = alloca i32
  store i32 -618443570, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar26 = load i32, i32* %switchVar
  switch i32 %switchVar26, label %switchDefault [
    i32 -618443570, label %first
    i32 -1122741527, label %originalBB
    i32 -1282259410, label %originalBBpart2
    i32 -1286104599, label %if.then
    i32 -420494718, label %originalBB4
    i32 1054387699, label %originalBBpart26
    i32 -1262720641, label %if.end
    i32 -327966101, label %for.cond
    i32 114616155, label %for.body
    i32 89414755, label %originalBB8
    i32 -1625489860, label %originalBBpart218
    i32 400406479, label %for.inc
    i32 447669265, label %originalBB20
    i32 1348237944, label %originalBBpart224
    i32 -552853471, label %for.end
    i32 -625122687, label %return
    i32 1444954449, label %originalBBalteredBB
    i32 -1218654380, label %originalBB4alteredBB
    i32 277128097, label %originalBB8alteredBB
    i32 825660865, label %originalBB20alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload28 = load volatile i1, i1* %.reg2mem27
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload28, true
  %12 = xor i1 false, true
  %13 = and i1 %10, false
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, false
  %16 = and i1 %.reload28, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 false, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload28
  %26 = select i1 %24, i32 -1122741527, i32 1444954449
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %sum = alloca i32, align 4
  store i32* %sum, i32** %sum.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %hamming = alloca i32, align 4
  store i32* %hamming, i32** %hamming.reg2mem
  %retval.reload32 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload32, align 4
  %argc.addr.reload34 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload34, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload36 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload36, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload33 = load volatile i32*, i32** %argc.addr.reg2mem
  %27 = load i32, i32* %argc.addr.reload33, align 4, !dbg !22
  %cmp = icmp sle i32 %27, 1, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 0, 1
  %31 = add i32 %28, %30
  %32 = sub i32 %28, 1
  %33 = mul i32 %28, %31
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %29, 10
  %37 = and i1 %35, %36
  %38 = xor i1 %35, %36
  %39 = or i1 %37, %38
  %40 = or i1 %35, %36
  %41 = select i1 %39, i32 -1282259410, i32 1444954449
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %42 = select i1 %cmp.reload, i32 -1286104599, i32 -1262720641
  store i32 %42, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 0, 1
  %46 = add i32 %43, %45
  %47 = sub i32 %43, 1
  %48 = mul i32 %43, %46
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %44, 10
  %52 = and i1 %50, %51
  %53 = xor i1 %50, %51
  %54 = or i1 %52, %53
  %55 = or i1 %50, %51
  %56 = select i1 %54, i32 -420494718, i32 -1218654380
  store i32 %56, i32* %switchVar
  br label %loopEnd

originalBB4:                                      ; preds = %loopEntry
  %retval.reload31 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload31, align 4, !dbg !25
  %57 = load i32, i32* @x
  %58 = load i32, i32* @y
  %59 = add i32 %57, -2099359970
  %60 = sub i32 %59, 1
  %61 = sub i32 %60, -2099359970
  %62 = sub i32 %57, 1
  %63 = mul i32 %57, %61
  %64 = urem i32 %63, 2
  %65 = icmp eq i32 %64, 0
  %66 = icmp slt i32 %58, 10
  %67 = xor i1 %65, true
  %68 = xor i1 %66, true
  %69 = xor i1 false, true
  %70 = and i1 %67, false
  %71 = and i1 %65, %69
  %72 = and i1 %68, false
  %73 = and i1 %66, %69
  %74 = or i1 %70, %71
  %75 = or i1 %72, %73
  %76 = xor i1 %74, %75
  %77 = or i1 %67, %68
  %78 = xor i1 %77, true
  %79 = or i1 false, %69
  %80 = and i1 %78, %79
  %81 = or i1 %76, %80
  %82 = or i1 %65, %66
  %83 = select i1 %81, i32 1054387699, i32 -1218654380
  store i32 %83, i32* %switchVar
  br label %loopEnd

originalBBpart26:                                 ; preds = %loopEntry
  store i32 -625122687, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !27, metadata !DIExpression()), !dbg !28
  %sum.reload41 = load volatile i32*, i32** %sum.reg2mem
  store i32 0, i32* %sum.reload41, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  %i.reload48 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload48, align 4, !dbg !31
  store i32 -327966101, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload47 = load volatile i32*, i32** %i.reg2mem
  %84 = load i32, i32* %i.reload47, align 4, !dbg !32
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %85 = load i32, i32* %argc.addr.reload, align 4, !dbg !34
  %cmp1 = icmp slt i32 %84, %85, !dbg !35
  %86 = select i1 %cmp1, i32 114616155, i32 -552853471
  store i32 %86, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !36, metadata !DIExpression()), !dbg !38
  %87 = load i32, i32* @x
  %88 = load i32, i32* @y
  %89 = add i32 %87, 916232828
  %90 = sub i32 %89, 1
  %91 = sub i32 %90, 916232828
  %92 = sub i32 %87, 1
  %93 = mul i32 %87, %91
  %94 = urem i32 %93, 2
  %95 = icmp eq i32 %94, 0
  %96 = icmp slt i32 %88, 10
  %97 = xor i1 %95, true
  %98 = xor i1 %96, true
  %99 = xor i1 true, true
  %100 = and i1 %97, true
  %101 = and i1 %95, %99
  %102 = and i1 %98, true
  %103 = and i1 %96, %99
  %104 = or i1 %100, %101
  %105 = or i1 %102, %103
  %106 = xor i1 %104, %105
  %107 = or i1 %97, %98
  %108 = xor i1 %107, true
  %109 = or i1 true, %99
  %110 = and i1 %108, %109
  %111 = or i1 %106, %110
  %112 = or i1 %95, %96
  %113 = select i1 %111, i32 89414755, i32 277128097
  store i32 %113, i32* %switchVar
  br label %loopEnd

originalBB8:                                      ; preds = %loopEntry
  %argv.addr.reload35 = load volatile i8***, i8**** %argv.addr.reg2mem
  %114 = load i8**, i8*** %argv.addr.reload35, align 8, !dbg !39
  %i.reload46 = load volatile i32*, i32** %i.reg2mem
  %115 = load i32, i32* %i.reload46, align 4, !dbg !40
  %idxprom = sext i32 %115 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %114, i64 %idxprom, !dbg !39
  %116 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %116), !dbg !41
  %value.reload51 = load volatile i32*, i32** %value.reg2mem
  store i32 %call, i32* %value.reload51, align 4, !dbg !38
  %value.reload50 = load volatile i32*, i32** %value.reg2mem
  %117 = load i32, i32* %value.reload50, align 4, !dbg !42
  %sum.reload40 = load volatile i32*, i32** %sum.reg2mem
  %118 = load i32, i32* %sum.reload40, align 4, !dbg !43
  %119 = sub i32 0, %117
  %120 = sub i32 %118, %119
  %add = add nsw i32 %118, %117, !dbg !43
  %sum.reload39 = load volatile i32*, i32** %sum.reg2mem
  store i32 %120, i32* %sum.reload39, align 4, !dbg !43
  %121 = load i32, i32* @x
  %122 = load i32, i32* @y
  %123 = sub i32 0, 1
  %124 = add i32 %121, %123
  %125 = sub i32 %121, 1
  %126 = mul i32 %121, %124
  %127 = urem i32 %126, 2
  %128 = icmp eq i32 %127, 0
  %129 = icmp slt i32 %122, 10
  %130 = xor i1 %128, true
  %131 = xor i1 %129, true
  %132 = xor i1 true, true
  %133 = and i1 %130, true
  %134 = and i1 %128, %132
  %135 = and i1 %131, true
  %136 = and i1 %129, %132
  %137 = or i1 %133, %134
  %138 = or i1 %135, %136
  %139 = xor i1 %137, %138
  %140 = or i1 %130, %131
  %141 = xor i1 %140, true
  %142 = or i1 true, %132
  %143 = and i1 %141, %142
  %144 = or i1 %139, %143
  %145 = or i1 %128, %129
  %146 = select i1 %144, i32 -1625489860, i32 277128097
  store i32 %146, i32* %switchVar
  br label %loopEnd

originalBBpart218:                                ; preds = %loopEntry
  store i32 400406479, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %147 = load i32, i32* @x
  %148 = load i32, i32* @y
  %149 = add i32 %147, -343335490
  %150 = sub i32 %149, 1
  %151 = sub i32 %150, -343335490
  %152 = sub i32 %147, 1
  %153 = mul i32 %147, %151
  %154 = urem i32 %153, 2
  %155 = icmp eq i32 %154, 0
  %156 = icmp slt i32 %148, 10
  %157 = and i1 %155, %156
  %158 = xor i1 %155, %156
  %159 = or i1 %157, %158
  %160 = or i1 %155, %156
  %161 = select i1 %159, i32 447669265, i32 825660865
  store i32 %161, i32* %switchVar
  br label %loopEnd

originalBB20:                                     ; preds = %loopEntry
  %i.reload45 = load volatile i32*, i32** %i.reg2mem
  %162 = load i32, i32* %i.reload45, align 4, !dbg !44
  %163 = sub i32 0, 1
  %164 = sub i32 %162, %163
  %inc = add nsw i32 %162, 1, !dbg !44
  %i.reload44 = load volatile i32*, i32** %i.reg2mem
  store i32 %164, i32* %i.reload44, align 4, !dbg !44
  %165 = load i32, i32* @x
  %166 = load i32, i32* @y
  %167 = add i32 %165, -849981412
  %168 = sub i32 %167, 1
  %169 = sub i32 %168, -849981412
  %170 = sub i32 %165, 1
  %171 = mul i32 %165, %169
  %172 = urem i32 %171, 2
  %173 = icmp eq i32 %172, 0
  %174 = icmp slt i32 %166, 10
  %175 = xor i1 %173, true
  %176 = xor i1 %174, true
  %177 = xor i1 true, true
  %178 = and i1 %175, true
  %179 = and i1 %173, %177
  %180 = and i1 %176, true
  %181 = and i1 %174, %177
  %182 = or i1 %178, %179
  %183 = or i1 %180, %181
  %184 = xor i1 %182, %183
  %185 = or i1 %175, %176
  %186 = xor i1 %185, true
  %187 = or i1 true, %177
  %188 = and i1 %186, %187
  %189 = or i1 %184, %188
  %190 = or i1 %173, %174
  %191 = select i1 %189, i32 1348237944, i32 825660865
  store i32 %191, i32* %switchVar
  br label %loopEnd

originalBBpart224:                                ; preds = %loopEntry
  store i32 -327966101, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %hamming, metadata !45, metadata !DIExpression()), !dbg !46
  %sum.reload38 = load volatile i32*, i32** %sum.reg2mem
  %192 = load i32, i32* %sum.reload38, align 4, !dbg !47
  %call2 = call i32 @bitcount(i32 %192), !dbg !48
  %hamming.reload52 = load volatile i32*, i32** %hamming.reg2mem
  store i32 %call2, i32* %hamming.reload52, align 4, !dbg !46
  %hamming.reload = load volatile i32*, i32** %hamming.reg2mem
  %193 = load i32, i32* %hamming.reload, align 4, !dbg !49
  store i32 %193, i32* @result, align 4, !dbg !50
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !51
  %retval.reload30 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload30, align 4, !dbg !52
  store i32 -625122687, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload29 = load volatile i32*, i32** %retval.reg2mem
  %194 = load i32, i32* %retval.reload29, align 4, !dbg !53
  ret i32 %194, !dbg !53

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %sumalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  %hammingalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !54, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !60, metadata !DIExpression()), !dbg !21
  %195 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %195, 1, !dbg !24
  store i32 -1122741527, i32* %switchVar
  br label %loopEnd

originalBB4alteredBB:                             ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload, align 4, !dbg !25
  store i32 -420494718, i32* %switchVar
  br label %loopEnd

originalBB8alteredBB:                             ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %196 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !39
  %i.reload43 = load volatile i32*, i32** %i.reg2mem
  %197 = load i32, i32* %i.reload43, align 4, !dbg !40
  %idxpromalteredBB = sext i32 %197 to i64, !dbg !39
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %196, i64 %idxpromalteredBB, !dbg !39
  %198 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !39
  %callalteredBB = call i32 @atoi(i8* %198), !dbg !41
  %value.reload49 = load volatile i32*, i32** %value.reg2mem
  store i32 %callalteredBB, i32* %value.reload49, align 4, !dbg !38
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %199 = load i32, i32* %value.reload, align 4, !dbg !42
  %sum.reload37 = load volatile i32*, i32** %sum.reg2mem
  %200 = load i32, i32* %sum.reload37, align 4, !dbg !43
  %201 = sub i32 0, %199
  %202 = add i32 %200, %201
  %_ = sub i32 %200, %199
  %gen = mul i32 %202, %199
  %203 = add i32 %200, 788725485
  %204 = sub i32 %203, %199
  %205 = sub i32 %204, 788725485
  %_9 = sub i32 %200, %199
  %gen10 = mul i32 %205, %199
  %_11 = shl i32 %200, %199
  %_12 = shl i32 %200, %199
  %206 = add i32 0, -640735963
  %207 = sub i32 %206, %200
  %208 = sub i32 %207, -640735963
  %_13 = sub i32 0, %200
  %209 = add i32 %208, 708654988
  %210 = add i32 %209, %199
  %211 = sub i32 %210, 708654988
  %gen14 = add i32 %208, %199
  %212 = sub i32 0, -1775519787
  %213 = sub i32 %212, %200
  %214 = add i32 %213, -1775519787
  %_15 = sub i32 0, %200
  %215 = sub i32 0, %214
  %216 = sub i32 0, %199
  %217 = add i32 %215, %216
  %218 = sub i32 0, %217
  %gen16 = add i32 %214, %199
  %219 = sub i32 0, %200
  %220 = sub i32 0, %199
  %221 = add i32 %219, %220
  %222 = sub i32 0, %221
  %addalteredBB = add nsw i32 %200, %199, !dbg !43
  %sum.reload = load volatile i32*, i32** %sum.reg2mem
  store i32 %222, i32* %sum.reload, align 4, !dbg !43
  store i32 89414755, i32* %switchVar
  br label %loopEnd

originalBB20alteredBB:                            ; preds = %loopEntry
  %i.reload42 = load volatile i32*, i32** %i.reg2mem
  %223 = load i32, i32* %i.reload42, align 4, !dbg !44
  %224 = sub i32 0, %223
  %225 = add i32 0, %224
  %_21 = sub i32 0, %223
  %226 = sub i32 0, %225
  %227 = sub i32 0, 1
  %228 = add i32 %226, %227
  %229 = sub i32 0, %228
  %gen22 = add i32 %225, 1
  %230 = sub i32 0, %223
  %231 = sub i32 0, 1
  %232 = add i32 %230, %231
  %233 = sub i32 0, %232
  %incalteredBB = add nsw i32 %223, 1, !dbg !44
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %233, i32* %i.reload, align 4, !dbg !44
  store i32 447669265, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB20alteredBB, %originalBB8alteredBB, %originalBB4alteredBB, %originalBBalteredBB, %for.end, %originalBBpart224, %originalBB20, %for.inc, %originalBBpart218, %originalBB8, %for.body, %for.cond, %if.end, %originalBBpart26, %originalBB4, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @bitcount(i32 %n) #0 !dbg !61 {
entry:
  %.reg2mem = alloca i32
  %n.addr = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !64, metadata !DIExpression()), !dbg !65
  call void @llvm.dbg.declare(metadata i32* %count, metadata !66, metadata !DIExpression()), !dbg !67
  store i32 0, i32* %count, align 4, !dbg !67
  %switchVar = alloca i32
  store i32 -1011096054, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar28 = load i32, i32* %switchVar
  switch i32 %switchVar28, label %switchDefault [
    i32 -1011096054, label %while.cond
    i32 1565617548, label %while.body
    i32 -700359290, label %originalBB
    i32 -340197668, label %originalBBpart2
    i32 605023027, label %while.end
    i32 -1081366753, label %originalBB24
    i32 1487635666, label %originalBBpart226
    i32 -417276462, label %originalBBalteredBB
    i32 823741333, label %originalBB24alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32, i32* %n.addr, align 4, !dbg !68
  %tobool = icmp ne i32 %0, 0, !dbg !69
  %1 = select i1 %tobool, i32 1565617548, i32 605023027
  store i32 %1, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
  %4 = sub i32 %2, 369662289
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 369662289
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
  %28 = select i1 %26, i32 -700359290, i32 -417276462
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %29 = load i32, i32* %n.addr, align 4, !dbg !70
  %30 = xor i32 %29, -1
  %31 = xor i32 1, -1
  %32 = xor i32 1809760953, -1
  %33 = or i32 %30, %31
  %34 = or i32 1809760953, %32
  %35 = xor i32 %33, -1
  %36 = and i32 %35, %34
  %and = and i32 %29, 1, !dbg !72
  %37 = load i32, i32* %count, align 4, !dbg !73
  %38 = sub i32 0, %36
  %39 = sub i32 %37, %38
  %add = add nsw i32 %37, %36, !dbg !73
  store i32 %39, i32* %count, align 4, !dbg !73
  %40 = load i32, i32* %n.addr, align 4, !dbg !74
  %shr = ashr i32 %40, 1, !dbg !74
  store i32 %shr, i32* %n.addr, align 4, !dbg !74
  %41 = load i32, i32* @x.1
  %42 = load i32, i32* @y.2
  %43 = sub i32 %41, -1436379951
  %44 = sub i32 %43, 1
  %45 = add i32 %44, -1436379951
  %46 = sub i32 %41, 1
  %47 = mul i32 %41, %45
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %42, 10
  %51 = xor i1 %49, true
  %52 = xor i1 %50, true
  %53 = xor i1 false, true
  %54 = and i1 %51, false
  %55 = and i1 %49, %53
  %56 = and i1 %52, false
  %57 = and i1 %50, %53
  %58 = or i1 %54, %55
  %59 = or i1 %56, %57
  %60 = xor i1 %58, %59
  %61 = or i1 %51, %52
  %62 = xor i1 %61, true
  %63 = or i1 false, %53
  %64 = and i1 %62, %63
  %65 = or i1 %60, %64
  %66 = or i1 %49, %50
  %67 = select i1 %65, i32 -340197668, i32 -417276462
  store i32 %67, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1011096054, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %68 = load i32, i32* @x.1
  %69 = load i32, i32* @y.2
  %70 = sub i32 0, 1
  %71 = add i32 %68, %70
  %72 = sub i32 %68, 1
  %73 = mul i32 %68, %71
  %74 = urem i32 %73, 2
  %75 = icmp eq i32 %74, 0
  %76 = icmp slt i32 %69, 10
  %77 = xor i1 %75, true
  %78 = xor i1 %76, true
  %79 = xor i1 false, true
  %80 = and i1 %77, false
  %81 = and i1 %75, %79
  %82 = and i1 %78, false
  %83 = and i1 %76, %79
  %84 = or i1 %80, %81
  %85 = or i1 %82, %83
  %86 = xor i1 %84, %85
  %87 = or i1 %77, %78
  %88 = xor i1 %87, true
  %89 = or i1 false, %79
  %90 = and i1 %88, %89
  %91 = or i1 %86, %90
  %92 = or i1 %75, %76
  %93 = select i1 %91, i32 -1081366753, i32 823741333
  store i32 %93, i32* %switchVar
  br label %loopEnd

originalBB24:                                     ; preds = %loopEntry
  %94 = load i32, i32* %count, align 4, !dbg !75
  store i32 %94, i32* %.reg2mem
  %95 = load i32, i32* @x.1
  %96 = load i32, i32* @y.2
  %97 = sub i32 0, 1
  %98 = add i32 %95, %97
  %99 = sub i32 %95, 1
  %100 = mul i32 %95, %98
  %101 = urem i32 %100, 2
  %102 = icmp eq i32 %101, 0
  %103 = icmp slt i32 %96, 10
  %104 = xor i1 %102, true
  %105 = xor i1 %103, true
  %106 = xor i1 true, true
  %107 = and i1 %104, true
  %108 = and i1 %102, %106
  %109 = and i1 %105, true
  %110 = and i1 %103, %106
  %111 = or i1 %107, %108
  %112 = or i1 %109, %110
  %113 = xor i1 %111, %112
  %114 = or i1 %104, %105
  %115 = xor i1 %114, true
  %116 = or i1 true, %106
  %117 = and i1 %115, %116
  %118 = or i1 %113, %117
  %119 = or i1 %102, %103
  %120 = select i1 %118, i32 1487635666, i32 823741333
  store i32 %120, i32* %switchVar
  br label %loopEnd

originalBBpart226:                                ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  ret i32 %.reload, !dbg !76

originalBBalteredBB:                              ; preds = %loopEntry
  %121 = load i32, i32* %n.addr, align 4, !dbg !70
  %122 = add i32 %121, -1912346358
  %123 = sub i32 %122, 1
  %124 = sub i32 %123, -1912346358
  %_ = sub i32 %121, 1
  %gen = mul i32 %124, 1
  %125 = sub i32 0, 1
  %126 = add i32 %121, %125
  %_1 = sub i32 %121, 1
  %gen2 = mul i32 %126, 1
  %_3 = shl i32 %121, 1
  %127 = xor i32 %121, -1
  %128 = xor i32 1, -1
  %129 = xor i32 289343802, -1
  %130 = or i32 %127, %128
  %131 = or i32 289343802, %129
  %132 = xor i32 %130, -1
  %133 = and i32 %132, %131
  %andalteredBB = and i32 %121, 1, !dbg !72
  %134 = load i32, i32* %count, align 4, !dbg !73
  %_4 = shl i32 %134, %133
  %135 = sub i32 %134, 704642725
  %136 = sub i32 %135, %133
  %137 = add i32 %136, 704642725
  %_5 = sub i32 %134, %133
  %gen6 = mul i32 %137, %133
  %138 = sub i32 %134, 1174133205
  %139 = sub i32 %138, %133
  %140 = add i32 %139, 1174133205
  %_7 = sub i32 %134, %133
  %gen8 = mul i32 %140, %133
  %141 = add i32 %134, 1531967052
  %142 = sub i32 %141, %133
  %143 = sub i32 %142, 1531967052
  %_9 = sub i32 %134, %133
  %gen10 = mul i32 %143, %133
  %144 = add i32 %134, 294800623
  %145 = sub i32 %144, %133
  %146 = sub i32 %145, 294800623
  %_11 = sub i32 %134, %133
  %gen12 = mul i32 %146, %133
  %147 = sub i32 0, %134
  %148 = add i32 0, %147
  %_13 = sub i32 0, %134
  %149 = add i32 %148, -1786696131
  %150 = add i32 %149, %133
  %151 = sub i32 %150, -1786696131
  %gen14 = add i32 %148, %133
  %152 = sub i32 0, %134
  %153 = add i32 0, %152
  %_15 = sub i32 0, %134
  %154 = add i32 %153, 1285458035
  %155 = add i32 %154, %133
  %156 = sub i32 %155, 1285458035
  %gen16 = add i32 %153, %133
  %157 = add i32 %134, -605699120
  %158 = sub i32 %157, %133
  %159 = sub i32 %158, -605699120
  %_17 = sub i32 %134, %133
  %gen18 = mul i32 %159, %133
  %160 = sub i32 %134, 140073804
  %161 = sub i32 %160, %133
  %162 = add i32 %161, 140073804
  %_19 = sub i32 %134, %133
  %gen20 = mul i32 %162, %133
  %163 = sub i32 0, %133
  %164 = sub i32 %134, %163
  %addalteredBB = add nsw i32 %134, %133, !dbg !73
  store i32 %164, i32* %count, align 4, !dbg !73
  %165 = load i32, i32* %n.addr, align 4, !dbg !74
  %_21 = shl i32 %165, 1
  %166 = sub i32 %165, 81932632
  %167 = sub i32 %166, 1
  %168 = add i32 %167, 81932632
  %_22 = sub i32 %165, 1
  %gen23 = mul i32 %168, 1
  %shralteredBB = ashr i32 %165, 1, !dbg !74
  store i32 %shralteredBB, i32* %n.addr, align 4, !dbg !74
  store i32 -700359290, i32* %switchVar
  br label %loopEnd

originalBB24alteredBB:                            ; preds = %loopEntry
  %169 = load i32, i32* %count, align 4, !dbg !75
  store i32 -1081366753, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB24alteredBB, %originalBBalteredBB, %originalBB24, %while.end, %originalBBpart2, %originalBB, %while.body, %while.cond, %switchDefault
  br label %loopEntry
}

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/hamming_weight_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/hamming_weight_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 32, type: !13, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 32, type: !7)
!19 = !DILocation(line: 32, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 32, type: !15)
!21 = !DILocation(line: 32, column: 26, scope: !12)
!22 = !DILocation(line: 33, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 9)
!24 = !DILocation(line: 33, column: 14, scope: !23)
!25 = !DILocation(line: 34, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 33, column: 20)
!27 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 37, type: !7)
!28 = !DILocation(line: 37, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 39, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 39, column: 5)
!31 = !DILocation(line: 39, column: 14, scope: !30)
!32 = !DILocation(line: 39, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 39, column: 5)
!34 = !DILocation(line: 39, column: 25, scope: !33)
!35 = !DILocation(line: 39, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 40, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 39, column: 36)
!38 = !DILocation(line: 40, column: 13, scope: !37)
!39 = !DILocation(line: 40, column: 26, scope: !37)
!40 = !DILocation(line: 40, column: 31, scope: !37)
!41 = !DILocation(line: 40, column: 21, scope: !37)
!42 = !DILocation(line: 41, column: 16, scope: !37)
!43 = !DILocation(line: 41, column: 13, scope: !37)
!44 = !DILocation(line: 39, column: 31, scope: !33)
!45 = !DILocalVariable(name: "hamming", scope: !12, file: !6, line: 44, type: !7)
!46 = !DILocation(line: 44, column: 9, scope: !12)
!47 = !DILocation(line: 44, column: 28, scope: !12)
!48 = !DILocation(line: 44, column: 19, scope: !12)
!49 = !DILocation(line: 47, column: 14, scope: !12)
!50 = !DILocation(line: 47, column: 12, scope: !12)
!51 = !DILocation(line: 49, column: 5, scope: !12)
!52 = !DILocation(line: 51, column: 5, scope: !12)
!53 = !DILocation(line: 52, column: 1, scope: !12)
!54 = !DILocalVariable(name: "argc", arg: 1, scope: !55, file: !6, line: 32, type: !7)
!55 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 32, type: !13, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !56, retainedNodes: !4)
!56 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !57, splitDebugInlining: false, nameTableKind: None)
!57 = !{!58}
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(name: "result", scope: !56, file: !6, line: 18, type: !7, isLocal: false, isDefinition: true)
!60 = !DILocalVariable(name: "argv", arg: 2, scope: !55, file: !6, line: 32, type: !15)
!61 = distinct !DISubprogram(name: "bitcount", scope: !6, file: !6, line: 23, type: !62, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!62 = !DISubroutineType(types: !63)
!63 = !{!7, !7}
!64 = !DILocalVariable(name: "n", arg: 1, scope: !61, file: !6, line: 23, type: !7)
!65 = !DILocation(line: 23, column: 25, scope: !61)
!66 = !DILocalVariable(name: "count", scope: !61, file: !6, line: 24, type: !7)
!67 = !DILocation(line: 24, column: 9, scope: !61)
!68 = !DILocation(line: 25, column: 12, scope: !61)
!69 = !DILocation(line: 25, column: 5, scope: !61)
!70 = !DILocation(line: 26, column: 19, scope: !71)
!71 = distinct !DILexicalBlock(scope: !61, file: !6, line: 25, column: 15)
!72 = !DILocation(line: 26, column: 21, scope: !71)
!73 = !DILocation(line: 26, column: 15, scope: !71)
!74 = !DILocation(line: 27, column: 11, scope: !71)
!75 = !DILocation(line: 29, column: 12, scope: !61)
!76 = !DILocation(line: 29, column: 5, scope: !61)

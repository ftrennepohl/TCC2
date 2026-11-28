; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/midrange.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/midrange.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem63 = alloca i32
  %cmp4.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %midrange.reg2mem = alloca i32*
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %max.reg2mem = alloca i32*
  %min.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem30 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = add i32 %0, 1698737787
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, 1698737787
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem30
  %switchVar = alloca i32
  store i32 -2077019746, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar29 = load i32, i32* %switchVar
  switch i32 %switchVar29, label %switchDefault [
    i32 -2077019746, label %first
    i32 -1159882786, label %originalBB
    i32 -877076876, label %originalBBpart2
    i32 197200088, label %if.then
    i32 -1967160795, label %if.end
    i32 400946444, label %for.cond
    i32 942263062, label %for.body
    i32 2080753686, label %originalBB11
    i32 1440028700, label %originalBBpart213
    i32 -1831353419, label %if.then5
    i32 553233282, label %if.else
    i32 1779786488, label %if.then7
    i32 2012289864, label %if.end8
    i32 1790389486, label %originalBB15
    i32 97833491, label %originalBBpart217
    i32 -1160529329, label %if.end9
    i32 -852118093, label %for.inc
    i32 541609742, label %originalBB19
    i32 1914802723, label %originalBBpart223
    i32 -16046679, label %for.end
    i32 730533131, label %return
    i32 -1772597969, label %originalBB25
    i32 -1060828912, label %originalBBpart227
    i32 270559597, label %originalBBalteredBB
    i32 -2003553109, label %originalBB11alteredBB
    i32 2063295752, label %originalBB15alteredBB
    i32 -1748646912, label %originalBB19alteredBB
    i32 1260122678, label %originalBB25alteredBB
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
  %26 = select i1 %24, i32 -1159882786, i32 270559597
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %min = alloca i32, align 4
  store i32* %min, i32** %min.reg2mem
  %max = alloca i32, align 4
  store i32* %max, i32** %max.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %midrange = alloca i32, align 4
  store i32* %midrange, i32** %midrange.reg2mem
  %retval.reload35 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload35, align 4
  %argc.addr.reload37 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload37, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload40 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload40, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload36 = load volatile i32*, i32** %argc.addr.reg2mem
  %27 = load i32, i32* %argc.addr.reload36, align 4, !dbg !22
  %cmp = icmp sle i32 %27, 1, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 %28, -1696748837
  %31 = sub i32 %30, 1
  %32 = add i32 %31, -1696748837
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
  %54 = select i1 %52, i32 -877076876, i32 270559597
  store i32 %54, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %55 = select i1 %cmp.reload, i32 197200088, i32 -1967160795
  store i32 %55, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload34 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload34, align 4, !dbg !25
  store i32 730533131, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min, metadata !27, metadata !DIExpression()), !dbg !28
  %argv.addr.reload39 = load volatile i8***, i8**** %argv.addr.reg2mem
  %56 = load i8**, i8*** %argv.addr.reload39, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %56, i64 1, !dbg !29
  %57 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %57), !dbg !30
  %min.reload45 = load volatile i32*, i32** %min.reg2mem
  store i32 %call, i32* %min.reload45, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %max, metadata !31, metadata !DIExpression()), !dbg !32
  %min.reload44 = load volatile i32*, i32** %min.reg2mem
  %58 = load i32, i32* %min.reload44, align 4, !dbg !33
  %max.reload48 = load volatile i32*, i32** %max.reg2mem
  store i32 %58, i32* %max.reload48, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !34, metadata !DIExpression()), !dbg !36
  %i.reload55 = load volatile i32*, i32** %i.reg2mem
  store i32 2, i32* %i.reload55, align 4, !dbg !36
  store i32 400946444, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload54 = load volatile i32*, i32** %i.reg2mem
  %59 = load i32, i32* %i.reload54, align 4, !dbg !37
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %60 = load i32, i32* %argc.addr.reload, align 4, !dbg !39
  %cmp1 = icmp slt i32 %59, %60, !dbg !40
  %61 = select i1 %cmp1, i32 942263062, i32 -16046679
  store i32 %61, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !41, metadata !DIExpression()), !dbg !43
  %62 = load i32, i32* @x
  %63 = load i32, i32* @y
  %64 = sub i32 0, 1
  %65 = add i32 %62, %64
  %66 = sub i32 %62, 1
  %67 = mul i32 %62, %65
  %68 = urem i32 %67, 2
  %69 = icmp eq i32 %68, 0
  %70 = icmp slt i32 %63, 10
  %71 = and i1 %69, %70
  %72 = xor i1 %69, %70
  %73 = or i1 %71, %72
  %74 = or i1 %69, %70
  %75 = select i1 %73, i32 2080753686, i32 -2003553109
  store i32 %75, i32* %switchVar
  br label %loopEnd

originalBB11:                                     ; preds = %loopEntry
  %argv.addr.reload38 = load volatile i8***, i8**** %argv.addr.reg2mem
  %76 = load i8**, i8*** %argv.addr.reload38, align 8, !dbg !44
  %i.reload53 = load volatile i32*, i32** %i.reg2mem
  %77 = load i32, i32* %i.reload53, align 4, !dbg !45
  %idxprom = sext i32 %77 to i64, !dbg !44
  %arrayidx2 = getelementptr inbounds i8*, i8** %76, i64 %idxprom, !dbg !44
  %78 = load i8*, i8** %arrayidx2, align 8, !dbg !44
  %call3 = call i32 @atoi(i8* %78), !dbg !46
  %value.reload61 = load volatile i32*, i32** %value.reg2mem
  store i32 %call3, i32* %value.reload61, align 4, !dbg !43
  %value.reload60 = load volatile i32*, i32** %value.reg2mem
  %79 = load i32, i32* %value.reload60, align 4, !dbg !47
  %min.reload43 = load volatile i32*, i32** %min.reg2mem
  %80 = load i32, i32* %min.reload43, align 4, !dbg !49
  %cmp4 = icmp slt i32 %79, %80, !dbg !50
  store i1 %cmp4, i1* %cmp4.reg2mem
  %81 = load i32, i32* @x
  %82 = load i32, i32* @y
  %83 = sub i32 0, 1
  %84 = add i32 %81, %83
  %85 = sub i32 %81, 1
  %86 = mul i32 %81, %84
  %87 = urem i32 %86, 2
  %88 = icmp eq i32 %87, 0
  %89 = icmp slt i32 %82, 10
  %90 = xor i1 %88, true
  %91 = xor i1 %89, true
  %92 = xor i1 true, true
  %93 = and i1 %90, true
  %94 = and i1 %88, %92
  %95 = and i1 %91, true
  %96 = and i1 %89, %92
  %97 = or i1 %93, %94
  %98 = or i1 %95, %96
  %99 = xor i1 %97, %98
  %100 = or i1 %90, %91
  %101 = xor i1 %100, true
  %102 = or i1 true, %92
  %103 = and i1 %101, %102
  %104 = or i1 %99, %103
  %105 = or i1 %88, %89
  %106 = select i1 %104, i32 1440028700, i32 -2003553109
  store i32 %106, i32* %switchVar
  br label %loopEnd

originalBBpart213:                                ; preds = %loopEntry
  %cmp4.reload = load volatile i1, i1* %cmp4.reg2mem
  %107 = select i1 %cmp4.reload, i32 -1831353419, i32 553233282
  store i32 %107, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %value.reload59 = load volatile i32*, i32** %value.reg2mem
  %108 = load i32, i32* %value.reload59, align 4, !dbg !51
  %min.reload42 = load volatile i32*, i32** %min.reg2mem
  store i32 %108, i32* %min.reload42, align 4, !dbg !53
  store i32 -1160529329, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %value.reload58 = load volatile i32*, i32** %value.reg2mem
  %109 = load i32, i32* %value.reload58, align 4, !dbg !54
  %max.reload47 = load volatile i32*, i32** %max.reg2mem
  %110 = load i32, i32* %max.reload47, align 4, !dbg !56
  %cmp6 = icmp sgt i32 %109, %110, !dbg !57
  %111 = select i1 %cmp6, i32 1779786488, i32 2012289864
  store i32 %111, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %value.reload57 = load volatile i32*, i32** %value.reg2mem
  %112 = load i32, i32* %value.reload57, align 4, !dbg !58
  %max.reload46 = load volatile i32*, i32** %max.reg2mem
  store i32 %112, i32* %max.reload46, align 4, !dbg !60
  store i32 2012289864, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  %113 = load i32, i32* @x
  %114 = load i32, i32* @y
  %115 = sub i32 %113, 755792091
  %116 = sub i32 %115, 1
  %117 = add i32 %116, 755792091
  %118 = sub i32 %113, 1
  %119 = mul i32 %113, %117
  %120 = urem i32 %119, 2
  %121 = icmp eq i32 %120, 0
  %122 = icmp slt i32 %114, 10
  %123 = xor i1 %121, true
  %124 = xor i1 %122, true
  %125 = xor i1 true, true
  %126 = and i1 %123, true
  %127 = and i1 %121, %125
  %128 = and i1 %124, true
  %129 = and i1 %122, %125
  %130 = or i1 %126, %127
  %131 = or i1 %128, %129
  %132 = xor i1 %130, %131
  %133 = or i1 %123, %124
  %134 = xor i1 %133, true
  %135 = or i1 true, %125
  %136 = and i1 %134, %135
  %137 = or i1 %132, %136
  %138 = or i1 %121, %122
  %139 = select i1 %137, i32 1790389486, i32 2063295752
  store i32 %139, i32* %switchVar
  br label %loopEnd

originalBB15:                                     ; preds = %loopEntry
  %140 = load i32, i32* @x
  %141 = load i32, i32* @y
  %142 = sub i32 0, 1
  %143 = add i32 %140, %142
  %144 = sub i32 %140, 1
  %145 = mul i32 %140, %143
  %146 = urem i32 %145, 2
  %147 = icmp eq i32 %146, 0
  %148 = icmp slt i32 %141, 10
  %149 = xor i1 %147, true
  %150 = xor i1 %148, true
  %151 = xor i1 false, true
  %152 = and i1 %149, false
  %153 = and i1 %147, %151
  %154 = and i1 %150, false
  %155 = and i1 %148, %151
  %156 = or i1 %152, %153
  %157 = or i1 %154, %155
  %158 = xor i1 %156, %157
  %159 = or i1 %149, %150
  %160 = xor i1 %159, true
  %161 = or i1 false, %151
  %162 = and i1 %160, %161
  %163 = or i1 %158, %162
  %164 = or i1 %147, %148
  %165 = select i1 %163, i32 97833491, i32 2063295752
  store i32 %165, i32* %switchVar
  br label %loopEnd

originalBBpart217:                                ; preds = %loopEntry
  store i32 -1160529329, i32* %switchVar
  br label %loopEnd

if.end9:                                          ; preds = %loopEntry
  store i32 -852118093, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %166 = load i32, i32* @x
  %167 = load i32, i32* @y
  %168 = sub i32 0, 1
  %169 = add i32 %166, %168
  %170 = sub i32 %166, 1
  %171 = mul i32 %166, %169
  %172 = urem i32 %171, 2
  %173 = icmp eq i32 %172, 0
  %174 = icmp slt i32 %167, 10
  %175 = and i1 %173, %174
  %176 = xor i1 %173, %174
  %177 = or i1 %175, %176
  %178 = or i1 %173, %174
  %179 = select i1 %177, i32 541609742, i32 -1748646912
  store i32 %179, i32* %switchVar
  br label %loopEnd

originalBB19:                                     ; preds = %loopEntry
  %i.reload52 = load volatile i32*, i32** %i.reg2mem
  %180 = load i32, i32* %i.reload52, align 4, !dbg !61
  %181 = sub i32 %180, 986324412
  %182 = add i32 %181, 1
  %183 = add i32 %182, 986324412
  %inc = add nsw i32 %180, 1, !dbg !61
  %i.reload51 = load volatile i32*, i32** %i.reg2mem
  store i32 %183, i32* %i.reload51, align 4, !dbg !61
  %184 = load i32, i32* @x
  %185 = load i32, i32* @y
  %186 = sub i32 %184, 884240283
  %187 = sub i32 %186, 1
  %188 = add i32 %187, 884240283
  %189 = sub i32 %184, 1
  %190 = mul i32 %184, %188
  %191 = urem i32 %190, 2
  %192 = icmp eq i32 %191, 0
  %193 = icmp slt i32 %185, 10
  %194 = xor i1 %192, true
  %195 = xor i1 %193, true
  %196 = xor i1 false, true
  %197 = and i1 %194, false
  %198 = and i1 %192, %196
  %199 = and i1 %195, false
  %200 = and i1 %193, %196
  %201 = or i1 %197, %198
  %202 = or i1 %199, %200
  %203 = xor i1 %201, %202
  %204 = or i1 %194, %195
  %205 = xor i1 %204, true
  %206 = or i1 false, %196
  %207 = and i1 %205, %206
  %208 = or i1 %203, %207
  %209 = or i1 %192, %193
  %210 = select i1 %208, i32 1914802723, i32 -1748646912
  store i32 %210, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  store i32 400946444, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %midrange, metadata !62, metadata !DIExpression()), !dbg !63
  %min.reload41 = load volatile i32*, i32** %min.reg2mem
  %211 = load i32, i32* %min.reload41, align 4, !dbg !64
  %max.reload = load volatile i32*, i32** %max.reg2mem
  %212 = load i32, i32* %max.reload, align 4, !dbg !65
  %213 = add i32 %211, -1249841934
  %214 = add i32 %213, %212
  %215 = sub i32 %214, -1249841934
  %add = add nsw i32 %211, %212, !dbg !66
  %div = sdiv i32 %215, 2, !dbg !67
  %midrange.reload62 = load volatile i32*, i32** %midrange.reg2mem
  store i32 %div, i32* %midrange.reload62, align 4, !dbg !63
  %midrange.reload = load volatile i32*, i32** %midrange.reg2mem
  %216 = load i32, i32* %midrange.reload, align 4, !dbg !68
  store i32 %216, i32* @result, align 4, !dbg !69
  %call10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !70
  %retval.reload33 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload33, align 4, !dbg !71
  store i32 730533131, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %217 = load i32, i32* @x
  %218 = load i32, i32* @y
  %219 = add i32 %217, -578658789
  %220 = sub i32 %219, 1
  %221 = sub i32 %220, -578658789
  %222 = sub i32 %217, 1
  %223 = mul i32 %217, %221
  %224 = urem i32 %223, 2
  %225 = icmp eq i32 %224, 0
  %226 = icmp slt i32 %218, 10
  %227 = and i1 %225, %226
  %228 = xor i1 %225, %226
  %229 = or i1 %227, %228
  %230 = or i1 %225, %226
  %231 = select i1 %229, i32 -1772597969, i32 1260122678
  store i32 %231, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  %retval.reload32 = load volatile i32*, i32** %retval.reg2mem
  %232 = load i32, i32* %retval.reload32, align 4, !dbg !72
  store i32 %232, i32* %.reg2mem63
  %233 = load i32, i32* @x
  %234 = load i32, i32* @y
  %235 = sub i32 0, 1
  %236 = add i32 %233, %235
  %237 = sub i32 %233, 1
  %238 = mul i32 %233, %236
  %239 = urem i32 %238, 2
  %240 = icmp eq i32 %239, 0
  %241 = icmp slt i32 %234, 10
  %242 = xor i1 %240, true
  %243 = xor i1 %241, true
  %244 = xor i1 true, true
  %245 = and i1 %242, true
  %246 = and i1 %240, %244
  %247 = and i1 %243, true
  %248 = and i1 %241, %244
  %249 = or i1 %245, %246
  %250 = or i1 %247, %248
  %251 = xor i1 %249, %250
  %252 = or i1 %242, %243
  %253 = xor i1 %252, true
  %254 = or i1 true, %244
  %255 = and i1 %253, %254
  %256 = or i1 %251, %255
  %257 = or i1 %240, %241
  %258 = select i1 %256, i32 -1060828912, i32 1260122678
  store i32 %258, i32* %switchVar
  br label %loopEnd

originalBBpart227:                                ; preds = %loopEntry
  %.reload64 = load volatile i32, i32* %.reg2mem63
  ret i32 %.reload64, !dbg !72

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %minalteredBB = alloca i32, align 4
  %maxalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  %midrangealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !73, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !79, metadata !DIExpression()), !dbg !21
  %259 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %259, 1, !dbg !24
  store i32 -1159882786, i32* %switchVar
  br label %loopEnd

originalBB11alteredBB:                            ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %260 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !44
  %i.reload50 = load volatile i32*, i32** %i.reg2mem
  %261 = load i32, i32* %i.reload50, align 4, !dbg !45
  %idxpromalteredBB = sext i32 %261 to i64, !dbg !44
  %arrayidx2alteredBB = getelementptr inbounds i8*, i8** %260, i64 %idxpromalteredBB, !dbg !44
  %262 = load i8*, i8** %arrayidx2alteredBB, align 8, !dbg !44
  %call3alteredBB = call i32 @atoi(i8* %262), !dbg !46
  %value.reload56 = load volatile i32*, i32** %value.reg2mem
  store i32 %call3alteredBB, i32* %value.reload56, align 4, !dbg !43
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %263 = load i32, i32* %value.reload, align 4, !dbg !47
  %min.reload = load volatile i32*, i32** %min.reg2mem
  %264 = load i32, i32* %min.reload, align 4, !dbg !49
  %cmp4alteredBB = icmp slt i32 %263, %264, !dbg !50
  store i32 2080753686, i32* %switchVar
  br label %loopEnd

originalBB15alteredBB:                            ; preds = %loopEntry
  store i32 1790389486, i32* %switchVar
  br label %loopEnd

originalBB19alteredBB:                            ; preds = %loopEntry
  %i.reload49 = load volatile i32*, i32** %i.reg2mem
  %265 = load i32, i32* %i.reload49, align 4, !dbg !61
  %266 = sub i32 0, 1
  %267 = add i32 %265, %266
  %_ = sub i32 %265, 1
  %gen = mul i32 %267, 1
  %268 = sub i32 0, %265
  %269 = add i32 0, %268
  %_20 = sub i32 0, %265
  %270 = sub i32 %269, -330346124
  %271 = add i32 %270, 1
  %272 = add i32 %271, -330346124
  %gen21 = add i32 %269, 1
  %273 = sub i32 0, %265
  %274 = sub i32 0, 1
  %275 = add i32 %273, %274
  %276 = sub i32 0, %275
  %incalteredBB = add nsw i32 %265, 1, !dbg !61
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %276, i32* %i.reload, align 4, !dbg !61
  store i32 541609742, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %277 = load i32, i32* %retval.reload, align 4, !dbg !72
  store i32 -1772597969, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB25alteredBB, %originalBB19alteredBB, %originalBB15alteredBB, %originalBB11alteredBB, %originalBBalteredBB, %originalBB25, %return, %for.end, %originalBBpart223, %originalBB19, %for.inc, %if.end9, %originalBBpart217, %originalBB15, %if.end8, %if.then7, %if.else, %if.then5, %originalBBpart213, %originalBB11, %for.body, %for.cond, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/midrange.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/midrange.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!19 = !DILocation(line: 22, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 22, type: !15)
!21 = !DILocation(line: 22, column: 26, scope: !12)
!22 = !DILocation(line: 23, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!24 = !DILocation(line: 23, column: 14, scope: !23)
!25 = !DILocation(line: 24, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 23, column: 20)
!27 = !DILocalVariable(name: "min", scope: !12, file: !6, line: 27, type: !7)
!28 = !DILocation(line: 27, column: 9, scope: !12)
!29 = !DILocation(line: 27, column: 20, scope: !12)
!30 = !DILocation(line: 27, column: 15, scope: !12)
!31 = !DILocalVariable(name: "max", scope: !12, file: !6, line: 28, type: !7)
!32 = !DILocation(line: 28, column: 9, scope: !12)
!33 = !DILocation(line: 28, column: 15, scope: !12)
!34 = !DILocalVariable(name: "i", scope: !35, file: !6, line: 30, type: !7)
!35 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 5)
!36 = !DILocation(line: 30, column: 14, scope: !35)
!37 = !DILocation(line: 30, column: 21, scope: !38)
!38 = distinct !DILexicalBlock(scope: !35, file: !6, line: 30, column: 5)
!39 = !DILocation(line: 30, column: 25, scope: !38)
!40 = !DILocation(line: 30, column: 23, scope: !38)
!41 = !DILocalVariable(name: "value", scope: !42, file: !6, line: 31, type: !7)
!42 = distinct !DILexicalBlock(scope: !38, file: !6, line: 30, column: 36)
!43 = !DILocation(line: 31, column: 13, scope: !42)
!44 = !DILocation(line: 31, column: 26, scope: !42)
!45 = !DILocation(line: 31, column: 31, scope: !42)
!46 = !DILocation(line: 31, column: 21, scope: !42)
!47 = !DILocation(line: 32, column: 13, scope: !48)
!48 = distinct !DILexicalBlock(scope: !42, file: !6, line: 32, column: 13)
!49 = !DILocation(line: 32, column: 21, scope: !48)
!50 = !DILocation(line: 32, column: 19, scope: !48)
!51 = !DILocation(line: 33, column: 19, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !6, line: 32, column: 26)
!53 = !DILocation(line: 33, column: 17, scope: !52)
!54 = !DILocation(line: 34, column: 20, scope: !55)
!55 = distinct !DILexicalBlock(scope: !48, file: !6, line: 34, column: 20)
!56 = !DILocation(line: 34, column: 28, scope: !55)
!57 = !DILocation(line: 34, column: 26, scope: !55)
!58 = !DILocation(line: 35, column: 19, scope: !59)
!59 = distinct !DILexicalBlock(scope: !55, file: !6, line: 34, column: 33)
!60 = !DILocation(line: 35, column: 17, scope: !59)
!61 = !DILocation(line: 30, column: 31, scope: !38)
!62 = !DILocalVariable(name: "midrange", scope: !12, file: !6, line: 39, type: !7)
!63 = !DILocation(line: 39, column: 9, scope: !12)
!64 = !DILocation(line: 39, column: 21, scope: !12)
!65 = !DILocation(line: 39, column: 27, scope: !12)
!66 = !DILocation(line: 39, column: 25, scope: !12)
!67 = !DILocation(line: 39, column: 32, scope: !12)
!68 = !DILocation(line: 42, column: 14, scope: !12)
!69 = !DILocation(line: 42, column: 12, scope: !12)
!70 = !DILocation(line: 44, column: 5, scope: !12)
!71 = !DILocation(line: 46, column: 5, scope: !12)
!72 = !DILocation(line: 47, column: 1, scope: !12)
!73 = !DILocalVariable(name: "argc", arg: 1, scope: !74, file: !6, line: 22, type: !7)
!74 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !75, retainedNodes: !4)
!75 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !76, splitDebugInlining: false, nameTableKind: None)
!76 = !{!77}
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(name: "result", scope: !75, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!79 = !DILocalVariable(name: "argv", arg: 2, scope: !74, file: !6, line: 22, type: !15)

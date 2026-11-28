; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_subarrays.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp.reg2mem = alloca i1
  %curr.reg2mem = alloca i32*
  %prev.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %length.reg2mem = alloca i32*
  %total.reg2mem = alloca i32*
  %n.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem51 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 0, 1
  %3 = add i32 %0, %2
  %4 = sub i32 %0, 1
  %5 = mul i32 %0, %3
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  store i1 %7, i1* %.reg2mem
  %8 = icmp slt i32 %1, 10
  store i1 %8, i1* %.reg2mem51
  %switchVar = alloca i32
  store i32 -1974080883, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar50 = load i32, i32* %switchVar
  switch i32 %switchVar50, label %switchDefault [
    i32 -1974080883, label %first
    i32 -1461021774, label %originalBB
    i32 -1979143727, label %originalBBpart2
    i32 663028514, label %if.then
    i32 -710198540, label %originalBB12
    i32 -1775406196, label %originalBBpart214
    i32 1294521603, label %if.end
    i32 -1562192449, label %for.cond
    i32 928413255, label %for.body
    i32 -1098272661, label %if.then7
    i32 -272578632, label %originalBB16
    i32 -1520508704, label %originalBBpart220
    i32 -2096427505, label %if.else
    i32 -1351862808, label %if.end8
    i32 1137229511, label %originalBB22
    i32 1761302573, label %originalBBpart239
    i32 1115990198, label %for.inc
    i32 700622654, label %originalBB41
    i32 973520241, label %originalBBpart248
    i32 -401177337, label %for.end
    i32 -460069920, label %return
    i32 1990503138, label %originalBBalteredBB
    i32 2119163913, label %originalBB12alteredBB
    i32 260383031, label %originalBB16alteredBB
    i32 -391478577, label %originalBB22alteredBB
    i32 -291467855, label %originalBB41alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload52 = load volatile i1, i1* %.reg2mem51
  %9 = xor i1 %.reload, true
  %10 = xor i1 %.reload52, true
  %11 = xor i1 false, true
  %12 = and i1 %9, false
  %13 = and i1 %.reload, %11
  %14 = and i1 %10, false
  %15 = and i1 %.reload52, %11
  %16 = or i1 %12, %13
  %17 = or i1 %14, %15
  %18 = xor i1 %16, %17
  %19 = or i1 %9, %10
  %20 = xor i1 %19, true
  %21 = or i1 false, %11
  %22 = and i1 %20, %21
  %23 = or i1 %18, %22
  %24 = or i1 %.reload, %.reload52
  %25 = select i1 %23, i32 -1461021774, i32 1990503138
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %n = alloca i32, align 4
  store i32* %n, i32** %n.reg2mem
  %total = alloca i32, align 4
  store i32* %total, i32** %total.reg2mem
  %length = alloca i32, align 4
  store i32* %length, i32** %length.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %prev = alloca i32, align 4
  store i32* %prev, i32** %prev.reg2mem
  %curr = alloca i32, align 4
  store i32* %curr, i32** %curr.reg2mem
  %retval.reload56 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload56, align 4
  %argc.addr.reload58 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload58, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload60 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload60, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload57 = load volatile i32*, i32** %argc.addr.reg2mem
  %26 = load i32, i32* %argc.addr.reload57, align 4, !dbg !22
  %cmp = icmp sle i32 %26, 1, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %27 = load i32, i32* @x
  %28 = load i32, i32* @y
  %29 = add i32 %27, -1029108986
  %30 = sub i32 %29, 1
  %31 = sub i32 %30, -1029108986
  %32 = sub i32 %27, 1
  %33 = mul i32 %27, %31
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %28, 10
  %37 = xor i1 %35, true
  %38 = xor i1 %36, true
  %39 = xor i1 false, true
  %40 = and i1 %37, false
  %41 = and i1 %35, %39
  %42 = and i1 %38, false
  %43 = and i1 %36, %39
  %44 = or i1 %40, %41
  %45 = or i1 %42, %43
  %46 = xor i1 %44, %45
  %47 = or i1 %37, %38
  %48 = xor i1 %47, true
  %49 = or i1 false, %39
  %50 = and i1 %48, %49
  %51 = or i1 %46, %50
  %52 = or i1 %35, %36
  %53 = select i1 %51, i32 -1979143727, i32 1990503138
  store i32 %53, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %54 = select i1 %cmp.reload, i32 663028514, i32 1294521603
  store i32 %54, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %55 = load i32, i32* @x
  %56 = load i32, i32* @y
  %57 = sub i32 %55, -735925583
  %58 = sub i32 %57, 1
  %59 = add i32 %58, -735925583
  %60 = sub i32 %55, 1
  %61 = mul i32 %55, %59
  %62 = urem i32 %61, 2
  %63 = icmp eq i32 %62, 0
  %64 = icmp slt i32 %56, 10
  %65 = xor i1 %63, true
  %66 = xor i1 %64, true
  %67 = xor i1 true, true
  %68 = and i1 %65, true
  %69 = and i1 %63, %67
  %70 = and i1 %66, true
  %71 = and i1 %64, %67
  %72 = or i1 %68, %69
  %73 = or i1 %70, %71
  %74 = xor i1 %72, %73
  %75 = or i1 %65, %66
  %76 = xor i1 %75, true
  %77 = or i1 true, %67
  %78 = and i1 %76, %77
  %79 = or i1 %74, %78
  %80 = or i1 %63, %64
  %81 = select i1 %79, i32 -710198540, i32 2119163913
  store i32 %81, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  %retval.reload55 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload55, align 4, !dbg !25
  %82 = load i32, i32* @x
  %83 = load i32, i32* @y
  %84 = sub i32 0, 1
  %85 = add i32 %82, %84
  %86 = sub i32 %82, 1
  %87 = mul i32 %82, %85
  %88 = urem i32 %87, 2
  %89 = icmp eq i32 %88, 0
  %90 = icmp slt i32 %83, 10
  %91 = xor i1 %89, true
  %92 = xor i1 %90, true
  %93 = xor i1 true, true
  %94 = and i1 %91, true
  %95 = and i1 %89, %93
  %96 = and i1 %92, true
  %97 = and i1 %90, %93
  %98 = or i1 %94, %95
  %99 = or i1 %96, %97
  %100 = xor i1 %98, %99
  %101 = or i1 %91, %92
  %102 = xor i1 %101, true
  %103 = or i1 true, %93
  %104 = and i1 %102, %103
  %105 = or i1 %100, %104
  %106 = or i1 %89, %90
  %107 = select i1 %105, i32 -1775406196, i32 2119163913
  store i32 %107, i32* %switchVar
  br label %loopEnd

originalBBpart214:                                ; preds = %loopEntry
  store i32 -460069920, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !27, metadata !DIExpression()), !dbg !28
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %108 = load i32, i32* %argc.addr.reload, align 4, !dbg !29
  %109 = sub i32 %108, 1579993591
  %110 = sub i32 %109, 1
  %111 = add i32 %110, 1579993591
  %sub = sub nsw i32 %108, 1, !dbg !30
  %n.reload61 = load volatile i32*, i32** %n.reg2mem
  store i32 %111, i32* %n.reload61, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %total, metadata !31, metadata !DIExpression()), !dbg !32
  %total.reload68 = load volatile i32*, i32** %total.reg2mem
  store i32 0, i32* %total.reload68, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %length, metadata !33, metadata !DIExpression()), !dbg !34
  %length.reload75 = load volatile i32*, i32** %length.reg2mem
  store i32 1, i32* %length.reload75, align 4, !dbg !34
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  %i.reload82 = load volatile i32*, i32** %i.reg2mem
  store i32 2, i32* %i.reload82, align 4, !dbg !37
  store i32 -1562192449, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload81 = load volatile i32*, i32** %i.reg2mem
  %112 = load i32, i32* %i.reload81, align 4, !dbg !38
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %113 = load i32, i32* %n.reload, align 4, !dbg !40
  %cmp1 = icmp sle i32 %112, %113, !dbg !41
  %114 = select i1 %cmp1, i32 928413255, i32 -401177337
  store i32 %114, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %prev, metadata !42, metadata !DIExpression()), !dbg !44
  %argv.addr.reload59 = load volatile i8***, i8**** %argv.addr.reg2mem
  %115 = load i8**, i8*** %argv.addr.reload59, align 8, !dbg !45
  %i.reload80 = load volatile i32*, i32** %i.reg2mem
  %116 = load i32, i32* %i.reload80, align 4, !dbg !46
  %117 = sub i32 %116, -1985622728
  %118 = sub i32 %117, 1
  %119 = add i32 %118, -1985622728
  %sub2 = sub nsw i32 %116, 1, !dbg !47
  %idxprom = sext i32 %119 to i64, !dbg !45
  %arrayidx = getelementptr inbounds i8*, i8** %115, i64 %idxprom, !dbg !45
  %120 = load i8*, i8** %arrayidx, align 8, !dbg !45
  %call = call i32 @atoi(i8* %120), !dbg !48
  %prev.reload83 = load volatile i32*, i32** %prev.reg2mem
  store i32 %call, i32* %prev.reload83, align 4, !dbg !44
  call void @llvm.dbg.declare(metadata i32* %curr, metadata !49, metadata !DIExpression()), !dbg !50
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %121 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !51
  %i.reload79 = load volatile i32*, i32** %i.reg2mem
  %122 = load i32, i32* %i.reload79, align 4, !dbg !52
  %idxprom3 = sext i32 %122 to i64, !dbg !51
  %arrayidx4 = getelementptr inbounds i8*, i8** %121, i64 %idxprom3, !dbg !51
  %123 = load i8*, i8** %arrayidx4, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %123), !dbg !53
  %curr.reload84 = load volatile i32*, i32** %curr.reg2mem
  store i32 %call5, i32* %curr.reload84, align 4, !dbg !50
  %curr.reload = load volatile i32*, i32** %curr.reg2mem
  %124 = load i32, i32* %curr.reload, align 4, !dbg !54
  %prev.reload = load volatile i32*, i32** %prev.reg2mem
  %125 = load i32, i32* %prev.reload, align 4, !dbg !56
  %cmp6 = icmp sgt i32 %124, %125, !dbg !57
  %126 = select i1 %cmp6, i32 -1098272661, i32 -2096427505
  store i32 %126, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %127 = load i32, i32* @x
  %128 = load i32, i32* @y
  %129 = sub i32 %127, 1019969791
  %130 = sub i32 %129, 1
  %131 = add i32 %130, 1019969791
  %132 = sub i32 %127, 1
  %133 = mul i32 %127, %131
  %134 = urem i32 %133, 2
  %135 = icmp eq i32 %134, 0
  %136 = icmp slt i32 %128, 10
  %137 = and i1 %135, %136
  %138 = xor i1 %135, %136
  %139 = or i1 %137, %138
  %140 = or i1 %135, %136
  %141 = select i1 %139, i32 -272578632, i32 260383031
  store i32 %141, i32* %switchVar
  br label %loopEnd

originalBB16:                                     ; preds = %loopEntry
  %length.reload74 = load volatile i32*, i32** %length.reg2mem
  %142 = load i32, i32* %length.reload74, align 4, !dbg !58
  %143 = sub i32 %142, 887764088
  %144 = add i32 %143, 1
  %145 = add i32 %144, 887764088
  %inc = add nsw i32 %142, 1, !dbg !58
  %length.reload73 = load volatile i32*, i32** %length.reg2mem
  store i32 %145, i32* %length.reload73, align 4, !dbg !58
  %146 = load i32, i32* @x
  %147 = load i32, i32* @y
  %148 = sub i32 0, 1
  %149 = add i32 %146, %148
  %150 = sub i32 %146, 1
  %151 = mul i32 %146, %149
  %152 = urem i32 %151, 2
  %153 = icmp eq i32 %152, 0
  %154 = icmp slt i32 %147, 10
  %155 = xor i1 %153, true
  %156 = xor i1 %154, true
  %157 = xor i1 false, true
  %158 = and i1 %155, false
  %159 = and i1 %153, %157
  %160 = and i1 %156, false
  %161 = and i1 %154, %157
  %162 = or i1 %158, %159
  %163 = or i1 %160, %161
  %164 = xor i1 %162, %163
  %165 = or i1 %155, %156
  %166 = xor i1 %165, true
  %167 = or i1 false, %157
  %168 = and i1 %166, %167
  %169 = or i1 %164, %168
  %170 = or i1 %153, %154
  %171 = select i1 %169, i32 -1520508704, i32 260383031
  store i32 %171, i32* %switchVar
  br label %loopEnd

originalBBpart220:                                ; preds = %loopEntry
  store i32 -1351862808, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %length.reload72 = load volatile i32*, i32** %length.reg2mem
  store i32 1, i32* %length.reload72, align 4, !dbg !60
  store i32 -1351862808, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  %172 = load i32, i32* @x
  %173 = load i32, i32* @y
  %174 = sub i32 %172, -220529675
  %175 = sub i32 %174, 1
  %176 = add i32 %175, -220529675
  %177 = sub i32 %172, 1
  %178 = mul i32 %172, %176
  %179 = urem i32 %178, 2
  %180 = icmp eq i32 %179, 0
  %181 = icmp slt i32 %173, 10
  %182 = xor i1 %180, true
  %183 = xor i1 %181, true
  %184 = xor i1 true, true
  %185 = and i1 %182, true
  %186 = and i1 %180, %184
  %187 = and i1 %183, true
  %188 = and i1 %181, %184
  %189 = or i1 %185, %186
  %190 = or i1 %187, %188
  %191 = xor i1 %189, %190
  %192 = or i1 %182, %183
  %193 = xor i1 %192, true
  %194 = or i1 true, %184
  %195 = and i1 %193, %194
  %196 = or i1 %191, %195
  %197 = or i1 %180, %181
  %198 = select i1 %196, i32 1137229511, i32 -391478577
  store i32 %198, i32* %switchVar
  br label %loopEnd

originalBB22:                                     ; preds = %loopEntry
  %length.reload71 = load volatile i32*, i32** %length.reg2mem
  %199 = load i32, i32* %length.reload71, align 4, !dbg !62
  %total.reload67 = load volatile i32*, i32** %total.reg2mem
  %200 = load i32, i32* %total.reload67, align 4, !dbg !63
  %201 = sub i32 0, %199
  %202 = sub i32 %200, %201
  %add = add nsw i32 %200, %199, !dbg !63
  %total.reload66 = load volatile i32*, i32** %total.reg2mem
  store i32 %202, i32* %total.reload66, align 4, !dbg !63
  %203 = load i32, i32* @x
  %204 = load i32, i32* @y
  %205 = sub i32 0, 1
  %206 = add i32 %203, %205
  %207 = sub i32 %203, 1
  %208 = mul i32 %203, %206
  %209 = urem i32 %208, 2
  %210 = icmp eq i32 %209, 0
  %211 = icmp slt i32 %204, 10
  %212 = xor i1 %210, true
  %213 = xor i1 %211, true
  %214 = xor i1 true, true
  %215 = and i1 %212, true
  %216 = and i1 %210, %214
  %217 = and i1 %213, true
  %218 = and i1 %211, %214
  %219 = or i1 %215, %216
  %220 = or i1 %217, %218
  %221 = xor i1 %219, %220
  %222 = or i1 %212, %213
  %223 = xor i1 %222, true
  %224 = or i1 true, %214
  %225 = and i1 %223, %224
  %226 = or i1 %221, %225
  %227 = or i1 %210, %211
  %228 = select i1 %226, i32 1761302573, i32 -391478577
  store i32 %228, i32* %switchVar
  br label %loopEnd

originalBBpart239:                                ; preds = %loopEntry
  store i32 1115990198, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %229 = load i32, i32* @x
  %230 = load i32, i32* @y
  %231 = sub i32 %229, -1148692017
  %232 = sub i32 %231, 1
  %233 = add i32 %232, -1148692017
  %234 = sub i32 %229, 1
  %235 = mul i32 %229, %233
  %236 = urem i32 %235, 2
  %237 = icmp eq i32 %236, 0
  %238 = icmp slt i32 %230, 10
  %239 = xor i1 %237, true
  %240 = xor i1 %238, true
  %241 = xor i1 true, true
  %242 = and i1 %239, true
  %243 = and i1 %237, %241
  %244 = and i1 %240, true
  %245 = and i1 %238, %241
  %246 = or i1 %242, %243
  %247 = or i1 %244, %245
  %248 = xor i1 %246, %247
  %249 = or i1 %239, %240
  %250 = xor i1 %249, true
  %251 = or i1 true, %241
  %252 = and i1 %250, %251
  %253 = or i1 %248, %252
  %254 = or i1 %237, %238
  %255 = select i1 %253, i32 700622654, i32 -291467855
  store i32 %255, i32* %switchVar
  br label %loopEnd

originalBB41:                                     ; preds = %loopEntry
  %i.reload78 = load volatile i32*, i32** %i.reg2mem
  %256 = load i32, i32* %i.reload78, align 4, !dbg !64
  %257 = sub i32 %256, 1836730418
  %258 = add i32 %257, 1
  %259 = add i32 %258, 1836730418
  %inc9 = add nsw i32 %256, 1, !dbg !64
  %i.reload77 = load volatile i32*, i32** %i.reg2mem
  store i32 %259, i32* %i.reload77, align 4, !dbg !64
  %260 = load i32, i32* @x
  %261 = load i32, i32* @y
  %262 = sub i32 0, 1
  %263 = add i32 %260, %262
  %264 = sub i32 %260, 1
  %265 = mul i32 %260, %263
  %266 = urem i32 %265, 2
  %267 = icmp eq i32 %266, 0
  %268 = icmp slt i32 %261, 10
  %269 = xor i1 %267, true
  %270 = xor i1 %268, true
  %271 = xor i1 false, true
  %272 = and i1 %269, false
  %273 = and i1 %267, %271
  %274 = and i1 %270, false
  %275 = and i1 %268, %271
  %276 = or i1 %272, %273
  %277 = or i1 %274, %275
  %278 = xor i1 %276, %277
  %279 = or i1 %269, %270
  %280 = xor i1 %279, true
  %281 = or i1 false, %271
  %282 = and i1 %280, %281
  %283 = or i1 %278, %282
  %284 = or i1 %267, %268
  %285 = select i1 %283, i32 973520241, i32 -291467855
  store i32 %285, i32* %switchVar
  br label %loopEnd

originalBBpart248:                                ; preds = %loopEntry
  store i32 -1562192449, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %total.reload65 = load volatile i32*, i32** %total.reg2mem
  %286 = load i32, i32* %total.reload65, align 4, !dbg !65
  %287 = sub i32 %286, -830261985
  %288 = add i32 %287, 1
  %289 = add i32 %288, -830261985
  %add10 = add nsw i32 %286, 1, !dbg !65
  %total.reload64 = load volatile i32*, i32** %total.reg2mem
  store i32 %289, i32* %total.reload64, align 4, !dbg !65
  %total.reload63 = load volatile i32*, i32** %total.reg2mem
  %290 = load i32, i32* %total.reload63, align 4, !dbg !66
  store i32 %290, i32* @result, align 4, !dbg !67
  %call11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !68
  %retval.reload54 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload54, align 4, !dbg !69
  store i32 -460069920, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload53 = load volatile i32*, i32** %retval.reg2mem
  %291 = load i32, i32* %retval.reload53, align 4, !dbg !70
  ret i32 %291, !dbg !70

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %totalalteredBB = alloca i32, align 4
  %lengthalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %prevalteredBB = alloca i32, align 4
  %curralteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !71, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !77, metadata !DIExpression()), !dbg !21
  %292 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %292, 1, !dbg !24
  store i32 -1461021774, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload, align 4, !dbg !25
  store i32 -710198540, i32* %switchVar
  br label %loopEnd

originalBB16alteredBB:                            ; preds = %loopEntry
  %length.reload70 = load volatile i32*, i32** %length.reg2mem
  %293 = load i32, i32* %length.reload70, align 4, !dbg !58
  %294 = sub i32 %293, -200877912
  %295 = sub i32 %294, 1
  %296 = add i32 %295, -200877912
  %_ = sub i32 %293, 1
  %gen = mul i32 %296, 1
  %297 = sub i32 0, 1511765924
  %298 = sub i32 %297, %293
  %299 = add i32 %298, 1511765924
  %_17 = sub i32 0, %293
  %300 = sub i32 0, 1
  %301 = sub i32 %299, %300
  %gen18 = add i32 %299, 1
  %302 = sub i32 0, 1
  %303 = sub i32 %293, %302
  %incalteredBB = add nsw i32 %293, 1, !dbg !58
  %length.reload69 = load volatile i32*, i32** %length.reg2mem
  store i32 %303, i32* %length.reload69, align 4, !dbg !58
  store i32 -272578632, i32* %switchVar
  br label %loopEnd

originalBB22alteredBB:                            ; preds = %loopEntry
  %length.reload = load volatile i32*, i32** %length.reg2mem
  %304 = load i32, i32* %length.reload, align 4, !dbg !62
  %total.reload62 = load volatile i32*, i32** %total.reg2mem
  %305 = load i32, i32* %total.reload62, align 4, !dbg !63
  %306 = sub i32 0, %305
  %307 = add i32 0, %306
  %_23 = sub i32 0, %305
  %308 = add i32 %307, 272806028
  %309 = add i32 %308, %304
  %310 = sub i32 %309, 272806028
  %gen24 = add i32 %307, %304
  %311 = add i32 %305, 1849836676
  %312 = sub i32 %311, %304
  %313 = sub i32 %312, 1849836676
  %_25 = sub i32 %305, %304
  %gen26 = mul i32 %313, %304
  %314 = sub i32 0, %304
  %315 = add i32 %305, %314
  %_27 = sub i32 %305, %304
  %gen28 = mul i32 %315, %304
  %316 = sub i32 0, -711036788
  %317 = sub i32 %316, %305
  %318 = add i32 %317, -711036788
  %_29 = sub i32 0, %305
  %319 = add i32 %318, 375587048
  %320 = add i32 %319, %304
  %321 = sub i32 %320, 375587048
  %gen30 = add i32 %318, %304
  %_31 = shl i32 %305, %304
  %_32 = shl i32 %305, %304
  %322 = add i32 0, 779860013
  %323 = sub i32 %322, %305
  %324 = sub i32 %323, 779860013
  %_33 = sub i32 0, %305
  %325 = add i32 %324, -356496754
  %326 = add i32 %325, %304
  %327 = sub i32 %326, -356496754
  %gen34 = add i32 %324, %304
  %_35 = shl i32 %305, %304
  %328 = add i32 0, 1594311020
  %329 = sub i32 %328, %305
  %330 = sub i32 %329, 1594311020
  %_36 = sub i32 0, %305
  %331 = sub i32 0, %330
  %332 = sub i32 0, %304
  %333 = add i32 %331, %332
  %334 = sub i32 0, %333
  %gen37 = add i32 %330, %304
  %335 = sub i32 %305, 693262417
  %336 = add i32 %335, %304
  %337 = add i32 %336, 693262417
  %addalteredBB = add nsw i32 %305, %304, !dbg !63
  %total.reload = load volatile i32*, i32** %total.reg2mem
  store i32 %337, i32* %total.reload, align 4, !dbg !63
  store i32 1137229511, i32* %switchVar
  br label %loopEnd

originalBB41alteredBB:                            ; preds = %loopEntry
  %i.reload76 = load volatile i32*, i32** %i.reg2mem
  %338 = load i32, i32* %i.reload76, align 4, !dbg !64
  %_42 = shl i32 %338, 1
  %339 = add i32 %338, -966755772
  %340 = sub i32 %339, 1
  %341 = sub i32 %340, -966755772
  %_43 = sub i32 %338, 1
  %gen44 = mul i32 %341, 1
  %342 = add i32 %338, -688200934
  %343 = sub i32 %342, 1
  %344 = sub i32 %343, -688200934
  %_45 = sub i32 %338, 1
  %gen46 = mul i32 %344, 1
  %345 = add i32 %338, -866256459
  %346 = add i32 %345, 1
  %347 = sub i32 %346, -866256459
  %inc9alteredBB = add nsw i32 %338, 1, !dbg !64
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %347, i32* %i.reload, align 4, !dbg !64
  store i32 700622654, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB41alteredBB, %originalBB22alteredBB, %originalBB16alteredBB, %originalBB12alteredBB, %originalBBalteredBB, %for.end, %originalBBpart248, %originalBB41, %for.inc, %originalBBpart239, %originalBB22, %if.end8, %if.else, %originalBBpart220, %originalBB16, %if.then7, %for.body, %for.cond, %if.end, %originalBBpart214, %originalBB12, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/increasing_subarrays.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 29, type: !13, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 29, type: !7)
!19 = !DILocation(line: 29, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 29, type: !15)
!21 = !DILocation(line: 29, column: 26, scope: !12)
!22 = !DILocation(line: 30, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 9)
!24 = !DILocation(line: 30, column: 14, scope: !23)
!25 = !DILocation(line: 31, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 30, column: 20)
!27 = !DILocalVariable(name: "n", scope: !12, file: !6, line: 34, type: !7)
!28 = !DILocation(line: 34, column: 9, scope: !12)
!29 = !DILocation(line: 34, column: 13, scope: !12)
!30 = !DILocation(line: 34, column: 18, scope: !12)
!31 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 35, type: !7)
!32 = !DILocation(line: 35, column: 9, scope: !12)
!33 = !DILocalVariable(name: "length", scope: !12, file: !6, line: 36, type: !7)
!34 = !DILocation(line: 36, column: 9, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 38, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 38, column: 5)
!37 = !DILocation(line: 38, column: 14, scope: !36)
!38 = !DILocation(line: 38, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !36, file: !6, line: 38, column: 5)
!40 = !DILocation(line: 38, column: 26, scope: !39)
!41 = !DILocation(line: 38, column: 23, scope: !39)
!42 = !DILocalVariable(name: "prev", scope: !43, file: !6, line: 39, type: !7)
!43 = distinct !DILexicalBlock(scope: !39, file: !6, line: 38, column: 34)
!44 = !DILocation(line: 39, column: 13, scope: !43)
!45 = !DILocation(line: 39, column: 25, scope: !43)
!46 = !DILocation(line: 39, column: 30, scope: !43)
!47 = !DILocation(line: 39, column: 32, scope: !43)
!48 = !DILocation(line: 39, column: 20, scope: !43)
!49 = !DILocalVariable(name: "curr", scope: !43, file: !6, line: 40, type: !7)
!50 = !DILocation(line: 40, column: 13, scope: !43)
!51 = !DILocation(line: 40, column: 25, scope: !43)
!52 = !DILocation(line: 40, column: 30, scope: !43)
!53 = !DILocation(line: 40, column: 20, scope: !43)
!54 = !DILocation(line: 41, column: 13, scope: !55)
!55 = distinct !DILexicalBlock(scope: !43, file: !6, line: 41, column: 13)
!56 = !DILocation(line: 41, column: 20, scope: !55)
!57 = !DILocation(line: 41, column: 18, scope: !55)
!58 = !DILocation(line: 42, column: 19, scope: !59)
!59 = distinct !DILexicalBlock(scope: !55, file: !6, line: 41, column: 26)
!60 = !DILocation(line: 44, column: 20, scope: !61)
!61 = distinct !DILexicalBlock(scope: !55, file: !6, line: 43, column: 16)
!62 = !DILocation(line: 46, column: 18, scope: !43)
!63 = !DILocation(line: 46, column: 15, scope: !43)
!64 = !DILocation(line: 38, column: 30, scope: !39)
!65 = !DILocation(line: 50, column: 11, scope: !12)
!66 = !DILocation(line: 53, column: 14, scope: !12)
!67 = !DILocation(line: 53, column: 12, scope: !12)
!68 = !DILocation(line: 55, column: 5, scope: !12)
!69 = !DILocation(line: 57, column: 5, scope: !12)
!70 = !DILocation(line: 58, column: 1, scope: !12)
!71 = !DILocalVariable(name: "argc", arg: 1, scope: !72, file: !6, line: 29, type: !7)
!72 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 29, type: !13, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !73, retainedNodes: !4)
!73 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !74, splitDebugInlining: false, nameTableKind: None)
!74 = !{!75}
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(name: "result", scope: !73, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!77 = !DILocalVariable(name: "argv", arg: 2, scope: !72, file: !6, line: 29, type: !15)

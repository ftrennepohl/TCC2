; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/second_largest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/second_largest.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp9.reg2mem = alloca i1
  %cmp6.reg2mem = alloca i1
  %cmp3.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %temp.reg2mem = alloca i32*
  %second.reg2mem = alloca i32*
  %first.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem43 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = add i32 %0, -1660384468
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -1660384468
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem43
  %switchVar = alloca i32
  store i32 -1187563724, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar42 = load i32, i32* %switchVar
  switch i32 %switchVar42, label %switchDefault [
    i32 -1187563724, label %first41
    i32 -875243305, label %originalBB
    i32 1008244122, label %originalBBpart2
    i32 1849563328, label %if.then
    i32 -175531780, label %if.end
    i32 -748586533, label %originalBB17
    i32 318620870, label %originalBBpart219
    i32 70518851, label %if.then4
    i32 -18816030, label %originalBB21
    i32 -673321240, label %originalBBpart223
    i32 1459664417, label %if.end5
    i32 -1286755824, label %for.cond
    i32 1639587383, label %originalBB25
    i32 868014151, label %originalBBpart227
    i32 -1664300782, label %for.body
    i32 10884687, label %originalBB29
    i32 -27533831, label %originalBBpart231
    i32 -2120624522, label %if.then10
    i32 -427598210, label %if.else
    i32 -1654480508, label %land.lhs.true
    i32 1256921979, label %if.then13
    i32 -1417850808, label %if.end14
    i32 -2092613060, label %originalBB33
    i32 -321718758, label %originalBBpart235
    i32 1000477830, label %if.end15
    i32 -876737653, label %originalBB37
    i32 295588237, label %originalBBpart239
    i32 1145015980, label %for.inc
    i32 1388715484, label %for.end
    i32 1537887961, label %return
    i32 1255508280, label %originalBBalteredBB
    i32 -1835721496, label %originalBB17alteredBB
    i32 -1710037872, label %originalBB21alteredBB
    i32 1550186268, label %originalBB25alteredBB
    i32 -1157761390, label %originalBB29alteredBB
    i32 430125753, label %originalBB33alteredBB
    i32 1849385212, label %originalBB37alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first41:                                          ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload44 = load volatile i1, i1* %.reg2mem43
  %10 = and i1 %.reload, %.reload44
  %11 = xor i1 %.reload, %.reload44
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload44
  %14 = select i1 %12, i32 -875243305, i32 1255508280
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %first = alloca i32, align 4
  store i32* %first, i32** %first.reg2mem
  %second = alloca i32, align 4
  store i32* %second, i32** %second.reg2mem
  %temp = alloca i32, align 4
  store i32* %temp, i32** %temp.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %retval.reload47 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload47, align 4
  %argc.addr.reload50 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload50, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload56 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload56, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload49 = load volatile i32*, i32** %argc.addr.reg2mem
  %15 = load i32, i32* %argc.addr.reload49, align 4, !dbg !22
  %cmp = icmp sle i32 %15, 2, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = add i32 %16, 1947253893
  %19 = sub i32 %18, 1
  %20 = sub i32 %19, 1947253893
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = xor i1 %24, true
  %27 = xor i1 %25, true
  %28 = xor i1 true, true
  %29 = and i1 %26, true
  %30 = and i1 %24, %28
  %31 = and i1 %27, true
  %32 = and i1 %25, %28
  %33 = or i1 %29, %30
  %34 = or i1 %31, %32
  %35 = xor i1 %33, %34
  %36 = or i1 %26, %27
  %37 = xor i1 %36, true
  %38 = or i1 true, %28
  %39 = and i1 %37, %38
  %40 = or i1 %35, %39
  %41 = or i1 %24, %25
  %42 = select i1 %40, i32 1008244122, i32 1255508280
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %43 = select i1 %cmp.reload, i32 1849563328, i32 -175531780
  store i32 %43, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload46 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload46, align 4, !dbg !25
  store i32 1537887961, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %first, metadata !27, metadata !DIExpression()), !dbg !28
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = sub i32 0, 1
  %47 = add i32 %44, %46
  %48 = sub i32 %44, 1
  %49 = mul i32 %44, %47
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %45, 10
  %53 = xor i1 %51, true
  %54 = xor i1 %52, true
  %55 = xor i1 false, true
  %56 = and i1 %53, false
  %57 = and i1 %51, %55
  %58 = and i1 %54, false
  %59 = and i1 %52, %55
  %60 = or i1 %56, %57
  %61 = or i1 %58, %59
  %62 = xor i1 %60, %61
  %63 = or i1 %53, %54
  %64 = xor i1 %63, true
  %65 = or i1 false, %55
  %66 = and i1 %64, %65
  %67 = or i1 %62, %66
  %68 = or i1 %51, %52
  %69 = select i1 %67, i32 -748586533, i32 -1835721496
  store i32 %69, i32* %switchVar
  br label %loopEnd

originalBB17:                                     ; preds = %loopEntry
  %argv.addr.reload55 = load volatile i8***, i8**** %argv.addr.reg2mem
  %70 = load i8**, i8*** %argv.addr.reload55, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %70, i64 1, !dbg !29
  %71 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %71), !dbg !30
  %first.reload68 = load volatile i32*, i32** %first.reg2mem
  store i32 %call, i32* %first.reload68, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %second, metadata !31, metadata !DIExpression()), !dbg !32
  %argv.addr.reload54 = load volatile i8***, i8**** %argv.addr.reg2mem
  %72 = load i8**, i8*** %argv.addr.reload54, align 8, !dbg !33
  %arrayidx1 = getelementptr inbounds i8*, i8** %72, i64 2, !dbg !33
  %73 = load i8*, i8** %arrayidx1, align 8, !dbg !33
  %call2 = call i32 @atoi(i8* %73), !dbg !34
  %second.reload79 = load volatile i32*, i32** %second.reg2mem
  store i32 %call2, i32* %second.reload79, align 4, !dbg !32
  %second.reload78 = load volatile i32*, i32** %second.reg2mem
  %74 = load i32, i32* %second.reload78, align 4, !dbg !35
  %first.reload67 = load volatile i32*, i32** %first.reg2mem
  %75 = load i32, i32* %first.reload67, align 4, !dbg !37
  %cmp3 = icmp sgt i32 %74, %75, !dbg !38
  store i1 %cmp3, i1* %cmp3.reg2mem
  %76 = load i32, i32* @x
  %77 = load i32, i32* @y
  %78 = add i32 %76, -60227551
  %79 = sub i32 %78, 1
  %80 = sub i32 %79, -60227551
  %81 = sub i32 %76, 1
  %82 = mul i32 %76, %80
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %77, 10
  %86 = and i1 %84, %85
  %87 = xor i1 %84, %85
  %88 = or i1 %86, %87
  %89 = or i1 %84, %85
  %90 = select i1 %88, i32 318620870, i32 -1835721496
  store i32 %90, i32* %switchVar
  br label %loopEnd

originalBBpart219:                                ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %91 = select i1 %cmp3.reload, i32 70518851, i32 1459664417
  store i32 %91, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %temp, metadata !39, metadata !DIExpression()), !dbg !41
  %92 = load i32, i32* @x
  %93 = load i32, i32* @y
  %94 = sub i32 %92, -1937909663
  %95 = sub i32 %94, 1
  %96 = add i32 %95, -1937909663
  %97 = sub i32 %92, 1
  %98 = mul i32 %92, %96
  %99 = urem i32 %98, 2
  %100 = icmp eq i32 %99, 0
  %101 = icmp slt i32 %93, 10
  %102 = and i1 %100, %101
  %103 = xor i1 %100, %101
  %104 = or i1 %102, %103
  %105 = or i1 %100, %101
  %106 = select i1 %104, i32 -18816030, i32 -1710037872
  store i32 %106, i32* %switchVar
  br label %loopEnd

originalBB21:                                     ; preds = %loopEntry
  %first.reload66 = load volatile i32*, i32** %first.reg2mem
  %107 = load i32, i32* %first.reload66, align 4, !dbg !42
  %temp.reload82 = load volatile i32*, i32** %temp.reg2mem
  store i32 %107, i32* %temp.reload82, align 4, !dbg !41
  %second.reload77 = load volatile i32*, i32** %second.reg2mem
  %108 = load i32, i32* %second.reload77, align 4, !dbg !43
  %first.reload65 = load volatile i32*, i32** %first.reg2mem
  store i32 %108, i32* %first.reload65, align 4, !dbg !44
  %temp.reload81 = load volatile i32*, i32** %temp.reg2mem
  %109 = load i32, i32* %temp.reload81, align 4, !dbg !45
  %second.reload76 = load volatile i32*, i32** %second.reg2mem
  store i32 %109, i32* %second.reload76, align 4, !dbg !46
  %110 = load i32, i32* @x
  %111 = load i32, i32* @y
  %112 = sub i32 0, 1
  %113 = add i32 %110, %112
  %114 = sub i32 %110, 1
  %115 = mul i32 %110, %113
  %116 = urem i32 %115, 2
  %117 = icmp eq i32 %116, 0
  %118 = icmp slt i32 %111, 10
  %119 = xor i1 %117, true
  %120 = xor i1 %118, true
  %121 = xor i1 true, true
  %122 = and i1 %119, true
  %123 = and i1 %117, %121
  %124 = and i1 %120, true
  %125 = and i1 %118, %121
  %126 = or i1 %122, %123
  %127 = or i1 %124, %125
  %128 = xor i1 %126, %127
  %129 = or i1 %119, %120
  %130 = xor i1 %129, true
  %131 = or i1 true, %121
  %132 = and i1 %130, %131
  %133 = or i1 %128, %132
  %134 = or i1 %117, %118
  %135 = select i1 %133, i32 -673321240, i32 -1710037872
  store i32 %135, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  store i32 1459664417, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !47, metadata !DIExpression()), !dbg !49
  %i.reload88 = load volatile i32*, i32** %i.reg2mem
  store i32 3, i32* %i.reload88, align 4, !dbg !49
  store i32 -1286755824, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %136 = load i32, i32* @x
  %137 = load i32, i32* @y
  %138 = add i32 %136, 1284964140
  %139 = sub i32 %138, 1
  %140 = sub i32 %139, 1284964140
  %141 = sub i32 %136, 1
  %142 = mul i32 %136, %140
  %143 = urem i32 %142, 2
  %144 = icmp eq i32 %143, 0
  %145 = icmp slt i32 %137, 10
  %146 = xor i1 %144, true
  %147 = xor i1 %145, true
  %148 = xor i1 true, true
  %149 = and i1 %146, true
  %150 = and i1 %144, %148
  %151 = and i1 %147, true
  %152 = and i1 %145, %148
  %153 = or i1 %149, %150
  %154 = or i1 %151, %152
  %155 = xor i1 %153, %154
  %156 = or i1 %146, %147
  %157 = xor i1 %156, true
  %158 = or i1 true, %148
  %159 = and i1 %157, %158
  %160 = or i1 %155, %159
  %161 = or i1 %144, %145
  %162 = select i1 %160, i32 1639587383, i32 1550186268
  store i32 %162, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  %i.reload87 = load volatile i32*, i32** %i.reg2mem
  %163 = load i32, i32* %i.reload87, align 4, !dbg !50
  %argc.addr.reload48 = load volatile i32*, i32** %argc.addr.reg2mem
  %164 = load i32, i32* %argc.addr.reload48, align 4, !dbg !52
  %cmp6 = icmp slt i32 %163, %164, !dbg !53
  store i1 %cmp6, i1* %cmp6.reg2mem
  %165 = load i32, i32* @x
  %166 = load i32, i32* @y
  %167 = add i32 %165, -423100529
  %168 = sub i32 %167, 1
  %169 = sub i32 %168, -423100529
  %170 = sub i32 %165, 1
  %171 = mul i32 %165, %169
  %172 = urem i32 %171, 2
  %173 = icmp eq i32 %172, 0
  %174 = icmp slt i32 %166, 10
  %175 = xor i1 %173, true
  %176 = xor i1 %174, true
  %177 = xor i1 false, true
  %178 = and i1 %175, false
  %179 = and i1 %173, %177
  %180 = and i1 %176, false
  %181 = and i1 %174, %177
  %182 = or i1 %178, %179
  %183 = or i1 %180, %181
  %184 = xor i1 %182, %183
  %185 = or i1 %175, %176
  %186 = xor i1 %185, true
  %187 = or i1 false, %177
  %188 = and i1 %186, %187
  %189 = or i1 %184, %188
  %190 = or i1 %173, %174
  %191 = select i1 %189, i32 868014151, i32 1550186268
  store i32 %191, i32* %switchVar
  br label %loopEnd

originalBBpart227:                                ; preds = %loopEntry
  %cmp6.reload = load volatile i1, i1* %cmp6.reg2mem
  %192 = select i1 %cmp6.reload, i32 -1664300782, i32 1388715484
  store i32 %192, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !54, metadata !DIExpression()), !dbg !56
  %193 = load i32, i32* @x
  %194 = load i32, i32* @y
  %195 = sub i32 0, 1
  %196 = add i32 %193, %195
  %197 = sub i32 %193, 1
  %198 = mul i32 %193, %196
  %199 = urem i32 %198, 2
  %200 = icmp eq i32 %199, 0
  %201 = icmp slt i32 %194, 10
  %202 = and i1 %200, %201
  %203 = xor i1 %200, %201
  %204 = or i1 %202, %203
  %205 = or i1 %200, %201
  %206 = select i1 %204, i32 10884687, i32 -1157761390
  store i32 %206, i32* %switchVar
  br label %loopEnd

originalBB29:                                     ; preds = %loopEntry
  %argv.addr.reload53 = load volatile i8***, i8**** %argv.addr.reg2mem
  %207 = load i8**, i8*** %argv.addr.reload53, align 8, !dbg !57
  %i.reload86 = load volatile i32*, i32** %i.reg2mem
  %208 = load i32, i32* %i.reload86, align 4, !dbg !58
  %idxprom = sext i32 %208 to i64, !dbg !57
  %arrayidx7 = getelementptr inbounds i8*, i8** %207, i64 %idxprom, !dbg !57
  %209 = load i8*, i8** %arrayidx7, align 8, !dbg !57
  %call8 = call i32 @atoi(i8* %209), !dbg !59
  %value.reload95 = load volatile i32*, i32** %value.reg2mem
  store i32 %call8, i32* %value.reload95, align 4, !dbg !56
  %value.reload94 = load volatile i32*, i32** %value.reg2mem
  %210 = load i32, i32* %value.reload94, align 4, !dbg !60
  %first.reload64 = load volatile i32*, i32** %first.reg2mem
  %211 = load i32, i32* %first.reload64, align 4, !dbg !62
  %cmp9 = icmp sgt i32 %210, %211, !dbg !63
  store i1 %cmp9, i1* %cmp9.reg2mem
  %212 = load i32, i32* @x
  %213 = load i32, i32* @y
  %214 = sub i32 %212, 1088338834
  %215 = sub i32 %214, 1
  %216 = add i32 %215, 1088338834
  %217 = sub i32 %212, 1
  %218 = mul i32 %212, %216
  %219 = urem i32 %218, 2
  %220 = icmp eq i32 %219, 0
  %221 = icmp slt i32 %213, 10
  %222 = and i1 %220, %221
  %223 = xor i1 %220, %221
  %224 = or i1 %222, %223
  %225 = or i1 %220, %221
  %226 = select i1 %224, i32 -27533831, i32 -1157761390
  store i32 %226, i32* %switchVar
  br label %loopEnd

originalBBpart231:                                ; preds = %loopEntry
  %cmp9.reload = load volatile i1, i1* %cmp9.reg2mem
  %227 = select i1 %cmp9.reload, i32 -2120624522, i32 -427598210
  store i32 %227, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  %first.reload63 = load volatile i32*, i32** %first.reg2mem
  %228 = load i32, i32* %first.reload63, align 4, !dbg !64
  %second.reload75 = load volatile i32*, i32** %second.reg2mem
  store i32 %228, i32* %second.reload75, align 4, !dbg !66
  %value.reload93 = load volatile i32*, i32** %value.reg2mem
  %229 = load i32, i32* %value.reload93, align 4, !dbg !67
  %first.reload62 = load volatile i32*, i32** %first.reg2mem
  store i32 %229, i32* %first.reload62, align 4, !dbg !68
  store i32 1000477830, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %value.reload92 = load volatile i32*, i32** %value.reg2mem
  %230 = load i32, i32* %value.reload92, align 4, !dbg !69
  %second.reload74 = load volatile i32*, i32** %second.reg2mem
  %231 = load i32, i32* %second.reload74, align 4, !dbg !71
  %cmp11 = icmp sgt i32 %230, %231, !dbg !72
  %232 = select i1 %cmp11, i32 -1654480508, i32 -1417850808
  store i32 %232, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %value.reload91 = load volatile i32*, i32** %value.reg2mem
  %233 = load i32, i32* %value.reload91, align 4, !dbg !73
  %first.reload61 = load volatile i32*, i32** %first.reg2mem
  %234 = load i32, i32* %first.reload61, align 4, !dbg !74
  %cmp12 = icmp ne i32 %233, %234, !dbg !75
  %235 = select i1 %cmp12, i32 1256921979, i32 -1417850808
  store i32 %235, i32* %switchVar
  br label %loopEnd

if.then13:                                        ; preds = %loopEntry
  %value.reload90 = load volatile i32*, i32** %value.reg2mem
  %236 = load i32, i32* %value.reload90, align 4, !dbg !76
  %second.reload73 = load volatile i32*, i32** %second.reg2mem
  store i32 %236, i32* %second.reload73, align 4, !dbg !78
  store i32 -1417850808, i32* %switchVar
  br label %loopEnd

if.end14:                                         ; preds = %loopEntry
  %237 = load i32, i32* @x
  %238 = load i32, i32* @y
  %239 = sub i32 %237, -358776201
  %240 = sub i32 %239, 1
  %241 = add i32 %240, -358776201
  %242 = sub i32 %237, 1
  %243 = mul i32 %237, %241
  %244 = urem i32 %243, 2
  %245 = icmp eq i32 %244, 0
  %246 = icmp slt i32 %238, 10
  %247 = xor i1 %245, true
  %248 = xor i1 %246, true
  %249 = xor i1 false, true
  %250 = and i1 %247, false
  %251 = and i1 %245, %249
  %252 = and i1 %248, false
  %253 = and i1 %246, %249
  %254 = or i1 %250, %251
  %255 = or i1 %252, %253
  %256 = xor i1 %254, %255
  %257 = or i1 %247, %248
  %258 = xor i1 %257, true
  %259 = or i1 false, %249
  %260 = and i1 %258, %259
  %261 = or i1 %256, %260
  %262 = or i1 %245, %246
  %263 = select i1 %261, i32 -2092613060, i32 430125753
  store i32 %263, i32* %switchVar
  br label %loopEnd

originalBB33:                                     ; preds = %loopEntry
  %264 = load i32, i32* @x
  %265 = load i32, i32* @y
  %266 = add i32 %264, 862071208
  %267 = sub i32 %266, 1
  %268 = sub i32 %267, 862071208
  %269 = sub i32 %264, 1
  %270 = mul i32 %264, %268
  %271 = urem i32 %270, 2
  %272 = icmp eq i32 %271, 0
  %273 = icmp slt i32 %265, 10
  %274 = xor i1 %272, true
  %275 = xor i1 %273, true
  %276 = xor i1 true, true
  %277 = and i1 %274, true
  %278 = and i1 %272, %276
  %279 = and i1 %275, true
  %280 = and i1 %273, %276
  %281 = or i1 %277, %278
  %282 = or i1 %279, %280
  %283 = xor i1 %281, %282
  %284 = or i1 %274, %275
  %285 = xor i1 %284, true
  %286 = or i1 true, %276
  %287 = and i1 %285, %286
  %288 = or i1 %283, %287
  %289 = or i1 %272, %273
  %290 = select i1 %288, i32 -321718758, i32 430125753
  store i32 %290, i32* %switchVar
  br label %loopEnd

originalBBpart235:                                ; preds = %loopEntry
  store i32 1000477830, i32* %switchVar
  br label %loopEnd

if.end15:                                         ; preds = %loopEntry
  %291 = load i32, i32* @x
  %292 = load i32, i32* @y
  %293 = sub i32 %291, -1822604832
  %294 = sub i32 %293, 1
  %295 = add i32 %294, -1822604832
  %296 = sub i32 %291, 1
  %297 = mul i32 %291, %295
  %298 = urem i32 %297, 2
  %299 = icmp eq i32 %298, 0
  %300 = icmp slt i32 %292, 10
  %301 = xor i1 %299, true
  %302 = xor i1 %300, true
  %303 = xor i1 true, true
  %304 = and i1 %301, true
  %305 = and i1 %299, %303
  %306 = and i1 %302, true
  %307 = and i1 %300, %303
  %308 = or i1 %304, %305
  %309 = or i1 %306, %307
  %310 = xor i1 %308, %309
  %311 = or i1 %301, %302
  %312 = xor i1 %311, true
  %313 = or i1 true, %303
  %314 = and i1 %312, %313
  %315 = or i1 %310, %314
  %316 = or i1 %299, %300
  %317 = select i1 %315, i32 -876737653, i32 1849385212
  store i32 %317, i32* %switchVar
  br label %loopEnd

originalBB37:                                     ; preds = %loopEntry
  %318 = load i32, i32* @x
  %319 = load i32, i32* @y
  %320 = sub i32 0, 1
  %321 = add i32 %318, %320
  %322 = sub i32 %318, 1
  %323 = mul i32 %318, %321
  %324 = urem i32 %323, 2
  %325 = icmp eq i32 %324, 0
  %326 = icmp slt i32 %319, 10
  %327 = xor i1 %325, true
  %328 = xor i1 %326, true
  %329 = xor i1 true, true
  %330 = and i1 %327, true
  %331 = and i1 %325, %329
  %332 = and i1 %328, true
  %333 = and i1 %326, %329
  %334 = or i1 %330, %331
  %335 = or i1 %332, %333
  %336 = xor i1 %334, %335
  %337 = or i1 %327, %328
  %338 = xor i1 %337, true
  %339 = or i1 true, %329
  %340 = and i1 %338, %339
  %341 = or i1 %336, %340
  %342 = or i1 %325, %326
  %343 = select i1 %341, i32 295588237, i32 1849385212
  store i32 %343, i32* %switchVar
  br label %loopEnd

originalBBpart239:                                ; preds = %loopEntry
  store i32 1145015980, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload85 = load volatile i32*, i32** %i.reg2mem
  %344 = load i32, i32* %i.reload85, align 4, !dbg !79
  %345 = sub i32 0, 1
  %346 = sub i32 %344, %345
  %inc = add nsw i32 %344, 1, !dbg !79
  %i.reload84 = load volatile i32*, i32** %i.reg2mem
  store i32 %346, i32* %i.reload84, align 4, !dbg !79
  store i32 -1286755824, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %second.reload72 = load volatile i32*, i32** %second.reg2mem
  %347 = load i32, i32* %second.reload72, align 4, !dbg !80
  store i32 %347, i32* @result, align 4, !dbg !81
  %call16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !82
  %retval.reload45 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload45, align 4, !dbg !83
  store i32 1537887961, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %348 = load i32, i32* %retval.reload, align 4, !dbg !84
  ret i32 %348, !dbg !84

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %firstalteredBB = alloca i32, align 4
  %secondalteredBB = alloca i32, align 4
  %tempalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !85, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !91, metadata !DIExpression()), !dbg !21
  %349 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %349, 2, !dbg !24
  store i32 -875243305, i32* %switchVar
  br label %loopEnd

originalBB17alteredBB:                            ; preds = %loopEntry
  %argv.addr.reload52 = load volatile i8***, i8**** %argv.addr.reg2mem
  %350 = load i8**, i8*** %argv.addr.reload52, align 8, !dbg !29
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %350, i64 1, !dbg !29
  %351 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !29
  %callalteredBB = call i32 @atoi(i8* %351), !dbg !30
  %first.reload60 = load volatile i32*, i32** %first.reg2mem
  store i32 %callalteredBB, i32* %first.reload60, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !92, metadata !DIExpression()), !dbg !32
  %argv.addr.reload51 = load volatile i8***, i8**** %argv.addr.reg2mem
  %352 = load i8**, i8*** %argv.addr.reload51, align 8, !dbg !33
  %arrayidx1alteredBB = getelementptr inbounds i8*, i8** %352, i64 2, !dbg !33
  %353 = load i8*, i8** %arrayidx1alteredBB, align 8, !dbg !33
  %call2alteredBB = call i32 @atoi(i8* %353), !dbg !34
  %second.reload71 = load volatile i32*, i32** %second.reg2mem
  store i32 %call2alteredBB, i32* %second.reload71, align 4, !dbg !32
  %second.reload70 = load volatile i32*, i32** %second.reg2mem
  %354 = load i32, i32* %second.reload70, align 4, !dbg !35
  %first.reload59 = load volatile i32*, i32** %first.reg2mem
  %355 = load i32, i32* %first.reload59, align 4, !dbg !37
  %cmp3alteredBB = icmp sgt i32 %354, %355, !dbg !38
  store i32 -748586533, i32* %switchVar
  br label %loopEnd

originalBB21alteredBB:                            ; preds = %loopEntry
  %first.reload58 = load volatile i32*, i32** %first.reg2mem
  %356 = load i32, i32* %first.reload58, align 4, !dbg !42
  %temp.reload80 = load volatile i32*, i32** %temp.reg2mem
  store i32 %356, i32* %temp.reload80, align 4, !dbg !41
  %second.reload69 = load volatile i32*, i32** %second.reg2mem
  %357 = load i32, i32* %second.reload69, align 4, !dbg !43
  %first.reload57 = load volatile i32*, i32** %first.reg2mem
  store i32 %357, i32* %first.reload57, align 4, !dbg !44
  %temp.reload = load volatile i32*, i32** %temp.reg2mem
  %358 = load i32, i32* %temp.reload, align 4, !dbg !45
  %second.reload = load volatile i32*, i32** %second.reg2mem
  store i32 %358, i32* %second.reload, align 4, !dbg !46
  store i32 -18816030, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  %i.reload83 = load volatile i32*, i32** %i.reg2mem
  %359 = load i32, i32* %i.reload83, align 4, !dbg !50
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %360 = load i32, i32* %argc.addr.reload, align 4, !dbg !52
  %cmp6alteredBB = icmp slt i32 %359, %360, !dbg !53
  store i32 1639587383, i32* %switchVar
  br label %loopEnd

originalBB29alteredBB:                            ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %361 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !57
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %362 = load i32, i32* %i.reload, align 4, !dbg !58
  %idxpromalteredBB = sext i32 %362 to i64, !dbg !57
  %arrayidx7alteredBB = getelementptr inbounds i8*, i8** %361, i64 %idxpromalteredBB, !dbg !57
  %363 = load i8*, i8** %arrayidx7alteredBB, align 8, !dbg !57
  %call8alteredBB = call i32 @atoi(i8* %363), !dbg !59
  %value.reload89 = load volatile i32*, i32** %value.reg2mem
  store i32 %call8alteredBB, i32* %value.reload89, align 4, !dbg !56
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %364 = load i32, i32* %value.reload, align 4, !dbg !60
  %first.reload = load volatile i32*, i32** %first.reg2mem
  %365 = load i32, i32* %first.reload, align 4, !dbg !62
  %cmp9alteredBB = icmp sgt i32 %364, %365, !dbg !63
  store i32 10884687, i32* %switchVar
  br label %loopEnd

originalBB33alteredBB:                            ; preds = %loopEntry
  store i32 -2092613060, i32* %switchVar
  br label %loopEnd

originalBB37alteredBB:                            ; preds = %loopEntry
  store i32 -876737653, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB37alteredBB, %originalBB33alteredBB, %originalBB29alteredBB, %originalBB25alteredBB, %originalBB21alteredBB, %originalBB17alteredBB, %originalBBalteredBB, %for.end, %for.inc, %originalBBpart239, %originalBB37, %if.end15, %originalBBpart235, %originalBB33, %if.end14, %if.then13, %land.lhs.true, %if.else, %if.then10, %originalBBpart231, %originalBB29, %for.body, %originalBBpart227, %originalBB25, %for.cond, %if.end5, %originalBBpart223, %originalBB21, %if.then4, %originalBBpart219, %originalBB17, %if.end, %if.then, %originalBBpart2, %originalBB, %first41, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/second_largest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/second_largest.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 21, type: !7)
!19 = !DILocation(line: 21, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 21, type: !15)
!21 = !DILocation(line: 21, column: 26, scope: !12)
!22 = !DILocation(line: 22, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 22, column: 9)
!24 = !DILocation(line: 22, column: 14, scope: !23)
!25 = !DILocation(line: 23, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 22, column: 20)
!27 = !DILocalVariable(name: "first", scope: !12, file: !6, line: 26, type: !7)
!28 = !DILocation(line: 26, column: 9, scope: !12)
!29 = !DILocation(line: 26, column: 22, scope: !12)
!30 = !DILocation(line: 26, column: 17, scope: !12)
!31 = !DILocalVariable(name: "second", scope: !12, file: !6, line: 27, type: !7)
!32 = !DILocation(line: 27, column: 9, scope: !12)
!33 = !DILocation(line: 27, column: 23, scope: !12)
!34 = !DILocation(line: 27, column: 18, scope: !12)
!35 = !DILocation(line: 29, column: 9, scope: !36)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 9)
!37 = !DILocation(line: 29, column: 18, scope: !36)
!38 = !DILocation(line: 29, column: 16, scope: !36)
!39 = !DILocalVariable(name: "temp", scope: !40, file: !6, line: 30, type: !7)
!40 = distinct !DILexicalBlock(scope: !36, file: !6, line: 29, column: 25)
!41 = !DILocation(line: 30, column: 13, scope: !40)
!42 = !DILocation(line: 30, column: 20, scope: !40)
!43 = !DILocation(line: 31, column: 17, scope: !40)
!44 = !DILocation(line: 31, column: 15, scope: !40)
!45 = !DILocation(line: 32, column: 18, scope: !40)
!46 = !DILocation(line: 32, column: 16, scope: !40)
!47 = !DILocalVariable(name: "i", scope: !48, file: !6, line: 35, type: !7)
!48 = distinct !DILexicalBlock(scope: !12, file: !6, line: 35, column: 5)
!49 = !DILocation(line: 35, column: 14, scope: !48)
!50 = !DILocation(line: 35, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !6, line: 35, column: 5)
!52 = !DILocation(line: 35, column: 25, scope: !51)
!53 = !DILocation(line: 35, column: 23, scope: !51)
!54 = !DILocalVariable(name: "value", scope: !55, file: !6, line: 36, type: !7)
!55 = distinct !DILexicalBlock(scope: !51, file: !6, line: 35, column: 36)
!56 = !DILocation(line: 36, column: 13, scope: !55)
!57 = !DILocation(line: 36, column: 26, scope: !55)
!58 = !DILocation(line: 36, column: 31, scope: !55)
!59 = !DILocation(line: 36, column: 21, scope: !55)
!60 = !DILocation(line: 37, column: 13, scope: !61)
!61 = distinct !DILexicalBlock(scope: !55, file: !6, line: 37, column: 13)
!62 = !DILocation(line: 37, column: 21, scope: !61)
!63 = !DILocation(line: 37, column: 19, scope: !61)
!64 = !DILocation(line: 38, column: 22, scope: !65)
!65 = distinct !DILexicalBlock(scope: !61, file: !6, line: 37, column: 28)
!66 = !DILocation(line: 38, column: 20, scope: !65)
!67 = !DILocation(line: 39, column: 21, scope: !65)
!68 = !DILocation(line: 39, column: 19, scope: !65)
!69 = !DILocation(line: 40, column: 20, scope: !70)
!70 = distinct !DILexicalBlock(scope: !61, file: !6, line: 40, column: 20)
!71 = !DILocation(line: 40, column: 28, scope: !70)
!72 = !DILocation(line: 40, column: 26, scope: !70)
!73 = !DILocation(line: 40, column: 38, scope: !70)
!74 = !DILocation(line: 40, column: 47, scope: !70)
!75 = !DILocation(line: 40, column: 44, scope: !70)
!76 = !DILocation(line: 41, column: 22, scope: !77)
!77 = distinct !DILexicalBlock(scope: !70, file: !6, line: 40, column: 54)
!78 = !DILocation(line: 41, column: 20, scope: !77)
!79 = !DILocation(line: 35, column: 31, scope: !51)
!80 = !DILocation(line: 46, column: 14, scope: !12)
!81 = !DILocation(line: 46, column: 12, scope: !12)
!82 = !DILocation(line: 48, column: 5, scope: !12)
!83 = !DILocation(line: 50, column: 5, scope: !12)
!84 = !DILocation(line: 51, column: 1, scope: !12)
!85 = !DILocalVariable(name: "argc", arg: 1, scope: !86, file: !6, line: 21, type: !7)
!86 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !87, retainedNodes: !4)
!87 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !88, splitDebugInlining: false, nameTableKind: None)
!88 = !{!89}
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(name: "result", scope: !87, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!91 = !DILocalVariable(name: "argv", arg: 2, scope: !86, file: !6, line: 21, type: !15)
!92 = !DILocalVariable(name: "second", scope: !93, file: !6, line: 27, type: !7)
!93 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !94, retainedNodes: !4)
!94 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !95, splitDebugInlining: false, nameTableKind: None)
!95 = !{!96}
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(name: "result", scope: !94, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)

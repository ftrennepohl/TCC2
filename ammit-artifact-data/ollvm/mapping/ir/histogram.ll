; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/histogram.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/histogram.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32 }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !18 {
entry:
  %.reg2mem130 = alloca i32
  %cmp.reg2mem = alloca i1
  %i33.reg2mem = alloca i32*
  %checksum.reg2mem = alloca i32*
  %j.reg2mem = alloca i32*
  %found.reg2mem = alloca i32*
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %hist_size.reg2mem = alloca i32*
  %hist.reg2mem = alloca %struct.Pair**
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem76 = alloca i1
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
  store i1 %8, i1* %.reg2mem76
  %switchVar = alloca i32
  store i32 540423422, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar75 = load i32, i32* %switchVar
  switch i32 %switchVar75, label %switchDefault [
    i32 540423422, label %first
    i32 1517059076, label %originalBB
    i32 -44591075, label %originalBBpart2
    i32 1469828103, label %if.then
    i32 -1867327988, label %if.end
    i32 474029738, label %if.then1
    i32 -421265072, label %originalBB49
    i32 -1848447946, label %originalBBpart251
    i32 -1977146919, label %if.end2
    i32 699842045, label %originalBB53
    i32 1018063500, label %originalBBpart255
    i32 1600328011, label %for.cond
    i32 1206113165, label %for.body
    i32 419100660, label %for.cond6
    i32 291478364, label %for.body9
    i32 1328261822, label %if.then15
    i32 -1787365384, label %originalBB57
    i32 -1636811541, label %originalBBpart260
    i32 -1425806369, label %if.end18
    i32 -456291551, label %for.inc
    i32 -850749552, label %originalBB62
    i32 1016044498, label %originalBBpart269
    i32 2097713645, label %for.end
    i32 -663046344, label %if.then21
    i32 1714193025, label %if.end29
    i32 1771568577, label %for.inc30
    i32 1482947309, label %for.end32
    i32 1002487613, label %for.cond34
    i32 -989740673, label %for.body37
    i32 -2029330950, label %for.inc45
    i32 -704946157, label %for.end47
    i32 -592063119, label %return
    i32 1641861614, label %originalBB71
    i32 -1968690433, label %originalBBpart273
    i32 -515194700, label %originalBBalteredBB
    i32 -341455186, label %originalBB49alteredBB
    i32 1418565668, label %originalBB53alteredBB
    i32 650069755, label %originalBB57alteredBB
    i32 -279123482, label %originalBB62alteredBB
    i32 -342027887, label %originalBB71alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload77 = load volatile i1, i1* %.reg2mem76
  %9 = xor i1 %.reload, true
  %10 = xor i1 %.reload77, true
  %11 = xor i1 true, true
  %12 = and i1 %9, true
  %13 = and i1 %.reload, %11
  %14 = and i1 %10, true
  %15 = and i1 %.reload77, %11
  %16 = or i1 %12, %13
  %17 = or i1 %14, %15
  %18 = xor i1 %16, %17
  %19 = or i1 %9, %10
  %20 = xor i1 %19, true
  %21 = or i1 true, %11
  %22 = and i1 %20, %21
  %23 = or i1 %18, %22
  %24 = or i1 %.reload, %.reload77
  %25 = select i1 %23, i32 1517059076, i32 -515194700
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %hist = alloca %struct.Pair*, align 8
  store %struct.Pair** %hist, %struct.Pair*** %hist.reg2mem
  %hist_size = alloca i32, align 4
  store i32* %hist_size, i32** %hist_size.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %found = alloca i32, align 4
  store i32* %found, i32** %found.reg2mem
  %j = alloca i32, align 4
  store i32* %j, i32** %j.reg2mem
  %checksum = alloca i32, align 4
  store i32* %checksum, i32** %checksum.reg2mem
  %i33 = alloca i32, align 4
  store i32* %i33, i32** %i33.reg2mem
  %retval.reload83 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload83, align 4
  %argc.addr.reload86 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload86, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !24, metadata !DIExpression()), !dbg !25
  %argv.addr.reload87 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload87, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !26, metadata !DIExpression()), !dbg !27
  %argc.addr.reload85 = load volatile i32*, i32** %argc.addr.reg2mem
  %26 = load i32, i32* %argc.addr.reload85, align 4, !dbg !28
  %cmp = icmp sle i32 %26, 1, !dbg !30
  store i1 %cmp, i1* %cmp.reg2mem
  %27 = load i32, i32* @x
  %28 = load i32, i32* @y
  %29 = sub i32 0, 1
  %30 = add i32 %27, %29
  %31 = sub i32 %27, 1
  %32 = mul i32 %27, %30
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %28, 10
  %36 = xor i1 %34, true
  %37 = xor i1 %35, true
  %38 = xor i1 true, true
  %39 = and i1 %36, true
  %40 = and i1 %34, %38
  %41 = and i1 %37, true
  %42 = and i1 %35, %38
  %43 = or i1 %39, %40
  %44 = or i1 %41, %42
  %45 = xor i1 %43, %44
  %46 = or i1 %36, %37
  %47 = xor i1 %46, true
  %48 = or i1 true, %38
  %49 = and i1 %47, %48
  %50 = or i1 %45, %49
  %51 = or i1 %34, %35
  %52 = select i1 %50, i32 -44591075, i32 -515194700
  store i32 %52, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %53 = select i1 %cmp.reload, i32 1469828103, i32 -1867327988
  store i32 %53, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload82 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload82, align 4, !dbg !31
  store i32 -592063119, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata %struct.Pair** %hist, metadata !33, metadata !DIExpression()), !dbg !34
  %argc.addr.reload84 = load volatile i32*, i32** %argc.addr.reg2mem
  %54 = load i32, i32* %argc.addr.reload84, align 4, !dbg !35
  %55 = sub i32 %54, -1475194526
  %56 = sub i32 %55, 1
  %57 = add i32 %56, -1475194526
  %sub = sub nsw i32 %54, 1, !dbg !36
  %conv = sext i32 %57 to i64, !dbg !37
  %mul = mul i64 %conv, 8, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %58 = bitcast i8* %call to %struct.Pair*, !dbg !40
  %hist.reload96 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  store %struct.Pair* %58, %struct.Pair** %hist.reload96, align 8, !dbg !34
  %hist.reload95 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %59 = load %struct.Pair*, %struct.Pair** %hist.reload95, align 8, !dbg !41
  %tobool = icmp ne %struct.Pair* %59, null, !dbg !41
  %60 = select i1 %tobool, i32 -1977146919, i32 474029738
  store i32 %60, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %61 = load i32, i32* @x
  %62 = load i32, i32* @y
  %63 = add i32 %61, -1687230432
  %64 = sub i32 %63, 1
  %65 = sub i32 %64, -1687230432
  %66 = sub i32 %61, 1
  %67 = mul i32 %61, %65
  %68 = urem i32 %67, 2
  %69 = icmp eq i32 %68, 0
  %70 = icmp slt i32 %62, 10
  %71 = and i1 %69, %70
  %72 = xor i1 %69, %70
  %73 = or i1 %71, %72
  %74 = or i1 %69, %70
  %75 = select i1 %73, i32 -421265072, i32 -341455186
  store i32 %75, i32* %switchVar
  br label %loopEnd

originalBB49:                                     ; preds = %loopEntry
  %retval.reload81 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload81, align 4, !dbg !43
  %76 = load i32, i32* @x
  %77 = load i32, i32* @y
  %78 = sub i32 %76, 649277161
  %79 = sub i32 %78, 1
  %80 = add i32 %79, 649277161
  %81 = sub i32 %76, 1
  %82 = mul i32 %76, %80
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %77, 10
  %86 = and i1 %84, %85
  %87 = xor i1 %84, %85
  %88 = or i1 %86, %87
  %89 = or i1 %84, %85
  %90 = select i1 %88, i32 -1848447946, i32 -341455186
  store i32 %90, i32* %switchVar
  br label %loopEnd

originalBBpart251:                                ; preds = %loopEntry
  store i32 -592063119, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %hist_size, metadata !45, metadata !DIExpression()), !dbg !46
  %91 = load i32, i32* @x
  %92 = load i32, i32* @y
  %93 = sub i32 %91, 1687885377
  %94 = sub i32 %93, 1
  %95 = add i32 %94, 1687885377
  %96 = sub i32 %91, 1
  %97 = mul i32 %91, %95
  %98 = urem i32 %97, 2
  %99 = icmp eq i32 %98, 0
  %100 = icmp slt i32 %92, 10
  %101 = xor i1 %99, true
  %102 = xor i1 %100, true
  %103 = xor i1 false, true
  %104 = and i1 %101, false
  %105 = and i1 %99, %103
  %106 = and i1 %102, false
  %107 = and i1 %100, %103
  %108 = or i1 %104, %105
  %109 = or i1 %106, %107
  %110 = xor i1 %108, %109
  %111 = or i1 %101, %102
  %112 = xor i1 %111, true
  %113 = or i1 false, %103
  %114 = and i1 %112, %113
  %115 = or i1 %110, %114
  %116 = or i1 %99, %100
  %117 = select i1 %115, i32 699842045, i32 1418565668
  store i32 %117, i32* %switchVar
  br label %loopEnd

originalBB53:                                     ; preds = %loopEntry
  %hist_size.reload103 = load volatile i32*, i32** %hist_size.reg2mem
  store i32 0, i32* %hist_size.reload103, align 4, !dbg !46
  call void @llvm.dbg.declare(metadata i32* %i, metadata !47, metadata !DIExpression()), !dbg !49
  %i.reload108 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload108, align 4, !dbg !49
  %118 = load i32, i32* @x
  %119 = load i32, i32* @y
  %120 = sub i32 %118, -712579997
  %121 = sub i32 %120, 1
  %122 = add i32 %121, -712579997
  %123 = sub i32 %118, 1
  %124 = mul i32 %118, %122
  %125 = urem i32 %124, 2
  %126 = icmp eq i32 %125, 0
  %127 = icmp slt i32 %119, 10
  %128 = and i1 %126, %127
  %129 = xor i1 %126, %127
  %130 = or i1 %128, %129
  %131 = or i1 %126, %127
  %132 = select i1 %130, i32 1018063500, i32 1418565668
  store i32 %132, i32* %switchVar
  br label %loopEnd

originalBBpart255:                                ; preds = %loopEntry
  store i32 1600328011, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload107 = load volatile i32*, i32** %i.reg2mem
  %133 = load i32, i32* %i.reload107, align 4, !dbg !50
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %134 = load i32, i32* %argc.addr.reload, align 4, !dbg !52
  %cmp3 = icmp slt i32 %133, %134, !dbg !53
  %135 = select i1 %cmp3, i32 1206113165, i32 1482947309
  store i32 %135, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !54, metadata !DIExpression()), !dbg !56
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %136 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !57
  %i.reload106 = load volatile i32*, i32** %i.reg2mem
  %137 = load i32, i32* %i.reload106, align 4, !dbg !58
  %idxprom = sext i32 %137 to i64, !dbg !57
  %arrayidx = getelementptr inbounds i8*, i8** %136, i64 %idxprom, !dbg !57
  %138 = load i8*, i8** %arrayidx, align 8, !dbg !57
  %call5 = call i32 @atoi(i8* %138), !dbg !59
  %value.reload110 = load volatile i32*, i32** %value.reg2mem
  store i32 %call5, i32* %value.reload110, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata i32* %found, metadata !60, metadata !DIExpression()), !dbg !61
  %found.reload113 = load volatile i32*, i32** %found.reg2mem
  store i32 0, i32* %found.reload113, align 4, !dbg !61
  call void @llvm.dbg.declare(metadata i32* %j, metadata !62, metadata !DIExpression()), !dbg !64
  %j.reload121 = load volatile i32*, i32** %j.reg2mem
  store i32 0, i32* %j.reload121, align 4, !dbg !64
  store i32 419100660, i32* %switchVar
  br label %loopEnd

for.cond6:                                        ; preds = %loopEntry
  %j.reload120 = load volatile i32*, i32** %j.reg2mem
  %139 = load i32, i32* %j.reload120, align 4, !dbg !65
  %hist_size.reload102 = load volatile i32*, i32** %hist_size.reg2mem
  %140 = load i32, i32* %hist_size.reload102, align 4, !dbg !67
  %cmp7 = icmp slt i32 %139, %140, !dbg !68
  %141 = select i1 %cmp7, i32 291478364, i32 2097713645
  store i32 %141, i32* %switchVar
  br label %loopEnd

for.body9:                                        ; preds = %loopEntry
  %hist.reload94 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %142 = load %struct.Pair*, %struct.Pair** %hist.reload94, align 8, !dbg !69
  %j.reload119 = load volatile i32*, i32** %j.reg2mem
  %143 = load i32, i32* %j.reload119, align 4, !dbg !72
  %idxprom10 = sext i32 %143 to i64, !dbg !69
  %arrayidx11 = getelementptr inbounds %struct.Pair, %struct.Pair* %142, i64 %idxprom10, !dbg !69
  %value12 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11, i32 0, i32 0, !dbg !73
  %144 = load i32, i32* %value12, align 4, !dbg !73
  %value.reload109 = load volatile i32*, i32** %value.reg2mem
  %145 = load i32, i32* %value.reload109, align 4, !dbg !74
  %cmp13 = icmp eq i32 %144, %145, !dbg !75
  %146 = select i1 %cmp13, i32 1328261822, i32 -1425806369
  store i32 %146, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %147 = load i32, i32* @x
  %148 = load i32, i32* @y
  %149 = sub i32 0, 1
  %150 = add i32 %147, %149
  %151 = sub i32 %147, 1
  %152 = mul i32 %147, %150
  %153 = urem i32 %152, 2
  %154 = icmp eq i32 %153, 0
  %155 = icmp slt i32 %148, 10
  %156 = and i1 %154, %155
  %157 = xor i1 %154, %155
  %158 = or i1 %156, %157
  %159 = or i1 %154, %155
  %160 = select i1 %158, i32 -1787365384, i32 650069755
  store i32 %160, i32* %switchVar
  br label %loopEnd

originalBB57:                                     ; preds = %loopEntry
  %hist.reload93 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %161 = load %struct.Pair*, %struct.Pair** %hist.reload93, align 8, !dbg !76
  %j.reload118 = load volatile i32*, i32** %j.reg2mem
  %162 = load i32, i32* %j.reload118, align 4, !dbg !78
  %idxprom16 = sext i32 %162 to i64, !dbg !76
  %arrayidx17 = getelementptr inbounds %struct.Pair, %struct.Pair* %161, i64 %idxprom16, !dbg !76
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17, i32 0, i32 1, !dbg !79
  %163 = load i32, i32* %count, align 4, !dbg !80
  %164 = sub i32 0, %163
  %165 = sub i32 0, 1
  %166 = add i32 %164, %165
  %167 = sub i32 0, %166
  %inc = add nsw i32 %163, 1, !dbg !80
  store i32 %167, i32* %count, align 4, !dbg !80
  %found.reload112 = load volatile i32*, i32** %found.reg2mem
  store i32 1, i32* %found.reload112, align 4, !dbg !81
  %168 = load i32, i32* @x
  %169 = load i32, i32* @y
  %170 = add i32 %168, -1925445212
  %171 = sub i32 %170, 1
  %172 = sub i32 %171, -1925445212
  %173 = sub i32 %168, 1
  %174 = mul i32 %168, %172
  %175 = urem i32 %174, 2
  %176 = icmp eq i32 %175, 0
  %177 = icmp slt i32 %169, 10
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
  %194 = select i1 %192, i32 -1636811541, i32 650069755
  store i32 %194, i32* %switchVar
  br label %loopEnd

originalBBpart260:                                ; preds = %loopEntry
  store i32 2097713645, i32* %switchVar
  br label %loopEnd

if.end18:                                         ; preds = %loopEntry
  store i32 -456291551, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %195 = load i32, i32* @x
  %196 = load i32, i32* @y
  %197 = sub i32 %195, -1696479324
  %198 = sub i32 %197, 1
  %199 = add i32 %198, -1696479324
  %200 = sub i32 %195, 1
  %201 = mul i32 %195, %199
  %202 = urem i32 %201, 2
  %203 = icmp eq i32 %202, 0
  %204 = icmp slt i32 %196, 10
  %205 = xor i1 %203, true
  %206 = xor i1 %204, true
  %207 = xor i1 false, true
  %208 = and i1 %205, false
  %209 = and i1 %203, %207
  %210 = and i1 %206, false
  %211 = and i1 %204, %207
  %212 = or i1 %208, %209
  %213 = or i1 %210, %211
  %214 = xor i1 %212, %213
  %215 = or i1 %205, %206
  %216 = xor i1 %215, true
  %217 = or i1 false, %207
  %218 = and i1 %216, %217
  %219 = or i1 %214, %218
  %220 = or i1 %203, %204
  %221 = select i1 %219, i32 -850749552, i32 -279123482
  store i32 %221, i32* %switchVar
  br label %loopEnd

originalBB62:                                     ; preds = %loopEntry
  %j.reload117 = load volatile i32*, i32** %j.reg2mem
  %222 = load i32, i32* %j.reload117, align 4, !dbg !82
  %223 = sub i32 0, %222
  %224 = sub i32 0, 1
  %225 = add i32 %223, %224
  %226 = sub i32 0, %225
  %inc19 = add nsw i32 %222, 1, !dbg !82
  %j.reload116 = load volatile i32*, i32** %j.reg2mem
  store i32 %226, i32* %j.reload116, align 4, !dbg !82
  %227 = load i32, i32* @x
  %228 = load i32, i32* @y
  %229 = sub i32 0, 1
  %230 = add i32 %227, %229
  %231 = sub i32 %227, 1
  %232 = mul i32 %227, %230
  %233 = urem i32 %232, 2
  %234 = icmp eq i32 %233, 0
  %235 = icmp slt i32 %228, 10
  %236 = and i1 %234, %235
  %237 = xor i1 %234, %235
  %238 = or i1 %236, %237
  %239 = or i1 %234, %235
  %240 = select i1 %238, i32 1016044498, i32 -279123482
  store i32 %240, i32* %switchVar
  br label %loopEnd

originalBBpart269:                                ; preds = %loopEntry
  store i32 419100660, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %found.reload111 = load volatile i32*, i32** %found.reg2mem
  %241 = load i32, i32* %found.reload111, align 4, !dbg !83
  %tobool20 = icmp ne i32 %241, 0, !dbg !83
  %242 = select i1 %tobool20, i32 1714193025, i32 -663046344
  store i32 %242, i32* %switchVar
  br label %loopEnd

if.then21:                                        ; preds = %loopEntry
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %243 = load i32, i32* %value.reload, align 4, !dbg !85
  %hist.reload92 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %244 = load %struct.Pair*, %struct.Pair** %hist.reload92, align 8, !dbg !87
  %hist_size.reload101 = load volatile i32*, i32** %hist_size.reg2mem
  %245 = load i32, i32* %hist_size.reload101, align 4, !dbg !88
  %idxprom22 = sext i32 %245 to i64, !dbg !87
  %arrayidx23 = getelementptr inbounds %struct.Pair, %struct.Pair* %244, i64 %idxprom22, !dbg !87
  %value24 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23, i32 0, i32 0, !dbg !89
  store i32 %243, i32* %value24, align 4, !dbg !90
  %hist.reload91 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %246 = load %struct.Pair*, %struct.Pair** %hist.reload91, align 8, !dbg !91
  %hist_size.reload100 = load volatile i32*, i32** %hist_size.reg2mem
  %247 = load i32, i32* %hist_size.reload100, align 4, !dbg !92
  %idxprom25 = sext i32 %247 to i64, !dbg !91
  %arrayidx26 = getelementptr inbounds %struct.Pair, %struct.Pair* %246, i64 %idxprom25, !dbg !91
  %count27 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26, i32 0, i32 1, !dbg !93
  store i32 1, i32* %count27, align 4, !dbg !94
  %hist_size.reload99 = load volatile i32*, i32** %hist_size.reg2mem
  %248 = load i32, i32* %hist_size.reload99, align 4, !dbg !95
  %249 = sub i32 0, %248
  %250 = sub i32 0, 1
  %251 = add i32 %249, %250
  %252 = sub i32 0, %251
  %inc28 = add nsw i32 %248, 1, !dbg !95
  %hist_size.reload98 = load volatile i32*, i32** %hist_size.reg2mem
  store i32 %252, i32* %hist_size.reload98, align 4, !dbg !95
  store i32 1714193025, i32* %switchVar
  br label %loopEnd

if.end29:                                         ; preds = %loopEntry
  store i32 1771568577, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %i.reload105 = load volatile i32*, i32** %i.reg2mem
  %253 = load i32, i32* %i.reload105, align 4, !dbg !96
  %254 = add i32 %253, 312573779
  %255 = add i32 %254, 1
  %256 = sub i32 %255, 312573779
  %inc31 = add nsw i32 %253, 1, !dbg !96
  %i.reload104 = load volatile i32*, i32** %i.reg2mem
  store i32 %256, i32* %i.reload104, align 4, !dbg !96
  store i32 1600328011, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %checksum, metadata !97, metadata !DIExpression()), !dbg !98
  %checksum.reload124 = load volatile i32*, i32** %checksum.reg2mem
  store i32 0, i32* %checksum.reload124, align 4, !dbg !98
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !99, metadata !DIExpression()), !dbg !101
  %i33.reload129 = load volatile i32*, i32** %i33.reg2mem
  store i32 0, i32* %i33.reload129, align 4, !dbg !101
  store i32 1002487613, i32* %switchVar
  br label %loopEnd

for.cond34:                                       ; preds = %loopEntry
  %i33.reload128 = load volatile i32*, i32** %i33.reg2mem
  %257 = load i32, i32* %i33.reload128, align 4, !dbg !102
  %hist_size.reload97 = load volatile i32*, i32** %hist_size.reg2mem
  %258 = load i32, i32* %hist_size.reload97, align 4, !dbg !104
  %cmp35 = icmp slt i32 %257, %258, !dbg !105
  %259 = select i1 %cmp35, i32 -989740673, i32 -704946157
  store i32 %259, i32* %switchVar
  br label %loopEnd

for.body37:                                       ; preds = %loopEntry
  %hist.reload90 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %260 = load %struct.Pair*, %struct.Pair** %hist.reload90, align 8, !dbg !106
  %i33.reload127 = load volatile i32*, i32** %i33.reg2mem
  %261 = load i32, i32* %i33.reload127, align 4, !dbg !108
  %idxprom38 = sext i32 %261 to i64, !dbg !106
  %arrayidx39 = getelementptr inbounds %struct.Pair, %struct.Pair* %260, i64 %idxprom38, !dbg !106
  %value40 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx39, i32 0, i32 0, !dbg !109
  %262 = load i32, i32* %value40, align 4, !dbg !109
  %hist.reload89 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %263 = load %struct.Pair*, %struct.Pair** %hist.reload89, align 8, !dbg !110
  %i33.reload126 = load volatile i32*, i32** %i33.reg2mem
  %264 = load i32, i32* %i33.reload126, align 4, !dbg !111
  %idxprom41 = sext i32 %264 to i64, !dbg !110
  %arrayidx42 = getelementptr inbounds %struct.Pair, %struct.Pair* %263, i64 %idxprom41, !dbg !110
  %count43 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx42, i32 0, i32 1, !dbg !112
  %265 = load i32, i32* %count43, align 4, !dbg !112
  %mul44 = mul nsw i32 %262, %265, !dbg !113
  %checksum.reload123 = load volatile i32*, i32** %checksum.reg2mem
  %266 = load i32, i32* %checksum.reload123, align 4, !dbg !114
  %267 = add i32 %266, 1722739229
  %268 = add i32 %267, %mul44
  %269 = sub i32 %268, 1722739229
  %add = add nsw i32 %266, %mul44, !dbg !114
  %checksum.reload122 = load volatile i32*, i32** %checksum.reg2mem
  store i32 %269, i32* %checksum.reload122, align 4, !dbg !114
  store i32 -2029330950, i32* %switchVar
  br label %loopEnd

for.inc45:                                        ; preds = %loopEntry
  %i33.reload125 = load volatile i32*, i32** %i33.reg2mem
  %270 = load i32, i32* %i33.reload125, align 4, !dbg !115
  %271 = sub i32 0, %270
  %272 = sub i32 0, 1
  %273 = add i32 %271, %272
  %274 = sub i32 0, %273
  %inc46 = add nsw i32 %270, 1, !dbg !115
  %i33.reload = load volatile i32*, i32** %i33.reg2mem
  store i32 %274, i32* %i33.reload, align 4, !dbg !115
  store i32 1002487613, i32* %switchVar
  br label %loopEnd

for.end47:                                        ; preds = %loopEntry
  %checksum.reload = load volatile i32*, i32** %checksum.reg2mem
  %275 = load i32, i32* %checksum.reload, align 4, !dbg !116
  store i32 %275, i32* @result, align 4, !dbg !117
  %hist.reload88 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %276 = load %struct.Pair*, %struct.Pair** %hist.reload88, align 8, !dbg !118
  %277 = bitcast %struct.Pair* %276 to i8*, !dbg !118
  call void @free(i8* %277), !dbg !119
  %call48 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !120
  %retval.reload80 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload80, align 4, !dbg !121
  store i32 -592063119, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %278 = load i32, i32* @x
  %279 = load i32, i32* @y
  %280 = sub i32 %278, -267514304
  %281 = sub i32 %280, 1
  %282 = add i32 %281, -267514304
  %283 = sub i32 %278, 1
  %284 = mul i32 %278, %282
  %285 = urem i32 %284, 2
  %286 = icmp eq i32 %285, 0
  %287 = icmp slt i32 %279, 10
  %288 = and i1 %286, %287
  %289 = xor i1 %286, %287
  %290 = or i1 %288, %289
  %291 = or i1 %286, %287
  %292 = select i1 %290, i32 1641861614, i32 -342027887
  store i32 %292, i32* %switchVar
  br label %loopEnd

originalBB71:                                     ; preds = %loopEntry
  %retval.reload79 = load volatile i32*, i32** %retval.reg2mem
  %293 = load i32, i32* %retval.reload79, align 4, !dbg !122
  store i32 %293, i32* %.reg2mem130
  %294 = load i32, i32* @x
  %295 = load i32, i32* @y
  %296 = add i32 %294, -357841357
  %297 = sub i32 %296, 1
  %298 = sub i32 %297, -357841357
  %299 = sub i32 %294, 1
  %300 = mul i32 %294, %298
  %301 = urem i32 %300, 2
  %302 = icmp eq i32 %301, 0
  %303 = icmp slt i32 %295, 10
  %304 = and i1 %302, %303
  %305 = xor i1 %302, %303
  %306 = or i1 %304, %305
  %307 = or i1 %302, %303
  %308 = select i1 %306, i32 -1968690433, i32 -342027887
  store i32 %308, i32* %switchVar
  br label %loopEnd

originalBBpart273:                                ; preds = %loopEntry
  %.reload131 = load volatile i32, i32* %.reg2mem130
  ret i32 %.reload131, !dbg !122

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %histalteredBB = alloca %struct.Pair*, align 8
  %hist_sizealteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  %foundalteredBB = alloca i32, align 4
  %jalteredBB = alloca i32, align 4
  %checksumalteredBB = alloca i32, align 4
  %i33alteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !123, metadata !DIExpression()), !dbg !25
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !135, metadata !DIExpression()), !dbg !27
  %309 = load i32, i32* %argc.addralteredBB, align 4, !dbg !28
  %cmpalteredBB = icmp sle i32 %309, 1, !dbg !30
  store i32 1517059076, i32* %switchVar
  br label %loopEnd

originalBB49alteredBB:                            ; preds = %loopEntry
  %retval.reload78 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload78, align 4, !dbg !43
  store i32 -421265072, i32* %switchVar
  br label %loopEnd

originalBB53alteredBB:                            ; preds = %loopEntry
  %hist_size.reload = load volatile i32*, i32** %hist_size.reg2mem
  store i32 0, i32* %hist_size.reload, align 4, !dbg !46
  call void @llvm.dbg.declare(metadata !4, metadata !136, metadata !DIExpression()), !dbg !49
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload, align 4, !dbg !49
  store i32 699842045, i32* %switchVar
  br label %loopEnd

originalBB57alteredBB:                            ; preds = %loopEntry
  %hist.reload = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %310 = load %struct.Pair*, %struct.Pair** %hist.reload, align 8, !dbg !76
  %j.reload115 = load volatile i32*, i32** %j.reg2mem
  %311 = load i32, i32* %j.reload115, align 4, !dbg !78
  %idxprom16alteredBB = sext i32 %311 to i64, !dbg !76
  %arrayidx17alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %310, i64 %idxprom16alteredBB, !dbg !76
  %countalteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17alteredBB, i32 0, i32 1, !dbg !79
  %312 = load i32, i32* %countalteredBB, align 4, !dbg !80
  %313 = add i32 %312, -1298457379
  %314 = sub i32 %313, 1
  %315 = sub i32 %314, -1298457379
  %_ = sub i32 %312, 1
  %gen = mul i32 %315, 1
  %_58 = shl i32 %312, 1
  %316 = add i32 %312, 587431494
  %317 = add i32 %316, 1
  %318 = sub i32 %317, 587431494
  %incalteredBB = add nsw i32 %312, 1, !dbg !80
  store i32 %318, i32* %countalteredBB, align 4, !dbg !80
  %found.reload = load volatile i32*, i32** %found.reg2mem
  store i32 1, i32* %found.reload, align 4, !dbg !81
  store i32 -1787365384, i32* %switchVar
  br label %loopEnd

originalBB62alteredBB:                            ; preds = %loopEntry
  %j.reload114 = load volatile i32*, i32** %j.reg2mem
  %319 = load i32, i32* %j.reload114, align 4, !dbg !82
  %320 = sub i32 0, 1900386727
  %321 = sub i32 %320, %319
  %322 = add i32 %321, 1900386727
  %_63 = sub i32 0, %319
  %323 = sub i32 0, 1
  %324 = sub i32 %322, %323
  %gen64 = add i32 %322, 1
  %325 = add i32 0, -853755735
  %326 = sub i32 %325, %319
  %327 = sub i32 %326, -853755735
  %_65 = sub i32 0, %319
  %328 = sub i32 0, %327
  %329 = sub i32 0, 1
  %330 = add i32 %328, %329
  %331 = sub i32 0, %330
  %gen66 = add i32 %327, 1
  %_67 = shl i32 %319, 1
  %332 = sub i32 %319, 1664965016
  %333 = add i32 %332, 1
  %334 = add i32 %333, 1664965016
  %inc19alteredBB = add nsw i32 %319, 1, !dbg !82
  %j.reload = load volatile i32*, i32** %j.reg2mem
  store i32 %334, i32* %j.reload, align 4, !dbg !82
  store i32 -850749552, i32* %switchVar
  br label %loopEnd

originalBB71alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %335 = load i32, i32* %retval.reload, align 4, !dbg !122
  store i32 1641861614, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB71alteredBB, %originalBB62alteredBB, %originalBB57alteredBB, %originalBB53alteredBB, %originalBB49alteredBB, %originalBBalteredBB, %originalBB71, %return, %for.end47, %for.inc45, %for.body37, %for.cond34, %for.end32, %for.inc30, %if.end29, %if.then21, %for.end, %originalBBpart269, %originalBB62, %for.inc, %if.end18, %originalBBpart260, %originalBB57, %if.then15, %for.body9, %for.cond6, %for.body, %for.cond, %originalBBpart255, %originalBB53, %if.end2, %originalBBpart251, %originalBB49, %if.then1, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!llvm.module.flags = !{!14, !15, !16}
!llvm.ident = !{!17}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 21, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/histogram.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 28, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/histogram.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 29, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 30, baseType: !11, size: 32, offset: 32)
!13 = !{!0}
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 33, type: !19, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!11, !11, !21}
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!24 = !DILocalVariable(name: "argc", arg: 1, scope: !18, file: !8, line: 33, type: !11)
!25 = !DILocation(line: 33, column: 14, scope: !18)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !18, file: !8, line: 33, type: !21)
!27 = !DILocation(line: 33, column: 26, scope: !18)
!28 = !DILocation(line: 34, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !18, file: !8, line: 34, column: 9)
!30 = !DILocation(line: 34, column: 14, scope: !29)
!31 = !DILocation(line: 35, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !29, file: !8, line: 34, column: 20)
!33 = !DILocalVariable(name: "hist", scope: !18, file: !8, line: 39, type: !6)
!34 = !DILocation(line: 39, column: 18, scope: !18)
!35 = !DILocation(line: 39, column: 48, scope: !18)
!36 = !DILocation(line: 39, column: 53, scope: !18)
!37 = !DILocation(line: 39, column: 47, scope: !18)
!38 = !DILocation(line: 39, column: 58, scope: !18)
!39 = !DILocation(line: 39, column: 40, scope: !18)
!40 = !DILocation(line: 39, column: 25, scope: !18)
!41 = !DILocation(line: 40, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !18, file: !8, line: 40, column: 9)
!43 = !DILocation(line: 41, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !42, file: !8, line: 40, column: 16)
!45 = !DILocalVariable(name: "hist_size", scope: !18, file: !8, line: 44, type: !11)
!46 = !DILocation(line: 44, column: 9, scope: !18)
!47 = !DILocalVariable(name: "i", scope: !48, file: !8, line: 46, type: !11)
!48 = distinct !DILexicalBlock(scope: !18, file: !8, line: 46, column: 5)
!49 = !DILocation(line: 46, column: 14, scope: !48)
!50 = !DILocation(line: 46, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !8, line: 46, column: 5)
!52 = !DILocation(line: 46, column: 25, scope: !51)
!53 = !DILocation(line: 46, column: 23, scope: !51)
!54 = !DILocalVariable(name: "value", scope: !55, file: !8, line: 47, type: !11)
!55 = distinct !DILexicalBlock(scope: !51, file: !8, line: 46, column: 36)
!56 = !DILocation(line: 47, column: 13, scope: !55)
!57 = !DILocation(line: 47, column: 26, scope: !55)
!58 = !DILocation(line: 47, column: 31, scope: !55)
!59 = !DILocation(line: 47, column: 21, scope: !55)
!60 = !DILocalVariable(name: "found", scope: !55, file: !8, line: 48, type: !11)
!61 = !DILocation(line: 48, column: 13, scope: !55)
!62 = !DILocalVariable(name: "j", scope: !63, file: !8, line: 49, type: !11)
!63 = distinct !DILexicalBlock(scope: !55, file: !8, line: 49, column: 9)
!64 = !DILocation(line: 49, column: 18, scope: !63)
!65 = !DILocation(line: 49, column: 25, scope: !66)
!66 = distinct !DILexicalBlock(scope: !63, file: !8, line: 49, column: 9)
!67 = !DILocation(line: 49, column: 29, scope: !66)
!68 = !DILocation(line: 49, column: 27, scope: !66)
!69 = !DILocation(line: 50, column: 17, scope: !70)
!70 = distinct !DILexicalBlock(scope: !71, file: !8, line: 50, column: 17)
!71 = distinct !DILexicalBlock(scope: !66, file: !8, line: 49, column: 45)
!72 = !DILocation(line: 50, column: 22, scope: !70)
!73 = !DILocation(line: 50, column: 25, scope: !70)
!74 = !DILocation(line: 50, column: 34, scope: !70)
!75 = !DILocation(line: 50, column: 31, scope: !70)
!76 = !DILocation(line: 51, column: 17, scope: !77)
!77 = distinct !DILexicalBlock(scope: !70, file: !8, line: 50, column: 41)
!78 = !DILocation(line: 51, column: 22, scope: !77)
!79 = !DILocation(line: 51, column: 25, scope: !77)
!80 = !DILocation(line: 51, column: 30, scope: !77)
!81 = !DILocation(line: 52, column: 23, scope: !77)
!82 = !DILocation(line: 49, column: 40, scope: !66)
!83 = !DILocation(line: 56, column: 14, scope: !84)
!84 = distinct !DILexicalBlock(scope: !55, file: !8, line: 56, column: 13)
!85 = !DILocation(line: 57, column: 37, scope: !86)
!86 = distinct !DILexicalBlock(scope: !84, file: !8, line: 56, column: 21)
!87 = !DILocation(line: 57, column: 13, scope: !86)
!88 = !DILocation(line: 57, column: 18, scope: !86)
!89 = !DILocation(line: 57, column: 29, scope: !86)
!90 = !DILocation(line: 57, column: 35, scope: !86)
!91 = !DILocation(line: 58, column: 13, scope: !86)
!92 = !DILocation(line: 58, column: 18, scope: !86)
!93 = !DILocation(line: 58, column: 29, scope: !86)
!94 = !DILocation(line: 58, column: 35, scope: !86)
!95 = !DILocation(line: 59, column: 22, scope: !86)
!96 = !DILocation(line: 46, column: 31, scope: !51)
!97 = !DILocalVariable(name: "checksum", scope: !18, file: !8, line: 64, type: !11)
!98 = !DILocation(line: 64, column: 9, scope: !18)
!99 = !DILocalVariable(name: "i", scope: !100, file: !8, line: 65, type: !11)
!100 = distinct !DILexicalBlock(scope: !18, file: !8, line: 65, column: 5)
!101 = !DILocation(line: 65, column: 14, scope: !100)
!102 = !DILocation(line: 65, column: 21, scope: !103)
!103 = distinct !DILexicalBlock(scope: !100, file: !8, line: 65, column: 5)
!104 = !DILocation(line: 65, column: 25, scope: !103)
!105 = !DILocation(line: 65, column: 23, scope: !103)
!106 = !DILocation(line: 66, column: 21, scope: !107)
!107 = distinct !DILexicalBlock(scope: !103, file: !8, line: 65, column: 41)
!108 = !DILocation(line: 66, column: 26, scope: !107)
!109 = !DILocation(line: 66, column: 29, scope: !107)
!110 = !DILocation(line: 66, column: 37, scope: !107)
!111 = !DILocation(line: 66, column: 42, scope: !107)
!112 = !DILocation(line: 66, column: 45, scope: !107)
!113 = !DILocation(line: 66, column: 35, scope: !107)
!114 = !DILocation(line: 66, column: 18, scope: !107)
!115 = !DILocation(line: 65, column: 36, scope: !103)
!116 = !DILocation(line: 69, column: 14, scope: !18)
!117 = !DILocation(line: 69, column: 12, scope: !18)
!118 = !DILocation(line: 71, column: 10, scope: !18)
!119 = !DILocation(line: 71, column: 5, scope: !18)
!120 = !DILocation(line: 73, column: 5, scope: !18)
!121 = !DILocation(line: 75, column: 5, scope: !18)
!122 = !DILocation(line: 76, column: 1, scope: !18)
!123 = !DILocalVariable(name: "argc", arg: 1, scope: !124, file: !8, line: 33, type: !11)
!124 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 33, type: !19, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !125, retainedNodes: !4)
!125 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !126, globals: !132, splitDebugInlining: false, nameTableKind: None)
!126 = !{!127}
!127 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !128, size: 64)
!128 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 28, size: 64, elements: !129)
!129 = !{!130, !131}
!130 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !128, file: !8, line: 29, baseType: !11, size: 32)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !128, file: !8, line: 30, baseType: !11, size: 32, offset: 32)
!132 = !{!133}
!133 = !DIGlobalVariableExpression(var: !134, expr: !DIExpression())
!134 = distinct !DIGlobalVariable(name: "result", scope: !125, file: !8, line: 21, type: !11, isLocal: false, isDefinition: true)
!135 = !DILocalVariable(name: "argv", arg: 2, scope: !124, file: !8, line: 33, type: !21)
!136 = !DILocalVariable(name: "i", scope: !137, file: !8, line: 46, type: !11)
!137 = distinct !DILexicalBlock(scope: !138, file: !8, line: 46, column: 5)
!138 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 33, type: !19, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !139, retainedNodes: !4)
!139 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !140, globals: !146, splitDebugInlining: false, nameTableKind: None)
!140 = !{!141}
!141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !142, size: 64)
!142 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 28, size: 64, elements: !143)
!143 = !{!144, !145}
!144 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !142, file: !8, line: 29, baseType: !11, size: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !142, file: !8, line: 30, baseType: !11, size: 32, offset: 32)
!146 = !{!147}
!147 = !DIGlobalVariableExpression(var: !148, expr: !DIExpression())
!148 = distinct !DIGlobalVariable(name: "result", scope: !139, file: !8, line: 21, type: !11, isLocal: false, isDefinition: true)

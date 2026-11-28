; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_exactly_three.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_exactly_three.c"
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
  %.reg2mem151 = alloca i32
  %cmp7.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %i33.reg2mem = alloca i32*
  %count_exact_three.reg2mem = alloca i32*
  %j.reg2mem = alloca i32*
  %found.reg2mem = alloca i32*
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %hist_size.reg2mem = alloca i32*
  %hist.reg2mem = alloca %struct.Pair**
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem88 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = add i32 %0, -1879148974
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -1879148974
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem88
  %switchVar = alloca i32
  store i32 1490067381, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar87 = load i32, i32* %switchVar
  switch i32 %switchVar87, label %switchDefault [
    i32 1490067381, label %first
    i32 -1607911130, label %originalBB
    i32 -387441024, label %originalBBpart2
    i32 400062148, label %if.then
    i32 1041138169, label %if.end
    i32 203786014, label %if.then1
    i32 -769659317, label %if.end2
    i32 -1225317618, label %originalBB50
    i32 -1715814261, label %originalBBpart252
    i32 -1243517587, label %for.cond
    i32 -1616564728, label %for.body
    i32 -1416860160, label %originalBB54
    i32 684501974, label %originalBBpart256
    i32 1300836155, label %for.cond6
    i32 -1096892410, label %originalBB58
    i32 -157758081, label %originalBBpart260
    i32 -218775385, label %for.body9
    i32 -363988728, label %if.then15
    i32 -59909769, label %if.end18
    i32 1148310504, label %originalBB62
    i32 421172829, label %originalBBpart264
    i32 758772939, label %for.inc
    i32 185724418, label %for.end
    i32 -1980283113, label %if.then21
    i32 -816722159, label %originalBB66
    i32 667982878, label %originalBBpart269
    i32 1370435579, label %if.end29
    i32 -1176972023, label %originalBB71
    i32 1021881563, label %originalBBpart273
    i32 418344315, label %for.inc30
    i32 -990662408, label %for.end32
    i32 1220257533, label %for.cond34
    i32 387568557, label %for.body37
    i32 -204381878, label %if.then43
    i32 -1228337178, label %if.end45
    i32 -912214108, label %originalBB75
    i32 704943241, label %originalBBpart277
    i32 -2008821757, label %for.inc46
    i32 299637708, label %for.end48
    i32 992626444, label %originalBB79
    i32 -646196707, label %originalBBpart281
    i32 -2140969340, label %return
    i32 -1458047902, label %originalBB83
    i32 706820240, label %originalBBpart285
    i32 2094675129, label %originalBBalteredBB
    i32 230825452, label %originalBB50alteredBB
    i32 -1311745450, label %originalBB54alteredBB
    i32 -77524415, label %originalBB58alteredBB
    i32 -2022662869, label %originalBB62alteredBB
    i32 -998770272, label %originalBB66alteredBB
    i32 -702924520, label %originalBB71alteredBB
    i32 1716400566, label %originalBB75alteredBB
    i32 -1968758824, label %originalBB79alteredBB
    i32 -883092022, label %originalBB83alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload89 = load volatile i1, i1* %.reg2mem88
  %10 = and i1 %.reload, %.reload89
  %11 = xor i1 %.reload, %.reload89
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload89
  %14 = select i1 %12, i32 -1607911130, i32 2094675129
  store i32 %14, i32* %switchVar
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
  %count_exact_three = alloca i32, align 4
  store i32* %count_exact_three, i32** %count_exact_three.reg2mem
  %i33 = alloca i32, align 4
  store i32* %i33, i32** %i33.reg2mem
  %retval.reload95 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload95, align 4
  %argc.addr.reload98 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload98, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !24, metadata !DIExpression()), !dbg !25
  %argv.addr.reload100 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload100, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !26, metadata !DIExpression()), !dbg !27
  %argc.addr.reload97 = load volatile i32*, i32** %argc.addr.reg2mem
  %15 = load i32, i32* %argc.addr.reload97, align 4, !dbg !28
  %cmp = icmp sle i32 %15, 1, !dbg !30
  store i1 %cmp, i1* %cmp.reg2mem
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = add i32 %16, -673243288
  %19 = sub i32 %18, 1
  %20 = sub i32 %19, -673243288
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = and i1 %24, %25
  %27 = xor i1 %24, %25
  %28 = or i1 %26, %27
  %29 = or i1 %24, %25
  %30 = select i1 %28, i32 -387441024, i32 2094675129
  store i32 %30, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %31 = select i1 %cmp.reload, i32 400062148, i32 1041138169
  store i32 %31, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload94 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload94, align 4, !dbg !31
  store i32 -2140969340, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata %struct.Pair** %hist, metadata !33, metadata !DIExpression()), !dbg !34
  %argc.addr.reload96 = load volatile i32*, i32** %argc.addr.reg2mem
  %32 = load i32, i32* %argc.addr.reload96, align 4, !dbg !35
  %33 = add i32 %32, 1327193474
  %34 = sub i32 %33, 1
  %35 = sub i32 %34, 1327193474
  %sub = sub nsw i32 %32, 1, !dbg !36
  %conv = sext i32 %35 to i64, !dbg !37
  %mul = mul i64 %conv, 8, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %36 = bitcast i8* %call to %struct.Pair*, !dbg !40
  %hist.reload110 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  store %struct.Pair* %36, %struct.Pair** %hist.reload110, align 8, !dbg !34
  %hist.reload109 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %37 = load %struct.Pair*, %struct.Pair** %hist.reload109, align 8, !dbg !41
  %tobool = icmp ne %struct.Pair* %37, null, !dbg !41
  %38 = select i1 %tobool, i32 -769659317, i32 203786014
  store i32 %38, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %retval.reload93 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload93, align 4, !dbg !43
  store i32 -2140969340, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %hist_size, metadata !45, metadata !DIExpression()), !dbg !46
  %39 = load i32, i32* @x
  %40 = load i32, i32* @y
  %41 = sub i32 0, 1
  %42 = add i32 %39, %41
  %43 = sub i32 %39, 1
  %44 = mul i32 %39, %42
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %40, 10
  %48 = xor i1 %46, true
  %49 = xor i1 %47, true
  %50 = xor i1 false, true
  %51 = and i1 %48, false
  %52 = and i1 %46, %50
  %53 = and i1 %49, false
  %54 = and i1 %47, %50
  %55 = or i1 %51, %52
  %56 = or i1 %53, %54
  %57 = xor i1 %55, %56
  %58 = or i1 %48, %49
  %59 = xor i1 %58, true
  %60 = or i1 false, %50
  %61 = and i1 %59, %60
  %62 = or i1 %57, %61
  %63 = or i1 %46, %47
  %64 = select i1 %62, i32 -1225317618, i32 230825452
  store i32 %64, i32* %switchVar
  br label %loopEnd

originalBB50:                                     ; preds = %loopEntry
  %hist_size.reload122 = load volatile i32*, i32** %hist_size.reg2mem
  store i32 0, i32* %hist_size.reload122, align 4, !dbg !46
  call void @llvm.dbg.declare(metadata i32* %i, metadata !47, metadata !DIExpression()), !dbg !49
  %i.reload128 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload128, align 4, !dbg !49
  %65 = load i32, i32* @x
  %66 = load i32, i32* @y
  %67 = sub i32 %65, 1815882839
  %68 = sub i32 %67, 1
  %69 = add i32 %68, 1815882839
  %70 = sub i32 %65, 1
  %71 = mul i32 %65, %69
  %72 = urem i32 %71, 2
  %73 = icmp eq i32 %72, 0
  %74 = icmp slt i32 %66, 10
  %75 = xor i1 %73, true
  %76 = xor i1 %74, true
  %77 = xor i1 false, true
  %78 = and i1 %75, false
  %79 = and i1 %73, %77
  %80 = and i1 %76, false
  %81 = and i1 %74, %77
  %82 = or i1 %78, %79
  %83 = or i1 %80, %81
  %84 = xor i1 %82, %83
  %85 = or i1 %75, %76
  %86 = xor i1 %85, true
  %87 = or i1 false, %77
  %88 = and i1 %86, %87
  %89 = or i1 %84, %88
  %90 = or i1 %73, %74
  %91 = select i1 %89, i32 -1715814261, i32 230825452
  store i32 %91, i32* %switchVar
  br label %loopEnd

originalBBpart252:                                ; preds = %loopEntry
  store i32 -1243517587, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload127 = load volatile i32*, i32** %i.reg2mem
  %92 = load i32, i32* %i.reload127, align 4, !dbg !50
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %93 = load i32, i32* %argc.addr.reload, align 4, !dbg !52
  %cmp3 = icmp slt i32 %92, %93, !dbg !53
  %94 = select i1 %cmp3, i32 -1616564728, i32 -990662408
  store i32 %94, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !54, metadata !DIExpression()), !dbg !56
  %95 = load i32, i32* @x
  %96 = load i32, i32* @y
  %97 = sub i32 %95, -165615974
  %98 = sub i32 %97, 1
  %99 = add i32 %98, -165615974
  %100 = sub i32 %95, 1
  %101 = mul i32 %95, %99
  %102 = urem i32 %101, 2
  %103 = icmp eq i32 %102, 0
  %104 = icmp slt i32 %96, 10
  %105 = and i1 %103, %104
  %106 = xor i1 %103, %104
  %107 = or i1 %105, %106
  %108 = or i1 %103, %104
  %109 = select i1 %107, i32 -1416860160, i32 -1311745450
  store i32 %109, i32* %switchVar
  br label %loopEnd

originalBB54:                                     ; preds = %loopEntry
  %argv.addr.reload99 = load volatile i8***, i8**** %argv.addr.reg2mem
  %110 = load i8**, i8*** %argv.addr.reload99, align 8, !dbg !57
  %i.reload126 = load volatile i32*, i32** %i.reg2mem
  %111 = load i32, i32* %i.reload126, align 4, !dbg !58
  %idxprom = sext i32 %111 to i64, !dbg !57
  %arrayidx = getelementptr inbounds i8*, i8** %110, i64 %idxprom, !dbg !57
  %112 = load i8*, i8** %arrayidx, align 8, !dbg !57
  %call5 = call i32 @atoi(i8* %112), !dbg !59
  %value.reload132 = load volatile i32*, i32** %value.reg2mem
  store i32 %call5, i32* %value.reload132, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata i32* %found, metadata !60, metadata !DIExpression()), !dbg !61
  %found.reload135 = load volatile i32*, i32** %found.reg2mem
  store i32 0, i32* %found.reload135, align 4, !dbg !61
  call void @llvm.dbg.declare(metadata i32* %j, metadata !62, metadata !DIExpression()), !dbg !64
  %j.reload142 = load volatile i32*, i32** %j.reg2mem
  store i32 0, i32* %j.reload142, align 4, !dbg !64
  %113 = load i32, i32* @x
  %114 = load i32, i32* @y
  %115 = sub i32 0, 1
  %116 = add i32 %113, %115
  %117 = sub i32 %113, 1
  %118 = mul i32 %113, %116
  %119 = urem i32 %118, 2
  %120 = icmp eq i32 %119, 0
  %121 = icmp slt i32 %114, 10
  %122 = and i1 %120, %121
  %123 = xor i1 %120, %121
  %124 = or i1 %122, %123
  %125 = or i1 %120, %121
  %126 = select i1 %124, i32 684501974, i32 -1311745450
  store i32 %126, i32* %switchVar
  br label %loopEnd

originalBBpart256:                                ; preds = %loopEntry
  store i32 1300836155, i32* %switchVar
  br label %loopEnd

for.cond6:                                        ; preds = %loopEntry
  %127 = load i32, i32* @x
  %128 = load i32, i32* @y
  %129 = add i32 %127, 1778120011
  %130 = sub i32 %129, 1
  %131 = sub i32 %130, 1778120011
  %132 = sub i32 %127, 1
  %133 = mul i32 %127, %131
  %134 = urem i32 %133, 2
  %135 = icmp eq i32 %134, 0
  %136 = icmp slt i32 %128, 10
  %137 = and i1 %135, %136
  %138 = xor i1 %135, %136
  %139 = or i1 %137, %138
  %140 = or i1 %135, %136
  %141 = select i1 %139, i32 -1096892410, i32 -77524415
  store i32 %141, i32* %switchVar
  br label %loopEnd

originalBB58:                                     ; preds = %loopEntry
  %j.reload141 = load volatile i32*, i32** %j.reg2mem
  %142 = load i32, i32* %j.reload141, align 4, !dbg !65
  %hist_size.reload121 = load volatile i32*, i32** %hist_size.reg2mem
  %143 = load i32, i32* %hist_size.reload121, align 4, !dbg !67
  %cmp7 = icmp slt i32 %142, %143, !dbg !68
  store i1 %cmp7, i1* %cmp7.reg2mem
  %144 = load i32, i32* @x
  %145 = load i32, i32* @y
  %146 = sub i32 %144, -1543507982
  %147 = sub i32 %146, 1
  %148 = add i32 %147, -1543507982
  %149 = sub i32 %144, 1
  %150 = mul i32 %144, %148
  %151 = urem i32 %150, 2
  %152 = icmp eq i32 %151, 0
  %153 = icmp slt i32 %145, 10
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
  %170 = select i1 %168, i32 -157758081, i32 -77524415
  store i32 %170, i32* %switchVar
  br label %loopEnd

originalBBpart260:                                ; preds = %loopEntry
  %cmp7.reload = load volatile i1, i1* %cmp7.reg2mem
  %171 = select i1 %cmp7.reload, i32 -218775385, i32 185724418
  store i32 %171, i32* %switchVar
  br label %loopEnd

for.body9:                                        ; preds = %loopEntry
  %hist.reload108 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %172 = load %struct.Pair*, %struct.Pair** %hist.reload108, align 8, !dbg !69
  %j.reload140 = load volatile i32*, i32** %j.reg2mem
  %173 = load i32, i32* %j.reload140, align 4, !dbg !72
  %idxprom10 = sext i32 %173 to i64, !dbg !69
  %arrayidx11 = getelementptr inbounds %struct.Pair, %struct.Pair* %172, i64 %idxprom10, !dbg !69
  %value12 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11, i32 0, i32 0, !dbg !73
  %174 = load i32, i32* %value12, align 4, !dbg !73
  %value.reload131 = load volatile i32*, i32** %value.reg2mem
  %175 = load i32, i32* %value.reload131, align 4, !dbg !74
  %cmp13 = icmp eq i32 %174, %175, !dbg !75
  %176 = select i1 %cmp13, i32 -363988728, i32 -59909769
  store i32 %176, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %hist.reload107 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %177 = load %struct.Pair*, %struct.Pair** %hist.reload107, align 8, !dbg !76
  %j.reload139 = load volatile i32*, i32** %j.reg2mem
  %178 = load i32, i32* %j.reload139, align 4, !dbg !78
  %idxprom16 = sext i32 %178 to i64, !dbg !76
  %arrayidx17 = getelementptr inbounds %struct.Pair, %struct.Pair* %177, i64 %idxprom16, !dbg !76
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17, i32 0, i32 1, !dbg !79
  %179 = load i32, i32* %count, align 4, !dbg !80
  %180 = sub i32 0, 1
  %181 = sub i32 %179, %180
  %inc = add nsw i32 %179, 1, !dbg !80
  store i32 %181, i32* %count, align 4, !dbg !80
  %found.reload134 = load volatile i32*, i32** %found.reg2mem
  store i32 1, i32* %found.reload134, align 4, !dbg !81
  store i32 185724418, i32* %switchVar
  br label %loopEnd

if.end18:                                         ; preds = %loopEntry
  %182 = load i32, i32* @x
  %183 = load i32, i32* @y
  %184 = sub i32 %182, -1588560383
  %185 = sub i32 %184, 1
  %186 = add i32 %185, -1588560383
  %187 = sub i32 %182, 1
  %188 = mul i32 %182, %186
  %189 = urem i32 %188, 2
  %190 = icmp eq i32 %189, 0
  %191 = icmp slt i32 %183, 10
  %192 = and i1 %190, %191
  %193 = xor i1 %190, %191
  %194 = or i1 %192, %193
  %195 = or i1 %190, %191
  %196 = select i1 %194, i32 1148310504, i32 -2022662869
  store i32 %196, i32* %switchVar
  br label %loopEnd

originalBB62:                                     ; preds = %loopEntry
  %197 = load i32, i32* @x
  %198 = load i32, i32* @y
  %199 = sub i32 0, 1
  %200 = add i32 %197, %199
  %201 = sub i32 %197, 1
  %202 = mul i32 %197, %200
  %203 = urem i32 %202, 2
  %204 = icmp eq i32 %203, 0
  %205 = icmp slt i32 %198, 10
  %206 = and i1 %204, %205
  %207 = xor i1 %204, %205
  %208 = or i1 %206, %207
  %209 = or i1 %204, %205
  %210 = select i1 %208, i32 421172829, i32 -2022662869
  store i32 %210, i32* %switchVar
  br label %loopEnd

originalBBpart264:                                ; preds = %loopEntry
  store i32 758772939, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %j.reload138 = load volatile i32*, i32** %j.reg2mem
  %211 = load i32, i32* %j.reload138, align 4, !dbg !82
  %212 = sub i32 0, %211
  %213 = sub i32 0, 1
  %214 = add i32 %212, %213
  %215 = sub i32 0, %214
  %inc19 = add nsw i32 %211, 1, !dbg !82
  %j.reload137 = load volatile i32*, i32** %j.reg2mem
  store i32 %215, i32* %j.reload137, align 4, !dbg !82
  store i32 1300836155, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %found.reload133 = load volatile i32*, i32** %found.reg2mem
  %216 = load i32, i32* %found.reload133, align 4, !dbg !83
  %tobool20 = icmp ne i32 %216, 0, !dbg !83
  %217 = select i1 %tobool20, i32 1370435579, i32 -1980283113
  store i32 %217, i32* %switchVar
  br label %loopEnd

if.then21:                                        ; preds = %loopEntry
  %218 = load i32, i32* @x
  %219 = load i32, i32* @y
  %220 = sub i32 0, 1
  %221 = add i32 %218, %220
  %222 = sub i32 %218, 1
  %223 = mul i32 %218, %221
  %224 = urem i32 %223, 2
  %225 = icmp eq i32 %224, 0
  %226 = icmp slt i32 %219, 10
  %227 = and i1 %225, %226
  %228 = xor i1 %225, %226
  %229 = or i1 %227, %228
  %230 = or i1 %225, %226
  %231 = select i1 %229, i32 -816722159, i32 -998770272
  store i32 %231, i32* %switchVar
  br label %loopEnd

originalBB66:                                     ; preds = %loopEntry
  %value.reload130 = load volatile i32*, i32** %value.reg2mem
  %232 = load i32, i32* %value.reload130, align 4, !dbg !85
  %hist.reload106 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %233 = load %struct.Pair*, %struct.Pair** %hist.reload106, align 8, !dbg !87
  %hist_size.reload120 = load volatile i32*, i32** %hist_size.reg2mem
  %234 = load i32, i32* %hist_size.reload120, align 4, !dbg !88
  %idxprom22 = sext i32 %234 to i64, !dbg !87
  %arrayidx23 = getelementptr inbounds %struct.Pair, %struct.Pair* %233, i64 %idxprom22, !dbg !87
  %value24 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23, i32 0, i32 0, !dbg !89
  store i32 %232, i32* %value24, align 4, !dbg !90
  %hist.reload105 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %235 = load %struct.Pair*, %struct.Pair** %hist.reload105, align 8, !dbg !91
  %hist_size.reload119 = load volatile i32*, i32** %hist_size.reg2mem
  %236 = load i32, i32* %hist_size.reload119, align 4, !dbg !92
  %idxprom25 = sext i32 %236 to i64, !dbg !91
  %arrayidx26 = getelementptr inbounds %struct.Pair, %struct.Pair* %235, i64 %idxprom25, !dbg !91
  %count27 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26, i32 0, i32 1, !dbg !93
  store i32 1, i32* %count27, align 4, !dbg !94
  %hist_size.reload118 = load volatile i32*, i32** %hist_size.reg2mem
  %237 = load i32, i32* %hist_size.reload118, align 4, !dbg !95
  %238 = sub i32 0, %237
  %239 = sub i32 0, 1
  %240 = add i32 %238, %239
  %241 = sub i32 0, %240
  %inc28 = add nsw i32 %237, 1, !dbg !95
  %hist_size.reload117 = load volatile i32*, i32** %hist_size.reg2mem
  store i32 %241, i32* %hist_size.reload117, align 4, !dbg !95
  %242 = load i32, i32* @x
  %243 = load i32, i32* @y
  %244 = sub i32 0, 1
  %245 = add i32 %242, %244
  %246 = sub i32 %242, 1
  %247 = mul i32 %242, %245
  %248 = urem i32 %247, 2
  %249 = icmp eq i32 %248, 0
  %250 = icmp slt i32 %243, 10
  %251 = xor i1 %249, true
  %252 = xor i1 %250, true
  %253 = xor i1 false, true
  %254 = and i1 %251, false
  %255 = and i1 %249, %253
  %256 = and i1 %252, false
  %257 = and i1 %250, %253
  %258 = or i1 %254, %255
  %259 = or i1 %256, %257
  %260 = xor i1 %258, %259
  %261 = or i1 %251, %252
  %262 = xor i1 %261, true
  %263 = or i1 false, %253
  %264 = and i1 %262, %263
  %265 = or i1 %260, %264
  %266 = or i1 %249, %250
  %267 = select i1 %265, i32 667982878, i32 -998770272
  store i32 %267, i32* %switchVar
  br label %loopEnd

originalBBpart269:                                ; preds = %loopEntry
  store i32 1370435579, i32* %switchVar
  br label %loopEnd

if.end29:                                         ; preds = %loopEntry
  %268 = load i32, i32* @x
  %269 = load i32, i32* @y
  %270 = sub i32 %268, -1152170789
  %271 = sub i32 %270, 1
  %272 = add i32 %271, -1152170789
  %273 = sub i32 %268, 1
  %274 = mul i32 %268, %272
  %275 = urem i32 %274, 2
  %276 = icmp eq i32 %275, 0
  %277 = icmp slt i32 %269, 10
  %278 = and i1 %276, %277
  %279 = xor i1 %276, %277
  %280 = or i1 %278, %279
  %281 = or i1 %276, %277
  %282 = select i1 %280, i32 -1176972023, i32 -702924520
  store i32 %282, i32* %switchVar
  br label %loopEnd

originalBB71:                                     ; preds = %loopEntry
  %283 = load i32, i32* @x
  %284 = load i32, i32* @y
  %285 = sub i32 %283, -1606414502
  %286 = sub i32 %285, 1
  %287 = add i32 %286, -1606414502
  %288 = sub i32 %283, 1
  %289 = mul i32 %283, %287
  %290 = urem i32 %289, 2
  %291 = icmp eq i32 %290, 0
  %292 = icmp slt i32 %284, 10
  %293 = and i1 %291, %292
  %294 = xor i1 %291, %292
  %295 = or i1 %293, %294
  %296 = or i1 %291, %292
  %297 = select i1 %295, i32 1021881563, i32 -702924520
  store i32 %297, i32* %switchVar
  br label %loopEnd

originalBBpart273:                                ; preds = %loopEntry
  store i32 418344315, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %i.reload125 = load volatile i32*, i32** %i.reg2mem
  %298 = load i32, i32* %i.reload125, align 4, !dbg !96
  %299 = sub i32 0, 1
  %300 = sub i32 %298, %299
  %inc31 = add nsw i32 %298, 1, !dbg !96
  %i.reload124 = load volatile i32*, i32** %i.reg2mem
  store i32 %300, i32* %i.reload124, align 4, !dbg !96
  store i32 -1243517587, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count_exact_three, metadata !97, metadata !DIExpression()), !dbg !98
  %count_exact_three.reload146 = load volatile i32*, i32** %count_exact_three.reg2mem
  store i32 0, i32* %count_exact_three.reload146, align 4, !dbg !98
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !99, metadata !DIExpression()), !dbg !101
  %i33.reload150 = load volatile i32*, i32** %i33.reg2mem
  store i32 0, i32* %i33.reload150, align 4, !dbg !101
  store i32 1220257533, i32* %switchVar
  br label %loopEnd

for.cond34:                                       ; preds = %loopEntry
  %i33.reload149 = load volatile i32*, i32** %i33.reg2mem
  %301 = load i32, i32* %i33.reload149, align 4, !dbg !102
  %hist_size.reload116 = load volatile i32*, i32** %hist_size.reg2mem
  %302 = load i32, i32* %hist_size.reload116, align 4, !dbg !104
  %cmp35 = icmp slt i32 %301, %302, !dbg !105
  %303 = select i1 %cmp35, i32 387568557, i32 299637708
  store i32 %303, i32* %switchVar
  br label %loopEnd

for.body37:                                       ; preds = %loopEntry
  %hist.reload104 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %304 = load %struct.Pair*, %struct.Pair** %hist.reload104, align 8, !dbg !106
  %i33.reload148 = load volatile i32*, i32** %i33.reg2mem
  %305 = load i32, i32* %i33.reload148, align 4, !dbg !109
  %idxprom38 = sext i32 %305 to i64, !dbg !106
  %arrayidx39 = getelementptr inbounds %struct.Pair, %struct.Pair* %304, i64 %idxprom38, !dbg !106
  %count40 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx39, i32 0, i32 1, !dbg !110
  %306 = load i32, i32* %count40, align 4, !dbg !110
  %cmp41 = icmp eq i32 %306, 3, !dbg !111
  %307 = select i1 %cmp41, i32 -204381878, i32 -1228337178
  store i32 %307, i32* %switchVar
  br label %loopEnd

if.then43:                                        ; preds = %loopEntry
  %count_exact_three.reload145 = load volatile i32*, i32** %count_exact_three.reg2mem
  %308 = load i32, i32* %count_exact_three.reload145, align 4, !dbg !112
  %309 = sub i32 0, 1
  %310 = sub i32 %308, %309
  %inc44 = add nsw i32 %308, 1, !dbg !112
  %count_exact_three.reload144 = load volatile i32*, i32** %count_exact_three.reg2mem
  store i32 %310, i32* %count_exact_three.reload144, align 4, !dbg !112
  store i32 -1228337178, i32* %switchVar
  br label %loopEnd

if.end45:                                         ; preds = %loopEntry
  %311 = load i32, i32* @x
  %312 = load i32, i32* @y
  %313 = sub i32 %311, -1121384667
  %314 = sub i32 %313, 1
  %315 = add i32 %314, -1121384667
  %316 = sub i32 %311, 1
  %317 = mul i32 %311, %315
  %318 = urem i32 %317, 2
  %319 = icmp eq i32 %318, 0
  %320 = icmp slt i32 %312, 10
  %321 = and i1 %319, %320
  %322 = xor i1 %319, %320
  %323 = or i1 %321, %322
  %324 = or i1 %319, %320
  %325 = select i1 %323, i32 -912214108, i32 1716400566
  store i32 %325, i32* %switchVar
  br label %loopEnd

originalBB75:                                     ; preds = %loopEntry
  %326 = load i32, i32* @x
  %327 = load i32, i32* @y
  %328 = sub i32 0, 1
  %329 = add i32 %326, %328
  %330 = sub i32 %326, 1
  %331 = mul i32 %326, %329
  %332 = urem i32 %331, 2
  %333 = icmp eq i32 %332, 0
  %334 = icmp slt i32 %327, 10
  %335 = xor i1 %333, true
  %336 = xor i1 %334, true
  %337 = xor i1 true, true
  %338 = and i1 %335, true
  %339 = and i1 %333, %337
  %340 = and i1 %336, true
  %341 = and i1 %334, %337
  %342 = or i1 %338, %339
  %343 = or i1 %340, %341
  %344 = xor i1 %342, %343
  %345 = or i1 %335, %336
  %346 = xor i1 %345, true
  %347 = or i1 true, %337
  %348 = and i1 %346, %347
  %349 = or i1 %344, %348
  %350 = or i1 %333, %334
  %351 = select i1 %349, i32 704943241, i32 1716400566
  store i32 %351, i32* %switchVar
  br label %loopEnd

originalBBpart277:                                ; preds = %loopEntry
  store i32 -2008821757, i32* %switchVar
  br label %loopEnd

for.inc46:                                        ; preds = %loopEntry
  %i33.reload147 = load volatile i32*, i32** %i33.reg2mem
  %352 = load i32, i32* %i33.reload147, align 4, !dbg !114
  %353 = sub i32 0, %352
  %354 = sub i32 0, 1
  %355 = add i32 %353, %354
  %356 = sub i32 0, %355
  %inc47 = add nsw i32 %352, 1, !dbg !114
  %i33.reload = load volatile i32*, i32** %i33.reg2mem
  store i32 %356, i32* %i33.reload, align 4, !dbg !114
  store i32 1220257533, i32* %switchVar
  br label %loopEnd

for.end48:                                        ; preds = %loopEntry
  %357 = load i32, i32* @x
  %358 = load i32, i32* @y
  %359 = sub i32 %357, -429180495
  %360 = sub i32 %359, 1
  %361 = add i32 %360, -429180495
  %362 = sub i32 %357, 1
  %363 = mul i32 %357, %361
  %364 = urem i32 %363, 2
  %365 = icmp eq i32 %364, 0
  %366 = icmp slt i32 %358, 10
  %367 = and i1 %365, %366
  %368 = xor i1 %365, %366
  %369 = or i1 %367, %368
  %370 = or i1 %365, %366
  %371 = select i1 %369, i32 992626444, i32 -1968758824
  store i32 %371, i32* %switchVar
  br label %loopEnd

originalBB79:                                     ; preds = %loopEntry
  %count_exact_three.reload143 = load volatile i32*, i32** %count_exact_three.reg2mem
  %372 = load i32, i32* %count_exact_three.reload143, align 4, !dbg !115
  store i32 %372, i32* @result, align 4, !dbg !116
  %hist.reload103 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %373 = load %struct.Pair*, %struct.Pair** %hist.reload103, align 8, !dbg !117
  %374 = bitcast %struct.Pair* %373 to i8*, !dbg !117
  call void @free(i8* %374), !dbg !118
  %call49 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !119
  %retval.reload92 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload92, align 4, !dbg !120
  %375 = load i32, i32* @x
  %376 = load i32, i32* @y
  %377 = sub i32 %375, -309981447
  %378 = sub i32 %377, 1
  %379 = add i32 %378, -309981447
  %380 = sub i32 %375, 1
  %381 = mul i32 %375, %379
  %382 = urem i32 %381, 2
  %383 = icmp eq i32 %382, 0
  %384 = icmp slt i32 %376, 10
  %385 = xor i1 %383, true
  %386 = xor i1 %384, true
  %387 = xor i1 false, true
  %388 = and i1 %385, false
  %389 = and i1 %383, %387
  %390 = and i1 %386, false
  %391 = and i1 %384, %387
  %392 = or i1 %388, %389
  %393 = or i1 %390, %391
  %394 = xor i1 %392, %393
  %395 = or i1 %385, %386
  %396 = xor i1 %395, true
  %397 = or i1 false, %387
  %398 = and i1 %396, %397
  %399 = or i1 %394, %398
  %400 = or i1 %383, %384
  %401 = select i1 %399, i32 -646196707, i32 -1968758824
  store i32 %401, i32* %switchVar
  br label %loopEnd

originalBBpart281:                                ; preds = %loopEntry
  store i32 -2140969340, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %402 = load i32, i32* @x
  %403 = load i32, i32* @y
  %404 = add i32 %402, 1381524666
  %405 = sub i32 %404, 1
  %406 = sub i32 %405, 1381524666
  %407 = sub i32 %402, 1
  %408 = mul i32 %402, %406
  %409 = urem i32 %408, 2
  %410 = icmp eq i32 %409, 0
  %411 = icmp slt i32 %403, 10
  %412 = and i1 %410, %411
  %413 = xor i1 %410, %411
  %414 = or i1 %412, %413
  %415 = or i1 %410, %411
  %416 = select i1 %414, i32 -1458047902, i32 -883092022
  store i32 %416, i32* %switchVar
  br label %loopEnd

originalBB83:                                     ; preds = %loopEntry
  %retval.reload91 = load volatile i32*, i32** %retval.reg2mem
  %417 = load i32, i32* %retval.reload91, align 4, !dbg !121
  store i32 %417, i32* %.reg2mem151
  %418 = load i32, i32* @x
  %419 = load i32, i32* @y
  %420 = add i32 %418, -310444891
  %421 = sub i32 %420, 1
  %422 = sub i32 %421, -310444891
  %423 = sub i32 %418, 1
  %424 = mul i32 %418, %422
  %425 = urem i32 %424, 2
  %426 = icmp eq i32 %425, 0
  %427 = icmp slt i32 %419, 10
  %428 = xor i1 %426, true
  %429 = xor i1 %427, true
  %430 = xor i1 false, true
  %431 = and i1 %428, false
  %432 = and i1 %426, %430
  %433 = and i1 %429, false
  %434 = and i1 %427, %430
  %435 = or i1 %431, %432
  %436 = or i1 %433, %434
  %437 = xor i1 %435, %436
  %438 = or i1 %428, %429
  %439 = xor i1 %438, true
  %440 = or i1 false, %430
  %441 = and i1 %439, %440
  %442 = or i1 %437, %441
  %443 = or i1 %426, %427
  %444 = select i1 %442, i32 706820240, i32 -883092022
  store i32 %444, i32* %switchVar
  br label %loopEnd

originalBBpart285:                                ; preds = %loopEntry
  %.reload152 = load volatile i32, i32* %.reg2mem151
  ret i32 %.reload152, !dbg !121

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
  %count_exact_threealteredBB = alloca i32, align 4
  %i33alteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !122, metadata !DIExpression()), !dbg !25
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !134, metadata !DIExpression()), !dbg !27
  %445 = load i32, i32* %argc.addralteredBB, align 4, !dbg !28
  %cmpalteredBB = icmp sle i32 %445, 1, !dbg !30
  store i32 -1607911130, i32* %switchVar
  br label %loopEnd

originalBB50alteredBB:                            ; preds = %loopEntry
  %hist_size.reload115 = load volatile i32*, i32** %hist_size.reg2mem
  store i32 0, i32* %hist_size.reload115, align 4, !dbg !46
  call void @llvm.dbg.declare(metadata !4, metadata !135, metadata !DIExpression()), !dbg !49
  %i.reload123 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload123, align 4, !dbg !49
  store i32 -1225317618, i32* %switchVar
  br label %loopEnd

originalBB54alteredBB:                            ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %446 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !57
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %447 = load i32, i32* %i.reload, align 4, !dbg !58
  %idxpromalteredBB = sext i32 %447 to i64, !dbg !57
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %446, i64 %idxpromalteredBB, !dbg !57
  %448 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !57
  %call5alteredBB = call i32 @atoi(i8* %448), !dbg !59
  %value.reload129 = load volatile i32*, i32** %value.reg2mem
  store i32 %call5alteredBB, i32* %value.reload129, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata !4, metadata !148, metadata !DIExpression()), !dbg !61
  %found.reload = load volatile i32*, i32** %found.reg2mem
  store i32 0, i32* %found.reload, align 4, !dbg !61
  call void @llvm.dbg.declare(metadata !4, metadata !163, metadata !DIExpression()), !dbg !64
  %j.reload136 = load volatile i32*, i32** %j.reg2mem
  store i32 0, i32* %j.reload136, align 4, !dbg !64
  store i32 -1416860160, i32* %switchVar
  br label %loopEnd

originalBB58alteredBB:                            ; preds = %loopEntry
  %j.reload = load volatile i32*, i32** %j.reg2mem
  %449 = load i32, i32* %j.reload, align 4, !dbg !65
  %hist_size.reload114 = load volatile i32*, i32** %hist_size.reg2mem
  %450 = load i32, i32* %hist_size.reload114, align 4, !dbg !67
  %cmp7alteredBB = icmp slt i32 %449, %450, !dbg !68
  store i32 -1096892410, i32* %switchVar
  br label %loopEnd

originalBB62alteredBB:                            ; preds = %loopEntry
  store i32 1148310504, i32* %switchVar
  br label %loopEnd

originalBB66alteredBB:                            ; preds = %loopEntry
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %451 = load i32, i32* %value.reload, align 4, !dbg !85
  %hist.reload102 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %452 = load %struct.Pair*, %struct.Pair** %hist.reload102, align 8, !dbg !87
  %hist_size.reload113 = load volatile i32*, i32** %hist_size.reg2mem
  %453 = load i32, i32* %hist_size.reload113, align 4, !dbg !88
  %idxprom22alteredBB = sext i32 %453 to i64, !dbg !87
  %arrayidx23alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %452, i64 %idxprom22alteredBB, !dbg !87
  %value24alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23alteredBB, i32 0, i32 0, !dbg !89
  store i32 %451, i32* %value24alteredBB, align 4, !dbg !90
  %hist.reload101 = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %454 = load %struct.Pair*, %struct.Pair** %hist.reload101, align 8, !dbg !91
  %hist_size.reload112 = load volatile i32*, i32** %hist_size.reg2mem
  %455 = load i32, i32* %hist_size.reload112, align 4, !dbg !92
  %idxprom25alteredBB = sext i32 %455 to i64, !dbg !91
  %arrayidx26alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %454, i64 %idxprom25alteredBB, !dbg !91
  %count27alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26alteredBB, i32 0, i32 1, !dbg !93
  store i32 1, i32* %count27alteredBB, align 4, !dbg !94
  %hist_size.reload111 = load volatile i32*, i32** %hist_size.reg2mem
  %456 = load i32, i32* %hist_size.reload111, align 4, !dbg !95
  %457 = add i32 0, -540787984
  %458 = sub i32 %457, %456
  %459 = sub i32 %458, -540787984
  %_ = sub i32 0, %456
  %460 = sub i32 0, %459
  %461 = sub i32 0, 1
  %462 = add i32 %460, %461
  %463 = sub i32 0, %462
  %gen = add i32 %459, 1
  %_67 = shl i32 %456, 1
  %464 = sub i32 0, 1
  %465 = sub i32 %456, %464
  %inc28alteredBB = add nsw i32 %456, 1, !dbg !95
  %hist_size.reload = load volatile i32*, i32** %hist_size.reg2mem
  store i32 %465, i32* %hist_size.reload, align 4, !dbg !95
  store i32 -816722159, i32* %switchVar
  br label %loopEnd

originalBB71alteredBB:                            ; preds = %loopEntry
  store i32 -1176972023, i32* %switchVar
  br label %loopEnd

originalBB75alteredBB:                            ; preds = %loopEntry
  store i32 -912214108, i32* %switchVar
  br label %loopEnd

originalBB79alteredBB:                            ; preds = %loopEntry
  %count_exact_three.reload = load volatile i32*, i32** %count_exact_three.reg2mem
  %466 = load i32, i32* %count_exact_three.reload, align 4, !dbg !115
  store i32 %466, i32* @result, align 4, !dbg !116
  %hist.reload = load volatile %struct.Pair**, %struct.Pair*** %hist.reg2mem
  %467 = load %struct.Pair*, %struct.Pair** %hist.reload, align 8, !dbg !117
  %468 = bitcast %struct.Pair* %467 to i8*, !dbg !117
  call void @free(i8* %468), !dbg !118
  %call49alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !119
  %retval.reload90 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload90, align 4, !dbg !120
  store i32 992626444, i32* %switchVar
  br label %loopEnd

originalBB83alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %469 = load i32, i32* %retval.reload, align 4, !dbg !121
  store i32 -1458047902, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB83alteredBB, %originalBB79alteredBB, %originalBB75alteredBB, %originalBB71alteredBB, %originalBB66alteredBB, %originalBB62alteredBB, %originalBB58alteredBB, %originalBB54alteredBB, %originalBB50alteredBB, %originalBBalteredBB, %originalBB83, %return, %originalBBpart281, %originalBB79, %for.end48, %for.inc46, %originalBBpart277, %originalBB75, %if.end45, %if.then43, %for.body37, %for.cond34, %for.end32, %for.inc30, %originalBBpart273, %originalBB71, %if.end29, %originalBBpart269, %originalBB66, %if.then21, %for.end, %for.inc, %originalBBpart264, %originalBB62, %if.end18, %if.then15, %for.body9, %originalBBpart260, %originalBB58, %for.cond6, %originalBBpart256, %originalBB54, %for.body, %for.cond, %originalBBpart252, %originalBB50, %if.end2, %if.then1, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_exactly_three.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/count_exactly_three.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !{!0}
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!11, !11, !21}
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!24 = !DILocalVariable(name: "argc", arg: 1, scope: !18, file: !8, line: 32, type: !11)
!25 = !DILocation(line: 32, column: 14, scope: !18)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !18, file: !8, line: 32, type: !21)
!27 = !DILocation(line: 32, column: 26, scope: !18)
!28 = !DILocation(line: 33, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !18, file: !8, line: 33, column: 9)
!30 = !DILocation(line: 33, column: 14, scope: !29)
!31 = !DILocation(line: 34, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !29, file: !8, line: 33, column: 20)
!33 = !DILocalVariable(name: "hist", scope: !18, file: !8, line: 38, type: !6)
!34 = !DILocation(line: 38, column: 18, scope: !18)
!35 = !DILocation(line: 38, column: 48, scope: !18)
!36 = !DILocation(line: 38, column: 53, scope: !18)
!37 = !DILocation(line: 38, column: 47, scope: !18)
!38 = !DILocation(line: 38, column: 58, scope: !18)
!39 = !DILocation(line: 38, column: 40, scope: !18)
!40 = !DILocation(line: 38, column: 25, scope: !18)
!41 = !DILocation(line: 39, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !18, file: !8, line: 39, column: 9)
!43 = !DILocation(line: 40, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !42, file: !8, line: 39, column: 16)
!45 = !DILocalVariable(name: "hist_size", scope: !18, file: !8, line: 43, type: !11)
!46 = !DILocation(line: 43, column: 9, scope: !18)
!47 = !DILocalVariable(name: "i", scope: !48, file: !8, line: 45, type: !11)
!48 = distinct !DILexicalBlock(scope: !18, file: !8, line: 45, column: 5)
!49 = !DILocation(line: 45, column: 14, scope: !48)
!50 = !DILocation(line: 45, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !8, line: 45, column: 5)
!52 = !DILocation(line: 45, column: 25, scope: !51)
!53 = !DILocation(line: 45, column: 23, scope: !51)
!54 = !DILocalVariable(name: "value", scope: !55, file: !8, line: 46, type: !11)
!55 = distinct !DILexicalBlock(scope: !51, file: !8, line: 45, column: 36)
!56 = !DILocation(line: 46, column: 13, scope: !55)
!57 = !DILocation(line: 46, column: 26, scope: !55)
!58 = !DILocation(line: 46, column: 31, scope: !55)
!59 = !DILocation(line: 46, column: 21, scope: !55)
!60 = !DILocalVariable(name: "found", scope: !55, file: !8, line: 47, type: !11)
!61 = !DILocation(line: 47, column: 13, scope: !55)
!62 = !DILocalVariable(name: "j", scope: !63, file: !8, line: 48, type: !11)
!63 = distinct !DILexicalBlock(scope: !55, file: !8, line: 48, column: 9)
!64 = !DILocation(line: 48, column: 18, scope: !63)
!65 = !DILocation(line: 48, column: 25, scope: !66)
!66 = distinct !DILexicalBlock(scope: !63, file: !8, line: 48, column: 9)
!67 = !DILocation(line: 48, column: 29, scope: !66)
!68 = !DILocation(line: 48, column: 27, scope: !66)
!69 = !DILocation(line: 49, column: 17, scope: !70)
!70 = distinct !DILexicalBlock(scope: !71, file: !8, line: 49, column: 17)
!71 = distinct !DILexicalBlock(scope: !66, file: !8, line: 48, column: 45)
!72 = !DILocation(line: 49, column: 22, scope: !70)
!73 = !DILocation(line: 49, column: 25, scope: !70)
!74 = !DILocation(line: 49, column: 34, scope: !70)
!75 = !DILocation(line: 49, column: 31, scope: !70)
!76 = !DILocation(line: 50, column: 17, scope: !77)
!77 = distinct !DILexicalBlock(scope: !70, file: !8, line: 49, column: 41)
!78 = !DILocation(line: 50, column: 22, scope: !77)
!79 = !DILocation(line: 50, column: 25, scope: !77)
!80 = !DILocation(line: 50, column: 30, scope: !77)
!81 = !DILocation(line: 51, column: 23, scope: !77)
!82 = !DILocation(line: 48, column: 40, scope: !66)
!83 = !DILocation(line: 55, column: 14, scope: !84)
!84 = distinct !DILexicalBlock(scope: !55, file: !8, line: 55, column: 13)
!85 = !DILocation(line: 56, column: 37, scope: !86)
!86 = distinct !DILexicalBlock(scope: !84, file: !8, line: 55, column: 21)
!87 = !DILocation(line: 56, column: 13, scope: !86)
!88 = !DILocation(line: 56, column: 18, scope: !86)
!89 = !DILocation(line: 56, column: 29, scope: !86)
!90 = !DILocation(line: 56, column: 35, scope: !86)
!91 = !DILocation(line: 57, column: 13, scope: !86)
!92 = !DILocation(line: 57, column: 18, scope: !86)
!93 = !DILocation(line: 57, column: 29, scope: !86)
!94 = !DILocation(line: 57, column: 35, scope: !86)
!95 = !DILocation(line: 58, column: 22, scope: !86)
!96 = !DILocation(line: 45, column: 31, scope: !51)
!97 = !DILocalVariable(name: "count_exact_three", scope: !18, file: !8, line: 63, type: !11)
!98 = !DILocation(line: 63, column: 9, scope: !18)
!99 = !DILocalVariable(name: "i", scope: !100, file: !8, line: 64, type: !11)
!100 = distinct !DILexicalBlock(scope: !18, file: !8, line: 64, column: 5)
!101 = !DILocation(line: 64, column: 14, scope: !100)
!102 = !DILocation(line: 64, column: 21, scope: !103)
!103 = distinct !DILexicalBlock(scope: !100, file: !8, line: 64, column: 5)
!104 = !DILocation(line: 64, column: 25, scope: !103)
!105 = !DILocation(line: 64, column: 23, scope: !103)
!106 = !DILocation(line: 65, column: 13, scope: !107)
!107 = distinct !DILexicalBlock(scope: !108, file: !8, line: 65, column: 13)
!108 = distinct !DILexicalBlock(scope: !103, file: !8, line: 64, column: 41)
!109 = !DILocation(line: 65, column: 18, scope: !107)
!110 = !DILocation(line: 65, column: 21, scope: !107)
!111 = !DILocation(line: 65, column: 27, scope: !107)
!112 = !DILocation(line: 66, column: 30, scope: !113)
!113 = distinct !DILexicalBlock(scope: !107, file: !8, line: 65, column: 33)
!114 = !DILocation(line: 64, column: 36, scope: !103)
!115 = !DILocation(line: 70, column: 14, scope: !18)
!116 = !DILocation(line: 70, column: 12, scope: !18)
!117 = !DILocation(line: 72, column: 10, scope: !18)
!118 = !DILocation(line: 72, column: 5, scope: !18)
!119 = !DILocation(line: 74, column: 5, scope: !18)
!120 = !DILocation(line: 76, column: 5, scope: !18)
!121 = !DILocation(line: 77, column: 1, scope: !18)
!122 = !DILocalVariable(name: "argc", arg: 1, scope: !123, file: !8, line: 32, type: !11)
!123 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !124, retainedNodes: !4)
!124 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !125, globals: !131, splitDebugInlining: false, nameTableKind: None)
!125 = !{!126}
!126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !127, size: 64)
!127 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !128)
!128 = !{!129, !130}
!129 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !127, file: !8, line: 28, baseType: !11, size: 32)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !127, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!131 = !{!132}
!132 = !DIGlobalVariableExpression(var: !133, expr: !DIExpression())
!133 = distinct !DIGlobalVariable(name: "result", scope: !124, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!134 = !DILocalVariable(name: "argv", arg: 2, scope: !123, file: !8, line: 32, type: !21)
!135 = !DILocalVariable(name: "i", scope: !136, file: !8, line: 45, type: !11)
!136 = distinct !DILexicalBlock(scope: !137, file: !8, line: 45, column: 5)
!137 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !138, retainedNodes: !4)
!138 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !139, globals: !145, splitDebugInlining: false, nameTableKind: None)
!139 = !{!140}
!140 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 64)
!141 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !142)
!142 = !{!143, !144}
!143 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !141, file: !8, line: 28, baseType: !11, size: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !141, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!145 = !{!146}
!146 = !DIGlobalVariableExpression(var: !147, expr: !DIExpression())
!147 = distinct !DIGlobalVariable(name: "result", scope: !138, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!148 = !DILocalVariable(name: "found", scope: !149, file: !8, line: 47, type: !11)
!149 = distinct !DILexicalBlock(scope: !150, file: !8, line: 45, column: 36)
!150 = distinct !DILexicalBlock(scope: !151, file: !8, line: 45, column: 5)
!151 = distinct !DILexicalBlock(scope: !152, file: !8, line: 45, column: 5)
!152 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !153, retainedNodes: !4)
!153 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !154, globals: !160, splitDebugInlining: false, nameTableKind: None)
!154 = !{!155}
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !156, size: 64)
!156 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !157)
!157 = !{!158, !159}
!158 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !156, file: !8, line: 28, baseType: !11, size: 32)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !156, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!160 = !{!161}
!161 = !DIGlobalVariableExpression(var: !162, expr: !DIExpression())
!162 = distinct !DIGlobalVariable(name: "result", scope: !153, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!163 = !DILocalVariable(name: "j", scope: !164, file: !8, line: 48, type: !11)
!164 = distinct !DILexicalBlock(scope: !149, file: !8, line: 48, column: 9)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %.reload99.reg2mem = alloca i1
  %cmp3.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %tmp.reg2mem = alloca i32*
  %i8.reg2mem = alloca i32*
  %swapped.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %data.reg2mem = alloca i32**
  %n.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem54 = alloca i1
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
  store i1 %8, i1* %.reg2mem54
  %switchVar = alloca i32
  store i32 -832983788, i32* %switchVar
  %.reg2mem98 = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar53 = load i32, i32* %switchVar
  switch i32 %switchVar53, label %switchDefault [
    i32 -832983788, label %first
    i32 -1953786511, label %originalBB
    i32 -516712522, label %originalBBpart2
    i32 -705573372, label %if.then
    i32 870256112, label %if.end
    i32 -1616328017, label %if.then1
    i32 -2143282652, label %if.end2
    i32 -448913462, label %for.cond
    i32 -1618195934, label %originalBB41
    i32 -1244640393, label %originalBBpart243
    i32 261400208, label %for.body
    i32 471403289, label %for.inc
    i32 1662479714, label %for.end
    i32 636971098, label %originalBB45
    i32 -634031854, label %originalBBpart247
    i32 1478468781, label %do.body
    i32 1661229815, label %for.cond9
    i32 251355751, label %for.body13
    i32 717790067, label %if.then21
    i32 1992068799, label %if.end32
    i32 2007833178, label %for.inc33
    i32 -1608531790, label %for.end35
    i32 -649659624, label %do.cond
    i32 307964012, label %land.rhs
    i32 -1050882020, label %land.end
    i32 847937898, label %originalBB49
    i32 1667577974, label %originalBBpart251
    i32 -61626238, label %do.end
    i32 23312506, label %return
    i32 -154673623, label %originalBBalteredBB
    i32 -1985041654, label %originalBB41alteredBB
    i32 -1682236984, label %originalBB45alteredBB
    i32 -1274527534, label %originalBB49alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload55 = load volatile i1, i1* %.reg2mem54
  %9 = xor i1 %.reload, true
  %10 = xor i1 %.reload55, true
  %11 = xor i1 false, true
  %12 = and i1 %9, false
  %13 = and i1 %.reload, %11
  %14 = and i1 %10, false
  %15 = and i1 %.reload55, %11
  %16 = or i1 %12, %13
  %17 = or i1 %14, %15
  %18 = xor i1 %16, %17
  %19 = or i1 %9, %10
  %20 = xor i1 %19, true
  %21 = or i1 false, %11
  %22 = and i1 %20, %21
  %23 = or i1 %18, %22
  %24 = or i1 %.reload, %.reload55
  %25 = select i1 %23, i32 -1953786511, i32 -154673623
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
  %data = alloca i32*, align 8
  store i32** %data, i32*** %data.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %swapped = alloca i32, align 4
  store i32* %swapped, i32** %swapped.reg2mem
  %i8 = alloca i32, align 4
  store i32* %i8, i32** %i8.reg2mem
  %tmp = alloca i32, align 4
  store i32* %tmp, i32** %tmp.reg2mem
  %retval.reload59 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload59, align 4
  %argc.addr.reload61 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload61, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  %argv.addr.reload62 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload62, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %argc.addr.reload60 = load volatile i32*, i32** %argc.addr.reg2mem
  %26 = load i32, i32* %argc.addr.reload60, align 4, !dbg !25
  %cmp = icmp sle i32 %26, 1, !dbg !27
  store i1 %cmp, i1* %cmp.reg2mem
  %27 = load i32, i32* @x
  %28 = load i32, i32* @y
  %29 = add i32 %27, 268043950
  %30 = sub i32 %29, 1
  %31 = sub i32 %30, 268043950
  %32 = sub i32 %27, 1
  %33 = mul i32 %27, %31
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %28, 10
  %37 = and i1 %35, %36
  %38 = xor i1 %35, %36
  %39 = or i1 %37, %38
  %40 = or i1 %35, %36
  %41 = select i1 %39, i32 -516712522, i32 -154673623
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %42 = select i1 %cmp.reload, i32 -705573372, i32 870256112
  store i32 %42, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload58 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload58, align 4, !dbg !28
  store i32 23312506, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %43 = load i32, i32* %argc.addr.reload, align 4, !dbg !32
  %44 = sub i32 0, 1
  %45 = add i32 %43, %44
  %sub = sub nsw i32 %43, 1, !dbg !33
  %n.reload69 = load volatile i32*, i32** %n.reg2mem
  store i32 %45, i32* %n.reload69, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %data, metadata !34, metadata !DIExpression()), !dbg !35
  %n.reload68 = load volatile i32*, i32** %n.reg2mem
  %46 = load i32, i32* %n.reload68, align 4, !dbg !36
  %conv = sext i32 %46 to i64, !dbg !37
  %mul = mul i64 %conv, 4, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %47 = bitcast i8* %call to i32*, !dbg !40
  %data.reload79 = load volatile i32**, i32*** %data.reg2mem
  store i32* %47, i32** %data.reload79, align 8, !dbg !35
  %data.reload78 = load volatile i32**, i32*** %data.reg2mem
  %48 = load i32*, i32** %data.reload78, align 8, !dbg !41
  %tobool = icmp ne i32* %48, null, !dbg !41
  %49 = select i1 %tobool, i32 -2143282652, i32 -1616328017
  store i32 %49, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %retval.reload57 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload57, align 4, !dbg !43
  store i32 23312506, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  %i.reload85 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload85, align 4, !dbg !46
  store i32 -448913462, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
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
  %63 = select i1 %61, i32 -1618195934, i32 -1985041654
  store i32 %63, i32* %switchVar
  br label %loopEnd

originalBB41:                                     ; preds = %loopEntry
  %i.reload84 = load volatile i32*, i32** %i.reg2mem
  %64 = load i32, i32* %i.reload84, align 4, !dbg !47
  %n.reload67 = load volatile i32*, i32** %n.reg2mem
  %65 = load i32, i32* %n.reload67, align 4, !dbg !49
  %cmp3 = icmp slt i32 %64, %65, !dbg !50
  store i1 %cmp3, i1* %cmp3.reg2mem
  %66 = load i32, i32* @x
  %67 = load i32, i32* @y
  %68 = add i32 %66, 1499015962
  %69 = sub i32 %68, 1
  %70 = sub i32 %69, 1499015962
  %71 = sub i32 %66, 1
  %72 = mul i32 %66, %70
  %73 = urem i32 %72, 2
  %74 = icmp eq i32 %73, 0
  %75 = icmp slt i32 %67, 10
  %76 = and i1 %74, %75
  %77 = xor i1 %74, %75
  %78 = or i1 %76, %77
  %79 = or i1 %74, %75
  %80 = select i1 %78, i32 -1244640393, i32 -1985041654
  store i32 %80, i32* %switchVar
  br label %loopEnd

originalBBpart243:                                ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %81 = select i1 %cmp3.reload, i32 261400208, i32 1662479714
  store i32 %81, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %82 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !51
  %i.reload83 = load volatile i32*, i32** %i.reg2mem
  %83 = load i32, i32* %i.reload83, align 4, !dbg !53
  %84 = sub i32 0, 1
  %85 = sub i32 %83, %84
  %add = add nsw i32 %83, 1, !dbg !54
  %idxprom = sext i32 %85 to i64, !dbg !51
  %arrayidx = getelementptr inbounds i8*, i8** %82, i64 %idxprom, !dbg !51
  %86 = load i8*, i8** %arrayidx, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %86), !dbg !55
  %data.reload77 = load volatile i32**, i32*** %data.reg2mem
  %87 = load i32*, i32** %data.reload77, align 8, !dbg !56
  %i.reload82 = load volatile i32*, i32** %i.reg2mem
  %88 = load i32, i32* %i.reload82, align 4, !dbg !57
  %idxprom6 = sext i32 %88 to i64, !dbg !56
  %arrayidx7 = getelementptr inbounds i32, i32* %87, i64 %idxprom6, !dbg !56
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !58
  store i32 471403289, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload81 = load volatile i32*, i32** %i.reg2mem
  %89 = load i32, i32* %i.reload81, align 4, !dbg !59
  %90 = sub i32 %89, 1432531785
  %91 = add i32 %90, 1
  %92 = add i32 %91, 1432531785
  %inc = add nsw i32 %89, 1, !dbg !59
  %i.reload80 = load volatile i32*, i32** %i.reg2mem
  store i32 %92, i32* %i.reload80, align 4, !dbg !59
  store i32 -448913462, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %swapped, metadata !60, metadata !DIExpression()), !dbg !61
  %93 = load i32, i32* @x
  %94 = load i32, i32* @y
  %95 = sub i32 %93, 1543337951
  %96 = sub i32 %95, 1
  %97 = add i32 %96, 1543337951
  %98 = sub i32 %93, 1
  %99 = mul i32 %93, %97
  %100 = urem i32 %99, 2
  %101 = icmp eq i32 %100, 0
  %102 = icmp slt i32 %94, 10
  %103 = xor i1 %101, true
  %104 = xor i1 %102, true
  %105 = xor i1 true, true
  %106 = and i1 %103, true
  %107 = and i1 %101, %105
  %108 = and i1 %104, true
  %109 = and i1 %102, %105
  %110 = or i1 %106, %107
  %111 = or i1 %108, %109
  %112 = xor i1 %110, %111
  %113 = or i1 %103, %104
  %114 = xor i1 %113, true
  %115 = or i1 true, %105
  %116 = and i1 %114, %115
  %117 = or i1 %112, %116
  %118 = or i1 %101, %102
  %119 = select i1 %117, i32 636971098, i32 -1682236984
  store i32 %119, i32* %switchVar
  br label %loopEnd

originalBB45:                                     ; preds = %loopEntry
  %120 = load i32, i32* @x
  %121 = load i32, i32* @y
  %122 = sub i32 %120, -28845173
  %123 = sub i32 %122, 1
  %124 = add i32 %123, -28845173
  %125 = sub i32 %120, 1
  %126 = mul i32 %120, %124
  %127 = urem i32 %126, 2
  %128 = icmp eq i32 %127, 0
  %129 = icmp slt i32 %121, 10
  %130 = and i1 %128, %129
  %131 = xor i1 %128, %129
  %132 = or i1 %130, %131
  %133 = or i1 %128, %129
  %134 = select i1 %132, i32 -634031854, i32 -1682236984
  store i32 %134, i32* %switchVar
  br label %loopEnd

originalBBpart247:                                ; preds = %loopEntry
  store i32 1478468781, i32* %switchVar
  br label %loopEnd

do.body:                                          ; preds = %loopEntry
  %swapped.reload87 = load volatile i32*, i32** %swapped.reg2mem
  store i32 0, i32* %swapped.reload87, align 4, !dbg !62
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !64, metadata !DIExpression()), !dbg !66
  %i8.reload96 = load volatile i32*, i32** %i8.reg2mem
  store i32 0, i32* %i8.reload96, align 4, !dbg !66
  store i32 1661229815, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %i8.reload95 = load volatile i32*, i32** %i8.reg2mem
  %135 = load i32, i32* %i8.reload95, align 4, !dbg !67
  %n.reload66 = load volatile i32*, i32** %n.reg2mem
  %136 = load i32, i32* %n.reload66, align 4, !dbg !69
  %137 = sub i32 0, 1
  %138 = add i32 %136, %137
  %sub10 = sub nsw i32 %136, 1, !dbg !70
  %cmp11 = icmp slt i32 %135, %138, !dbg !71
  %139 = select i1 %cmp11, i32 251355751, i32 -1608531790
  store i32 %139, i32* %switchVar
  br label %loopEnd

for.body13:                                       ; preds = %loopEntry
  %data.reload76 = load volatile i32**, i32*** %data.reg2mem
  %140 = load i32*, i32** %data.reload76, align 8, !dbg !72
  %i8.reload94 = load volatile i32*, i32** %i8.reg2mem
  %141 = load i32, i32* %i8.reload94, align 4, !dbg !75
  %idxprom14 = sext i32 %141 to i64, !dbg !72
  %arrayidx15 = getelementptr inbounds i32, i32* %140, i64 %idxprom14, !dbg !72
  %142 = load i32, i32* %arrayidx15, align 4, !dbg !72
  %data.reload75 = load volatile i32**, i32*** %data.reg2mem
  %143 = load i32*, i32** %data.reload75, align 8, !dbg !76
  %i8.reload93 = load volatile i32*, i32** %i8.reg2mem
  %144 = load i32, i32* %i8.reload93, align 4, !dbg !77
  %145 = sub i32 0, 1
  %146 = sub i32 %144, %145
  %add16 = add nsw i32 %144, 1, !dbg !78
  %idxprom17 = sext i32 %146 to i64, !dbg !76
  %arrayidx18 = getelementptr inbounds i32, i32* %143, i64 %idxprom17, !dbg !76
  %147 = load i32, i32* %arrayidx18, align 4, !dbg !76
  %cmp19 = icmp sgt i32 %142, %147, !dbg !79
  %148 = select i1 %cmp19, i32 717790067, i32 1992068799
  store i32 %148, i32* %switchVar
  br label %loopEnd

if.then21:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !80, metadata !DIExpression()), !dbg !82
  %data.reload74 = load volatile i32**, i32*** %data.reg2mem
  %149 = load i32*, i32** %data.reload74, align 8, !dbg !83
  %i8.reload92 = load volatile i32*, i32** %i8.reg2mem
  %150 = load i32, i32* %i8.reload92, align 4, !dbg !84
  %idxprom22 = sext i32 %150 to i64, !dbg !83
  %arrayidx23 = getelementptr inbounds i32, i32* %149, i64 %idxprom22, !dbg !83
  %151 = load i32, i32* %arrayidx23, align 4, !dbg !83
  %tmp.reload97 = load volatile i32*, i32** %tmp.reg2mem
  store i32 %151, i32* %tmp.reload97, align 4, !dbg !82
  %data.reload73 = load volatile i32**, i32*** %data.reg2mem
  %152 = load i32*, i32** %data.reload73, align 8, !dbg !85
  %i8.reload91 = load volatile i32*, i32** %i8.reg2mem
  %153 = load i32, i32* %i8.reload91, align 4, !dbg !86
  %154 = sub i32 0, 1
  %155 = sub i32 %153, %154
  %add24 = add nsw i32 %153, 1, !dbg !87
  %idxprom25 = sext i32 %155 to i64, !dbg !85
  %arrayidx26 = getelementptr inbounds i32, i32* %152, i64 %idxprom25, !dbg !85
  %156 = load i32, i32* %arrayidx26, align 4, !dbg !85
  %data.reload72 = load volatile i32**, i32*** %data.reg2mem
  %157 = load i32*, i32** %data.reload72, align 8, !dbg !88
  %i8.reload90 = load volatile i32*, i32** %i8.reg2mem
  %158 = load i32, i32* %i8.reload90, align 4, !dbg !89
  %idxprom27 = sext i32 %158 to i64, !dbg !88
  %arrayidx28 = getelementptr inbounds i32, i32* %157, i64 %idxprom27, !dbg !88
  store i32 %156, i32* %arrayidx28, align 4, !dbg !90
  %tmp.reload = load volatile i32*, i32** %tmp.reg2mem
  %159 = load i32, i32* %tmp.reload, align 4, !dbg !91
  %data.reload71 = load volatile i32**, i32*** %data.reg2mem
  %160 = load i32*, i32** %data.reload71, align 8, !dbg !92
  %i8.reload89 = load volatile i32*, i32** %i8.reg2mem
  %161 = load i32, i32* %i8.reload89, align 4, !dbg !93
  %162 = sub i32 0, %161
  %163 = sub i32 0, 1
  %164 = add i32 %162, %163
  %165 = sub i32 0, %164
  %add29 = add nsw i32 %161, 1, !dbg !94
  %idxprom30 = sext i32 %165 to i64, !dbg !92
  %arrayidx31 = getelementptr inbounds i32, i32* %160, i64 %idxprom30, !dbg !92
  store i32 %159, i32* %arrayidx31, align 4, !dbg !95
  %swapped.reload86 = load volatile i32*, i32** %swapped.reg2mem
  store i32 1, i32* %swapped.reload86, align 4, !dbg !96
  store i32 1992068799, i32* %switchVar
  br label %loopEnd

if.end32:                                         ; preds = %loopEntry
  store i32 2007833178, i32* %switchVar
  br label %loopEnd

for.inc33:                                        ; preds = %loopEntry
  %i8.reload88 = load volatile i32*, i32** %i8.reg2mem
  %166 = load i32, i32* %i8.reload88, align 4, !dbg !97
  %167 = sub i32 0, %166
  %168 = sub i32 0, 1
  %169 = add i32 %167, %168
  %170 = sub i32 0, %169
  %inc34 = add nsw i32 %166, 1, !dbg !97
  %i8.reload = load volatile i32*, i32** %i8.reg2mem
  store i32 %170, i32* %i8.reload, align 4, !dbg !97
  store i32 1661229815, i32* %switchVar
  br label %loopEnd

for.end35:                                        ; preds = %loopEntry
  %n.reload65 = load volatile i32*, i32** %n.reg2mem
  %171 = load i32, i32* %n.reload65, align 4, !dbg !98
  %172 = add i32 %171, -280990034
  %173 = add i32 %172, -1
  %174 = sub i32 %173, -280990034
  %dec = add nsw i32 %171, -1, !dbg !98
  %n.reload64 = load volatile i32*, i32** %n.reg2mem
  store i32 %174, i32* %n.reload64, align 4, !dbg !98
  store i32 -649659624, i32* %switchVar
  br label %loopEnd

do.cond:                                          ; preds = %loopEntry
  %swapped.reload = load volatile i32*, i32** %swapped.reg2mem
  %175 = load i32, i32* %swapped.reload, align 4, !dbg !99
  %tobool36 = icmp ne i32 %175, 0, !dbg !99
  %176 = select i1 %tobool36, i32 307964012, i32 -1050882020
  store i32 %176, i32* %switchVar
  store i1 false, i1* %.reg2mem98
  br label %loopEnd

land.rhs:                                         ; preds = %loopEntry
  %n.reload63 = load volatile i32*, i32** %n.reg2mem
  %177 = load i32, i32* %n.reload63, align 4, !dbg !100
  %cmp37 = icmp sgt i32 %177, 1, !dbg !101
  store i32 -1050882020, i32* %switchVar
  store i1 %cmp37, i1* %.reg2mem98
  br label %loopEnd

land.end:                                         ; preds = %loopEntry
  %.reload99 = load i1, i1* %.reg2mem98
  store i1 %.reload99, i1* %.reload99.reg2mem
  %178 = load i32, i32* @x
  %179 = load i32, i32* @y
  %180 = sub i32 %178, -1171122823
  %181 = sub i32 %180, 1
  %182 = add i32 %181, -1171122823
  %183 = sub i32 %178, 1
  %184 = mul i32 %178, %182
  %185 = urem i32 %184, 2
  %186 = icmp eq i32 %185, 0
  %187 = icmp slt i32 %179, 10
  %188 = and i1 %186, %187
  %189 = xor i1 %186, %187
  %190 = or i1 %188, %189
  %191 = or i1 %186, %187
  %192 = select i1 %190, i32 847937898, i32 -1274527534
  store i32 %192, i32* %switchVar
  br label %loopEnd

originalBB49:                                     ; preds = %loopEntry
  %193 = load i32, i32* @x
  %194 = load i32, i32* @y
  %195 = sub i32 %193, 1961154960
  %196 = sub i32 %195, 1
  %197 = add i32 %196, 1961154960
  %198 = sub i32 %193, 1
  %199 = mul i32 %193, %197
  %200 = urem i32 %199, 2
  %201 = icmp eq i32 %200, 0
  %202 = icmp slt i32 %194, 10
  %203 = and i1 %201, %202
  %204 = xor i1 %201, %202
  %205 = or i1 %203, %204
  %206 = or i1 %201, %202
  %207 = select i1 %205, i32 1667577974, i32 -1274527534
  store i32 %207, i32* %switchVar
  br label %loopEnd

originalBBpart251:                                ; preds = %loopEntry
  %.reload99.reload = load volatile i1, i1* %.reload99.reg2mem
  %208 = select i1 %.reload99.reload, i32 1478468781, i32 -61626238
  store i32 %208, i32* %switchVar
  br label %loopEnd

do.end:                                           ; preds = %loopEntry
  %data.reload70 = load volatile i32**, i32*** %data.reg2mem
  %209 = load i32*, i32** %data.reload70, align 8, !dbg !102
  %arrayidx39 = getelementptr inbounds i32, i32* %209, i64 0, !dbg !102
  %210 = load i32, i32* %arrayidx39, align 4, !dbg !102
  store i32 %210, i32* @result, align 4, !dbg !103
  %data.reload = load volatile i32**, i32*** %data.reg2mem
  %211 = load i32*, i32** %data.reload, align 8, !dbg !104
  %212 = bitcast i32* %211 to i8*, !dbg !104
  call void @free(i8* %212), !dbg !105
  %call40 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !106
  %retval.reload56 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload56, align 4, !dbg !107
  store i32 23312506, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %213 = load i32, i32* %retval.reload, align 4, !dbg !108
  ret i32 %213, !dbg !108

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %dataalteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  %swappedalteredBB = alloca i32, align 4
  %i8alteredBB = alloca i32, align 4
  %tmpalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !109, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !115, metadata !DIExpression()), !dbg !24
  %214 = load i32, i32* %argc.addralteredBB, align 4, !dbg !25
  %cmpalteredBB = icmp sle i32 %214, 1, !dbg !27
  store i32 -1953786511, i32* %switchVar
  br label %loopEnd

originalBB41alteredBB:                            ; preds = %loopEntry
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %215 = load i32, i32* %i.reload, align 4, !dbg !47
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %216 = load i32, i32* %n.reload, align 4, !dbg !49
  %cmp3alteredBB = icmp slt i32 %215, %216, !dbg !50
  store i32 -1618195934, i32* %switchVar
  br label %loopEnd

originalBB45alteredBB:                            ; preds = %loopEntry
  store i32 636971098, i32* %switchVar
  br label %loopEnd

originalBB49alteredBB:                            ; preds = %loopEntry
  store i32 847937898, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB49alteredBB, %originalBB45alteredBB, %originalBB41alteredBB, %originalBBalteredBB, %do.end, %originalBBpart251, %originalBB49, %land.end, %land.rhs, %do.cond, %for.end35, %for.inc33, %if.end32, %if.then21, %for.body13, %for.cond9, %do.body, %originalBBpart247, %originalBB45, %for.end, %for.inc, %for.body, %originalBBpart243, %originalBB41, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bubble_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 21, type: !7)
!22 = !DILocation(line: 21, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 21, type: !18)
!24 = !DILocation(line: 21, column: 26, scope: !15)
!25 = !DILocation(line: 23, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 23, column: 9)
!27 = !DILocation(line: 23, column: 14, scope: !26)
!28 = !DILocation(line: 24, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !10, line: 23, column: 20)
!30 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 27, type: !7)
!31 = !DILocation(line: 27, column: 9, scope: !15)
!32 = !DILocation(line: 27, column: 13, scope: !15)
!33 = !DILocation(line: 27, column: 18, scope: !15)
!34 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 30, type: !6)
!35 = !DILocation(line: 30, column: 10, scope: !15)
!36 = !DILocation(line: 30, column: 46, scope: !15)
!37 = !DILocation(line: 30, column: 31, scope: !15)
!38 = !DILocation(line: 30, column: 48, scope: !15)
!39 = !DILocation(line: 30, column: 24, scope: !15)
!40 = !DILocation(line: 30, column: 17, scope: !15)
!41 = !DILocation(line: 31, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !15, file: !10, line: 31, column: 9)
!43 = !DILocation(line: 31, column: 16, scope: !42)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 34, type: !7)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 5)
!46 = !DILocation(line: 34, column: 14, scope: !45)
!47 = !DILocation(line: 34, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !10, line: 34, column: 5)
!49 = !DILocation(line: 34, column: 25, scope: !48)
!50 = !DILocation(line: 34, column: 23, scope: !48)
!51 = !DILocation(line: 35, column: 24, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !10, line: 34, column: 33)
!53 = !DILocation(line: 35, column: 29, scope: !52)
!54 = !DILocation(line: 35, column: 31, scope: !52)
!55 = !DILocation(line: 35, column: 19, scope: !52)
!56 = !DILocation(line: 35, column: 9, scope: !52)
!57 = !DILocation(line: 35, column: 14, scope: !52)
!58 = !DILocation(line: 35, column: 17, scope: !52)
!59 = !DILocation(line: 34, column: 28, scope: !48)
!60 = !DILocalVariable(name: "swapped", scope: !15, file: !10, line: 39, type: !7)
!61 = !DILocation(line: 39, column: 9, scope: !15)
!62 = !DILocation(line: 41, column: 17, scope: !63)
!63 = distinct !DILexicalBlock(scope: !15, file: !10, line: 40, column: 8)
!64 = !DILocalVariable(name: "i", scope: !65, file: !10, line: 42, type: !7)
!65 = distinct !DILexicalBlock(scope: !63, file: !10, line: 42, column: 9)
!66 = !DILocation(line: 42, column: 18, scope: !65)
!67 = !DILocation(line: 42, column: 25, scope: !68)
!68 = distinct !DILexicalBlock(scope: !65, file: !10, line: 42, column: 9)
!69 = !DILocation(line: 42, column: 29, scope: !68)
!70 = !DILocation(line: 42, column: 31, scope: !68)
!71 = !DILocation(line: 42, column: 27, scope: !68)
!72 = !DILocation(line: 43, column: 17, scope: !73)
!73 = distinct !DILexicalBlock(scope: !74, file: !10, line: 43, column: 17)
!74 = distinct !DILexicalBlock(scope: !68, file: !10, line: 42, column: 41)
!75 = !DILocation(line: 43, column: 22, scope: !73)
!76 = !DILocation(line: 43, column: 27, scope: !73)
!77 = !DILocation(line: 43, column: 32, scope: !73)
!78 = !DILocation(line: 43, column: 34, scope: !73)
!79 = !DILocation(line: 43, column: 25, scope: !73)
!80 = !DILocalVariable(name: "tmp", scope: !81, file: !10, line: 44, type: !7)
!81 = distinct !DILexicalBlock(scope: !73, file: !10, line: 43, column: 40)
!82 = !DILocation(line: 44, column: 21, scope: !81)
!83 = !DILocation(line: 44, column: 31, scope: !81)
!84 = !DILocation(line: 44, column: 36, scope: !81)
!85 = !DILocation(line: 45, column: 31, scope: !81)
!86 = !DILocation(line: 45, column: 36, scope: !81)
!87 = !DILocation(line: 45, column: 38, scope: !81)
!88 = !DILocation(line: 45, column: 17, scope: !81)
!89 = !DILocation(line: 45, column: 22, scope: !81)
!90 = !DILocation(line: 45, column: 29, scope: !81)
!91 = !DILocation(line: 46, column: 31, scope: !81)
!92 = !DILocation(line: 46, column: 17, scope: !81)
!93 = !DILocation(line: 46, column: 22, scope: !81)
!94 = !DILocation(line: 46, column: 24, scope: !81)
!95 = !DILocation(line: 46, column: 29, scope: !81)
!96 = !DILocation(line: 47, column: 25, scope: !81)
!97 = !DILocation(line: 42, column: 36, scope: !68)
!98 = !DILocation(line: 52, column: 9, scope: !63)
!99 = !DILocation(line: 53, column: 14, scope: !15)
!100 = !DILocation(line: 53, column: 25, scope: !15)
!101 = !DILocation(line: 53, column: 27, scope: !15)
!102 = !DILocation(line: 56, column: 14, scope: !15)
!103 = !DILocation(line: 56, column: 12, scope: !15)
!104 = !DILocation(line: 58, column: 10, scope: !15)
!105 = !DILocation(line: 58, column: 5, scope: !15)
!106 = !DILocation(line: 60, column: 5, scope: !15)
!107 = !DILocation(line: 61, column: 5, scope: !15)
!108 = !DILocation(line: 62, column: 1, scope: !15)
!109 = !DILocalVariable(name: "argc", arg: 1, scope: !110, file: !10, line: 21, type: !7)
!110 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !111, retainedNodes: !4)
!111 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !112, splitDebugInlining: false, nameTableKind: None)
!112 = !{!113}
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(name: "result", scope: !111, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!115 = !DILocalVariable(name: "argv", arg: 2, scope: !110, file: !10, line: 21, type: !18)

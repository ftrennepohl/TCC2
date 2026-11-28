; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lds.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lds.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %.reg2mem180 = alloca i32
  %cmp56.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %i49.reg2mem = alloca i32*
  %max_len.reg2mem = alloca i32*
  %j.reg2mem = alloca i32*
  %i14.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %lds.reg2mem = alloca i32**
  %arr.reg2mem = alloca i32**
  %n.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem108 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, 1531823202
  %3 = sub i32 %2, 1
  %4 = add i32 %3, 1531823202
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem108
  %switchVar = alloca i32
  store i32 -1020373954, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar107 = load i32, i32* %switchVar
  switch i32 %switchVar107, label %switchDefault [
    i32 -1020373954, label %first
    i32 1023739920, label %originalBB
    i32 -1441409938, label %originalBBpart2
    i32 -1235354277, label %if.then
    i32 1112488926, label %if.end
    i32 1146554830, label %lor.lhs.false
    i32 -1435740114, label %if.then5
    i32 1972821836, label %if.end6
    i32 2042623123, label %originalBB66
    i32 -310617422, label %originalBBpart268
    i32 24734473, label %for.cond
    i32 155763154, label %for.body
    i32 -1056579937, label %for.inc
    i32 -418029252, label %for.end
    i32 -1323641207, label %for.cond15
    i32 -967645651, label %for.body18
    i32 2023756961, label %for.cond19
    i32 1540155941, label %for.body22
    i32 -30069097, label %land.lhs.true
    i32 893319122, label %if.then36
    i32 1259087268, label %originalBB70
    i32 -666951023, label %originalBBpart272
    i32 -1296247790, label %if.end42
    i32 690260693, label %for.inc43
    i32 1764036863, label %for.end45
    i32 -1035278405, label %originalBB74
    i32 248609802, label %originalBBpart276
    i32 1534522919, label %for.inc46
    i32 991634290, label %originalBB78
    i32 -1584456387, label %originalBBpart280
    i32 -779496227, label %for.end48
    i32 -1060617279, label %for.cond50
    i32 577428234, label %for.body53
    i32 -1377104215, label %originalBB82
    i32 -1042570090, label %originalBBpart284
    i32 -78140714, label %if.then58
    i32 897886448, label %if.end61
    i32 -819885957, label %for.inc62
    i32 1114766568, label %originalBB86
    i32 -310945925, label %originalBBpart297
    i32 -1768556580, label %for.end64
    i32 -843369523, label %originalBB99
    i32 1683900158, label %originalBBpart2101
    i32 725724709, label %return
    i32 453281115, label %originalBB103
    i32 1602845097, label %originalBBpart2105
    i32 182383519, label %originalBBalteredBB
    i32 -336863188, label %originalBB66alteredBB
    i32 -530734967, label %originalBB70alteredBB
    i32 -2025454086, label %originalBB74alteredBB
    i32 107523780, label %originalBB78alteredBB
    i32 1178638322, label %originalBB82alteredBB
    i32 -925559550, label %originalBB86alteredBB
    i32 437040070, label %originalBB99alteredBB
    i32 -975539774, label %originalBB103alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload109 = load volatile i1, i1* %.reg2mem108
  %10 = xor i1 %.reload, true
  %11 = xor i1 %.reload109, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %.reload, %12
  %15 = and i1 %11, true
  %16 = and i1 %.reload109, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %.reload, %.reload109
  %26 = select i1 %24, i32 1023739920, i32 182383519
  store i32 %26, i32* %switchVar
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
  %arr = alloca i32*, align 8
  store i32** %arr, i32*** %arr.reg2mem
  %lds = alloca i32*, align 8
  store i32** %lds, i32*** %lds.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %i14 = alloca i32, align 4
  store i32* %i14, i32** %i14.reg2mem
  %j = alloca i32, align 4
  store i32* %j, i32** %j.reg2mem
  %max_len = alloca i32, align 4
  store i32* %max_len, i32** %max_len.reg2mem
  %i49 = alloca i32, align 4
  store i32* %i49, i32** %i49.reg2mem
  %retval.reload115 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload115, align 4
  %argc.addr.reload117 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload117, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argv.addr.reload118 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload118, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %argc.addr.reload116 = load volatile i32*, i32** %argc.addr.reg2mem
  %27 = load i32, i32* %argc.addr.reload116, align 4, !dbg !24
  %cmp = icmp sle i32 %27, 1, !dbg !26
  store i1 %cmp, i1* %cmp.reg2mem
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 %28, -240816907
  %31 = sub i32 %30, 1
  %32 = add i32 %31, -240816907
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
  %54 = select i1 %52, i32 -1441409938, i32 182383519
  store i32 %54, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %55 = select i1 %cmp.reload, i32 -1235354277, i32 1112488926
  store i32 %55, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload114 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload114, align 4, !dbg !27
  store i32 725724709, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !29, metadata !DIExpression()), !dbg !30
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %56 = load i32, i32* %argc.addr.reload, align 4, !dbg !31
  %57 = sub i32 0, 1
  %58 = add i32 %56, %57
  %sub = sub nsw i32 %56, 1, !dbg !32
  %n.reload123 = load volatile i32*, i32** %n.reg2mem
  store i32 %58, i32* %n.reload123, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !33, metadata !DIExpression()), !dbg !34
  %n.reload122 = load volatile i32*, i32** %n.reg2mem
  %59 = load i32, i32* %n.reload122, align 4, !dbg !35
  %conv = sext i32 %59 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %60 = bitcast i8* %call to i32*, !dbg !38
  %arr.reload129 = load volatile i32**, i32*** %arr.reg2mem
  store i32* %60, i32** %arr.reload129, align 8, !dbg !34
  call void @llvm.dbg.declare(metadata i32** %lds, metadata !39, metadata !DIExpression()), !dbg !40
  %n.reload121 = load volatile i32*, i32** %n.reg2mem
  %61 = load i32, i32* %n.reload121, align 4, !dbg !41
  %conv1 = sext i32 %61 to i64, !dbg !41
  %mul2 = mul i64 %conv1, 4, !dbg !42
  %call3 = call i8* @malloc(i64 %mul2), !dbg !43
  %62 = bitcast i8* %call3 to i32*, !dbg !44
  %lds.reload142 = load volatile i32**, i32*** %lds.reg2mem
  store i32* %62, i32** %lds.reload142, align 8, !dbg !40
  %arr.reload128 = load volatile i32**, i32*** %arr.reg2mem
  %63 = load i32*, i32** %arr.reload128, align 8, !dbg !45
  %tobool = icmp ne i32* %63, null, !dbg !45
  %64 = select i1 %tobool, i32 1146554830, i32 -1435740114
  store i32 %64, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %lds.reload141 = load volatile i32**, i32*** %lds.reg2mem
  %65 = load i32*, i32** %lds.reload141, align 8, !dbg !47
  %tobool4 = icmp ne i32* %65, null, !dbg !47
  %66 = select i1 %tobool4, i32 1972821836, i32 -1435740114
  store i32 %66, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %retval.reload113 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload113, align 4, !dbg !48
  store i32 725724709, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !50, metadata !DIExpression()), !dbg !52
  %67 = load i32, i32* @x
  %68 = load i32, i32* @y
  %69 = sub i32 0, 1
  %70 = add i32 %67, %69
  %71 = sub i32 %67, 1
  %72 = mul i32 %67, %70
  %73 = urem i32 %72, 2
  %74 = icmp eq i32 %73, 0
  %75 = icmp slt i32 %68, 10
  %76 = and i1 %74, %75
  %77 = xor i1 %74, %75
  %78 = or i1 %76, %77
  %79 = or i1 %74, %75
  %80 = select i1 %78, i32 2042623123, i32 -336863188
  store i32 %80, i32* %switchVar
  br label %loopEnd

originalBB66:                                     ; preds = %loopEntry
  %i.reload149 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload149, align 4, !dbg !52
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
  %106 = select i1 %104, i32 -310617422, i32 -336863188
  store i32 %106, i32* %switchVar
  br label %loopEnd

originalBBpart268:                                ; preds = %loopEntry
  store i32 24734473, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload148 = load volatile i32*, i32** %i.reg2mem
  %107 = load i32, i32* %i.reload148, align 4, !dbg !53
  %n.reload120 = load volatile i32*, i32** %n.reg2mem
  %108 = load i32, i32* %n.reload120, align 4, !dbg !55
  %cmp7 = icmp slt i32 %107, %108, !dbg !56
  %109 = select i1 %cmp7, i32 155763154, i32 -418029252
  store i32 %109, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %110 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !57
  %i.reload147 = load volatile i32*, i32** %i.reg2mem
  %111 = load i32, i32* %i.reload147, align 4, !dbg !59
  %112 = sub i32 0, %111
  %113 = sub i32 0, 1
  %114 = add i32 %112, %113
  %115 = sub i32 0, %114
  %add = add nsw i32 %111, 1, !dbg !60
  %idxprom = sext i32 %115 to i64, !dbg !57
  %arrayidx = getelementptr inbounds i8*, i8** %110, i64 %idxprom, !dbg !57
  %116 = load i8*, i8** %arrayidx, align 8, !dbg !57
  %call9 = call i32 @atoi(i8* %116), !dbg !61
  %arr.reload127 = load volatile i32**, i32*** %arr.reg2mem
  %117 = load i32*, i32** %arr.reload127, align 8, !dbg !62
  %i.reload146 = load volatile i32*, i32** %i.reg2mem
  %118 = load i32, i32* %i.reload146, align 4, !dbg !63
  %idxprom10 = sext i32 %118 to i64, !dbg !62
  %arrayidx11 = getelementptr inbounds i32, i32* %117, i64 %idxprom10, !dbg !62
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !64
  %lds.reload140 = load volatile i32**, i32*** %lds.reg2mem
  %119 = load i32*, i32** %lds.reload140, align 8, !dbg !65
  %i.reload145 = load volatile i32*, i32** %i.reg2mem
  %120 = load i32, i32* %i.reload145, align 4, !dbg !66
  %idxprom12 = sext i32 %120 to i64, !dbg !65
  %arrayidx13 = getelementptr inbounds i32, i32* %119, i64 %idxprom12, !dbg !65
  store i32 1, i32* %arrayidx13, align 4, !dbg !67
  store i32 -1056579937, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload144 = load volatile i32*, i32** %i.reg2mem
  %121 = load i32, i32* %i.reload144, align 4, !dbg !68
  %122 = sub i32 %121, 119057251
  %123 = add i32 %122, 1
  %124 = add i32 %123, 119057251
  %inc = add nsw i32 %121, 1, !dbg !68
  %i.reload143 = load volatile i32*, i32** %i.reg2mem
  store i32 %124, i32* %i.reload143, align 4, !dbg !68
  store i32 24734473, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i14, metadata !69, metadata !DIExpression()), !dbg !71
  %i14.reload159 = load volatile i32*, i32** %i14.reg2mem
  store i32 1, i32* %i14.reload159, align 4, !dbg !71
  store i32 -1323641207, i32* %switchVar
  br label %loopEnd

for.cond15:                                       ; preds = %loopEntry
  %i14.reload158 = load volatile i32*, i32** %i14.reg2mem
  %125 = load i32, i32* %i14.reload158, align 4, !dbg !72
  %n.reload119 = load volatile i32*, i32** %n.reg2mem
  %126 = load i32, i32* %n.reload119, align 4, !dbg !74
  %cmp16 = icmp slt i32 %125, %126, !dbg !75
  %127 = select i1 %cmp16, i32 -967645651, i32 -779496227
  store i32 %127, i32* %switchVar
  br label %loopEnd

for.body18:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !76, metadata !DIExpression()), !dbg !79
  %j.reload166 = load volatile i32*, i32** %j.reg2mem
  store i32 0, i32* %j.reload166, align 4, !dbg !79
  store i32 2023756961, i32* %switchVar
  br label %loopEnd

for.cond19:                                       ; preds = %loopEntry
  %j.reload165 = load volatile i32*, i32** %j.reg2mem
  %128 = load i32, i32* %j.reload165, align 4, !dbg !80
  %i14.reload157 = load volatile i32*, i32** %i14.reg2mem
  %129 = load i32, i32* %i14.reload157, align 4, !dbg !82
  %cmp20 = icmp slt i32 %128, %129, !dbg !83
  %130 = select i1 %cmp20, i32 1540155941, i32 1764036863
  store i32 %130, i32* %switchVar
  br label %loopEnd

for.body22:                                       ; preds = %loopEntry
  %arr.reload126 = load volatile i32**, i32*** %arr.reg2mem
  %131 = load i32*, i32** %arr.reload126, align 8, !dbg !84
  %i14.reload156 = load volatile i32*, i32** %i14.reg2mem
  %132 = load i32, i32* %i14.reload156, align 4, !dbg !87
  %idxprom23 = sext i32 %132 to i64, !dbg !84
  %arrayidx24 = getelementptr inbounds i32, i32* %131, i64 %idxprom23, !dbg !84
  %133 = load i32, i32* %arrayidx24, align 4, !dbg !84
  %arr.reload125 = load volatile i32**, i32*** %arr.reg2mem
  %134 = load i32*, i32** %arr.reload125, align 8, !dbg !88
  %j.reload164 = load volatile i32*, i32** %j.reg2mem
  %135 = load i32, i32* %j.reload164, align 4, !dbg !89
  %idxprom25 = sext i32 %135 to i64, !dbg !88
  %arrayidx26 = getelementptr inbounds i32, i32* %134, i64 %idxprom25, !dbg !88
  %136 = load i32, i32* %arrayidx26, align 4, !dbg !88
  %cmp27 = icmp slt i32 %133, %136, !dbg !90
  %137 = select i1 %cmp27, i32 -30069097, i32 -1296247790
  store i32 %137, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %lds.reload139 = load volatile i32**, i32*** %lds.reg2mem
  %138 = load i32*, i32** %lds.reload139, align 8, !dbg !91
  %i14.reload155 = load volatile i32*, i32** %i14.reg2mem
  %139 = load i32, i32* %i14.reload155, align 4, !dbg !92
  %idxprom29 = sext i32 %139 to i64, !dbg !91
  %arrayidx30 = getelementptr inbounds i32, i32* %138, i64 %idxprom29, !dbg !91
  %140 = load i32, i32* %arrayidx30, align 4, !dbg !91
  %lds.reload138 = load volatile i32**, i32*** %lds.reg2mem
  %141 = load i32*, i32** %lds.reload138, align 8, !dbg !93
  %j.reload163 = load volatile i32*, i32** %j.reg2mem
  %142 = load i32, i32* %j.reload163, align 4, !dbg !94
  %idxprom31 = sext i32 %142 to i64, !dbg !93
  %arrayidx32 = getelementptr inbounds i32, i32* %141, i64 %idxprom31, !dbg !93
  %143 = load i32, i32* %arrayidx32, align 4, !dbg !93
  %144 = sub i32 0, 1
  %145 = sub i32 %143, %144
  %add33 = add nsw i32 %143, 1, !dbg !95
  %cmp34 = icmp slt i32 %140, %145, !dbg !96
  %146 = select i1 %cmp34, i32 893319122, i32 -1296247790
  store i32 %146, i32* %switchVar
  br label %loopEnd

if.then36:                                        ; preds = %loopEntry
  %147 = load i32, i32* @x
  %148 = load i32, i32* @y
  %149 = add i32 %147, -1867038596
  %150 = sub i32 %149, 1
  %151 = sub i32 %150, -1867038596
  %152 = sub i32 %147, 1
  %153 = mul i32 %147, %151
  %154 = urem i32 %153, 2
  %155 = icmp eq i32 %154, 0
  %156 = icmp slt i32 %148, 10
  %157 = and i1 %155, %156
  %158 = xor i1 %155, %156
  %159 = or i1 %157, %158
  %160 = or i1 %155, %156
  %161 = select i1 %159, i32 1259087268, i32 -530734967
  store i32 %161, i32* %switchVar
  br label %loopEnd

originalBB70:                                     ; preds = %loopEntry
  %lds.reload137 = load volatile i32**, i32*** %lds.reg2mem
  %162 = load i32*, i32** %lds.reload137, align 8, !dbg !97
  %j.reload162 = load volatile i32*, i32** %j.reg2mem
  %163 = load i32, i32* %j.reload162, align 4, !dbg !99
  %idxprom37 = sext i32 %163 to i64, !dbg !97
  %arrayidx38 = getelementptr inbounds i32, i32* %162, i64 %idxprom37, !dbg !97
  %164 = load i32, i32* %arrayidx38, align 4, !dbg !97
  %165 = sub i32 0, 1
  %166 = sub i32 %164, %165
  %add39 = add nsw i32 %164, 1, !dbg !100
  %lds.reload136 = load volatile i32**, i32*** %lds.reg2mem
  %167 = load i32*, i32** %lds.reload136, align 8, !dbg !101
  %i14.reload154 = load volatile i32*, i32** %i14.reg2mem
  %168 = load i32, i32* %i14.reload154, align 4, !dbg !102
  %idxprom40 = sext i32 %168 to i64, !dbg !101
  %arrayidx41 = getelementptr inbounds i32, i32* %167, i64 %idxprom40, !dbg !101
  store i32 %166, i32* %arrayidx41, align 4, !dbg !103
  %169 = load i32, i32* @x
  %170 = load i32, i32* @y
  %171 = sub i32 0, 1
  %172 = add i32 %169, %171
  %173 = sub i32 %169, 1
  %174 = mul i32 %169, %172
  %175 = urem i32 %174, 2
  %176 = icmp eq i32 %175, 0
  %177 = icmp slt i32 %170, 10
  %178 = and i1 %176, %177
  %179 = xor i1 %176, %177
  %180 = or i1 %178, %179
  %181 = or i1 %176, %177
  %182 = select i1 %180, i32 -666951023, i32 -530734967
  store i32 %182, i32* %switchVar
  br label %loopEnd

originalBBpart272:                                ; preds = %loopEntry
  store i32 -1296247790, i32* %switchVar
  br label %loopEnd

if.end42:                                         ; preds = %loopEntry
  store i32 690260693, i32* %switchVar
  br label %loopEnd

for.inc43:                                        ; preds = %loopEntry
  %j.reload161 = load volatile i32*, i32** %j.reg2mem
  %183 = load i32, i32* %j.reload161, align 4, !dbg !104
  %184 = sub i32 0, 1
  %185 = sub i32 %183, %184
  %inc44 = add nsw i32 %183, 1, !dbg !104
  %j.reload160 = load volatile i32*, i32** %j.reg2mem
  store i32 %185, i32* %j.reload160, align 4, !dbg !104
  store i32 2023756961, i32* %switchVar
  br label %loopEnd

for.end45:                                        ; preds = %loopEntry
  %186 = load i32, i32* @x
  %187 = load i32, i32* @y
  %188 = sub i32 0, 1
  %189 = add i32 %186, %188
  %190 = sub i32 %186, 1
  %191 = mul i32 %186, %189
  %192 = urem i32 %191, 2
  %193 = icmp eq i32 %192, 0
  %194 = icmp slt i32 %187, 10
  %195 = and i1 %193, %194
  %196 = xor i1 %193, %194
  %197 = or i1 %195, %196
  %198 = or i1 %193, %194
  %199 = select i1 %197, i32 -1035278405, i32 -2025454086
  store i32 %199, i32* %switchVar
  br label %loopEnd

originalBB74:                                     ; preds = %loopEntry
  %200 = load i32, i32* @x
  %201 = load i32, i32* @y
  %202 = sub i32 %200, -1533157673
  %203 = sub i32 %202, 1
  %204 = add i32 %203, -1533157673
  %205 = sub i32 %200, 1
  %206 = mul i32 %200, %204
  %207 = urem i32 %206, 2
  %208 = icmp eq i32 %207, 0
  %209 = icmp slt i32 %201, 10
  %210 = xor i1 %208, true
  %211 = xor i1 %209, true
  %212 = xor i1 true, true
  %213 = and i1 %210, true
  %214 = and i1 %208, %212
  %215 = and i1 %211, true
  %216 = and i1 %209, %212
  %217 = or i1 %213, %214
  %218 = or i1 %215, %216
  %219 = xor i1 %217, %218
  %220 = or i1 %210, %211
  %221 = xor i1 %220, true
  %222 = or i1 true, %212
  %223 = and i1 %221, %222
  %224 = or i1 %219, %223
  %225 = or i1 %208, %209
  %226 = select i1 %224, i32 248609802, i32 -2025454086
  store i32 %226, i32* %switchVar
  br label %loopEnd

originalBBpart276:                                ; preds = %loopEntry
  store i32 1534522919, i32* %switchVar
  br label %loopEnd

for.inc46:                                        ; preds = %loopEntry
  %227 = load i32, i32* @x
  %228 = load i32, i32* @y
  %229 = sub i32 0, 1
  %230 = add i32 %227, %229
  %231 = sub i32 %227, 1
  %232 = mul i32 %227, %230
  %233 = urem i32 %232, 2
  %234 = icmp eq i32 %233, 0
  %235 = icmp slt i32 %228, 10
  %236 = xor i1 %234, true
  %237 = xor i1 %235, true
  %238 = xor i1 false, true
  %239 = and i1 %236, false
  %240 = and i1 %234, %238
  %241 = and i1 %237, false
  %242 = and i1 %235, %238
  %243 = or i1 %239, %240
  %244 = or i1 %241, %242
  %245 = xor i1 %243, %244
  %246 = or i1 %236, %237
  %247 = xor i1 %246, true
  %248 = or i1 false, %238
  %249 = and i1 %247, %248
  %250 = or i1 %245, %249
  %251 = or i1 %234, %235
  %252 = select i1 %250, i32 991634290, i32 107523780
  store i32 %252, i32* %switchVar
  br label %loopEnd

originalBB78:                                     ; preds = %loopEntry
  %i14.reload153 = load volatile i32*, i32** %i14.reg2mem
  %253 = load i32, i32* %i14.reload153, align 4, !dbg !105
  %254 = sub i32 0, %253
  %255 = sub i32 0, 1
  %256 = add i32 %254, %255
  %257 = sub i32 0, %256
  %inc47 = add nsw i32 %253, 1, !dbg !105
  %i14.reload152 = load volatile i32*, i32** %i14.reg2mem
  store i32 %257, i32* %i14.reload152, align 4, !dbg !105
  %258 = load i32, i32* @x
  %259 = load i32, i32* @y
  %260 = sub i32 %258, -1585344821
  %261 = sub i32 %260, 1
  %262 = add i32 %261, -1585344821
  %263 = sub i32 %258, 1
  %264 = mul i32 %258, %262
  %265 = urem i32 %264, 2
  %266 = icmp eq i32 %265, 0
  %267 = icmp slt i32 %259, 10
  %268 = and i1 %266, %267
  %269 = xor i1 %266, %267
  %270 = or i1 %268, %269
  %271 = or i1 %266, %267
  %272 = select i1 %270, i32 -1584456387, i32 107523780
  store i32 %272, i32* %switchVar
  br label %loopEnd

originalBBpart280:                                ; preds = %loopEntry
  store i32 -1323641207, i32* %switchVar
  br label %loopEnd

for.end48:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %max_len, metadata !106, metadata !DIExpression()), !dbg !107
  %max_len.reload171 = load volatile i32*, i32** %max_len.reg2mem
  store i32 0, i32* %max_len.reload171, align 4, !dbg !107
  call void @llvm.dbg.declare(metadata i32* %i49, metadata !108, metadata !DIExpression()), !dbg !110
  %i49.reload179 = load volatile i32*, i32** %i49.reg2mem
  store i32 0, i32* %i49.reload179, align 4, !dbg !110
  store i32 -1060617279, i32* %switchVar
  br label %loopEnd

for.cond50:                                       ; preds = %loopEntry
  %i49.reload178 = load volatile i32*, i32** %i49.reg2mem
  %273 = load i32, i32* %i49.reload178, align 4, !dbg !111
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %274 = load i32, i32* %n.reload, align 4, !dbg !113
  %cmp51 = icmp slt i32 %273, %274, !dbg !114
  %275 = select i1 %cmp51, i32 577428234, i32 -1768556580
  store i32 %275, i32* %switchVar
  br label %loopEnd

for.body53:                                       ; preds = %loopEntry
  %276 = load i32, i32* @x
  %277 = load i32, i32* @y
  %278 = add i32 %276, -249834882
  %279 = sub i32 %278, 1
  %280 = sub i32 %279, -249834882
  %281 = sub i32 %276, 1
  %282 = mul i32 %276, %280
  %283 = urem i32 %282, 2
  %284 = icmp eq i32 %283, 0
  %285 = icmp slt i32 %277, 10
  %286 = xor i1 %284, true
  %287 = xor i1 %285, true
  %288 = xor i1 true, true
  %289 = and i1 %286, true
  %290 = and i1 %284, %288
  %291 = and i1 %287, true
  %292 = and i1 %285, %288
  %293 = or i1 %289, %290
  %294 = or i1 %291, %292
  %295 = xor i1 %293, %294
  %296 = or i1 %286, %287
  %297 = xor i1 %296, true
  %298 = or i1 true, %288
  %299 = and i1 %297, %298
  %300 = or i1 %295, %299
  %301 = or i1 %284, %285
  %302 = select i1 %300, i32 -1377104215, i32 1178638322
  store i32 %302, i32* %switchVar
  br label %loopEnd

originalBB82:                                     ; preds = %loopEntry
  %lds.reload135 = load volatile i32**, i32*** %lds.reg2mem
  %303 = load i32*, i32** %lds.reload135, align 8, !dbg !115
  %i49.reload177 = load volatile i32*, i32** %i49.reg2mem
  %304 = load i32, i32* %i49.reload177, align 4, !dbg !118
  %idxprom54 = sext i32 %304 to i64, !dbg !115
  %arrayidx55 = getelementptr inbounds i32, i32* %303, i64 %idxprom54, !dbg !115
  %305 = load i32, i32* %arrayidx55, align 4, !dbg !115
  %max_len.reload170 = load volatile i32*, i32** %max_len.reg2mem
  %306 = load i32, i32* %max_len.reload170, align 4, !dbg !119
  %cmp56 = icmp sgt i32 %305, %306, !dbg !120
  store i1 %cmp56, i1* %cmp56.reg2mem
  %307 = load i32, i32* @x
  %308 = load i32, i32* @y
  %309 = sub i32 0, 1
  %310 = add i32 %307, %309
  %311 = sub i32 %307, 1
  %312 = mul i32 %307, %310
  %313 = urem i32 %312, 2
  %314 = icmp eq i32 %313, 0
  %315 = icmp slt i32 %308, 10
  %316 = xor i1 %314, true
  %317 = xor i1 %315, true
  %318 = xor i1 true, true
  %319 = and i1 %316, true
  %320 = and i1 %314, %318
  %321 = and i1 %317, true
  %322 = and i1 %315, %318
  %323 = or i1 %319, %320
  %324 = or i1 %321, %322
  %325 = xor i1 %323, %324
  %326 = or i1 %316, %317
  %327 = xor i1 %326, true
  %328 = or i1 true, %318
  %329 = and i1 %327, %328
  %330 = or i1 %325, %329
  %331 = or i1 %314, %315
  %332 = select i1 %330, i32 -1042570090, i32 1178638322
  store i32 %332, i32* %switchVar
  br label %loopEnd

originalBBpart284:                                ; preds = %loopEntry
  %cmp56.reload = load volatile i1, i1* %cmp56.reg2mem
  %333 = select i1 %cmp56.reload, i32 -78140714, i32 897886448
  store i32 %333, i32* %switchVar
  br label %loopEnd

if.then58:                                        ; preds = %loopEntry
  %lds.reload134 = load volatile i32**, i32*** %lds.reg2mem
  %334 = load i32*, i32** %lds.reload134, align 8, !dbg !121
  %i49.reload176 = load volatile i32*, i32** %i49.reg2mem
  %335 = load i32, i32* %i49.reload176, align 4, !dbg !123
  %idxprom59 = sext i32 %335 to i64, !dbg !121
  %arrayidx60 = getelementptr inbounds i32, i32* %334, i64 %idxprom59, !dbg !121
  %336 = load i32, i32* %arrayidx60, align 4, !dbg !121
  %max_len.reload169 = load volatile i32*, i32** %max_len.reg2mem
  store i32 %336, i32* %max_len.reload169, align 4, !dbg !124
  store i32 897886448, i32* %switchVar
  br label %loopEnd

if.end61:                                         ; preds = %loopEntry
  store i32 -819885957, i32* %switchVar
  br label %loopEnd

for.inc62:                                        ; preds = %loopEntry
  %337 = load i32, i32* @x
  %338 = load i32, i32* @y
  %339 = add i32 %337, 1029866428
  %340 = sub i32 %339, 1
  %341 = sub i32 %340, 1029866428
  %342 = sub i32 %337, 1
  %343 = mul i32 %337, %341
  %344 = urem i32 %343, 2
  %345 = icmp eq i32 %344, 0
  %346 = icmp slt i32 %338, 10
  %347 = and i1 %345, %346
  %348 = xor i1 %345, %346
  %349 = or i1 %347, %348
  %350 = or i1 %345, %346
  %351 = select i1 %349, i32 1114766568, i32 -925559550
  store i32 %351, i32* %switchVar
  br label %loopEnd

originalBB86:                                     ; preds = %loopEntry
  %i49.reload175 = load volatile i32*, i32** %i49.reg2mem
  %352 = load i32, i32* %i49.reload175, align 4, !dbg !125
  %353 = sub i32 0, %352
  %354 = sub i32 0, 1
  %355 = add i32 %353, %354
  %356 = sub i32 0, %355
  %inc63 = add nsw i32 %352, 1, !dbg !125
  %i49.reload174 = load volatile i32*, i32** %i49.reg2mem
  store i32 %356, i32* %i49.reload174, align 4, !dbg !125
  %357 = load i32, i32* @x
  %358 = load i32, i32* @y
  %359 = add i32 %357, -1095601559
  %360 = sub i32 %359, 1
  %361 = sub i32 %360, -1095601559
  %362 = sub i32 %357, 1
  %363 = mul i32 %357, %361
  %364 = urem i32 %363, 2
  %365 = icmp eq i32 %364, 0
  %366 = icmp slt i32 %358, 10
  %367 = xor i1 %365, true
  %368 = xor i1 %366, true
  %369 = xor i1 false, true
  %370 = and i1 %367, false
  %371 = and i1 %365, %369
  %372 = and i1 %368, false
  %373 = and i1 %366, %369
  %374 = or i1 %370, %371
  %375 = or i1 %372, %373
  %376 = xor i1 %374, %375
  %377 = or i1 %367, %368
  %378 = xor i1 %377, true
  %379 = or i1 false, %369
  %380 = and i1 %378, %379
  %381 = or i1 %376, %380
  %382 = or i1 %365, %366
  %383 = select i1 %381, i32 -310945925, i32 -925559550
  store i32 %383, i32* %switchVar
  br label %loopEnd

originalBBpart297:                                ; preds = %loopEntry
  store i32 -1060617279, i32* %switchVar
  br label %loopEnd

for.end64:                                        ; preds = %loopEntry
  %384 = load i32, i32* @x
  %385 = load i32, i32* @y
  %386 = sub i32 0, 1
  %387 = add i32 %384, %386
  %388 = sub i32 %384, 1
  %389 = mul i32 %384, %387
  %390 = urem i32 %389, 2
  %391 = icmp eq i32 %390, 0
  %392 = icmp slt i32 %385, 10
  %393 = xor i1 %391, true
  %394 = xor i1 %392, true
  %395 = xor i1 true, true
  %396 = and i1 %393, true
  %397 = and i1 %391, %395
  %398 = and i1 %394, true
  %399 = and i1 %392, %395
  %400 = or i1 %396, %397
  %401 = or i1 %398, %399
  %402 = xor i1 %400, %401
  %403 = or i1 %393, %394
  %404 = xor i1 %403, true
  %405 = or i1 true, %395
  %406 = and i1 %404, %405
  %407 = or i1 %402, %406
  %408 = or i1 %391, %392
  %409 = select i1 %407, i32 -843369523, i32 437040070
  store i32 %409, i32* %switchVar
  br label %loopEnd

originalBB99:                                     ; preds = %loopEntry
  %max_len.reload168 = load volatile i32*, i32** %max_len.reg2mem
  %410 = load i32, i32* %max_len.reload168, align 4, !dbg !126
  store i32 %410, i32* @result, align 4, !dbg !127
  %arr.reload124 = load volatile i32**, i32*** %arr.reg2mem
  %411 = load i32*, i32** %arr.reload124, align 8, !dbg !128
  %412 = bitcast i32* %411 to i8*, !dbg !128
  call void @free(i8* %412), !dbg !129
  %lds.reload133 = load volatile i32**, i32*** %lds.reg2mem
  %413 = load i32*, i32** %lds.reload133, align 8, !dbg !130
  %414 = bitcast i32* %413 to i8*, !dbg !130
  call void @free(i8* %414), !dbg !131
  %call65 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !132
  %retval.reload112 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload112, align 4, !dbg !133
  %415 = load i32, i32* @x
  %416 = load i32, i32* @y
  %417 = add i32 %415, 1026129654
  %418 = sub i32 %417, 1
  %419 = sub i32 %418, 1026129654
  %420 = sub i32 %415, 1
  %421 = mul i32 %415, %419
  %422 = urem i32 %421, 2
  %423 = icmp eq i32 %422, 0
  %424 = icmp slt i32 %416, 10
  %425 = xor i1 %423, true
  %426 = xor i1 %424, true
  %427 = xor i1 true, true
  %428 = and i1 %425, true
  %429 = and i1 %423, %427
  %430 = and i1 %426, true
  %431 = and i1 %424, %427
  %432 = or i1 %428, %429
  %433 = or i1 %430, %431
  %434 = xor i1 %432, %433
  %435 = or i1 %425, %426
  %436 = xor i1 %435, true
  %437 = or i1 true, %427
  %438 = and i1 %436, %437
  %439 = or i1 %434, %438
  %440 = or i1 %423, %424
  %441 = select i1 %439, i32 1683900158, i32 437040070
  store i32 %441, i32* %switchVar
  br label %loopEnd

originalBBpart2101:                               ; preds = %loopEntry
  store i32 725724709, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %442 = load i32, i32* @x
  %443 = load i32, i32* @y
  %444 = sub i32 0, 1
  %445 = add i32 %442, %444
  %446 = sub i32 %442, 1
  %447 = mul i32 %442, %445
  %448 = urem i32 %447, 2
  %449 = icmp eq i32 %448, 0
  %450 = icmp slt i32 %443, 10
  %451 = and i1 %449, %450
  %452 = xor i1 %449, %450
  %453 = or i1 %451, %452
  %454 = or i1 %449, %450
  %455 = select i1 %453, i32 453281115, i32 -975539774
  store i32 %455, i32* %switchVar
  br label %loopEnd

originalBB103:                                    ; preds = %loopEntry
  %retval.reload111 = load volatile i32*, i32** %retval.reg2mem
  %456 = load i32, i32* %retval.reload111, align 4, !dbg !134
  store i32 %456, i32* %.reg2mem180
  %457 = load i32, i32* @x
  %458 = load i32, i32* @y
  %459 = sub i32 %457, 1145419427
  %460 = sub i32 %459, 1
  %461 = add i32 %460, 1145419427
  %462 = sub i32 %457, 1
  %463 = mul i32 %457, %461
  %464 = urem i32 %463, 2
  %465 = icmp eq i32 %464, 0
  %466 = icmp slt i32 %458, 10
  %467 = and i1 %465, %466
  %468 = xor i1 %465, %466
  %469 = or i1 %467, %468
  %470 = or i1 %465, %466
  %471 = select i1 %469, i32 1602845097, i32 -975539774
  store i32 %471, i32* %switchVar
  br label %loopEnd

originalBBpart2105:                               ; preds = %loopEntry
  %.reload181 = load volatile i32, i32* %.reg2mem180
  ret i32 %.reload181, !dbg !134

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %arralteredBB = alloca i32*, align 8
  %ldsalteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  %i14alteredBB = alloca i32, align 4
  %jalteredBB = alloca i32, align 4
  %max_lenalteredBB = alloca i32, align 4
  %i49alteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !135, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !141, metadata !DIExpression()), !dbg !23
  %472 = load i32, i32* %argc.addralteredBB, align 4, !dbg !24
  %cmpalteredBB = icmp sle i32 %472, 1, !dbg !26
  store i32 1023739920, i32* %switchVar
  br label %loopEnd

originalBB66alteredBB:                            ; preds = %loopEntry
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload, align 4, !dbg !52
  store i32 2042623123, i32* %switchVar
  br label %loopEnd

originalBB70alteredBB:                            ; preds = %loopEntry
  %lds.reload132 = load volatile i32**, i32*** %lds.reg2mem
  %473 = load i32*, i32** %lds.reload132, align 8, !dbg !97
  %j.reload = load volatile i32*, i32** %j.reg2mem
  %474 = load i32, i32* %j.reload, align 4, !dbg !99
  %idxprom37alteredBB = sext i32 %474 to i64, !dbg !97
  %arrayidx38alteredBB = getelementptr inbounds i32, i32* %473, i64 %idxprom37alteredBB, !dbg !97
  %475 = load i32, i32* %arrayidx38alteredBB, align 4, !dbg !97
  %476 = sub i32 %475, -418929160
  %477 = sub i32 %476, 1
  %478 = add i32 %477, -418929160
  %_ = sub i32 %475, 1
  %gen = mul i32 %478, 1
  %479 = sub i32 0, %475
  %480 = sub i32 0, 1
  %481 = add i32 %479, %480
  %482 = sub i32 0, %481
  %add39alteredBB = add nsw i32 %475, 1, !dbg !100
  %lds.reload131 = load volatile i32**, i32*** %lds.reg2mem
  %483 = load i32*, i32** %lds.reload131, align 8, !dbg !101
  %i14.reload151 = load volatile i32*, i32** %i14.reg2mem
  %484 = load i32, i32* %i14.reload151, align 4, !dbg !102
  %idxprom40alteredBB = sext i32 %484 to i64, !dbg !101
  %arrayidx41alteredBB = getelementptr inbounds i32, i32* %483, i64 %idxprom40alteredBB, !dbg !101
  store i32 %482, i32* %arrayidx41alteredBB, align 4, !dbg !103
  store i32 1259087268, i32* %switchVar
  br label %loopEnd

originalBB74alteredBB:                            ; preds = %loopEntry
  store i32 -1035278405, i32* %switchVar
  br label %loopEnd

originalBB78alteredBB:                            ; preds = %loopEntry
  %i14.reload150 = load volatile i32*, i32** %i14.reg2mem
  %485 = load i32, i32* %i14.reload150, align 4, !dbg !105
  %486 = sub i32 %485, -993021401
  %487 = add i32 %486, 1
  %488 = add i32 %487, -993021401
  %inc47alteredBB = add nsw i32 %485, 1, !dbg !105
  %i14.reload = load volatile i32*, i32** %i14.reg2mem
  store i32 %488, i32* %i14.reload, align 4, !dbg !105
  store i32 991634290, i32* %switchVar
  br label %loopEnd

originalBB82alteredBB:                            ; preds = %loopEntry
  %lds.reload130 = load volatile i32**, i32*** %lds.reg2mem
  %489 = load i32*, i32** %lds.reload130, align 8, !dbg !115
  %i49.reload173 = load volatile i32*, i32** %i49.reg2mem
  %490 = load i32, i32* %i49.reload173, align 4, !dbg !118
  %idxprom54alteredBB = sext i32 %490 to i64, !dbg !115
  %arrayidx55alteredBB = getelementptr inbounds i32, i32* %489, i64 %idxprom54alteredBB, !dbg !115
  %491 = load i32, i32* %arrayidx55alteredBB, align 4, !dbg !115
  %max_len.reload167 = load volatile i32*, i32** %max_len.reg2mem
  %492 = load i32, i32* %max_len.reload167, align 4, !dbg !119
  %cmp56alteredBB = icmp sgt i32 %491, %492, !dbg !120
  store i32 -1377104215, i32* %switchVar
  br label %loopEnd

originalBB86alteredBB:                            ; preds = %loopEntry
  %i49.reload172 = load volatile i32*, i32** %i49.reg2mem
  %493 = load i32, i32* %i49.reload172, align 4, !dbg !125
  %_87 = shl i32 %493, 1
  %494 = add i32 0, 1247776908
  %495 = sub i32 %494, %493
  %496 = sub i32 %495, 1247776908
  %_88 = sub i32 0, %493
  %497 = sub i32 0, 1
  %498 = sub i32 %496, %497
  %gen89 = add i32 %496, 1
  %499 = sub i32 0, -30347459
  %500 = sub i32 %499, %493
  %501 = add i32 %500, -30347459
  %_90 = sub i32 0, %493
  %502 = sub i32 %501, -1179457102
  %503 = add i32 %502, 1
  %504 = add i32 %503, -1179457102
  %gen91 = add i32 %501, 1
  %505 = sub i32 0, 1
  %506 = add i32 %493, %505
  %_92 = sub i32 %493, 1
  %gen93 = mul i32 %506, 1
  %507 = add i32 0, -363173118
  %508 = sub i32 %507, %493
  %509 = sub i32 %508, -363173118
  %_94 = sub i32 0, %493
  %510 = sub i32 0, 1
  %511 = sub i32 %509, %510
  %gen95 = add i32 %509, 1
  %512 = sub i32 0, %493
  %513 = sub i32 0, 1
  %514 = add i32 %512, %513
  %515 = sub i32 0, %514
  %inc63alteredBB = add nsw i32 %493, 1, !dbg !125
  %i49.reload = load volatile i32*, i32** %i49.reg2mem
  store i32 %515, i32* %i49.reload, align 4, !dbg !125
  store i32 1114766568, i32* %switchVar
  br label %loopEnd

originalBB99alteredBB:                            ; preds = %loopEntry
  %max_len.reload = load volatile i32*, i32** %max_len.reg2mem
  %516 = load i32, i32* %max_len.reload, align 4, !dbg !126
  store i32 %516, i32* @result, align 4, !dbg !127
  %arr.reload = load volatile i32**, i32*** %arr.reg2mem
  %517 = load i32*, i32** %arr.reload, align 8, !dbg !128
  %518 = bitcast i32* %517 to i8*, !dbg !128
  call void @free(i8* %518), !dbg !129
  %lds.reload = load volatile i32**, i32*** %lds.reg2mem
  %519 = load i32*, i32** %lds.reload, align 8, !dbg !130
  %520 = bitcast i32* %519 to i8*, !dbg !130
  call void @free(i8* %520), !dbg !131
  %call65alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !132
  %retval.reload110 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload110, align 4, !dbg !133
  store i32 -843369523, i32* %switchVar
  br label %loopEnd

originalBB103alteredBB:                           ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %521 = load i32, i32* %retval.reload, align 4, !dbg !134
  store i32 453281115, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB103alteredBB, %originalBB99alteredBB, %originalBB86alteredBB, %originalBB82alteredBB, %originalBB78alteredBB, %originalBB74alteredBB, %originalBB70alteredBB, %originalBB66alteredBB, %originalBBalteredBB, %originalBB103, %return, %originalBBpart2101, %originalBB99, %for.end64, %originalBBpart297, %originalBB86, %for.inc62, %if.end61, %if.then58, %originalBBpart284, %originalBB82, %for.body53, %for.cond50, %for.end48, %originalBBpart280, %originalBB78, %for.inc46, %originalBBpart276, %originalBB74, %for.end45, %for.inc43, %if.end42, %originalBBpart272, %originalBB70, %if.then36, %land.lhs.true, %for.body22, %for.cond19, %for.body18, %for.cond15, %for.end, %for.inc, %for.body, %for.cond, %originalBBpart268, %originalBB66, %if.end6, %if.then5, %lor.lhs.false, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lds.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/lds.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 25, type: !7)
!21 = !DILocation(line: 25, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 25, type: !17)
!23 = !DILocation(line: 25, column: 26, scope: !14)
!24 = !DILocation(line: 26, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 26, column: 9)
!26 = !DILocation(line: 26, column: 14, scope: !25)
!27 = !DILocation(line: 27, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !9, line: 26, column: 20)
!29 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 30, type: !7)
!30 = !DILocation(line: 30, column: 9, scope: !14)
!31 = !DILocation(line: 30, column: 13, scope: !14)
!32 = !DILocation(line: 30, column: 18, scope: !14)
!33 = !DILocalVariable(name: "arr", scope: !14, file: !9, line: 31, type: !6)
!34 = !DILocation(line: 31, column: 10, scope: !14)
!35 = !DILocation(line: 31, column: 30, scope: !14)
!36 = !DILocation(line: 31, column: 32, scope: !14)
!37 = !DILocation(line: 31, column: 23, scope: !14)
!38 = !DILocation(line: 31, column: 16, scope: !14)
!39 = !DILocalVariable(name: "lds", scope: !14, file: !9, line: 32, type: !6)
!40 = !DILocation(line: 32, column: 10, scope: !14)
!41 = !DILocation(line: 32, column: 30, scope: !14)
!42 = !DILocation(line: 32, column: 32, scope: !14)
!43 = !DILocation(line: 32, column: 23, scope: !14)
!44 = !DILocation(line: 32, column: 16, scope: !14)
!45 = !DILocation(line: 33, column: 10, scope: !46)
!46 = distinct !DILexicalBlock(scope: !14, file: !9, line: 33, column: 9)
!47 = !DILocation(line: 33, column: 18, scope: !46)
!48 = !DILocation(line: 34, column: 9, scope: !49)
!49 = distinct !DILexicalBlock(scope: !46, file: !9, line: 33, column: 23)
!50 = !DILocalVariable(name: "i", scope: !51, file: !9, line: 37, type: !7)
!51 = distinct !DILexicalBlock(scope: !14, file: !9, line: 37, column: 5)
!52 = !DILocation(line: 37, column: 14, scope: !51)
!53 = !DILocation(line: 37, column: 21, scope: !54)
!54 = distinct !DILexicalBlock(scope: !51, file: !9, line: 37, column: 5)
!55 = !DILocation(line: 37, column: 25, scope: !54)
!56 = !DILocation(line: 37, column: 23, scope: !54)
!57 = !DILocation(line: 38, column: 23, scope: !58)
!58 = distinct !DILexicalBlock(scope: !54, file: !9, line: 37, column: 33)
!59 = !DILocation(line: 38, column: 28, scope: !58)
!60 = !DILocation(line: 38, column: 30, scope: !58)
!61 = !DILocation(line: 38, column: 18, scope: !58)
!62 = !DILocation(line: 38, column: 9, scope: !58)
!63 = !DILocation(line: 38, column: 13, scope: !58)
!64 = !DILocation(line: 38, column: 16, scope: !58)
!65 = !DILocation(line: 39, column: 9, scope: !58)
!66 = !DILocation(line: 39, column: 13, scope: !58)
!67 = !DILocation(line: 39, column: 16, scope: !58)
!68 = !DILocation(line: 37, column: 28, scope: !54)
!69 = !DILocalVariable(name: "i", scope: !70, file: !9, line: 42, type: !7)
!70 = distinct !DILexicalBlock(scope: !14, file: !9, line: 42, column: 5)
!71 = !DILocation(line: 42, column: 14, scope: !70)
!72 = !DILocation(line: 42, column: 21, scope: !73)
!73 = distinct !DILexicalBlock(scope: !70, file: !9, line: 42, column: 5)
!74 = !DILocation(line: 42, column: 25, scope: !73)
!75 = !DILocation(line: 42, column: 23, scope: !73)
!76 = !DILocalVariable(name: "j", scope: !77, file: !9, line: 43, type: !7)
!77 = distinct !DILexicalBlock(scope: !78, file: !9, line: 43, column: 9)
!78 = distinct !DILexicalBlock(scope: !73, file: !9, line: 42, column: 33)
!79 = !DILocation(line: 43, column: 18, scope: !77)
!80 = !DILocation(line: 43, column: 25, scope: !81)
!81 = distinct !DILexicalBlock(scope: !77, file: !9, line: 43, column: 9)
!82 = !DILocation(line: 43, column: 29, scope: !81)
!83 = !DILocation(line: 43, column: 27, scope: !81)
!84 = !DILocation(line: 44, column: 17, scope: !85)
!85 = distinct !DILexicalBlock(scope: !86, file: !9, line: 44, column: 17)
!86 = distinct !DILexicalBlock(scope: !81, file: !9, line: 43, column: 37)
!87 = !DILocation(line: 44, column: 21, scope: !85)
!88 = !DILocation(line: 44, column: 26, scope: !85)
!89 = !DILocation(line: 44, column: 30, scope: !85)
!90 = !DILocation(line: 44, column: 24, scope: !85)
!91 = !DILocation(line: 44, column: 36, scope: !85)
!92 = !DILocation(line: 44, column: 40, scope: !85)
!93 = !DILocation(line: 44, column: 45, scope: !85)
!94 = !DILocation(line: 44, column: 49, scope: !85)
!95 = !DILocation(line: 44, column: 52, scope: !85)
!96 = !DILocation(line: 44, column: 43, scope: !85)
!97 = !DILocation(line: 45, column: 26, scope: !98)
!98 = distinct !DILexicalBlock(scope: !85, file: !9, line: 44, column: 57)
!99 = !DILocation(line: 45, column: 30, scope: !98)
!100 = !DILocation(line: 45, column: 33, scope: !98)
!101 = !DILocation(line: 45, column: 17, scope: !98)
!102 = !DILocation(line: 45, column: 21, scope: !98)
!103 = !DILocation(line: 45, column: 24, scope: !98)
!104 = !DILocation(line: 43, column: 32, scope: !81)
!105 = !DILocation(line: 42, column: 28, scope: !73)
!106 = !DILocalVariable(name: "max_len", scope: !14, file: !9, line: 50, type: !7)
!107 = !DILocation(line: 50, column: 9, scope: !14)
!108 = !DILocalVariable(name: "i", scope: !109, file: !9, line: 51, type: !7)
!109 = distinct !DILexicalBlock(scope: !14, file: !9, line: 51, column: 5)
!110 = !DILocation(line: 51, column: 14, scope: !109)
!111 = !DILocation(line: 51, column: 21, scope: !112)
!112 = distinct !DILexicalBlock(scope: !109, file: !9, line: 51, column: 5)
!113 = !DILocation(line: 51, column: 25, scope: !112)
!114 = !DILocation(line: 51, column: 23, scope: !112)
!115 = !DILocation(line: 52, column: 13, scope: !116)
!116 = distinct !DILexicalBlock(scope: !117, file: !9, line: 52, column: 13)
!117 = distinct !DILexicalBlock(scope: !112, file: !9, line: 51, column: 33)
!118 = !DILocation(line: 52, column: 17, scope: !116)
!119 = !DILocation(line: 52, column: 22, scope: !116)
!120 = !DILocation(line: 52, column: 20, scope: !116)
!121 = !DILocation(line: 53, column: 23, scope: !122)
!122 = distinct !DILexicalBlock(scope: !116, file: !9, line: 52, column: 31)
!123 = !DILocation(line: 53, column: 27, scope: !122)
!124 = !DILocation(line: 53, column: 21, scope: !122)
!125 = !DILocation(line: 51, column: 28, scope: !112)
!126 = !DILocation(line: 57, column: 14, scope: !14)
!127 = !DILocation(line: 57, column: 12, scope: !14)
!128 = !DILocation(line: 59, column: 10, scope: !14)
!129 = !DILocation(line: 59, column: 5, scope: !14)
!130 = !DILocation(line: 60, column: 10, scope: !14)
!131 = !DILocation(line: 60, column: 5, scope: !14)
!132 = !DILocation(line: 62, column: 5, scope: !14)
!133 = !DILocation(line: 63, column: 5, scope: !14)
!134 = !DILocation(line: 64, column: 1, scope: !14)
!135 = !DILocalVariable(name: "argc", arg: 1, scope: !136, file: !9, line: 25, type: !7)
!136 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !137, retainedNodes: !4)
!137 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !138, splitDebugInlining: false, nameTableKind: None)
!138 = !{!139}
!139 = !DIGlobalVariableExpression(var: !140, expr: !DIExpression())
!140 = distinct !DIGlobalVariable(name: "result", scope: !137, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!141 = !DILocalVariable(name: "argv", arg: 2, scope: !136, file: !9, line: 25, type: !17)

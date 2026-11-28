; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/binary_search_17.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/binary_search_17.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0
@x.3 = common global i32 0
@y.4 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %.reg2mem11 = alloca i32
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %target = alloca i32, align 4
  %found_index = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1825274932, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar10 = load i32, i32* %switchVar
  switch i32 %switchVar10, label %switchDefault [
    i32 1825274932, label %first
    i32 25942677, label %if.then
    i32 1659906973, label %if.end
    i32 -381957584, label %if.then1
    i32 1691984715, label %if.end2
    i32 -137420638, label %for.cond
    i32 1924029137, label %for.body
    i32 1995605540, label %for.inc
    i32 834008348, label %for.end
    i32 382565683, label %return
    i32 1703432285, label %originalBB
    i32 1803474857, label %originalBBpart2
    i32 -1510229561, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 25942677, i32 1659906973
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 382565683, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !30, metadata !DIExpression()), !dbg !31
  %2 = load i32, i32* %argc.addr, align 4, !dbg !32
  %3 = sub i32 0, 1
  %4 = add i32 %2, %3
  %sub = sub nsw i32 %2, 1, !dbg !33
  store i32 %4, i32* %count, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !34, metadata !DIExpression()), !dbg !35
  %5 = load i32, i32* %count, align 4, !dbg !36
  %conv = sext i32 %5 to i64, !dbg !36
  %mul = mul i64 %conv, 4, !dbg !37
  %call = call i8* @malloc(i64 %mul), !dbg !38
  %6 = bitcast i8* %call to i32*, !dbg !39
  store i32* %6, i32** %arr, align 8, !dbg !35
  %7 = load i32*, i32** %arr, align 8, !dbg !40
  %tobool = icmp ne i32* %7, null, !dbg !40
  %8 = select i1 %tobool, i32 1691984715, i32 -381957584
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !42
  store i32 382565683, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %i, align 4, !dbg !46
  store i32 -137420638, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %9 = load i32, i32* %i, align 4, !dbg !47
  %10 = load i32, i32* %count, align 4, !dbg !49
  %cmp3 = icmp slt i32 %9, %10, !dbg !50
  %11 = select i1 %cmp3, i32 1924029137, i32 834008348
  store i32 %11, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %12 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %13 = load i32, i32* %i, align 4, !dbg !53
  %14 = sub i32 0, %13
  %15 = sub i32 0, 1
  %16 = add i32 %14, %15
  %17 = sub i32 0, %16
  %add = add nsw i32 %13, 1, !dbg !54
  %idxprom = sext i32 %17 to i64, !dbg !51
  %arrayidx = getelementptr inbounds i8*, i8** %12, i64 %idxprom, !dbg !51
  %18 = load i8*, i8** %arrayidx, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %18), !dbg !55
  %19 = load i32*, i32** %arr, align 8, !dbg !56
  %20 = load i32, i32* %i, align 4, !dbg !57
  %idxprom6 = sext i32 %20 to i64, !dbg !56
  %arrayidx7 = getelementptr inbounds i32, i32* %19, i64 %idxprom6, !dbg !56
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !58
  store i32 1995605540, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %21 = load i32, i32* %i, align 4, !dbg !59
  %22 = sub i32 0, 1
  %23 = sub i32 %21, %22
  %inc = add nsw i32 %21, 1, !dbg !59
  store i32 %23, i32* %i, align 4, !dbg !59
  store i32 -137420638, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %24 = load i32*, i32** %arr, align 8, !dbg !60
  %25 = load i32, i32* %count, align 4, !dbg !61
  call void @bubble_sort(i32* %24, i32 %25), !dbg !62
  call void @llvm.dbg.declare(metadata i32* %target, metadata !63, metadata !DIExpression()), !dbg !64
  store i32 17, i32* %target, align 4, !dbg !64
  call void @llvm.dbg.declare(metadata i32* %found_index, metadata !65, metadata !DIExpression()), !dbg !66
  %26 = load i32*, i32** %arr, align 8, !dbg !67
  %27 = load i32, i32* %count, align 4, !dbg !68
  %28 = load i32, i32* %target, align 4, !dbg !69
  %call8 = call i32 @binary_search(i32* %26, i32 %27, i32 %28), !dbg !70
  store i32 %call8, i32* %found_index, align 4, !dbg !66
  %29 = load i32, i32* %found_index, align 4, !dbg !71
  store i32 %29, i32* @result, align 4, !dbg !72
  %30 = load i32*, i32** %arr, align 8, !dbg !73
  %31 = bitcast i32* %30 to i8*, !dbg !73
  call void @free(i8* %31), !dbg !74
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !75
  store i32 0, i32* %retval, align 4, !dbg !76
  store i32 382565683, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %32 = load i32, i32* @x
  %33 = load i32, i32* @y
  %34 = sub i32 %32, -2125546295
  %35 = sub i32 %34, 1
  %36 = add i32 %35, -2125546295
  %37 = sub i32 %32, 1
  %38 = mul i32 %32, %36
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %33, 10
  %42 = xor i1 %40, true
  %43 = xor i1 %41, true
  %44 = xor i1 false, true
  %45 = and i1 %42, false
  %46 = and i1 %40, %44
  %47 = and i1 %43, false
  %48 = and i1 %41, %44
  %49 = or i1 %45, %46
  %50 = or i1 %47, %48
  %51 = xor i1 %49, %50
  %52 = or i1 %42, %43
  %53 = xor i1 %52, true
  %54 = or i1 false, %44
  %55 = and i1 %53, %54
  %56 = or i1 %51, %55
  %57 = or i1 %40, %41
  %58 = select i1 %56, i32 1703432285, i32 -1510229561
  store i32 %58, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %59 = load i32, i32* %retval, align 4, !dbg !77
  store i32 %59, i32* %.reg2mem11
  %60 = load i32, i32* @x
  %61 = load i32, i32* @y
  %62 = sub i32 0, 1
  %63 = add i32 %60, %62
  %64 = sub i32 %60, 1
  %65 = mul i32 %60, %63
  %66 = urem i32 %65, 2
  %67 = icmp eq i32 %66, 0
  %68 = icmp slt i32 %61, 10
  %69 = xor i1 %67, true
  %70 = xor i1 %68, true
  %71 = xor i1 false, true
  %72 = and i1 %69, false
  %73 = and i1 %67, %71
  %74 = and i1 %70, false
  %75 = and i1 %68, %71
  %76 = or i1 %72, %73
  %77 = or i1 %74, %75
  %78 = xor i1 %76, %77
  %79 = or i1 %69, %70
  %80 = xor i1 %79, true
  %81 = or i1 false, %71
  %82 = and i1 %80, %81
  %83 = or i1 %78, %82
  %84 = or i1 %67, %68
  %85 = select i1 %83, i32 1803474857, i32 -1510229561
  store i32 %85, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %.reload12 = load volatile i32, i32* %.reg2mem11
  ret i32 %.reload12, !dbg !77

originalBBalteredBB:                              ; preds = %loopEntry
  %86 = load i32, i32* %retval, align 4, !dbg !77
  store i32 1703432285, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBB, %return, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal void @bubble_sort(i32* %arr, i32 %n) #0 !dbg !78 {
entry:
  %cmp8.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  %tmp = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !81, metadata !DIExpression()), !dbg !82
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !83, metadata !DIExpression()), !dbg !84
  call void @llvm.dbg.declare(metadata i32* %i, metadata !85, metadata !DIExpression()), !dbg !87
  store i32 0, i32* %i, align 4, !dbg !87
  %switchVar = alloca i32
  store i32 865540324, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar78 = load i32, i32* %switchVar
  switch i32 %switchVar78, label %switchDefault [
    i32 865540324, label %for.cond
    i32 1212534843, label %originalBB
    i32 -934093573, label %originalBBpart2
    i32 689913122, label %for.body
    i32 -648250196, label %for.cond1
    i32 1169884550, label %for.body5
    i32 1148766113, label %originalBB28
    i32 1627600411, label %originalBBpart246
    i32 -1896123825, label %if.then
    i32 -1249844820, label %if.end
    i32 -384791060, label %originalBB48
    i32 -2048338665, label %originalBBpart250
    i32 671575352, label %for.inc
    i32 35465842, label %originalBB52
    i32 -1178067589, label %originalBBpart261
    i32 779714384, label %for.end
    i32 -803107780, label %for.inc19
    i32 -1727693608, label %originalBB63
    i32 27395433, label %originalBBpart272
    i32 -291909875, label %for.end21
    i32 1445581545, label %originalBB74
    i32 -1631368923, label %originalBBpart276
    i32 -246316528, label %originalBBalteredBB
    i32 -1137828012, label %originalBB28alteredBB
    i32 1240976204, label %originalBB48alteredBB
    i32 -77725699, label %originalBB52alteredBB
    i32 38100352, label %originalBB63alteredBB
    i32 1913200659, label %originalBB74alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = add i32 %0, -672016512
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -672016512
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  %9 = icmp slt i32 %1, 10
  %10 = xor i1 %8, true
  %11 = xor i1 %9, true
  %12 = xor i1 true, true
  %13 = and i1 %10, true
  %14 = and i1 %8, %12
  %15 = and i1 %11, true
  %16 = and i1 %9, %12
  %17 = or i1 %13, %14
  %18 = or i1 %15, %16
  %19 = xor i1 %17, %18
  %20 = or i1 %10, %11
  %21 = xor i1 %20, true
  %22 = or i1 true, %12
  %23 = and i1 %21, %22
  %24 = or i1 %19, %23
  %25 = or i1 %8, %9
  %26 = select i1 %24, i32 1212534843, i32 -246316528
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %27 = load i32, i32* %i, align 4, !dbg !88
  %28 = load i32, i32* %n.addr, align 4, !dbg !90
  %29 = sub i32 0, 1
  %30 = add i32 %28, %29
  %sub = sub nsw i32 %28, 1, !dbg !91
  %cmp = icmp slt i32 %27, %30, !dbg !92
  store i1 %cmp, i1* %cmp.reg2mem
  %31 = load i32, i32* @x.1
  %32 = load i32, i32* @y.2
  %33 = add i32 %31, -346514101
  %34 = sub i32 %33, 1
  %35 = sub i32 %34, -346514101
  %36 = sub i32 %31, 1
  %37 = mul i32 %31, %35
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %32, 10
  %41 = xor i1 %39, true
  %42 = xor i1 %40, true
  %43 = xor i1 false, true
  %44 = and i1 %41, false
  %45 = and i1 %39, %43
  %46 = and i1 %42, false
  %47 = and i1 %40, %43
  %48 = or i1 %44, %45
  %49 = or i1 %46, %47
  %50 = xor i1 %48, %49
  %51 = or i1 %41, %42
  %52 = xor i1 %51, true
  %53 = or i1 false, %43
  %54 = and i1 %52, %53
  %55 = or i1 %50, %54
  %56 = or i1 %39, %40
  %57 = select i1 %55, i32 -934093573, i32 -246316528
  store i32 %57, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %58 = select i1 %cmp.reload, i32 689913122, i32 -291909875
  store i32 %58, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !93, metadata !DIExpression()), !dbg !96
  store i32 0, i32* %j, align 4, !dbg !96
  store i32 -648250196, i32* %switchVar
  br label %loopEnd

for.cond1:                                        ; preds = %loopEntry
  %59 = load i32, i32* %j, align 4, !dbg !97
  %60 = load i32, i32* %n.addr, align 4, !dbg !99
  %61 = load i32, i32* %i, align 4, !dbg !100
  %62 = add i32 %60, -197619665
  %63 = sub i32 %62, %61
  %64 = sub i32 %63, -197619665
  %sub2 = sub nsw i32 %60, %61, !dbg !101
  %65 = sub i32 0, 1
  %66 = add i32 %64, %65
  %sub3 = sub nsw i32 %64, 1, !dbg !102
  %cmp4 = icmp slt i32 %59, %66, !dbg !103
  %67 = select i1 %cmp4, i32 1169884550, i32 779714384
  store i32 %67, i32* %switchVar
  br label %loopEnd

for.body5:                                        ; preds = %loopEntry
  %68 = load i32, i32* @x.1
  %69 = load i32, i32* @y.2
  %70 = sub i32 %68, 1739638145
  %71 = sub i32 %70, 1
  %72 = add i32 %71, 1739638145
  %73 = sub i32 %68, 1
  %74 = mul i32 %68, %72
  %75 = urem i32 %74, 2
  %76 = icmp eq i32 %75, 0
  %77 = icmp slt i32 %69, 10
  %78 = xor i1 %76, true
  %79 = xor i1 %77, true
  %80 = xor i1 false, true
  %81 = and i1 %78, false
  %82 = and i1 %76, %80
  %83 = and i1 %79, false
  %84 = and i1 %77, %80
  %85 = or i1 %81, %82
  %86 = or i1 %83, %84
  %87 = xor i1 %85, %86
  %88 = or i1 %78, %79
  %89 = xor i1 %88, true
  %90 = or i1 false, %80
  %91 = and i1 %89, %90
  %92 = or i1 %87, %91
  %93 = or i1 %76, %77
  %94 = select i1 %92, i32 1148766113, i32 -1137828012
  store i32 %94, i32* %switchVar
  br label %loopEnd

originalBB28:                                     ; preds = %loopEntry
  %95 = load i32*, i32** %arr.addr, align 8, !dbg !104
  %96 = load i32, i32* %j, align 4, !dbg !107
  %idxprom = sext i32 %96 to i64, !dbg !104
  %arrayidx = getelementptr inbounds i32, i32* %95, i64 %idxprom, !dbg !104
  %97 = load i32, i32* %arrayidx, align 4, !dbg !104
  %98 = load i32*, i32** %arr.addr, align 8, !dbg !108
  %99 = load i32, i32* %j, align 4, !dbg !109
  %100 = add i32 %99, 1378629889
  %101 = add i32 %100, 1
  %102 = sub i32 %101, 1378629889
  %add = add nsw i32 %99, 1, !dbg !110
  %idxprom6 = sext i32 %102 to i64, !dbg !108
  %arrayidx7 = getelementptr inbounds i32, i32* %98, i64 %idxprom6, !dbg !108
  %103 = load i32, i32* %arrayidx7, align 4, !dbg !108
  %cmp8 = icmp sgt i32 %97, %103, !dbg !111
  store i1 %cmp8, i1* %cmp8.reg2mem
  %104 = load i32, i32* @x.1
  %105 = load i32, i32* @y.2
  %106 = sub i32 0, 1
  %107 = add i32 %104, %106
  %108 = sub i32 %104, 1
  %109 = mul i32 %104, %107
  %110 = urem i32 %109, 2
  %111 = icmp eq i32 %110, 0
  %112 = icmp slt i32 %105, 10
  %113 = and i1 %111, %112
  %114 = xor i1 %111, %112
  %115 = or i1 %113, %114
  %116 = or i1 %111, %112
  %117 = select i1 %115, i32 1627600411, i32 -1137828012
  store i32 %117, i32* %switchVar
  br label %loopEnd

originalBBpart246:                                ; preds = %loopEntry
  %cmp8.reload = load volatile i1, i1* %cmp8.reg2mem
  %118 = select i1 %cmp8.reload, i32 -1896123825, i32 -1249844820
  store i32 %118, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !112, metadata !DIExpression()), !dbg !114
  %119 = load i32*, i32** %arr.addr, align 8, !dbg !115
  %120 = load i32, i32* %j, align 4, !dbg !116
  %idxprom9 = sext i32 %120 to i64, !dbg !115
  %arrayidx10 = getelementptr inbounds i32, i32* %119, i64 %idxprom9, !dbg !115
  %121 = load i32, i32* %arrayidx10, align 4, !dbg !115
  store i32 %121, i32* %tmp, align 4, !dbg !114
  %122 = load i32*, i32** %arr.addr, align 8, !dbg !117
  %123 = load i32, i32* %j, align 4, !dbg !118
  %124 = sub i32 0, %123
  %125 = sub i32 0, 1
  %126 = add i32 %124, %125
  %127 = sub i32 0, %126
  %add11 = add nsw i32 %123, 1, !dbg !119
  %idxprom12 = sext i32 %127 to i64, !dbg !117
  %arrayidx13 = getelementptr inbounds i32, i32* %122, i64 %idxprom12, !dbg !117
  %128 = load i32, i32* %arrayidx13, align 4, !dbg !117
  %129 = load i32*, i32** %arr.addr, align 8, !dbg !120
  %130 = load i32, i32* %j, align 4, !dbg !121
  %idxprom14 = sext i32 %130 to i64, !dbg !120
  %arrayidx15 = getelementptr inbounds i32, i32* %129, i64 %idxprom14, !dbg !120
  store i32 %128, i32* %arrayidx15, align 4, !dbg !122
  %131 = load i32, i32* %tmp, align 4, !dbg !123
  %132 = load i32*, i32** %arr.addr, align 8, !dbg !124
  %133 = load i32, i32* %j, align 4, !dbg !125
  %134 = add i32 %133, 1064336995
  %135 = add i32 %134, 1
  %136 = sub i32 %135, 1064336995
  %add16 = add nsw i32 %133, 1, !dbg !126
  %idxprom17 = sext i32 %136 to i64, !dbg !124
  %arrayidx18 = getelementptr inbounds i32, i32* %132, i64 %idxprom17, !dbg !124
  store i32 %131, i32* %arrayidx18, align 4, !dbg !127
  store i32 -1249844820, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %137 = load i32, i32* @x.1
  %138 = load i32, i32* @y.2
  %139 = sub i32 0, 1
  %140 = add i32 %137, %139
  %141 = sub i32 %137, 1
  %142 = mul i32 %137, %140
  %143 = urem i32 %142, 2
  %144 = icmp eq i32 %143, 0
  %145 = icmp slt i32 %138, 10
  %146 = xor i1 %144, true
  %147 = xor i1 %145, true
  %148 = xor i1 false, true
  %149 = and i1 %146, false
  %150 = and i1 %144, %148
  %151 = and i1 %147, false
  %152 = and i1 %145, %148
  %153 = or i1 %149, %150
  %154 = or i1 %151, %152
  %155 = xor i1 %153, %154
  %156 = or i1 %146, %147
  %157 = xor i1 %156, true
  %158 = or i1 false, %148
  %159 = and i1 %157, %158
  %160 = or i1 %155, %159
  %161 = or i1 %144, %145
  %162 = select i1 %160, i32 -384791060, i32 1240976204
  store i32 %162, i32* %switchVar
  br label %loopEnd

originalBB48:                                     ; preds = %loopEntry
  %163 = load i32, i32* @x.1
  %164 = load i32, i32* @y.2
  %165 = sub i32 0, 1
  %166 = add i32 %163, %165
  %167 = sub i32 %163, 1
  %168 = mul i32 %163, %166
  %169 = urem i32 %168, 2
  %170 = icmp eq i32 %169, 0
  %171 = icmp slt i32 %164, 10
  %172 = xor i1 %170, true
  %173 = xor i1 %171, true
  %174 = xor i1 true, true
  %175 = and i1 %172, true
  %176 = and i1 %170, %174
  %177 = and i1 %173, true
  %178 = and i1 %171, %174
  %179 = or i1 %175, %176
  %180 = or i1 %177, %178
  %181 = xor i1 %179, %180
  %182 = or i1 %172, %173
  %183 = xor i1 %182, true
  %184 = or i1 true, %174
  %185 = and i1 %183, %184
  %186 = or i1 %181, %185
  %187 = or i1 %170, %171
  %188 = select i1 %186, i32 -2048338665, i32 1240976204
  store i32 %188, i32* %switchVar
  br label %loopEnd

originalBBpart250:                                ; preds = %loopEntry
  store i32 671575352, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %189 = load i32, i32* @x.1
  %190 = load i32, i32* @y.2
  %191 = sub i32 %189, 563300711
  %192 = sub i32 %191, 1
  %193 = add i32 %192, 563300711
  %194 = sub i32 %189, 1
  %195 = mul i32 %189, %193
  %196 = urem i32 %195, 2
  %197 = icmp eq i32 %196, 0
  %198 = icmp slt i32 %190, 10
  %199 = and i1 %197, %198
  %200 = xor i1 %197, %198
  %201 = or i1 %199, %200
  %202 = or i1 %197, %198
  %203 = select i1 %201, i32 35465842, i32 -77725699
  store i32 %203, i32* %switchVar
  br label %loopEnd

originalBB52:                                     ; preds = %loopEntry
  %204 = load i32, i32* %j, align 4, !dbg !128
  %205 = add i32 %204, 739608899
  %206 = add i32 %205, 1
  %207 = sub i32 %206, 739608899
  %inc = add nsw i32 %204, 1, !dbg !128
  store i32 %207, i32* %j, align 4, !dbg !128
  %208 = load i32, i32* @x.1
  %209 = load i32, i32* @y.2
  %210 = sub i32 %208, 156093509
  %211 = sub i32 %210, 1
  %212 = add i32 %211, 156093509
  %213 = sub i32 %208, 1
  %214 = mul i32 %208, %212
  %215 = urem i32 %214, 2
  %216 = icmp eq i32 %215, 0
  %217 = icmp slt i32 %209, 10
  %218 = and i1 %216, %217
  %219 = xor i1 %216, %217
  %220 = or i1 %218, %219
  %221 = or i1 %216, %217
  %222 = select i1 %220, i32 -1178067589, i32 -77725699
  store i32 %222, i32* %switchVar
  br label %loopEnd

originalBBpart261:                                ; preds = %loopEntry
  store i32 -648250196, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 -803107780, i32* %switchVar
  br label %loopEnd

for.inc19:                                        ; preds = %loopEntry
  %223 = load i32, i32* @x.1
  %224 = load i32, i32* @y.2
  %225 = add i32 %223, 534063780
  %226 = sub i32 %225, 1
  %227 = sub i32 %226, 534063780
  %228 = sub i32 %223, 1
  %229 = mul i32 %223, %227
  %230 = urem i32 %229, 2
  %231 = icmp eq i32 %230, 0
  %232 = icmp slt i32 %224, 10
  %233 = xor i1 %231, true
  %234 = xor i1 %232, true
  %235 = xor i1 false, true
  %236 = and i1 %233, false
  %237 = and i1 %231, %235
  %238 = and i1 %234, false
  %239 = and i1 %232, %235
  %240 = or i1 %236, %237
  %241 = or i1 %238, %239
  %242 = xor i1 %240, %241
  %243 = or i1 %233, %234
  %244 = xor i1 %243, true
  %245 = or i1 false, %235
  %246 = and i1 %244, %245
  %247 = or i1 %242, %246
  %248 = or i1 %231, %232
  %249 = select i1 %247, i32 -1727693608, i32 38100352
  store i32 %249, i32* %switchVar
  br label %loopEnd

originalBB63:                                     ; preds = %loopEntry
  %250 = load i32, i32* %i, align 4, !dbg !129
  %251 = add i32 %250, -1257373961
  %252 = add i32 %251, 1
  %253 = sub i32 %252, -1257373961
  %inc20 = add nsw i32 %250, 1, !dbg !129
  store i32 %253, i32* %i, align 4, !dbg !129
  %254 = load i32, i32* @x.1
  %255 = load i32, i32* @y.2
  %256 = add i32 %254, -545061638
  %257 = sub i32 %256, 1
  %258 = sub i32 %257, -545061638
  %259 = sub i32 %254, 1
  %260 = mul i32 %254, %258
  %261 = urem i32 %260, 2
  %262 = icmp eq i32 %261, 0
  %263 = icmp slt i32 %255, 10
  %264 = and i1 %262, %263
  %265 = xor i1 %262, %263
  %266 = or i1 %264, %265
  %267 = or i1 %262, %263
  %268 = select i1 %266, i32 27395433, i32 38100352
  store i32 %268, i32* %switchVar
  br label %loopEnd

originalBBpart272:                                ; preds = %loopEntry
  store i32 865540324, i32* %switchVar
  br label %loopEnd

for.end21:                                        ; preds = %loopEntry
  %269 = load i32, i32* @x.1
  %270 = load i32, i32* @y.2
  %271 = sub i32 %269, 850889280
  %272 = sub i32 %271, 1
  %273 = add i32 %272, 850889280
  %274 = sub i32 %269, 1
  %275 = mul i32 %269, %273
  %276 = urem i32 %275, 2
  %277 = icmp eq i32 %276, 0
  %278 = icmp slt i32 %270, 10
  %279 = xor i1 %277, true
  %280 = xor i1 %278, true
  %281 = xor i1 false, true
  %282 = and i1 %279, false
  %283 = and i1 %277, %281
  %284 = and i1 %280, false
  %285 = and i1 %278, %281
  %286 = or i1 %282, %283
  %287 = or i1 %284, %285
  %288 = xor i1 %286, %287
  %289 = or i1 %279, %280
  %290 = xor i1 %289, true
  %291 = or i1 false, %281
  %292 = and i1 %290, %291
  %293 = or i1 %288, %292
  %294 = or i1 %277, %278
  %295 = select i1 %293, i32 1445581545, i32 1913200659
  store i32 %295, i32* %switchVar
  br label %loopEnd

originalBB74:                                     ; preds = %loopEntry
  %296 = load i32, i32* @x.1
  %297 = load i32, i32* @y.2
  %298 = add i32 %296, -1916252119
  %299 = sub i32 %298, 1
  %300 = sub i32 %299, -1916252119
  %301 = sub i32 %296, 1
  %302 = mul i32 %296, %300
  %303 = urem i32 %302, 2
  %304 = icmp eq i32 %303, 0
  %305 = icmp slt i32 %297, 10
  %306 = and i1 %304, %305
  %307 = xor i1 %304, %305
  %308 = or i1 %306, %307
  %309 = or i1 %304, %305
  %310 = select i1 %308, i32 -1631368923, i32 1913200659
  store i32 %310, i32* %switchVar
  br label %loopEnd

originalBBpart276:                                ; preds = %loopEntry
  ret void, !dbg !130

originalBBalteredBB:                              ; preds = %loopEntry
  %311 = load i32, i32* %i, align 4, !dbg !88
  %312 = load i32, i32* %n.addr, align 4, !dbg !90
  %_ = shl i32 %312, 1
  %_22 = shl i32 %312, 1
  %_23 = shl i32 %312, 1
  %313 = sub i32 0, %312
  %314 = add i32 0, %313
  %_24 = sub i32 0, %312
  %315 = sub i32 0, %314
  %316 = sub i32 0, 1
  %317 = add i32 %315, %316
  %318 = sub i32 0, %317
  %gen = add i32 %314, 1
  %_25 = shl i32 %312, 1
  %319 = add i32 0, 46596008
  %320 = sub i32 %319, %312
  %321 = sub i32 %320, 46596008
  %_26 = sub i32 0, %312
  %322 = sub i32 0, 1
  %323 = sub i32 %321, %322
  %gen27 = add i32 %321, 1
  %324 = sub i32 0, 1
  %325 = add i32 %312, %324
  %subalteredBB = sub nsw i32 %312, 1, !dbg !91
  %cmpalteredBB = icmp slt i32 %311, %325, !dbg !92
  store i32 1212534843, i32* %switchVar
  br label %loopEnd

originalBB28alteredBB:                            ; preds = %loopEntry
  %326 = load i32*, i32** %arr.addr, align 8, !dbg !104
  %327 = load i32, i32* %j, align 4, !dbg !107
  %idxpromalteredBB = sext i32 %327 to i64, !dbg !104
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %326, i64 %idxpromalteredBB, !dbg !104
  %328 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !104
  %329 = load i32*, i32** %arr.addr, align 8, !dbg !108
  %330 = load i32, i32* %j, align 4, !dbg !109
  %331 = sub i32 %330, 127872405
  %332 = sub i32 %331, 1
  %333 = add i32 %332, 127872405
  %_29 = sub i32 %330, 1
  %gen30 = mul i32 %333, 1
  %334 = sub i32 0, 351207332
  %335 = sub i32 %334, %330
  %336 = add i32 %335, 351207332
  %_31 = sub i32 0, %330
  %337 = sub i32 0, %336
  %338 = sub i32 0, 1
  %339 = add i32 %337, %338
  %340 = sub i32 0, %339
  %gen32 = add i32 %336, 1
  %341 = sub i32 0, %330
  %342 = add i32 0, %341
  %_33 = sub i32 0, %330
  %343 = sub i32 0, %342
  %344 = sub i32 0, 1
  %345 = add i32 %343, %344
  %346 = sub i32 0, %345
  %gen34 = add i32 %342, 1
  %347 = sub i32 0, 299727550
  %348 = sub i32 %347, %330
  %349 = add i32 %348, 299727550
  %_35 = sub i32 0, %330
  %350 = sub i32 0, 1
  %351 = sub i32 %349, %350
  %gen36 = add i32 %349, 1
  %352 = sub i32 0, 1
  %353 = add i32 %330, %352
  %_37 = sub i32 %330, 1
  %gen38 = mul i32 %353, 1
  %354 = sub i32 0, %330
  %355 = add i32 0, %354
  %_39 = sub i32 0, %330
  %356 = add i32 %355, 1256744207
  %357 = add i32 %356, 1
  %358 = sub i32 %357, 1256744207
  %gen40 = add i32 %355, 1
  %359 = sub i32 0, 1224636104
  %360 = sub i32 %359, %330
  %361 = add i32 %360, 1224636104
  %_41 = sub i32 0, %330
  %362 = add i32 %361, 1457604700
  %363 = add i32 %362, 1
  %364 = sub i32 %363, 1457604700
  %gen42 = add i32 %361, 1
  %_43 = shl i32 %330, 1
  %_44 = shl i32 %330, 1
  %365 = sub i32 0, %330
  %366 = sub i32 0, 1
  %367 = add i32 %365, %366
  %368 = sub i32 0, %367
  %addalteredBB = add nsw i32 %330, 1, !dbg !110
  %idxprom6alteredBB = sext i32 %368 to i64, !dbg !108
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %329, i64 %idxprom6alteredBB, !dbg !108
  %369 = load i32, i32* %arrayidx7alteredBB, align 4, !dbg !108
  %cmp8alteredBB = icmp sgt i32 %328, %369, !dbg !111
  store i32 1148766113, i32* %switchVar
  br label %loopEnd

originalBB48alteredBB:                            ; preds = %loopEntry
  store i32 -384791060, i32* %switchVar
  br label %loopEnd

originalBB52alteredBB:                            ; preds = %loopEntry
  %370 = load i32, i32* %j, align 4, !dbg !128
  %371 = sub i32 %370, -812545446
  %372 = sub i32 %371, 1
  %373 = add i32 %372, -812545446
  %_53 = sub i32 %370, 1
  %gen54 = mul i32 %373, 1
  %374 = sub i32 %370, -241492999
  %375 = sub i32 %374, 1
  %376 = add i32 %375, -241492999
  %_55 = sub i32 %370, 1
  %gen56 = mul i32 %376, 1
  %_57 = shl i32 %370, 1
  %377 = sub i32 0, 1645872205
  %378 = sub i32 %377, %370
  %379 = add i32 %378, 1645872205
  %_58 = sub i32 0, %370
  %380 = sub i32 %379, 1547718578
  %381 = add i32 %380, 1
  %382 = add i32 %381, 1547718578
  %gen59 = add i32 %379, 1
  %383 = sub i32 %370, -706201438
  %384 = add i32 %383, 1
  %385 = add i32 %384, -706201438
  %incalteredBB = add nsw i32 %370, 1, !dbg !128
  store i32 %385, i32* %j, align 4, !dbg !128
  store i32 35465842, i32* %switchVar
  br label %loopEnd

originalBB63alteredBB:                            ; preds = %loopEntry
  %386 = load i32, i32* %i, align 4, !dbg !129
  %_64 = shl i32 %386, 1
  %387 = sub i32 0, -1291320010
  %388 = sub i32 %387, %386
  %389 = add i32 %388, -1291320010
  %_65 = sub i32 0, %386
  %390 = sub i32 %389, 1802432772
  %391 = add i32 %390, 1
  %392 = add i32 %391, 1802432772
  %gen66 = add i32 %389, 1
  %393 = sub i32 %386, -644827595
  %394 = sub i32 %393, 1
  %395 = add i32 %394, -644827595
  %_67 = sub i32 %386, 1
  %gen68 = mul i32 %395, 1
  %396 = add i32 0, 2073876498
  %397 = sub i32 %396, %386
  %398 = sub i32 %397, 2073876498
  %_69 = sub i32 0, %386
  %399 = sub i32 0, 1
  %400 = sub i32 %398, %399
  %gen70 = add i32 %398, 1
  %401 = sub i32 0, %386
  %402 = sub i32 0, 1
  %403 = add i32 %401, %402
  %404 = sub i32 0, %403
  %inc20alteredBB = add nsw i32 %386, 1, !dbg !129
  store i32 %404, i32* %i, align 4, !dbg !129
  store i32 -1727693608, i32* %switchVar
  br label %loopEnd

originalBB74alteredBB:                            ; preds = %loopEntry
  store i32 1445581545, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB74alteredBB, %originalBB63alteredBB, %originalBB52alteredBB, %originalBB48alteredBB, %originalBB28alteredBB, %originalBBalteredBB, %originalBB74, %for.end21, %originalBBpart272, %originalBB63, %for.inc19, %for.end, %originalBBpart261, %originalBB52, %for.inc, %originalBBpart250, %originalBB48, %if.end, %if.then, %originalBBpart246, %originalBB28, %for.body5, %for.cond1, %for.body, %originalBBpart2, %originalBB, %for.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @binary_search(i32* %arr, i32 %n, i32 %target) #0 !dbg !131 {
entry:
  %cmp2.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %retval = alloca i32, align 4
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %target.addr = alloca i32, align 4
  %left = alloca i32, align 4
  %right = alloca i32, align 4
  %mid = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !134, metadata !DIExpression()), !dbg !135
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !136, metadata !DIExpression()), !dbg !137
  store i32 %target, i32* %target.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %target.addr, metadata !138, metadata !DIExpression()), !dbg !139
  call void @llvm.dbg.declare(metadata i32* %left, metadata !140, metadata !DIExpression()), !dbg !141
  store i32 0, i32* %left, align 4, !dbg !141
  call void @llvm.dbg.declare(metadata i32* %right, metadata !142, metadata !DIExpression()), !dbg !143
  %0 = load i32, i32* %n.addr, align 4, !dbg !144
  %1 = sub i32 %0, -1606635091
  %2 = sub i32 %1, 1
  %3 = add i32 %2, -1606635091
  %sub = sub nsw i32 %0, 1, !dbg !145
  store i32 %3, i32* %right, align 4, !dbg !143
  %switchVar = alloca i32
  store i32 434081188, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar44 = load i32, i32* %switchVar
  switch i32 %switchVar44, label %switchDefault [
    i32 434081188, label %while.cond
    i32 895188241, label %originalBB
    i32 -2129172430, label %originalBBpart2
    i32 -1070416568, label %while.body
    i32 366712892, label %originalBB11
    i32 1552156401, label %originalBBpart230
    i32 913891860, label %if.then
    i32 310756983, label %originalBB32
    i32 -1031122964, label %originalBBpart234
    i32 -1524832296, label %if.else
    i32 632772461, label %if.then6
    i32 -940448775, label %originalBB36
    i32 -1628379142, label %originalBBpart238
    i32 -463978499, label %if.else8
    i32 1105489060, label %if.end
    i32 -943474940, label %if.end10
    i32 -2060198598, label %originalBB40
    i32 -1136494487, label %originalBBpart242
    i32 -639471748, label %while.end
    i32 -1762466158, label %return
    i32 -1468738819, label %originalBBalteredBB
    i32 -1124527566, label %originalBB11alteredBB
    i32 -1360387535, label %originalBB32alteredBB
    i32 446858679, label %originalBB36alteredBB
    i32 1074001850, label %originalBB40alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %4 = load i32, i32* @x.3
  %5 = load i32, i32* @y.4
  %6 = sub i32 0, 1
  %7 = add i32 %4, %6
  %8 = sub i32 %4, 1
  %9 = mul i32 %4, %7
  %10 = urem i32 %9, 2
  %11 = icmp eq i32 %10, 0
  %12 = icmp slt i32 %5, 10
  %13 = and i1 %11, %12
  %14 = xor i1 %11, %12
  %15 = or i1 %13, %14
  %16 = or i1 %11, %12
  %17 = select i1 %15, i32 895188241, i32 -1468738819
  store i32 %17, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %18 = load i32, i32* %left, align 4, !dbg !146
  %19 = load i32, i32* %right, align 4, !dbg !147
  %cmp = icmp sle i32 %18, %19, !dbg !148
  store i1 %cmp, i1* %cmp.reg2mem
  %20 = load i32, i32* @x.3
  %21 = load i32, i32* @y.4
  %22 = sub i32 0, 1
  %23 = add i32 %20, %22
  %24 = sub i32 %20, 1
  %25 = mul i32 %20, %23
  %26 = urem i32 %25, 2
  %27 = icmp eq i32 %26, 0
  %28 = icmp slt i32 %21, 10
  %29 = xor i1 %27, true
  %30 = xor i1 %28, true
  %31 = xor i1 true, true
  %32 = and i1 %29, true
  %33 = and i1 %27, %31
  %34 = and i1 %30, true
  %35 = and i1 %28, %31
  %36 = or i1 %32, %33
  %37 = or i1 %34, %35
  %38 = xor i1 %36, %37
  %39 = or i1 %29, %30
  %40 = xor i1 %39, true
  %41 = or i1 true, %31
  %42 = and i1 %40, %41
  %43 = or i1 %38, %42
  %44 = or i1 %27, %28
  %45 = select i1 %43, i32 -2129172430, i32 -1468738819
  store i32 %45, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %46 = select i1 %cmp.reload, i32 -1070416568, i32 -639471748
  store i32 %46, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mid, metadata !149, metadata !DIExpression()), !dbg !151
  %47 = load i32, i32* @x.3
  %48 = load i32, i32* @y.4
  %49 = add i32 %47, -1939391072
  %50 = sub i32 %49, 1
  %51 = sub i32 %50, -1939391072
  %52 = sub i32 %47, 1
  %53 = mul i32 %47, %51
  %54 = urem i32 %53, 2
  %55 = icmp eq i32 %54, 0
  %56 = icmp slt i32 %48, 10
  %57 = and i1 %55, %56
  %58 = xor i1 %55, %56
  %59 = or i1 %57, %58
  %60 = or i1 %55, %56
  %61 = select i1 %59, i32 366712892, i32 -1124527566
  store i32 %61, i32* %switchVar
  br label %loopEnd

originalBB11:                                     ; preds = %loopEntry
  %62 = load i32, i32* %left, align 4, !dbg !152
  %63 = load i32, i32* %right, align 4, !dbg !153
  %64 = load i32, i32* %left, align 4, !dbg !154
  %65 = sub i32 0, %64
  %66 = add i32 %63, %65
  %sub1 = sub nsw i32 %63, %64, !dbg !155
  %div = sdiv i32 %66, 2, !dbg !156
  %67 = add i32 %62, 476711602
  %68 = add i32 %67, %div
  %69 = sub i32 %68, 476711602
  %add = add nsw i32 %62, %div, !dbg !157
  store i32 %69, i32* %mid, align 4, !dbg !151
  %70 = load i32*, i32** %arr.addr, align 8, !dbg !158
  %71 = load i32, i32* %mid, align 4, !dbg !160
  %idxprom = sext i32 %71 to i64, !dbg !158
  %arrayidx = getelementptr inbounds i32, i32* %70, i64 %idxprom, !dbg !158
  %72 = load i32, i32* %arrayidx, align 4, !dbg !158
  %73 = load i32, i32* %target.addr, align 4, !dbg !161
  %cmp2 = icmp eq i32 %72, %73, !dbg !162
  store i1 %cmp2, i1* %cmp2.reg2mem
  %74 = load i32, i32* @x.3
  %75 = load i32, i32* @y.4
  %76 = sub i32 0, 1
  %77 = add i32 %74, %76
  %78 = sub i32 %74, 1
  %79 = mul i32 %74, %77
  %80 = urem i32 %79, 2
  %81 = icmp eq i32 %80, 0
  %82 = icmp slt i32 %75, 10
  %83 = xor i1 %81, true
  %84 = xor i1 %82, true
  %85 = xor i1 true, true
  %86 = and i1 %83, true
  %87 = and i1 %81, %85
  %88 = and i1 %84, true
  %89 = and i1 %82, %85
  %90 = or i1 %86, %87
  %91 = or i1 %88, %89
  %92 = xor i1 %90, %91
  %93 = or i1 %83, %84
  %94 = xor i1 %93, true
  %95 = or i1 true, %85
  %96 = and i1 %94, %95
  %97 = or i1 %92, %96
  %98 = or i1 %81, %82
  %99 = select i1 %97, i32 1552156401, i32 -1124527566
  store i32 %99, i32* %switchVar
  br label %loopEnd

originalBBpart230:                                ; preds = %loopEntry
  %cmp2.reload = load volatile i1, i1* %cmp2.reg2mem
  %100 = select i1 %cmp2.reload, i32 913891860, i32 -1524832296
  store i32 %100, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %101 = load i32, i32* @x.3
  %102 = load i32, i32* @y.4
  %103 = add i32 %101, -1053725871
  %104 = sub i32 %103, 1
  %105 = sub i32 %104, -1053725871
  %106 = sub i32 %101, 1
  %107 = mul i32 %101, %105
  %108 = urem i32 %107, 2
  %109 = icmp eq i32 %108, 0
  %110 = icmp slt i32 %102, 10
  %111 = and i1 %109, %110
  %112 = xor i1 %109, %110
  %113 = or i1 %111, %112
  %114 = or i1 %109, %110
  %115 = select i1 %113, i32 310756983, i32 -1360387535
  store i32 %115, i32* %switchVar
  br label %loopEnd

originalBB32:                                     ; preds = %loopEntry
  %116 = load i32, i32* %mid, align 4, !dbg !163
  store i32 %116, i32* %retval, align 4, !dbg !165
  %117 = load i32, i32* @x.3
  %118 = load i32, i32* @y.4
  %119 = sub i32 %117, -1643115068
  %120 = sub i32 %119, 1
  %121 = add i32 %120, -1643115068
  %122 = sub i32 %117, 1
  %123 = mul i32 %117, %121
  %124 = urem i32 %123, 2
  %125 = icmp eq i32 %124, 0
  %126 = icmp slt i32 %118, 10
  %127 = and i1 %125, %126
  %128 = xor i1 %125, %126
  %129 = or i1 %127, %128
  %130 = or i1 %125, %126
  %131 = select i1 %129, i32 -1031122964, i32 -1360387535
  store i32 %131, i32* %switchVar
  br label %loopEnd

originalBBpart234:                                ; preds = %loopEntry
  store i32 -1762466158, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %132 = load i32*, i32** %arr.addr, align 8, !dbg !166
  %133 = load i32, i32* %mid, align 4, !dbg !168
  %idxprom3 = sext i32 %133 to i64, !dbg !166
  %arrayidx4 = getelementptr inbounds i32, i32* %132, i64 %idxprom3, !dbg !166
  %134 = load i32, i32* %arrayidx4, align 4, !dbg !166
  %135 = load i32, i32* %target.addr, align 4, !dbg !169
  %cmp5 = icmp slt i32 %134, %135, !dbg !170
  %136 = select i1 %cmp5, i32 632772461, i32 -463978499
  store i32 %136, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  %137 = load i32, i32* @x.3
  %138 = load i32, i32* @y.4
  %139 = add i32 %137, -1153952255
  %140 = sub i32 %139, 1
  %141 = sub i32 %140, -1153952255
  %142 = sub i32 %137, 1
  %143 = mul i32 %137, %141
  %144 = urem i32 %143, 2
  %145 = icmp eq i32 %144, 0
  %146 = icmp slt i32 %138, 10
  %147 = and i1 %145, %146
  %148 = xor i1 %145, %146
  %149 = or i1 %147, %148
  %150 = or i1 %145, %146
  %151 = select i1 %149, i32 -940448775, i32 446858679
  store i32 %151, i32* %switchVar
  br label %loopEnd

originalBB36:                                     ; preds = %loopEntry
  %152 = load i32, i32* %mid, align 4, !dbg !171
  %153 = sub i32 0, %152
  %154 = sub i32 0, 1
  %155 = add i32 %153, %154
  %156 = sub i32 0, %155
  %add7 = add nsw i32 %152, 1, !dbg !173
  store i32 %156, i32* %left, align 4, !dbg !174
  %157 = load i32, i32* @x.3
  %158 = load i32, i32* @y.4
  %159 = sub i32 0, 1
  %160 = add i32 %157, %159
  %161 = sub i32 %157, 1
  %162 = mul i32 %157, %160
  %163 = urem i32 %162, 2
  %164 = icmp eq i32 %163, 0
  %165 = icmp slt i32 %158, 10
  %166 = and i1 %164, %165
  %167 = xor i1 %164, %165
  %168 = or i1 %166, %167
  %169 = or i1 %164, %165
  %170 = select i1 %168, i32 -1628379142, i32 446858679
  store i32 %170, i32* %switchVar
  br label %loopEnd

originalBBpart238:                                ; preds = %loopEntry
  store i32 1105489060, i32* %switchVar
  br label %loopEnd

if.else8:                                         ; preds = %loopEntry
  %171 = load i32, i32* %mid, align 4, !dbg !175
  %172 = sub i32 %171, -1229205322
  %173 = sub i32 %172, 1
  %174 = add i32 %173, -1229205322
  %sub9 = sub nsw i32 %171, 1, !dbg !177
  store i32 %174, i32* %right, align 4, !dbg !178
  store i32 1105489060, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 -943474940, i32* %switchVar
  br label %loopEnd

if.end10:                                         ; preds = %loopEntry
  %175 = load i32, i32* @x.3
  %176 = load i32, i32* @y.4
  %177 = sub i32 %175, -1451935414
  %178 = sub i32 %177, 1
  %179 = add i32 %178, -1451935414
  %180 = sub i32 %175, 1
  %181 = mul i32 %175, %179
  %182 = urem i32 %181, 2
  %183 = icmp eq i32 %182, 0
  %184 = icmp slt i32 %176, 10
  %185 = xor i1 %183, true
  %186 = xor i1 %184, true
  %187 = xor i1 true, true
  %188 = and i1 %185, true
  %189 = and i1 %183, %187
  %190 = and i1 %186, true
  %191 = and i1 %184, %187
  %192 = or i1 %188, %189
  %193 = or i1 %190, %191
  %194 = xor i1 %192, %193
  %195 = or i1 %185, %186
  %196 = xor i1 %195, true
  %197 = or i1 true, %187
  %198 = and i1 %196, %197
  %199 = or i1 %194, %198
  %200 = or i1 %183, %184
  %201 = select i1 %199, i32 -2060198598, i32 1074001850
  store i32 %201, i32* %switchVar
  br label %loopEnd

originalBB40:                                     ; preds = %loopEntry
  %202 = load i32, i32* @x.3
  %203 = load i32, i32* @y.4
  %204 = add i32 %202, 519121250
  %205 = sub i32 %204, 1
  %206 = sub i32 %205, 519121250
  %207 = sub i32 %202, 1
  %208 = mul i32 %202, %206
  %209 = urem i32 %208, 2
  %210 = icmp eq i32 %209, 0
  %211 = icmp slt i32 %203, 10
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
  %228 = select i1 %226, i32 -1136494487, i32 1074001850
  store i32 %228, i32* %switchVar
  br label %loopEnd

originalBBpart242:                                ; preds = %loopEntry
  store i32 434081188, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 -1, i32* %retval, align 4, !dbg !179
  store i32 -1762466158, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %229 = load i32, i32* %retval, align 4, !dbg !180
  ret i32 %229, !dbg !180

originalBBalteredBB:                              ; preds = %loopEntry
  %230 = load i32, i32* %left, align 4, !dbg !146
  %231 = load i32, i32* %right, align 4, !dbg !147
  %cmpalteredBB = icmp sle i32 %230, %231, !dbg !148
  store i32 895188241, i32* %switchVar
  br label %loopEnd

originalBB11alteredBB:                            ; preds = %loopEntry
  %232 = load i32, i32* %left, align 4, !dbg !152
  %233 = load i32, i32* %right, align 4, !dbg !153
  %234 = load i32, i32* %left, align 4, !dbg !154
  %235 = sub i32 0, %233
  %236 = add i32 0, %235
  %_ = sub i32 0, %233
  %237 = add i32 %236, 633618416
  %238 = add i32 %237, %234
  %239 = sub i32 %238, 633618416
  %gen = add i32 %236, %234
  %_12 = shl i32 %233, %234
  %240 = sub i32 0, -1538549736
  %241 = sub i32 %240, %233
  %242 = add i32 %241, -1538549736
  %_13 = sub i32 0, %233
  %243 = sub i32 0, %242
  %244 = sub i32 0, %234
  %245 = add i32 %243, %244
  %246 = sub i32 0, %245
  %gen14 = add i32 %242, %234
  %247 = sub i32 0, 1541996231
  %248 = sub i32 %247, %233
  %249 = add i32 %248, 1541996231
  %_15 = sub i32 0, %233
  %250 = sub i32 %249, -1862293147
  %251 = add i32 %250, %234
  %252 = add i32 %251, -1862293147
  %gen16 = add i32 %249, %234
  %253 = add i32 %233, -20912259
  %254 = sub i32 %253, %234
  %255 = sub i32 %254, -20912259
  %_17 = sub i32 %233, %234
  %gen18 = mul i32 %255, %234
  %256 = sub i32 %233, -1559893599
  %257 = sub i32 %256, %234
  %258 = add i32 %257, -1559893599
  %sub1alteredBB = sub nsw i32 %233, %234, !dbg !155
  %259 = sub i32 %258, -982920068
  %260 = sub i32 %259, 2
  %261 = add i32 %260, -982920068
  %_19 = sub i32 %258, 2
  %gen20 = mul i32 %261, 2
  %divalteredBB = sdiv i32 %258, 2, !dbg !156
  %262 = add i32 0, 1251856464
  %263 = sub i32 %262, %232
  %264 = sub i32 %263, 1251856464
  %_21 = sub i32 0, %232
  %265 = sub i32 0, %divalteredBB
  %266 = sub i32 %264, %265
  %gen22 = add i32 %264, %divalteredBB
  %267 = add i32 %232, -1353290604
  %268 = sub i32 %267, %divalteredBB
  %269 = sub i32 %268, -1353290604
  %_23 = sub i32 %232, %divalteredBB
  %gen24 = mul i32 %269, %divalteredBB
  %270 = add i32 %232, 1761091825
  %271 = sub i32 %270, %divalteredBB
  %272 = sub i32 %271, 1761091825
  %_25 = sub i32 %232, %divalteredBB
  %gen26 = mul i32 %272, %divalteredBB
  %273 = add i32 0, -707452318
  %274 = sub i32 %273, %232
  %275 = sub i32 %274, -707452318
  %_27 = sub i32 0, %232
  %276 = add i32 %275, -631012789
  %277 = add i32 %276, %divalteredBB
  %278 = sub i32 %277, -631012789
  %gen28 = add i32 %275, %divalteredBB
  %279 = sub i32 0, %divalteredBB
  %280 = sub i32 %232, %279
  %addalteredBB = add nsw i32 %232, %divalteredBB, !dbg !157
  store i32 %280, i32* %mid, align 4, !dbg !151
  %281 = load i32*, i32** %arr.addr, align 8, !dbg !158
  %282 = load i32, i32* %mid, align 4, !dbg !160
  %idxpromalteredBB = sext i32 %282 to i64, !dbg !158
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %281, i64 %idxpromalteredBB, !dbg !158
  %283 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !158
  %284 = load i32, i32* %target.addr, align 4, !dbg !161
  %cmp2alteredBB = icmp eq i32 %283, %284, !dbg !162
  store i32 366712892, i32* %switchVar
  br label %loopEnd

originalBB32alteredBB:                            ; preds = %loopEntry
  %285 = load i32, i32* %mid, align 4, !dbg !163
  store i32 %285, i32* %retval, align 4, !dbg !165
  store i32 310756983, i32* %switchVar
  br label %loopEnd

originalBB36alteredBB:                            ; preds = %loopEntry
  %286 = load i32, i32* %mid, align 4, !dbg !171
  %287 = sub i32 0, %286
  %288 = sub i32 0, 1
  %289 = add i32 %287, %288
  %290 = sub i32 0, %289
  %add7alteredBB = add nsw i32 %286, 1, !dbg !173
  store i32 %290, i32* %left, align 4, !dbg !174
  store i32 -940448775, i32* %switchVar
  br label %loopEnd

originalBB40alteredBB:                            ; preds = %loopEntry
  store i32 -2060198598, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB40alteredBB, %originalBB36alteredBB, %originalBB32alteredBB, %originalBB11alteredBB, %originalBBalteredBB, %while.end, %originalBBpart242, %originalBB40, %if.end10, %if.end, %if.else8, %originalBBpart238, %originalBB36, %if.then6, %if.else, %originalBBpart234, %originalBB32, %if.then, %originalBBpart230, %originalBB11, %while.body, %originalBBpart2, %originalBB, %while.cond, %switchDefault
  br label %loopEntry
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/binary_search_17.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/binary_search_17.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 57, type: !16, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 57, type: !7)
!22 = !DILocation(line: 57, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 57, type: !18)
!24 = !DILocation(line: 57, column: 26, scope: !15)
!25 = !DILocation(line: 58, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 58, column: 9)
!27 = !DILocation(line: 58, column: 14, scope: !26)
!28 = !DILocation(line: 59, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !10, line: 58, column: 20)
!30 = !DILocalVariable(name: "count", scope: !15, file: !10, line: 62, type: !7)
!31 = !DILocation(line: 62, column: 9, scope: !15)
!32 = !DILocation(line: 62, column: 17, scope: !15)
!33 = !DILocation(line: 62, column: 22, scope: !15)
!34 = !DILocalVariable(name: "arr", scope: !15, file: !10, line: 63, type: !6)
!35 = !DILocation(line: 63, column: 10, scope: !15)
!36 = !DILocation(line: 63, column: 47, scope: !15)
!37 = !DILocation(line: 63, column: 53, scope: !15)
!38 = !DILocation(line: 63, column: 24, scope: !15)
!39 = !DILocation(line: 63, column: 16, scope: !15)
!40 = !DILocation(line: 64, column: 10, scope: !41)
!41 = distinct !DILexicalBlock(scope: !15, file: !10, line: 64, column: 9)
!42 = !DILocation(line: 65, column: 9, scope: !43)
!43 = distinct !DILexicalBlock(scope: !41, file: !10, line: 64, column: 15)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 68, type: !7)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 68, column: 5)
!46 = !DILocation(line: 68, column: 14, scope: !45)
!47 = !DILocation(line: 68, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !10, line: 68, column: 5)
!49 = !DILocation(line: 68, column: 25, scope: !48)
!50 = !DILocation(line: 68, column: 23, scope: !48)
!51 = !DILocation(line: 69, column: 23, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !10, line: 68, column: 37)
!53 = !DILocation(line: 69, column: 28, scope: !52)
!54 = !DILocation(line: 69, column: 30, scope: !52)
!55 = !DILocation(line: 69, column: 18, scope: !52)
!56 = !DILocation(line: 69, column: 9, scope: !52)
!57 = !DILocation(line: 69, column: 13, scope: !52)
!58 = !DILocation(line: 69, column: 16, scope: !52)
!59 = !DILocation(line: 68, column: 32, scope: !48)
!60 = !DILocation(line: 72, column: 17, scope: !15)
!61 = !DILocation(line: 72, column: 22, scope: !15)
!62 = !DILocation(line: 72, column: 5, scope: !15)
!63 = !DILocalVariable(name: "target", scope: !15, file: !10, line: 74, type: !7)
!64 = !DILocation(line: 74, column: 9, scope: !15)
!65 = !DILocalVariable(name: "found_index", scope: !15, file: !10, line: 75, type: !7)
!66 = !DILocation(line: 75, column: 9, scope: !15)
!67 = !DILocation(line: 75, column: 37, scope: !15)
!68 = !DILocation(line: 75, column: 42, scope: !15)
!69 = !DILocation(line: 75, column: 49, scope: !15)
!70 = !DILocation(line: 75, column: 23, scope: !15)
!71 = !DILocation(line: 77, column: 14, scope: !15)
!72 = !DILocation(line: 77, column: 12, scope: !15)
!73 = !DILocation(line: 79, column: 10, scope: !15)
!74 = !DILocation(line: 79, column: 5, scope: !15)
!75 = !DILocation(line: 81, column: 5, scope: !15)
!76 = !DILocation(line: 83, column: 5, scope: !15)
!77 = !DILocation(line: 84, column: 1, scope: !15)
!78 = distinct !DISubprogram(name: "bubble_sort", scope: !10, file: !10, line: 29, type: !79, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!79 = !DISubroutineType(types: !80)
!80 = !{null, !6, !7}
!81 = !DILocalVariable(name: "arr", arg: 1, scope: !78, file: !10, line: 29, type: !6)
!82 = !DILocation(line: 29, column: 30, scope: !78)
!83 = !DILocalVariable(name: "n", arg: 2, scope: !78, file: !10, line: 29, type: !7)
!84 = !DILocation(line: 29, column: 39, scope: !78)
!85 = !DILocalVariable(name: "i", scope: !86, file: !10, line: 30, type: !7)
!86 = distinct !DILexicalBlock(scope: !78, file: !10, line: 30, column: 5)
!87 = !DILocation(line: 30, column: 14, scope: !86)
!88 = !DILocation(line: 30, column: 21, scope: !89)
!89 = distinct !DILexicalBlock(scope: !86, file: !10, line: 30, column: 5)
!90 = !DILocation(line: 30, column: 25, scope: !89)
!91 = !DILocation(line: 30, column: 27, scope: !89)
!92 = !DILocation(line: 30, column: 23, scope: !89)
!93 = !DILocalVariable(name: "j", scope: !94, file: !10, line: 31, type: !7)
!94 = distinct !DILexicalBlock(scope: !95, file: !10, line: 31, column: 9)
!95 = distinct !DILexicalBlock(scope: !89, file: !10, line: 30, column: 37)
!96 = !DILocation(line: 31, column: 18, scope: !94)
!97 = !DILocation(line: 31, column: 25, scope: !98)
!98 = distinct !DILexicalBlock(scope: !94, file: !10, line: 31, column: 9)
!99 = !DILocation(line: 31, column: 29, scope: !98)
!100 = !DILocation(line: 31, column: 33, scope: !98)
!101 = !DILocation(line: 31, column: 31, scope: !98)
!102 = !DILocation(line: 31, column: 35, scope: !98)
!103 = !DILocation(line: 31, column: 27, scope: !98)
!104 = !DILocation(line: 32, column: 17, scope: !105)
!105 = distinct !DILexicalBlock(scope: !106, file: !10, line: 32, column: 17)
!106 = distinct !DILexicalBlock(scope: !98, file: !10, line: 31, column: 45)
!107 = !DILocation(line: 32, column: 21, scope: !105)
!108 = !DILocation(line: 32, column: 26, scope: !105)
!109 = !DILocation(line: 32, column: 30, scope: !105)
!110 = !DILocation(line: 32, column: 32, scope: !105)
!111 = !DILocation(line: 32, column: 24, scope: !105)
!112 = !DILocalVariable(name: "tmp", scope: !113, file: !10, line: 33, type: !7)
!113 = distinct !DILexicalBlock(scope: !105, file: !10, line: 32, column: 38)
!114 = !DILocation(line: 33, column: 21, scope: !113)
!115 = !DILocation(line: 33, column: 27, scope: !113)
!116 = !DILocation(line: 33, column: 31, scope: !113)
!117 = !DILocation(line: 34, column: 26, scope: !113)
!118 = !DILocation(line: 34, column: 30, scope: !113)
!119 = !DILocation(line: 34, column: 32, scope: !113)
!120 = !DILocation(line: 34, column: 17, scope: !113)
!121 = !DILocation(line: 34, column: 21, scope: !113)
!122 = !DILocation(line: 34, column: 24, scope: !113)
!123 = !DILocation(line: 35, column: 30, scope: !113)
!124 = !DILocation(line: 35, column: 17, scope: !113)
!125 = !DILocation(line: 35, column: 21, scope: !113)
!126 = !DILocation(line: 35, column: 23, scope: !113)
!127 = !DILocation(line: 35, column: 28, scope: !113)
!128 = !DILocation(line: 31, column: 40, scope: !98)
!129 = !DILocation(line: 30, column: 32, scope: !89)
!130 = !DILocation(line: 39, column: 1, scope: !78)
!131 = distinct !DISubprogram(name: "binary_search", scope: !10, file: !10, line: 41, type: !132, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!132 = !DISubroutineType(types: !133)
!133 = !{!7, !6, !7, !7}
!134 = !DILocalVariable(name: "arr", arg: 1, scope: !131, file: !10, line: 41, type: !6)
!135 = !DILocation(line: 41, column: 31, scope: !131)
!136 = !DILocalVariable(name: "n", arg: 2, scope: !131, file: !10, line: 41, type: !7)
!137 = !DILocation(line: 41, column: 40, scope: !131)
!138 = !DILocalVariable(name: "target", arg: 3, scope: !131, file: !10, line: 41, type: !7)
!139 = !DILocation(line: 41, column: 47, scope: !131)
!140 = !DILocalVariable(name: "left", scope: !131, file: !10, line: 42, type: !7)
!141 = !DILocation(line: 42, column: 9, scope: !131)
!142 = !DILocalVariable(name: "right", scope: !131, file: !10, line: 43, type: !7)
!143 = !DILocation(line: 43, column: 9, scope: !131)
!144 = !DILocation(line: 43, column: 17, scope: !131)
!145 = !DILocation(line: 43, column: 19, scope: !131)
!146 = !DILocation(line: 44, column: 12, scope: !131)
!147 = !DILocation(line: 44, column: 20, scope: !131)
!148 = !DILocation(line: 44, column: 17, scope: !131)
!149 = !DILocalVariable(name: "mid", scope: !150, file: !10, line: 45, type: !7)
!150 = distinct !DILexicalBlock(scope: !131, file: !10, line: 44, column: 27)
!151 = !DILocation(line: 45, column: 13, scope: !150)
!152 = !DILocation(line: 45, column: 19, scope: !150)
!153 = !DILocation(line: 45, column: 27, scope: !150)
!154 = !DILocation(line: 45, column: 35, scope: !150)
!155 = !DILocation(line: 45, column: 33, scope: !150)
!156 = !DILocation(line: 45, column: 41, scope: !150)
!157 = !DILocation(line: 45, column: 24, scope: !150)
!158 = !DILocation(line: 46, column: 13, scope: !159)
!159 = distinct !DILexicalBlock(scope: !150, file: !10, line: 46, column: 13)
!160 = !DILocation(line: 46, column: 17, scope: !159)
!161 = !DILocation(line: 46, column: 25, scope: !159)
!162 = !DILocation(line: 46, column: 22, scope: !159)
!163 = !DILocation(line: 47, column: 20, scope: !164)
!164 = distinct !DILexicalBlock(scope: !159, file: !10, line: 46, column: 33)
!165 = !DILocation(line: 47, column: 13, scope: !164)
!166 = !DILocation(line: 48, column: 20, scope: !167)
!167 = distinct !DILexicalBlock(scope: !159, file: !10, line: 48, column: 20)
!168 = !DILocation(line: 48, column: 24, scope: !167)
!169 = !DILocation(line: 48, column: 31, scope: !167)
!170 = !DILocation(line: 48, column: 29, scope: !167)
!171 = !DILocation(line: 49, column: 20, scope: !172)
!172 = distinct !DILexicalBlock(scope: !167, file: !10, line: 48, column: 39)
!173 = !DILocation(line: 49, column: 24, scope: !172)
!174 = !DILocation(line: 49, column: 18, scope: !172)
!175 = !DILocation(line: 51, column: 21, scope: !176)
!176 = distinct !DILexicalBlock(scope: !167, file: !10, line: 50, column: 16)
!177 = !DILocation(line: 51, column: 25, scope: !176)
!178 = !DILocation(line: 51, column: 19, scope: !176)
!179 = !DILocation(line: 54, column: 5, scope: !131)
!180 = !DILocation(line: 55, column: 1, scope: !131)

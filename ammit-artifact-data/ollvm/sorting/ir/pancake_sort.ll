; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c"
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
@x.5 = common global i32 0
@y.6 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %cmp.reg2mem = alloca i1
  %i.reg2mem = alloca i32*
  %data.reg2mem = alloca i32**
  %n.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem15 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, 1045416748
  %3 = sub i32 %2, 1
  %4 = add i32 %3, 1045416748
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem15
  %switchVar = alloca i32
  store i32 -649335483, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar14 = load i32, i32* %switchVar
  switch i32 %switchVar14, label %switchDefault [
    i32 -649335483, label %first
    i32 1797389457, label %originalBB
    i32 404587277, label %originalBBpart2
    i32 1566730635, label %if.then
    i32 -275028238, label %if.end
    i32 1474772943, label %if.then1
    i32 -818203965, label %if.end2
    i32 361670105, label %for.cond
    i32 1323575096, label %for.body
    i32 -635418040, label %for.inc
    i32 771164684, label %for.end
    i32 -485630777, label %originalBB10
    i32 354332702, label %originalBBpart212
    i32 -841023825, label %return
    i32 1986310772, label %originalBBalteredBB
    i32 -350102190, label %originalBB10alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload16 = load volatile i1, i1* %.reg2mem15
  %10 = and i1 %.reload, %.reload16
  %11 = xor i1 %.reload, %.reload16
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload16
  %14 = select i1 %12, i32 1797389457, i32 1986310772
  store i32 %14, i32* %switchVar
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
  %retval.reload21 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload21, align 4
  %argc.addr.reload23 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload23, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  %argv.addr.reload24 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload24, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %argc.addr.reload22 = load volatile i32*, i32** %argc.addr.reg2mem
  %15 = load i32, i32* %argc.addr.reload22, align 4, !dbg !25
  %cmp = icmp sle i32 %15, 1, !dbg !27
  store i1 %cmp, i1* %cmp.reg2mem
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = sub i32 0, 1
  %19 = add i32 %16, %18
  %20 = sub i32 %16, 1
  %21 = mul i32 %16, %19
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %17, 10
  %25 = and i1 %23, %24
  %26 = xor i1 %23, %24
  %27 = or i1 %25, %26
  %28 = or i1 %23, %24
  %29 = select i1 %27, i32 404587277, i32 1986310772
  store i32 %29, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %30 = select i1 %cmp.reload, i32 1566730635, i32 -275028238
  store i32 %30, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload20 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload20, align 4, !dbg !28
  store i32 -841023825, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %31 = load i32, i32* %argc.addr.reload, align 4, !dbg !32
  %32 = sub i32 %31, 600651710
  %33 = sub i32 %32, 1
  %34 = add i32 %33, 600651710
  %sub = sub nsw i32 %31, 1, !dbg !33
  %n.reload28 = load volatile i32*, i32** %n.reg2mem
  store i32 %34, i32* %n.reload28, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %data, metadata !34, metadata !DIExpression()), !dbg !35
  %n.reload27 = load volatile i32*, i32** %n.reg2mem
  %35 = load i32, i32* %n.reload27, align 4, !dbg !36
  %conv = sext i32 %35 to i64, !dbg !37
  %mul = mul i64 %conv, 4, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %36 = bitcast i8* %call to i32*, !dbg !40
  %data.reload36 = load volatile i32**, i32*** %data.reg2mem
  store i32* %36, i32** %data.reload36, align 8, !dbg !35
  %data.reload35 = load volatile i32**, i32*** %data.reg2mem
  %37 = load i32*, i32** %data.reload35, align 8, !dbg !41
  %tobool = icmp ne i32* %37, null, !dbg !41
  %38 = select i1 %tobool, i32 -818203965, i32 1474772943
  store i32 %38, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %retval.reload19 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload19, align 4, !dbg !43
  store i32 -841023825, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  %i.reload41 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload41, align 4, !dbg !46
  store i32 361670105, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload40 = load volatile i32*, i32** %i.reg2mem
  %39 = load i32, i32* %i.reload40, align 4, !dbg !47
  %n.reload26 = load volatile i32*, i32** %n.reg2mem
  %40 = load i32, i32* %n.reload26, align 4, !dbg !49
  %cmp3 = icmp slt i32 %39, %40, !dbg !50
  %41 = select i1 %cmp3, i32 1323575096, i32 771164684
  store i32 %41, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %42 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !51
  %i.reload39 = load volatile i32*, i32** %i.reg2mem
  %43 = load i32, i32* %i.reload39, align 4, !dbg !53
  %44 = sub i32 %43, -1693152103
  %45 = add i32 %44, 1
  %46 = add i32 %45, -1693152103
  %add = add nsw i32 %43, 1, !dbg !54
  %idxprom = sext i32 %46 to i64, !dbg !51
  %arrayidx = getelementptr inbounds i8*, i8** %42, i64 %idxprom, !dbg !51
  %47 = load i8*, i8** %arrayidx, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %47), !dbg !55
  %data.reload34 = load volatile i32**, i32*** %data.reg2mem
  %48 = load i32*, i32** %data.reload34, align 8, !dbg !56
  %i.reload38 = load volatile i32*, i32** %i.reg2mem
  %49 = load i32, i32* %i.reload38, align 4, !dbg !57
  %idxprom6 = sext i32 %49 to i64, !dbg !56
  %arrayidx7 = getelementptr inbounds i32, i32* %48, i64 %idxprom6, !dbg !56
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !58
  store i32 -635418040, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload37 = load volatile i32*, i32** %i.reg2mem
  %50 = load i32, i32* %i.reload37, align 4, !dbg !59
  %51 = sub i32 0, 1
  %52 = sub i32 %50, %51
  %inc = add nsw i32 %50, 1, !dbg !59
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %52, i32* %i.reload, align 4, !dbg !59
  store i32 361670105, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = add i32 %53, -598632735
  %56 = sub i32 %55, 1
  %57 = sub i32 %56, -598632735
  %58 = sub i32 %53, 1
  %59 = mul i32 %53, %57
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %54, 10
  %63 = and i1 %61, %62
  %64 = xor i1 %61, %62
  %65 = or i1 %63, %64
  %66 = or i1 %61, %62
  %67 = select i1 %65, i32 -485630777, i32 -350102190
  store i32 %67, i32* %switchVar
  br label %loopEnd

originalBB10:                                     ; preds = %loopEntry
  %data.reload33 = load volatile i32**, i32*** %data.reg2mem
  %68 = load i32*, i32** %data.reload33, align 8, !dbg !60
  %n.reload25 = load volatile i32*, i32** %n.reg2mem
  %69 = load i32, i32* %n.reload25, align 4, !dbg !61
  call void @pancake_sort(i32* %68, i32 %69), !dbg !62
  %data.reload32 = load volatile i32**, i32*** %data.reg2mem
  %70 = load i32*, i32** %data.reload32, align 8, !dbg !63
  %arrayidx8 = getelementptr inbounds i32, i32* %70, i64 0, !dbg !63
  %71 = load i32, i32* %arrayidx8, align 4, !dbg !63
  store i32 %71, i32* @result, align 4, !dbg !64
  %data.reload31 = load volatile i32**, i32*** %data.reg2mem
  %72 = load i32*, i32** %data.reload31, align 8, !dbg !65
  %73 = bitcast i32* %72 to i8*, !dbg !65
  call void @free(i8* %73), !dbg !66
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !67
  %retval.reload18 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload18, align 4, !dbg !68
  %74 = load i32, i32* @x
  %75 = load i32, i32* @y
  %76 = add i32 %74, 528561620
  %77 = sub i32 %76, 1
  %78 = sub i32 %77, 528561620
  %79 = sub i32 %74, 1
  %80 = mul i32 %74, %78
  %81 = urem i32 %80, 2
  %82 = icmp eq i32 %81, 0
  %83 = icmp slt i32 %75, 10
  %84 = and i1 %82, %83
  %85 = xor i1 %82, %83
  %86 = or i1 %84, %85
  %87 = or i1 %82, %83
  %88 = select i1 %86, i32 354332702, i32 -350102190
  store i32 %88, i32* %switchVar
  br label %loopEnd

originalBBpart212:                                ; preds = %loopEntry
  store i32 -841023825, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload17 = load volatile i32*, i32** %retval.reg2mem
  %89 = load i32, i32* %retval.reload17, align 4, !dbg !69
  ret i32 %89, !dbg !69

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %dataalteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !70, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !76, metadata !DIExpression()), !dbg !24
  %90 = load i32, i32* %argc.addralteredBB, align 4, !dbg !25
  %cmpalteredBB = icmp sle i32 %90, 1, !dbg !27
  store i32 1797389457, i32* %switchVar
  br label %loopEnd

originalBB10alteredBB:                            ; preds = %loopEntry
  %data.reload30 = load volatile i32**, i32*** %data.reg2mem
  %91 = load i32*, i32** %data.reload30, align 8, !dbg !60
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %92 = load i32, i32* %n.reload, align 4, !dbg !61
  call void @pancake_sort(i32* %91, i32 %92), !dbg !62
  %data.reload29 = load volatile i32**, i32*** %data.reg2mem
  %93 = load i32*, i32** %data.reload29, align 8, !dbg !63
  %arrayidx8alteredBB = getelementptr inbounds i32, i32* %93, i64 0, !dbg !63
  %94 = load i32, i32* %arrayidx8alteredBB, align 4, !dbg !63
  store i32 %94, i32* @result, align 4, !dbg !64
  %data.reload = load volatile i32**, i32*** %data.reg2mem
  %95 = load i32*, i32** %data.reload, align 8, !dbg !65
  %96 = bitcast i32* %95 to i8*, !dbg !65
  call void @free(i8* %96), !dbg !66
  %call9alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !67
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload, align 4, !dbg !68
  store i32 -485630777, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB10alteredBB, %originalBBalteredBB, %originalBBpart212, %originalBB10, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal void @pancake_sort(i32* %arr, i32 %n) #0 !dbg !77 {
entry:
  %cmp2.reg2mem = alloca i1
  %cmp1.reg2mem = alloca i1
  %max_idx.reg2mem = alloca i32*
  %curr_size.reg2mem = alloca i32*
  %arr.addr.reg2mem = alloca i32**
  %.reg2mem26 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = sub i32 %0, 176592162
  %3 = sub i32 %2, 1
  %4 = add i32 %3, 176592162
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem26
  %switchVar = alloca i32
  store i32 1012152233, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar25 = load i32, i32* %switchVar
  switch i32 %switchVar25, label %switchDefault [
    i32 1012152233, label %first
    i32 -1820298537, label %originalBB
    i32 1874843240, label %originalBBpart2
    i32 -120069400, label %for.cond
    i32 512677210, label %for.body
    i32 954966094, label %originalBB6
    i32 1718575130, label %originalBBpart215
    i32 1836955237, label %if.then
    i32 -1788963749, label %if.end
    i32 -1515407425, label %originalBB17
    i32 -664224544, label %originalBBpart219
    i32 -1278309731, label %if.then3
    i32 1949712472, label %originalBB21
    i32 -1810191618, label %originalBBpart223
    i32 1921288441, label %if.end4
    i32 -44753984, label %for.inc
    i32 1936597794, label %for.end
    i32 -466690518, label %originalBBalteredBB
    i32 -424583368, label %originalBB6alteredBB
    i32 439054678, label %originalBB17alteredBB
    i32 -1500295737, label %originalBB21alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload27 = load volatile i1, i1* %.reg2mem26
  %10 = and i1 %.reload, %.reload27
  %11 = xor i1 %.reload, %.reload27
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload27
  %14 = select i1 %12, i32 -1820298537, i32 -466690518
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %arr.addr = alloca i32*, align 8
  store i32** %arr.addr, i32*** %arr.addr.reg2mem
  %n.addr = alloca i32, align 4
  %curr_size = alloca i32, align 4
  store i32* %curr_size, i32** %curr_size.reg2mem
  %max_idx = alloca i32, align 4
  store i32* %max_idx, i32** %max_idx.reg2mem
  %arr.addr.reload32 = load volatile i32**, i32*** %arr.addr.reg2mem
  store i32* %arr, i32** %arr.addr.reload32, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !80, metadata !DIExpression()), !dbg !81
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !82, metadata !DIExpression()), !dbg !83
  call void @llvm.dbg.declare(metadata i32* %curr_size, metadata !84, metadata !DIExpression()), !dbg !86
  %15 = load i32, i32* %n.addr, align 4, !dbg !87
  %curr_size.reload40 = load volatile i32*, i32** %curr_size.reg2mem
  store i32 %15, i32* %curr_size.reload40, align 4, !dbg !86
  %16 = load i32, i32* @x.1
  %17 = load i32, i32* @y.2
  %18 = sub i32 0, 1
  %19 = add i32 %16, %18
  %20 = sub i32 %16, 1
  %21 = mul i32 %16, %19
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %17, 10
  %25 = xor i1 %23, true
  %26 = xor i1 %24, true
  %27 = xor i1 false, true
  %28 = and i1 %25, false
  %29 = and i1 %23, %27
  %30 = and i1 %26, false
  %31 = and i1 %24, %27
  %32 = or i1 %28, %29
  %33 = or i1 %30, %31
  %34 = xor i1 %32, %33
  %35 = or i1 %25, %26
  %36 = xor i1 %35, true
  %37 = or i1 false, %27
  %38 = and i1 %36, %37
  %39 = or i1 %34, %38
  %40 = or i1 %23, %24
  %41 = select i1 %39, i32 1874843240, i32 -466690518
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -120069400, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %curr_size.reload39 = load volatile i32*, i32** %curr_size.reg2mem
  %42 = load i32, i32* %curr_size.reload39, align 4, !dbg !88
  %cmp = icmp sgt i32 %42, 1, !dbg !90
  %43 = select i1 %cmp, i32 512677210, i32 1936597794
  store i32 %43, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %max_idx, metadata !91, metadata !DIExpression()), !dbg !93
  %44 = load i32, i32* @x.1
  %45 = load i32, i32* @y.2
  %46 = sub i32 %44, -1622808963
  %47 = sub i32 %46, 1
  %48 = add i32 %47, -1622808963
  %49 = sub i32 %44, 1
  %50 = mul i32 %44, %48
  %51 = urem i32 %50, 2
  %52 = icmp eq i32 %51, 0
  %53 = icmp slt i32 %45, 10
  %54 = xor i1 %52, true
  %55 = xor i1 %53, true
  %56 = xor i1 true, true
  %57 = and i1 %54, true
  %58 = and i1 %52, %56
  %59 = and i1 %55, true
  %60 = and i1 %53, %56
  %61 = or i1 %57, %58
  %62 = or i1 %59, %60
  %63 = xor i1 %61, %62
  %64 = or i1 %54, %55
  %65 = xor i1 %64, true
  %66 = or i1 true, %56
  %67 = and i1 %65, %66
  %68 = or i1 %63, %67
  %69 = or i1 %52, %53
  %70 = select i1 %68, i32 954966094, i32 -424583368
  store i32 %70, i32* %switchVar
  br label %loopEnd

originalBB6:                                      ; preds = %loopEntry
  %arr.addr.reload31 = load volatile i32**, i32*** %arr.addr.reg2mem
  %71 = load i32*, i32** %arr.addr.reload31, align 8, !dbg !94
  %curr_size.reload38 = load volatile i32*, i32** %curr_size.reg2mem
  %72 = load i32, i32* %curr_size.reload38, align 4, !dbg !95
  %call = call i32 @max_index(i32* %71, i32 %72), !dbg !96
  %max_idx.reload47 = load volatile i32*, i32** %max_idx.reg2mem
  store i32 %call, i32* %max_idx.reload47, align 4, !dbg !93
  %max_idx.reload46 = load volatile i32*, i32** %max_idx.reg2mem
  %73 = load i32, i32* %max_idx.reload46, align 4, !dbg !97
  %curr_size.reload37 = load volatile i32*, i32** %curr_size.reg2mem
  %74 = load i32, i32* %curr_size.reload37, align 4, !dbg !99
  %75 = add i32 %74, -732818475
  %76 = sub i32 %75, 1
  %77 = sub i32 %76, -732818475
  %sub = sub nsw i32 %74, 1, !dbg !100
  %cmp1 = icmp eq i32 %73, %77, !dbg !101
  store i1 %cmp1, i1* %cmp1.reg2mem
  %78 = load i32, i32* @x.1
  %79 = load i32, i32* @y.2
  %80 = sub i32 %78, 1298477172
  %81 = sub i32 %80, 1
  %82 = add i32 %81, 1298477172
  %83 = sub i32 %78, 1
  %84 = mul i32 %78, %82
  %85 = urem i32 %84, 2
  %86 = icmp eq i32 %85, 0
  %87 = icmp slt i32 %79, 10
  %88 = and i1 %86, %87
  %89 = xor i1 %86, %87
  %90 = or i1 %88, %89
  %91 = or i1 %86, %87
  %92 = select i1 %90, i32 1718575130, i32 -424583368
  store i32 %92, i32* %switchVar
  br label %loopEnd

originalBBpart215:                                ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %93 = select i1 %cmp1.reload, i32 1836955237, i32 -1788963749
  store i32 %93, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 -44753984, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %94 = load i32, i32* @x.1
  %95 = load i32, i32* @y.2
  %96 = add i32 %94, -1868540147
  %97 = sub i32 %96, 1
  %98 = sub i32 %97, -1868540147
  %99 = sub i32 %94, 1
  %100 = mul i32 %94, %98
  %101 = urem i32 %100, 2
  %102 = icmp eq i32 %101, 0
  %103 = icmp slt i32 %95, 10
  %104 = and i1 %102, %103
  %105 = xor i1 %102, %103
  %106 = or i1 %104, %105
  %107 = or i1 %102, %103
  %108 = select i1 %106, i32 -1515407425, i32 439054678
  store i32 %108, i32* %switchVar
  br label %loopEnd

originalBB17:                                     ; preds = %loopEntry
  %max_idx.reload45 = load volatile i32*, i32** %max_idx.reg2mem
  %109 = load i32, i32* %max_idx.reload45, align 4, !dbg !102
  %cmp2 = icmp sgt i32 %109, 0, !dbg !104
  store i1 %cmp2, i1* %cmp2.reg2mem
  %110 = load i32, i32* @x.1
  %111 = load i32, i32* @y.2
  %112 = sub i32 %110, 222345647
  %113 = sub i32 %112, 1
  %114 = add i32 %113, 222345647
  %115 = sub i32 %110, 1
  %116 = mul i32 %110, %114
  %117 = urem i32 %116, 2
  %118 = icmp eq i32 %117, 0
  %119 = icmp slt i32 %111, 10
  %120 = xor i1 %118, true
  %121 = xor i1 %119, true
  %122 = xor i1 false, true
  %123 = and i1 %120, false
  %124 = and i1 %118, %122
  %125 = and i1 %121, false
  %126 = and i1 %119, %122
  %127 = or i1 %123, %124
  %128 = or i1 %125, %126
  %129 = xor i1 %127, %128
  %130 = or i1 %120, %121
  %131 = xor i1 %130, true
  %132 = or i1 false, %122
  %133 = and i1 %131, %132
  %134 = or i1 %129, %133
  %135 = or i1 %118, %119
  %136 = select i1 %134, i32 -664224544, i32 439054678
  store i32 %136, i32* %switchVar
  br label %loopEnd

originalBBpart219:                                ; preds = %loopEntry
  %cmp2.reload = load volatile i1, i1* %cmp2.reg2mem
  %137 = select i1 %cmp2.reload, i32 -1278309731, i32 1921288441
  store i32 %137, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %138 = load i32, i32* @x.1
  %139 = load i32, i32* @y.2
  %140 = add i32 %138, 1416170201
  %141 = sub i32 %140, 1
  %142 = sub i32 %141, 1416170201
  %143 = sub i32 %138, 1
  %144 = mul i32 %138, %142
  %145 = urem i32 %144, 2
  %146 = icmp eq i32 %145, 0
  %147 = icmp slt i32 %139, 10
  %148 = and i1 %146, %147
  %149 = xor i1 %146, %147
  %150 = or i1 %148, %149
  %151 = or i1 %146, %147
  %152 = select i1 %150, i32 1949712472, i32 -1500295737
  store i32 %152, i32* %switchVar
  br label %loopEnd

originalBB21:                                     ; preds = %loopEntry
  %arr.addr.reload30 = load volatile i32**, i32*** %arr.addr.reg2mem
  %153 = load i32*, i32** %arr.addr.reload30, align 8, !dbg !105
  %max_idx.reload44 = load volatile i32*, i32** %max_idx.reg2mem
  %154 = load i32, i32* %max_idx.reload44, align 4, !dbg !107
  call void @flip(i32* %153, i32 %154), !dbg !108
  %155 = load i32, i32* @x.1
  %156 = load i32, i32* @y.2
  %157 = sub i32 %155, -2079099191
  %158 = sub i32 %157, 1
  %159 = add i32 %158, -2079099191
  %160 = sub i32 %155, 1
  %161 = mul i32 %155, %159
  %162 = urem i32 %161, 2
  %163 = icmp eq i32 %162, 0
  %164 = icmp slt i32 %156, 10
  %165 = xor i1 %163, true
  %166 = xor i1 %164, true
  %167 = xor i1 true, true
  %168 = and i1 %165, true
  %169 = and i1 %163, %167
  %170 = and i1 %166, true
  %171 = and i1 %164, %167
  %172 = or i1 %168, %169
  %173 = or i1 %170, %171
  %174 = xor i1 %172, %173
  %175 = or i1 %165, %166
  %176 = xor i1 %175, true
  %177 = or i1 true, %167
  %178 = and i1 %176, %177
  %179 = or i1 %174, %178
  %180 = or i1 %163, %164
  %181 = select i1 %179, i32 -1810191618, i32 -1500295737
  store i32 %181, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  store i32 1921288441, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  %arr.addr.reload29 = load volatile i32**, i32*** %arr.addr.reg2mem
  %182 = load i32*, i32** %arr.addr.reload29, align 8, !dbg !109
  %curr_size.reload36 = load volatile i32*, i32** %curr_size.reg2mem
  %183 = load i32, i32* %curr_size.reload36, align 4, !dbg !110
  %184 = add i32 %183, -2025706373
  %185 = sub i32 %184, 1
  %186 = sub i32 %185, -2025706373
  %sub5 = sub nsw i32 %183, 1, !dbg !111
  call void @flip(i32* %182, i32 %186), !dbg !112
  store i32 -44753984, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %curr_size.reload35 = load volatile i32*, i32** %curr_size.reg2mem
  %187 = load i32, i32* %curr_size.reload35, align 4, !dbg !113
  %188 = sub i32 0, -1
  %189 = sub i32 %187, %188
  %dec = add nsw i32 %187, -1, !dbg !113
  %curr_size.reload34 = load volatile i32*, i32** %curr_size.reg2mem
  store i32 %189, i32* %curr_size.reload34, align 4, !dbg !113
  store i32 -120069400, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  ret void, !dbg !114

originalBBalteredBB:                              ; preds = %loopEntry
  %arr.addralteredBB = alloca i32*, align 8
  %n.addralteredBB = alloca i32, align 4
  %curr_sizealteredBB = alloca i32, align 4
  %max_idxalteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !115, metadata !DIExpression()), !dbg !81
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !121, metadata !DIExpression()), !dbg !83
  call void @llvm.dbg.declare(metadata i32* %curr_sizealteredBB, metadata !122, metadata !DIExpression()), !dbg !86
  %190 = load i32, i32* %n.addralteredBB, align 4, !dbg !87
  store i32 %190, i32* %curr_sizealteredBB, align 4, !dbg !86
  store i32 -1820298537, i32* %switchVar
  br label %loopEnd

originalBB6alteredBB:                             ; preds = %loopEntry
  %arr.addr.reload28 = load volatile i32**, i32*** %arr.addr.reg2mem
  %191 = load i32*, i32** %arr.addr.reload28, align 8, !dbg !94
  %curr_size.reload33 = load volatile i32*, i32** %curr_size.reg2mem
  %192 = load i32, i32* %curr_size.reload33, align 4, !dbg !95
  %callalteredBB = call i32 @max_index(i32* %191, i32 %192), !dbg !96
  %max_idx.reload43 = load volatile i32*, i32** %max_idx.reg2mem
  store i32 %callalteredBB, i32* %max_idx.reload43, align 4, !dbg !93
  %max_idx.reload42 = load volatile i32*, i32** %max_idx.reg2mem
  %193 = load i32, i32* %max_idx.reload42, align 4, !dbg !97
  %curr_size.reload = load volatile i32*, i32** %curr_size.reg2mem
  %194 = load i32, i32* %curr_size.reload, align 4, !dbg !99
  %_ = shl i32 %194, 1
  %_7 = shl i32 %194, 1
  %195 = add i32 %194, 1509276645
  %196 = sub i32 %195, 1
  %197 = sub i32 %196, 1509276645
  %_8 = sub i32 %194, 1
  %gen = mul i32 %197, 1
  %_9 = shl i32 %194, 1
  %198 = add i32 %194, 1672919801
  %199 = sub i32 %198, 1
  %200 = sub i32 %199, 1672919801
  %_10 = sub i32 %194, 1
  %gen11 = mul i32 %200, 1
  %201 = sub i32 0, 1918620101
  %202 = sub i32 %201, %194
  %203 = add i32 %202, 1918620101
  %_12 = sub i32 0, %194
  %204 = sub i32 0, 1
  %205 = sub i32 %203, %204
  %gen13 = add i32 %203, 1
  %206 = sub i32 %194, 1861908482
  %207 = sub i32 %206, 1
  %208 = add i32 %207, 1861908482
  %subalteredBB = sub nsw i32 %194, 1, !dbg !100
  %cmp1alteredBB = icmp eq i32 %193, %208, !dbg !101
  store i32 954966094, i32* %switchVar
  br label %loopEnd

originalBB17alteredBB:                            ; preds = %loopEntry
  %max_idx.reload41 = load volatile i32*, i32** %max_idx.reg2mem
  %209 = load i32, i32* %max_idx.reload41, align 4, !dbg !102
  %cmp2alteredBB = icmp sgt i32 %209, 0, !dbg !104
  store i32 -1515407425, i32* %switchVar
  br label %loopEnd

originalBB21alteredBB:                            ; preds = %loopEntry
  %arr.addr.reload = load volatile i32**, i32*** %arr.addr.reg2mem
  %210 = load i32*, i32** %arr.addr.reload, align 8, !dbg !105
  %max_idx.reload = load volatile i32*, i32** %max_idx.reg2mem
  %211 = load i32, i32* %max_idx.reload, align 4, !dbg !107
  call void @flip(i32* %210, i32 %211), !dbg !108
  store i32 1949712472, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB21alteredBB, %originalBB17alteredBB, %originalBB6alteredBB, %originalBBalteredBB, %for.inc, %if.end4, %originalBBpart223, %originalBB21, %if.then3, %originalBBpart219, %originalBB17, %if.end, %if.then, %originalBBpart215, %originalBB6, %for.body, %for.cond, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @max_index(i32* %arr, i32 %n) #0 !dbg !124 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %idx = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !127, metadata !DIExpression()), !dbg !128
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !129, metadata !DIExpression()), !dbg !130
  call void @llvm.dbg.declare(metadata i32* %idx, metadata !131, metadata !DIExpression()), !dbg !132
  store i32 0, i32* %idx, align 4, !dbg !132
  call void @llvm.dbg.declare(metadata i32* %i, metadata !133, metadata !DIExpression()), !dbg !135
  store i32 1, i32* %i, align 4, !dbg !135
  %switchVar = alloca i32
  store i32 1745514047, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar8 = load i32, i32* %switchVar
  switch i32 %switchVar8, label %switchDefault [
    i32 1745514047, label %for.cond
    i32 -1797990328, label %for.body
    i32 -1503028989, label %if.then
    i32 -2136061558, label %if.end
    i32 2111072281, label %for.inc
    i32 -1902059818, label %originalBB
    i32 852921227, label %originalBBpart2
    i32 945210642, label %for.end
    i32 -1880058534, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %0 = load i32, i32* %i, align 4, !dbg !136
  %1 = load i32, i32* %n.addr, align 4, !dbg !138
  %cmp = icmp slt i32 %0, %1, !dbg !139
  %2 = select i1 %cmp, i32 -1797990328, i32 945210642
  store i32 %2, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !140
  %4 = load i32, i32* %i, align 4, !dbg !143
  %idxprom = sext i32 %4 to i64, !dbg !140
  %arrayidx = getelementptr inbounds i32, i32* %3, i64 %idxprom, !dbg !140
  %5 = load i32, i32* %arrayidx, align 4, !dbg !140
  %6 = load i32*, i32** %arr.addr, align 8, !dbg !144
  %7 = load i32, i32* %idx, align 4, !dbg !145
  %idxprom1 = sext i32 %7 to i64, !dbg !144
  %arrayidx2 = getelementptr inbounds i32, i32* %6, i64 %idxprom1, !dbg !144
  %8 = load i32, i32* %arrayidx2, align 4, !dbg !144
  %cmp3 = icmp sgt i32 %5, %8, !dbg !146
  %9 = select i1 %cmp3, i32 -1503028989, i32 -2136061558
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %10 = load i32, i32* %i, align 4, !dbg !147
  store i32 %10, i32* %idx, align 4, !dbg !148
  store i32 -2136061558, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 2111072281, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %11 = load i32, i32* @x.3
  %12 = load i32, i32* @y.4
  %13 = add i32 %11, -1945315660
  %14 = sub i32 %13, 1
  %15 = sub i32 %14, -1945315660
  %16 = sub i32 %11, 1
  %17 = mul i32 %11, %15
  %18 = urem i32 %17, 2
  %19 = icmp eq i32 %18, 0
  %20 = icmp slt i32 %12, 10
  %21 = and i1 %19, %20
  %22 = xor i1 %19, %20
  %23 = or i1 %21, %22
  %24 = or i1 %19, %20
  %25 = select i1 %23, i32 -1902059818, i32 -1880058534
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %26 = load i32, i32* %i, align 4, !dbg !149
  %27 = sub i32 %26, 76753745
  %28 = add i32 %27, 1
  %29 = add i32 %28, 76753745
  %inc = add nsw i32 %26, 1, !dbg !149
  store i32 %29, i32* %i, align 4, !dbg !149
  %30 = load i32, i32* @x.3
  %31 = load i32, i32* @y.4
  %32 = sub i32 %30, 472487213
  %33 = sub i32 %32, 1
  %34 = add i32 %33, 472487213
  %35 = sub i32 %30, 1
  %36 = mul i32 %30, %34
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %31, 10
  %40 = xor i1 %38, true
  %41 = xor i1 %39, true
  %42 = xor i1 false, true
  %43 = and i1 %40, false
  %44 = and i1 %38, %42
  %45 = and i1 %41, false
  %46 = and i1 %39, %42
  %47 = or i1 %43, %44
  %48 = or i1 %45, %46
  %49 = xor i1 %47, %48
  %50 = or i1 %40, %41
  %51 = xor i1 %50, true
  %52 = or i1 false, %42
  %53 = and i1 %51, %52
  %54 = or i1 %49, %53
  %55 = or i1 %38, %39
  %56 = select i1 %54, i32 852921227, i32 -1880058534
  store i32 %56, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1745514047, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %57 = load i32, i32* %idx, align 4, !dbg !150
  ret i32 %57, !dbg !151

originalBBalteredBB:                              ; preds = %loopEntry
  %58 = load i32, i32* %i, align 4, !dbg !149
  %_ = shl i32 %58, 1
  %59 = sub i32 0, %58
  %60 = add i32 0, %59
  %_4 = sub i32 0, %58
  %61 = sub i32 0, %60
  %62 = sub i32 0, 1
  %63 = add i32 %61, %62
  %64 = sub i32 0, %63
  %gen = add i32 %60, 1
  %65 = add i32 0, -819995582
  %66 = sub i32 %65, %58
  %67 = sub i32 %66, -819995582
  %_5 = sub i32 0, %58
  %68 = sub i32 %67, 108306377
  %69 = add i32 %68, 1
  %70 = add i32 %69, 108306377
  %gen6 = add i32 %67, 1
  %_7 = shl i32 %58, 1
  %71 = add i32 %58, 1815322078
  %72 = add i32 %71, 1
  %73 = sub i32 %72, 1815322078
  %incalteredBB = add nsw i32 %58, 1, !dbg !149
  store i32 %73, i32* %i, align 4, !dbg !149
  store i32 -1902059818, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBBpart2, %originalBB, %for.inc, %if.end, %if.then, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define internal void @flip(i32* %arr, i32 %k) #0 !dbg !152 {
entry:
  %arr.addr = alloca i32*, align 8
  %k.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %tmp = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !153, metadata !DIExpression()), !dbg !154
  store i32 %k, i32* %k.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addr, metadata !155, metadata !DIExpression()), !dbg !156
  call void @llvm.dbg.declare(metadata i32* %i, metadata !157, metadata !DIExpression()), !dbg !158
  store i32 0, i32* %i, align 4, !dbg !158
  %switchVar = alloca i32
  store i32 -1406857852, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 -1406857852, label %while.cond
    i32 915860415, label %while.body
    i32 -268353936, label %while.end
    i32 296316476, label %originalBB
    i32 1456836078, label %originalBBpart2
    i32 586664249, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32, i32* %i, align 4, !dbg !159
  %1 = load i32, i32* %k.addr, align 4, !dbg !160
  %cmp = icmp slt i32 %0, %1, !dbg !161
  %2 = select i1 %cmp, i32 915860415, i32 -268353936
  store i32 %2, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !162, metadata !DIExpression()), !dbg !164
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !165
  %4 = load i32, i32* %i, align 4, !dbg !166
  %idxprom = sext i32 %4 to i64, !dbg !165
  %arrayidx = getelementptr inbounds i32, i32* %3, i64 %idxprom, !dbg !165
  %5 = load i32, i32* %arrayidx, align 4, !dbg !165
  store i32 %5, i32* %tmp, align 4, !dbg !164
  %6 = load i32*, i32** %arr.addr, align 8, !dbg !167
  %7 = load i32, i32* %k.addr, align 4, !dbg !168
  %idxprom1 = sext i32 %7 to i64, !dbg !167
  %arrayidx2 = getelementptr inbounds i32, i32* %6, i64 %idxprom1, !dbg !167
  %8 = load i32, i32* %arrayidx2, align 4, !dbg !167
  %9 = load i32*, i32** %arr.addr, align 8, !dbg !169
  %10 = load i32, i32* %i, align 4, !dbg !170
  %idxprom3 = sext i32 %10 to i64, !dbg !169
  %arrayidx4 = getelementptr inbounds i32, i32* %9, i64 %idxprom3, !dbg !169
  store i32 %8, i32* %arrayidx4, align 4, !dbg !171
  %11 = load i32, i32* %tmp, align 4, !dbg !172
  %12 = load i32*, i32** %arr.addr, align 8, !dbg !173
  %13 = load i32, i32* %k.addr, align 4, !dbg !174
  %idxprom5 = sext i32 %13 to i64, !dbg !173
  %arrayidx6 = getelementptr inbounds i32, i32* %12, i64 %idxprom5, !dbg !173
  store i32 %11, i32* %arrayidx6, align 4, !dbg !175
  %14 = load i32, i32* %i, align 4, !dbg !176
  %15 = sub i32 0, 1
  %16 = sub i32 %14, %15
  %inc = add nsw i32 %14, 1, !dbg !176
  store i32 %16, i32* %i, align 4, !dbg !176
  %17 = load i32, i32* %k.addr, align 4, !dbg !177
  %18 = sub i32 0, %17
  %19 = sub i32 0, -1
  %20 = add i32 %18, %19
  %21 = sub i32 0, %20
  %dec = add nsw i32 %17, -1, !dbg !177
  store i32 %21, i32* %k.addr, align 4, !dbg !177
  store i32 -1406857852, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %22 = load i32, i32* @x.5
  %23 = load i32, i32* @y.6
  %24 = add i32 %22, -602603372
  %25 = sub i32 %24, 1
  %26 = sub i32 %25, -602603372
  %27 = sub i32 %22, 1
  %28 = mul i32 %22, %26
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %23, 10
  %32 = xor i1 %30, true
  %33 = xor i1 %31, true
  %34 = xor i1 false, true
  %35 = and i1 %32, false
  %36 = and i1 %30, %34
  %37 = and i1 %33, false
  %38 = and i1 %31, %34
  %39 = or i1 %35, %36
  %40 = or i1 %37, %38
  %41 = xor i1 %39, %40
  %42 = or i1 %32, %33
  %43 = xor i1 %42, true
  %44 = or i1 false, %34
  %45 = and i1 %43, %44
  %46 = or i1 %41, %45
  %47 = or i1 %30, %31
  %48 = select i1 %46, i32 296316476, i32 586664249
  store i32 %48, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %49 = load i32, i32* @x.5
  %50 = load i32, i32* @y.6
  %51 = sub i32 0, 1
  %52 = add i32 %49, %51
  %53 = sub i32 %49, 1
  %54 = mul i32 %49, %52
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %50, 10
  %58 = xor i1 %56, true
  %59 = xor i1 %57, true
  %60 = xor i1 false, true
  %61 = and i1 %58, false
  %62 = and i1 %56, %60
  %63 = and i1 %59, false
  %64 = and i1 %57, %60
  %65 = or i1 %61, %62
  %66 = or i1 %63, %64
  %67 = xor i1 %65, %66
  %68 = or i1 %58, %59
  %69 = xor i1 %68, true
  %70 = or i1 false, %60
  %71 = and i1 %69, %70
  %72 = or i1 %67, %71
  %73 = or i1 %56, %57
  %74 = select i1 %72, i32 1456836078, i32 586664249
  store i32 %74, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  ret void, !dbg !178

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 296316476, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBB, %while.end, %while.body, %while.cond, %switchDefault
  br label %loopEntry
}

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/pancake_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 59, type: !16, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 59, type: !7)
!22 = !DILocation(line: 59, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 59, type: !18)
!24 = !DILocation(line: 59, column: 26, scope: !15)
!25 = !DILocation(line: 61, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 61, column: 9)
!27 = !DILocation(line: 61, column: 14, scope: !26)
!28 = !DILocation(line: 62, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !10, line: 61, column: 20)
!30 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 65, type: !7)
!31 = !DILocation(line: 65, column: 9, scope: !15)
!32 = !DILocation(line: 65, column: 13, scope: !15)
!33 = !DILocation(line: 65, column: 18, scope: !15)
!34 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 68, type: !6)
!35 = !DILocation(line: 68, column: 10, scope: !15)
!36 = !DILocation(line: 68, column: 46, scope: !15)
!37 = !DILocation(line: 68, column: 31, scope: !15)
!38 = !DILocation(line: 68, column: 48, scope: !15)
!39 = !DILocation(line: 68, column: 24, scope: !15)
!40 = !DILocation(line: 68, column: 17, scope: !15)
!41 = !DILocation(line: 69, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !15, file: !10, line: 69, column: 9)
!43 = !DILocation(line: 69, column: 16, scope: !42)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 72, type: !7)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 72, column: 5)
!46 = !DILocation(line: 72, column: 14, scope: !45)
!47 = !DILocation(line: 72, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !10, line: 72, column: 5)
!49 = !DILocation(line: 72, column: 25, scope: !48)
!50 = !DILocation(line: 72, column: 23, scope: !48)
!51 = !DILocation(line: 73, column: 24, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !10, line: 72, column: 33)
!53 = !DILocation(line: 73, column: 29, scope: !52)
!54 = !DILocation(line: 73, column: 31, scope: !52)
!55 = !DILocation(line: 73, column: 19, scope: !52)
!56 = !DILocation(line: 73, column: 9, scope: !52)
!57 = !DILocation(line: 73, column: 14, scope: !52)
!58 = !DILocation(line: 73, column: 17, scope: !52)
!59 = !DILocation(line: 72, column: 28, scope: !48)
!60 = !DILocation(line: 77, column: 18, scope: !15)
!61 = !DILocation(line: 77, column: 24, scope: !15)
!62 = !DILocation(line: 77, column: 5, scope: !15)
!63 = !DILocation(line: 80, column: 14, scope: !15)
!64 = !DILocation(line: 80, column: 12, scope: !15)
!65 = !DILocation(line: 82, column: 10, scope: !15)
!66 = !DILocation(line: 82, column: 5, scope: !15)
!67 = !DILocation(line: 84, column: 5, scope: !15)
!68 = !DILocation(line: 85, column: 5, scope: !15)
!69 = !DILocation(line: 86, column: 1, scope: !15)
!70 = !DILocalVariable(name: "argc", arg: 1, scope: !71, file: !10, line: 59, type: !7)
!71 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 59, type: !16, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !72, retainedNodes: !4)
!72 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !73, splitDebugInlining: false, nameTableKind: None)
!73 = !{!74}
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "result", scope: !72, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!76 = !DILocalVariable(name: "argv", arg: 2, scope: !71, file: !10, line: 59, type: !18)
!77 = distinct !DISubprogram(name: "pancake_sort", scope: !10, file: !10, line: 45, type: !78, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!78 = !DISubroutineType(types: !79)
!79 = !{null, !6, !7}
!80 = !DILocalVariable(name: "arr", arg: 1, scope: !77, file: !10, line: 45, type: !6)
!81 = !DILocation(line: 45, column: 31, scope: !77)
!82 = !DILocalVariable(name: "n", arg: 2, scope: !77, file: !10, line: 45, type: !7)
!83 = !DILocation(line: 45, column: 40, scope: !77)
!84 = !DILocalVariable(name: "curr_size", scope: !85, file: !10, line: 47, type: !7)
!85 = distinct !DILexicalBlock(scope: !77, file: !10, line: 47, column: 5)
!86 = !DILocation(line: 47, column: 14, scope: !85)
!87 = !DILocation(line: 47, column: 26, scope: !85)
!88 = !DILocation(line: 47, column: 29, scope: !89)
!89 = distinct !DILexicalBlock(scope: !85, file: !10, line: 47, column: 5)
!90 = !DILocation(line: 47, column: 39, scope: !89)
!91 = !DILocalVariable(name: "max_idx", scope: !92, file: !10, line: 48, type: !7)
!92 = distinct !DILexicalBlock(scope: !89, file: !10, line: 47, column: 57)
!93 = !DILocation(line: 48, column: 13, scope: !92)
!94 = !DILocation(line: 48, column: 33, scope: !92)
!95 = !DILocation(line: 48, column: 38, scope: !92)
!96 = !DILocation(line: 48, column: 23, scope: !92)
!97 = !DILocation(line: 50, column: 13, scope: !98)
!98 = distinct !DILexicalBlock(scope: !92, file: !10, line: 50, column: 13)
!99 = !DILocation(line: 50, column: 24, scope: !98)
!100 = !DILocation(line: 50, column: 34, scope: !98)
!101 = !DILocation(line: 50, column: 21, scope: !98)
!102 = !DILocation(line: 52, column: 13, scope: !103)
!103 = distinct !DILexicalBlock(scope: !92, file: !10, line: 52, column: 13)
!104 = !DILocation(line: 52, column: 21, scope: !103)
!105 = !DILocation(line: 53, column: 18, scope: !106)
!106 = distinct !DILexicalBlock(scope: !103, file: !10, line: 52, column: 26)
!107 = !DILocation(line: 53, column: 23, scope: !106)
!108 = !DILocation(line: 53, column: 13, scope: !106)
!109 = !DILocation(line: 55, column: 14, scope: !92)
!110 = !DILocation(line: 55, column: 19, scope: !92)
!111 = !DILocation(line: 55, column: 29, scope: !92)
!112 = !DILocation(line: 55, column: 9, scope: !92)
!113 = !DILocation(line: 47, column: 44, scope: !89)
!114 = !DILocation(line: 57, column: 1, scope: !77)
!115 = !DILocalVariable(name: "arr", arg: 1, scope: !116, file: !10, line: 45, type: !6)
!116 = distinct !DISubprogram(name: "pancake_sort", scope: !10, file: !10, line: 45, type: !78, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !117, retainedNodes: !4)
!117 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !118, splitDebugInlining: false, nameTableKind: None)
!118 = !{!119}
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(name: "result", scope: !117, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!121 = !DILocalVariable(name: "n", arg: 2, scope: !116, file: !10, line: 45, type: !7)
!122 = !DILocalVariable(name: "curr_size", scope: !123, file: !10, line: 47, type: !7)
!123 = distinct !DILexicalBlock(scope: !116, file: !10, line: 47, column: 5)
!124 = distinct !DISubprogram(name: "max_index", scope: !10, file: !10, line: 35, type: !125, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!125 = !DISubroutineType(types: !126)
!126 = !{!7, !6, !7}
!127 = !DILocalVariable(name: "arr", arg: 1, scope: !124, file: !10, line: 35, type: !6)
!128 = !DILocation(line: 35, column: 27, scope: !124)
!129 = !DILocalVariable(name: "n", arg: 2, scope: !124, file: !10, line: 35, type: !7)
!130 = !DILocation(line: 35, column: 36, scope: !124)
!131 = !DILocalVariable(name: "idx", scope: !124, file: !10, line: 37, type: !7)
!132 = !DILocation(line: 37, column: 9, scope: !124)
!133 = !DILocalVariable(name: "i", scope: !134, file: !10, line: 38, type: !7)
!134 = distinct !DILexicalBlock(scope: !124, file: !10, line: 38, column: 5)
!135 = !DILocation(line: 38, column: 14, scope: !134)
!136 = !DILocation(line: 38, column: 21, scope: !137)
!137 = distinct !DILexicalBlock(scope: !134, file: !10, line: 38, column: 5)
!138 = !DILocation(line: 38, column: 25, scope: !137)
!139 = !DILocation(line: 38, column: 23, scope: !137)
!140 = !DILocation(line: 39, column: 13, scope: !141)
!141 = distinct !DILexicalBlock(scope: !142, file: !10, line: 39, column: 13)
!142 = distinct !DILexicalBlock(scope: !137, file: !10, line: 38, column: 33)
!143 = !DILocation(line: 39, column: 17, scope: !141)
!144 = !DILocation(line: 39, column: 22, scope: !141)
!145 = !DILocation(line: 39, column: 26, scope: !141)
!146 = !DILocation(line: 39, column: 20, scope: !141)
!147 = !DILocation(line: 39, column: 38, scope: !141)
!148 = !DILocation(line: 39, column: 36, scope: !141)
!149 = !DILocation(line: 38, column: 28, scope: !137)
!150 = !DILocation(line: 41, column: 12, scope: !124)
!151 = !DILocation(line: 41, column: 5, scope: !124)
!152 = distinct !DISubprogram(name: "flip", scope: !10, file: !10, line: 22, type: !78, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!153 = !DILocalVariable(name: "arr", arg: 1, scope: !152, file: !10, line: 22, type: !6)
!154 = !DILocation(line: 22, column: 23, scope: !152)
!155 = !DILocalVariable(name: "k", arg: 2, scope: !152, file: !10, line: 22, type: !7)
!156 = !DILocation(line: 22, column: 32, scope: !152)
!157 = !DILocalVariable(name: "i", scope: !152, file: !10, line: 24, type: !7)
!158 = !DILocation(line: 24, column: 9, scope: !152)
!159 = !DILocation(line: 25, column: 12, scope: !152)
!160 = !DILocation(line: 25, column: 16, scope: !152)
!161 = !DILocation(line: 25, column: 14, scope: !152)
!162 = !DILocalVariable(name: "tmp", scope: !163, file: !10, line: 26, type: !7)
!163 = distinct !DILexicalBlock(scope: !152, file: !10, line: 25, column: 19)
!164 = !DILocation(line: 26, column: 13, scope: !163)
!165 = !DILocation(line: 26, column: 23, scope: !163)
!166 = !DILocation(line: 26, column: 27, scope: !163)
!167 = !DILocation(line: 27, column: 23, scope: !163)
!168 = !DILocation(line: 27, column: 27, scope: !163)
!169 = !DILocation(line: 27, column: 9, scope: !163)
!170 = !DILocation(line: 27, column: 13, scope: !163)
!171 = !DILocation(line: 27, column: 21, scope: !163)
!172 = !DILocation(line: 28, column: 23, scope: !163)
!173 = !DILocation(line: 28, column: 9, scope: !163)
!174 = !DILocation(line: 28, column: 13, scope: !163)
!175 = !DILocation(line: 28, column: 21, scope: !163)
!176 = !DILocation(line: 29, column: 9, scope: !163)
!177 = !DILocation(line: 30, column: 9, scope: !163)
!178 = !DILocation(line: 32, column: 1, scope: !152)

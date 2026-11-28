; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @isqrt(i32 %n) #0 !dbg !14 {
entry:
  %.reg2mem6 = alloca i32
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %x = alloca i32, align 4
  %y = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !17, metadata !DIExpression()), !dbg !18
  %0 = load i32, i32* %n.addr, align 4, !dbg !19
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 403538364, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar5 = load i32, i32* %switchVar
  switch i32 %switchVar5, label %switchDefault [
    i32 403538364, label %first
    i32 -1169473039, label %if.then
    i32 562882809, label %if.end
    i32 802633355, label %while.cond
    i32 -55014651, label %while.body
    i32 -1320013606, label %while.end
    i32 1649911949, label %return
    i32 -1355623273, label %originalBB
    i32 861934559, label %originalBBpart2
    i32 76480164, label %originalBBalteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 0, !dbg !21
  %1 = select i1 %cmp, i32 -1169473039, i32 562882809
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !22
  store i32 1649911949, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %x, metadata !23, metadata !DIExpression()), !dbg !24
  %2 = load i32, i32* %n.addr, align 4, !dbg !25
  store i32 %2, i32* %x, align 4, !dbg !24
  call void @llvm.dbg.declare(metadata i32* %y, metadata !26, metadata !DIExpression()), !dbg !27
  %3 = load i32, i32* %x, align 4, !dbg !28
  %4 = sub i32 0, %3
  %5 = sub i32 0, 1
  %6 = add i32 %4, %5
  %7 = sub i32 0, %6
  %add = add nsw i32 %3, 1, !dbg !29
  %div = sdiv i32 %7, 2, !dbg !30
  store i32 %div, i32* %y, align 4, !dbg !27
  store i32 802633355, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %8 = load i32, i32* %y, align 4, !dbg !31
  %9 = load i32, i32* %x, align 4, !dbg !32
  %cmp1 = icmp slt i32 %8, %9, !dbg !33
  %10 = select i1 %cmp1, i32 -55014651, i32 -1320013606
  store i32 %10, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %11 = load i32, i32* %y, align 4, !dbg !34
  store i32 %11, i32* %x, align 4, !dbg !36
  %12 = load i32, i32* %x, align 4, !dbg !37
  %13 = load i32, i32* %n.addr, align 4, !dbg !38
  %14 = load i32, i32* %x, align 4, !dbg !39
  %div2 = sdiv i32 %13, %14, !dbg !40
  %15 = add i32 %12, -1016141010
  %16 = add i32 %15, %div2
  %17 = sub i32 %16, -1016141010
  %add3 = add nsw i32 %12, %div2, !dbg !41
  %div4 = sdiv i32 %17, 2, !dbg !42
  store i32 %div4, i32* %y, align 4, !dbg !43
  store i32 802633355, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %18 = load i32, i32* %x, align 4, !dbg !44
  store i32 %18, i32* %retval, align 4, !dbg !45
  store i32 1649911949, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %19 = load i32, i32* @x
  %20 = load i32, i32* @y
  %21 = sub i32 %19, 582042358
  %22 = sub i32 %21, 1
  %23 = add i32 %22, 582042358
  %24 = sub i32 %19, 1
  %25 = mul i32 %19, %23
  %26 = urem i32 %25, 2
  %27 = icmp eq i32 %26, 0
  %28 = icmp slt i32 %20, 10
  %29 = and i1 %27, %28
  %30 = xor i1 %27, %28
  %31 = or i1 %29, %30
  %32 = or i1 %27, %28
  %33 = select i1 %31, i32 -1355623273, i32 76480164
  store i32 %33, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %34 = load i32, i32* %retval, align 4, !dbg !46
  store i32 %34, i32* %.reg2mem6
  %35 = load i32, i32* @x
  %36 = load i32, i32* @y
  %37 = add i32 %35, -1013221651
  %38 = sub i32 %37, 1
  %39 = sub i32 %38, -1013221651
  %40 = sub i32 %35, 1
  %41 = mul i32 %35, %39
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %36, 10
  %45 = xor i1 %43, true
  %46 = xor i1 %44, true
  %47 = xor i1 true, true
  %48 = and i1 %45, true
  %49 = and i1 %43, %47
  %50 = and i1 %46, true
  %51 = and i1 %44, %47
  %52 = or i1 %48, %49
  %53 = or i1 %50, %51
  %54 = xor i1 %52, %53
  %55 = or i1 %45, %46
  %56 = xor i1 %55, true
  %57 = or i1 true, %47
  %58 = and i1 %56, %57
  %59 = or i1 %54, %58
  %60 = or i1 %43, %44
  %61 = select i1 %59, i32 861934559, i32 76480164
  store i32 %61, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %.reload7 = load volatile i32, i32* %.reg2mem6
  ret i32 %.reload7, !dbg !46

originalBBalteredBB:                              ; preds = %loopEntry
  %62 = load i32, i32* %retval, align 4, !dbg !46
  store i32 -1355623273, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBBalteredBB, %originalBB, %return, %while.end, %while.body, %while.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !47 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  %val = alloca i32, align 4
  %mean = alloca i32, align 4
  %squared_diff_sum = alloca i32, align 4
  %i9 = alloca i32, align 4
  %diff = alloca i32, align 4
  %variance = alloca i32, align 4
  %stddev = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !53, metadata !DIExpression()), !dbg !54
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !55, metadata !DIExpression()), !dbg !56
  %0 = load i32, i32* %argc.addr, align 4, !dbg !57
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1578982330, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar59 = load i32, i32* %switchVar
  switch i32 %switchVar59, label %switchDefault [
    i32 -1578982330, label %first
    i32 -321180502, label %if.then
    i32 -1071090711, label %if.end
    i32 -1142336917, label %if.then1
    i32 -1994519272, label %originalBB
    i32 -1943368772, label %originalBBpart2
    i32 1254797075, label %if.end2
    i32 -24061046, label %for.cond
    i32 1072346253, label %for.body
    i32 201142360, label %originalBB25
    i32 -1226298426, label %originalBBpart248
    i32 -785789753, label %for.inc
    i32 -737461011, label %for.end
    i32 -472009728, label %for.cond10
    i32 967438255, label %for.body13
    i32 1243615554, label %for.inc19
    i32 -709838851, label %for.end21
    i32 526936475, label %originalBB50
    i32 2040944813, label %originalBBpart257
    i32 -1140006819, label %return
    i32 2011896340, label %originalBBalteredBB
    i32 -692843700, label %originalBB25alteredBB
    i32 2011138675, label %originalBB50alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !59
  %1 = select i1 %cmp, i32 -321180502, i32 -1071090711
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !60
  store i32 -1140006819, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !62, metadata !DIExpression()), !dbg !63
  %2 = load i32, i32* %argc.addr, align 4, !dbg !64
  %3 = sub i32 0, 1
  %4 = add i32 %2, %3
  %sub = sub nsw i32 %2, 1, !dbg !65
  store i32 %4, i32* %n, align 4, !dbg !63
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !66, metadata !DIExpression()), !dbg !67
  %5 = load i32, i32* %n, align 4, !dbg !68
  %conv = sext i32 %5 to i64, !dbg !68
  %mul = mul i64 %conv, 4, !dbg !69
  %call = call i8* @malloc(i64 %mul), !dbg !70
  %6 = bitcast i8* %call to i32*, !dbg !71
  store i32* %6, i32** %arr, align 8, !dbg !67
  %7 = load i32*, i32** %arr, align 8, !dbg !72
  %tobool = icmp ne i32* %7, null, !dbg !72
  %8 = select i1 %tobool, i32 1254797075, i32 -1142336917
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %9 = load i32, i32* @x.1
  %10 = load i32, i32* @y.2
  %11 = add i32 %9, -1288871758
  %12 = sub i32 %11, 1
  %13 = sub i32 %12, -1288871758
  %14 = sub i32 %9, 1
  %15 = mul i32 %9, %13
  %16 = urem i32 %15, 2
  %17 = icmp eq i32 %16, 0
  %18 = icmp slt i32 %10, 10
  %19 = and i1 %17, %18
  %20 = xor i1 %17, %18
  %21 = or i1 %19, %20
  %22 = or i1 %17, %18
  %23 = select i1 %21, i32 -1994519272, i32 2011896340
  store i32 %23, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !74
  %24 = load i32, i32* @x.1
  %25 = load i32, i32* @y.2
  %26 = sub i32 %24, 1374168193
  %27 = sub i32 %26, 1
  %28 = add i32 %27, 1374168193
  %29 = sub i32 %24, 1
  %30 = mul i32 %24, %28
  %31 = urem i32 %30, 2
  %32 = icmp eq i32 %31, 0
  %33 = icmp slt i32 %25, 10
  %34 = and i1 %32, %33
  %35 = xor i1 %32, %33
  %36 = or i1 %34, %35
  %37 = or i1 %32, %33
  %38 = select i1 %36, i32 -1943368772, i32 2011896340
  store i32 %38, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1140006819, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !76, metadata !DIExpression()), !dbg !77
  store i32 0, i32* %sum, align 4, !dbg !77
  call void @llvm.dbg.declare(metadata i32* %i, metadata !78, metadata !DIExpression()), !dbg !80
  store i32 0, i32* %i, align 4, !dbg !80
  store i32 -24061046, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %39 = load i32, i32* %i, align 4, !dbg !81
  %40 = load i32, i32* %n, align 4, !dbg !83
  %cmp3 = icmp slt i32 %39, %40, !dbg !84
  %41 = select i1 %cmp3, i32 1072346253, i32 -737461011
  store i32 %41, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %val, metadata !85, metadata !DIExpression()), !dbg !87
  %42 = load i32, i32* @x.1
  %43 = load i32, i32* @y.2
  %44 = add i32 %42, -1528309894
  %45 = sub i32 %44, 1
  %46 = sub i32 %45, -1528309894
  %47 = sub i32 %42, 1
  %48 = mul i32 %42, %46
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %43, 10
  %52 = xor i1 %50, true
  %53 = xor i1 %51, true
  %54 = xor i1 false, true
  %55 = and i1 %52, false
  %56 = and i1 %50, %54
  %57 = and i1 %53, false
  %58 = and i1 %51, %54
  %59 = or i1 %55, %56
  %60 = or i1 %57, %58
  %61 = xor i1 %59, %60
  %62 = or i1 %52, %53
  %63 = xor i1 %62, true
  %64 = or i1 false, %54
  %65 = and i1 %63, %64
  %66 = or i1 %61, %65
  %67 = or i1 %50, %51
  %68 = select i1 %66, i32 201142360, i32 -692843700
  store i32 %68, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  %69 = load i8**, i8*** %argv.addr, align 8, !dbg !88
  %70 = load i32, i32* %i, align 4, !dbg !89
  %71 = sub i32 %70, 98535608
  %72 = add i32 %71, 1
  %73 = add i32 %72, 98535608
  %add = add nsw i32 %70, 1, !dbg !90
  %idxprom = sext i32 %73 to i64, !dbg !88
  %arrayidx = getelementptr inbounds i8*, i8** %69, i64 %idxprom, !dbg !88
  %74 = load i8*, i8** %arrayidx, align 8, !dbg !88
  %call5 = call i32 @atoi(i8* %74), !dbg !91
  store i32 %call5, i32* %val, align 4, !dbg !87
  %75 = load i32, i32* %val, align 4, !dbg !92
  %76 = load i32*, i32** %arr, align 8, !dbg !93
  %77 = load i32, i32* %i, align 4, !dbg !94
  %idxprom6 = sext i32 %77 to i64, !dbg !93
  %arrayidx7 = getelementptr inbounds i32, i32* %76, i64 %idxprom6, !dbg !93
  store i32 %75, i32* %arrayidx7, align 4, !dbg !95
  %78 = load i32, i32* %val, align 4, !dbg !96
  %79 = load i32, i32* %sum, align 4, !dbg !97
  %80 = add i32 %79, 1615488360
  %81 = add i32 %80, %78
  %82 = sub i32 %81, 1615488360
  %add8 = add nsw i32 %79, %78, !dbg !97
  store i32 %82, i32* %sum, align 4, !dbg !97
  %83 = load i32, i32* @x.1
  %84 = load i32, i32* @y.2
  %85 = sub i32 0, 1
  %86 = add i32 %83, %85
  %87 = sub i32 %83, 1
  %88 = mul i32 %83, %86
  %89 = urem i32 %88, 2
  %90 = icmp eq i32 %89, 0
  %91 = icmp slt i32 %84, 10
  %92 = and i1 %90, %91
  %93 = xor i1 %90, %91
  %94 = or i1 %92, %93
  %95 = or i1 %90, %91
  %96 = select i1 %94, i32 -1226298426, i32 -692843700
  store i32 %96, i32* %switchVar
  br label %loopEnd

originalBBpart248:                                ; preds = %loopEntry
  store i32 -785789753, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %97 = load i32, i32* %i, align 4, !dbg !98
  %98 = sub i32 0, %97
  %99 = sub i32 0, 1
  %100 = add i32 %98, %99
  %101 = sub i32 0, %100
  %inc = add nsw i32 %97, 1, !dbg !98
  store i32 %101, i32* %i, align 4, !dbg !98
  store i32 -24061046, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !99, metadata !DIExpression()), !dbg !100
  %102 = load i32, i32* %sum, align 4, !dbg !101
  %103 = load i32, i32* %n, align 4, !dbg !102
  %div = sdiv i32 %102, %103, !dbg !103
  store i32 %div, i32* %mean, align 4, !dbg !100
  call void @llvm.dbg.declare(metadata i32* %squared_diff_sum, metadata !104, metadata !DIExpression()), !dbg !105
  store i32 0, i32* %squared_diff_sum, align 4, !dbg !105
  call void @llvm.dbg.declare(metadata i32* %i9, metadata !106, metadata !DIExpression()), !dbg !108
  store i32 0, i32* %i9, align 4, !dbg !108
  store i32 -472009728, i32* %switchVar
  br label %loopEnd

for.cond10:                                       ; preds = %loopEntry
  %104 = load i32, i32* %i9, align 4, !dbg !109
  %105 = load i32, i32* %n, align 4, !dbg !111
  %cmp11 = icmp slt i32 %104, %105, !dbg !112
  %106 = select i1 %cmp11, i32 967438255, i32 -709838851
  store i32 %106, i32* %switchVar
  br label %loopEnd

for.body13:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !113, metadata !DIExpression()), !dbg !115
  %107 = load i32*, i32** %arr, align 8, !dbg !116
  %108 = load i32, i32* %i9, align 4, !dbg !117
  %idxprom14 = sext i32 %108 to i64, !dbg !116
  %arrayidx15 = getelementptr inbounds i32, i32* %107, i64 %idxprom14, !dbg !116
  %109 = load i32, i32* %arrayidx15, align 4, !dbg !116
  %110 = load i32, i32* %mean, align 4, !dbg !118
  %111 = add i32 %109, 266357010
  %112 = sub i32 %111, %110
  %113 = sub i32 %112, 266357010
  %sub16 = sub nsw i32 %109, %110, !dbg !119
  store i32 %113, i32* %diff, align 4, !dbg !115
  %114 = load i32, i32* %diff, align 4, !dbg !120
  %115 = load i32, i32* %diff, align 4, !dbg !121
  %mul17 = mul nsw i32 %114, %115, !dbg !122
  %116 = load i32, i32* %squared_diff_sum, align 4, !dbg !123
  %117 = sub i32 %116, -1481860102
  %118 = add i32 %117, %mul17
  %119 = add i32 %118, -1481860102
  %add18 = add nsw i32 %116, %mul17, !dbg !123
  store i32 %119, i32* %squared_diff_sum, align 4, !dbg !123
  store i32 1243615554, i32* %switchVar
  br label %loopEnd

for.inc19:                                        ; preds = %loopEntry
  %120 = load i32, i32* %i9, align 4, !dbg !124
  %121 = add i32 %120, -255468389
  %122 = add i32 %121, 1
  %123 = sub i32 %122, -255468389
  %inc20 = add nsw i32 %120, 1, !dbg !124
  store i32 %123, i32* %i9, align 4, !dbg !124
  store i32 -472009728, i32* %switchVar
  br label %loopEnd

for.end21:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %variance, metadata !125, metadata !DIExpression()), !dbg !126
  %124 = load i32, i32* @x.1
  %125 = load i32, i32* @y.2
  %126 = sub i32 0, 1
  %127 = add i32 %124, %126
  %128 = sub i32 %124, 1
  %129 = mul i32 %124, %127
  %130 = urem i32 %129, 2
  %131 = icmp eq i32 %130, 0
  %132 = icmp slt i32 %125, 10
  %133 = xor i1 %131, true
  %134 = xor i1 %132, true
  %135 = xor i1 true, true
  %136 = and i1 %133, true
  %137 = and i1 %131, %135
  %138 = and i1 %134, true
  %139 = and i1 %132, %135
  %140 = or i1 %136, %137
  %141 = or i1 %138, %139
  %142 = xor i1 %140, %141
  %143 = or i1 %133, %134
  %144 = xor i1 %143, true
  %145 = or i1 true, %135
  %146 = and i1 %144, %145
  %147 = or i1 %142, %146
  %148 = or i1 %131, %132
  %149 = select i1 %147, i32 526936475, i32 2011138675
  store i32 %149, i32* %switchVar
  br label %loopEnd

originalBB50:                                     ; preds = %loopEntry
  %150 = load i32, i32* %squared_diff_sum, align 4, !dbg !127
  %151 = load i32, i32* %n, align 4, !dbg !128
  %div22 = sdiv i32 %150, %151, !dbg !129
  store i32 %div22, i32* %variance, align 4, !dbg !126
  call void @llvm.dbg.declare(metadata i32* %stddev, metadata !130, metadata !DIExpression()), !dbg !131
  %152 = load i32, i32* %variance, align 4, !dbg !132
  %call23 = call i32 @isqrt(i32 %152), !dbg !133
  store i32 %call23, i32* %stddev, align 4, !dbg !131
  %153 = load i32, i32* %stddev, align 4, !dbg !134
  store i32 %153, i32* @result, align 4, !dbg !135
  %154 = load i32*, i32** %arr, align 8, !dbg !136
  %155 = bitcast i32* %154 to i8*, !dbg !136
  call void @free(i8* %155), !dbg !137
  %call24 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !138
  store i32 0, i32* %retval, align 4, !dbg !139
  %156 = load i32, i32* @x.1
  %157 = load i32, i32* @y.2
  %158 = sub i32 0, 1
  %159 = add i32 %156, %158
  %160 = sub i32 %156, 1
  %161 = mul i32 %156, %159
  %162 = urem i32 %161, 2
  %163 = icmp eq i32 %162, 0
  %164 = icmp slt i32 %157, 10
  %165 = and i1 %163, %164
  %166 = xor i1 %163, %164
  %167 = or i1 %165, %166
  %168 = or i1 %163, %164
  %169 = select i1 %167, i32 2040944813, i32 2011138675
  store i32 %169, i32* %switchVar
  br label %loopEnd

originalBBpart257:                                ; preds = %loopEntry
  store i32 -1140006819, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %170 = load i32, i32* %retval, align 4, !dbg !140
  ret i32 %170, !dbg !140

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !74
  store i32 -1994519272, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  %171 = load i8**, i8*** %argv.addr, align 8, !dbg !88
  %172 = load i32, i32* %i, align 4, !dbg !89
  %173 = add i32 %172, -1155250933
  %174 = sub i32 %173, 1
  %175 = sub i32 %174, -1155250933
  %_ = sub i32 %172, 1
  %gen = mul i32 %175, 1
  %176 = sub i32 0, 750289847
  %177 = sub i32 %176, %172
  %178 = add i32 %177, 750289847
  %_26 = sub i32 0, %172
  %179 = sub i32 0, %178
  %180 = sub i32 0, 1
  %181 = add i32 %179, %180
  %182 = sub i32 0, %181
  %gen27 = add i32 %178, 1
  %183 = sub i32 %172, -677505353
  %184 = sub i32 %183, 1
  %185 = add i32 %184, -677505353
  %_28 = sub i32 %172, 1
  %gen29 = mul i32 %185, 1
  %_30 = shl i32 %172, 1
  %186 = add i32 %172, 28278265
  %187 = sub i32 %186, 1
  %188 = sub i32 %187, 28278265
  %_31 = sub i32 %172, 1
  %gen32 = mul i32 %188, 1
  %189 = sub i32 0, -1543939395
  %190 = sub i32 %189, %172
  %191 = add i32 %190, -1543939395
  %_33 = sub i32 0, %172
  %192 = sub i32 %191, -704166326
  %193 = add i32 %192, 1
  %194 = add i32 %193, -704166326
  %gen34 = add i32 %191, 1
  %195 = sub i32 0, -2394372
  %196 = sub i32 %195, %172
  %197 = add i32 %196, -2394372
  %_35 = sub i32 0, %172
  %198 = sub i32 %197, 1200715961
  %199 = add i32 %198, 1
  %200 = add i32 %199, 1200715961
  %gen36 = add i32 %197, 1
  %201 = sub i32 0, %172
  %202 = sub i32 0, 1
  %203 = add i32 %201, %202
  %204 = sub i32 0, %203
  %addalteredBB = add nsw i32 %172, 1, !dbg !90
  %idxpromalteredBB = sext i32 %204 to i64, !dbg !88
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %171, i64 %idxpromalteredBB, !dbg !88
  %205 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !88
  %call5alteredBB = call i32 @atoi(i8* %205), !dbg !91
  store i32 %call5alteredBB, i32* %val, align 4, !dbg !87
  %206 = load i32, i32* %val, align 4, !dbg !92
  %207 = load i32*, i32** %arr, align 8, !dbg !93
  %208 = load i32, i32* %i, align 4, !dbg !94
  %idxprom6alteredBB = sext i32 %208 to i64, !dbg !93
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %207, i64 %idxprom6alteredBB, !dbg !93
  store i32 %206, i32* %arrayidx7alteredBB, align 4, !dbg !95
  %209 = load i32, i32* %val, align 4, !dbg !96
  %210 = load i32, i32* %sum, align 4, !dbg !97
  %_37 = shl i32 %210, %209
  %211 = add i32 0, 717442933
  %212 = sub i32 %211, %210
  %213 = sub i32 %212, 717442933
  %_38 = sub i32 0, %210
  %214 = add i32 %213, -33576734
  %215 = add i32 %214, %209
  %216 = sub i32 %215, -33576734
  %gen39 = add i32 %213, %209
  %217 = sub i32 %210, 1790822551
  %218 = sub i32 %217, %209
  %219 = add i32 %218, 1790822551
  %_40 = sub i32 %210, %209
  %gen41 = mul i32 %219, %209
  %220 = add i32 %210, -751921323
  %221 = sub i32 %220, %209
  %222 = sub i32 %221, -751921323
  %_42 = sub i32 %210, %209
  %gen43 = mul i32 %222, %209
  %_44 = shl i32 %210, %209
  %223 = sub i32 0, %210
  %224 = add i32 0, %223
  %_45 = sub i32 0, %210
  %225 = sub i32 %224, 875335842
  %226 = add i32 %225, %209
  %227 = add i32 %226, 875335842
  %gen46 = add i32 %224, %209
  %228 = sub i32 0, %210
  %229 = sub i32 0, %209
  %230 = add i32 %228, %229
  %231 = sub i32 0, %230
  %add8alteredBB = add nsw i32 %210, %209, !dbg !97
  store i32 %231, i32* %sum, align 4, !dbg !97
  store i32 201142360, i32* %switchVar
  br label %loopEnd

originalBB50alteredBB:                            ; preds = %loopEntry
  %232 = load i32, i32* %squared_diff_sum, align 4, !dbg !127
  %233 = load i32, i32* %n, align 4, !dbg !128
  %_51 = shl i32 %232, %233
  %234 = sub i32 0, -646009992
  %235 = sub i32 %234, %232
  %236 = add i32 %235, -646009992
  %_52 = sub i32 0, %232
  %237 = sub i32 0, %233
  %238 = sub i32 %236, %237
  %gen53 = add i32 %236, %233
  %239 = add i32 %232, -149292821
  %240 = sub i32 %239, %233
  %241 = sub i32 %240, -149292821
  %_54 = sub i32 %232, %233
  %gen55 = mul i32 %241, %233
  %div22alteredBB = sdiv i32 %232, %233, !dbg !129
  store i32 %div22alteredBB, i32* %variance, align 4, !dbg !126
  call void @llvm.dbg.declare(metadata !4, metadata !141, metadata !DIExpression()), !dbg !131
  %242 = load i32, i32* %variance, align 4, !dbg !132
  %call23alteredBB = call i32 @isqrt(i32 %242), !dbg !133
  store i32 %call23alteredBB, i32* %stddev, align 4, !dbg !131
  %243 = load i32, i32* %stddev, align 4, !dbg !134
  store i32 %243, i32* @result, align 4, !dbg !135
  %244 = load i32*, i32** %arr, align 8, !dbg !136
  %245 = bitcast i32* %244 to i8*, !dbg !136
  call void @free(i8* %245), !dbg !137
  %call24alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !138
  store i32 0, i32* %retval, align 4, !dbg !139
  store i32 526936475, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB50alteredBB, %originalBB25alteredBB, %originalBBalteredBB, %originalBBpart257, %originalBB50, %for.end21, %for.inc19, %for.body13, %for.cond10, %for.end, %for.inc, %originalBBpart248, %originalBB25, %for.body, %for.cond, %if.end2, %originalBBpart2, %originalBB, %if.then1, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/stddev.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/stddev.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "isqrt", scope: !9, file: !9, line: 26, type: !15, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7}
!17 = !DILocalVariable(name: "n", arg: 1, scope: !14, file: !9, line: 26, type: !7)
!18 = !DILocation(line: 26, column: 15, scope: !14)
!19 = !DILocation(line: 27, column: 9, scope: !20)
!20 = distinct !DILexicalBlock(scope: !14, file: !9, line: 27, column: 9)
!21 = !DILocation(line: 27, column: 11, scope: !20)
!22 = !DILocation(line: 27, column: 17, scope: !20)
!23 = !DILocalVariable(name: "x", scope: !14, file: !9, line: 28, type: !7)
!24 = !DILocation(line: 28, column: 9, scope: !14)
!25 = !DILocation(line: 28, column: 13, scope: !14)
!26 = !DILocalVariable(name: "y", scope: !14, file: !9, line: 29, type: !7)
!27 = !DILocation(line: 29, column: 9, scope: !14)
!28 = !DILocation(line: 29, column: 14, scope: !14)
!29 = !DILocation(line: 29, column: 16, scope: !14)
!30 = !DILocation(line: 29, column: 21, scope: !14)
!31 = !DILocation(line: 30, column: 12, scope: !14)
!32 = !DILocation(line: 30, column: 16, scope: !14)
!33 = !DILocation(line: 30, column: 14, scope: !14)
!34 = !DILocation(line: 31, column: 13, scope: !35)
!35 = distinct !DILexicalBlock(scope: !14, file: !9, line: 30, column: 19)
!36 = !DILocation(line: 31, column: 11, scope: !35)
!37 = !DILocation(line: 32, column: 14, scope: !35)
!38 = !DILocation(line: 32, column: 18, scope: !35)
!39 = !DILocation(line: 32, column: 22, scope: !35)
!40 = !DILocation(line: 32, column: 20, scope: !35)
!41 = !DILocation(line: 32, column: 16, scope: !35)
!42 = !DILocation(line: 32, column: 25, scope: !35)
!43 = !DILocation(line: 32, column: 11, scope: !35)
!44 = !DILocation(line: 34, column: 12, scope: !14)
!45 = !DILocation(line: 34, column: 5, scope: !14)
!46 = !DILocation(line: 35, column: 1, scope: !14)
!47 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 37, type: !48, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!48 = !DISubroutineType(types: !49)
!49 = !{!7, !7, !50}
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!52 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!53 = !DILocalVariable(name: "argc", arg: 1, scope: !47, file: !9, line: 37, type: !7)
!54 = !DILocation(line: 37, column: 14, scope: !47)
!55 = !DILocalVariable(name: "argv", arg: 2, scope: !47, file: !9, line: 37, type: !50)
!56 = !DILocation(line: 37, column: 26, scope: !47)
!57 = !DILocation(line: 38, column: 9, scope: !58)
!58 = distinct !DILexicalBlock(scope: !47, file: !9, line: 38, column: 9)
!59 = !DILocation(line: 38, column: 14, scope: !58)
!60 = !DILocation(line: 39, column: 9, scope: !61)
!61 = distinct !DILexicalBlock(scope: !58, file: !9, line: 38, column: 20)
!62 = !DILocalVariable(name: "n", scope: !47, file: !9, line: 42, type: !7)
!63 = !DILocation(line: 42, column: 9, scope: !47)
!64 = !DILocation(line: 42, column: 13, scope: !47)
!65 = !DILocation(line: 42, column: 18, scope: !47)
!66 = !DILocalVariable(name: "arr", scope: !47, file: !9, line: 43, type: !6)
!67 = !DILocation(line: 43, column: 10, scope: !47)
!68 = !DILocation(line: 43, column: 30, scope: !47)
!69 = !DILocation(line: 43, column: 32, scope: !47)
!70 = !DILocation(line: 43, column: 23, scope: !47)
!71 = !DILocation(line: 43, column: 16, scope: !47)
!72 = !DILocation(line: 44, column: 10, scope: !73)
!73 = distinct !DILexicalBlock(scope: !47, file: !9, line: 44, column: 9)
!74 = !DILocation(line: 45, column: 9, scope: !75)
!75 = distinct !DILexicalBlock(scope: !73, file: !9, line: 44, column: 15)
!76 = !DILocalVariable(name: "sum", scope: !47, file: !9, line: 48, type: !7)
!77 = !DILocation(line: 48, column: 9, scope: !47)
!78 = !DILocalVariable(name: "i", scope: !79, file: !9, line: 49, type: !7)
!79 = distinct !DILexicalBlock(scope: !47, file: !9, line: 49, column: 5)
!80 = !DILocation(line: 49, column: 14, scope: !79)
!81 = !DILocation(line: 49, column: 21, scope: !82)
!82 = distinct !DILexicalBlock(scope: !79, file: !9, line: 49, column: 5)
!83 = !DILocation(line: 49, column: 25, scope: !82)
!84 = !DILocation(line: 49, column: 23, scope: !82)
!85 = !DILocalVariable(name: "val", scope: !86, file: !9, line: 50, type: !7)
!86 = distinct !DILexicalBlock(scope: !82, file: !9, line: 49, column: 33)
!87 = !DILocation(line: 50, column: 13, scope: !86)
!88 = !DILocation(line: 50, column: 24, scope: !86)
!89 = !DILocation(line: 50, column: 29, scope: !86)
!90 = !DILocation(line: 50, column: 31, scope: !86)
!91 = !DILocation(line: 50, column: 19, scope: !86)
!92 = !DILocation(line: 51, column: 18, scope: !86)
!93 = !DILocation(line: 51, column: 9, scope: !86)
!94 = !DILocation(line: 51, column: 13, scope: !86)
!95 = !DILocation(line: 51, column: 16, scope: !86)
!96 = !DILocation(line: 52, column: 16, scope: !86)
!97 = !DILocation(line: 52, column: 13, scope: !86)
!98 = !DILocation(line: 49, column: 28, scope: !82)
!99 = !DILocalVariable(name: "mean", scope: !47, file: !9, line: 55, type: !7)
!100 = !DILocation(line: 55, column: 9, scope: !47)
!101 = !DILocation(line: 55, column: 16, scope: !47)
!102 = !DILocation(line: 55, column: 22, scope: !47)
!103 = !DILocation(line: 55, column: 20, scope: !47)
!104 = !DILocalVariable(name: "squared_diff_sum", scope: !47, file: !9, line: 57, type: !7)
!105 = !DILocation(line: 57, column: 9, scope: !47)
!106 = !DILocalVariable(name: "i", scope: !107, file: !9, line: 58, type: !7)
!107 = distinct !DILexicalBlock(scope: !47, file: !9, line: 58, column: 5)
!108 = !DILocation(line: 58, column: 14, scope: !107)
!109 = !DILocation(line: 58, column: 21, scope: !110)
!110 = distinct !DILexicalBlock(scope: !107, file: !9, line: 58, column: 5)
!111 = !DILocation(line: 58, column: 25, scope: !110)
!112 = !DILocation(line: 58, column: 23, scope: !110)
!113 = !DILocalVariable(name: "diff", scope: !114, file: !9, line: 59, type: !7)
!114 = distinct !DILexicalBlock(scope: !110, file: !9, line: 58, column: 33)
!115 = !DILocation(line: 59, column: 13, scope: !114)
!116 = !DILocation(line: 59, column: 20, scope: !114)
!117 = !DILocation(line: 59, column: 24, scope: !114)
!118 = !DILocation(line: 59, column: 29, scope: !114)
!119 = !DILocation(line: 59, column: 27, scope: !114)
!120 = !DILocation(line: 60, column: 29, scope: !114)
!121 = !DILocation(line: 60, column: 36, scope: !114)
!122 = !DILocation(line: 60, column: 34, scope: !114)
!123 = !DILocation(line: 60, column: 26, scope: !114)
!124 = !DILocation(line: 58, column: 28, scope: !110)
!125 = !DILocalVariable(name: "variance", scope: !47, file: !9, line: 63, type: !7)
!126 = !DILocation(line: 63, column: 9, scope: !47)
!127 = !DILocation(line: 63, column: 20, scope: !47)
!128 = !DILocation(line: 63, column: 39, scope: !47)
!129 = !DILocation(line: 63, column: 37, scope: !47)
!130 = !DILocalVariable(name: "stddev", scope: !47, file: !9, line: 64, type: !7)
!131 = !DILocation(line: 64, column: 9, scope: !47)
!132 = !DILocation(line: 64, column: 24, scope: !47)
!133 = !DILocation(line: 64, column: 18, scope: !47)
!134 = !DILocation(line: 66, column: 14, scope: !47)
!135 = !DILocation(line: 66, column: 12, scope: !47)
!136 = !DILocation(line: 68, column: 10, scope: !47)
!137 = !DILocation(line: 68, column: 5, scope: !47)
!138 = !DILocation(line: 70, column: 5, scope: !47)
!139 = !DILocation(line: 72, column: 5, scope: !47)
!140 = !DILocation(line: 73, column: 1, scope: !47)
!141 = !DILocalVariable(name: "stddev", scope: !142, file: !9, line: 64, type: !7)
!142 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 37, type: !48, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !143, retainedNodes: !4)
!143 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !144, splitDebugInlining: false, nameTableKind: None)
!144 = !{!145}
!145 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression())
!146 = distinct !DIGlobalVariable(name: "result", scope: !143, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)

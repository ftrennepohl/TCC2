; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bitonic_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bitonic_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 15330583, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar14 = load i32, i32* %switchVar
  switch i32 %switchVar14, label %switchDefault [
    i32 15330583, label %first
    i32 966348104, label %if.then
    i32 -22836168, label %if.end
    i32 1094872375, label %if.then1
    i32 -729481996, label %if.end2
    i32 -1099574486, label %if.then5
    i32 -1947702865, label %if.end6
    i32 1667747893, label %for.cond
    i32 2025508854, label %for.body
    i32 -500325499, label %for.inc
    i32 -1307108661, label %for.end
    i32 -696548559, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 966348104, i32 -22836168
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 -696548559, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !29, metadata !DIExpression()), !dbg !30
  %2 = load i32, i32* %argc.addr, align 4, !dbg !31
  %sub = sub nsw i32 %2, 1, !dbg !32
  store i32 %sub, i32* %n, align 4, !dbg !30
  %3 = load i32, i32* %n, align 4, !dbg !33
  %call = call i32 @is_power_of_two(i32 %3), !dbg !35
  %tobool = icmp ne i32 %call, 0, !dbg !35
  %4 = select i1 %tobool, i32 -729481996, i32 1094872375
  store i32 %4, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !36
  store i32 -696548559, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32** %data, metadata !38, metadata !DIExpression()), !dbg !39
  %5 = load i32, i32* %n, align 4, !dbg !40
  %conv = sext i32 %5 to i64, !dbg !41
  %mul = mul i64 %conv, 4, !dbg !42
  %call3 = call i8* @malloc(i64 %mul), !dbg !43
  %6 = bitcast i8* %call3 to i32*, !dbg !44
  store i32* %6, i32** %data, align 8, !dbg !39
  %7 = load i32*, i32** %data, align 8, !dbg !45
  %tobool4 = icmp ne i32* %7, null, !dbg !45
  %8 = select i1 %tobool4, i32 -1947702865, i32 -1099574486
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !47
  store i32 -696548559, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !48, metadata !DIExpression()), !dbg !50
  store i32 0, i32* %i, align 4, !dbg !50
  store i32 1667747893, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %9 = load i32, i32* %i, align 4, !dbg !51
  %10 = load i32, i32* %n, align 4, !dbg !53
  %cmp7 = icmp slt i32 %9, %10, !dbg !54
  %11 = select i1 %cmp7, i32 2025508854, i32 -1307108661
  store i32 %11, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %12 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %13 = load i32, i32* %i, align 4, !dbg !57
  %add = add nsw i32 %13, 1, !dbg !58
  %idxprom = sext i32 %add to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %12, i64 %idxprom, !dbg !55
  %14 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call9 = call i32 @atoi(i8* %14), !dbg !59
  %15 = load i32*, i32** %data, align 8, !dbg !60
  %16 = load i32, i32* %i, align 4, !dbg !61
  %idxprom10 = sext i32 %16 to i64, !dbg !60
  %arrayidx11 = getelementptr inbounds i32, i32* %15, i64 %idxprom10, !dbg !60
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !62
  store i32 -500325499, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %17 = load i32, i32* %i, align 4, !dbg !63
  %inc = add nsw i32 %17, 1, !dbg !63
  store i32 %inc, i32* %i, align 4, !dbg !63
  store i32 1667747893, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %18 = load i32*, i32** %data, align 8, !dbg !64
  %19 = load i32, i32* %n, align 4, !dbg !65
  call void @bitonic_sort(i32* %18, i32 0, i32 %19, i32 1), !dbg !66
  %20 = load i32*, i32** %data, align 8, !dbg !67
  %arrayidx12 = getelementptr inbounds i32, i32* %20, i64 0, !dbg !67
  %21 = load i32, i32* %arrayidx12, align 4, !dbg !67
  store i32 %21, i32* @result, align 4, !dbg !68
  %22 = load i32*, i32** %data, align 8, !dbg !69
  %23 = bitcast i32* %22 to i8*, !dbg !69
  call void @free(i8* %23), !dbg !70
  %call13 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !71
  store i32 0, i32* %retval, align 4, !dbg !72
  store i32 -696548559, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %24 = load i32, i32* %retval, align 4, !dbg !73
  ret i32 %24, !dbg !73

loopEnd:                                          ; preds = %for.end, %for.inc, %for.body, %for.cond, %if.end6, %if.then5, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define internal i32 @is_power_of_two(i32 %n) #0 !dbg !74 {
entry:
  %.reg2mem = alloca i32
  %n.addr = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !77, metadata !DIExpression()), !dbg !78
  %0 = load i32, i32* %n.addr, align 4, !dbg !79
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 36788584, i32* %switchVar
  %.reg2mem3 = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar2 = load i32, i32* %switchVar
  switch i32 %switchVar2, label %switchDefault [
    i32 36788584, label %first
    i32 -743940311, label %land.rhs
    i32 1277122403, label %land.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sgt i32 %.reload, 0, !dbg !80
  %1 = select i1 %cmp, i32 -743940311, i32 1277122403
  store i32 %1, i32* %switchVar
  store i1 false, i1* %.reg2mem3
  br label %loopEnd

land.rhs:                                         ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !81
  %3 = load i32, i32* %n.addr, align 4, !dbg !82
  %sub = sub nsw i32 %3, 1, !dbg !83
  %and = and i32 %2, %sub, !dbg !84
  %cmp1 = icmp eq i32 %and, 0, !dbg !85
  store i32 1277122403, i32* %switchVar
  store i1 %cmp1, i1* %.reg2mem3
  br label %loopEnd

land.end:                                         ; preds = %loopEntry
  %.reload4 = load i1, i1* %.reg2mem3
  %land.ext = zext i1 %.reload4 to i32, !dbg !86
  ret i32 %land.ext, !dbg !87

loopEnd:                                          ; preds = %land.rhs, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal void @bitonic_sort(i32* %arr, i32 %low, i32 %count, i32 %dir) #0 !dbg !88 {
entry:
  %.reg2mem = alloca i32
  %arr.addr = alloca i32*, align 8
  %low.addr = alloca i32, align 4
  %count.addr = alloca i32, align 4
  %dir.addr = alloca i32, align 4
  %k = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !91, metadata !DIExpression()), !dbg !92
  store i32 %low, i32* %low.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addr, metadata !93, metadata !DIExpression()), !dbg !94
  store i32 %count, i32* %count.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addr, metadata !95, metadata !DIExpression()), !dbg !96
  store i32 %dir, i32* %dir.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %dir.addr, metadata !97, metadata !DIExpression()), !dbg !98
  %0 = load i32, i32* %count.addr, align 4, !dbg !99
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -143012064, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -143012064, label %first
    i32 1735499576, label %if.then
    i32 1495626374, label %if.end
    i32 -213201330, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !101
  %1 = select i1 %cmp, i32 1735499576, i32 1495626374
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 -213201330, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %k, metadata !102, metadata !DIExpression()), !dbg !103
  %2 = load i32, i32* %count.addr, align 4, !dbg !104
  %div = sdiv i32 %2, 2, !dbg !105
  store i32 %div, i32* %k, align 4, !dbg !103
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !106
  %4 = load i32, i32* %low.addr, align 4, !dbg !107
  %5 = load i32, i32* %k, align 4, !dbg !108
  call void @bitonic_sort(i32* %3, i32 %4, i32 %5, i32 1), !dbg !109
  %6 = load i32*, i32** %arr.addr, align 8, !dbg !110
  %7 = load i32, i32* %low.addr, align 4, !dbg !111
  %8 = load i32, i32* %k, align 4, !dbg !112
  %add = add nsw i32 %7, %8, !dbg !113
  %9 = load i32, i32* %k, align 4, !dbg !114
  call void @bitonic_sort(i32* %6, i32 %add, i32 %9, i32 0), !dbg !115
  %10 = load i32*, i32** %arr.addr, align 8, !dbg !116
  %11 = load i32, i32* %low.addr, align 4, !dbg !117
  %12 = load i32, i32* %count.addr, align 4, !dbg !118
  %13 = load i32, i32* %dir.addr, align 4, !dbg !119
  call void @bitonic_merge(i32* %10, i32 %11, i32 %12, i32 %13), !dbg !120
  store i32 -213201330, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  ret void, !dbg !121

loopEnd:                                          ; preds = %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define internal void @bitonic_merge(i32* %arr, i32 %low, i32 %count, i32 %dir) #0 !dbg !122 {
entry:
  %.reg2mem = alloca i32
  %arr.addr = alloca i32*, align 8
  %low.addr = alloca i32, align 4
  %count.addr = alloca i32, align 4
  %dir.addr = alloca i32, align 4
  %k = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !123, metadata !DIExpression()), !dbg !124
  store i32 %low, i32* %low.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addr, metadata !125, metadata !DIExpression()), !dbg !126
  store i32 %count, i32* %count.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %count.addr, metadata !127, metadata !DIExpression()), !dbg !128
  store i32 %dir, i32* %dir.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %dir.addr, metadata !129, metadata !DIExpression()), !dbg !130
  %0 = load i32, i32* %count.addr, align 4, !dbg !131
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1971528630, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar23 = load i32, i32* %switchVar
  switch i32 %switchVar23, label %switchDefault [
    i32 1971528630, label %first
    i32 1115514053, label %if.then
    i32 1467916274, label %if.end
    i32 1264287356, label %for.cond
    i32 1245797132, label %for.body
    i32 -399165338, label %land.lhs.true
    i32 394781082, label %lor.lhs.false
    i32 -1352217579, label %land.lhs.true8
    i32 358953500, label %if.then15
    i32 1764326145, label %if.end21
    i32 53218909, label %for.inc
    i32 1290217100, label %for.end
    i32 2016750047, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !133
  %1 = select i1 %cmp, i32 1115514053, i32 1467916274
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 2016750047, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %k, metadata !134, metadata !DIExpression()), !dbg !135
  %2 = load i32, i32* %count.addr, align 4, !dbg !136
  %div = sdiv i32 %2, 2, !dbg !137
  store i32 %div, i32* %k, align 4, !dbg !135
  call void @llvm.dbg.declare(metadata i32* %i, metadata !138, metadata !DIExpression()), !dbg !140
  %3 = load i32, i32* %low.addr, align 4, !dbg !141
  store i32 %3, i32* %i, align 4, !dbg !140
  store i32 1264287356, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %4 = load i32, i32* %i, align 4, !dbg !142
  %5 = load i32, i32* %low.addr, align 4, !dbg !144
  %6 = load i32, i32* %k, align 4, !dbg !145
  %add = add nsw i32 %5, %6, !dbg !146
  %cmp1 = icmp slt i32 %4, %add, !dbg !147
  %7 = select i1 %cmp1, i32 1245797132, i32 1290217100
  store i32 %7, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %8 = load i32, i32* %dir.addr, align 4, !dbg !148
  %cmp2 = icmp eq i32 %8, 1, !dbg !151
  %9 = select i1 %cmp2, i32 -399165338, i32 394781082
  store i32 %9, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %10 = load i32*, i32** %arr.addr, align 8, !dbg !152
  %11 = load i32, i32* %i, align 4, !dbg !153
  %idxprom = sext i32 %11 to i64, !dbg !152
  %arrayidx = getelementptr inbounds i32, i32* %10, i64 %idxprom, !dbg !152
  %12 = load i32, i32* %arrayidx, align 4, !dbg !152
  %13 = load i32*, i32** %arr.addr, align 8, !dbg !154
  %14 = load i32, i32* %i, align 4, !dbg !155
  %15 = load i32, i32* %k, align 4, !dbg !156
  %add3 = add nsw i32 %14, %15, !dbg !157
  %idxprom4 = sext i32 %add3 to i64, !dbg !154
  %arrayidx5 = getelementptr inbounds i32, i32* %13, i64 %idxprom4, !dbg !154
  %16 = load i32, i32* %arrayidx5, align 4, !dbg !154
  %cmp6 = icmp sgt i32 %12, %16, !dbg !158
  %17 = select i1 %cmp6, i32 358953500, i32 394781082
  store i32 %17, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %18 = load i32, i32* %dir.addr, align 4, !dbg !159
  %cmp7 = icmp eq i32 %18, 0, !dbg !160
  %19 = select i1 %cmp7, i32 -1352217579, i32 1764326145
  store i32 %19, i32* %switchVar
  br label %loopEnd

land.lhs.true8:                                   ; preds = %loopEntry
  %20 = load i32*, i32** %arr.addr, align 8, !dbg !161
  %21 = load i32, i32* %i, align 4, !dbg !162
  %idxprom9 = sext i32 %21 to i64, !dbg !161
  %arrayidx10 = getelementptr inbounds i32, i32* %20, i64 %idxprom9, !dbg !161
  %22 = load i32, i32* %arrayidx10, align 4, !dbg !161
  %23 = load i32*, i32** %arr.addr, align 8, !dbg !163
  %24 = load i32, i32* %i, align 4, !dbg !164
  %25 = load i32, i32* %k, align 4, !dbg !165
  %add11 = add nsw i32 %24, %25, !dbg !166
  %idxprom12 = sext i32 %add11 to i64, !dbg !163
  %arrayidx13 = getelementptr inbounds i32, i32* %23, i64 %idxprom12, !dbg !163
  %26 = load i32, i32* %arrayidx13, align 4, !dbg !163
  %cmp14 = icmp slt i32 %22, %26, !dbg !167
  %27 = select i1 %cmp14, i32 358953500, i32 1764326145
  store i32 %27, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %28 = load i32*, i32** %arr.addr, align 8, !dbg !168
  %29 = load i32, i32* %i, align 4, !dbg !170
  %idxprom16 = sext i32 %29 to i64, !dbg !168
  %arrayidx17 = getelementptr inbounds i32, i32* %28, i64 %idxprom16, !dbg !168
  %30 = load i32*, i32** %arr.addr, align 8, !dbg !171
  %31 = load i32, i32* %i, align 4, !dbg !172
  %32 = load i32, i32* %k, align 4, !dbg !173
  %add18 = add nsw i32 %31, %32, !dbg !174
  %idxprom19 = sext i32 %add18 to i64, !dbg !171
  %arrayidx20 = getelementptr inbounds i32, i32* %30, i64 %idxprom19, !dbg !171
  call void @swap(i32* %arrayidx17, i32* %arrayidx20), !dbg !175
  store i32 1764326145, i32* %switchVar
  br label %loopEnd

if.end21:                                         ; preds = %loopEntry
  store i32 53218909, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %33 = load i32, i32* %i, align 4, !dbg !176
  %inc = add nsw i32 %33, 1, !dbg !176
  store i32 %inc, i32* %i, align 4, !dbg !176
  store i32 1264287356, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %34 = load i32*, i32** %arr.addr, align 8, !dbg !177
  %35 = load i32, i32* %low.addr, align 4, !dbg !178
  %36 = load i32, i32* %k, align 4, !dbg !179
  %37 = load i32, i32* %dir.addr, align 4, !dbg !180
  call void @bitonic_merge(i32* %34, i32 %35, i32 %36, i32 %37), !dbg !181
  %38 = load i32*, i32** %arr.addr, align 8, !dbg !182
  %39 = load i32, i32* %low.addr, align 4, !dbg !183
  %40 = load i32, i32* %k, align 4, !dbg !184
  %add22 = add nsw i32 %39, %40, !dbg !185
  %41 = load i32, i32* %k, align 4, !dbg !186
  %42 = load i32, i32* %dir.addr, align 4, !dbg !187
  call void @bitonic_merge(i32* %38, i32 %add22, i32 %41, i32 %42), !dbg !188
  store i32 2016750047, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  ret void, !dbg !189

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end21, %if.then15, %land.lhs.true8, %lor.lhs.false, %land.lhs.true, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define internal void @swap(i32* %a, i32* %b) #0 !dbg !190 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !193, metadata !DIExpression()), !dbg !194
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !195, metadata !DIExpression()), !dbg !196
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !197, metadata !DIExpression()), !dbg !198
  %0 = load i32*, i32** %a.addr, align 8, !dbg !199
  %1 = load i32, i32* %0, align 4, !dbg !200
  store i32 %1, i32* %tmp, align 4, !dbg !198
  %2 = load i32*, i32** %b.addr, align 8, !dbg !201
  %3 = load i32, i32* %2, align 4, !dbg !202
  %4 = load i32*, i32** %a.addr, align 8, !dbg !203
  store i32 %3, i32* %4, align 4, !dbg !204
  %5 = load i32, i32* %tmp, align 4, !dbg !205
  %6 = load i32*, i32** %b.addr, align 8, !dbg !206
  store i32 %5, i32* %6, align 4, !dbg !207
  ret void, !dbg !208
}

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bitonic_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bitonic_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 58, type: !16, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 58, type: !7)
!22 = !DILocation(line: 58, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 58, type: !18)
!24 = !DILocation(line: 58, column: 26, scope: !15)
!25 = !DILocation(line: 59, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 59, column: 9)
!27 = !DILocation(line: 59, column: 14, scope: !26)
!28 = !DILocation(line: 59, column: 20, scope: !26)
!29 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 61, type: !7)
!30 = !DILocation(line: 61, column: 9, scope: !15)
!31 = !DILocation(line: 61, column: 13, scope: !15)
!32 = !DILocation(line: 61, column: 18, scope: !15)
!33 = !DILocation(line: 63, column: 26, scope: !34)
!34 = distinct !DILexicalBlock(scope: !15, file: !10, line: 63, column: 9)
!35 = !DILocation(line: 63, column: 10, scope: !34)
!36 = !DILocation(line: 64, column: 9, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !10, line: 63, column: 30)
!38 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 67, type: !6)
!39 = !DILocation(line: 67, column: 10, scope: !15)
!40 = !DILocation(line: 67, column: 46, scope: !15)
!41 = !DILocation(line: 67, column: 31, scope: !15)
!42 = !DILocation(line: 67, column: 48, scope: !15)
!43 = !DILocation(line: 67, column: 24, scope: !15)
!44 = !DILocation(line: 67, column: 17, scope: !15)
!45 = !DILocation(line: 68, column: 10, scope: !46)
!46 = distinct !DILexicalBlock(scope: !15, file: !10, line: 68, column: 9)
!47 = !DILocation(line: 68, column: 16, scope: !46)
!48 = !DILocalVariable(name: "i", scope: !49, file: !10, line: 70, type: !7)
!49 = distinct !DILexicalBlock(scope: !15, file: !10, line: 70, column: 5)
!50 = !DILocation(line: 70, column: 14, scope: !49)
!51 = !DILocation(line: 70, column: 21, scope: !52)
!52 = distinct !DILexicalBlock(scope: !49, file: !10, line: 70, column: 5)
!53 = !DILocation(line: 70, column: 25, scope: !52)
!54 = !DILocation(line: 70, column: 23, scope: !52)
!55 = !DILocation(line: 71, column: 24, scope: !56)
!56 = distinct !DILexicalBlock(scope: !52, file: !10, line: 70, column: 33)
!57 = !DILocation(line: 71, column: 29, scope: !56)
!58 = !DILocation(line: 71, column: 31, scope: !56)
!59 = !DILocation(line: 71, column: 19, scope: !56)
!60 = !DILocation(line: 71, column: 9, scope: !56)
!61 = !DILocation(line: 71, column: 14, scope: !56)
!62 = !DILocation(line: 71, column: 17, scope: !56)
!63 = !DILocation(line: 70, column: 29, scope: !52)
!64 = !DILocation(line: 74, column: 18, scope: !15)
!65 = !DILocation(line: 74, column: 27, scope: !15)
!66 = !DILocation(line: 74, column: 5, scope: !15)
!67 = !DILocation(line: 76, column: 14, scope: !15)
!68 = !DILocation(line: 76, column: 12, scope: !15)
!69 = !DILocation(line: 78, column: 10, scope: !15)
!70 = !DILocation(line: 78, column: 5, scope: !15)
!71 = !DILocation(line: 80, column: 5, scope: !15)
!72 = !DILocation(line: 81, column: 5, scope: !15)
!73 = !DILocation(line: 82, column: 1, scope: !15)
!74 = distinct !DISubprogram(name: "is_power_of_two", scope: !10, file: !10, line: 54, type: !75, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!75 = !DISubroutineType(types: !76)
!76 = !{!7, !7}
!77 = !DILocalVariable(name: "n", arg: 1, scope: !74, file: !10, line: 54, type: !7)
!78 = !DILocation(line: 54, column: 32, scope: !74)
!79 = !DILocation(line: 55, column: 13, scope: !74)
!80 = !DILocation(line: 55, column: 15, scope: !74)
!81 = !DILocation(line: 55, column: 25, scope: !74)
!82 = !DILocation(line: 55, column: 30, scope: !74)
!83 = !DILocation(line: 55, column: 32, scope: !74)
!84 = !DILocation(line: 55, column: 27, scope: !74)
!85 = !DILocation(line: 55, column: 38, scope: !74)
!86 = !DILocation(line: 55, column: 20, scope: !74)
!87 = !DILocation(line: 55, column: 5, scope: !74)
!88 = distinct !DISubprogram(name: "bitonic_sort", scope: !10, file: !10, line: 44, type: !89, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!89 = !DISubroutineType(types: !90)
!90 = !{null, !6, !7, !7, !7}
!91 = !DILocalVariable(name: "arr", arg: 1, scope: !88, file: !10, line: 44, type: !6)
!92 = !DILocation(line: 44, column: 31, scope: !88)
!93 = !DILocalVariable(name: "low", arg: 2, scope: !88, file: !10, line: 44, type: !7)
!94 = !DILocation(line: 44, column: 40, scope: !88)
!95 = !DILocalVariable(name: "count", arg: 3, scope: !88, file: !10, line: 44, type: !7)
!96 = !DILocation(line: 44, column: 49, scope: !88)
!97 = !DILocalVariable(name: "dir", arg: 4, scope: !88, file: !10, line: 44, type: !7)
!98 = !DILocation(line: 44, column: 60, scope: !88)
!99 = !DILocation(line: 45, column: 9, scope: !100)
!100 = distinct !DILexicalBlock(scope: !88, file: !10, line: 45, column: 9)
!101 = !DILocation(line: 45, column: 15, scope: !100)
!102 = !DILocalVariable(name: "k", scope: !88, file: !10, line: 47, type: !7)
!103 = !DILocation(line: 47, column: 9, scope: !88)
!104 = !DILocation(line: 47, column: 13, scope: !88)
!105 = !DILocation(line: 47, column: 19, scope: !88)
!106 = !DILocation(line: 49, column: 18, scope: !88)
!107 = !DILocation(line: 49, column: 23, scope: !88)
!108 = !DILocation(line: 49, column: 28, scope: !88)
!109 = !DILocation(line: 49, column: 5, scope: !88)
!110 = !DILocation(line: 50, column: 18, scope: !88)
!111 = !DILocation(line: 50, column: 23, scope: !88)
!112 = !DILocation(line: 50, column: 29, scope: !88)
!113 = !DILocation(line: 50, column: 27, scope: !88)
!114 = !DILocation(line: 50, column: 32, scope: !88)
!115 = !DILocation(line: 50, column: 5, scope: !88)
!116 = !DILocation(line: 51, column: 19, scope: !88)
!117 = !DILocation(line: 51, column: 24, scope: !88)
!118 = !DILocation(line: 51, column: 29, scope: !88)
!119 = !DILocation(line: 51, column: 36, scope: !88)
!120 = !DILocation(line: 51, column: 5, scope: !88)
!121 = !DILocation(line: 52, column: 1, scope: !88)
!122 = distinct !DISubprogram(name: "bitonic_merge", scope: !10, file: !10, line: 29, type: !89, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!123 = !DILocalVariable(name: "arr", arg: 1, scope: !122, file: !10, line: 29, type: !6)
!124 = !DILocation(line: 29, column: 32, scope: !122)
!125 = !DILocalVariable(name: "low", arg: 2, scope: !122, file: !10, line: 29, type: !7)
!126 = !DILocation(line: 29, column: 41, scope: !122)
!127 = !DILocalVariable(name: "count", arg: 3, scope: !122, file: !10, line: 29, type: !7)
!128 = !DILocation(line: 29, column: 50, scope: !122)
!129 = !DILocalVariable(name: "dir", arg: 4, scope: !122, file: !10, line: 29, type: !7)
!130 = !DILocation(line: 29, column: 61, scope: !122)
!131 = !DILocation(line: 30, column: 9, scope: !132)
!132 = distinct !DILexicalBlock(scope: !122, file: !10, line: 30, column: 9)
!133 = !DILocation(line: 30, column: 15, scope: !132)
!134 = !DILocalVariable(name: "k", scope: !122, file: !10, line: 32, type: !7)
!135 = !DILocation(line: 32, column: 9, scope: !122)
!136 = !DILocation(line: 32, column: 13, scope: !122)
!137 = !DILocation(line: 32, column: 19, scope: !122)
!138 = !DILocalVariable(name: "i", scope: !139, file: !10, line: 33, type: !7)
!139 = distinct !DILexicalBlock(scope: !122, file: !10, line: 33, column: 5)
!140 = !DILocation(line: 33, column: 14, scope: !139)
!141 = !DILocation(line: 33, column: 18, scope: !139)
!142 = !DILocation(line: 33, column: 23, scope: !143)
!143 = distinct !DILexicalBlock(scope: !139, file: !10, line: 33, column: 5)
!144 = !DILocation(line: 33, column: 27, scope: !143)
!145 = !DILocation(line: 33, column: 33, scope: !143)
!146 = !DILocation(line: 33, column: 31, scope: !143)
!147 = !DILocation(line: 33, column: 25, scope: !143)
!148 = !DILocation(line: 34, column: 14, scope: !149)
!149 = distinct !DILexicalBlock(scope: !150, file: !10, line: 34, column: 13)
!150 = distinct !DILexicalBlock(scope: !143, file: !10, line: 33, column: 41)
!151 = !DILocation(line: 34, column: 18, scope: !149)
!152 = !DILocation(line: 34, column: 26, scope: !149)
!153 = !DILocation(line: 34, column: 30, scope: !149)
!154 = !DILocation(line: 34, column: 35, scope: !149)
!155 = !DILocation(line: 34, column: 39, scope: !149)
!156 = !DILocation(line: 34, column: 43, scope: !149)
!157 = !DILocation(line: 34, column: 41, scope: !149)
!158 = !DILocation(line: 34, column: 33, scope: !149)
!159 = !DILocation(line: 35, column: 14, scope: !149)
!160 = !DILocation(line: 35, column: 18, scope: !149)
!161 = !DILocation(line: 35, column: 26, scope: !149)
!162 = !DILocation(line: 35, column: 30, scope: !149)
!163 = !DILocation(line: 35, column: 35, scope: !149)
!164 = !DILocation(line: 35, column: 39, scope: !149)
!165 = !DILocation(line: 35, column: 43, scope: !149)
!166 = !DILocation(line: 35, column: 41, scope: !149)
!167 = !DILocation(line: 35, column: 33, scope: !149)
!168 = !DILocation(line: 36, column: 19, scope: !169)
!169 = distinct !DILexicalBlock(scope: !149, file: !10, line: 35, column: 48)
!170 = !DILocation(line: 36, column: 23, scope: !169)
!171 = !DILocation(line: 36, column: 28, scope: !169)
!172 = !DILocation(line: 36, column: 32, scope: !169)
!173 = !DILocation(line: 36, column: 36, scope: !169)
!174 = !DILocation(line: 36, column: 34, scope: !169)
!175 = !DILocation(line: 36, column: 13, scope: !169)
!176 = !DILocation(line: 33, column: 37, scope: !143)
!177 = !DILocation(line: 40, column: 19, scope: !122)
!178 = !DILocation(line: 40, column: 24, scope: !122)
!179 = !DILocation(line: 40, column: 29, scope: !122)
!180 = !DILocation(line: 40, column: 32, scope: !122)
!181 = !DILocation(line: 40, column: 5, scope: !122)
!182 = !DILocation(line: 41, column: 19, scope: !122)
!183 = !DILocation(line: 41, column: 24, scope: !122)
!184 = !DILocation(line: 41, column: 30, scope: !122)
!185 = !DILocation(line: 41, column: 28, scope: !122)
!186 = !DILocation(line: 41, column: 33, scope: !122)
!187 = !DILocation(line: 41, column: 36, scope: !122)
!188 = !DILocation(line: 41, column: 5, scope: !122)
!189 = !DILocation(line: 42, column: 1, scope: !122)
!190 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 23, type: !191, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!191 = !DISubroutineType(types: !192)
!192 = !{null, !6, !6}
!193 = !DILocalVariable(name: "a", arg: 1, scope: !190, file: !10, line: 23, type: !6)
!194 = !DILocation(line: 23, column: 23, scope: !190)
!195 = !DILocalVariable(name: "b", arg: 2, scope: !190, file: !10, line: 23, type: !6)
!196 = !DILocation(line: 23, column: 31, scope: !190)
!197 = !DILocalVariable(name: "tmp", scope: !190, file: !10, line: 24, type: !7)
!198 = !DILocation(line: 24, column: 9, scope: !190)
!199 = !DILocation(line: 24, column: 16, scope: !190)
!200 = !DILocation(line: 24, column: 15, scope: !190)
!201 = !DILocation(line: 25, column: 11, scope: !190)
!202 = !DILocation(line: 25, column: 10, scope: !190)
!203 = !DILocation(line: 25, column: 6, scope: !190)
!204 = !DILocation(line: 25, column: 8, scope: !190)
!205 = !DILocation(line: 26, column: 10, scope: !190)
!206 = !DILocation(line: 26, column: 6, scope: !190)
!207 = !DILocation(line: 26, column: 8, scope: !190)
!208 = !DILocation(line: 27, column: 1, scope: !190)

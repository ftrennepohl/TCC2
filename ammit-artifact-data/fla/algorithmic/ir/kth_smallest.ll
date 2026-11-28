; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !14 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !21, metadata !DIExpression()), !dbg !22
  %0 = load i32*, i32** %a.addr, align 8, !dbg !23
  %1 = load i32, i32* %0, align 4, !dbg !24
  store i32 %1, i32* %tmp, align 4, !dbg !22
  %2 = load i32*, i32** %b.addr, align 8, !dbg !25
  %3 = load i32, i32* %2, align 4, !dbg !26
  %4 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %3, i32* %4, align 4, !dbg !28
  %5 = load i32, i32* %tmp, align 4, !dbg !29
  %6 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %5, i32* %6, align 4, !dbg !31
  ret void, !dbg !32
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @partition(i32* %arr, i32 %low, i32 %high) #0 !dbg !33 {
entry:
  %arr.addr = alloca i32*, align 8
  %low.addr = alloca i32, align 4
  %high.addr = alloca i32, align 4
  %pivot = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !36, metadata !DIExpression()), !dbg !37
  store i32 %low, i32* %low.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addr, metadata !38, metadata !DIExpression()), !dbg !39
  store i32 %high, i32* %high.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %high.addr, metadata !40, metadata !DIExpression()), !dbg !41
  call void @llvm.dbg.declare(metadata i32* %pivot, metadata !42, metadata !DIExpression()), !dbg !43
  %0 = load i32*, i32** %arr.addr, align 8, !dbg !44
  %1 = load i32, i32* %high.addr, align 4, !dbg !45
  %idxprom = sext i32 %1 to i64, !dbg !44
  %arrayidx = getelementptr inbounds i32, i32* %0, i64 %idxprom, !dbg !44
  %2 = load i32, i32* %arrayidx, align 4, !dbg !44
  store i32 %2, i32* %pivot, align 4, !dbg !43
  call void @llvm.dbg.declare(metadata i32* %i, metadata !46, metadata !DIExpression()), !dbg !47
  %3 = load i32, i32* %low.addr, align 4, !dbg !48
  %sub = sub nsw i32 %3, 1, !dbg !49
  store i32 %sub, i32* %i, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata i32* %j, metadata !50, metadata !DIExpression()), !dbg !52
  %4 = load i32, i32* %low.addr, align 4, !dbg !53
  store i32 %4, i32* %j, align 4, !dbg !52
  %switchVar = alloca i32
  store i32 754232294, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar14 = load i32, i32* %switchVar
  switch i32 %switchVar14, label %switchDefault [
    i32 754232294, label %for.cond
    i32 2090956033, label %for.body
    i32 -1613144964, label %if.then
    i32 -1644620031, label %if.end
    i32 1720410337, label %for.inc
    i32 -591106281, label %for.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %5 = load i32, i32* %j, align 4, !dbg !54
  %6 = load i32, i32* %high.addr, align 4, !dbg !56
  %cmp = icmp slt i32 %5, %6, !dbg !57
  %7 = select i1 %cmp, i32 2090956033, i32 -591106281
  store i32 %7, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %8 = load i32*, i32** %arr.addr, align 8, !dbg !58
  %9 = load i32, i32* %j, align 4, !dbg !61
  %idxprom1 = sext i32 %9 to i64, !dbg !58
  %arrayidx2 = getelementptr inbounds i32, i32* %8, i64 %idxprom1, !dbg !58
  %10 = load i32, i32* %arrayidx2, align 4, !dbg !58
  %11 = load i32, i32* %pivot, align 4, !dbg !62
  %cmp3 = icmp sle i32 %10, %11, !dbg !63
  %12 = select i1 %cmp3, i32 -1613144964, i32 -1644620031
  store i32 %12, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %13 = load i32, i32* %i, align 4, !dbg !64
  %inc = add nsw i32 %13, 1, !dbg !64
  store i32 %inc, i32* %i, align 4, !dbg !64
  %14 = load i32*, i32** %arr.addr, align 8, !dbg !66
  %15 = load i32, i32* %i, align 4, !dbg !67
  %idxprom4 = sext i32 %15 to i64, !dbg !66
  %arrayidx5 = getelementptr inbounds i32, i32* %14, i64 %idxprom4, !dbg !66
  %16 = load i32*, i32** %arr.addr, align 8, !dbg !68
  %17 = load i32, i32* %j, align 4, !dbg !69
  %idxprom6 = sext i32 %17 to i64, !dbg !68
  %arrayidx7 = getelementptr inbounds i32, i32* %16, i64 %idxprom6, !dbg !68
  call void @swap(i32* %arrayidx5, i32* %arrayidx7), !dbg !70
  store i32 -1644620031, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 1720410337, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %18 = load i32, i32* %j, align 4, !dbg !71
  %inc8 = add nsw i32 %18, 1, !dbg !71
  store i32 %inc8, i32* %j, align 4, !dbg !71
  store i32 754232294, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %19 = load i32*, i32** %arr.addr, align 8, !dbg !72
  %20 = load i32, i32* %i, align 4, !dbg !73
  %add = add nsw i32 %20, 1, !dbg !74
  %idxprom9 = sext i32 %add to i64, !dbg !72
  %arrayidx10 = getelementptr inbounds i32, i32* %19, i64 %idxprom9, !dbg !72
  %21 = load i32*, i32** %arr.addr, align 8, !dbg !75
  %22 = load i32, i32* %high.addr, align 4, !dbg !76
  %idxprom11 = sext i32 %22 to i64, !dbg !75
  %arrayidx12 = getelementptr inbounds i32, i32* %21, i64 %idxprom11, !dbg !75
  call void @swap(i32* %arrayidx10, i32* %arrayidx12), !dbg !77
  %23 = load i32, i32* %i, align 4, !dbg !78
  %add13 = add nsw i32 %23, 1, !dbg !79
  ret i32 %add13, !dbg !80

loopEnd:                                          ; preds = %for.inc, %if.end, %if.then, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @quickselect(i32* %arr, i32 %low, i32 %high, i32 %k) #0 !dbg !81 {
entry:
  %.reg2mem9 = alloca i32
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %arr.addr = alloca i32*, align 8
  %low.addr = alloca i32, align 4
  %high.addr = alloca i32, align 4
  %k.addr = alloca i32, align 4
  %pi = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !84, metadata !DIExpression()), !dbg !85
  store i32 %low, i32* %low.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %low.addr, metadata !86, metadata !DIExpression()), !dbg !87
  store i32 %high, i32* %high.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %high.addr, metadata !88, metadata !DIExpression()), !dbg !89
  store i32 %k, i32* %k.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addr, metadata !90, metadata !DIExpression()), !dbg !91
  %0 = load i32, i32* %low.addr, align 4, !dbg !92
  store i32 %0, i32* %.reg2mem
  %1 = load i32, i32* %high.addr, align 4, !dbg !94
  store i32 %1, i32* %.reg2mem9
  %switchVar = alloca i32
  store i32 -1268063089, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar8 = load i32, i32* %switchVar
  switch i32 %switchVar8, label %switchDefault [
    i32 -1268063089, label %first
    i32 -1382706572, label %if.then
    i32 1713491504, label %if.then2
    i32 -1349353475, label %if.else
    i32 1774210038, label %if.then4
    i32 386952572, label %if.else6
    i32 1453399876, label %if.end
    i32 1723833201, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %.reload10 = load volatile i32, i32* %.reg2mem9
  %cmp = icmp sle i32 %.reload, %.reload10, !dbg !95
  %2 = select i1 %cmp, i32 -1382706572, i32 1453399876
  store i32 %2, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %pi, metadata !96, metadata !DIExpression()), !dbg !98
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !99
  %4 = load i32, i32* %low.addr, align 4, !dbg !100
  %5 = load i32, i32* %high.addr, align 4, !dbg !101
  %call = call i32 @partition(i32* %3, i32 %4, i32 %5), !dbg !102
  store i32 %call, i32* %pi, align 4, !dbg !98
  %6 = load i32, i32* %pi, align 4, !dbg !103
  %7 = load i32, i32* %k.addr, align 4, !dbg !105
  %cmp1 = icmp eq i32 %6, %7, !dbg !106
  %8 = select i1 %cmp1, i32 1713491504, i32 -1349353475
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  %9 = load i32*, i32** %arr.addr, align 8, !dbg !107
  %10 = load i32, i32* %pi, align 4, !dbg !109
  %idxprom = sext i32 %10 to i64, !dbg !107
  %arrayidx = getelementptr inbounds i32, i32* %9, i64 %idxprom, !dbg !107
  %11 = load i32, i32* %arrayidx, align 4, !dbg !107
  store i32 %11, i32* %retval, align 4, !dbg !110
  store i32 1723833201, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %12 = load i32, i32* %pi, align 4, !dbg !111
  %13 = load i32, i32* %k.addr, align 4, !dbg !113
  %cmp3 = icmp sgt i32 %12, %13, !dbg !114
  %14 = select i1 %cmp3, i32 1774210038, i32 386952572
  store i32 %14, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %15 = load i32*, i32** %arr.addr, align 8, !dbg !115
  %16 = load i32, i32* %low.addr, align 4, !dbg !117
  %17 = load i32, i32* %pi, align 4, !dbg !118
  %sub = sub nsw i32 %17, 1, !dbg !119
  %18 = load i32, i32* %k.addr, align 4, !dbg !120
  %call5 = call i32 @quickselect(i32* %15, i32 %16, i32 %sub, i32 %18), !dbg !121
  store i32 %call5, i32* %retval, align 4, !dbg !122
  store i32 1723833201, i32* %switchVar
  br label %loopEnd

if.else6:                                         ; preds = %loopEntry
  %19 = load i32*, i32** %arr.addr, align 8, !dbg !123
  %20 = load i32, i32* %pi, align 4, !dbg !125
  %add = add nsw i32 %20, 1, !dbg !126
  %21 = load i32, i32* %high.addr, align 4, !dbg !127
  %22 = load i32, i32* %k.addr, align 4, !dbg !128
  %call7 = call i32 @quickselect(i32* %19, i32 %add, i32 %21, i32 %22), !dbg !129
  store i32 %call7, i32* %retval, align 4, !dbg !130
  store i32 1723833201, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 -1, i32* %retval, align 4, !dbg !131
  store i32 1723833201, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %23 = load i32, i32* %retval, align 4, !dbg !132
  ret i32 %23, !dbg !132

loopEnd:                                          ; preds = %if.end, %if.else6, %if.then4, %if.else, %if.then2, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !133 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %k = alloca i32, align 4
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %kth = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !139, metadata !DIExpression()), !dbg !140
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !141, metadata !DIExpression()), !dbg !142
  %0 = load i32, i32* %argc.addr, align 4, !dbg !143
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 599407966, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar18 = load i32, i32* %switchVar
  switch i32 %switchVar18, label %switchDefault [
    i32 599407966, label %first
    i32 1285323092, label %if.then
    i32 -1894352620, label %if.end
    i32 447217231, label %lor.lhs.false
    i32 97526821, label %if.then3
    i32 903794310, label %if.end4
    i32 302802963, label %if.then6
    i32 -146010927, label %if.end7
    i32 462274745, label %for.cond
    i32 1311479797, label %for.body
    i32 -1542893391, label %for.inc
    i32 456528045, label %for.end
    i32 2084066584, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 2, !dbg !145
  %1 = select i1 %cmp, i32 1285323092, i32 -1894352620
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !146
  store i32 2084066584, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %k, metadata !148, metadata !DIExpression()), !dbg !149
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !150
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !150
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !150
  %call = call i32 @atoi(i8* %3), !dbg !151
  store i32 %call, i32* %k, align 4, !dbg !149
  call void @llvm.dbg.declare(metadata i32* %n, metadata !152, metadata !DIExpression()), !dbg !153
  %4 = load i32, i32* %argc.addr, align 4, !dbg !154
  %sub = sub nsw i32 %4, 2, !dbg !155
  store i32 %sub, i32* %n, align 4, !dbg !153
  %5 = load i32, i32* %k, align 4, !dbg !156
  %cmp1 = icmp slt i32 %5, 1, !dbg !158
  %6 = select i1 %cmp1, i32 97526821, i32 447217231
  store i32 %6, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %7 = load i32, i32* %k, align 4, !dbg !159
  %8 = load i32, i32* %n, align 4, !dbg !160
  %cmp2 = icmp sgt i32 %7, %8, !dbg !161
  %9 = select i1 %cmp2, i32 97526821, i32 903794310
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !162
  store i32 2084066584, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !164, metadata !DIExpression()), !dbg !165
  %10 = load i32, i32* %n, align 4, !dbg !166
  %conv = sext i32 %10 to i64, !dbg !166
  %mul = mul i64 %conv, 4, !dbg !167
  %call5 = call i8* @malloc(i64 %mul), !dbg !168
  %11 = bitcast i8* %call5 to i32*, !dbg !169
  store i32* %11, i32** %arr, align 8, !dbg !165
  %12 = load i32*, i32** %arr, align 8, !dbg !170
  %tobool = icmp ne i32* %12, null, !dbg !170
  %13 = select i1 %tobool, i32 -146010927, i32 302802963
  store i32 %13, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !172
  store i32 2084066584, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !174, metadata !DIExpression()), !dbg !176
  store i32 0, i32* %i, align 4, !dbg !176
  store i32 462274745, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %14 = load i32, i32* %i, align 4, !dbg !177
  %15 = load i32, i32* %n, align 4, !dbg !179
  %cmp8 = icmp slt i32 %14, %15, !dbg !180
  %16 = select i1 %cmp8, i32 1311479797, i32 456528045
  store i32 %16, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %17 = load i8**, i8*** %argv.addr, align 8, !dbg !181
  %18 = load i32, i32* %i, align 4, !dbg !183
  %add = add nsw i32 %18, 2, !dbg !184
  %idxprom = sext i32 %add to i64, !dbg !181
  %arrayidx10 = getelementptr inbounds i8*, i8** %17, i64 %idxprom, !dbg !181
  %19 = load i8*, i8** %arrayidx10, align 8, !dbg !181
  %call11 = call i32 @atoi(i8* %19), !dbg !185
  %20 = load i32*, i32** %arr, align 8, !dbg !186
  %21 = load i32, i32* %i, align 4, !dbg !187
  %idxprom12 = sext i32 %21 to i64, !dbg !186
  %arrayidx13 = getelementptr inbounds i32, i32* %20, i64 %idxprom12, !dbg !186
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !188
  store i32 -1542893391, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %22 = load i32, i32* %i, align 4, !dbg !189
  %inc = add nsw i32 %22, 1, !dbg !189
  store i32 %inc, i32* %i, align 4, !dbg !189
  store i32 462274745, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %kth, metadata !190, metadata !DIExpression()), !dbg !191
  %23 = load i32*, i32** %arr, align 8, !dbg !192
  %24 = load i32, i32* %n, align 4, !dbg !193
  %sub14 = sub nsw i32 %24, 1, !dbg !194
  %25 = load i32, i32* %k, align 4, !dbg !195
  %sub15 = sub nsw i32 %25, 1, !dbg !196
  %call16 = call i32 @quickselect(i32* %23, i32 0, i32 %sub14, i32 %sub15), !dbg !197
  store i32 %call16, i32* %kth, align 4, !dbg !191
  %26 = load i32, i32* %kth, align 4, !dbg !198
  store i32 %26, i32* @result, align 4, !dbg !199
  %27 = load i32*, i32** %arr, align 8, !dbg !200
  %28 = bitcast i32* %27 to i8*, !dbg !200
  call void @free(i8* %28), !dbg !201
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !202
  store i32 0, i32* %retval, align 4, !dbg !203
  store i32 2084066584, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %29 = load i32, i32* %retval, align 4, !dbg !204
  ret i32 %29, !dbg !204

loopEnd:                                          ; preds = %for.end, %for.inc, %for.body, %for.cond, %if.end7, %if.then6, %if.end4, %if.then3, %lor.lhs.false, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i8* @malloc(i64) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/kth_smallest.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !6, !6}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 24, type: !6)
!18 = !DILocation(line: 24, column: 16, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 24, type: !6)
!20 = !DILocation(line: 24, column: 24, scope: !14)
!21 = !DILocalVariable(name: "tmp", scope: !14, file: !9, line: 25, type: !7)
!22 = !DILocation(line: 25, column: 9, scope: !14)
!23 = !DILocation(line: 25, column: 16, scope: !14)
!24 = !DILocation(line: 25, column: 15, scope: !14)
!25 = !DILocation(line: 26, column: 11, scope: !14)
!26 = !DILocation(line: 26, column: 10, scope: !14)
!27 = !DILocation(line: 26, column: 6, scope: !14)
!28 = !DILocation(line: 26, column: 8, scope: !14)
!29 = !DILocation(line: 27, column: 10, scope: !14)
!30 = !DILocation(line: 27, column: 6, scope: !14)
!31 = !DILocation(line: 27, column: 8, scope: !14)
!32 = !DILocation(line: 28, column: 1, scope: !14)
!33 = distinct !DISubprogram(name: "partition", scope: !9, file: !9, line: 30, type: !34, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DISubroutineType(types: !35)
!35 = !{!7, !6, !7, !7}
!36 = !DILocalVariable(name: "arr", arg: 1, scope: !33, file: !9, line: 30, type: !6)
!37 = !DILocation(line: 30, column: 19, scope: !33)
!38 = !DILocalVariable(name: "low", arg: 2, scope: !33, file: !9, line: 30, type: !7)
!39 = !DILocation(line: 30, column: 30, scope: !33)
!40 = !DILocalVariable(name: "high", arg: 3, scope: !33, file: !9, line: 30, type: !7)
!41 = !DILocation(line: 30, column: 39, scope: !33)
!42 = !DILocalVariable(name: "pivot", scope: !33, file: !9, line: 31, type: !7)
!43 = !DILocation(line: 31, column: 9, scope: !33)
!44 = !DILocation(line: 31, column: 17, scope: !33)
!45 = !DILocation(line: 31, column: 21, scope: !33)
!46 = !DILocalVariable(name: "i", scope: !33, file: !9, line: 32, type: !7)
!47 = !DILocation(line: 32, column: 9, scope: !33)
!48 = !DILocation(line: 32, column: 13, scope: !33)
!49 = !DILocation(line: 32, column: 17, scope: !33)
!50 = !DILocalVariable(name: "j", scope: !51, file: !9, line: 33, type: !7)
!51 = distinct !DILexicalBlock(scope: !33, file: !9, line: 33, column: 5)
!52 = !DILocation(line: 33, column: 14, scope: !51)
!53 = !DILocation(line: 33, column: 18, scope: !51)
!54 = !DILocation(line: 33, column: 23, scope: !55)
!55 = distinct !DILexicalBlock(scope: !51, file: !9, line: 33, column: 5)
!56 = !DILocation(line: 33, column: 27, scope: !55)
!57 = !DILocation(line: 33, column: 25, scope: !55)
!58 = !DILocation(line: 34, column: 13, scope: !59)
!59 = distinct !DILexicalBlock(scope: !60, file: !9, line: 34, column: 13)
!60 = distinct !DILexicalBlock(scope: !55, file: !9, line: 33, column: 38)
!61 = !DILocation(line: 34, column: 17, scope: !59)
!62 = !DILocation(line: 34, column: 23, scope: !59)
!63 = !DILocation(line: 34, column: 20, scope: !59)
!64 = !DILocation(line: 35, column: 14, scope: !65)
!65 = distinct !DILexicalBlock(scope: !59, file: !9, line: 34, column: 30)
!66 = !DILocation(line: 36, column: 19, scope: !65)
!67 = !DILocation(line: 36, column: 23, scope: !65)
!68 = !DILocation(line: 36, column: 28, scope: !65)
!69 = !DILocation(line: 36, column: 32, scope: !65)
!70 = !DILocation(line: 36, column: 13, scope: !65)
!71 = !DILocation(line: 33, column: 33, scope: !55)
!72 = !DILocation(line: 39, column: 11, scope: !33)
!73 = !DILocation(line: 39, column: 15, scope: !33)
!74 = !DILocation(line: 39, column: 17, scope: !33)
!75 = !DILocation(line: 39, column: 24, scope: !33)
!76 = !DILocation(line: 39, column: 28, scope: !33)
!77 = !DILocation(line: 39, column: 5, scope: !33)
!78 = !DILocation(line: 40, column: 12, scope: !33)
!79 = !DILocation(line: 40, column: 14, scope: !33)
!80 = !DILocation(line: 40, column: 5, scope: !33)
!81 = distinct !DISubprogram(name: "quickselect", scope: !9, file: !9, line: 43, type: !82, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!82 = !DISubroutineType(types: !83)
!83 = !{!7, !6, !7, !7, !7}
!84 = !DILocalVariable(name: "arr", arg: 1, scope: !81, file: !9, line: 43, type: !6)
!85 = !DILocation(line: 43, column: 21, scope: !81)
!86 = !DILocalVariable(name: "low", arg: 2, scope: !81, file: !9, line: 43, type: !7)
!87 = !DILocation(line: 43, column: 32, scope: !81)
!88 = !DILocalVariable(name: "high", arg: 3, scope: !81, file: !9, line: 43, type: !7)
!89 = !DILocation(line: 43, column: 41, scope: !81)
!90 = !DILocalVariable(name: "k", arg: 4, scope: !81, file: !9, line: 43, type: !7)
!91 = !DILocation(line: 43, column: 51, scope: !81)
!92 = !DILocation(line: 44, column: 9, scope: !93)
!93 = distinct !DILexicalBlock(scope: !81, file: !9, line: 44, column: 9)
!94 = !DILocation(line: 44, column: 16, scope: !93)
!95 = !DILocation(line: 44, column: 13, scope: !93)
!96 = !DILocalVariable(name: "pi", scope: !97, file: !9, line: 45, type: !7)
!97 = distinct !DILexicalBlock(scope: !93, file: !9, line: 44, column: 22)
!98 = !DILocation(line: 45, column: 13, scope: !97)
!99 = !DILocation(line: 45, column: 28, scope: !97)
!100 = !DILocation(line: 45, column: 33, scope: !97)
!101 = !DILocation(line: 45, column: 38, scope: !97)
!102 = !DILocation(line: 45, column: 18, scope: !97)
!103 = !DILocation(line: 46, column: 13, scope: !104)
!104 = distinct !DILexicalBlock(scope: !97, file: !9, line: 46, column: 13)
!105 = !DILocation(line: 46, column: 19, scope: !104)
!106 = !DILocation(line: 46, column: 16, scope: !104)
!107 = !DILocation(line: 47, column: 20, scope: !108)
!108 = distinct !DILexicalBlock(scope: !104, file: !9, line: 46, column: 22)
!109 = !DILocation(line: 47, column: 24, scope: !108)
!110 = !DILocation(line: 47, column: 13, scope: !108)
!111 = !DILocation(line: 48, column: 20, scope: !112)
!112 = distinct !DILexicalBlock(scope: !104, file: !9, line: 48, column: 20)
!113 = !DILocation(line: 48, column: 25, scope: !112)
!114 = !DILocation(line: 48, column: 23, scope: !112)
!115 = !DILocation(line: 49, column: 32, scope: !116)
!116 = distinct !DILexicalBlock(scope: !112, file: !9, line: 48, column: 28)
!117 = !DILocation(line: 49, column: 37, scope: !116)
!118 = !DILocation(line: 49, column: 42, scope: !116)
!119 = !DILocation(line: 49, column: 45, scope: !116)
!120 = !DILocation(line: 49, column: 50, scope: !116)
!121 = !DILocation(line: 49, column: 20, scope: !116)
!122 = !DILocation(line: 49, column: 13, scope: !116)
!123 = !DILocation(line: 51, column: 32, scope: !124)
!124 = distinct !DILexicalBlock(scope: !112, file: !9, line: 50, column: 16)
!125 = !DILocation(line: 51, column: 37, scope: !124)
!126 = !DILocation(line: 51, column: 40, scope: !124)
!127 = !DILocation(line: 51, column: 45, scope: !124)
!128 = !DILocation(line: 51, column: 51, scope: !124)
!129 = !DILocation(line: 51, column: 20, scope: !124)
!130 = !DILocation(line: 51, column: 13, scope: !124)
!131 = !DILocation(line: 54, column: 5, scope: !81)
!132 = !DILocation(line: 55, column: 1, scope: !81)
!133 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 57, type: !134, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!134 = !DISubroutineType(types: !135)
!135 = !{!7, !7, !136}
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !137, size: 64)
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 64)
!138 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!139 = !DILocalVariable(name: "argc", arg: 1, scope: !133, file: !9, line: 57, type: !7)
!140 = !DILocation(line: 57, column: 14, scope: !133)
!141 = !DILocalVariable(name: "argv", arg: 2, scope: !133, file: !9, line: 57, type: !136)
!142 = !DILocation(line: 57, column: 26, scope: !133)
!143 = !DILocation(line: 58, column: 9, scope: !144)
!144 = distinct !DILexicalBlock(scope: !133, file: !9, line: 58, column: 9)
!145 = !DILocation(line: 58, column: 14, scope: !144)
!146 = !DILocation(line: 59, column: 9, scope: !147)
!147 = distinct !DILexicalBlock(scope: !144, file: !9, line: 58, column: 20)
!148 = !DILocalVariable(name: "k", scope: !133, file: !9, line: 62, type: !7)
!149 = !DILocation(line: 62, column: 9, scope: !133)
!150 = !DILocation(line: 62, column: 18, scope: !133)
!151 = !DILocation(line: 62, column: 13, scope: !133)
!152 = !DILocalVariable(name: "n", scope: !133, file: !9, line: 63, type: !7)
!153 = !DILocation(line: 63, column: 9, scope: !133)
!154 = !DILocation(line: 63, column: 13, scope: !133)
!155 = !DILocation(line: 63, column: 18, scope: !133)
!156 = !DILocation(line: 65, column: 9, scope: !157)
!157 = distinct !DILexicalBlock(scope: !133, file: !9, line: 65, column: 9)
!158 = !DILocation(line: 65, column: 11, scope: !157)
!159 = !DILocation(line: 65, column: 18, scope: !157)
!160 = !DILocation(line: 65, column: 22, scope: !157)
!161 = !DILocation(line: 65, column: 20, scope: !157)
!162 = !DILocation(line: 66, column: 9, scope: !163)
!163 = distinct !DILexicalBlock(scope: !157, file: !9, line: 65, column: 25)
!164 = !DILocalVariable(name: "arr", scope: !133, file: !9, line: 69, type: !6)
!165 = !DILocation(line: 69, column: 10, scope: !133)
!166 = !DILocation(line: 69, column: 30, scope: !133)
!167 = !DILocation(line: 69, column: 32, scope: !133)
!168 = !DILocation(line: 69, column: 23, scope: !133)
!169 = !DILocation(line: 69, column: 16, scope: !133)
!170 = !DILocation(line: 70, column: 10, scope: !171)
!171 = distinct !DILexicalBlock(scope: !133, file: !9, line: 70, column: 9)
!172 = !DILocation(line: 71, column: 9, scope: !173)
!173 = distinct !DILexicalBlock(scope: !171, file: !9, line: 70, column: 15)
!174 = !DILocalVariable(name: "i", scope: !175, file: !9, line: 74, type: !7)
!175 = distinct !DILexicalBlock(scope: !133, file: !9, line: 74, column: 5)
!176 = !DILocation(line: 74, column: 14, scope: !175)
!177 = !DILocation(line: 74, column: 21, scope: !178)
!178 = distinct !DILexicalBlock(scope: !175, file: !9, line: 74, column: 5)
!179 = !DILocation(line: 74, column: 25, scope: !178)
!180 = !DILocation(line: 74, column: 23, scope: !178)
!181 = !DILocation(line: 75, column: 23, scope: !182)
!182 = distinct !DILexicalBlock(scope: !178, file: !9, line: 74, column: 33)
!183 = !DILocation(line: 75, column: 28, scope: !182)
!184 = !DILocation(line: 75, column: 30, scope: !182)
!185 = !DILocation(line: 75, column: 18, scope: !182)
!186 = !DILocation(line: 75, column: 9, scope: !182)
!187 = !DILocation(line: 75, column: 13, scope: !182)
!188 = !DILocation(line: 75, column: 16, scope: !182)
!189 = !DILocation(line: 74, column: 28, scope: !178)
!190 = !DILocalVariable(name: "kth", scope: !133, file: !9, line: 78, type: !7)
!191 = !DILocation(line: 78, column: 9, scope: !133)
!192 = !DILocation(line: 78, column: 27, scope: !133)
!193 = !DILocation(line: 78, column: 35, scope: !133)
!194 = !DILocation(line: 78, column: 37, scope: !133)
!195 = !DILocation(line: 78, column: 42, scope: !133)
!196 = !DILocation(line: 78, column: 44, scope: !133)
!197 = !DILocation(line: 78, column: 15, scope: !133)
!198 = !DILocation(line: 80, column: 14, scope: !133)
!199 = !DILocation(line: 80, column: 12, scope: !133)
!200 = !DILocation(line: 82, column: 10, scope: !133)
!201 = !DILocation(line: 82, column: 5, scope: !133)
!202 = !DILocation(line: 84, column: 5, scope: !133)
!203 = !DILocation(line: 85, column: 5, scope: !133)
!204 = !DILocation(line: 86, column: 1, scope: !133)

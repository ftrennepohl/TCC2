; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_third_quartile.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_third_quartile.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !14 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %t = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %t, metadata !21, metadata !DIExpression()), !dbg !22
  %0 = load i32*, i32** %a.addr, align 8, !dbg !23
  %1 = load i32, i32* %0, align 4, !dbg !24
  store i32 %1, i32* %t, align 4, !dbg !22
  %2 = load i32*, i32** %b.addr, align 8, !dbg !25
  %3 = load i32, i32* %2, align 4, !dbg !26
  %4 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %3, i32* %4, align 4, !dbg !28
  %5 = load i32, i32* %t, align 4, !dbg !29
  %6 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %5, i32* %6, align 4, !dbg !31
  ret void, !dbg !32
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @partition(i32* %arr, i32 %left, i32 %right, i32 %pivot_index) #0 !dbg !33 {
entry:
  %arr.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %pivot_index.addr = alloca i32, align 4
  %pivot_value = alloca i32, align 4
  %store_index = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !36, metadata !DIExpression()), !dbg !37
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !38, metadata !DIExpression()), !dbg !39
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !40, metadata !DIExpression()), !dbg !41
  store i32 %pivot_index, i32* %pivot_index.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %pivot_index.addr, metadata !42, metadata !DIExpression()), !dbg !43
  call void @llvm.dbg.declare(metadata i32* %pivot_value, metadata !44, metadata !DIExpression()), !dbg !45
  %0 = load i32*, i32** %arr.addr, align 8, !dbg !46
  %1 = load i32, i32* %pivot_index.addr, align 4, !dbg !47
  %idxprom = sext i32 %1 to i64, !dbg !46
  %arrayidx = getelementptr inbounds i32, i32* %0, i64 %idxprom, !dbg !46
  %2 = load i32, i32* %arrayidx, align 4, !dbg !46
  store i32 %2, i32* %pivot_value, align 4, !dbg !45
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !48
  %4 = load i32, i32* %pivot_index.addr, align 4, !dbg !49
  %idxprom1 = sext i32 %4 to i64, !dbg !48
  %arrayidx2 = getelementptr inbounds i32, i32* %3, i64 %idxprom1, !dbg !48
  %5 = load i32*, i32** %arr.addr, align 8, !dbg !50
  %6 = load i32, i32* %right.addr, align 4, !dbg !51
  %idxprom3 = sext i32 %6 to i64, !dbg !50
  %arrayidx4 = getelementptr inbounds i32, i32* %5, i64 %idxprom3, !dbg !50
  call void @swap(i32* %arrayidx2, i32* %arrayidx4), !dbg !52
  call void @llvm.dbg.declare(metadata i32* %store_index, metadata !53, metadata !DIExpression()), !dbg !54
  %7 = load i32, i32* %left.addr, align 4, !dbg !55
  store i32 %7, i32* %store_index, align 4, !dbg !54
  call void @llvm.dbg.declare(metadata i32* %i, metadata !56, metadata !DIExpression()), !dbg !58
  %8 = load i32, i32* %left.addr, align 4, !dbg !59
  store i32 %8, i32* %i, align 4, !dbg !58
  %switchVar = alloca i32
  store i32 -1043442708, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar17 = load i32, i32* %switchVar
  switch i32 %switchVar17, label %switchDefault [
    i32 -1043442708, label %for.cond
    i32 -2074441351, label %for.body
    i32 1031661870, label %if.then
    i32 -278309527, label %if.end
    i32 1400056906, label %for.inc
    i32 413335674, label %for.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %9 = load i32, i32* %i, align 4, !dbg !60
  %10 = load i32, i32* %right.addr, align 4, !dbg !62
  %cmp = icmp slt i32 %9, %10, !dbg !63
  %11 = select i1 %cmp, i32 -2074441351, i32 413335674
  store i32 %11, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %12 = load i32*, i32** %arr.addr, align 8, !dbg !64
  %13 = load i32, i32* %i, align 4, !dbg !67
  %idxprom5 = sext i32 %13 to i64, !dbg !64
  %arrayidx6 = getelementptr inbounds i32, i32* %12, i64 %idxprom5, !dbg !64
  %14 = load i32, i32* %arrayidx6, align 4, !dbg !64
  %15 = load i32, i32* %pivot_value, align 4, !dbg !68
  %cmp7 = icmp slt i32 %14, %15, !dbg !69
  %16 = select i1 %cmp7, i32 1031661870, i32 -278309527
  store i32 %16, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %17 = load i32*, i32** %arr.addr, align 8, !dbg !70
  %18 = load i32, i32* %store_index, align 4, !dbg !72
  %idxprom8 = sext i32 %18 to i64, !dbg !70
  %arrayidx9 = getelementptr inbounds i32, i32* %17, i64 %idxprom8, !dbg !70
  %19 = load i32*, i32** %arr.addr, align 8, !dbg !73
  %20 = load i32, i32* %i, align 4, !dbg !74
  %idxprom10 = sext i32 %20 to i64, !dbg !73
  %arrayidx11 = getelementptr inbounds i32, i32* %19, i64 %idxprom10, !dbg !73
  call void @swap(i32* %arrayidx9, i32* %arrayidx11), !dbg !75
  %21 = load i32, i32* %store_index, align 4, !dbg !76
  %inc = add nsw i32 %21, 1, !dbg !76
  store i32 %inc, i32* %store_index, align 4, !dbg !76
  store i32 -278309527, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 1400056906, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %22 = load i32, i32* %i, align 4, !dbg !77
  %inc12 = add nsw i32 %22, 1, !dbg !77
  store i32 %inc12, i32* %i, align 4, !dbg !77
  store i32 -1043442708, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %23 = load i32*, i32** %arr.addr, align 8, !dbg !78
  %24 = load i32, i32* %right.addr, align 4, !dbg !79
  %idxprom13 = sext i32 %24 to i64, !dbg !78
  %arrayidx14 = getelementptr inbounds i32, i32* %23, i64 %idxprom13, !dbg !78
  %25 = load i32*, i32** %arr.addr, align 8, !dbg !80
  %26 = load i32, i32* %store_index, align 4, !dbg !81
  %idxprom15 = sext i32 %26 to i64, !dbg !80
  %arrayidx16 = getelementptr inbounds i32, i32* %25, i64 %idxprom15, !dbg !80
  call void @swap(i32* %arrayidx14, i32* %arrayidx16), !dbg !82
  %27 = load i32, i32* %store_index, align 4, !dbg !83
  ret i32 %27, !dbg !84

loopEnd:                                          ; preds = %for.inc, %if.end, %if.then, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @quickselect(i32* %arr, i32 %left, i32 %right, i32 %k) #0 !dbg !85 {
entry:
  %retval = alloca i32, align 4
  %arr.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %k.addr = alloca i32, align 4
  %pivot_index = alloca i32, align 4
  %pivot_new_index = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !86, metadata !DIExpression()), !dbg !87
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !88, metadata !DIExpression()), !dbg !89
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !90, metadata !DIExpression()), !dbg !91
  store i32 %k, i32* %k.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addr, metadata !92, metadata !DIExpression()), !dbg !93
  %switchVar = alloca i32
  store i32 -1462919480, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar10 = load i32, i32* %switchVar
  switch i32 %switchVar10, label %switchDefault [
    i32 -1462919480, label %while.cond
    i32 -744269733, label %while.body
    i32 1512432987, label %if.then
    i32 -198487634, label %if.else
    i32 -794555483, label %if.then3
    i32 -1766660574, label %if.else5
    i32 798095906, label %if.end
    i32 643443370, label %if.end7
    i32 164476589, label %while.end
    i32 -469332439, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32, i32* %left.addr, align 4, !dbg !94
  %1 = load i32, i32* %right.addr, align 4, !dbg !95
  %cmp = icmp sle i32 %0, %1, !dbg !96
  %2 = select i1 %cmp, i32 -744269733, i32 164476589
  store i32 %2, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %pivot_index, metadata !97, metadata !DIExpression()), !dbg !99
  %3 = load i32, i32* %left.addr, align 4, !dbg !100
  %4 = load i32, i32* %right.addr, align 4, !dbg !101
  %5 = load i32, i32* %left.addr, align 4, !dbg !102
  %sub = sub nsw i32 %4, %5, !dbg !103
  %div = sdiv i32 %sub, 2, !dbg !104
  %add = add nsw i32 %3, %div, !dbg !105
  store i32 %add, i32* %pivot_index, align 4, !dbg !99
  call void @llvm.dbg.declare(metadata i32* %pivot_new_index, metadata !106, metadata !DIExpression()), !dbg !107
  %6 = load i32*, i32** %arr.addr, align 8, !dbg !108
  %7 = load i32, i32* %left.addr, align 4, !dbg !109
  %8 = load i32, i32* %right.addr, align 4, !dbg !110
  %9 = load i32, i32* %pivot_index, align 4, !dbg !111
  %call = call i32 @partition(i32* %6, i32 %7, i32 %8, i32 %9), !dbg !112
  store i32 %call, i32* %pivot_new_index, align 4, !dbg !107
  %10 = load i32, i32* %pivot_new_index, align 4, !dbg !113
  %11 = load i32, i32* %k.addr, align 4, !dbg !115
  %cmp1 = icmp eq i32 %10, %11, !dbg !116
  %12 = select i1 %cmp1, i32 1512432987, i32 -198487634
  store i32 %12, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %13 = load i32*, i32** %arr.addr, align 8, !dbg !117
  %14 = load i32, i32* %k.addr, align 4, !dbg !119
  %idxprom = sext i32 %14 to i64, !dbg !117
  %arrayidx = getelementptr inbounds i32, i32* %13, i64 %idxprom, !dbg !117
  %15 = load i32, i32* %arrayidx, align 4, !dbg !117
  store i32 %15, i32* %retval, align 4, !dbg !120
  store i32 -469332439, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %16 = load i32, i32* %pivot_new_index, align 4, !dbg !121
  %17 = load i32, i32* %k.addr, align 4, !dbg !123
  %cmp2 = icmp slt i32 %16, %17, !dbg !124
  %18 = select i1 %cmp2, i32 -794555483, i32 -1766660574
  store i32 %18, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %19 = load i32, i32* %pivot_new_index, align 4, !dbg !125
  %add4 = add nsw i32 %19, 1, !dbg !127
  store i32 %add4, i32* %left.addr, align 4, !dbg !128
  store i32 798095906, i32* %switchVar
  br label %loopEnd

if.else5:                                         ; preds = %loopEntry
  %20 = load i32, i32* %pivot_new_index, align 4, !dbg !129
  %sub6 = sub nsw i32 %20, 1, !dbg !131
  store i32 %sub6, i32* %right.addr, align 4, !dbg !132
  store i32 798095906, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 643443370, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  store i32 -1462919480, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %21 = load i32*, i32** %arr.addr, align 8, !dbg !133
  %22 = load i32, i32* %left.addr, align 4, !dbg !134
  %idxprom8 = sext i32 %22 to i64, !dbg !133
  %arrayidx9 = getelementptr inbounds i32, i32* %21, i64 %idxprom8, !dbg !133
  %23 = load i32, i32* %arrayidx9, align 4, !dbg !133
  store i32 %23, i32* %retval, align 4, !dbg !135
  store i32 -469332439, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %24 = load i32, i32* %retval, align 4, !dbg !136
  ret i32 %24, !dbg !136

loopEnd:                                          ; preds = %while.end, %if.end7, %if.end, %if.else5, %if.then3, %if.else, %if.then, %while.body, %while.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !137 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %values = alloca i32*, align 8
  %i = alloca i32, align 4
  %median_index = alloca i32, align 4
  %q3_index = alloca i32, align 4
  %median = alloca i32, align 4
  %q3 = alloca i32, align 4
  %count_q3 = alloca i32, align 4
  %i16 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !143, metadata !DIExpression()), !dbg !144
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !145, metadata !DIExpression()), !dbg !146
  %0 = load i32, i32* %argc.addr, align 4, !dbg !147
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 825141520, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar36 = load i32, i32* %switchVar
  switch i32 %switchVar36, label %switchDefault [
    i32 825141520, label %first
    i32 -184015800, label %if.then
    i32 456852912, label %if.end
    i32 1965741616, label %if.then1
    i32 1443889410, label %if.end2
    i32 1202752652, label %for.cond
    i32 1141885641, label %for.body
    i32 293736912, label %for.inc
    i32 -491884537, label %for.end
    i32 1513499756, label %for.cond17
    i32 1002542313, label %for.body20
    i32 1988040699, label %land.lhs.true
    i32 -2109251753, label %if.then29
    i32 1496149475, label %if.end31
    i32 476500158, label %for.inc32
    i32 -1684368836, label %for.end34
    i32 -1711351732, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !149
  %1 = select i1 %cmp, i32 -184015800, i32 456852912
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !150
  store i32 -1711351732, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !152, metadata !DIExpression()), !dbg !153
  %2 = load i32, i32* %argc.addr, align 4, !dbg !154
  %sub = sub nsw i32 %2, 1, !dbg !155
  store i32 %sub, i32* %n, align 4, !dbg !153
  call void @llvm.dbg.declare(metadata i32** %values, metadata !156, metadata !DIExpression()), !dbg !157
  %3 = load i32, i32* %n, align 4, !dbg !158
  %conv = sext i32 %3 to i64, !dbg !158
  %mul = mul i64 %conv, 4, !dbg !159
  %call = call i8* @malloc(i64 %mul), !dbg !160
  %4 = bitcast i8* %call to i32*, !dbg !161
  store i32* %4, i32** %values, align 8, !dbg !157
  %5 = load i32*, i32** %values, align 8, !dbg !162
  %tobool = icmp ne i32* %5, null, !dbg !162
  %6 = select i1 %tobool, i32 1443889410, i32 1965741616
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !164
  store i32 -1711351732, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !166, metadata !DIExpression()), !dbg !168
  store i32 0, i32* %i, align 4, !dbg !168
  store i32 1202752652, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !169
  %8 = load i32, i32* %n, align 4, !dbg !171
  %cmp3 = icmp slt i32 %7, %8, !dbg !172
  %9 = select i1 %cmp3, i32 1141885641, i32 -491884537
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !173
  %11 = load i32, i32* %i, align 4, !dbg !175
  %add = add nsw i32 %11, 1, !dbg !176
  %idxprom = sext i32 %add to i64, !dbg !173
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !173
  %12 = load i8*, i8** %arrayidx, align 8, !dbg !173
  %call5 = call i32 @atoi(i8* %12), !dbg !177
  %13 = load i32*, i32** %values, align 8, !dbg !178
  %14 = load i32, i32* %i, align 4, !dbg !179
  %idxprom6 = sext i32 %14 to i64, !dbg !178
  %arrayidx7 = getelementptr inbounds i32, i32* %13, i64 %idxprom6, !dbg !178
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !180
  store i32 293736912, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !181
  %inc = add nsw i32 %15, 1, !dbg !181
  store i32 %inc, i32* %i, align 4, !dbg !181
  store i32 1202752652, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %median_index, metadata !182, metadata !DIExpression()), !dbg !183
  %16 = load i32, i32* %n, align 4, !dbg !184
  %sub8 = sub nsw i32 %16, 1, !dbg !185
  %div = sdiv i32 %sub8, 2, !dbg !186
  store i32 %div, i32* %median_index, align 4, !dbg !183
  call void @llvm.dbg.declare(metadata i32* %q3_index, metadata !187, metadata !DIExpression()), !dbg !188
  %17 = load i32, i32* %n, align 4, !dbg !189
  %sub9 = sub nsw i32 %17, 1, !dbg !190
  %mul10 = mul nsw i32 3, %sub9, !dbg !191
  %div11 = sdiv i32 %mul10, 4, !dbg !192
  store i32 %div11, i32* %q3_index, align 4, !dbg !188
  call void @llvm.dbg.declare(metadata i32* %median, metadata !193, metadata !DIExpression()), !dbg !194
  %18 = load i32*, i32** %values, align 8, !dbg !195
  %19 = load i32, i32* %n, align 4, !dbg !196
  %sub12 = sub nsw i32 %19, 1, !dbg !197
  %20 = load i32, i32* %median_index, align 4, !dbg !198
  %call13 = call i32 @quickselect(i32* %18, i32 0, i32 %sub12, i32 %20), !dbg !199
  store i32 %call13, i32* %median, align 4, !dbg !194
  call void @llvm.dbg.declare(metadata i32* %q3, metadata !200, metadata !DIExpression()), !dbg !201
  %21 = load i32*, i32** %values, align 8, !dbg !202
  %22 = load i32, i32* %n, align 4, !dbg !203
  %sub14 = sub nsw i32 %22, 1, !dbg !204
  %23 = load i32, i32* %q3_index, align 4, !dbg !205
  %call15 = call i32 @quickselect(i32* %21, i32 0, i32 %sub14, i32 %23), !dbg !206
  store i32 %call15, i32* %q3, align 4, !dbg !201
  call void @llvm.dbg.declare(metadata i32* %count_q3, metadata !207, metadata !DIExpression()), !dbg !208
  store i32 0, i32* %count_q3, align 4, !dbg !208
  call void @llvm.dbg.declare(metadata i32* %i16, metadata !209, metadata !DIExpression()), !dbg !211
  store i32 0, i32* %i16, align 4, !dbg !211
  store i32 1513499756, i32* %switchVar
  br label %loopEnd

for.cond17:                                       ; preds = %loopEntry
  %24 = load i32, i32* %i16, align 4, !dbg !212
  %25 = load i32, i32* %n, align 4, !dbg !214
  %cmp18 = icmp slt i32 %24, %25, !dbg !215
  %26 = select i1 %cmp18, i32 1002542313, i32 -1684368836
  store i32 %26, i32* %switchVar
  br label %loopEnd

for.body20:                                       ; preds = %loopEntry
  %27 = load i32*, i32** %values, align 8, !dbg !216
  %28 = load i32, i32* %i16, align 4, !dbg !219
  %idxprom21 = sext i32 %28 to i64, !dbg !216
  %arrayidx22 = getelementptr inbounds i32, i32* %27, i64 %idxprom21, !dbg !216
  %29 = load i32, i32* %arrayidx22, align 4, !dbg !216
  %30 = load i32, i32* %median, align 4, !dbg !220
  %cmp23 = icmp sgt i32 %29, %30, !dbg !221
  %31 = select i1 %cmp23, i32 1988040699, i32 1496149475
  store i32 %31, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %32 = load i32*, i32** %values, align 8, !dbg !222
  %33 = load i32, i32* %i16, align 4, !dbg !223
  %idxprom25 = sext i32 %33 to i64, !dbg !222
  %arrayidx26 = getelementptr inbounds i32, i32* %32, i64 %idxprom25, !dbg !222
  %34 = load i32, i32* %arrayidx26, align 4, !dbg !222
  %35 = load i32, i32* %q3, align 4, !dbg !224
  %cmp27 = icmp sle i32 %34, %35, !dbg !225
  %36 = select i1 %cmp27, i32 -2109251753, i32 1496149475
  store i32 %36, i32* %switchVar
  br label %loopEnd

if.then29:                                        ; preds = %loopEntry
  %37 = load i32, i32* %count_q3, align 4, !dbg !226
  %inc30 = add nsw i32 %37, 1, !dbg !226
  store i32 %inc30, i32* %count_q3, align 4, !dbg !226
  store i32 1496149475, i32* %switchVar
  br label %loopEnd

if.end31:                                         ; preds = %loopEntry
  store i32 476500158, i32* %switchVar
  br label %loopEnd

for.inc32:                                        ; preds = %loopEntry
  %38 = load i32, i32* %i16, align 4, !dbg !228
  %inc33 = add nsw i32 %38, 1, !dbg !228
  store i32 %inc33, i32* %i16, align 4, !dbg !228
  store i32 1513499756, i32* %switchVar
  br label %loopEnd

for.end34:                                        ; preds = %loopEntry
  %39 = load i32, i32* %count_q3, align 4, !dbg !229
  store i32 %39, i32* @result, align 4, !dbg !230
  %40 = load i32*, i32** %values, align 8, !dbg !231
  %41 = bitcast i32* %40 to i8*, !dbg !231
  call void @free(i8* %41), !dbg !232
  %call35 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !233
  store i32 0, i32* %retval, align 4, !dbg !234
  store i32 -1711351732, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %42 = load i32, i32* %retval, align 4, !dbg !235
  ret i32 %42, !dbg !235

loopEnd:                                          ; preds = %for.end34, %for.inc32, %if.end31, %if.then29, %land.lhs.true, %for.body20, %for.cond17, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_third_quartile.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/count_third_quartile.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !6, !6}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 25, type: !6)
!18 = !DILocation(line: 25, column: 16, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 25, type: !6)
!20 = !DILocation(line: 25, column: 24, scope: !14)
!21 = !DILocalVariable(name: "t", scope: !14, file: !9, line: 26, type: !7)
!22 = !DILocation(line: 26, column: 9, scope: !14)
!23 = !DILocation(line: 26, column: 14, scope: !14)
!24 = !DILocation(line: 26, column: 13, scope: !14)
!25 = !DILocation(line: 26, column: 23, scope: !14)
!26 = !DILocation(line: 26, column: 22, scope: !14)
!27 = !DILocation(line: 26, column: 18, scope: !14)
!28 = !DILocation(line: 26, column: 20, scope: !14)
!29 = !DILocation(line: 26, column: 31, scope: !14)
!30 = !DILocation(line: 26, column: 27, scope: !14)
!31 = !DILocation(line: 26, column: 29, scope: !14)
!32 = !DILocation(line: 27, column: 1, scope: !14)
!33 = distinct !DISubprogram(name: "partition", scope: !9, file: !9, line: 29, type: !34, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DISubroutineType(types: !35)
!35 = !{!7, !6, !7, !7, !7}
!36 = !DILocalVariable(name: "arr", arg: 1, scope: !33, file: !9, line: 29, type: !6)
!37 = !DILocation(line: 29, column: 19, scope: !33)
!38 = !DILocalVariable(name: "left", arg: 2, scope: !33, file: !9, line: 29, type: !7)
!39 = !DILocation(line: 29, column: 30, scope: !33)
!40 = !DILocalVariable(name: "right", arg: 3, scope: !33, file: !9, line: 29, type: !7)
!41 = !DILocation(line: 29, column: 40, scope: !33)
!42 = !DILocalVariable(name: "pivot_index", arg: 4, scope: !33, file: !9, line: 29, type: !7)
!43 = !DILocation(line: 29, column: 51, scope: !33)
!44 = !DILocalVariable(name: "pivot_value", scope: !33, file: !9, line: 30, type: !7)
!45 = !DILocation(line: 30, column: 9, scope: !33)
!46 = !DILocation(line: 30, column: 23, scope: !33)
!47 = !DILocation(line: 30, column: 27, scope: !33)
!48 = !DILocation(line: 31, column: 11, scope: !33)
!49 = !DILocation(line: 31, column: 15, scope: !33)
!50 = !DILocation(line: 31, column: 30, scope: !33)
!51 = !DILocation(line: 31, column: 34, scope: !33)
!52 = !DILocation(line: 31, column: 5, scope: !33)
!53 = !DILocalVariable(name: "store_index", scope: !33, file: !9, line: 32, type: !7)
!54 = !DILocation(line: 32, column: 9, scope: !33)
!55 = !DILocation(line: 32, column: 23, scope: !33)
!56 = !DILocalVariable(name: "i", scope: !57, file: !9, line: 33, type: !7)
!57 = distinct !DILexicalBlock(scope: !33, file: !9, line: 33, column: 5)
!58 = !DILocation(line: 33, column: 14, scope: !57)
!59 = !DILocation(line: 33, column: 18, scope: !57)
!60 = !DILocation(line: 33, column: 24, scope: !61)
!61 = distinct !DILexicalBlock(scope: !57, file: !9, line: 33, column: 5)
!62 = !DILocation(line: 33, column: 28, scope: !61)
!63 = !DILocation(line: 33, column: 26, scope: !61)
!64 = !DILocation(line: 34, column: 13, scope: !65)
!65 = distinct !DILexicalBlock(scope: !66, file: !9, line: 34, column: 13)
!66 = distinct !DILexicalBlock(scope: !61, file: !9, line: 33, column: 40)
!67 = !DILocation(line: 34, column: 17, scope: !65)
!68 = !DILocation(line: 34, column: 22, scope: !65)
!69 = !DILocation(line: 34, column: 20, scope: !65)
!70 = !DILocation(line: 35, column: 19, scope: !71)
!71 = distinct !DILexicalBlock(scope: !65, file: !9, line: 34, column: 35)
!72 = !DILocation(line: 35, column: 23, scope: !71)
!73 = !DILocation(line: 35, column: 38, scope: !71)
!74 = !DILocation(line: 35, column: 42, scope: !71)
!75 = !DILocation(line: 35, column: 13, scope: !71)
!76 = !DILocation(line: 36, column: 24, scope: !71)
!77 = !DILocation(line: 33, column: 35, scope: !61)
!78 = !DILocation(line: 39, column: 11, scope: !33)
!79 = !DILocation(line: 39, column: 15, scope: !33)
!80 = !DILocation(line: 39, column: 24, scope: !33)
!81 = !DILocation(line: 39, column: 28, scope: !33)
!82 = !DILocation(line: 39, column: 5, scope: !33)
!83 = !DILocation(line: 40, column: 12, scope: !33)
!84 = !DILocation(line: 40, column: 5, scope: !33)
!85 = distinct !DISubprogram(name: "quickselect", scope: !9, file: !9, line: 43, type: !34, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!86 = !DILocalVariable(name: "arr", arg: 1, scope: !85, file: !9, line: 43, type: !6)
!87 = !DILocation(line: 43, column: 21, scope: !85)
!88 = !DILocalVariable(name: "left", arg: 2, scope: !85, file: !9, line: 43, type: !7)
!89 = !DILocation(line: 43, column: 32, scope: !85)
!90 = !DILocalVariable(name: "right", arg: 3, scope: !85, file: !9, line: 43, type: !7)
!91 = !DILocation(line: 43, column: 42, scope: !85)
!92 = !DILocalVariable(name: "k", arg: 4, scope: !85, file: !9, line: 43, type: !7)
!93 = !DILocation(line: 43, column: 53, scope: !85)
!94 = !DILocation(line: 44, column: 12, scope: !85)
!95 = !DILocation(line: 44, column: 20, scope: !85)
!96 = !DILocation(line: 44, column: 17, scope: !85)
!97 = !DILocalVariable(name: "pivot_index", scope: !98, file: !9, line: 45, type: !7)
!98 = distinct !DILexicalBlock(scope: !85, file: !9, line: 44, column: 27)
!99 = !DILocation(line: 45, column: 13, scope: !98)
!100 = !DILocation(line: 45, column: 27, scope: !98)
!101 = !DILocation(line: 45, column: 35, scope: !98)
!102 = !DILocation(line: 45, column: 43, scope: !98)
!103 = !DILocation(line: 45, column: 41, scope: !98)
!104 = !DILocation(line: 45, column: 49, scope: !98)
!105 = !DILocation(line: 45, column: 32, scope: !98)
!106 = !DILocalVariable(name: "pivot_new_index", scope: !98, file: !9, line: 46, type: !7)
!107 = !DILocation(line: 46, column: 13, scope: !98)
!108 = !DILocation(line: 46, column: 41, scope: !98)
!109 = !DILocation(line: 46, column: 46, scope: !98)
!110 = !DILocation(line: 46, column: 52, scope: !98)
!111 = !DILocation(line: 46, column: 59, scope: !98)
!112 = !DILocation(line: 46, column: 31, scope: !98)
!113 = !DILocation(line: 47, column: 13, scope: !114)
!114 = distinct !DILexicalBlock(scope: !98, file: !9, line: 47, column: 13)
!115 = !DILocation(line: 47, column: 32, scope: !114)
!116 = !DILocation(line: 47, column: 29, scope: !114)
!117 = !DILocation(line: 48, column: 20, scope: !118)
!118 = distinct !DILexicalBlock(scope: !114, file: !9, line: 47, column: 35)
!119 = !DILocation(line: 48, column: 24, scope: !118)
!120 = !DILocation(line: 48, column: 13, scope: !118)
!121 = !DILocation(line: 49, column: 20, scope: !122)
!122 = distinct !DILexicalBlock(scope: !114, file: !9, line: 49, column: 20)
!123 = !DILocation(line: 49, column: 38, scope: !122)
!124 = !DILocation(line: 49, column: 36, scope: !122)
!125 = !DILocation(line: 50, column: 20, scope: !126)
!126 = distinct !DILexicalBlock(scope: !122, file: !9, line: 49, column: 41)
!127 = !DILocation(line: 50, column: 36, scope: !126)
!128 = !DILocation(line: 50, column: 18, scope: !126)
!129 = !DILocation(line: 52, column: 21, scope: !130)
!130 = distinct !DILexicalBlock(scope: !122, file: !9, line: 51, column: 16)
!131 = !DILocation(line: 52, column: 37, scope: !130)
!132 = !DILocation(line: 52, column: 19, scope: !130)
!133 = !DILocation(line: 55, column: 12, scope: !85)
!134 = !DILocation(line: 55, column: 16, scope: !85)
!135 = !DILocation(line: 55, column: 5, scope: !85)
!136 = !DILocation(line: 56, column: 1, scope: !85)
!137 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 58, type: !138, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!138 = !DISubroutineType(types: !139)
!139 = !{!7, !7, !140}
!140 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 64)
!141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !142, size: 64)
!142 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!143 = !DILocalVariable(name: "argc", arg: 1, scope: !137, file: !9, line: 58, type: !7)
!144 = !DILocation(line: 58, column: 14, scope: !137)
!145 = !DILocalVariable(name: "argv", arg: 2, scope: !137, file: !9, line: 58, type: !140)
!146 = !DILocation(line: 58, column: 26, scope: !137)
!147 = !DILocation(line: 59, column: 9, scope: !148)
!148 = distinct !DILexicalBlock(scope: !137, file: !9, line: 59, column: 9)
!149 = !DILocation(line: 59, column: 14, scope: !148)
!150 = !DILocation(line: 60, column: 9, scope: !151)
!151 = distinct !DILexicalBlock(scope: !148, file: !9, line: 59, column: 20)
!152 = !DILocalVariable(name: "n", scope: !137, file: !9, line: 63, type: !7)
!153 = !DILocation(line: 63, column: 9, scope: !137)
!154 = !DILocation(line: 63, column: 13, scope: !137)
!155 = !DILocation(line: 63, column: 18, scope: !137)
!156 = !DILocalVariable(name: "values", scope: !137, file: !9, line: 64, type: !6)
!157 = !DILocation(line: 64, column: 10, scope: !137)
!158 = !DILocation(line: 64, column: 33, scope: !137)
!159 = !DILocation(line: 64, column: 35, scope: !137)
!160 = !DILocation(line: 64, column: 26, scope: !137)
!161 = !DILocation(line: 64, column: 19, scope: !137)
!162 = !DILocation(line: 65, column: 10, scope: !163)
!163 = distinct !DILexicalBlock(scope: !137, file: !9, line: 65, column: 9)
!164 = !DILocation(line: 66, column: 9, scope: !165)
!165 = distinct !DILexicalBlock(scope: !163, file: !9, line: 65, column: 18)
!166 = !DILocalVariable(name: "i", scope: !167, file: !9, line: 69, type: !7)
!167 = distinct !DILexicalBlock(scope: !137, file: !9, line: 69, column: 5)
!168 = !DILocation(line: 69, column: 14, scope: !167)
!169 = !DILocation(line: 69, column: 21, scope: !170)
!170 = distinct !DILexicalBlock(scope: !167, file: !9, line: 69, column: 5)
!171 = !DILocation(line: 69, column: 25, scope: !170)
!172 = !DILocation(line: 69, column: 23, scope: !170)
!173 = !DILocation(line: 70, column: 26, scope: !174)
!174 = distinct !DILexicalBlock(scope: !170, file: !9, line: 69, column: 33)
!175 = !DILocation(line: 70, column: 31, scope: !174)
!176 = !DILocation(line: 70, column: 33, scope: !174)
!177 = !DILocation(line: 70, column: 21, scope: !174)
!178 = !DILocation(line: 70, column: 9, scope: !174)
!179 = !DILocation(line: 70, column: 16, scope: !174)
!180 = !DILocation(line: 70, column: 19, scope: !174)
!181 = !DILocation(line: 69, column: 28, scope: !170)
!182 = !DILocalVariable(name: "median_index", scope: !137, file: !9, line: 73, type: !7)
!183 = !DILocation(line: 73, column: 9, scope: !137)
!184 = !DILocation(line: 73, column: 25, scope: !137)
!185 = !DILocation(line: 73, column: 27, scope: !137)
!186 = !DILocation(line: 73, column: 32, scope: !137)
!187 = !DILocalVariable(name: "q3_index", scope: !137, file: !9, line: 74, type: !7)
!188 = !DILocation(line: 74, column: 9, scope: !137)
!189 = !DILocation(line: 74, column: 25, scope: !137)
!190 = !DILocation(line: 74, column: 27, scope: !137)
!191 = !DILocation(line: 74, column: 22, scope: !137)
!192 = !DILocation(line: 74, column: 32, scope: !137)
!193 = !DILocalVariable(name: "median", scope: !137, file: !9, line: 76, type: !7)
!194 = !DILocation(line: 76, column: 9, scope: !137)
!195 = !DILocation(line: 76, column: 30, scope: !137)
!196 = !DILocation(line: 76, column: 41, scope: !137)
!197 = !DILocation(line: 76, column: 43, scope: !137)
!198 = !DILocation(line: 76, column: 48, scope: !137)
!199 = !DILocation(line: 76, column: 18, scope: !137)
!200 = !DILocalVariable(name: "q3", scope: !137, file: !9, line: 77, type: !7)
!201 = !DILocation(line: 77, column: 9, scope: !137)
!202 = !DILocation(line: 77, column: 26, scope: !137)
!203 = !DILocation(line: 77, column: 37, scope: !137)
!204 = !DILocation(line: 77, column: 39, scope: !137)
!205 = !DILocation(line: 77, column: 44, scope: !137)
!206 = !DILocation(line: 77, column: 14, scope: !137)
!207 = !DILocalVariable(name: "count_q3", scope: !137, file: !9, line: 79, type: !7)
!208 = !DILocation(line: 79, column: 9, scope: !137)
!209 = !DILocalVariable(name: "i", scope: !210, file: !9, line: 80, type: !7)
!210 = distinct !DILexicalBlock(scope: !137, file: !9, line: 80, column: 5)
!211 = !DILocation(line: 80, column: 14, scope: !210)
!212 = !DILocation(line: 80, column: 21, scope: !213)
!213 = distinct !DILexicalBlock(scope: !210, file: !9, line: 80, column: 5)
!214 = !DILocation(line: 80, column: 25, scope: !213)
!215 = !DILocation(line: 80, column: 23, scope: !213)
!216 = !DILocation(line: 81, column: 13, scope: !217)
!217 = distinct !DILexicalBlock(scope: !218, file: !9, line: 81, column: 13)
!218 = distinct !DILexicalBlock(scope: !213, file: !9, line: 80, column: 33)
!219 = !DILocation(line: 81, column: 20, scope: !217)
!220 = !DILocation(line: 81, column: 25, scope: !217)
!221 = !DILocation(line: 81, column: 23, scope: !217)
!222 = !DILocation(line: 81, column: 35, scope: !217)
!223 = !DILocation(line: 81, column: 42, scope: !217)
!224 = !DILocation(line: 81, column: 48, scope: !217)
!225 = !DILocation(line: 81, column: 45, scope: !217)
!226 = !DILocation(line: 82, column: 21, scope: !227)
!227 = distinct !DILexicalBlock(scope: !217, file: !9, line: 81, column: 52)
!228 = !DILocation(line: 80, column: 28, scope: !213)
!229 = !DILocation(line: 86, column: 14, scope: !137)
!230 = !DILocation(line: 86, column: 12, scope: !137)
!231 = !DILocation(line: 88, column: 10, scope: !137)
!232 = !DILocation(line: 88, column: 5, scope: !137)
!233 = !DILocation(line: 90, column: 5, scope: !137)
!234 = !DILocation(line: 92, column: 5, scope: !137)
!235 = !DILocation(line: 93, column: 1, scope: !137)

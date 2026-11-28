; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32 }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_prime(i32 %n) #0 !dbg !18 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !21, metadata !DIExpression()), !dbg !22
  %0 = load i32, i32* %n.addr, align 4, !dbg !23
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1206600007, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar13 = load i32, i32* %switchVar
  switch i32 %switchVar13, label %switchDefault [
    i32 1206600007, label %first
    i32 -364850347, label %if.then
    i32 -314311412, label %if.end
    i32 -1878220648, label %lor.lhs.false
    i32 -1255893176, label %if.then3
    i32 1552610639, label %if.end4
    i32 1050250856, label %if.then6
    i32 144278228, label %if.end7
    i32 743669130, label %for.cond
    i32 1836776263, label %for.body
    i32 610143295, label %if.then11
    i32 -1704089582, label %if.end12
    i32 -324221374, label %for.inc
    i32 -1310351111, label %for.end
    i32 498226919, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp slt i32 %.reload, 2, !dbg !25
  %1 = select i1 %cmp, i32 -364850347, i32 -314311412
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !26
  store i32 498226919, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %2 = load i32, i32* %n.addr, align 4, !dbg !27
  %cmp1 = icmp eq i32 %2, 2, !dbg !29
  %3 = select i1 %cmp1, i32 -1255893176, i32 -1878220648
  store i32 %3, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %4 = load i32, i32* %n.addr, align 4, !dbg !30
  %cmp2 = icmp eq i32 %4, 3, !dbg !31
  %5 = select i1 %cmp2, i32 -1255893176, i32 1552610639
  store i32 %5, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !32
  store i32 498226919, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  %6 = load i32, i32* %n.addr, align 4, !dbg !33
  %rem = srem i32 %6, 2, !dbg !35
  %cmp5 = icmp eq i32 %rem, 0, !dbg !36
  %7 = select i1 %cmp5, i32 1050250856, i32 144278228
  store i32 %7, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !37
  store i32 498226919, i32* %switchVar
  br label %loopEnd

if.end7:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !38, metadata !DIExpression()), !dbg !40
  store i32 3, i32* %i, align 4, !dbg !40
  store i32 743669130, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %8 = load i32, i32* %i, align 4, !dbg !41
  %9 = load i32, i32* %i, align 4, !dbg !43
  %mul = mul nsw i32 %8, %9, !dbg !44
  %10 = load i32, i32* %n.addr, align 4, !dbg !45
  %cmp8 = icmp sle i32 %mul, %10, !dbg !46
  %11 = select i1 %cmp8, i32 1836776263, i32 -1310351111
  store i32 %11, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %12 = load i32, i32* %n.addr, align 4, !dbg !47
  %13 = load i32, i32* %i, align 4, !dbg !50
  %rem9 = srem i32 %12, %13, !dbg !51
  %cmp10 = icmp eq i32 %rem9, 0, !dbg !52
  %14 = select i1 %cmp10, i32 610143295, i32 -1704089582
  store i32 %14, i32* %switchVar
  br label %loopEnd

if.then11:                                        ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !53
  store i32 498226919, i32* %switchVar
  br label %loopEnd

if.end12:                                         ; preds = %loopEntry
  store i32 -324221374, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !54
  %add = add nsw i32 %15, 2, !dbg !54
  store i32 %add, i32* %i, align 4, !dbg !54
  store i32 743669130, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !55
  store i32 498226919, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %16 = load i32, i32* %retval, align 4, !dbg !56
  ret i32 %16, !dbg !56

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end12, %if.then11, %for.body, %for.cond, %if.end7, %if.then6, %if.end4, %if.then3, %lor.lhs.false, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !57 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %hist = alloca %struct.Pair*, align 8
  %hist_size = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %found = alloca i32, align 4
  %j = alloca i32, align 4
  %prime_freq_count = alloca i32, align 4
  %i33 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !63, metadata !DIExpression()), !dbg !64
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !65, metadata !DIExpression()), !dbg !66
  %0 = load i32, i32* %argc.addr, align 4, !dbg !67
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1734971346, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar50 = load i32, i32* %switchVar
  switch i32 %switchVar50, label %switchDefault [
    i32 1734971346, label %first
    i32 -1435472451, label %if.then
    i32 1015087693, label %if.end
    i32 -1177971456, label %if.then1
    i32 1934592235, label %if.end2
    i32 -1533207330, label %for.cond
    i32 1110989715, label %for.body
    i32 1052906860, label %for.cond6
    i32 1261786865, label %for.body9
    i32 513823160, label %if.then15
    i32 -599773258, label %if.end18
    i32 -1983003820, label %for.inc
    i32 -446104793, label %for.end
    i32 -1611605793, label %if.then21
    i32 953372520, label %if.end29
    i32 364542411, label %for.inc30
    i32 1314416913, label %for.end32
    i32 1908773403, label %for.cond34
    i32 -1549880289, label %for.body37
    i32 -1358682451, label %if.then43
    i32 -922726575, label %if.end45
    i32 1788325614, label %for.inc46
    i32 620602030, label %for.end48
    i32 -2133989959, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !69
  %1 = select i1 %cmp, i32 -1435472451, i32 1015087693
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !70
  store i32 -2133989959, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata %struct.Pair** %hist, metadata !72, metadata !DIExpression()), !dbg !73
  %2 = load i32, i32* %argc.addr, align 4, !dbg !74
  %sub = sub nsw i32 %2, 1, !dbg !75
  %conv = sext i32 %sub to i64, !dbg !76
  %mul = mul i64 %conv, 8, !dbg !77
  %call = call i8* @malloc(i64 %mul), !dbg !78
  %3 = bitcast i8* %call to %struct.Pair*, !dbg !79
  store %struct.Pair* %3, %struct.Pair** %hist, align 8, !dbg !73
  %4 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !80
  %tobool = icmp ne %struct.Pair* %4, null, !dbg !80
  %5 = select i1 %tobool, i32 1934592235, i32 -1177971456
  store i32 %5, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !82
  store i32 -2133989959, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %hist_size, metadata !84, metadata !DIExpression()), !dbg !85
  store i32 0, i32* %hist_size, align 4, !dbg !85
  call void @llvm.dbg.declare(metadata i32* %i, metadata !86, metadata !DIExpression()), !dbg !88
  store i32 1, i32* %i, align 4, !dbg !88
  store i32 -1533207330, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %6 = load i32, i32* %i, align 4, !dbg !89
  %7 = load i32, i32* %argc.addr, align 4, !dbg !91
  %cmp3 = icmp slt i32 %6, %7, !dbg !92
  %8 = select i1 %cmp3, i32 1110989715, i32 1314416913
  store i32 %8, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !93, metadata !DIExpression()), !dbg !95
  %9 = load i8**, i8*** %argv.addr, align 8, !dbg !96
  %10 = load i32, i32* %i, align 4, !dbg !97
  %idxprom = sext i32 %10 to i64, !dbg !96
  %arrayidx = getelementptr inbounds i8*, i8** %9, i64 %idxprom, !dbg !96
  %11 = load i8*, i8** %arrayidx, align 8, !dbg !96
  %call5 = call i32 @atoi(i8* %11), !dbg !98
  store i32 %call5, i32* %value, align 4, !dbg !95
  call void @llvm.dbg.declare(metadata i32* %found, metadata !99, metadata !DIExpression()), !dbg !100
  store i32 0, i32* %found, align 4, !dbg !100
  call void @llvm.dbg.declare(metadata i32* %j, metadata !101, metadata !DIExpression()), !dbg !103
  store i32 0, i32* %j, align 4, !dbg !103
  store i32 1052906860, i32* %switchVar
  br label %loopEnd

for.cond6:                                        ; preds = %loopEntry
  %12 = load i32, i32* %j, align 4, !dbg !104
  %13 = load i32, i32* %hist_size, align 4, !dbg !106
  %cmp7 = icmp slt i32 %12, %13, !dbg !107
  %14 = select i1 %cmp7, i32 1261786865, i32 -446104793
  store i32 %14, i32* %switchVar
  br label %loopEnd

for.body9:                                        ; preds = %loopEntry
  %15 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !108
  %16 = load i32, i32* %j, align 4, !dbg !111
  %idxprom10 = sext i32 %16 to i64, !dbg !108
  %arrayidx11 = getelementptr inbounds %struct.Pair, %struct.Pair* %15, i64 %idxprom10, !dbg !108
  %value12 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11, i32 0, i32 0, !dbg !112
  %17 = load i32, i32* %value12, align 4, !dbg !112
  %18 = load i32, i32* %value, align 4, !dbg !113
  %cmp13 = icmp eq i32 %17, %18, !dbg !114
  %19 = select i1 %cmp13, i32 513823160, i32 -599773258
  store i32 %19, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %20 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !115
  %21 = load i32, i32* %j, align 4, !dbg !117
  %idxprom16 = sext i32 %21 to i64, !dbg !115
  %arrayidx17 = getelementptr inbounds %struct.Pair, %struct.Pair* %20, i64 %idxprom16, !dbg !115
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17, i32 0, i32 1, !dbg !118
  %22 = load i32, i32* %count, align 4, !dbg !119
  %inc = add nsw i32 %22, 1, !dbg !119
  store i32 %inc, i32* %count, align 4, !dbg !119
  store i32 1, i32* %found, align 4, !dbg !120
  store i32 -446104793, i32* %switchVar
  br label %loopEnd

if.end18:                                         ; preds = %loopEntry
  store i32 -1983003820, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %23 = load i32, i32* %j, align 4, !dbg !121
  %inc19 = add nsw i32 %23, 1, !dbg !121
  store i32 %inc19, i32* %j, align 4, !dbg !121
  store i32 1052906860, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %24 = load i32, i32* %found, align 4, !dbg !122
  %tobool20 = icmp ne i32 %24, 0, !dbg !122
  %25 = select i1 %tobool20, i32 953372520, i32 -1611605793
  store i32 %25, i32* %switchVar
  br label %loopEnd

if.then21:                                        ; preds = %loopEntry
  %26 = load i32, i32* %value, align 4, !dbg !124
  %27 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !126
  %28 = load i32, i32* %hist_size, align 4, !dbg !127
  %idxprom22 = sext i32 %28 to i64, !dbg !126
  %arrayidx23 = getelementptr inbounds %struct.Pair, %struct.Pair* %27, i64 %idxprom22, !dbg !126
  %value24 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23, i32 0, i32 0, !dbg !128
  store i32 %26, i32* %value24, align 4, !dbg !129
  %29 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !130
  %30 = load i32, i32* %hist_size, align 4, !dbg !131
  %idxprom25 = sext i32 %30 to i64, !dbg !130
  %arrayidx26 = getelementptr inbounds %struct.Pair, %struct.Pair* %29, i64 %idxprom25, !dbg !130
  %count27 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26, i32 0, i32 1, !dbg !132
  store i32 1, i32* %count27, align 4, !dbg !133
  %31 = load i32, i32* %hist_size, align 4, !dbg !134
  %inc28 = add nsw i32 %31, 1, !dbg !134
  store i32 %inc28, i32* %hist_size, align 4, !dbg !134
  store i32 953372520, i32* %switchVar
  br label %loopEnd

if.end29:                                         ; preds = %loopEntry
  store i32 364542411, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %32 = load i32, i32* %i, align 4, !dbg !135
  %inc31 = add nsw i32 %32, 1, !dbg !135
  store i32 %inc31, i32* %i, align 4, !dbg !135
  store i32 -1533207330, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %prime_freq_count, metadata !136, metadata !DIExpression()), !dbg !137
  store i32 0, i32* %prime_freq_count, align 4, !dbg !137
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !138, metadata !DIExpression()), !dbg !140
  store i32 0, i32* %i33, align 4, !dbg !140
  store i32 1908773403, i32* %switchVar
  br label %loopEnd

for.cond34:                                       ; preds = %loopEntry
  %33 = load i32, i32* %i33, align 4, !dbg !141
  %34 = load i32, i32* %hist_size, align 4, !dbg !143
  %cmp35 = icmp slt i32 %33, %34, !dbg !144
  %35 = select i1 %cmp35, i32 -1549880289, i32 620602030
  store i32 %35, i32* %switchVar
  br label %loopEnd

for.body37:                                       ; preds = %loopEntry
  %36 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !145
  %37 = load i32, i32* %i33, align 4, !dbg !148
  %idxprom38 = sext i32 %37 to i64, !dbg !145
  %arrayidx39 = getelementptr inbounds %struct.Pair, %struct.Pair* %36, i64 %idxprom38, !dbg !145
  %count40 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx39, i32 0, i32 1, !dbg !149
  %38 = load i32, i32* %count40, align 4, !dbg !149
  %call41 = call i32 @is_prime(i32 %38), !dbg !150
  %tobool42 = icmp ne i32 %call41, 0, !dbg !150
  %39 = select i1 %tobool42, i32 -1358682451, i32 -922726575
  store i32 %39, i32* %switchVar
  br label %loopEnd

if.then43:                                        ; preds = %loopEntry
  %40 = load i32, i32* %prime_freq_count, align 4, !dbg !151
  %inc44 = add nsw i32 %40, 1, !dbg !151
  store i32 %inc44, i32* %prime_freq_count, align 4, !dbg !151
  store i32 -922726575, i32* %switchVar
  br label %loopEnd

if.end45:                                         ; preds = %loopEntry
  store i32 1788325614, i32* %switchVar
  br label %loopEnd

for.inc46:                                        ; preds = %loopEntry
  %41 = load i32, i32* %i33, align 4, !dbg !153
  %inc47 = add nsw i32 %41, 1, !dbg !153
  store i32 %inc47, i32* %i33, align 4, !dbg !153
  store i32 1908773403, i32* %switchVar
  br label %loopEnd

for.end48:                                        ; preds = %loopEntry
  %42 = load i32, i32* %prime_freq_count, align 4, !dbg !154
  store i32 %42, i32* @result, align 4, !dbg !155
  %43 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !156
  %44 = bitcast %struct.Pair* %43 to i8*, !dbg !156
  call void @free(i8* %44), !dbg !157
  %call49 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !158
  store i32 0, i32* %retval, align 4, !dbg !159
  store i32 -2133989959, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %45 = load i32, i32* %retval, align 4, !dbg !160
  ret i32 %45, !dbg !160

loopEnd:                                          ; preds = %for.end48, %for.inc46, %if.end45, %if.then43, %for.body37, %for.cond34, %for.end32, %for.inc30, %if.end29, %if.then21, %for.end, %for.inc, %if.end18, %if.then15, %for.body9, %for.cond6, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!llvm.module.flags = !{!14, !15, !16}
!llvm.ident = !{!17}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !{!0}
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "is_prime", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!11, !11}
!21 = !DILocalVariable(name: "n", arg: 1, scope: !18, file: !8, line: 32, type: !11)
!22 = !DILocation(line: 32, column: 18, scope: !18)
!23 = !DILocation(line: 33, column: 9, scope: !24)
!24 = distinct !DILexicalBlock(scope: !18, file: !8, line: 33, column: 9)
!25 = !DILocation(line: 33, column: 11, scope: !24)
!26 = !DILocation(line: 33, column: 16, scope: !24)
!27 = !DILocation(line: 34, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !18, file: !8, line: 34, column: 9)
!29 = !DILocation(line: 34, column: 11, scope: !28)
!30 = !DILocation(line: 34, column: 19, scope: !28)
!31 = !DILocation(line: 34, column: 21, scope: !28)
!32 = !DILocation(line: 34, column: 27, scope: !28)
!33 = !DILocation(line: 35, column: 9, scope: !34)
!34 = distinct !DILexicalBlock(scope: !18, file: !8, line: 35, column: 9)
!35 = !DILocation(line: 35, column: 11, scope: !34)
!36 = !DILocation(line: 35, column: 15, scope: !34)
!37 = !DILocation(line: 35, column: 21, scope: !34)
!38 = !DILocalVariable(name: "i", scope: !39, file: !8, line: 36, type: !11)
!39 = distinct !DILexicalBlock(scope: !18, file: !8, line: 36, column: 5)
!40 = !DILocation(line: 36, column: 14, scope: !39)
!41 = !DILocation(line: 36, column: 21, scope: !42)
!42 = distinct !DILexicalBlock(scope: !39, file: !8, line: 36, column: 5)
!43 = !DILocation(line: 36, column: 25, scope: !42)
!44 = !DILocation(line: 36, column: 23, scope: !42)
!45 = !DILocation(line: 36, column: 30, scope: !42)
!46 = !DILocation(line: 36, column: 27, scope: !42)
!47 = !DILocation(line: 37, column: 13, scope: !48)
!48 = distinct !DILexicalBlock(scope: !49, file: !8, line: 37, column: 13)
!49 = distinct !DILexicalBlock(scope: !42, file: !8, line: 36, column: 41)
!50 = !DILocation(line: 37, column: 17, scope: !48)
!51 = !DILocation(line: 37, column: 15, scope: !48)
!52 = !DILocation(line: 37, column: 19, scope: !48)
!53 = !DILocation(line: 37, column: 25, scope: !48)
!54 = !DILocation(line: 36, column: 35, scope: !42)
!55 = !DILocation(line: 39, column: 5, scope: !18)
!56 = !DILocation(line: 40, column: 1, scope: !18)
!57 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 42, type: !58, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!58 = !DISubroutineType(types: !59)
!59 = !{!11, !11, !60}
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 64)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!62 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!63 = !DILocalVariable(name: "argc", arg: 1, scope: !57, file: !8, line: 42, type: !11)
!64 = !DILocation(line: 42, column: 14, scope: !57)
!65 = !DILocalVariable(name: "argv", arg: 2, scope: !57, file: !8, line: 42, type: !60)
!66 = !DILocation(line: 42, column: 26, scope: !57)
!67 = !DILocation(line: 43, column: 9, scope: !68)
!68 = distinct !DILexicalBlock(scope: !57, file: !8, line: 43, column: 9)
!69 = !DILocation(line: 43, column: 14, scope: !68)
!70 = !DILocation(line: 44, column: 9, scope: !71)
!71 = distinct !DILexicalBlock(scope: !68, file: !8, line: 43, column: 20)
!72 = !DILocalVariable(name: "hist", scope: !57, file: !8, line: 48, type: !6)
!73 = !DILocation(line: 48, column: 18, scope: !57)
!74 = !DILocation(line: 48, column: 48, scope: !57)
!75 = !DILocation(line: 48, column: 53, scope: !57)
!76 = !DILocation(line: 48, column: 47, scope: !57)
!77 = !DILocation(line: 48, column: 58, scope: !57)
!78 = !DILocation(line: 48, column: 40, scope: !57)
!79 = !DILocation(line: 48, column: 25, scope: !57)
!80 = !DILocation(line: 49, column: 10, scope: !81)
!81 = distinct !DILexicalBlock(scope: !57, file: !8, line: 49, column: 9)
!82 = !DILocation(line: 50, column: 9, scope: !83)
!83 = distinct !DILexicalBlock(scope: !81, file: !8, line: 49, column: 16)
!84 = !DILocalVariable(name: "hist_size", scope: !57, file: !8, line: 53, type: !11)
!85 = !DILocation(line: 53, column: 9, scope: !57)
!86 = !DILocalVariable(name: "i", scope: !87, file: !8, line: 55, type: !11)
!87 = distinct !DILexicalBlock(scope: !57, file: !8, line: 55, column: 5)
!88 = !DILocation(line: 55, column: 14, scope: !87)
!89 = !DILocation(line: 55, column: 21, scope: !90)
!90 = distinct !DILexicalBlock(scope: !87, file: !8, line: 55, column: 5)
!91 = !DILocation(line: 55, column: 25, scope: !90)
!92 = !DILocation(line: 55, column: 23, scope: !90)
!93 = !DILocalVariable(name: "value", scope: !94, file: !8, line: 56, type: !11)
!94 = distinct !DILexicalBlock(scope: !90, file: !8, line: 55, column: 36)
!95 = !DILocation(line: 56, column: 13, scope: !94)
!96 = !DILocation(line: 56, column: 26, scope: !94)
!97 = !DILocation(line: 56, column: 31, scope: !94)
!98 = !DILocation(line: 56, column: 21, scope: !94)
!99 = !DILocalVariable(name: "found", scope: !94, file: !8, line: 57, type: !11)
!100 = !DILocation(line: 57, column: 13, scope: !94)
!101 = !DILocalVariable(name: "j", scope: !102, file: !8, line: 58, type: !11)
!102 = distinct !DILexicalBlock(scope: !94, file: !8, line: 58, column: 9)
!103 = !DILocation(line: 58, column: 18, scope: !102)
!104 = !DILocation(line: 58, column: 25, scope: !105)
!105 = distinct !DILexicalBlock(scope: !102, file: !8, line: 58, column: 9)
!106 = !DILocation(line: 58, column: 29, scope: !105)
!107 = !DILocation(line: 58, column: 27, scope: !105)
!108 = !DILocation(line: 59, column: 17, scope: !109)
!109 = distinct !DILexicalBlock(scope: !110, file: !8, line: 59, column: 17)
!110 = distinct !DILexicalBlock(scope: !105, file: !8, line: 58, column: 45)
!111 = !DILocation(line: 59, column: 22, scope: !109)
!112 = !DILocation(line: 59, column: 25, scope: !109)
!113 = !DILocation(line: 59, column: 34, scope: !109)
!114 = !DILocation(line: 59, column: 31, scope: !109)
!115 = !DILocation(line: 60, column: 17, scope: !116)
!116 = distinct !DILexicalBlock(scope: !109, file: !8, line: 59, column: 41)
!117 = !DILocation(line: 60, column: 22, scope: !116)
!118 = !DILocation(line: 60, column: 25, scope: !116)
!119 = !DILocation(line: 60, column: 30, scope: !116)
!120 = !DILocation(line: 61, column: 23, scope: !116)
!121 = !DILocation(line: 58, column: 40, scope: !105)
!122 = !DILocation(line: 65, column: 14, scope: !123)
!123 = distinct !DILexicalBlock(scope: !94, file: !8, line: 65, column: 13)
!124 = !DILocation(line: 66, column: 37, scope: !125)
!125 = distinct !DILexicalBlock(scope: !123, file: !8, line: 65, column: 21)
!126 = !DILocation(line: 66, column: 13, scope: !125)
!127 = !DILocation(line: 66, column: 18, scope: !125)
!128 = !DILocation(line: 66, column: 29, scope: !125)
!129 = !DILocation(line: 66, column: 35, scope: !125)
!130 = !DILocation(line: 67, column: 13, scope: !125)
!131 = !DILocation(line: 67, column: 18, scope: !125)
!132 = !DILocation(line: 67, column: 29, scope: !125)
!133 = !DILocation(line: 67, column: 35, scope: !125)
!134 = !DILocation(line: 68, column: 22, scope: !125)
!135 = !DILocation(line: 55, column: 31, scope: !90)
!136 = !DILocalVariable(name: "prime_freq_count", scope: !57, file: !8, line: 73, type: !11)
!137 = !DILocation(line: 73, column: 9, scope: !57)
!138 = !DILocalVariable(name: "i", scope: !139, file: !8, line: 74, type: !11)
!139 = distinct !DILexicalBlock(scope: !57, file: !8, line: 74, column: 5)
!140 = !DILocation(line: 74, column: 14, scope: !139)
!141 = !DILocation(line: 74, column: 21, scope: !142)
!142 = distinct !DILexicalBlock(scope: !139, file: !8, line: 74, column: 5)
!143 = !DILocation(line: 74, column: 25, scope: !142)
!144 = !DILocation(line: 74, column: 23, scope: !142)
!145 = !DILocation(line: 75, column: 22, scope: !146)
!146 = distinct !DILexicalBlock(scope: !147, file: !8, line: 75, column: 13)
!147 = distinct !DILexicalBlock(scope: !142, file: !8, line: 74, column: 41)
!148 = !DILocation(line: 75, column: 27, scope: !146)
!149 = !DILocation(line: 75, column: 30, scope: !146)
!150 = !DILocation(line: 75, column: 13, scope: !146)
!151 = !DILocation(line: 76, column: 29, scope: !152)
!152 = distinct !DILexicalBlock(scope: !146, file: !8, line: 75, column: 38)
!153 = !DILocation(line: 74, column: 36, scope: !142)
!154 = !DILocation(line: 80, column: 14, scope: !57)
!155 = !DILocation(line: 80, column: 12, scope: !57)
!156 = !DILocation(line: 82, column: 10, scope: !57)
!157 = !DILocation(line: 82, column: 5, scope: !57)
!158 = !DILocation(line: 84, column: 5, scope: !57)
!159 = !DILocation(line: 86, column: 5, scope: !57)
!160 = !DILocation(line: 87, column: 1, scope: !57)

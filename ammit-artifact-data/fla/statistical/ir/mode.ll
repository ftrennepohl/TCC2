; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/mode.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/mode.c"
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
define dso_local void @quicksort(i32* %arr, i32 %left, i32 %right) #0 !dbg !33 {
entry:
  %.reg2mem30 = alloca i32
  %.reg2mem = alloca i32
  %arr.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %pivot = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !36, metadata !DIExpression()), !dbg !37
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !38, metadata !DIExpression()), !dbg !39
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !40, metadata !DIExpression()), !dbg !41
  %0 = load i32, i32* %left.addr, align 4, !dbg !42
  store i32 %0, i32* %.reg2mem
  %1 = load i32, i32* %right.addr, align 4, !dbg !44
  store i32 %1, i32* %.reg2mem30
  %switchVar = alloca i32
  store i32 1079451936, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar29 = load i32, i32* %switchVar
  switch i32 %switchVar29, label %switchDefault [
    i32 1079451936, label %first
    i32 1231576859, label %if.then
    i32 -2103933141, label %if.end
    i32 -174026955, label %while.cond
    i32 666974738, label %while.body
    i32 -1143353199, label %while.cond2
    i32 -1407615381, label %while.body6
    i32 978467079, label %while.end
    i32 212192632, label %while.cond7
    i32 -876802982, label %while.body11
    i32 127292845, label %while.end12
    i32 951168627, label %if.then14
    i32 48661419, label %if.end21
    i32 -35615198, label %while.end22
    i32 1995770562, label %if.then24
    i32 1993134303, label %if.end25
    i32 -324447269, label %if.then27
    i32 297991422, label %if.end28
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %.reload31 = load volatile i32, i32* %.reg2mem30
  %cmp = icmp sge i32 %.reload, %.reload31, !dbg !45
  %2 = select i1 %cmp, i32 1231576859, i32 -2103933141
  store i32 %2, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 297991422, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %pivot, metadata !46, metadata !DIExpression()), !dbg !47
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !48
  %4 = load i32, i32* %left.addr, align 4, !dbg !49
  %5 = load i32, i32* %right.addr, align 4, !dbg !50
  %add = add nsw i32 %4, %5, !dbg !51
  %div = sdiv i32 %add, 2, !dbg !52
  %idxprom = sext i32 %div to i64, !dbg !48
  %arrayidx = getelementptr inbounds i32, i32* %3, i64 %idxprom, !dbg !48
  %6 = load i32, i32* %arrayidx, align 4, !dbg !48
  store i32 %6, i32* %pivot, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata i32* %i, metadata !53, metadata !DIExpression()), !dbg !54
  %7 = load i32, i32* %left.addr, align 4, !dbg !55
  store i32 %7, i32* %i, align 4, !dbg !54
  call void @llvm.dbg.declare(metadata i32* %j, metadata !56, metadata !DIExpression()), !dbg !57
  %8 = load i32, i32* %right.addr, align 4, !dbg !58
  store i32 %8, i32* %j, align 4, !dbg !57
  store i32 -174026955, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %9 = load i32, i32* %i, align 4, !dbg !59
  %10 = load i32, i32* %j, align 4, !dbg !60
  %cmp1 = icmp sle i32 %9, %10, !dbg !61
  %11 = select i1 %cmp1, i32 666974738, i32 -35615198
  store i32 %11, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  store i32 -1143353199, i32* %switchVar
  br label %loopEnd

while.cond2:                                      ; preds = %loopEntry
  %12 = load i32*, i32** %arr.addr, align 8, !dbg !62
  %13 = load i32, i32* %i, align 4, !dbg !64
  %idxprom3 = sext i32 %13 to i64, !dbg !62
  %arrayidx4 = getelementptr inbounds i32, i32* %12, i64 %idxprom3, !dbg !62
  %14 = load i32, i32* %arrayidx4, align 4, !dbg !62
  %15 = load i32, i32* %pivot, align 4, !dbg !65
  %cmp5 = icmp slt i32 %14, %15, !dbg !66
  %16 = select i1 %cmp5, i32 -1407615381, i32 978467079
  store i32 %16, i32* %switchVar
  br label %loopEnd

while.body6:                                      ; preds = %loopEntry
  %17 = load i32, i32* %i, align 4, !dbg !67
  %inc = add nsw i32 %17, 1, !dbg !67
  store i32 %inc, i32* %i, align 4, !dbg !67
  store i32 -1143353199, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 212192632, i32* %switchVar
  br label %loopEnd

while.cond7:                                      ; preds = %loopEntry
  %18 = load i32*, i32** %arr.addr, align 8, !dbg !68
  %19 = load i32, i32* %j, align 4, !dbg !69
  %idxprom8 = sext i32 %19 to i64, !dbg !68
  %arrayidx9 = getelementptr inbounds i32, i32* %18, i64 %idxprom8, !dbg !68
  %20 = load i32, i32* %arrayidx9, align 4, !dbg !68
  %21 = load i32, i32* %pivot, align 4, !dbg !70
  %cmp10 = icmp sgt i32 %20, %21, !dbg !71
  %22 = select i1 %cmp10, i32 -876802982, i32 127292845
  store i32 %22, i32* %switchVar
  br label %loopEnd

while.body11:                                     ; preds = %loopEntry
  %23 = load i32, i32* %j, align 4, !dbg !72
  %dec = add nsw i32 %23, -1, !dbg !72
  store i32 %dec, i32* %j, align 4, !dbg !72
  store i32 212192632, i32* %switchVar
  br label %loopEnd

while.end12:                                      ; preds = %loopEntry
  %24 = load i32, i32* %i, align 4, !dbg !73
  %25 = load i32, i32* %j, align 4, !dbg !75
  %cmp13 = icmp sle i32 %24, %25, !dbg !76
  %26 = select i1 %cmp13, i32 951168627, i32 48661419
  store i32 %26, i32* %switchVar
  br label %loopEnd

if.then14:                                        ; preds = %loopEntry
  %27 = load i32*, i32** %arr.addr, align 8, !dbg !77
  %28 = load i32, i32* %i, align 4, !dbg !79
  %idxprom15 = sext i32 %28 to i64, !dbg !77
  %arrayidx16 = getelementptr inbounds i32, i32* %27, i64 %idxprom15, !dbg !77
  %29 = load i32*, i32** %arr.addr, align 8, !dbg !80
  %30 = load i32, i32* %j, align 4, !dbg !81
  %idxprom17 = sext i32 %30 to i64, !dbg !80
  %arrayidx18 = getelementptr inbounds i32, i32* %29, i64 %idxprom17, !dbg !80
  call void @swap(i32* %arrayidx16, i32* %arrayidx18), !dbg !82
  %31 = load i32, i32* %i, align 4, !dbg !83
  %inc19 = add nsw i32 %31, 1, !dbg !83
  store i32 %inc19, i32* %i, align 4, !dbg !83
  %32 = load i32, i32* %j, align 4, !dbg !84
  %dec20 = add nsw i32 %32, -1, !dbg !84
  store i32 %dec20, i32* %j, align 4, !dbg !84
  store i32 48661419, i32* %switchVar
  br label %loopEnd

if.end21:                                         ; preds = %loopEntry
  store i32 -174026955, i32* %switchVar
  br label %loopEnd

while.end22:                                      ; preds = %loopEntry
  %33 = load i32, i32* %left.addr, align 4, !dbg !85
  %34 = load i32, i32* %j, align 4, !dbg !87
  %cmp23 = icmp slt i32 %33, %34, !dbg !88
  %35 = select i1 %cmp23, i32 1995770562, i32 1993134303
  store i32 %35, i32* %switchVar
  br label %loopEnd

if.then24:                                        ; preds = %loopEntry
  %36 = load i32*, i32** %arr.addr, align 8, !dbg !89
  %37 = load i32, i32* %left.addr, align 4, !dbg !90
  %38 = load i32, i32* %j, align 4, !dbg !91
  call void @quicksort(i32* %36, i32 %37, i32 %38), !dbg !92
  store i32 1993134303, i32* %switchVar
  br label %loopEnd

if.end25:                                         ; preds = %loopEntry
  %39 = load i32, i32* %i, align 4, !dbg !93
  %40 = load i32, i32* %right.addr, align 4, !dbg !95
  %cmp26 = icmp slt i32 %39, %40, !dbg !96
  %41 = select i1 %cmp26, i32 -324447269, i32 297991422
  store i32 %41, i32* %switchVar
  br label %loopEnd

if.then27:                                        ; preds = %loopEntry
  %42 = load i32*, i32** %arr.addr, align 8, !dbg !97
  %43 = load i32, i32* %i, align 4, !dbg !98
  %44 = load i32, i32* %right.addr, align 4, !dbg !99
  call void @quicksort(i32* %42, i32 %43, i32 %44), !dbg !100
  store i32 297991422, i32* %switchVar
  br label %loopEnd

if.end28:                                         ; preds = %loopEntry
  ret void, !dbg !101

loopEnd:                                          ; preds = %if.then27, %if.end25, %if.then24, %while.end22, %if.end21, %if.then14, %while.end12, %while.body11, %while.cond7, %while.end, %while.body6, %while.cond2, %while.body, %while.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !102 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %mode = alloca i32, align 4
  %mode_count = alloca i32, align 4
  %current = alloca i32, align 4
  %current_count = alloca i32, align 4
  %i11 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !108, metadata !DIExpression()), !dbg !109
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !110, metadata !DIExpression()), !dbg !111
  %0 = load i32, i32* %argc.addr, align 4, !dbg !112
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -435737617, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar37 = load i32, i32* %switchVar
  switch i32 %switchVar37, label %switchDefault [
    i32 -435737617, label %first
    i32 463178623, label %if.then
    i32 -1926814919, label %if.end
    i32 1352025556, label %if.then1
    i32 62543933, label %if.end2
    i32 161071626, label %for.cond
    i32 435595248, label %for.body
    i32 752825585, label %for.inc
    i32 1991766301, label %for.end
    i32 1431069140, label %for.cond12
    i32 -1182546608, label %for.body15
    i32 -1093275299, label %if.then20
    i32 -1397547007, label %if.else
    i32 -1013482705, label %if.then24
    i32 1762816359, label %if.end25
    i32 1635266077, label %if.end28
    i32 2128851608, label %for.inc29
    i32 -35052268, label %for.end31
    i32 222084178, label %if.then34
    i32 782506320, label %if.end35
    i32 -1106388187, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !114
  %1 = select i1 %cmp, i32 463178623, i32 -1926814919
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !115
  store i32 -1106388187, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !117, metadata !DIExpression()), !dbg !118
  %2 = load i32, i32* %argc.addr, align 4, !dbg !119
  %sub = sub nsw i32 %2, 1, !dbg !120
  store i32 %sub, i32* %n, align 4, !dbg !118
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !121, metadata !DIExpression()), !dbg !122
  %3 = load i32, i32* %n, align 4, !dbg !123
  %conv = sext i32 %3 to i64, !dbg !123
  %mul = mul i64 %conv, 4, !dbg !124
  %call = call i8* @malloc(i64 %mul), !dbg !125
  %4 = bitcast i8* %call to i32*, !dbg !126
  store i32* %4, i32** %arr, align 8, !dbg !122
  %5 = load i32*, i32** %arr, align 8, !dbg !127
  %tobool = icmp ne i32* %5, null, !dbg !127
  %6 = select i1 %tobool, i32 62543933, i32 1352025556
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !129
  store i32 -1106388187, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !131, metadata !DIExpression()), !dbg !133
  store i32 0, i32* %i, align 4, !dbg !133
  store i32 161071626, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !134
  %8 = load i32, i32* %n, align 4, !dbg !136
  %cmp3 = icmp slt i32 %7, %8, !dbg !137
  %9 = select i1 %cmp3, i32 435595248, i32 1991766301
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !138
  %11 = load i32, i32* %i, align 4, !dbg !140
  %add = add nsw i32 %11, 1, !dbg !141
  %idxprom = sext i32 %add to i64, !dbg !138
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !138
  %12 = load i8*, i8** %arrayidx, align 8, !dbg !138
  %call5 = call i32 @atoi(i8* %12), !dbg !142
  %13 = load i32*, i32** %arr, align 8, !dbg !143
  %14 = load i32, i32* %i, align 4, !dbg !144
  %idxprom6 = sext i32 %14 to i64, !dbg !143
  %arrayidx7 = getelementptr inbounds i32, i32* %13, i64 %idxprom6, !dbg !143
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !145
  store i32 752825585, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !146
  %inc = add nsw i32 %15, 1, !dbg !146
  store i32 %inc, i32* %i, align 4, !dbg !146
  store i32 161071626, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %16 = load i32*, i32** %arr, align 8, !dbg !147
  %17 = load i32, i32* %n, align 4, !dbg !148
  %sub8 = sub nsw i32 %17, 1, !dbg !149
  call void @quicksort(i32* %16, i32 0, i32 %sub8), !dbg !150
  call void @llvm.dbg.declare(metadata i32* %mode, metadata !151, metadata !DIExpression()), !dbg !152
  %18 = load i32*, i32** %arr, align 8, !dbg !153
  %arrayidx9 = getelementptr inbounds i32, i32* %18, i64 0, !dbg !153
  %19 = load i32, i32* %arrayidx9, align 4, !dbg !153
  store i32 %19, i32* %mode, align 4, !dbg !152
  call void @llvm.dbg.declare(metadata i32* %mode_count, metadata !154, metadata !DIExpression()), !dbg !155
  store i32 1, i32* %mode_count, align 4, !dbg !155
  call void @llvm.dbg.declare(metadata i32* %current, metadata !156, metadata !DIExpression()), !dbg !157
  %20 = load i32*, i32** %arr, align 8, !dbg !158
  %arrayidx10 = getelementptr inbounds i32, i32* %20, i64 0, !dbg !158
  %21 = load i32, i32* %arrayidx10, align 4, !dbg !158
  store i32 %21, i32* %current, align 4, !dbg !157
  call void @llvm.dbg.declare(metadata i32* %current_count, metadata !159, metadata !DIExpression()), !dbg !160
  store i32 1, i32* %current_count, align 4, !dbg !160
  call void @llvm.dbg.declare(metadata i32* %i11, metadata !161, metadata !DIExpression()), !dbg !163
  store i32 1, i32* %i11, align 4, !dbg !163
  store i32 1431069140, i32* %switchVar
  br label %loopEnd

for.cond12:                                       ; preds = %loopEntry
  %22 = load i32, i32* %i11, align 4, !dbg !164
  %23 = load i32, i32* %n, align 4, !dbg !166
  %cmp13 = icmp slt i32 %22, %23, !dbg !167
  %24 = select i1 %cmp13, i32 -1182546608, i32 -35052268
  store i32 %24, i32* %switchVar
  br label %loopEnd

for.body15:                                       ; preds = %loopEntry
  %25 = load i32*, i32** %arr, align 8, !dbg !168
  %26 = load i32, i32* %i11, align 4, !dbg !171
  %idxprom16 = sext i32 %26 to i64, !dbg !168
  %arrayidx17 = getelementptr inbounds i32, i32* %25, i64 %idxprom16, !dbg !168
  %27 = load i32, i32* %arrayidx17, align 4, !dbg !168
  %28 = load i32, i32* %current, align 4, !dbg !172
  %cmp18 = icmp eq i32 %27, %28, !dbg !173
  %29 = select i1 %cmp18, i32 -1093275299, i32 -1397547007
  store i32 %29, i32* %switchVar
  br label %loopEnd

if.then20:                                        ; preds = %loopEntry
  %30 = load i32, i32* %current_count, align 4, !dbg !174
  %inc21 = add nsw i32 %30, 1, !dbg !174
  store i32 %inc21, i32* %current_count, align 4, !dbg !174
  store i32 1635266077, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %31 = load i32, i32* %current_count, align 4, !dbg !176
  %32 = load i32, i32* %mode_count, align 4, !dbg !179
  %cmp22 = icmp sgt i32 %31, %32, !dbg !180
  %33 = select i1 %cmp22, i32 -1013482705, i32 1762816359
  store i32 %33, i32* %switchVar
  br label %loopEnd

if.then24:                                        ; preds = %loopEntry
  %34 = load i32, i32* %current, align 4, !dbg !181
  store i32 %34, i32* %mode, align 4, !dbg !183
  %35 = load i32, i32* %current_count, align 4, !dbg !184
  store i32 %35, i32* %mode_count, align 4, !dbg !185
  store i32 1762816359, i32* %switchVar
  br label %loopEnd

if.end25:                                         ; preds = %loopEntry
  %36 = load i32*, i32** %arr, align 8, !dbg !186
  %37 = load i32, i32* %i11, align 4, !dbg !187
  %idxprom26 = sext i32 %37 to i64, !dbg !186
  %arrayidx27 = getelementptr inbounds i32, i32* %36, i64 %idxprom26, !dbg !186
  %38 = load i32, i32* %arrayidx27, align 4, !dbg !186
  store i32 %38, i32* %current, align 4, !dbg !188
  store i32 1, i32* %current_count, align 4, !dbg !189
  store i32 1635266077, i32* %switchVar
  br label %loopEnd

if.end28:                                         ; preds = %loopEntry
  store i32 2128851608, i32* %switchVar
  br label %loopEnd

for.inc29:                                        ; preds = %loopEntry
  %39 = load i32, i32* %i11, align 4, !dbg !190
  %inc30 = add nsw i32 %39, 1, !dbg !190
  store i32 %inc30, i32* %i11, align 4, !dbg !190
  store i32 1431069140, i32* %switchVar
  br label %loopEnd

for.end31:                                        ; preds = %loopEntry
  %40 = load i32, i32* %current_count, align 4, !dbg !191
  %41 = load i32, i32* %mode_count, align 4, !dbg !193
  %cmp32 = icmp sgt i32 %40, %41, !dbg !194
  %42 = select i1 %cmp32, i32 222084178, i32 782506320
  store i32 %42, i32* %switchVar
  br label %loopEnd

if.then34:                                        ; preds = %loopEntry
  %43 = load i32, i32* %current, align 4, !dbg !195
  store i32 %43, i32* %mode, align 4, !dbg !197
  %44 = load i32, i32* %current_count, align 4, !dbg !198
  store i32 %44, i32* %mode_count, align 4, !dbg !199
  store i32 782506320, i32* %switchVar
  br label %loopEnd

if.end35:                                         ; preds = %loopEntry
  %45 = load i32, i32* %mode, align 4, !dbg !200
  store i32 %45, i32* @result, align 4, !dbg !201
  %46 = load i32*, i32** %arr, align 8, !dbg !202
  %47 = bitcast i32* %46 to i8*, !dbg !202
  call void @free(i8* %47), !dbg !203
  %call36 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !204
  store i32 0, i32* %retval, align 4, !dbg !205
  store i32 -1106388187, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %48 = load i32, i32* %retval, align 4, !dbg !206
  ret i32 %48, !dbg !206

loopEnd:                                          ; preds = %if.end35, %if.then34, %for.end31, %for.inc29, %if.end28, %if.end25, %if.then24, %if.else, %if.then20, %for.body15, %for.cond12, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/mode.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/mode.c", directory: "/CC-Artifact")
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
!33 = distinct !DISubprogram(name: "quicksort", scope: !9, file: !9, line: 31, type: !34, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DISubroutineType(types: !35)
!35 = !{null, !6, !7, !7}
!36 = !DILocalVariable(name: "arr", arg: 1, scope: !33, file: !9, line: 31, type: !6)
!37 = !DILocation(line: 31, column: 21, scope: !33)
!38 = !DILocalVariable(name: "left", arg: 2, scope: !33, file: !9, line: 31, type: !7)
!39 = !DILocation(line: 31, column: 30, scope: !33)
!40 = !DILocalVariable(name: "right", arg: 3, scope: !33, file: !9, line: 31, type: !7)
!41 = !DILocation(line: 31, column: 40, scope: !33)
!42 = !DILocation(line: 32, column: 9, scope: !43)
!43 = distinct !DILexicalBlock(scope: !33, file: !9, line: 32, column: 9)
!44 = !DILocation(line: 32, column: 17, scope: !43)
!45 = !DILocation(line: 32, column: 14, scope: !43)
!46 = !DILocalVariable(name: "pivot", scope: !33, file: !9, line: 33, type: !7)
!47 = !DILocation(line: 33, column: 9, scope: !33)
!48 = !DILocation(line: 33, column: 17, scope: !33)
!49 = !DILocation(line: 33, column: 22, scope: !33)
!50 = !DILocation(line: 33, column: 29, scope: !33)
!51 = !DILocation(line: 33, column: 27, scope: !33)
!52 = !DILocation(line: 33, column: 36, scope: !33)
!53 = !DILocalVariable(name: "i", scope: !33, file: !9, line: 34, type: !7)
!54 = !DILocation(line: 34, column: 9, scope: !33)
!55 = !DILocation(line: 34, column: 13, scope: !33)
!56 = !DILocalVariable(name: "j", scope: !33, file: !9, line: 35, type: !7)
!57 = !DILocation(line: 35, column: 9, scope: !33)
!58 = !DILocation(line: 35, column: 13, scope: !33)
!59 = !DILocation(line: 36, column: 12, scope: !33)
!60 = !DILocation(line: 36, column: 17, scope: !33)
!61 = !DILocation(line: 36, column: 14, scope: !33)
!62 = !DILocation(line: 37, column: 16, scope: !63)
!63 = distinct !DILexicalBlock(scope: !33, file: !9, line: 36, column: 20)
!64 = !DILocation(line: 37, column: 20, scope: !63)
!65 = !DILocation(line: 37, column: 25, scope: !63)
!66 = !DILocation(line: 37, column: 23, scope: !63)
!67 = !DILocation(line: 37, column: 33, scope: !63)
!68 = !DILocation(line: 38, column: 16, scope: !63)
!69 = !DILocation(line: 38, column: 20, scope: !63)
!70 = !DILocation(line: 38, column: 25, scope: !63)
!71 = !DILocation(line: 38, column: 23, scope: !63)
!72 = !DILocation(line: 38, column: 33, scope: !63)
!73 = !DILocation(line: 39, column: 13, scope: !74)
!74 = distinct !DILexicalBlock(scope: !63, file: !9, line: 39, column: 13)
!75 = !DILocation(line: 39, column: 18, scope: !74)
!76 = !DILocation(line: 39, column: 15, scope: !74)
!77 = !DILocation(line: 40, column: 19, scope: !78)
!78 = distinct !DILexicalBlock(scope: !74, file: !9, line: 39, column: 21)
!79 = !DILocation(line: 40, column: 23, scope: !78)
!80 = !DILocation(line: 40, column: 28, scope: !78)
!81 = !DILocation(line: 40, column: 32, scope: !78)
!82 = !DILocation(line: 40, column: 13, scope: !78)
!83 = !DILocation(line: 41, column: 14, scope: !78)
!84 = !DILocation(line: 42, column: 14, scope: !78)
!85 = !DILocation(line: 45, column: 9, scope: !86)
!86 = distinct !DILexicalBlock(scope: !33, file: !9, line: 45, column: 9)
!87 = !DILocation(line: 45, column: 16, scope: !86)
!88 = !DILocation(line: 45, column: 14, scope: !86)
!89 = !DILocation(line: 45, column: 29, scope: !86)
!90 = !DILocation(line: 45, column: 34, scope: !86)
!91 = !DILocation(line: 45, column: 40, scope: !86)
!92 = !DILocation(line: 45, column: 19, scope: !86)
!93 = !DILocation(line: 46, column: 9, scope: !94)
!94 = distinct !DILexicalBlock(scope: !33, file: !9, line: 46, column: 9)
!95 = !DILocation(line: 46, column: 13, scope: !94)
!96 = !DILocation(line: 46, column: 11, scope: !94)
!97 = !DILocation(line: 46, column: 30, scope: !94)
!98 = !DILocation(line: 46, column: 35, scope: !94)
!99 = !DILocation(line: 46, column: 38, scope: !94)
!100 = !DILocation(line: 46, column: 20, scope: !94)
!101 = !DILocation(line: 47, column: 1, scope: !33)
!102 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 49, type: !103, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!103 = !DISubroutineType(types: !104)
!104 = !{!7, !7, !105}
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 64)
!106 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !107, size: 64)
!107 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!108 = !DILocalVariable(name: "argc", arg: 1, scope: !102, file: !9, line: 49, type: !7)
!109 = !DILocation(line: 49, column: 14, scope: !102)
!110 = !DILocalVariable(name: "argv", arg: 2, scope: !102, file: !9, line: 49, type: !105)
!111 = !DILocation(line: 49, column: 26, scope: !102)
!112 = !DILocation(line: 50, column: 9, scope: !113)
!113 = distinct !DILexicalBlock(scope: !102, file: !9, line: 50, column: 9)
!114 = !DILocation(line: 50, column: 14, scope: !113)
!115 = !DILocation(line: 51, column: 9, scope: !116)
!116 = distinct !DILexicalBlock(scope: !113, file: !9, line: 50, column: 20)
!117 = !DILocalVariable(name: "n", scope: !102, file: !9, line: 54, type: !7)
!118 = !DILocation(line: 54, column: 9, scope: !102)
!119 = !DILocation(line: 54, column: 13, scope: !102)
!120 = !DILocation(line: 54, column: 18, scope: !102)
!121 = !DILocalVariable(name: "arr", scope: !102, file: !9, line: 55, type: !6)
!122 = !DILocation(line: 55, column: 10, scope: !102)
!123 = !DILocation(line: 55, column: 30, scope: !102)
!124 = !DILocation(line: 55, column: 32, scope: !102)
!125 = !DILocation(line: 55, column: 23, scope: !102)
!126 = !DILocation(line: 55, column: 16, scope: !102)
!127 = !DILocation(line: 56, column: 10, scope: !128)
!128 = distinct !DILexicalBlock(scope: !102, file: !9, line: 56, column: 9)
!129 = !DILocation(line: 57, column: 9, scope: !130)
!130 = distinct !DILexicalBlock(scope: !128, file: !9, line: 56, column: 15)
!131 = !DILocalVariable(name: "i", scope: !132, file: !9, line: 60, type: !7)
!132 = distinct !DILexicalBlock(scope: !102, file: !9, line: 60, column: 5)
!133 = !DILocation(line: 60, column: 14, scope: !132)
!134 = !DILocation(line: 60, column: 21, scope: !135)
!135 = distinct !DILexicalBlock(scope: !132, file: !9, line: 60, column: 5)
!136 = !DILocation(line: 60, column: 25, scope: !135)
!137 = !DILocation(line: 60, column: 23, scope: !135)
!138 = !DILocation(line: 61, column: 23, scope: !139)
!139 = distinct !DILexicalBlock(scope: !135, file: !9, line: 60, column: 33)
!140 = !DILocation(line: 61, column: 28, scope: !139)
!141 = !DILocation(line: 61, column: 30, scope: !139)
!142 = !DILocation(line: 61, column: 18, scope: !139)
!143 = !DILocation(line: 61, column: 9, scope: !139)
!144 = !DILocation(line: 61, column: 13, scope: !139)
!145 = !DILocation(line: 61, column: 16, scope: !139)
!146 = !DILocation(line: 60, column: 28, scope: !135)
!147 = !DILocation(line: 65, column: 15, scope: !102)
!148 = !DILocation(line: 65, column: 23, scope: !102)
!149 = !DILocation(line: 65, column: 25, scope: !102)
!150 = !DILocation(line: 65, column: 5, scope: !102)
!151 = !DILocalVariable(name: "mode", scope: !102, file: !9, line: 67, type: !7)
!152 = !DILocation(line: 67, column: 9, scope: !102)
!153 = !DILocation(line: 67, column: 16, scope: !102)
!154 = !DILocalVariable(name: "mode_count", scope: !102, file: !9, line: 68, type: !7)
!155 = !DILocation(line: 68, column: 9, scope: !102)
!156 = !DILocalVariable(name: "current", scope: !102, file: !9, line: 69, type: !7)
!157 = !DILocation(line: 69, column: 9, scope: !102)
!158 = !DILocation(line: 69, column: 19, scope: !102)
!159 = !DILocalVariable(name: "current_count", scope: !102, file: !9, line: 70, type: !7)
!160 = !DILocation(line: 70, column: 9, scope: !102)
!161 = !DILocalVariable(name: "i", scope: !162, file: !9, line: 72, type: !7)
!162 = distinct !DILexicalBlock(scope: !102, file: !9, line: 72, column: 5)
!163 = !DILocation(line: 72, column: 14, scope: !162)
!164 = !DILocation(line: 72, column: 21, scope: !165)
!165 = distinct !DILexicalBlock(scope: !162, file: !9, line: 72, column: 5)
!166 = !DILocation(line: 72, column: 25, scope: !165)
!167 = !DILocation(line: 72, column: 23, scope: !165)
!168 = !DILocation(line: 73, column: 13, scope: !169)
!169 = distinct !DILexicalBlock(scope: !170, file: !9, line: 73, column: 13)
!170 = distinct !DILexicalBlock(scope: !165, file: !9, line: 72, column: 33)
!171 = !DILocation(line: 73, column: 17, scope: !169)
!172 = !DILocation(line: 73, column: 23, scope: !169)
!173 = !DILocation(line: 73, column: 20, scope: !169)
!174 = !DILocation(line: 74, column: 26, scope: !175)
!175 = distinct !DILexicalBlock(scope: !169, file: !9, line: 73, column: 32)
!176 = !DILocation(line: 76, column: 17, scope: !177)
!177 = distinct !DILexicalBlock(scope: !178, file: !9, line: 76, column: 17)
!178 = distinct !DILexicalBlock(scope: !169, file: !9, line: 75, column: 16)
!179 = !DILocation(line: 76, column: 33, scope: !177)
!180 = !DILocation(line: 76, column: 31, scope: !177)
!181 = !DILocation(line: 77, column: 24, scope: !182)
!182 = distinct !DILexicalBlock(scope: !177, file: !9, line: 76, column: 45)
!183 = !DILocation(line: 77, column: 22, scope: !182)
!184 = !DILocation(line: 78, column: 30, scope: !182)
!185 = !DILocation(line: 78, column: 28, scope: !182)
!186 = !DILocation(line: 80, column: 23, scope: !178)
!187 = !DILocation(line: 80, column: 27, scope: !178)
!188 = !DILocation(line: 80, column: 21, scope: !178)
!189 = !DILocation(line: 81, column: 27, scope: !178)
!190 = !DILocation(line: 72, column: 28, scope: !165)
!191 = !DILocation(line: 86, column: 9, scope: !192)
!192 = distinct !DILexicalBlock(scope: !102, file: !9, line: 86, column: 9)
!193 = !DILocation(line: 86, column: 25, scope: !192)
!194 = !DILocation(line: 86, column: 23, scope: !192)
!195 = !DILocation(line: 87, column: 16, scope: !196)
!196 = distinct !DILexicalBlock(scope: !192, file: !9, line: 86, column: 37)
!197 = !DILocation(line: 87, column: 14, scope: !196)
!198 = !DILocation(line: 88, column: 22, scope: !196)
!199 = !DILocation(line: 88, column: 20, scope: !196)
!200 = !DILocation(line: 91, column: 14, scope: !102)
!201 = !DILocation(line: 91, column: 12, scope: !102)
!202 = !DILocation(line: 93, column: 10, scope: !102)
!203 = !DILocation(line: 93, column: 5, scope: !102)
!204 = !DILocation(line: 95, column: 5, scope: !102)
!205 = !DILocation(line: 97, column: 5, scope: !102)
!206 = !DILocation(line: 98, column: 1, scope: !102)

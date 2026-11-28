; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/inversions.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/inversions.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i64 @merge_and_count(i32* %arr, i32* %temp, i32 %left, i32 %mid, i32 %right) #0 !dbg !14 {
entry:
  %arr.addr = alloca i32*, align 8
  %temp.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %mid.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  %k = alloca i32, align 4
  %inv_count = alloca i64, align 8
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i32* %temp, i32** %temp.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !22, metadata !DIExpression()), !dbg !23
  store i32 %mid, i32* %mid.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %mid.addr, metadata !24, metadata !DIExpression()), !dbg !25
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !26, metadata !DIExpression()), !dbg !27
  call void @llvm.dbg.declare(metadata i32* %i, metadata !28, metadata !DIExpression()), !dbg !29
  %0 = load i32, i32* %left.addr, align 4, !dbg !30
  store i32 %0, i32* %i, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %j, metadata !31, metadata !DIExpression()), !dbg !32
  %1 = load i32, i32* %mid.addr, align 4, !dbg !33
  %add = add nsw i32 %1, 1, !dbg !34
  store i32 %add, i32* %j, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %k, metadata !35, metadata !DIExpression()), !dbg !36
  %2 = load i32, i32* %left.addr, align 4, !dbg !37
  store i32 %2, i32* %k, align 4, !dbg !36
  call void @llvm.dbg.declare(metadata i64* %inv_count, metadata !38, metadata !DIExpression()), !dbg !39
  store i64 0, i64* %inv_count, align 8, !dbg !39
  %switchVar = alloca i32
  store i32 576667919, i32* %switchVar
  %.reg2mem = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar47 = load i32, i32* %switchVar
  switch i32 %switchVar47, label %switchDefault [
    i32 576667919, label %while.cond
    i32 -24361276, label %land.rhs
    i32 1744358769, label %land.end
    i32 864640339, label %while.body
    i32 -1168550199, label %if.then
    i32 -1964067851, label %if.else
    i32 -957780176, label %if.end
    i32 490148328, label %while.end
    i32 -767854249, label %while.cond18
    i32 -350285869, label %while.body21
    i32 -1131950145, label %while.end28
    i32 1663920226, label %while.cond29
    i32 -734714250, label %while.body32
    i32 -1310105673, label %while.end39
    i32 2035700406, label %for.cond
    i32 -1042290457, label %for.body
    i32 1394656268, label %for.inc
    i32 124379566, label %for.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %3 = load i32, i32* %i, align 4, !dbg !40
  %4 = load i32, i32* %mid.addr, align 4, !dbg !41
  %cmp = icmp sle i32 %3, %4, !dbg !42
  %5 = select i1 %cmp, i32 -24361276, i32 1744358769
  store i32 %5, i32* %switchVar
  store i1 false, i1* %.reg2mem
  br label %loopEnd

land.rhs:                                         ; preds = %loopEntry
  %6 = load i32, i32* %j, align 4, !dbg !43
  %7 = load i32, i32* %right.addr, align 4, !dbg !44
  %cmp1 = icmp sle i32 %6, %7, !dbg !45
  store i32 1744358769, i32* %switchVar
  store i1 %cmp1, i1* %.reg2mem
  br label %loopEnd

land.end:                                         ; preds = %loopEntry
  %.reload = load i1, i1* %.reg2mem
  %8 = select i1 %.reload, i32 864640339, i32 490148328
  store i32 %8, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %9 = load i32*, i32** %arr.addr, align 8, !dbg !46
  %10 = load i32, i32* %i, align 4, !dbg !49
  %idxprom = sext i32 %10 to i64, !dbg !46
  %arrayidx = getelementptr inbounds i32, i32* %9, i64 %idxprom, !dbg !46
  %11 = load i32, i32* %arrayidx, align 4, !dbg !46
  %12 = load i32*, i32** %arr.addr, align 8, !dbg !50
  %13 = load i32, i32* %j, align 4, !dbg !51
  %idxprom2 = sext i32 %13 to i64, !dbg !50
  %arrayidx3 = getelementptr inbounds i32, i32* %12, i64 %idxprom2, !dbg !50
  %14 = load i32, i32* %arrayidx3, align 4, !dbg !50
  %cmp4 = icmp sle i32 %11, %14, !dbg !52
  %15 = select i1 %cmp4, i32 -1168550199, i32 -1964067851
  store i32 %15, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %16 = load i32*, i32** %arr.addr, align 8, !dbg !53
  %17 = load i32, i32* %i, align 4, !dbg !55
  %inc = add nsw i32 %17, 1, !dbg !55
  store i32 %inc, i32* %i, align 4, !dbg !55
  %idxprom5 = sext i32 %17 to i64, !dbg !53
  %arrayidx6 = getelementptr inbounds i32, i32* %16, i64 %idxprom5, !dbg !53
  %18 = load i32, i32* %arrayidx6, align 4, !dbg !53
  %19 = load i32*, i32** %temp.addr, align 8, !dbg !56
  %20 = load i32, i32* %k, align 4, !dbg !57
  %inc7 = add nsw i32 %20, 1, !dbg !57
  store i32 %inc7, i32* %k, align 4, !dbg !57
  %idxprom8 = sext i32 %20 to i64, !dbg !56
  %arrayidx9 = getelementptr inbounds i32, i32* %19, i64 %idxprom8, !dbg !56
  store i32 %18, i32* %arrayidx9, align 4, !dbg !58
  store i32 -957780176, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %21 = load i32*, i32** %arr.addr, align 8, !dbg !59
  %22 = load i32, i32* %j, align 4, !dbg !61
  %inc10 = add nsw i32 %22, 1, !dbg !61
  store i32 %inc10, i32* %j, align 4, !dbg !61
  %idxprom11 = sext i32 %22 to i64, !dbg !59
  %arrayidx12 = getelementptr inbounds i32, i32* %21, i64 %idxprom11, !dbg !59
  %23 = load i32, i32* %arrayidx12, align 4, !dbg !59
  %24 = load i32*, i32** %temp.addr, align 8, !dbg !62
  %25 = load i32, i32* %k, align 4, !dbg !63
  %inc13 = add nsw i32 %25, 1, !dbg !63
  store i32 %inc13, i32* %k, align 4, !dbg !63
  %idxprom14 = sext i32 %25 to i64, !dbg !62
  %arrayidx15 = getelementptr inbounds i32, i32* %24, i64 %idxprom14, !dbg !62
  store i32 %23, i32* %arrayidx15, align 4, !dbg !64
  %26 = load i32, i32* %mid.addr, align 4, !dbg !65
  %27 = load i32, i32* %i, align 4, !dbg !66
  %sub = sub nsw i32 %26, %27, !dbg !67
  %add16 = add nsw i32 %sub, 1, !dbg !68
  %conv = sext i32 %add16 to i64, !dbg !69
  %28 = load i64, i64* %inv_count, align 8, !dbg !70
  %add17 = add nsw i64 %28, %conv, !dbg !70
  store i64 %add17, i64* %inv_count, align 8, !dbg !70
  store i32 -957780176, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 576667919, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 -767854249, i32* %switchVar
  br label %loopEnd

while.cond18:                                     ; preds = %loopEntry
  %29 = load i32, i32* %i, align 4, !dbg !71
  %30 = load i32, i32* %mid.addr, align 4, !dbg !72
  %cmp19 = icmp sle i32 %29, %30, !dbg !73
  %31 = select i1 %cmp19, i32 -350285869, i32 -1131950145
  store i32 %31, i32* %switchVar
  br label %loopEnd

while.body21:                                     ; preds = %loopEntry
  %32 = load i32*, i32** %arr.addr, align 8, !dbg !74
  %33 = load i32, i32* %i, align 4, !dbg !76
  %inc22 = add nsw i32 %33, 1, !dbg !76
  store i32 %inc22, i32* %i, align 4, !dbg !76
  %idxprom23 = sext i32 %33 to i64, !dbg !74
  %arrayidx24 = getelementptr inbounds i32, i32* %32, i64 %idxprom23, !dbg !74
  %34 = load i32, i32* %arrayidx24, align 4, !dbg !74
  %35 = load i32*, i32** %temp.addr, align 8, !dbg !77
  %36 = load i32, i32* %k, align 4, !dbg !78
  %inc25 = add nsw i32 %36, 1, !dbg !78
  store i32 %inc25, i32* %k, align 4, !dbg !78
  %idxprom26 = sext i32 %36 to i64, !dbg !77
  %arrayidx27 = getelementptr inbounds i32, i32* %35, i64 %idxprom26, !dbg !77
  store i32 %34, i32* %arrayidx27, align 4, !dbg !79
  store i32 -767854249, i32* %switchVar
  br label %loopEnd

while.end28:                                      ; preds = %loopEntry
  store i32 1663920226, i32* %switchVar
  br label %loopEnd

while.cond29:                                     ; preds = %loopEntry
  %37 = load i32, i32* %j, align 4, !dbg !80
  %38 = load i32, i32* %right.addr, align 4, !dbg !81
  %cmp30 = icmp sle i32 %37, %38, !dbg !82
  %39 = select i1 %cmp30, i32 -734714250, i32 -1310105673
  store i32 %39, i32* %switchVar
  br label %loopEnd

while.body32:                                     ; preds = %loopEntry
  %40 = load i32*, i32** %arr.addr, align 8, !dbg !83
  %41 = load i32, i32* %j, align 4, !dbg !85
  %inc33 = add nsw i32 %41, 1, !dbg !85
  store i32 %inc33, i32* %j, align 4, !dbg !85
  %idxprom34 = sext i32 %41 to i64, !dbg !83
  %arrayidx35 = getelementptr inbounds i32, i32* %40, i64 %idxprom34, !dbg !83
  %42 = load i32, i32* %arrayidx35, align 4, !dbg !83
  %43 = load i32*, i32** %temp.addr, align 8, !dbg !86
  %44 = load i32, i32* %k, align 4, !dbg !87
  %inc36 = add nsw i32 %44, 1, !dbg !87
  store i32 %inc36, i32* %k, align 4, !dbg !87
  %idxprom37 = sext i32 %44 to i64, !dbg !86
  %arrayidx38 = getelementptr inbounds i32, i32* %43, i64 %idxprom37, !dbg !86
  store i32 %42, i32* %arrayidx38, align 4, !dbg !88
  store i32 1663920226, i32* %switchVar
  br label %loopEnd

while.end39:                                      ; preds = %loopEntry
  %45 = load i32, i32* %left.addr, align 4, !dbg !89
  store i32 %45, i32* %i, align 4, !dbg !91
  store i32 2035700406, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %46 = load i32, i32* %i, align 4, !dbg !92
  %47 = load i32, i32* %right.addr, align 4, !dbg !94
  %cmp40 = icmp sle i32 %46, %47, !dbg !95
  %48 = select i1 %cmp40, i32 -1042290457, i32 124379566
  store i32 %48, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %49 = load i32*, i32** %temp.addr, align 8, !dbg !96
  %50 = load i32, i32* %i, align 4, !dbg !98
  %idxprom42 = sext i32 %50 to i64, !dbg !96
  %arrayidx43 = getelementptr inbounds i32, i32* %49, i64 %idxprom42, !dbg !96
  %51 = load i32, i32* %arrayidx43, align 4, !dbg !96
  %52 = load i32*, i32** %arr.addr, align 8, !dbg !99
  %53 = load i32, i32* %i, align 4, !dbg !100
  %idxprom44 = sext i32 %53 to i64, !dbg !99
  %arrayidx45 = getelementptr inbounds i32, i32* %52, i64 %idxprom44, !dbg !99
  store i32 %51, i32* %arrayidx45, align 4, !dbg !101
  store i32 1394656268, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %54 = load i32, i32* %i, align 4, !dbg !102
  %inc46 = add nsw i32 %54, 1, !dbg !102
  store i32 %inc46, i32* %i, align 4, !dbg !102
  store i32 2035700406, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %55 = load i64, i64* %inv_count, align 8, !dbg !103
  ret i64 %55, !dbg !104

loopEnd:                                          ; preds = %for.inc, %for.body, %for.cond, %while.end39, %while.body32, %while.cond29, %while.end28, %while.body21, %while.cond18, %while.end, %if.end, %if.else, %if.then, %while.body, %land.end, %land.rhs, %while.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i64 @merge_sort_and_count(i32* %arr, i32* %temp, i32 %left, i32 %right) #0 !dbg !105 {
entry:
  %.reg2mem8 = alloca i32
  %.reg2mem = alloca i32
  %arr.addr = alloca i32*, align 8
  %temp.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %inv_count = alloca i64, align 8
  %mid = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !108, metadata !DIExpression()), !dbg !109
  store i32* %temp, i32** %temp.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addr, metadata !110, metadata !DIExpression()), !dbg !111
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !112, metadata !DIExpression()), !dbg !113
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !114, metadata !DIExpression()), !dbg !115
  call void @llvm.dbg.declare(metadata i64* %inv_count, metadata !116, metadata !DIExpression()), !dbg !117
  store i64 0, i64* %inv_count, align 8, !dbg !117
  %0 = load i32, i32* %left.addr, align 4, !dbg !118
  store i32 %0, i32* %.reg2mem
  %1 = load i32, i32* %right.addr, align 4, !dbg !120
  store i32 %1, i32* %.reg2mem8
  %switchVar = alloca i32
  store i32 -487172171, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 -487172171, label %first
    i32 -498731004, label %if.then
    i32 185613635, label %if.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %.reload9 = load volatile i32, i32* %.reg2mem8
  %cmp = icmp slt i32 %.reload, %.reload9, !dbg !121
  %2 = select i1 %cmp, i32 -498731004, i32 185613635
  store i32 %2, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mid, metadata !122, metadata !DIExpression()), !dbg !124
  %3 = load i32, i32* %left.addr, align 4, !dbg !125
  %4 = load i32, i32* %right.addr, align 4, !dbg !126
  %add = add nsw i32 %3, %4, !dbg !127
  %div = sdiv i32 %add, 2, !dbg !128
  store i32 %div, i32* %mid, align 4, !dbg !124
  %5 = load i32*, i32** %arr.addr, align 8, !dbg !129
  %6 = load i32*, i32** %temp.addr, align 8, !dbg !130
  %7 = load i32, i32* %left.addr, align 4, !dbg !131
  %8 = load i32, i32* %mid, align 4, !dbg !132
  %call = call i64 @merge_sort_and_count(i32* %5, i32* %6, i32 %7, i32 %8), !dbg !133
  %9 = load i64, i64* %inv_count, align 8, !dbg !134
  %add1 = add nsw i64 %9, %call, !dbg !134
  store i64 %add1, i64* %inv_count, align 8, !dbg !134
  %10 = load i32*, i32** %arr.addr, align 8, !dbg !135
  %11 = load i32*, i32** %temp.addr, align 8, !dbg !136
  %12 = load i32, i32* %mid, align 4, !dbg !137
  %add2 = add nsw i32 %12, 1, !dbg !138
  %13 = load i32, i32* %right.addr, align 4, !dbg !139
  %call3 = call i64 @merge_sort_and_count(i32* %10, i32* %11, i32 %add2, i32 %13), !dbg !140
  %14 = load i64, i64* %inv_count, align 8, !dbg !141
  %add4 = add nsw i64 %14, %call3, !dbg !141
  store i64 %add4, i64* %inv_count, align 8, !dbg !141
  %15 = load i32*, i32** %arr.addr, align 8, !dbg !142
  %16 = load i32*, i32** %temp.addr, align 8, !dbg !143
  %17 = load i32, i32* %left.addr, align 4, !dbg !144
  %18 = load i32, i32* %mid, align 4, !dbg !145
  %19 = load i32, i32* %right.addr, align 4, !dbg !146
  %call5 = call i64 @merge_and_count(i32* %15, i32* %16, i32 %17, i32 %18, i32 %19), !dbg !147
  %20 = load i64, i64* %inv_count, align 8, !dbg !148
  %add6 = add nsw i64 %20, %call5, !dbg !148
  store i64 %add6, i64* %inv_count, align 8, !dbg !148
  store i32 185613635, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %21 = load i64, i64* %inv_count, align 8, !dbg !149
  ret i64 %21, !dbg !150

loopEnd:                                          ; preds = %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !151 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %temp = alloca i32*, align 8
  %i = alloca i32, align 4
  %inv_count = alloca i64, align 8
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !157, metadata !DIExpression()), !dbg !158
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !159, metadata !DIExpression()), !dbg !160
  %0 = load i32, i32* %argc.addr, align 4, !dbg !161
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1457128344, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar16 = load i32, i32* %switchVar
  switch i32 %switchVar16, label %switchDefault [
    i32 1457128344, label %first
    i32 -1325513648, label %if.then
    i32 -1792721688, label %if.end
    i32 1131541805, label %lor.lhs.false
    i32 -2141051915, label %if.then5
    i32 -1360243063, label %if.end6
    i32 -1987640627, label %for.cond
    i32 -470897523, label %for.body
    i32 -1219889078, label %for.inc
    i32 1774252161, label %for.end
    i32 -97764594, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !163
  %1 = select i1 %cmp, i32 -1325513648, i32 -1792721688
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !164
  store i32 -97764594, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !166, metadata !DIExpression()), !dbg !167
  %2 = load i32, i32* %argc.addr, align 4, !dbg !168
  %sub = sub nsw i32 %2, 1, !dbg !169
  store i32 %sub, i32* %n, align 4, !dbg !167
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !170, metadata !DIExpression()), !dbg !171
  %3 = load i32, i32* %n, align 4, !dbg !172
  %conv = sext i32 %3 to i64, !dbg !172
  %mul = mul i64 %conv, 4, !dbg !173
  %call = call i8* @malloc(i64 %mul), !dbg !174
  %4 = bitcast i8* %call to i32*, !dbg !175
  store i32* %4, i32** %arr, align 8, !dbg !171
  call void @llvm.dbg.declare(metadata i32** %temp, metadata !176, metadata !DIExpression()), !dbg !177
  %5 = load i32, i32* %n, align 4, !dbg !178
  %conv1 = sext i32 %5 to i64, !dbg !178
  %mul2 = mul i64 %conv1, 4, !dbg !179
  %call3 = call i8* @malloc(i64 %mul2), !dbg !180
  %6 = bitcast i8* %call3 to i32*, !dbg !181
  store i32* %6, i32** %temp, align 8, !dbg !177
  %7 = load i32*, i32** %arr, align 8, !dbg !182
  %tobool = icmp ne i32* %7, null, !dbg !182
  %8 = select i1 %tobool, i32 1131541805, i32 -2141051915
  store i32 %8, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %9 = load i32*, i32** %temp, align 8, !dbg !184
  %tobool4 = icmp ne i32* %9, null, !dbg !184
  %10 = select i1 %tobool4, i32 -1360243063, i32 -2141051915
  store i32 %10, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !185
  store i32 -97764594, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !187, metadata !DIExpression()), !dbg !189
  store i32 0, i32* %i, align 4, !dbg !189
  store i32 -1987640627, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !190
  %12 = load i32, i32* %n, align 4, !dbg !192
  %cmp7 = icmp slt i32 %11, %12, !dbg !193
  %13 = select i1 %cmp7, i32 -470897523, i32 1774252161
  store i32 %13, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %14 = load i8**, i8*** %argv.addr, align 8, !dbg !194
  %15 = load i32, i32* %i, align 4, !dbg !196
  %add = add nsw i32 %15, 1, !dbg !197
  %idxprom = sext i32 %add to i64, !dbg !194
  %arrayidx = getelementptr inbounds i8*, i8** %14, i64 %idxprom, !dbg !194
  %16 = load i8*, i8** %arrayidx, align 8, !dbg !194
  %call9 = call i32 @atoi(i8* %16), !dbg !198
  %17 = load i32*, i32** %arr, align 8, !dbg !199
  %18 = load i32, i32* %i, align 4, !dbg !200
  %idxprom10 = sext i32 %18 to i64, !dbg !199
  %arrayidx11 = getelementptr inbounds i32, i32* %17, i64 %idxprom10, !dbg !199
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !201
  store i32 -1219889078, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %19 = load i32, i32* %i, align 4, !dbg !202
  %inc = add nsw i32 %19, 1, !dbg !202
  store i32 %inc, i32* %i, align 4, !dbg !202
  store i32 -1987640627, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i64* %inv_count, metadata !203, metadata !DIExpression()), !dbg !204
  %20 = load i32*, i32** %arr, align 8, !dbg !205
  %21 = load i32*, i32** %temp, align 8, !dbg !206
  %22 = load i32, i32* %n, align 4, !dbg !207
  %sub12 = sub nsw i32 %22, 1, !dbg !208
  %call13 = call i64 @merge_sort_and_count(i32* %20, i32* %21, i32 0, i32 %sub12), !dbg !209
  store i64 %call13, i64* %inv_count, align 8, !dbg !204
  %23 = load i64, i64* %inv_count, align 8, !dbg !210
  %conv14 = trunc i64 %23 to i32, !dbg !211
  store i32 %conv14, i32* @result, align 4, !dbg !212
  %24 = load i32*, i32** %arr, align 8, !dbg !213
  %25 = bitcast i32* %24 to i8*, !dbg !213
  call void @free(i8* %25), !dbg !214
  %26 = load i32*, i32** %temp, align 8, !dbg !215
  %27 = bitcast i32* %26 to i8*, !dbg !215
  call void @free(i8* %27), !dbg !216
  %call15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !217
  store i32 0, i32* %retval, align 4, !dbg !218
  store i32 -97764594, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %28 = load i32, i32* %retval, align 4, !dbg !219
  ret i32 %28, !dbg !219

loopEnd:                                          ; preds = %for.end, %for.inc, %for.body, %for.cond, %if.end6, %if.then5, %lor.lhs.false, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/inversions.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/inversions.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "merge_and_count", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!17, !6, !6, !7, !7, !7}
!17 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!18 = !DILocalVariable(name: "arr", arg: 1, scope: !14, file: !9, line: 27, type: !6)
!19 = !DILocation(line: 27, column: 26, scope: !14)
!20 = !DILocalVariable(name: "temp", arg: 2, scope: !14, file: !9, line: 27, type: !6)
!21 = !DILocation(line: 27, column: 37, scope: !14)
!22 = !DILocalVariable(name: "left", arg: 3, scope: !14, file: !9, line: 27, type: !7)
!23 = !DILocation(line: 27, column: 49, scope: !14)
!24 = !DILocalVariable(name: "mid", arg: 4, scope: !14, file: !9, line: 27, type: !7)
!25 = !DILocation(line: 27, column: 59, scope: !14)
!26 = !DILocalVariable(name: "right", arg: 5, scope: !14, file: !9, line: 27, type: !7)
!27 = !DILocation(line: 27, column: 68, scope: !14)
!28 = !DILocalVariable(name: "i", scope: !14, file: !9, line: 28, type: !7)
!29 = !DILocation(line: 28, column: 9, scope: !14)
!30 = !DILocation(line: 28, column: 13, scope: !14)
!31 = !DILocalVariable(name: "j", scope: !14, file: !9, line: 29, type: !7)
!32 = !DILocation(line: 29, column: 9, scope: !14)
!33 = !DILocation(line: 29, column: 13, scope: !14)
!34 = !DILocation(line: 29, column: 17, scope: !14)
!35 = !DILocalVariable(name: "k", scope: !14, file: !9, line: 30, type: !7)
!36 = !DILocation(line: 30, column: 9, scope: !14)
!37 = !DILocation(line: 30, column: 13, scope: !14)
!38 = !DILocalVariable(name: "inv_count", scope: !14, file: !9, line: 31, type: !17)
!39 = !DILocation(line: 31, column: 10, scope: !14)
!40 = !DILocation(line: 33, column: 12, scope: !14)
!41 = !DILocation(line: 33, column: 17, scope: !14)
!42 = !DILocation(line: 33, column: 14, scope: !14)
!43 = !DILocation(line: 33, column: 24, scope: !14)
!44 = !DILocation(line: 33, column: 29, scope: !14)
!45 = !DILocation(line: 33, column: 26, scope: !14)
!46 = !DILocation(line: 34, column: 13, scope: !47)
!47 = distinct !DILexicalBlock(scope: !48, file: !9, line: 34, column: 13)
!48 = distinct !DILexicalBlock(scope: !14, file: !9, line: 33, column: 36)
!49 = !DILocation(line: 34, column: 17, scope: !47)
!50 = !DILocation(line: 34, column: 23, scope: !47)
!51 = !DILocation(line: 34, column: 27, scope: !47)
!52 = !DILocation(line: 34, column: 20, scope: !47)
!53 = !DILocation(line: 35, column: 25, scope: !54)
!54 = distinct !DILexicalBlock(scope: !47, file: !9, line: 34, column: 31)
!55 = !DILocation(line: 35, column: 30, scope: !54)
!56 = !DILocation(line: 35, column: 13, scope: !54)
!57 = !DILocation(line: 35, column: 19, scope: !54)
!58 = !DILocation(line: 35, column: 23, scope: !54)
!59 = !DILocation(line: 37, column: 25, scope: !60)
!60 = distinct !DILexicalBlock(scope: !47, file: !9, line: 36, column: 16)
!61 = !DILocation(line: 37, column: 30, scope: !60)
!62 = !DILocation(line: 37, column: 13, scope: !60)
!63 = !DILocation(line: 37, column: 19, scope: !60)
!64 = !DILocation(line: 37, column: 23, scope: !60)
!65 = !DILocation(line: 38, column: 27, scope: !60)
!66 = !DILocation(line: 38, column: 33, scope: !60)
!67 = !DILocation(line: 38, column: 31, scope: !60)
!68 = !DILocation(line: 38, column: 35, scope: !60)
!69 = !DILocation(line: 38, column: 26, scope: !60)
!70 = !DILocation(line: 38, column: 23, scope: !60)
!71 = !DILocation(line: 42, column: 12, scope: !14)
!72 = !DILocation(line: 42, column: 17, scope: !14)
!73 = !DILocation(line: 42, column: 14, scope: !14)
!74 = !DILocation(line: 43, column: 21, scope: !75)
!75 = distinct !DILexicalBlock(scope: !14, file: !9, line: 42, column: 22)
!76 = !DILocation(line: 43, column: 26, scope: !75)
!77 = !DILocation(line: 43, column: 9, scope: !75)
!78 = !DILocation(line: 43, column: 15, scope: !75)
!79 = !DILocation(line: 43, column: 19, scope: !75)
!80 = !DILocation(line: 45, column: 12, scope: !14)
!81 = !DILocation(line: 45, column: 17, scope: !14)
!82 = !DILocation(line: 45, column: 14, scope: !14)
!83 = !DILocation(line: 46, column: 21, scope: !84)
!84 = distinct !DILexicalBlock(scope: !14, file: !9, line: 45, column: 24)
!85 = !DILocation(line: 46, column: 26, scope: !84)
!86 = !DILocation(line: 46, column: 9, scope: !84)
!87 = !DILocation(line: 46, column: 15, scope: !84)
!88 = !DILocation(line: 46, column: 19, scope: !84)
!89 = !DILocation(line: 49, column: 14, scope: !90)
!90 = distinct !DILexicalBlock(scope: !14, file: !9, line: 49, column: 5)
!91 = !DILocation(line: 49, column: 12, scope: !90)
!92 = !DILocation(line: 49, column: 20, scope: !93)
!93 = distinct !DILexicalBlock(scope: !90, file: !9, line: 49, column: 5)
!94 = !DILocation(line: 49, column: 25, scope: !93)
!95 = !DILocation(line: 49, column: 22, scope: !93)
!96 = !DILocation(line: 50, column: 18, scope: !97)
!97 = distinct !DILexicalBlock(scope: !93, file: !9, line: 49, column: 37)
!98 = !DILocation(line: 50, column: 23, scope: !97)
!99 = !DILocation(line: 50, column: 9, scope: !97)
!100 = !DILocation(line: 50, column: 13, scope: !97)
!101 = !DILocation(line: 50, column: 16, scope: !97)
!102 = !DILocation(line: 49, column: 33, scope: !93)
!103 = !DILocation(line: 53, column: 12, scope: !14)
!104 = !DILocation(line: 53, column: 5, scope: !14)
!105 = distinct !DISubprogram(name: "merge_sort_and_count", scope: !9, file: !9, line: 56, type: !106, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!106 = !DISubroutineType(types: !107)
!107 = !{!17, !6, !6, !7, !7}
!108 = !DILocalVariable(name: "arr", arg: 1, scope: !105, file: !9, line: 56, type: !6)
!109 = !DILocation(line: 56, column: 31, scope: !105)
!110 = !DILocalVariable(name: "temp", arg: 2, scope: !105, file: !9, line: 56, type: !6)
!111 = !DILocation(line: 56, column: 42, scope: !105)
!112 = !DILocalVariable(name: "left", arg: 3, scope: !105, file: !9, line: 56, type: !7)
!113 = !DILocation(line: 56, column: 54, scope: !105)
!114 = !DILocalVariable(name: "right", arg: 4, scope: !105, file: !9, line: 56, type: !7)
!115 = !DILocation(line: 56, column: 64, scope: !105)
!116 = !DILocalVariable(name: "inv_count", scope: !105, file: !9, line: 57, type: !17)
!117 = !DILocation(line: 57, column: 10, scope: !105)
!118 = !DILocation(line: 58, column: 9, scope: !119)
!119 = distinct !DILexicalBlock(scope: !105, file: !9, line: 58, column: 9)
!120 = !DILocation(line: 58, column: 16, scope: !119)
!121 = !DILocation(line: 58, column: 14, scope: !119)
!122 = !DILocalVariable(name: "mid", scope: !123, file: !9, line: 59, type: !7)
!123 = distinct !DILexicalBlock(scope: !119, file: !9, line: 58, column: 23)
!124 = !DILocation(line: 59, column: 13, scope: !123)
!125 = !DILocation(line: 59, column: 20, scope: !123)
!126 = !DILocation(line: 59, column: 27, scope: !123)
!127 = !DILocation(line: 59, column: 25, scope: !123)
!128 = !DILocation(line: 59, column: 34, scope: !123)
!129 = !DILocation(line: 61, column: 43, scope: !123)
!130 = !DILocation(line: 61, column: 48, scope: !123)
!131 = !DILocation(line: 61, column: 54, scope: !123)
!132 = !DILocation(line: 61, column: 60, scope: !123)
!133 = !DILocation(line: 61, column: 22, scope: !123)
!134 = !DILocation(line: 61, column: 19, scope: !123)
!135 = !DILocation(line: 62, column: 43, scope: !123)
!136 = !DILocation(line: 62, column: 48, scope: !123)
!137 = !DILocation(line: 62, column: 54, scope: !123)
!138 = !DILocation(line: 62, column: 58, scope: !123)
!139 = !DILocation(line: 62, column: 63, scope: !123)
!140 = !DILocation(line: 62, column: 22, scope: !123)
!141 = !DILocation(line: 62, column: 19, scope: !123)
!142 = !DILocation(line: 63, column: 38, scope: !123)
!143 = !DILocation(line: 63, column: 43, scope: !123)
!144 = !DILocation(line: 63, column: 49, scope: !123)
!145 = !DILocation(line: 63, column: 55, scope: !123)
!146 = !DILocation(line: 63, column: 60, scope: !123)
!147 = !DILocation(line: 63, column: 22, scope: !123)
!148 = !DILocation(line: 63, column: 19, scope: !123)
!149 = !DILocation(line: 65, column: 12, scope: !105)
!150 = !DILocation(line: 65, column: 5, scope: !105)
!151 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 68, type: !152, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!152 = !DISubroutineType(types: !153)
!153 = !{!7, !7, !154}
!154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !155, size: 64)
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !156, size: 64)
!156 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!157 = !DILocalVariable(name: "argc", arg: 1, scope: !151, file: !9, line: 68, type: !7)
!158 = !DILocation(line: 68, column: 14, scope: !151)
!159 = !DILocalVariable(name: "argv", arg: 2, scope: !151, file: !9, line: 68, type: !154)
!160 = !DILocation(line: 68, column: 26, scope: !151)
!161 = !DILocation(line: 69, column: 9, scope: !162)
!162 = distinct !DILexicalBlock(scope: !151, file: !9, line: 69, column: 9)
!163 = !DILocation(line: 69, column: 14, scope: !162)
!164 = !DILocation(line: 70, column: 9, scope: !165)
!165 = distinct !DILexicalBlock(scope: !162, file: !9, line: 69, column: 20)
!166 = !DILocalVariable(name: "n", scope: !151, file: !9, line: 73, type: !7)
!167 = !DILocation(line: 73, column: 9, scope: !151)
!168 = !DILocation(line: 73, column: 13, scope: !151)
!169 = !DILocation(line: 73, column: 18, scope: !151)
!170 = !DILocalVariable(name: "arr", scope: !151, file: !9, line: 74, type: !6)
!171 = !DILocation(line: 74, column: 10, scope: !151)
!172 = !DILocation(line: 74, column: 30, scope: !151)
!173 = !DILocation(line: 74, column: 32, scope: !151)
!174 = !DILocation(line: 74, column: 23, scope: !151)
!175 = !DILocation(line: 74, column: 16, scope: !151)
!176 = !DILocalVariable(name: "temp", scope: !151, file: !9, line: 75, type: !6)
!177 = !DILocation(line: 75, column: 10, scope: !151)
!178 = !DILocation(line: 75, column: 31, scope: !151)
!179 = !DILocation(line: 75, column: 33, scope: !151)
!180 = !DILocation(line: 75, column: 24, scope: !151)
!181 = !DILocation(line: 75, column: 17, scope: !151)
!182 = !DILocation(line: 76, column: 10, scope: !183)
!183 = distinct !DILexicalBlock(scope: !151, file: !9, line: 76, column: 9)
!184 = !DILocation(line: 76, column: 18, scope: !183)
!185 = !DILocation(line: 77, column: 9, scope: !186)
!186 = distinct !DILexicalBlock(scope: !183, file: !9, line: 76, column: 24)
!187 = !DILocalVariable(name: "i", scope: !188, file: !9, line: 80, type: !7)
!188 = distinct !DILexicalBlock(scope: !151, file: !9, line: 80, column: 5)
!189 = !DILocation(line: 80, column: 14, scope: !188)
!190 = !DILocation(line: 80, column: 21, scope: !191)
!191 = distinct !DILexicalBlock(scope: !188, file: !9, line: 80, column: 5)
!192 = !DILocation(line: 80, column: 25, scope: !191)
!193 = !DILocation(line: 80, column: 23, scope: !191)
!194 = !DILocation(line: 81, column: 23, scope: !195)
!195 = distinct !DILexicalBlock(scope: !191, file: !9, line: 80, column: 33)
!196 = !DILocation(line: 81, column: 28, scope: !195)
!197 = !DILocation(line: 81, column: 30, scope: !195)
!198 = !DILocation(line: 81, column: 18, scope: !195)
!199 = !DILocation(line: 81, column: 9, scope: !195)
!200 = !DILocation(line: 81, column: 13, scope: !195)
!201 = !DILocation(line: 81, column: 16, scope: !195)
!202 = !DILocation(line: 80, column: 28, scope: !191)
!203 = !DILocalVariable(name: "inv_count", scope: !151, file: !9, line: 84, type: !17)
!204 = !DILocation(line: 84, column: 10, scope: !151)
!205 = !DILocation(line: 84, column: 43, scope: !151)
!206 = !DILocation(line: 84, column: 48, scope: !151)
!207 = !DILocation(line: 84, column: 57, scope: !151)
!208 = !DILocation(line: 84, column: 59, scope: !151)
!209 = !DILocation(line: 84, column: 22, scope: !151)
!210 = !DILocation(line: 86, column: 19, scope: !151)
!211 = !DILocation(line: 86, column: 14, scope: !151)
!212 = !DILocation(line: 86, column: 12, scope: !151)
!213 = !DILocation(line: 88, column: 10, scope: !151)
!214 = !DILocation(line: 88, column: 5, scope: !151)
!215 = !DILocation(line: 89, column: 10, scope: !151)
!216 = !DILocation(line: 89, column: 5, scope: !151)
!217 = !DILocation(line: 91, column: 5, scope: !151)
!218 = !DILocation(line: 92, column: 5, scope: !151)
!219 = !DILocation(line: 93, column: 1, scope: !151)

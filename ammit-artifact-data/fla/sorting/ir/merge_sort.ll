; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local void @merge(i32* %data, i32* %temp, i32 %left, i32 %mid, i32 %right) #0 !dbg !15 {
entry:
  %data.addr = alloca i32*, align 8
  %temp.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %mid.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  %k = alloca i32, align 4
  %l = alloca i32, align 4
  store i32* %data, i32** %data.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %data.addr, metadata !18, metadata !DIExpression()), !dbg !19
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
  store i32 %1, i32* %j, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %k, metadata !34, metadata !DIExpression()), !dbg !35
  %2 = load i32, i32* %left.addr, align 4, !dbg !36
  store i32 %2, i32* %k, align 4, !dbg !35
  %switchVar = alloca i32
  store i32 342079218, i32* %switchVar
  %.reg2mem = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar42 = load i32, i32* %switchVar
  switch i32 %switchVar42, label %switchDefault [
    i32 342079218, label %while.cond
    i32 1473104915, label %land.rhs
    i32 791297595, label %land.end
    i32 1508474782, label %while.body
    i32 -740557376, label %if.then
    i32 -344907325, label %if.else
    i32 604158379, label %if.end
    i32 369466755, label %while.end
    i32 963677390, label %while.cond16
    i32 -101385410, label %while.body18
    i32 464661181, label %while.end25
    i32 -1396033844, label %while.cond26
    i32 691804619, label %while.body28
    i32 -1017776493, label %while.end35
    i32 -200943880, label %for.cond
    i32 1585208189, label %for.body
    i32 1447653400, label %for.inc
    i32 613564669, label %for.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %3 = load i32, i32* %i, align 4, !dbg !37
  %4 = load i32, i32* %mid.addr, align 4, !dbg !38
  %cmp = icmp slt i32 %3, %4, !dbg !39
  %5 = select i1 %cmp, i32 1473104915, i32 791297595
  store i32 %5, i32* %switchVar
  store i1 false, i1* %.reg2mem
  br label %loopEnd

land.rhs:                                         ; preds = %loopEntry
  %6 = load i32, i32* %j, align 4, !dbg !40
  %7 = load i32, i32* %right.addr, align 4, !dbg !41
  %cmp1 = icmp slt i32 %6, %7, !dbg !42
  store i32 791297595, i32* %switchVar
  store i1 %cmp1, i1* %.reg2mem
  br label %loopEnd

land.end:                                         ; preds = %loopEntry
  %.reload = load i1, i1* %.reg2mem
  %8 = select i1 %.reload, i32 1508474782, i32 369466755
  store i32 %8, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %9 = load i32*, i32** %data.addr, align 8, !dbg !43
  %10 = load i32, i32* %i, align 4, !dbg !46
  %idxprom = sext i32 %10 to i64, !dbg !43
  %arrayidx = getelementptr inbounds i32, i32* %9, i64 %idxprom, !dbg !43
  %11 = load i32, i32* %arrayidx, align 4, !dbg !43
  %12 = load i32*, i32** %data.addr, align 8, !dbg !47
  %13 = load i32, i32* %j, align 4, !dbg !48
  %idxprom2 = sext i32 %13 to i64, !dbg !47
  %arrayidx3 = getelementptr inbounds i32, i32* %12, i64 %idxprom2, !dbg !47
  %14 = load i32, i32* %arrayidx3, align 4, !dbg !47
  %cmp4 = icmp sle i32 %11, %14, !dbg !49
  %15 = select i1 %cmp4, i32 -740557376, i32 -344907325
  store i32 %15, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %16 = load i32*, i32** %data.addr, align 8, !dbg !50
  %17 = load i32, i32* %i, align 4, !dbg !52
  %inc = add nsw i32 %17, 1, !dbg !52
  store i32 %inc, i32* %i, align 4, !dbg !52
  %idxprom5 = sext i32 %17 to i64, !dbg !50
  %arrayidx6 = getelementptr inbounds i32, i32* %16, i64 %idxprom5, !dbg !50
  %18 = load i32, i32* %arrayidx6, align 4, !dbg !50
  %19 = load i32*, i32** %temp.addr, align 8, !dbg !53
  %20 = load i32, i32* %k, align 4, !dbg !54
  %inc7 = add nsw i32 %20, 1, !dbg !54
  store i32 %inc7, i32* %k, align 4, !dbg !54
  %idxprom8 = sext i32 %20 to i64, !dbg !53
  %arrayidx9 = getelementptr inbounds i32, i32* %19, i64 %idxprom8, !dbg !53
  store i32 %18, i32* %arrayidx9, align 4, !dbg !55
  store i32 604158379, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %21 = load i32*, i32** %data.addr, align 8, !dbg !56
  %22 = load i32, i32* %j, align 4, !dbg !58
  %inc10 = add nsw i32 %22, 1, !dbg !58
  store i32 %inc10, i32* %j, align 4, !dbg !58
  %idxprom11 = sext i32 %22 to i64, !dbg !56
  %arrayidx12 = getelementptr inbounds i32, i32* %21, i64 %idxprom11, !dbg !56
  %23 = load i32, i32* %arrayidx12, align 4, !dbg !56
  %24 = load i32*, i32** %temp.addr, align 8, !dbg !59
  %25 = load i32, i32* %k, align 4, !dbg !60
  %inc13 = add nsw i32 %25, 1, !dbg !60
  store i32 %inc13, i32* %k, align 4, !dbg !60
  %idxprom14 = sext i32 %25 to i64, !dbg !59
  %arrayidx15 = getelementptr inbounds i32, i32* %24, i64 %idxprom14, !dbg !59
  store i32 %23, i32* %arrayidx15, align 4, !dbg !61
  store i32 604158379, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 342079218, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 963677390, i32* %switchVar
  br label %loopEnd

while.cond16:                                     ; preds = %loopEntry
  %26 = load i32, i32* %i, align 4, !dbg !62
  %27 = load i32, i32* %mid.addr, align 4, !dbg !63
  %cmp17 = icmp slt i32 %26, %27, !dbg !64
  %28 = select i1 %cmp17, i32 -101385410, i32 464661181
  store i32 %28, i32* %switchVar
  br label %loopEnd

while.body18:                                     ; preds = %loopEntry
  %29 = load i32*, i32** %data.addr, align 8, !dbg !65
  %30 = load i32, i32* %i, align 4, !dbg !67
  %inc19 = add nsw i32 %30, 1, !dbg !67
  store i32 %inc19, i32* %i, align 4, !dbg !67
  %idxprom20 = sext i32 %30 to i64, !dbg !65
  %arrayidx21 = getelementptr inbounds i32, i32* %29, i64 %idxprom20, !dbg !65
  %31 = load i32, i32* %arrayidx21, align 4, !dbg !65
  %32 = load i32*, i32** %temp.addr, align 8, !dbg !68
  %33 = load i32, i32* %k, align 4, !dbg !69
  %inc22 = add nsw i32 %33, 1, !dbg !69
  store i32 %inc22, i32* %k, align 4, !dbg !69
  %idxprom23 = sext i32 %33 to i64, !dbg !68
  %arrayidx24 = getelementptr inbounds i32, i32* %32, i64 %idxprom23, !dbg !68
  store i32 %31, i32* %arrayidx24, align 4, !dbg !70
  store i32 963677390, i32* %switchVar
  br label %loopEnd

while.end25:                                      ; preds = %loopEntry
  store i32 -1396033844, i32* %switchVar
  br label %loopEnd

while.cond26:                                     ; preds = %loopEntry
  %34 = load i32, i32* %j, align 4, !dbg !71
  %35 = load i32, i32* %right.addr, align 4, !dbg !72
  %cmp27 = icmp slt i32 %34, %35, !dbg !73
  %36 = select i1 %cmp27, i32 691804619, i32 -1017776493
  store i32 %36, i32* %switchVar
  br label %loopEnd

while.body28:                                     ; preds = %loopEntry
  %37 = load i32*, i32** %data.addr, align 8, !dbg !74
  %38 = load i32, i32* %j, align 4, !dbg !76
  %inc29 = add nsw i32 %38, 1, !dbg !76
  store i32 %inc29, i32* %j, align 4, !dbg !76
  %idxprom30 = sext i32 %38 to i64, !dbg !74
  %arrayidx31 = getelementptr inbounds i32, i32* %37, i64 %idxprom30, !dbg !74
  %39 = load i32, i32* %arrayidx31, align 4, !dbg !74
  %40 = load i32*, i32** %temp.addr, align 8, !dbg !77
  %41 = load i32, i32* %k, align 4, !dbg !78
  %inc32 = add nsw i32 %41, 1, !dbg !78
  store i32 %inc32, i32* %k, align 4, !dbg !78
  %idxprom33 = sext i32 %41 to i64, !dbg !77
  %arrayidx34 = getelementptr inbounds i32, i32* %40, i64 %idxprom33, !dbg !77
  store i32 %39, i32* %arrayidx34, align 4, !dbg !79
  store i32 -1396033844, i32* %switchVar
  br label %loopEnd

while.end35:                                      ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %l, metadata !80, metadata !DIExpression()), !dbg !82
  %42 = load i32, i32* %left.addr, align 4, !dbg !83
  store i32 %42, i32* %l, align 4, !dbg !82
  store i32 -200943880, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %43 = load i32, i32* %l, align 4, !dbg !84
  %44 = load i32, i32* %right.addr, align 4, !dbg !86
  %cmp36 = icmp slt i32 %43, %44, !dbg !87
  %45 = select i1 %cmp36, i32 1585208189, i32 613564669
  store i32 %45, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %46 = load i32*, i32** %temp.addr, align 8, !dbg !88
  %47 = load i32, i32* %l, align 4, !dbg !90
  %idxprom37 = sext i32 %47 to i64, !dbg !88
  %arrayidx38 = getelementptr inbounds i32, i32* %46, i64 %idxprom37, !dbg !88
  %48 = load i32, i32* %arrayidx38, align 4, !dbg !88
  %49 = load i32*, i32** %data.addr, align 8, !dbg !91
  %50 = load i32, i32* %l, align 4, !dbg !92
  %idxprom39 = sext i32 %50 to i64, !dbg !91
  %arrayidx40 = getelementptr inbounds i32, i32* %49, i64 %idxprom39, !dbg !91
  store i32 %48, i32* %arrayidx40, align 4, !dbg !93
  store i32 1447653400, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %51 = load i32, i32* %l, align 4, !dbg !94
  %inc41 = add nsw i32 %51, 1, !dbg !94
  store i32 %inc41, i32* %l, align 4, !dbg !94
  store i32 -200943880, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  ret void, !dbg !95

loopEnd:                                          ; preds = %for.inc, %for.body, %for.cond, %while.end35, %while.body28, %while.cond26, %while.end25, %while.body18, %while.cond16, %while.end, %if.end, %if.else, %if.then, %while.body, %land.end, %land.rhs, %while.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @merge_sort(i32* %data, i32* %temp, i32 %left, i32 %right) #0 !dbg !96 {
entry:
  %sub.reg2mem = alloca i32
  %data.addr = alloca i32*, align 8
  %temp.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %mid = alloca i32, align 4
  store i32* %data, i32** %data.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %data.addr, metadata !99, metadata !DIExpression()), !dbg !100
  store i32* %temp, i32** %temp.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addr, metadata !101, metadata !DIExpression()), !dbg !102
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !103, metadata !DIExpression()), !dbg !104
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !105, metadata !DIExpression()), !dbg !106
  %0 = load i32, i32* %right.addr, align 4, !dbg !107
  %1 = load i32, i32* %left.addr, align 4, !dbg !109
  %sub = sub nsw i32 %0, %1, !dbg !110
  store i32 %sub, i32* %sub.reg2mem
  %switchVar = alloca i32
  store i32 1921515757, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 1921515757, label %first
    i32 -1886157573, label %if.then
    i32 -1168349274, label %if.end
    i32 -1668133311, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %sub.reload = load volatile i32, i32* %sub.reg2mem
  %cmp = icmp sle i32 %sub.reload, 1, !dbg !111
  %2 = select i1 %cmp, i32 -1886157573, i32 -1168349274
  store i32 %2, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 -1668133311, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mid, metadata !112, metadata !DIExpression()), !dbg !113
  %3 = load i32, i32* %left.addr, align 4, !dbg !114
  %4 = load i32, i32* %right.addr, align 4, !dbg !115
  %add = add nsw i32 %3, %4, !dbg !116
  %div = sdiv i32 %add, 2, !dbg !117
  store i32 %div, i32* %mid, align 4, !dbg !113
  %5 = load i32*, i32** %data.addr, align 8, !dbg !118
  %6 = load i32*, i32** %temp.addr, align 8, !dbg !119
  %7 = load i32, i32* %left.addr, align 4, !dbg !120
  %8 = load i32, i32* %mid, align 4, !dbg !121
  call void @merge_sort(i32* %5, i32* %6, i32 %7, i32 %8), !dbg !122
  %9 = load i32*, i32** %data.addr, align 8, !dbg !123
  %10 = load i32*, i32** %temp.addr, align 8, !dbg !124
  %11 = load i32, i32* %mid, align 4, !dbg !125
  %12 = load i32, i32* %right.addr, align 4, !dbg !126
  call void @merge_sort(i32* %9, i32* %10, i32 %11, i32 %12), !dbg !127
  %13 = load i32*, i32** %data.addr, align 8, !dbg !128
  %14 = load i32*, i32** %temp.addr, align 8, !dbg !129
  %15 = load i32, i32* %left.addr, align 4, !dbg !130
  %16 = load i32, i32* %mid, align 4, !dbg !131
  %17 = load i32, i32* %right.addr, align 4, !dbg !132
  call void @merge(i32* %13, i32* %14, i32 %15, i32 %16, i32 %17), !dbg !133
  store i32 -1668133311, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  ret void, !dbg !134

loopEnd:                                          ; preds = %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !135 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %temp = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !141, metadata !DIExpression()), !dbg !142
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !143, metadata !DIExpression()), !dbg !144
  %0 = load i32, i32* %argc.addr, align 4, !dbg !145
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 955004478, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar16 = load i32, i32* %switchVar
  switch i32 %switchVar16, label %switchDefault [
    i32 955004478, label %first
    i32 980237924, label %if.then
    i32 -1385216868, label %if.end
    i32 -897113488, label %if.then1
    i32 -1986704007, label %if.end2
    i32 123224073, label %if.then7
    i32 627081776, label %if.end8
    i32 -882625299, label %for.cond
    i32 1502120851, label %for.body
    i32 1708194880, label %for.inc
    i32 1335741543, label %for.end
    i32 656201481, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !147
  %1 = select i1 %cmp, i32 980237924, i32 -1385216868
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !148
  store i32 656201481, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !150, metadata !DIExpression()), !dbg !151
  %2 = load i32, i32* %argc.addr, align 4, !dbg !152
  %sub = sub nsw i32 %2, 1, !dbg !153
  store i32 %sub, i32* %n, align 4, !dbg !151
  call void @llvm.dbg.declare(metadata i32** %data, metadata !154, metadata !DIExpression()), !dbg !155
  %3 = load i32, i32* %n, align 4, !dbg !156
  %conv = sext i32 %3 to i64, !dbg !157
  %mul = mul i64 %conv, 4, !dbg !158
  %call = call i8* @malloc(i64 %mul), !dbg !159
  %4 = bitcast i8* %call to i32*, !dbg !160
  store i32* %4, i32** %data, align 8, !dbg !155
  %5 = load i32*, i32** %data, align 8, !dbg !161
  %tobool = icmp ne i32* %5, null, !dbg !161
  %6 = select i1 %tobool, i32 -1986704007, i32 -897113488
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !163
  store i32 656201481, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32** %temp, metadata !164, metadata !DIExpression()), !dbg !165
  %7 = load i32, i32* %n, align 4, !dbg !166
  %conv3 = sext i32 %7 to i64, !dbg !167
  %mul4 = mul i64 %conv3, 4, !dbg !168
  %call5 = call i8* @malloc(i64 %mul4), !dbg !169
  %8 = bitcast i8* %call5 to i32*, !dbg !170
  store i32* %8, i32** %temp, align 8, !dbg !165
  %9 = load i32*, i32** %temp, align 8, !dbg !171
  %tobool6 = icmp ne i32* %9, null, !dbg !171
  %10 = select i1 %tobool6, i32 627081776, i32 123224073
  store i32 %10, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %11 = load i32*, i32** %data, align 8, !dbg !173
  %12 = bitcast i32* %11 to i8*, !dbg !173
  call void @free(i8* %12), !dbg !175
  store i32 1, i32* %retval, align 4, !dbg !176
  store i32 656201481, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !177, metadata !DIExpression()), !dbg !179
  store i32 0, i32* %i, align 4, !dbg !179
  store i32 -882625299, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %13 = load i32, i32* %i, align 4, !dbg !180
  %14 = load i32, i32* %n, align 4, !dbg !182
  %cmp9 = icmp slt i32 %13, %14, !dbg !183
  %15 = select i1 %cmp9, i32 1502120851, i32 1335741543
  store i32 %15, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %16 = load i8**, i8*** %argv.addr, align 8, !dbg !184
  %17 = load i32, i32* %i, align 4, !dbg !186
  %add = add nsw i32 %17, 1, !dbg !187
  %idxprom = sext i32 %add to i64, !dbg !184
  %arrayidx = getelementptr inbounds i8*, i8** %16, i64 %idxprom, !dbg !184
  %18 = load i8*, i8** %arrayidx, align 8, !dbg !184
  %call11 = call i32 @atoi(i8* %18), !dbg !188
  %19 = load i32*, i32** %data, align 8, !dbg !189
  %20 = load i32, i32* %i, align 4, !dbg !190
  %idxprom12 = sext i32 %20 to i64, !dbg !189
  %arrayidx13 = getelementptr inbounds i32, i32* %19, i64 %idxprom12, !dbg !189
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !191
  store i32 1708194880, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %21 = load i32, i32* %i, align 4, !dbg !192
  %inc = add nsw i32 %21, 1, !dbg !192
  store i32 %inc, i32* %i, align 4, !dbg !192
  store i32 -882625299, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %22 = load i32*, i32** %data, align 8, !dbg !193
  %23 = load i32*, i32** %temp, align 8, !dbg !194
  %24 = load i32, i32* %n, align 4, !dbg !195
  call void @merge_sort(i32* %22, i32* %23, i32 0, i32 %24), !dbg !196
  %25 = load i32*, i32** %data, align 8, !dbg !197
  %arrayidx14 = getelementptr inbounds i32, i32* %25, i64 0, !dbg !197
  %26 = load i32, i32* %arrayidx14, align 4, !dbg !197
  store i32 %26, i32* @result, align 4, !dbg !198
  %27 = load i32*, i32** %temp, align 8, !dbg !199
  %28 = bitcast i32* %27 to i8*, !dbg !199
  call void @free(i8* %28), !dbg !200
  %29 = load i32*, i32** %data, align 8, !dbg !201
  %30 = bitcast i32* %29 to i8*, !dbg !201
  call void @free(i8* %30), !dbg !202
  %call15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !203
  store i32 0, i32* %retval, align 4, !dbg !204
  store i32 656201481, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %31 = load i32, i32* %retval, align 4, !dbg !205
  ret i32 %31, !dbg !205

loopEnd:                                          ; preds = %for.end, %for.inc, %for.body, %for.cond, %if.end8, %if.then7, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i8* @malloc(i64) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/merge_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/merge_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "merge", scope: !10, file: !10, line: 21, type: !16, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !6, !6, !7, !7, !7}
!18 = !DILocalVariable(name: "data", arg: 1, scope: !15, file: !10, line: 21, type: !6)
!19 = !DILocation(line: 21, column: 17, scope: !15)
!20 = !DILocalVariable(name: "temp", arg: 2, scope: !15, file: !10, line: 21, type: !6)
!21 = !DILocation(line: 21, column: 28, scope: !15)
!22 = !DILocalVariable(name: "left", arg: 3, scope: !15, file: !10, line: 21, type: !7)
!23 = !DILocation(line: 21, column: 38, scope: !15)
!24 = !DILocalVariable(name: "mid", arg: 4, scope: !15, file: !10, line: 21, type: !7)
!25 = !DILocation(line: 21, column: 48, scope: !15)
!26 = !DILocalVariable(name: "right", arg: 5, scope: !15, file: !10, line: 21, type: !7)
!27 = !DILocation(line: 21, column: 57, scope: !15)
!28 = !DILocalVariable(name: "i", scope: !15, file: !10, line: 22, type: !7)
!29 = !DILocation(line: 22, column: 9, scope: !15)
!30 = !DILocation(line: 22, column: 13, scope: !15)
!31 = !DILocalVariable(name: "j", scope: !15, file: !10, line: 23, type: !7)
!32 = !DILocation(line: 23, column: 9, scope: !15)
!33 = !DILocation(line: 23, column: 13, scope: !15)
!34 = !DILocalVariable(name: "k", scope: !15, file: !10, line: 24, type: !7)
!35 = !DILocation(line: 24, column: 9, scope: !15)
!36 = !DILocation(line: 24, column: 13, scope: !15)
!37 = !DILocation(line: 26, column: 12, scope: !15)
!38 = !DILocation(line: 26, column: 16, scope: !15)
!39 = !DILocation(line: 26, column: 14, scope: !15)
!40 = !DILocation(line: 26, column: 23, scope: !15)
!41 = !DILocation(line: 26, column: 27, scope: !15)
!42 = !DILocation(line: 26, column: 25, scope: !15)
!43 = !DILocation(line: 27, column: 13, scope: !44)
!44 = distinct !DILexicalBlock(scope: !45, file: !10, line: 27, column: 13)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 26, column: 34)
!46 = !DILocation(line: 27, column: 18, scope: !44)
!47 = !DILocation(line: 27, column: 24, scope: !44)
!48 = !DILocation(line: 27, column: 29, scope: !44)
!49 = !DILocation(line: 27, column: 21, scope: !44)
!50 = !DILocation(line: 28, column: 25, scope: !51)
!51 = distinct !DILexicalBlock(scope: !44, file: !10, line: 27, column: 33)
!52 = !DILocation(line: 28, column: 31, scope: !51)
!53 = !DILocation(line: 28, column: 13, scope: !51)
!54 = !DILocation(line: 28, column: 19, scope: !51)
!55 = !DILocation(line: 28, column: 23, scope: !51)
!56 = !DILocation(line: 30, column: 25, scope: !57)
!57 = distinct !DILexicalBlock(scope: !44, file: !10, line: 29, column: 16)
!58 = !DILocation(line: 30, column: 31, scope: !57)
!59 = !DILocation(line: 30, column: 13, scope: !57)
!60 = !DILocation(line: 30, column: 19, scope: !57)
!61 = !DILocation(line: 30, column: 23, scope: !57)
!62 = !DILocation(line: 34, column: 12, scope: !15)
!63 = !DILocation(line: 34, column: 16, scope: !15)
!64 = !DILocation(line: 34, column: 14, scope: !15)
!65 = !DILocation(line: 35, column: 21, scope: !66)
!66 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 21)
!67 = !DILocation(line: 35, column: 27, scope: !66)
!68 = !DILocation(line: 35, column: 9, scope: !66)
!69 = !DILocation(line: 35, column: 15, scope: !66)
!70 = !DILocation(line: 35, column: 19, scope: !66)
!71 = !DILocation(line: 38, column: 12, scope: !15)
!72 = !DILocation(line: 38, column: 16, scope: !15)
!73 = !DILocation(line: 38, column: 14, scope: !15)
!74 = !DILocation(line: 39, column: 21, scope: !75)
!75 = distinct !DILexicalBlock(scope: !15, file: !10, line: 38, column: 23)
!76 = !DILocation(line: 39, column: 27, scope: !75)
!77 = !DILocation(line: 39, column: 9, scope: !75)
!78 = !DILocation(line: 39, column: 15, scope: !75)
!79 = !DILocation(line: 39, column: 19, scope: !75)
!80 = !DILocalVariable(name: "l", scope: !81, file: !10, line: 42, type: !7)
!81 = distinct !DILexicalBlock(scope: !15, file: !10, line: 42, column: 5)
!82 = !DILocation(line: 42, column: 14, scope: !81)
!83 = !DILocation(line: 42, column: 18, scope: !81)
!84 = !DILocation(line: 42, column: 24, scope: !85)
!85 = distinct !DILexicalBlock(scope: !81, file: !10, line: 42, column: 5)
!86 = !DILocation(line: 42, column: 28, scope: !85)
!87 = !DILocation(line: 42, column: 26, scope: !85)
!88 = !DILocation(line: 43, column: 19, scope: !89)
!89 = distinct !DILexicalBlock(scope: !85, file: !10, line: 42, column: 40)
!90 = !DILocation(line: 43, column: 24, scope: !89)
!91 = !DILocation(line: 43, column: 9, scope: !89)
!92 = !DILocation(line: 43, column: 14, scope: !89)
!93 = !DILocation(line: 43, column: 17, scope: !89)
!94 = !DILocation(line: 42, column: 35, scope: !85)
!95 = !DILocation(line: 45, column: 1, scope: !15)
!96 = distinct !DISubprogram(name: "merge_sort", scope: !10, file: !10, line: 47, type: !97, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!97 = !DISubroutineType(types: !98)
!98 = !{null, !6, !6, !7, !7}
!99 = !DILocalVariable(name: "data", arg: 1, scope: !96, file: !10, line: 47, type: !6)
!100 = !DILocation(line: 47, column: 22, scope: !96)
!101 = !DILocalVariable(name: "temp", arg: 2, scope: !96, file: !10, line: 47, type: !6)
!102 = !DILocation(line: 47, column: 33, scope: !96)
!103 = !DILocalVariable(name: "left", arg: 3, scope: !96, file: !10, line: 47, type: !7)
!104 = !DILocation(line: 47, column: 43, scope: !96)
!105 = !DILocalVariable(name: "right", arg: 4, scope: !96, file: !10, line: 47, type: !7)
!106 = !DILocation(line: 47, column: 53, scope: !96)
!107 = !DILocation(line: 48, column: 9, scope: !108)
!108 = distinct !DILexicalBlock(scope: !96, file: !10, line: 48, column: 9)
!109 = !DILocation(line: 48, column: 17, scope: !108)
!110 = !DILocation(line: 48, column: 15, scope: !108)
!111 = !DILocation(line: 48, column: 22, scope: !108)
!112 = !DILocalVariable(name: "mid", scope: !96, file: !10, line: 50, type: !7)
!113 = !DILocation(line: 50, column: 9, scope: !96)
!114 = !DILocation(line: 50, column: 16, scope: !96)
!115 = !DILocation(line: 50, column: 23, scope: !96)
!116 = !DILocation(line: 50, column: 21, scope: !96)
!117 = !DILocation(line: 50, column: 30, scope: !96)
!118 = !DILocation(line: 51, column: 16, scope: !96)
!119 = !DILocation(line: 51, column: 22, scope: !96)
!120 = !DILocation(line: 51, column: 28, scope: !96)
!121 = !DILocation(line: 51, column: 34, scope: !96)
!122 = !DILocation(line: 51, column: 5, scope: !96)
!123 = !DILocation(line: 52, column: 16, scope: !96)
!124 = !DILocation(line: 52, column: 22, scope: !96)
!125 = !DILocation(line: 52, column: 28, scope: !96)
!126 = !DILocation(line: 52, column: 33, scope: !96)
!127 = !DILocation(line: 52, column: 5, scope: !96)
!128 = !DILocation(line: 53, column: 11, scope: !96)
!129 = !DILocation(line: 53, column: 17, scope: !96)
!130 = !DILocation(line: 53, column: 23, scope: !96)
!131 = !DILocation(line: 53, column: 29, scope: !96)
!132 = !DILocation(line: 53, column: 34, scope: !96)
!133 = !DILocation(line: 53, column: 5, scope: !96)
!134 = !DILocation(line: 54, column: 1, scope: !96)
!135 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 56, type: !136, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!136 = !DISubroutineType(types: !137)
!137 = !{!7, !7, !138}
!138 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 64)
!139 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64)
!140 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!141 = !DILocalVariable(name: "argc", arg: 1, scope: !135, file: !10, line: 56, type: !7)
!142 = !DILocation(line: 56, column: 14, scope: !135)
!143 = !DILocalVariable(name: "argv", arg: 2, scope: !135, file: !10, line: 56, type: !138)
!144 = !DILocation(line: 56, column: 26, scope: !135)
!145 = !DILocation(line: 57, column: 9, scope: !146)
!146 = distinct !DILexicalBlock(scope: !135, file: !10, line: 57, column: 9)
!147 = !DILocation(line: 57, column: 14, scope: !146)
!148 = !DILocation(line: 58, column: 9, scope: !149)
!149 = distinct !DILexicalBlock(scope: !146, file: !10, line: 57, column: 20)
!150 = !DILocalVariable(name: "n", scope: !135, file: !10, line: 61, type: !7)
!151 = !DILocation(line: 61, column: 9, scope: !135)
!152 = !DILocation(line: 61, column: 13, scope: !135)
!153 = !DILocation(line: 61, column: 18, scope: !135)
!154 = !DILocalVariable(name: "data", scope: !135, file: !10, line: 63, type: !6)
!155 = !DILocation(line: 63, column: 10, scope: !135)
!156 = !DILocation(line: 63, column: 46, scope: !135)
!157 = !DILocation(line: 63, column: 31, scope: !135)
!158 = !DILocation(line: 63, column: 48, scope: !135)
!159 = !DILocation(line: 63, column: 24, scope: !135)
!160 = !DILocation(line: 63, column: 17, scope: !135)
!161 = !DILocation(line: 64, column: 10, scope: !162)
!162 = distinct !DILexicalBlock(scope: !135, file: !10, line: 64, column: 9)
!163 = !DILocation(line: 64, column: 16, scope: !162)
!164 = !DILocalVariable(name: "temp", scope: !135, file: !10, line: 66, type: !6)
!165 = !DILocation(line: 66, column: 10, scope: !135)
!166 = !DILocation(line: 66, column: 46, scope: !135)
!167 = !DILocation(line: 66, column: 31, scope: !135)
!168 = !DILocation(line: 66, column: 48, scope: !135)
!169 = !DILocation(line: 66, column: 24, scope: !135)
!170 = !DILocation(line: 66, column: 17, scope: !135)
!171 = !DILocation(line: 67, column: 10, scope: !172)
!172 = distinct !DILexicalBlock(scope: !135, file: !10, line: 67, column: 9)
!173 = !DILocation(line: 68, column: 14, scope: !174)
!174 = distinct !DILexicalBlock(scope: !172, file: !10, line: 67, column: 16)
!175 = !DILocation(line: 68, column: 9, scope: !174)
!176 = !DILocation(line: 69, column: 9, scope: !174)
!177 = !DILocalVariable(name: "i", scope: !178, file: !10, line: 72, type: !7)
!178 = distinct !DILexicalBlock(scope: !135, file: !10, line: 72, column: 5)
!179 = !DILocation(line: 72, column: 14, scope: !178)
!180 = !DILocation(line: 72, column: 21, scope: !181)
!181 = distinct !DILexicalBlock(scope: !178, file: !10, line: 72, column: 5)
!182 = !DILocation(line: 72, column: 25, scope: !181)
!183 = !DILocation(line: 72, column: 23, scope: !181)
!184 = !DILocation(line: 73, column: 24, scope: !185)
!185 = distinct !DILexicalBlock(scope: !181, file: !10, line: 72, column: 33)
!186 = !DILocation(line: 73, column: 29, scope: !185)
!187 = !DILocation(line: 73, column: 31, scope: !185)
!188 = !DILocation(line: 73, column: 19, scope: !185)
!189 = !DILocation(line: 73, column: 9, scope: !185)
!190 = !DILocation(line: 73, column: 14, scope: !185)
!191 = !DILocation(line: 73, column: 17, scope: !185)
!192 = !DILocation(line: 72, column: 28, scope: !181)
!193 = !DILocation(line: 76, column: 16, scope: !135)
!194 = !DILocation(line: 76, column: 22, scope: !135)
!195 = !DILocation(line: 76, column: 31, scope: !135)
!196 = !DILocation(line: 76, column: 5, scope: !135)
!197 = !DILocation(line: 78, column: 14, scope: !135)
!198 = !DILocation(line: 78, column: 12, scope: !135)
!199 = !DILocation(line: 80, column: 10, scope: !135)
!200 = !DILocation(line: 80, column: 5, scope: !135)
!201 = !DILocation(line: 81, column: 10, scope: !135)
!202 = !DILocation(line: 81, column: 5, scope: !135)
!203 = !DILocation(line: 83, column: 5, scope: !135)
!204 = !DILocation(line: 84, column: 5, scope: !135)
!205 = !DILocation(line: 85, column: 1, scope: !135)

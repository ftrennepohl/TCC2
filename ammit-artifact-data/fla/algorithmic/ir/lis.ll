; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lis.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lis.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @max(i32 %a, i32 %b) #0 !dbg !14 {
entry:
  %.reg2mem2 = alloca i32
  %.reg2mem = alloca i32
  %a.addr = alloca i32, align 4
  %b.addr = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32 %b, i32* %b.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  %0 = load i32, i32* %a.addr, align 4, !dbg !21
  store i32 %0, i32* %.reg2mem
  %1 = load i32, i32* %b.addr, align 4, !dbg !22
  store i32 %1, i32* %.reg2mem2
  %switchVar = alloca i32
  store i32 1164714479, i32* %switchVar
  %cond.reg2mem = alloca i32
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 1164714479, label %first
    i32 -290820606, label %cond.true
    i32 1080067457, label %cond.false
    i32 -396903974, label %cond.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %.reload3 = load volatile i32, i32* %.reg2mem2
  %cmp = icmp sgt i32 %.reload, %.reload3, !dbg !23
  %2 = select i1 %cmp, i32 -290820606, i32 1080067457
  store i32 %2, i32* %switchVar
  br label %loopEnd

cond.true:                                        ; preds = %loopEntry
  %3 = load i32, i32* %a.addr, align 4, !dbg !24
  store i32 -396903974, i32* %switchVar
  store i32 %3, i32* %cond.reg2mem
  br label %loopEnd

cond.false:                                       ; preds = %loopEntry
  %4 = load i32, i32* %b.addr, align 4, !dbg !25
  store i32 -396903974, i32* %switchVar
  store i32 %4, i32* %cond.reg2mem
  br label %loopEnd

cond.end:                                         ; preds = %loopEntry
  %cond.reload = load i32, i32* %cond.reg2mem
  ret i32 %cond.reload, !dbg !26

loopEnd:                                          ; preds = %cond.false, %cond.true, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !27 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %lis = alloca i32*, align 8
  %i = alloca i32, align 4
  %i14 = alloca i32, align 4
  %j = alloca i32, align 4
  %max_len = alloca i32, align 4
  %i49 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !33, metadata !DIExpression()), !dbg !34
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !35, metadata !DIExpression()), !dbg !36
  %0 = load i32, i32* %argc.addr, align 4, !dbg !37
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1506416065, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar66 = load i32, i32* %switchVar
  switch i32 %switchVar66, label %switchDefault [
    i32 -1506416065, label %first
    i32 -913490218, label %if.then
    i32 566671687, label %if.end
    i32 -52476933, label %lor.lhs.false
    i32 -2035338374, label %if.then5
    i32 -1306491667, label %if.end6
    i32 38893418, label %for.cond
    i32 273380255, label %for.body
    i32 1920954179, label %for.inc
    i32 -174574462, label %for.end
    i32 886458297, label %for.cond15
    i32 -753561920, label %for.body18
    i32 -2014491949, label %for.cond19
    i32 -886375182, label %for.body22
    i32 -28894011, label %land.lhs.true
    i32 -529279499, label %if.then36
    i32 1131021989, label %if.end42
    i32 965815034, label %for.inc43
    i32 761128006, label %for.end45
    i32 460991652, label %for.inc46
    i32 958040582, label %for.end48
    i32 -1100042448, label %for.cond50
    i32 -859633720, label %for.body53
    i32 506908567, label %if.then58
    i32 -1016257674, label %if.end61
    i32 -777262206, label %for.inc62
    i32 -1304009703, label %for.end64
    i32 -1238092600, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !39
  %1 = select i1 %cmp, i32 -913490218, i32 566671687
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !40
  store i32 -1238092600, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !42, metadata !DIExpression()), !dbg !43
  %2 = load i32, i32* %argc.addr, align 4, !dbg !44
  %sub = sub nsw i32 %2, 1, !dbg !45
  store i32 %sub, i32* %n, align 4, !dbg !43
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !46, metadata !DIExpression()), !dbg !47
  %3 = load i32, i32* %n, align 4, !dbg !48
  %conv = sext i32 %3 to i64, !dbg !48
  %mul = mul i64 %conv, 4, !dbg !49
  %call = call i8* @malloc(i64 %mul), !dbg !50
  %4 = bitcast i8* %call to i32*, !dbg !51
  store i32* %4, i32** %arr, align 8, !dbg !47
  call void @llvm.dbg.declare(metadata i32** %lis, metadata !52, metadata !DIExpression()), !dbg !53
  %5 = load i32, i32* %n, align 4, !dbg !54
  %conv1 = sext i32 %5 to i64, !dbg !54
  %mul2 = mul i64 %conv1, 4, !dbg !55
  %call3 = call i8* @malloc(i64 %mul2), !dbg !56
  %6 = bitcast i8* %call3 to i32*, !dbg !57
  store i32* %6, i32** %lis, align 8, !dbg !53
  %7 = load i32*, i32** %arr, align 8, !dbg !58
  %tobool = icmp ne i32* %7, null, !dbg !58
  %8 = select i1 %tobool, i32 -52476933, i32 -2035338374
  store i32 %8, i32* %switchVar
  br label %loopEnd

lor.lhs.false:                                    ; preds = %loopEntry
  %9 = load i32*, i32** %lis, align 8, !dbg !60
  %tobool4 = icmp ne i32* %9, null, !dbg !60
  %10 = select i1 %tobool4, i32 -1306491667, i32 -2035338374
  store i32 %10, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !61
  store i32 -1238092600, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !63, metadata !DIExpression()), !dbg !65
  store i32 0, i32* %i, align 4, !dbg !65
  store i32 38893418, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !66
  %12 = load i32, i32* %n, align 4, !dbg !68
  %cmp7 = icmp slt i32 %11, %12, !dbg !69
  %13 = select i1 %cmp7, i32 273380255, i32 -174574462
  store i32 %13, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %14 = load i8**, i8*** %argv.addr, align 8, !dbg !70
  %15 = load i32, i32* %i, align 4, !dbg !72
  %add = add nsw i32 %15, 1, !dbg !73
  %idxprom = sext i32 %add to i64, !dbg !70
  %arrayidx = getelementptr inbounds i8*, i8** %14, i64 %idxprom, !dbg !70
  %16 = load i8*, i8** %arrayidx, align 8, !dbg !70
  %call9 = call i32 @atoi(i8* %16), !dbg !74
  %17 = load i32*, i32** %arr, align 8, !dbg !75
  %18 = load i32, i32* %i, align 4, !dbg !76
  %idxprom10 = sext i32 %18 to i64, !dbg !75
  %arrayidx11 = getelementptr inbounds i32, i32* %17, i64 %idxprom10, !dbg !75
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !77
  %19 = load i32*, i32** %lis, align 8, !dbg !78
  %20 = load i32, i32* %i, align 4, !dbg !79
  %idxprom12 = sext i32 %20 to i64, !dbg !78
  %arrayidx13 = getelementptr inbounds i32, i32* %19, i64 %idxprom12, !dbg !78
  store i32 1, i32* %arrayidx13, align 4, !dbg !80
  store i32 1920954179, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %21 = load i32, i32* %i, align 4, !dbg !81
  %inc = add nsw i32 %21, 1, !dbg !81
  store i32 %inc, i32* %i, align 4, !dbg !81
  store i32 38893418, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i14, metadata !82, metadata !DIExpression()), !dbg !84
  store i32 1, i32* %i14, align 4, !dbg !84
  store i32 886458297, i32* %switchVar
  br label %loopEnd

for.cond15:                                       ; preds = %loopEntry
  %22 = load i32, i32* %i14, align 4, !dbg !85
  %23 = load i32, i32* %n, align 4, !dbg !87
  %cmp16 = icmp slt i32 %22, %23, !dbg !88
  %24 = select i1 %cmp16, i32 -753561920, i32 958040582
  store i32 %24, i32* %switchVar
  br label %loopEnd

for.body18:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !89, metadata !DIExpression()), !dbg !92
  store i32 0, i32* %j, align 4, !dbg !92
  store i32 -2014491949, i32* %switchVar
  br label %loopEnd

for.cond19:                                       ; preds = %loopEntry
  %25 = load i32, i32* %j, align 4, !dbg !93
  %26 = load i32, i32* %i14, align 4, !dbg !95
  %cmp20 = icmp slt i32 %25, %26, !dbg !96
  %27 = select i1 %cmp20, i32 -886375182, i32 761128006
  store i32 %27, i32* %switchVar
  br label %loopEnd

for.body22:                                       ; preds = %loopEntry
  %28 = load i32*, i32** %arr, align 8, !dbg !97
  %29 = load i32, i32* %i14, align 4, !dbg !100
  %idxprom23 = sext i32 %29 to i64, !dbg !97
  %arrayidx24 = getelementptr inbounds i32, i32* %28, i64 %idxprom23, !dbg !97
  %30 = load i32, i32* %arrayidx24, align 4, !dbg !97
  %31 = load i32*, i32** %arr, align 8, !dbg !101
  %32 = load i32, i32* %j, align 4, !dbg !102
  %idxprom25 = sext i32 %32 to i64, !dbg !101
  %arrayidx26 = getelementptr inbounds i32, i32* %31, i64 %idxprom25, !dbg !101
  %33 = load i32, i32* %arrayidx26, align 4, !dbg !101
  %cmp27 = icmp sgt i32 %30, %33, !dbg !103
  %34 = select i1 %cmp27, i32 -28894011, i32 1131021989
  store i32 %34, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %35 = load i32*, i32** %lis, align 8, !dbg !104
  %36 = load i32, i32* %i14, align 4, !dbg !105
  %idxprom29 = sext i32 %36 to i64, !dbg !104
  %arrayidx30 = getelementptr inbounds i32, i32* %35, i64 %idxprom29, !dbg !104
  %37 = load i32, i32* %arrayidx30, align 4, !dbg !104
  %38 = load i32*, i32** %lis, align 8, !dbg !106
  %39 = load i32, i32* %j, align 4, !dbg !107
  %idxprom31 = sext i32 %39 to i64, !dbg !106
  %arrayidx32 = getelementptr inbounds i32, i32* %38, i64 %idxprom31, !dbg !106
  %40 = load i32, i32* %arrayidx32, align 4, !dbg !106
  %add33 = add nsw i32 %40, 1, !dbg !108
  %cmp34 = icmp slt i32 %37, %add33, !dbg !109
  %41 = select i1 %cmp34, i32 -529279499, i32 1131021989
  store i32 %41, i32* %switchVar
  br label %loopEnd

if.then36:                                        ; preds = %loopEntry
  %42 = load i32*, i32** %lis, align 8, !dbg !110
  %43 = load i32, i32* %j, align 4, !dbg !112
  %idxprom37 = sext i32 %43 to i64, !dbg !110
  %arrayidx38 = getelementptr inbounds i32, i32* %42, i64 %idxprom37, !dbg !110
  %44 = load i32, i32* %arrayidx38, align 4, !dbg !110
  %add39 = add nsw i32 %44, 1, !dbg !113
  %45 = load i32*, i32** %lis, align 8, !dbg !114
  %46 = load i32, i32* %i14, align 4, !dbg !115
  %idxprom40 = sext i32 %46 to i64, !dbg !114
  %arrayidx41 = getelementptr inbounds i32, i32* %45, i64 %idxprom40, !dbg !114
  store i32 %add39, i32* %arrayidx41, align 4, !dbg !116
  store i32 1131021989, i32* %switchVar
  br label %loopEnd

if.end42:                                         ; preds = %loopEntry
  store i32 965815034, i32* %switchVar
  br label %loopEnd

for.inc43:                                        ; preds = %loopEntry
  %47 = load i32, i32* %j, align 4, !dbg !117
  %inc44 = add nsw i32 %47, 1, !dbg !117
  store i32 %inc44, i32* %j, align 4, !dbg !117
  store i32 -2014491949, i32* %switchVar
  br label %loopEnd

for.end45:                                        ; preds = %loopEntry
  store i32 460991652, i32* %switchVar
  br label %loopEnd

for.inc46:                                        ; preds = %loopEntry
  %48 = load i32, i32* %i14, align 4, !dbg !118
  %inc47 = add nsw i32 %48, 1, !dbg !118
  store i32 %inc47, i32* %i14, align 4, !dbg !118
  store i32 886458297, i32* %switchVar
  br label %loopEnd

for.end48:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %max_len, metadata !119, metadata !DIExpression()), !dbg !120
  store i32 0, i32* %max_len, align 4, !dbg !120
  call void @llvm.dbg.declare(metadata i32* %i49, metadata !121, metadata !DIExpression()), !dbg !123
  store i32 0, i32* %i49, align 4, !dbg !123
  store i32 -1100042448, i32* %switchVar
  br label %loopEnd

for.cond50:                                       ; preds = %loopEntry
  %49 = load i32, i32* %i49, align 4, !dbg !124
  %50 = load i32, i32* %n, align 4, !dbg !126
  %cmp51 = icmp slt i32 %49, %50, !dbg !127
  %51 = select i1 %cmp51, i32 -859633720, i32 -1304009703
  store i32 %51, i32* %switchVar
  br label %loopEnd

for.body53:                                       ; preds = %loopEntry
  %52 = load i32*, i32** %lis, align 8, !dbg !128
  %53 = load i32, i32* %i49, align 4, !dbg !131
  %idxprom54 = sext i32 %53 to i64, !dbg !128
  %arrayidx55 = getelementptr inbounds i32, i32* %52, i64 %idxprom54, !dbg !128
  %54 = load i32, i32* %arrayidx55, align 4, !dbg !128
  %55 = load i32, i32* %max_len, align 4, !dbg !132
  %cmp56 = icmp sgt i32 %54, %55, !dbg !133
  %56 = select i1 %cmp56, i32 506908567, i32 -1016257674
  store i32 %56, i32* %switchVar
  br label %loopEnd

if.then58:                                        ; preds = %loopEntry
  %57 = load i32*, i32** %lis, align 8, !dbg !134
  %58 = load i32, i32* %i49, align 4, !dbg !136
  %idxprom59 = sext i32 %58 to i64, !dbg !134
  %arrayidx60 = getelementptr inbounds i32, i32* %57, i64 %idxprom59, !dbg !134
  %59 = load i32, i32* %arrayidx60, align 4, !dbg !134
  store i32 %59, i32* %max_len, align 4, !dbg !137
  store i32 -1016257674, i32* %switchVar
  br label %loopEnd

if.end61:                                         ; preds = %loopEntry
  store i32 -777262206, i32* %switchVar
  br label %loopEnd

for.inc62:                                        ; preds = %loopEntry
  %60 = load i32, i32* %i49, align 4, !dbg !138
  %inc63 = add nsw i32 %60, 1, !dbg !138
  store i32 %inc63, i32* %i49, align 4, !dbg !138
  store i32 -1100042448, i32* %switchVar
  br label %loopEnd

for.end64:                                        ; preds = %loopEntry
  %61 = load i32, i32* %max_len, align 4, !dbg !139
  store i32 %61, i32* @result, align 4, !dbg !140
  %62 = load i32*, i32** %arr, align 8, !dbg !141
  %63 = bitcast i32* %62 to i8*, !dbg !141
  call void @free(i8* %63), !dbg !142
  %64 = load i32*, i32** %lis, align 8, !dbg !143
  %65 = bitcast i32* %64 to i8*, !dbg !143
  call void @free(i8* %65), !dbg !144
  %call65 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !145
  store i32 0, i32* %retval, align 4, !dbg !146
  store i32 -1238092600, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %66 = load i32, i32* %retval, align 4, !dbg !147
  ret i32 %66, !dbg !147

loopEnd:                                          ; preds = %for.end64, %for.inc62, %if.end61, %if.then58, %for.body53, %for.cond50, %for.end48, %for.inc46, %for.end45, %for.inc43, %if.end42, %if.then36, %land.lhs.true, %for.body22, %for.cond19, %for.body18, %for.cond15, %for.end, %for.inc, %for.body, %for.cond, %if.end6, %if.then5, %lor.lhs.false, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lis.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/lis.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "max", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !7}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 25, type: !7)
!18 = !DILocation(line: 25, column: 13, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 25, type: !7)
!20 = !DILocation(line: 25, column: 20, scope: !14)
!21 = !DILocation(line: 26, column: 13, scope: !14)
!22 = !DILocation(line: 26, column: 17, scope: !14)
!23 = !DILocation(line: 26, column: 15, scope: !14)
!24 = !DILocation(line: 26, column: 22, scope: !14)
!25 = !DILocation(line: 26, column: 26, scope: !14)
!26 = !DILocation(line: 26, column: 5, scope: !14)
!27 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 29, type: !28, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!28 = !DISubroutineType(types: !29)
!29 = !{!7, !7, !30}
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!32 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!33 = !DILocalVariable(name: "argc", arg: 1, scope: !27, file: !9, line: 29, type: !7)
!34 = !DILocation(line: 29, column: 14, scope: !27)
!35 = !DILocalVariable(name: "argv", arg: 2, scope: !27, file: !9, line: 29, type: !30)
!36 = !DILocation(line: 29, column: 26, scope: !27)
!37 = !DILocation(line: 30, column: 9, scope: !38)
!38 = distinct !DILexicalBlock(scope: !27, file: !9, line: 30, column: 9)
!39 = !DILocation(line: 30, column: 14, scope: !38)
!40 = !DILocation(line: 31, column: 9, scope: !41)
!41 = distinct !DILexicalBlock(scope: !38, file: !9, line: 30, column: 20)
!42 = !DILocalVariable(name: "n", scope: !27, file: !9, line: 34, type: !7)
!43 = !DILocation(line: 34, column: 9, scope: !27)
!44 = !DILocation(line: 34, column: 13, scope: !27)
!45 = !DILocation(line: 34, column: 18, scope: !27)
!46 = !DILocalVariable(name: "arr", scope: !27, file: !9, line: 35, type: !6)
!47 = !DILocation(line: 35, column: 10, scope: !27)
!48 = !DILocation(line: 35, column: 30, scope: !27)
!49 = !DILocation(line: 35, column: 32, scope: !27)
!50 = !DILocation(line: 35, column: 23, scope: !27)
!51 = !DILocation(line: 35, column: 16, scope: !27)
!52 = !DILocalVariable(name: "lis", scope: !27, file: !9, line: 36, type: !6)
!53 = !DILocation(line: 36, column: 10, scope: !27)
!54 = !DILocation(line: 36, column: 30, scope: !27)
!55 = !DILocation(line: 36, column: 32, scope: !27)
!56 = !DILocation(line: 36, column: 23, scope: !27)
!57 = !DILocation(line: 36, column: 16, scope: !27)
!58 = !DILocation(line: 37, column: 10, scope: !59)
!59 = distinct !DILexicalBlock(scope: !27, file: !9, line: 37, column: 9)
!60 = !DILocation(line: 37, column: 18, scope: !59)
!61 = !DILocation(line: 38, column: 9, scope: !62)
!62 = distinct !DILexicalBlock(scope: !59, file: !9, line: 37, column: 23)
!63 = !DILocalVariable(name: "i", scope: !64, file: !9, line: 41, type: !7)
!64 = distinct !DILexicalBlock(scope: !27, file: !9, line: 41, column: 5)
!65 = !DILocation(line: 41, column: 14, scope: !64)
!66 = !DILocation(line: 41, column: 21, scope: !67)
!67 = distinct !DILexicalBlock(scope: !64, file: !9, line: 41, column: 5)
!68 = !DILocation(line: 41, column: 25, scope: !67)
!69 = !DILocation(line: 41, column: 23, scope: !67)
!70 = !DILocation(line: 42, column: 23, scope: !71)
!71 = distinct !DILexicalBlock(scope: !67, file: !9, line: 41, column: 33)
!72 = !DILocation(line: 42, column: 28, scope: !71)
!73 = !DILocation(line: 42, column: 30, scope: !71)
!74 = !DILocation(line: 42, column: 18, scope: !71)
!75 = !DILocation(line: 42, column: 9, scope: !71)
!76 = !DILocation(line: 42, column: 13, scope: !71)
!77 = !DILocation(line: 42, column: 16, scope: !71)
!78 = !DILocation(line: 43, column: 9, scope: !71)
!79 = !DILocation(line: 43, column: 13, scope: !71)
!80 = !DILocation(line: 43, column: 16, scope: !71)
!81 = !DILocation(line: 41, column: 28, scope: !67)
!82 = !DILocalVariable(name: "i", scope: !83, file: !9, line: 46, type: !7)
!83 = distinct !DILexicalBlock(scope: !27, file: !9, line: 46, column: 5)
!84 = !DILocation(line: 46, column: 14, scope: !83)
!85 = !DILocation(line: 46, column: 21, scope: !86)
!86 = distinct !DILexicalBlock(scope: !83, file: !9, line: 46, column: 5)
!87 = !DILocation(line: 46, column: 25, scope: !86)
!88 = !DILocation(line: 46, column: 23, scope: !86)
!89 = !DILocalVariable(name: "j", scope: !90, file: !9, line: 47, type: !7)
!90 = distinct !DILexicalBlock(scope: !91, file: !9, line: 47, column: 9)
!91 = distinct !DILexicalBlock(scope: !86, file: !9, line: 46, column: 33)
!92 = !DILocation(line: 47, column: 18, scope: !90)
!93 = !DILocation(line: 47, column: 25, scope: !94)
!94 = distinct !DILexicalBlock(scope: !90, file: !9, line: 47, column: 9)
!95 = !DILocation(line: 47, column: 29, scope: !94)
!96 = !DILocation(line: 47, column: 27, scope: !94)
!97 = !DILocation(line: 48, column: 17, scope: !98)
!98 = distinct !DILexicalBlock(scope: !99, file: !9, line: 48, column: 17)
!99 = distinct !DILexicalBlock(scope: !94, file: !9, line: 47, column: 37)
!100 = !DILocation(line: 48, column: 21, scope: !98)
!101 = !DILocation(line: 48, column: 26, scope: !98)
!102 = !DILocation(line: 48, column: 30, scope: !98)
!103 = !DILocation(line: 48, column: 24, scope: !98)
!104 = !DILocation(line: 48, column: 36, scope: !98)
!105 = !DILocation(line: 48, column: 40, scope: !98)
!106 = !DILocation(line: 48, column: 45, scope: !98)
!107 = !DILocation(line: 48, column: 49, scope: !98)
!108 = !DILocation(line: 48, column: 52, scope: !98)
!109 = !DILocation(line: 48, column: 43, scope: !98)
!110 = !DILocation(line: 49, column: 26, scope: !111)
!111 = distinct !DILexicalBlock(scope: !98, file: !9, line: 48, column: 57)
!112 = !DILocation(line: 49, column: 30, scope: !111)
!113 = !DILocation(line: 49, column: 33, scope: !111)
!114 = !DILocation(line: 49, column: 17, scope: !111)
!115 = !DILocation(line: 49, column: 21, scope: !111)
!116 = !DILocation(line: 49, column: 24, scope: !111)
!117 = !DILocation(line: 47, column: 32, scope: !94)
!118 = !DILocation(line: 46, column: 28, scope: !86)
!119 = !DILocalVariable(name: "max_len", scope: !27, file: !9, line: 54, type: !7)
!120 = !DILocation(line: 54, column: 9, scope: !27)
!121 = !DILocalVariable(name: "i", scope: !122, file: !9, line: 55, type: !7)
!122 = distinct !DILexicalBlock(scope: !27, file: !9, line: 55, column: 5)
!123 = !DILocation(line: 55, column: 14, scope: !122)
!124 = !DILocation(line: 55, column: 21, scope: !125)
!125 = distinct !DILexicalBlock(scope: !122, file: !9, line: 55, column: 5)
!126 = !DILocation(line: 55, column: 25, scope: !125)
!127 = !DILocation(line: 55, column: 23, scope: !125)
!128 = !DILocation(line: 56, column: 13, scope: !129)
!129 = distinct !DILexicalBlock(scope: !130, file: !9, line: 56, column: 13)
!130 = distinct !DILexicalBlock(scope: !125, file: !9, line: 55, column: 33)
!131 = !DILocation(line: 56, column: 17, scope: !129)
!132 = !DILocation(line: 56, column: 22, scope: !129)
!133 = !DILocation(line: 56, column: 20, scope: !129)
!134 = !DILocation(line: 57, column: 23, scope: !135)
!135 = distinct !DILexicalBlock(scope: !129, file: !9, line: 56, column: 31)
!136 = !DILocation(line: 57, column: 27, scope: !135)
!137 = !DILocation(line: 57, column: 21, scope: !135)
!138 = !DILocation(line: 55, column: 28, scope: !125)
!139 = !DILocation(line: 61, column: 14, scope: !27)
!140 = !DILocation(line: 61, column: 12, scope: !27)
!141 = !DILocation(line: 63, column: 10, scope: !27)
!142 = !DILocation(line: 63, column: 5, scope: !27)
!143 = !DILocation(line: 64, column: 10, scope: !27)
!144 = !DILocation(line: 64, column: 5, scope: !27)
!145 = !DILocation(line: 66, column: 5, scope: !27)
!146 = !DILocation(line: 67, column: 5, scope: !27)
!147 = !DILocation(line: 68, column: 1, scope: !27)

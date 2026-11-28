; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bogo_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bogo_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@rand_seed = dso_local global i32 123456789, align 4, !dbg !11
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @simple_rand() #0 !dbg !18 {
entry:
  %0 = load i32, i32* @rand_seed, align 4, !dbg !21
  %mul = mul i32 %0, 1103515245, !dbg !22
  %add = add i32 %mul, 12345, !dbg !23
  store i32 %add, i32* @rand_seed, align 4, !dbg !24
  %1 = load i32, i32* @rand_seed, align 4, !dbg !25
  %shr = lshr i32 %1, 16, !dbg !26
  %and = and i32 %shr, 32767, !dbg !27
  ret i32 %and, !dbg !28
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @simple_srand(i32 %seed) #0 !dbg !29 {
entry:
  %seed.addr = alloca i32, align 4
  store i32 %seed, i32* %seed.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %seed.addr, metadata !32, metadata !DIExpression()), !dbg !33
  %0 = load i32, i32* %seed.addr, align 4, !dbg !34
  store i32 %0, i32* @rand_seed, align 4, !dbg !35
  ret void, !dbg !36
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !37 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %t = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !40, metadata !DIExpression()), !dbg !41
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !42, metadata !DIExpression()), !dbg !43
  call void @llvm.dbg.declare(metadata i32* %t, metadata !44, metadata !DIExpression()), !dbg !45
  %0 = load i32*, i32** %a.addr, align 8, !dbg !46
  %1 = load i32, i32* %0, align 4, !dbg !47
  store i32 %1, i32* %t, align 4, !dbg !45
  %2 = load i32*, i32** %b.addr, align 8, !dbg !48
  %3 = load i32, i32* %2, align 4, !dbg !49
  %4 = load i32*, i32** %a.addr, align 8, !dbg !50
  store i32 %3, i32* %4, align 4, !dbg !51
  %5 = load i32, i32* %t, align 4, !dbg !52
  %6 = load i32*, i32** %b.addr, align 8, !dbg !53
  store i32 %5, i32* %6, align 4, !dbg !54
  ret void, !dbg !55
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_sorted(i32* %arr, i32 %n) #0 !dbg !56 {
entry:
  %retval = alloca i32, align 4
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !59, metadata !DIExpression()), !dbg !60
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !61, metadata !DIExpression()), !dbg !62
  call void @llvm.dbg.declare(metadata i32* %i, metadata !63, metadata !DIExpression()), !dbg !65
  store i32 1, i32* %i, align 4, !dbg !65
  %switchVar = alloca i32
  store i32 -1187356923, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar4 = load i32, i32* %switchVar
  switch i32 %switchVar4, label %switchDefault [
    i32 -1187356923, label %for.cond
    i32 -401545620, label %for.body
    i32 1164728130, label %if.then
    i32 -440001721, label %if.end
    i32 1707364025, label %for.inc
    i32 -2018469564, label %for.end
    i32 496277040, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %0 = load i32, i32* %i, align 4, !dbg !66
  %1 = load i32, i32* %n.addr, align 4, !dbg !68
  %cmp = icmp slt i32 %0, %1, !dbg !69
  %2 = select i1 %cmp, i32 -401545620, i32 -2018469564
  store i32 %2, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !70
  %4 = load i32, i32* %i, align 4, !dbg !73
  %sub = sub nsw i32 %4, 1, !dbg !74
  %idxprom = sext i32 %sub to i64, !dbg !70
  %arrayidx = getelementptr inbounds i32, i32* %3, i64 %idxprom, !dbg !70
  %5 = load i32, i32* %arrayidx, align 4, !dbg !70
  %6 = load i32*, i32** %arr.addr, align 8, !dbg !75
  %7 = load i32, i32* %i, align 4, !dbg !76
  %idxprom1 = sext i32 %7 to i64, !dbg !75
  %arrayidx2 = getelementptr inbounds i32, i32* %6, i64 %idxprom1, !dbg !75
  %8 = load i32, i32* %arrayidx2, align 4, !dbg !75
  %cmp3 = icmp sgt i32 %5, %8, !dbg !77
  %9 = select i1 %cmp3, i32 1164728130, i32 -440001721
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !78
  store i32 496277040, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 1707364025, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %10 = load i32, i32* %i, align 4, !dbg !79
  %inc = add nsw i32 %10, 1, !dbg !79
  store i32 %inc, i32* %i, align 4, !dbg !79
  store i32 -1187356923, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !80
  store i32 496277040, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %11 = load i32, i32* %retval, align 4, !dbg !81
  ret i32 %11, !dbg !81

loopEnd:                                          ; preds = %for.end, %for.inc, %if.end, %if.then, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @shuffle(i32* %arr, i32 %n) #0 !dbg !82 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !85, metadata !DIExpression()), !dbg !86
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !87, metadata !DIExpression()), !dbg !88
  call void @llvm.dbg.declare(metadata i32* %i, metadata !89, metadata !DIExpression()), !dbg !91
  %0 = load i32, i32* %n.addr, align 4, !dbg !92
  %sub = sub nsw i32 %0, 1, !dbg !93
  store i32 %sub, i32* %i, align 4, !dbg !91
  %switchVar = alloca i32
  store i32 296173688, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar3 = load i32, i32* %switchVar
  switch i32 %switchVar3, label %switchDefault [
    i32 296173688, label %for.cond
    i32 1884191373, label %for.body
    i32 862837977, label %for.inc
    i32 -1519503041, label %for.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %1 = load i32, i32* %i, align 4, !dbg !94
  %cmp = icmp sgt i32 %1, 0, !dbg !96
  %2 = select i1 %cmp, i32 1884191373, i32 -1519503041
  store i32 %2, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !97, metadata !DIExpression()), !dbg !99
  %call = call i32 @simple_rand(), !dbg !100
  %3 = load i32, i32* %i, align 4, !dbg !101
  %add = add nsw i32 %3, 1, !dbg !102
  %rem = srem i32 %call, %add, !dbg !103
  store i32 %rem, i32* %j, align 4, !dbg !99
  %4 = load i32*, i32** %arr.addr, align 8, !dbg !104
  %5 = load i32, i32* %i, align 4, !dbg !105
  %idxprom = sext i32 %5 to i64, !dbg !104
  %arrayidx = getelementptr inbounds i32, i32* %4, i64 %idxprom, !dbg !104
  %6 = load i32*, i32** %arr.addr, align 8, !dbg !106
  %7 = load i32, i32* %j, align 4, !dbg !107
  %idxprom1 = sext i32 %7 to i64, !dbg !106
  %arrayidx2 = getelementptr inbounds i32, i32* %6, i64 %idxprom1, !dbg !106
  call void @swap(i32* %arrayidx, i32* %arrayidx2), !dbg !108
  store i32 862837977, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %8 = load i32, i32* %i, align 4, !dbg !109
  %dec = add nsw i32 %8, -1, !dbg !109
  store i32 %dec, i32* %i, align 4, !dbg !109
  store i32 296173688, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  ret void, !dbg !110

loopEnd:                                          ; preds = %for.inc, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @bogo_sort(i32* %arr, i32 %n) #0 !dbg !111 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !112, metadata !DIExpression()), !dbg !113
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !114, metadata !DIExpression()), !dbg !115
  %switchVar = alloca i32
  store i32 -1235658981, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -1235658981, label %while.cond
    i32 1342635237, label %while.body
    i32 58868993, label %while.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32*, i32** %arr.addr, align 8, !dbg !116
  %1 = load i32, i32* %n.addr, align 4, !dbg !117
  %call = call i32 @is_sorted(i32* %0, i32 %1), !dbg !118
  %tobool = icmp ne i32 %call, 0, !dbg !119
  %lnot = xor i1 %tobool, true, !dbg !119
  %2 = select i1 %lnot, i32 1342635237, i32 58868993
  store i32 %2, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !120
  %4 = load i32, i32* %n.addr, align 4, !dbg !122
  call void @shuffle(i32* %3, i32 %4), !dbg !123
  store i32 -1235658981, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  ret void, !dbg !124

loopEnd:                                          ; preds = %while.body, %while.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !125 {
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
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !131, metadata !DIExpression()), !dbg !132
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !133, metadata !DIExpression()), !dbg !134
  %0 = load i32, i32* %argc.addr, align 4, !dbg !135
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1875134349, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar10 = load i32, i32* %switchVar
  switch i32 %switchVar10, label %switchDefault [
    i32 -1875134349, label %first
    i32 1663400123, label %if.then
    i32 1242396441, label %if.end
    i32 -1221542223, label %if.then1
    i32 -744796541, label %if.end2
    i32 -1667332028, label %for.cond
    i32 1092939358, label %for.body
    i32 820187639, label %for.inc
    i32 1190506431, label %for.end
    i32 -1026376622, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !137
  %1 = select i1 %cmp, i32 1663400123, i32 1242396441
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !138
  store i32 -1026376622, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !140, metadata !DIExpression()), !dbg !141
  %2 = load i32, i32* %argc.addr, align 4, !dbg !142
  %sub = sub nsw i32 %2, 1, !dbg !143
  store i32 %sub, i32* %n, align 4, !dbg !141
  call void @llvm.dbg.declare(metadata i32** %data, metadata !144, metadata !DIExpression()), !dbg !145
  %3 = load i32, i32* %n, align 4, !dbg !146
  %conv = sext i32 %3 to i64, !dbg !147
  %mul = mul i64 %conv, 4, !dbg !148
  %call = call i8* @malloc(i64 %mul), !dbg !149
  %4 = bitcast i8* %call to i32*, !dbg !150
  store i32* %4, i32** %data, align 8, !dbg !145
  %5 = load i32*, i32** %data, align 8, !dbg !151
  %tobool = icmp ne i32* %5, null, !dbg !151
  %6 = select i1 %tobool, i32 -744796541, i32 -1221542223
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !153
  store i32 -1026376622, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !154, metadata !DIExpression()), !dbg !156
  store i32 0, i32* %i, align 4, !dbg !156
  store i32 -1667332028, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !157
  %8 = load i32, i32* %n, align 4, !dbg !159
  %cmp3 = icmp slt i32 %7, %8, !dbg !160
  %9 = select i1 %cmp3, i32 1092939358, i32 1190506431
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !161
  %11 = load i32, i32* %i, align 4, !dbg !163
  %add = add nsw i32 %11, 1, !dbg !164
  %idxprom = sext i32 %add to i64, !dbg !161
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !161
  %12 = load i8*, i8** %arrayidx, align 8, !dbg !161
  %call5 = call i32 @atoi(i8* %12), !dbg !165
  %13 = load i32*, i32** %data, align 8, !dbg !166
  %14 = load i32, i32* %i, align 4, !dbg !167
  %idxprom6 = sext i32 %14 to i64, !dbg !166
  %arrayidx7 = getelementptr inbounds i32, i32* %13, i64 %idxprom6, !dbg !166
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !168
  store i32 820187639, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !169
  %inc = add nsw i32 %15, 1, !dbg !169
  store i32 %inc, i32* %i, align 4, !dbg !169
  store i32 -1667332028, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %16 = load i32, i32* %n, align 4, !dbg !170
  call void @simple_srand(i32 %16), !dbg !171
  %17 = load i32*, i32** %data, align 8, !dbg !172
  %18 = load i32, i32* %n, align 4, !dbg !173
  call void @bogo_sort(i32* %17, i32 %18), !dbg !174
  %19 = load i32*, i32** %data, align 8, !dbg !175
  %arrayidx8 = getelementptr inbounds i32, i32* %19, i64 0, !dbg !175
  %20 = load i32, i32* %arrayidx8, align 4, !dbg !175
  store i32 %20, i32* @result, align 4, !dbg !176
  %21 = load i32*, i32** %data, align 8, !dbg !177
  %22 = bitcast i32* %21 to i8*, !dbg !177
  call void @free(i8* %22), !dbg !178
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !179
  store i32 0, i32* %retval, align 4, !dbg !180
  store i32 -1026376622, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %23 = load i32, i32* %retval, align 4, !dbg !181
  ret i32 %23, !dbg !181

loopEnd:                                          ; preds = %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !13, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !10, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bogo_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!10 = !{!0, !11}
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "rand_seed", scope: !2, file: !13, line: 25, type: !9, isLocal: false, isDefinition: true)
!13 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bogo_sort.c", directory: "/CC-Artifact")
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "simple_rand", scope: !13, file: !13, line: 27, type: !19, scopeLine: 27, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!7}
!21 = !DILocation(line: 28, column: 17, scope: !18)
!22 = !DILocation(line: 28, column: 27, scope: !18)
!23 = !DILocation(line: 28, column: 40, scope: !18)
!24 = !DILocation(line: 28, column: 15, scope: !18)
!25 = !DILocation(line: 29, column: 13, scope: !18)
!26 = !DILocation(line: 29, column: 23, scope: !18)
!27 = !DILocation(line: 29, column: 30, scope: !18)
!28 = !DILocation(line: 29, column: 5, scope: !18)
!29 = distinct !DISubprogram(name: "simple_srand", scope: !13, file: !13, line: 32, type: !30, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!30 = !DISubroutineType(types: !31)
!31 = !{null, !9}
!32 = !DILocalVariable(name: "seed", arg: 1, scope: !29, file: !13, line: 32, type: !9)
!33 = !DILocation(line: 32, column: 32, scope: !29)
!34 = !DILocation(line: 33, column: 17, scope: !29)
!35 = !DILocation(line: 33, column: 15, scope: !29)
!36 = !DILocation(line: 34, column: 1, scope: !29)
!37 = distinct !DISubprogram(name: "swap", scope: !13, file: !13, line: 36, type: !38, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!38 = !DISubroutineType(types: !39)
!39 = !{null, !6, !6}
!40 = !DILocalVariable(name: "a", arg: 1, scope: !37, file: !13, line: 36, type: !6)
!41 = !DILocation(line: 36, column: 16, scope: !37)
!42 = !DILocalVariable(name: "b", arg: 2, scope: !37, file: !13, line: 36, type: !6)
!43 = !DILocation(line: 36, column: 24, scope: !37)
!44 = !DILocalVariable(name: "t", scope: !37, file: !13, line: 37, type: !7)
!45 = !DILocation(line: 37, column: 9, scope: !37)
!46 = !DILocation(line: 37, column: 14, scope: !37)
!47 = !DILocation(line: 37, column: 13, scope: !37)
!48 = !DILocation(line: 38, column: 11, scope: !37)
!49 = !DILocation(line: 38, column: 10, scope: !37)
!50 = !DILocation(line: 38, column: 6, scope: !37)
!51 = !DILocation(line: 38, column: 8, scope: !37)
!52 = !DILocation(line: 39, column: 10, scope: !37)
!53 = !DILocation(line: 39, column: 6, scope: !37)
!54 = !DILocation(line: 39, column: 8, scope: !37)
!55 = !DILocation(line: 40, column: 1, scope: !37)
!56 = distinct !DISubprogram(name: "is_sorted", scope: !13, file: !13, line: 42, type: !57, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!57 = !DISubroutineType(types: !58)
!58 = !{!7, !6, !7}
!59 = !DILocalVariable(name: "arr", arg: 1, scope: !56, file: !13, line: 42, type: !6)
!60 = !DILocation(line: 42, column: 20, scope: !56)
!61 = !DILocalVariable(name: "n", arg: 2, scope: !56, file: !13, line: 42, type: !7)
!62 = !DILocation(line: 42, column: 29, scope: !56)
!63 = !DILocalVariable(name: "i", scope: !64, file: !13, line: 43, type: !7)
!64 = distinct !DILexicalBlock(scope: !56, file: !13, line: 43, column: 5)
!65 = !DILocation(line: 43, column: 14, scope: !64)
!66 = !DILocation(line: 43, column: 21, scope: !67)
!67 = distinct !DILexicalBlock(scope: !64, file: !13, line: 43, column: 5)
!68 = !DILocation(line: 43, column: 25, scope: !67)
!69 = !DILocation(line: 43, column: 23, scope: !67)
!70 = !DILocation(line: 44, column: 13, scope: !71)
!71 = distinct !DILexicalBlock(scope: !72, file: !13, line: 44, column: 13)
!72 = distinct !DILexicalBlock(scope: !67, file: !13, line: 43, column: 33)
!73 = !DILocation(line: 44, column: 17, scope: !71)
!74 = !DILocation(line: 44, column: 19, scope: !71)
!75 = !DILocation(line: 44, column: 26, scope: !71)
!76 = !DILocation(line: 44, column: 30, scope: !71)
!77 = !DILocation(line: 44, column: 24, scope: !71)
!78 = !DILocation(line: 44, column: 34, scope: !71)
!79 = !DILocation(line: 43, column: 28, scope: !67)
!80 = !DILocation(line: 46, column: 5, scope: !56)
!81 = !DILocation(line: 47, column: 1, scope: !56)
!82 = distinct !DISubprogram(name: "shuffle", scope: !13, file: !13, line: 49, type: !83, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!83 = !DISubroutineType(types: !84)
!84 = !{null, !6, !7}
!85 = !DILocalVariable(name: "arr", arg: 1, scope: !82, file: !13, line: 49, type: !6)
!86 = !DILocation(line: 49, column: 19, scope: !82)
!87 = !DILocalVariable(name: "n", arg: 2, scope: !82, file: !13, line: 49, type: !7)
!88 = !DILocation(line: 49, column: 28, scope: !82)
!89 = !DILocalVariable(name: "i", scope: !90, file: !13, line: 50, type: !7)
!90 = distinct !DILexicalBlock(scope: !82, file: !13, line: 50, column: 5)
!91 = !DILocation(line: 50, column: 14, scope: !90)
!92 = !DILocation(line: 50, column: 18, scope: !90)
!93 = !DILocation(line: 50, column: 20, scope: !90)
!94 = !DILocation(line: 50, column: 25, scope: !95)
!95 = distinct !DILexicalBlock(scope: !90, file: !13, line: 50, column: 5)
!96 = !DILocation(line: 50, column: 27, scope: !95)
!97 = !DILocalVariable(name: "j", scope: !98, file: !13, line: 51, type: !7)
!98 = distinct !DILexicalBlock(scope: !95, file: !13, line: 50, column: 37)
!99 = !DILocation(line: 51, column: 13, scope: !98)
!100 = !DILocation(line: 51, column: 17, scope: !98)
!101 = !DILocation(line: 51, column: 34, scope: !98)
!102 = !DILocation(line: 51, column: 36, scope: !98)
!103 = !DILocation(line: 51, column: 31, scope: !98)
!104 = !DILocation(line: 52, column: 15, scope: !98)
!105 = !DILocation(line: 52, column: 19, scope: !98)
!106 = !DILocation(line: 52, column: 24, scope: !98)
!107 = !DILocation(line: 52, column: 28, scope: !98)
!108 = !DILocation(line: 52, column: 9, scope: !98)
!109 = !DILocation(line: 50, column: 32, scope: !95)
!110 = !DILocation(line: 54, column: 1, scope: !82)
!111 = distinct !DISubprogram(name: "bogo_sort", scope: !13, file: !13, line: 56, type: !83, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!112 = !DILocalVariable(name: "arr", arg: 1, scope: !111, file: !13, line: 56, type: !6)
!113 = !DILocation(line: 56, column: 21, scope: !111)
!114 = !DILocalVariable(name: "n", arg: 2, scope: !111, file: !13, line: 56, type: !7)
!115 = !DILocation(line: 56, column: 30, scope: !111)
!116 = !DILocation(line: 57, column: 23, scope: !111)
!117 = !DILocation(line: 57, column: 28, scope: !111)
!118 = !DILocation(line: 57, column: 13, scope: !111)
!119 = !DILocation(line: 57, column: 12, scope: !111)
!120 = !DILocation(line: 58, column: 17, scope: !121)
!121 = distinct !DILexicalBlock(scope: !111, file: !13, line: 57, column: 32)
!122 = !DILocation(line: 58, column: 22, scope: !121)
!123 = !DILocation(line: 58, column: 9, scope: !121)
!124 = !DILocation(line: 60, column: 1, scope: !111)
!125 = distinct !DISubprogram(name: "main", scope: !13, file: !13, line: 62, type: !126, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!126 = !DISubroutineType(types: !127)
!127 = !{!7, !7, !128}
!128 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !129, size: 64)
!129 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !130, size: 64)
!130 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!131 = !DILocalVariable(name: "argc", arg: 1, scope: !125, file: !13, line: 62, type: !7)
!132 = !DILocation(line: 62, column: 14, scope: !125)
!133 = !DILocalVariable(name: "argv", arg: 2, scope: !125, file: !13, line: 62, type: !128)
!134 = !DILocation(line: 62, column: 26, scope: !125)
!135 = !DILocation(line: 63, column: 9, scope: !136)
!136 = distinct !DILexicalBlock(scope: !125, file: !13, line: 63, column: 9)
!137 = !DILocation(line: 63, column: 14, scope: !136)
!138 = !DILocation(line: 64, column: 9, scope: !139)
!139 = distinct !DILexicalBlock(scope: !136, file: !13, line: 63, column: 20)
!140 = !DILocalVariable(name: "n", scope: !125, file: !13, line: 67, type: !7)
!141 = !DILocation(line: 67, column: 9, scope: !125)
!142 = !DILocation(line: 67, column: 13, scope: !125)
!143 = !DILocation(line: 67, column: 18, scope: !125)
!144 = !DILocalVariable(name: "data", scope: !125, file: !13, line: 68, type: !6)
!145 = !DILocation(line: 68, column: 10, scope: !125)
!146 = !DILocation(line: 68, column: 46, scope: !125)
!147 = !DILocation(line: 68, column: 31, scope: !125)
!148 = !DILocation(line: 68, column: 48, scope: !125)
!149 = !DILocation(line: 68, column: 24, scope: !125)
!150 = !DILocation(line: 68, column: 17, scope: !125)
!151 = !DILocation(line: 69, column: 10, scope: !152)
!152 = distinct !DILexicalBlock(scope: !125, file: !13, line: 69, column: 9)
!153 = !DILocation(line: 69, column: 16, scope: !152)
!154 = !DILocalVariable(name: "i", scope: !155, file: !13, line: 71, type: !7)
!155 = distinct !DILexicalBlock(scope: !125, file: !13, line: 71, column: 5)
!156 = !DILocation(line: 71, column: 14, scope: !155)
!157 = !DILocation(line: 71, column: 21, scope: !158)
!158 = distinct !DILexicalBlock(scope: !155, file: !13, line: 71, column: 5)
!159 = !DILocation(line: 71, column: 25, scope: !158)
!160 = !DILocation(line: 71, column: 23, scope: !158)
!161 = !DILocation(line: 72, column: 24, scope: !162)
!162 = distinct !DILexicalBlock(scope: !158, file: !13, line: 71, column: 33)
!163 = !DILocation(line: 72, column: 29, scope: !162)
!164 = !DILocation(line: 72, column: 31, scope: !162)
!165 = !DILocation(line: 72, column: 19, scope: !162)
!166 = !DILocation(line: 72, column: 9, scope: !162)
!167 = !DILocation(line: 72, column: 14, scope: !162)
!168 = !DILocation(line: 72, column: 17, scope: !162)
!169 = !DILocation(line: 71, column: 28, scope: !158)
!170 = !DILocation(line: 75, column: 32, scope: !125)
!171 = !DILocation(line: 75, column: 5, scope: !125)
!172 = !DILocation(line: 77, column: 15, scope: !125)
!173 = !DILocation(line: 77, column: 21, scope: !125)
!174 = !DILocation(line: 77, column: 5, scope: !125)
!175 = !DILocation(line: 79, column: 14, scope: !125)
!176 = !DILocation(line: 79, column: 12, scope: !125)
!177 = !DILocation(line: 81, column: 10, scope: !125)
!178 = !DILocation(line: 81, column: 5, scope: !125)
!179 = !DILocation(line: 83, column: 5, scope: !125)
!180 = !DILocation(line: 84, column: 5, scope: !125)
!181 = !DILocation(line: 85, column: 1, scope: !125)

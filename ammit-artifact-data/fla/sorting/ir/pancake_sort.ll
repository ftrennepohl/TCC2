; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c"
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
  store i32 308549936, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar10 = load i32, i32* %switchVar
  switch i32 %switchVar10, label %switchDefault [
    i32 308549936, label %first
    i32 -1871016509, label %if.then
    i32 1898716335, label %if.end
    i32 -1295905635, label %if.then1
    i32 517078601, label %if.end2
    i32 549992652, label %for.cond
    i32 1794633844, label %for.body
    i32 -1332860938, label %for.inc
    i32 1668713689, label %for.end
    i32 -1155253200, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 -1871016509, i32 1898716335
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 -1155253200, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %2 = load i32, i32* %argc.addr, align 4, !dbg !32
  %sub = sub nsw i32 %2, 1, !dbg !33
  store i32 %sub, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %data, metadata !34, metadata !DIExpression()), !dbg !35
  %3 = load i32, i32* %n, align 4, !dbg !36
  %conv = sext i32 %3 to i64, !dbg !37
  %mul = mul i64 %conv, 4, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %4 = bitcast i8* %call to i32*, !dbg !40
  store i32* %4, i32** %data, align 8, !dbg !35
  %5 = load i32*, i32** %data, align 8, !dbg !41
  %tobool = icmp ne i32* %5, null, !dbg !41
  %6 = select i1 %tobool, i32 517078601, i32 -1295905635
  store i32 %6, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !43
  store i32 -1155253200, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %i, align 4, !dbg !46
  store i32 549992652, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %7 = load i32, i32* %i, align 4, !dbg !47
  %8 = load i32, i32* %n, align 4, !dbg !49
  %cmp3 = icmp slt i32 %7, %8, !dbg !50
  %9 = select i1 %cmp3, i32 1794633844, i32 1668713689
  store i32 %9, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %11 = load i32, i32* %i, align 4, !dbg !53
  %add = add nsw i32 %11, 1, !dbg !54
  %idxprom = sext i32 %add to i64, !dbg !51
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !51
  %12 = load i8*, i8** %arrayidx, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %12), !dbg !55
  %13 = load i32*, i32** %data, align 8, !dbg !56
  %14 = load i32, i32* %i, align 4, !dbg !57
  %idxprom6 = sext i32 %14 to i64, !dbg !56
  %arrayidx7 = getelementptr inbounds i32, i32* %13, i64 %idxprom6, !dbg !56
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !58
  store i32 -1332860938, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %15 = load i32, i32* %i, align 4, !dbg !59
  %inc = add nsw i32 %15, 1, !dbg !59
  store i32 %inc, i32* %i, align 4, !dbg !59
  store i32 549992652, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %16 = load i32*, i32** %data, align 8, !dbg !60
  %17 = load i32, i32* %n, align 4, !dbg !61
  call void @pancake_sort(i32* %16, i32 %17), !dbg !62
  %18 = load i32*, i32** %data, align 8, !dbg !63
  %arrayidx8 = getelementptr inbounds i32, i32* %18, i64 0, !dbg !63
  %19 = load i32, i32* %arrayidx8, align 4, !dbg !63
  store i32 %19, i32* @result, align 4, !dbg !64
  %20 = load i32*, i32** %data, align 8, !dbg !65
  %21 = bitcast i32* %20 to i8*, !dbg !65
  call void @free(i8* %21), !dbg !66
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !67
  store i32 0, i32* %retval, align 4, !dbg !68
  store i32 -1155253200, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %22 = load i32, i32* %retval, align 4, !dbg !69
  ret i32 %22, !dbg !69

loopEnd:                                          ; preds = %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal void @pancake_sort(i32* %arr, i32 %n) #0 !dbg !70 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %curr_size = alloca i32, align 4
  %max_idx = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !73, metadata !DIExpression()), !dbg !74
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !75, metadata !DIExpression()), !dbg !76
  call void @llvm.dbg.declare(metadata i32* %curr_size, metadata !77, metadata !DIExpression()), !dbg !79
  %0 = load i32, i32* %n.addr, align 4, !dbg !80
  store i32 %0, i32* %curr_size, align 4, !dbg !79
  %switchVar = alloca i32
  store i32 381867968, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar6 = load i32, i32* %switchVar
  switch i32 %switchVar6, label %switchDefault [
    i32 381867968, label %for.cond
    i32 507950145, label %for.body
    i32 -633156619, label %if.then
    i32 -1461840207, label %if.end
    i32 -1805909169, label %if.then3
    i32 940027474, label %if.end4
    i32 140698234, label %for.inc
    i32 -1767899817, label %for.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %1 = load i32, i32* %curr_size, align 4, !dbg !81
  %cmp = icmp sgt i32 %1, 1, !dbg !83
  %2 = select i1 %cmp, i32 507950145, i32 -1767899817
  store i32 %2, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %max_idx, metadata !84, metadata !DIExpression()), !dbg !86
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !87
  %4 = load i32, i32* %curr_size, align 4, !dbg !88
  %call = call i32 @max_index(i32* %3, i32 %4), !dbg !89
  store i32 %call, i32* %max_idx, align 4, !dbg !86
  %5 = load i32, i32* %max_idx, align 4, !dbg !90
  %6 = load i32, i32* %curr_size, align 4, !dbg !92
  %sub = sub nsw i32 %6, 1, !dbg !93
  %cmp1 = icmp eq i32 %5, %sub, !dbg !94
  %7 = select i1 %cmp1, i32 -633156619, i32 -1461840207
  store i32 %7, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 140698234, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %8 = load i32, i32* %max_idx, align 4, !dbg !95
  %cmp2 = icmp sgt i32 %8, 0, !dbg !97
  %9 = select i1 %cmp2, i32 -1805909169, i32 940027474
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %10 = load i32*, i32** %arr.addr, align 8, !dbg !98
  %11 = load i32, i32* %max_idx, align 4, !dbg !100
  call void @flip(i32* %10, i32 %11), !dbg !101
  store i32 940027474, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  %12 = load i32*, i32** %arr.addr, align 8, !dbg !102
  %13 = load i32, i32* %curr_size, align 4, !dbg !103
  %sub5 = sub nsw i32 %13, 1, !dbg !104
  call void @flip(i32* %12, i32 %sub5), !dbg !105
  store i32 140698234, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %14 = load i32, i32* %curr_size, align 4, !dbg !106
  %dec = add nsw i32 %14, -1, !dbg !106
  store i32 %dec, i32* %curr_size, align 4, !dbg !106
  store i32 381867968, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  ret void, !dbg !107

loopEnd:                                          ; preds = %for.inc, %if.end4, %if.then3, %if.end, %if.then, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @max_index(i32* %arr, i32 %n) #0 !dbg !108 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %idx = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !111, metadata !DIExpression()), !dbg !112
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !113, metadata !DIExpression()), !dbg !114
  call void @llvm.dbg.declare(metadata i32* %idx, metadata !115, metadata !DIExpression()), !dbg !116
  store i32 0, i32* %idx, align 4, !dbg !116
  call void @llvm.dbg.declare(metadata i32* %i, metadata !117, metadata !DIExpression()), !dbg !119
  store i32 1, i32* %i, align 4, !dbg !119
  %switchVar = alloca i32
  store i32 169602455, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar4 = load i32, i32* %switchVar
  switch i32 %switchVar4, label %switchDefault [
    i32 169602455, label %for.cond
    i32 -975832001, label %for.body
    i32 -163256323, label %if.then
    i32 2144013575, label %if.end
    i32 -1746287246, label %for.inc
    i32 808282804, label %for.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %0 = load i32, i32* %i, align 4, !dbg !120
  %1 = load i32, i32* %n.addr, align 4, !dbg !122
  %cmp = icmp slt i32 %0, %1, !dbg !123
  %2 = select i1 %cmp, i32 -975832001, i32 808282804
  store i32 %2, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !124
  %4 = load i32, i32* %i, align 4, !dbg !127
  %idxprom = sext i32 %4 to i64, !dbg !124
  %arrayidx = getelementptr inbounds i32, i32* %3, i64 %idxprom, !dbg !124
  %5 = load i32, i32* %arrayidx, align 4, !dbg !124
  %6 = load i32*, i32** %arr.addr, align 8, !dbg !128
  %7 = load i32, i32* %idx, align 4, !dbg !129
  %idxprom1 = sext i32 %7 to i64, !dbg !128
  %arrayidx2 = getelementptr inbounds i32, i32* %6, i64 %idxprom1, !dbg !128
  %8 = load i32, i32* %arrayidx2, align 4, !dbg !128
  %cmp3 = icmp sgt i32 %5, %8, !dbg !130
  %9 = select i1 %cmp3, i32 -163256323, i32 2144013575
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %10 = load i32, i32* %i, align 4, !dbg !131
  store i32 %10, i32* %idx, align 4, !dbg !132
  store i32 2144013575, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 -1746287246, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %11 = load i32, i32* %i, align 4, !dbg !133
  %inc = add nsw i32 %11, 1, !dbg !133
  store i32 %inc, i32* %i, align 4, !dbg !133
  store i32 169602455, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %12 = load i32, i32* %idx, align 4, !dbg !134
  ret i32 %12, !dbg !135

loopEnd:                                          ; preds = %for.inc, %if.end, %if.then, %for.body, %for.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define internal void @flip(i32* %arr, i32 %k) #0 !dbg !136 {
entry:
  %arr.addr = alloca i32*, align 8
  %k.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %tmp = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !137, metadata !DIExpression()), !dbg !138
  store i32 %k, i32* %k.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addr, metadata !139, metadata !DIExpression()), !dbg !140
  call void @llvm.dbg.declare(metadata i32* %i, metadata !141, metadata !DIExpression()), !dbg !142
  store i32 0, i32* %i, align 4, !dbg !142
  %switchVar = alloca i32
  store i32 -2036736382, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar7 = load i32, i32* %switchVar
  switch i32 %switchVar7, label %switchDefault [
    i32 -2036736382, label %while.cond
    i32 -636960261, label %while.body
    i32 1763418987, label %while.end
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %0 = load i32, i32* %i, align 4, !dbg !143
  %1 = load i32, i32* %k.addr, align 4, !dbg !144
  %cmp = icmp slt i32 %0, %1, !dbg !145
  %2 = select i1 %cmp, i32 -636960261, i32 1763418987
  store i32 %2, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !146, metadata !DIExpression()), !dbg !148
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !149
  %4 = load i32, i32* %i, align 4, !dbg !150
  %idxprom = sext i32 %4 to i64, !dbg !149
  %arrayidx = getelementptr inbounds i32, i32* %3, i64 %idxprom, !dbg !149
  %5 = load i32, i32* %arrayidx, align 4, !dbg !149
  store i32 %5, i32* %tmp, align 4, !dbg !148
  %6 = load i32*, i32** %arr.addr, align 8, !dbg !151
  %7 = load i32, i32* %k.addr, align 4, !dbg !152
  %idxprom1 = sext i32 %7 to i64, !dbg !151
  %arrayidx2 = getelementptr inbounds i32, i32* %6, i64 %idxprom1, !dbg !151
  %8 = load i32, i32* %arrayidx2, align 4, !dbg !151
  %9 = load i32*, i32** %arr.addr, align 8, !dbg !153
  %10 = load i32, i32* %i, align 4, !dbg !154
  %idxprom3 = sext i32 %10 to i64, !dbg !153
  %arrayidx4 = getelementptr inbounds i32, i32* %9, i64 %idxprom3, !dbg !153
  store i32 %8, i32* %arrayidx4, align 4, !dbg !155
  %11 = load i32, i32* %tmp, align 4, !dbg !156
  %12 = load i32*, i32** %arr.addr, align 8, !dbg !157
  %13 = load i32, i32* %k.addr, align 4, !dbg !158
  %idxprom5 = sext i32 %13 to i64, !dbg !157
  %arrayidx6 = getelementptr inbounds i32, i32* %12, i64 %idxprom5, !dbg !157
  store i32 %11, i32* %arrayidx6, align 4, !dbg !159
  %14 = load i32, i32* %i, align 4, !dbg !160
  %inc = add nsw i32 %14, 1, !dbg !160
  store i32 %inc, i32* %i, align 4, !dbg !160
  %15 = load i32, i32* %k.addr, align 4, !dbg !161
  %dec = add nsw i32 %15, -1, !dbg !161
  store i32 %dec, i32* %k.addr, align 4, !dbg !161
  store i32 -2036736382, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  ret void, !dbg !162

loopEnd:                                          ; preds = %while.body, %while.cond, %switchDefault
  br label %loopEntry
}

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/pancake_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 59, type: !16, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 59, type: !7)
!22 = !DILocation(line: 59, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 59, type: !18)
!24 = !DILocation(line: 59, column: 26, scope: !15)
!25 = !DILocation(line: 61, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 61, column: 9)
!27 = !DILocation(line: 61, column: 14, scope: !26)
!28 = !DILocation(line: 62, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !10, line: 61, column: 20)
!30 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 65, type: !7)
!31 = !DILocation(line: 65, column: 9, scope: !15)
!32 = !DILocation(line: 65, column: 13, scope: !15)
!33 = !DILocation(line: 65, column: 18, scope: !15)
!34 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 68, type: !6)
!35 = !DILocation(line: 68, column: 10, scope: !15)
!36 = !DILocation(line: 68, column: 46, scope: !15)
!37 = !DILocation(line: 68, column: 31, scope: !15)
!38 = !DILocation(line: 68, column: 48, scope: !15)
!39 = !DILocation(line: 68, column: 24, scope: !15)
!40 = !DILocation(line: 68, column: 17, scope: !15)
!41 = !DILocation(line: 69, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !15, file: !10, line: 69, column: 9)
!43 = !DILocation(line: 69, column: 16, scope: !42)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 72, type: !7)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 72, column: 5)
!46 = !DILocation(line: 72, column: 14, scope: !45)
!47 = !DILocation(line: 72, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !10, line: 72, column: 5)
!49 = !DILocation(line: 72, column: 25, scope: !48)
!50 = !DILocation(line: 72, column: 23, scope: !48)
!51 = !DILocation(line: 73, column: 24, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !10, line: 72, column: 33)
!53 = !DILocation(line: 73, column: 29, scope: !52)
!54 = !DILocation(line: 73, column: 31, scope: !52)
!55 = !DILocation(line: 73, column: 19, scope: !52)
!56 = !DILocation(line: 73, column: 9, scope: !52)
!57 = !DILocation(line: 73, column: 14, scope: !52)
!58 = !DILocation(line: 73, column: 17, scope: !52)
!59 = !DILocation(line: 72, column: 28, scope: !48)
!60 = !DILocation(line: 77, column: 18, scope: !15)
!61 = !DILocation(line: 77, column: 24, scope: !15)
!62 = !DILocation(line: 77, column: 5, scope: !15)
!63 = !DILocation(line: 80, column: 14, scope: !15)
!64 = !DILocation(line: 80, column: 12, scope: !15)
!65 = !DILocation(line: 82, column: 10, scope: !15)
!66 = !DILocation(line: 82, column: 5, scope: !15)
!67 = !DILocation(line: 84, column: 5, scope: !15)
!68 = !DILocation(line: 85, column: 5, scope: !15)
!69 = !DILocation(line: 86, column: 1, scope: !15)
!70 = distinct !DISubprogram(name: "pancake_sort", scope: !10, file: !10, line: 45, type: !71, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!71 = !DISubroutineType(types: !72)
!72 = !{null, !6, !7}
!73 = !DILocalVariable(name: "arr", arg: 1, scope: !70, file: !10, line: 45, type: !6)
!74 = !DILocation(line: 45, column: 31, scope: !70)
!75 = !DILocalVariable(name: "n", arg: 2, scope: !70, file: !10, line: 45, type: !7)
!76 = !DILocation(line: 45, column: 40, scope: !70)
!77 = !DILocalVariable(name: "curr_size", scope: !78, file: !10, line: 47, type: !7)
!78 = distinct !DILexicalBlock(scope: !70, file: !10, line: 47, column: 5)
!79 = !DILocation(line: 47, column: 14, scope: !78)
!80 = !DILocation(line: 47, column: 26, scope: !78)
!81 = !DILocation(line: 47, column: 29, scope: !82)
!82 = distinct !DILexicalBlock(scope: !78, file: !10, line: 47, column: 5)
!83 = !DILocation(line: 47, column: 39, scope: !82)
!84 = !DILocalVariable(name: "max_idx", scope: !85, file: !10, line: 48, type: !7)
!85 = distinct !DILexicalBlock(scope: !82, file: !10, line: 47, column: 57)
!86 = !DILocation(line: 48, column: 13, scope: !85)
!87 = !DILocation(line: 48, column: 33, scope: !85)
!88 = !DILocation(line: 48, column: 38, scope: !85)
!89 = !DILocation(line: 48, column: 23, scope: !85)
!90 = !DILocation(line: 50, column: 13, scope: !91)
!91 = distinct !DILexicalBlock(scope: !85, file: !10, line: 50, column: 13)
!92 = !DILocation(line: 50, column: 24, scope: !91)
!93 = !DILocation(line: 50, column: 34, scope: !91)
!94 = !DILocation(line: 50, column: 21, scope: !91)
!95 = !DILocation(line: 52, column: 13, scope: !96)
!96 = distinct !DILexicalBlock(scope: !85, file: !10, line: 52, column: 13)
!97 = !DILocation(line: 52, column: 21, scope: !96)
!98 = !DILocation(line: 53, column: 18, scope: !99)
!99 = distinct !DILexicalBlock(scope: !96, file: !10, line: 52, column: 26)
!100 = !DILocation(line: 53, column: 23, scope: !99)
!101 = !DILocation(line: 53, column: 13, scope: !99)
!102 = !DILocation(line: 55, column: 14, scope: !85)
!103 = !DILocation(line: 55, column: 19, scope: !85)
!104 = !DILocation(line: 55, column: 29, scope: !85)
!105 = !DILocation(line: 55, column: 9, scope: !85)
!106 = !DILocation(line: 47, column: 44, scope: !82)
!107 = !DILocation(line: 57, column: 1, scope: !70)
!108 = distinct !DISubprogram(name: "max_index", scope: !10, file: !10, line: 35, type: !109, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!109 = !DISubroutineType(types: !110)
!110 = !{!7, !6, !7}
!111 = !DILocalVariable(name: "arr", arg: 1, scope: !108, file: !10, line: 35, type: !6)
!112 = !DILocation(line: 35, column: 27, scope: !108)
!113 = !DILocalVariable(name: "n", arg: 2, scope: !108, file: !10, line: 35, type: !7)
!114 = !DILocation(line: 35, column: 36, scope: !108)
!115 = !DILocalVariable(name: "idx", scope: !108, file: !10, line: 37, type: !7)
!116 = !DILocation(line: 37, column: 9, scope: !108)
!117 = !DILocalVariable(name: "i", scope: !118, file: !10, line: 38, type: !7)
!118 = distinct !DILexicalBlock(scope: !108, file: !10, line: 38, column: 5)
!119 = !DILocation(line: 38, column: 14, scope: !118)
!120 = !DILocation(line: 38, column: 21, scope: !121)
!121 = distinct !DILexicalBlock(scope: !118, file: !10, line: 38, column: 5)
!122 = !DILocation(line: 38, column: 25, scope: !121)
!123 = !DILocation(line: 38, column: 23, scope: !121)
!124 = !DILocation(line: 39, column: 13, scope: !125)
!125 = distinct !DILexicalBlock(scope: !126, file: !10, line: 39, column: 13)
!126 = distinct !DILexicalBlock(scope: !121, file: !10, line: 38, column: 33)
!127 = !DILocation(line: 39, column: 17, scope: !125)
!128 = !DILocation(line: 39, column: 22, scope: !125)
!129 = !DILocation(line: 39, column: 26, scope: !125)
!130 = !DILocation(line: 39, column: 20, scope: !125)
!131 = !DILocation(line: 39, column: 38, scope: !125)
!132 = !DILocation(line: 39, column: 36, scope: !125)
!133 = !DILocation(line: 38, column: 28, scope: !121)
!134 = !DILocation(line: 41, column: 12, scope: !108)
!135 = !DILocation(line: 41, column: 5, scope: !108)
!136 = distinct !DISubprogram(name: "flip", scope: !10, file: !10, line: 22, type: !71, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!137 = !DILocalVariable(name: "arr", arg: 1, scope: !136, file: !10, line: 22, type: !6)
!138 = !DILocation(line: 22, column: 23, scope: !136)
!139 = !DILocalVariable(name: "k", arg: 2, scope: !136, file: !10, line: 22, type: !7)
!140 = !DILocation(line: 22, column: 32, scope: !136)
!141 = !DILocalVariable(name: "i", scope: !136, file: !10, line: 24, type: !7)
!142 = !DILocation(line: 24, column: 9, scope: !136)
!143 = !DILocation(line: 25, column: 12, scope: !136)
!144 = !DILocation(line: 25, column: 16, scope: !136)
!145 = !DILocation(line: 25, column: 14, scope: !136)
!146 = !DILocalVariable(name: "tmp", scope: !147, file: !10, line: 26, type: !7)
!147 = distinct !DILexicalBlock(scope: !136, file: !10, line: 25, column: 19)
!148 = !DILocation(line: 26, column: 13, scope: !147)
!149 = !DILocation(line: 26, column: 23, scope: !147)
!150 = !DILocation(line: 26, column: 27, scope: !147)
!151 = !DILocation(line: 27, column: 23, scope: !147)
!152 = !DILocation(line: 27, column: 27, scope: !147)
!153 = !DILocation(line: 27, column: 9, scope: !147)
!154 = !DILocation(line: 27, column: 13, scope: !147)
!155 = !DILocation(line: 27, column: 21, scope: !147)
!156 = !DILocation(line: 28, column: 23, scope: !147)
!157 = !DILocation(line: 28, column: 9, scope: !147)
!158 = !DILocation(line: 28, column: 13, scope: !147)
!159 = !DILocation(line: 28, column: 21, scope: !147)
!160 = !DILocation(line: 29, column: 9, scope: !147)
!161 = !DILocation(line: 30, column: 9, scope: !147)
!162 = !DILocation(line: 32, column: 1, scope: !136)

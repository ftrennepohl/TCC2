; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/tree_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/tree_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Node = type { i32, %struct.Node*, %struct.Node* }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !21 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %root = alloca %struct.Node*, align 8
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %sorted = alloca i32*, align 8
  %idx = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !27, metadata !DIExpression()), !dbg !28
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !29, metadata !DIExpression()), !dbg !30
  %0 = load i32, i32* %argc.addr, align 4, !dbg !31
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1975069337, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar15 = load i32, i32* %switchVar
  switch i32 %switchVar15, label %switchDefault [
    i32 -1975069337, label %first
    i32 836144448, label %if.then
    i32 182023813, label %if.end
    i32 28960247, label %for.cond
    i32 1473390056, label %for.body
    i32 323304829, label %if.then3
    i32 -2132022143, label %if.end4
    i32 1874681931, label %for.inc
    i32 -744032607, label %for.end
    i32 233445330, label %if.then7
    i32 -1091560830, label %if.end8
    i32 -1875441639, label %if.then11
    i32 2126789812, label %if.end13
    i32 -621047326, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !33
  %1 = select i1 %cmp, i32 836144448, i32 182023813
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !34
  store i32 -621047326, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !36, metadata !DIExpression()), !dbg !37
  %2 = load i32, i32* %argc.addr, align 4, !dbg !38
  %sub = sub nsw i32 %2, 1, !dbg !39
  store i32 %sub, i32* %n, align 4, !dbg !37
  call void @llvm.dbg.declare(metadata %struct.Node** %root, metadata !40, metadata !DIExpression()), !dbg !41
  store %struct.Node* null, %struct.Node** %root, align 8, !dbg !41
  call void @llvm.dbg.declare(metadata i32* %i, metadata !42, metadata !DIExpression()), !dbg !44
  store i32 0, i32* %i, align 4, !dbg !44
  store i32 28960247, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %3 = load i32, i32* %i, align 4, !dbg !45
  %4 = load i32, i32* %n, align 4, !dbg !47
  %cmp1 = icmp slt i32 %3, %4, !dbg !48
  %5 = select i1 %cmp1, i32 1473390056, i32 -744032607
  store i32 %5, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !49, metadata !DIExpression()), !dbg !51
  %6 = load i8**, i8*** %argv.addr, align 8, !dbg !52
  %7 = load i32, i32* %i, align 4, !dbg !53
  %add = add nsw i32 %7, 1, !dbg !54
  %idxprom = sext i32 %add to i64, !dbg !52
  %arrayidx = getelementptr inbounds i8*, i8** %6, i64 %idxprom, !dbg !52
  %8 = load i8*, i8** %arrayidx, align 8, !dbg !52
  %call = call i32 @atoi(i8* %8), !dbg !55
  store i32 %call, i32* %value, align 4, !dbg !51
  %9 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !56
  %10 = load i32, i32* %value, align 4, !dbg !57
  %call2 = call %struct.Node* @bst_insert(%struct.Node* %9, i32 %10), !dbg !58
  store %struct.Node* %call2, %struct.Node** %root, align 8, !dbg !59
  %11 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !60
  %tobool = icmp ne %struct.Node* %11, null, !dbg !60
  %12 = select i1 %tobool, i32 -2132022143, i32 323304829
  store i32 %12, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !62
  store i32 -621047326, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 1874681931, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %13 = load i32, i32* %i, align 4, !dbg !63
  %inc = add nsw i32 %13, 1, !dbg !63
  store i32 %inc, i32* %i, align 4, !dbg !63
  store i32 28960247, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32** %sorted, metadata !64, metadata !DIExpression()), !dbg !65
  %14 = load i32, i32* %n, align 4, !dbg !66
  %conv = sext i32 %14 to i64, !dbg !67
  %mul = mul i64 %conv, 4, !dbg !68
  %call5 = call i8* @malloc(i64 %mul), !dbg !69
  %15 = bitcast i8* %call5 to i32*, !dbg !70
  store i32* %15, i32** %sorted, align 8, !dbg !65
  %16 = load i32*, i32** %sorted, align 8, !dbg !71
  %tobool6 = icmp ne i32* %16, null, !dbg !71
  %17 = select i1 %tobool6, i32 -1091560830, i32 233445330
  store i32 %17, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %18 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !73
  call void @bst_free(%struct.Node* %18), !dbg !75
  store i32 1, i32* %retval, align 4, !dbg !76
  store i32 -621047326, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %idx, metadata !77, metadata !DIExpression()), !dbg !78
  store i32 0, i32* %idx, align 4, !dbg !78
  %19 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !79
  %20 = load i32*, i32** %sorted, align 8, !dbg !80
  call void @bst_inorder(%struct.Node* %19, i32* %20, i32* %idx), !dbg !81
  %21 = load i32, i32* %n, align 4, !dbg !82
  %cmp9 = icmp sgt i32 %21, 0, !dbg !84
  %22 = select i1 %cmp9, i32 -1875441639, i32 2126789812
  store i32 %22, i32* %switchVar
  br label %loopEnd

if.then11:                                        ; preds = %loopEntry
  %23 = load i32*, i32** %sorted, align 8, !dbg !85
  %arrayidx12 = getelementptr inbounds i32, i32* %23, i64 0, !dbg !85
  %24 = load i32, i32* %arrayidx12, align 4, !dbg !85
  store i32 %24, i32* @result, align 4, !dbg !86
  store i32 2126789812, i32* %switchVar
  br label %loopEnd

if.end13:                                         ; preds = %loopEntry
  %25 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !87
  call void @bst_free(%struct.Node* %25), !dbg !88
  %26 = load i32*, i32** %sorted, align 8, !dbg !89
  %27 = bitcast i32* %26 to i8*, !dbg !89
  call void @free(i8* %27), !dbg !90
  %call14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !91
  store i32 0, i32* %retval, align 4, !dbg !92
  store i32 -621047326, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %28 = load i32, i32* %retval, align 4, !dbg !93
  ret i32 %28, !dbg !93

loopEnd:                                          ; preds = %if.end13, %if.then11, %if.end8, %if.then7, %for.end, %for.inc, %if.end4, %if.then3, %for.body, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal %struct.Node* @bst_insert(%struct.Node* %root, i32 %key) #0 !dbg !94 {
entry:
  %.reg2mem = alloca %struct.Node*
  %retval = alloca %struct.Node*, align 8
  %root.addr = alloca %struct.Node*, align 8
  %key.addr = alloca i32, align 4
  %node = alloca %struct.Node*, align 8
  store %struct.Node* %root, %struct.Node** %root.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Node** %root.addr, metadata !97, metadata !DIExpression()), !dbg !98
  store i32 %key, i32* %key.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %key.addr, metadata !99, metadata !DIExpression()), !dbg !100
  %0 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !101
  store %struct.Node* %0, %struct.Node** %.reg2mem
  %switchVar = alloca i32
  store i32 760145795, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar14 = load i32, i32* %switchVar
  switch i32 %switchVar14, label %switchDefault [
    i32 760145795, label %first
    i32 950529911, label %if.then
    i32 1189604455, label %if.then2
    i32 -788813064, label %if.end
    i32 1863165521, label %if.end4
    i32 -1090460742, label %if.then6
    i32 182279921, label %if.else
    i32 -110173079, label %if.end13
    i32 -559202089, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile %struct.Node*, %struct.Node** %.reg2mem
  %tobool = icmp ne %struct.Node* %.reload, null, !dbg !101
  %1 = select i1 %tobool, i32 1863165521, i32 950529911
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata %struct.Node** %node, metadata !103, metadata !DIExpression()), !dbg !105
  %call = call i8* @malloc(i64 24), !dbg !106
  %2 = bitcast i8* %call to %struct.Node*, !dbg !107
  store %struct.Node* %2, %struct.Node** %node, align 8, !dbg !105
  %3 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !108
  %tobool1 = icmp ne %struct.Node* %3, null, !dbg !108
  %4 = select i1 %tobool1, i32 -788813064, i32 1189604455
  store i32 %4, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  store %struct.Node* null, %struct.Node** %retval, align 8, !dbg !110
  store i32 -559202089, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %5 = load i32, i32* %key.addr, align 4, !dbg !111
  %6 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !112
  %key3 = getelementptr inbounds %struct.Node, %struct.Node* %6, i32 0, i32 0, !dbg !113
  store i32 %5, i32* %key3, align 8, !dbg !114
  %7 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !115
  %left = getelementptr inbounds %struct.Node, %struct.Node* %7, i32 0, i32 1, !dbg !116
  store %struct.Node* null, %struct.Node** %left, align 8, !dbg !117
  %8 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !118
  %right = getelementptr inbounds %struct.Node, %struct.Node* %8, i32 0, i32 2, !dbg !119
  store %struct.Node* null, %struct.Node** %right, align 8, !dbg !120
  %9 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !121
  store %struct.Node* %9, %struct.Node** %retval, align 8, !dbg !122
  store i32 -559202089, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  %10 = load i32, i32* %key.addr, align 4, !dbg !123
  %11 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !125
  %key5 = getelementptr inbounds %struct.Node, %struct.Node* %11, i32 0, i32 0, !dbg !126
  %12 = load i32, i32* %key5, align 8, !dbg !126
  %cmp = icmp slt i32 %10, %12, !dbg !127
  %13 = select i1 %cmp, i32 -1090460742, i32 182279921
  store i32 %13, i32* %switchVar
  br label %loopEnd

if.then6:                                         ; preds = %loopEntry
  %14 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !128
  %left7 = getelementptr inbounds %struct.Node, %struct.Node* %14, i32 0, i32 1, !dbg !129
  %15 = load %struct.Node*, %struct.Node** %left7, align 8, !dbg !129
  %16 = load i32, i32* %key.addr, align 4, !dbg !130
  %call8 = call %struct.Node* @bst_insert(%struct.Node* %15, i32 %16), !dbg !131
  %17 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !132
  %left9 = getelementptr inbounds %struct.Node, %struct.Node* %17, i32 0, i32 1, !dbg !133
  store %struct.Node* %call8, %struct.Node** %left9, align 8, !dbg !134
  store i32 -110173079, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %18 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !135
  %right10 = getelementptr inbounds %struct.Node, %struct.Node* %18, i32 0, i32 2, !dbg !136
  %19 = load %struct.Node*, %struct.Node** %right10, align 8, !dbg !136
  %20 = load i32, i32* %key.addr, align 4, !dbg !137
  %call11 = call %struct.Node* @bst_insert(%struct.Node* %19, i32 %20), !dbg !138
  %21 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !139
  %right12 = getelementptr inbounds %struct.Node, %struct.Node* %21, i32 0, i32 2, !dbg !140
  store %struct.Node* %call11, %struct.Node** %right12, align 8, !dbg !141
  store i32 -110173079, i32* %switchVar
  br label %loopEnd

if.end13:                                         ; preds = %loopEntry
  %22 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !142
  store %struct.Node* %22, %struct.Node** %retval, align 8, !dbg !143
  store i32 -559202089, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %23 = load %struct.Node*, %struct.Node** %retval, align 8, !dbg !144
  ret %struct.Node* %23, !dbg !144

loopEnd:                                          ; preds = %if.end13, %if.else, %if.then6, %if.end4, %if.end, %if.then2, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i8* @malloc(i64) #2

; Function Attrs: noinline nounwind uwtable
define internal void @bst_free(%struct.Node* %root) #0 !dbg !145 {
entry:
  %.reg2mem = alloca %struct.Node*
  %root.addr = alloca %struct.Node*, align 8
  store %struct.Node* %root, %struct.Node** %root.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Node** %root.addr, metadata !148, metadata !DIExpression()), !dbg !149
  %0 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !150
  store %struct.Node* %0, %struct.Node** %.reg2mem
  %switchVar = alloca i32
  store i32 1778523081, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 1778523081, label %first
    i32 -1352978106, label %if.then
    i32 244110112, label %if.end
    i32 -1425250255, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile %struct.Node*, %struct.Node** %.reg2mem
  %tobool = icmp ne %struct.Node* %.reload, null, !dbg !150
  %1 = select i1 %tobool, i32 244110112, i32 -1352978106
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 -1425250255, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %2 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !152
  %left = getelementptr inbounds %struct.Node, %struct.Node* %2, i32 0, i32 1, !dbg !153
  %3 = load %struct.Node*, %struct.Node** %left, align 8, !dbg !153
  call void @bst_free(%struct.Node* %3), !dbg !154
  %4 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !155
  %right = getelementptr inbounds %struct.Node, %struct.Node* %4, i32 0, i32 2, !dbg !156
  %5 = load %struct.Node*, %struct.Node** %right, align 8, !dbg !156
  call void @bst_free(%struct.Node* %5), !dbg !157
  %6 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !158
  %7 = bitcast %struct.Node* %6 to i8*, !dbg !158
  call void @free(i8* %7), !dbg !159
  store i32 -1425250255, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  ret void, !dbg !160

loopEnd:                                          ; preds = %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define internal void @bst_inorder(%struct.Node* %root, i32* %arr, i32* %idx) #0 !dbg !161 {
entry:
  %.reg2mem = alloca %struct.Node*
  %root.addr = alloca %struct.Node*, align 8
  %arr.addr = alloca i32*, align 8
  %idx.addr = alloca i32*, align 8
  store %struct.Node* %root, %struct.Node** %root.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Node** %root.addr, metadata !164, metadata !DIExpression()), !dbg !165
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !166, metadata !DIExpression()), !dbg !167
  store i32* %idx, i32** %idx.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %idx.addr, metadata !168, metadata !DIExpression()), !dbg !169
  %0 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !170
  store %struct.Node* %0, %struct.Node** %.reg2mem
  %switchVar = alloca i32
  store i32 -1253951914, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar1 = load i32, i32* %switchVar
  switch i32 %switchVar1, label %switchDefault [
    i32 -1253951914, label %first
    i32 -1971693761, label %if.then
    i32 -641602013, label %if.end
    i32 1091202623, label %return
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile %struct.Node*, %struct.Node** %.reg2mem
  %tobool = icmp ne %struct.Node* %.reload, null, !dbg !170
  %1 = select i1 %tobool, i32 -641602013, i32 -1971693761
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1091202623, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %2 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !172
  %left = getelementptr inbounds %struct.Node, %struct.Node* %2, i32 0, i32 1, !dbg !173
  %3 = load %struct.Node*, %struct.Node** %left, align 8, !dbg !173
  %4 = load i32*, i32** %arr.addr, align 8, !dbg !174
  %5 = load i32*, i32** %idx.addr, align 8, !dbg !175
  call void @bst_inorder(%struct.Node* %3, i32* %4, i32* %5), !dbg !176
  %6 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !177
  %key = getelementptr inbounds %struct.Node, %struct.Node* %6, i32 0, i32 0, !dbg !178
  %7 = load i32, i32* %key, align 8, !dbg !178
  %8 = load i32*, i32** %arr.addr, align 8, !dbg !179
  %9 = load i32*, i32** %idx.addr, align 8, !dbg !180
  %10 = load i32, i32* %9, align 4, !dbg !181
  %inc = add nsw i32 %10, 1, !dbg !181
  store i32 %inc, i32* %9, align 4, !dbg !181
  %idxprom = sext i32 %10 to i64, !dbg !179
  %arrayidx = getelementptr inbounds i32, i32* %8, i64 %idxprom, !dbg !179
  store i32 %7, i32* %arrayidx, align 4, !dbg !182
  %11 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !183
  %right = getelementptr inbounds %struct.Node, %struct.Node* %11, i32 0, i32 2, !dbg !184
  %12 = load %struct.Node*, %struct.Node** %right, align 8, !dbg !184
  %13 = load i32*, i32** %arr.addr, align 8, !dbg !185
  %14 = load i32*, i32** %idx.addr, align 8, !dbg !186
  call void @bst_inorder(%struct.Node* %12, i32* %13, i32* %14), !dbg !187
  store i32 1091202623, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  ret void, !dbg !188

loopEnd:                                          ; preds = %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!17, !18, !19}
!llvm.ident = !{!20}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !11, line: 15, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/tree_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!10 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Node", file: !11, line: 23, size: 192, elements: !12)
!11 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/tree_sort.c", directory: "/CC-Artifact")
!12 = !{!13, !14, !15}
!13 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !10, file: !11, line: 24, baseType: !7, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !10, file: !11, line: 25, baseType: !9, size: 64, offset: 64)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !10, file: !11, line: 26, baseType: !9, size: 64, offset: 128)
!16 = !{!0}
!17 = !{i32 7, !"Dwarf Version", i32 4}
!18 = !{i32 2, !"Debug Info Version", i32 3}
!19 = !{i32 1, !"wchar_size", i32 4}
!20 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!21 = distinct !DISubprogram(name: "main", scope: !11, file: !11, line: 65, type: !22, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!22 = !DISubroutineType(types: !23)
!23 = !{!7, !7, !24}
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 64)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!26 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!27 = !DILocalVariable(name: "argc", arg: 1, scope: !21, file: !11, line: 65, type: !7)
!28 = !DILocation(line: 65, column: 14, scope: !21)
!29 = !DILocalVariable(name: "argv", arg: 2, scope: !21, file: !11, line: 65, type: !24)
!30 = !DILocation(line: 65, column: 26, scope: !21)
!31 = !DILocation(line: 67, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !21, file: !11, line: 67, column: 9)
!33 = !DILocation(line: 67, column: 14, scope: !32)
!34 = !DILocation(line: 68, column: 9, scope: !35)
!35 = distinct !DILexicalBlock(scope: !32, file: !11, line: 67, column: 20)
!36 = !DILocalVariable(name: "n", scope: !21, file: !11, line: 71, type: !7)
!37 = !DILocation(line: 71, column: 9, scope: !21)
!38 = !DILocation(line: 71, column: 13, scope: !21)
!39 = !DILocation(line: 71, column: 18, scope: !21)
!40 = !DILocalVariable(name: "root", scope: !21, file: !11, line: 74, type: !9)
!41 = !DILocation(line: 74, column: 18, scope: !21)
!42 = !DILocalVariable(name: "i", scope: !43, file: !11, line: 75, type: !7)
!43 = distinct !DILexicalBlock(scope: !21, file: !11, line: 75, column: 5)
!44 = !DILocation(line: 75, column: 14, scope: !43)
!45 = !DILocation(line: 75, column: 21, scope: !46)
!46 = distinct !DILexicalBlock(scope: !43, file: !11, line: 75, column: 5)
!47 = !DILocation(line: 75, column: 25, scope: !46)
!48 = !DILocation(line: 75, column: 23, scope: !46)
!49 = !DILocalVariable(name: "value", scope: !50, file: !11, line: 76, type: !7)
!50 = distinct !DILexicalBlock(scope: !46, file: !11, line: 75, column: 33)
!51 = !DILocation(line: 76, column: 13, scope: !50)
!52 = !DILocation(line: 76, column: 26, scope: !50)
!53 = !DILocation(line: 76, column: 31, scope: !50)
!54 = !DILocation(line: 76, column: 33, scope: !50)
!55 = !DILocation(line: 76, column: 21, scope: !50)
!56 = !DILocation(line: 77, column: 27, scope: !50)
!57 = !DILocation(line: 77, column: 33, scope: !50)
!58 = !DILocation(line: 77, column: 16, scope: !50)
!59 = !DILocation(line: 77, column: 14, scope: !50)
!60 = !DILocation(line: 78, column: 14, scope: !61)
!61 = distinct !DILexicalBlock(scope: !50, file: !11, line: 78, column: 13)
!62 = !DILocation(line: 78, column: 20, scope: !61)
!63 = !DILocation(line: 75, column: 28, scope: !46)
!64 = !DILocalVariable(name: "sorted", scope: !21, file: !11, line: 82, type: !6)
!65 = !DILocation(line: 82, column: 10, scope: !21)
!66 = !DILocation(line: 82, column: 48, scope: !21)
!67 = !DILocation(line: 82, column: 33, scope: !21)
!68 = !DILocation(line: 82, column: 50, scope: !21)
!69 = !DILocation(line: 82, column: 26, scope: !21)
!70 = !DILocation(line: 82, column: 19, scope: !21)
!71 = !DILocation(line: 83, column: 10, scope: !72)
!72 = distinct !DILexicalBlock(scope: !21, file: !11, line: 83, column: 9)
!73 = !DILocation(line: 84, column: 18, scope: !74)
!74 = distinct !DILexicalBlock(scope: !72, file: !11, line: 83, column: 18)
!75 = !DILocation(line: 84, column: 9, scope: !74)
!76 = !DILocation(line: 85, column: 9, scope: !74)
!77 = !DILocalVariable(name: "idx", scope: !21, file: !11, line: 89, type: !7)
!78 = !DILocation(line: 89, column: 9, scope: !21)
!79 = !DILocation(line: 90, column: 17, scope: !21)
!80 = !DILocation(line: 90, column: 23, scope: !21)
!81 = !DILocation(line: 90, column: 5, scope: !21)
!82 = !DILocation(line: 93, column: 9, scope: !83)
!83 = distinct !DILexicalBlock(scope: !21, file: !11, line: 93, column: 9)
!84 = !DILocation(line: 93, column: 11, scope: !83)
!85 = !DILocation(line: 93, column: 25, scope: !83)
!86 = !DILocation(line: 93, column: 23, scope: !83)
!87 = !DILocation(line: 96, column: 14, scope: !21)
!88 = !DILocation(line: 96, column: 5, scope: !21)
!89 = !DILocation(line: 97, column: 10, scope: !21)
!90 = !DILocation(line: 97, column: 5, scope: !21)
!91 = !DILocation(line: 99, column: 5, scope: !21)
!92 = !DILocation(line: 100, column: 5, scope: !21)
!93 = !DILocation(line: 101, column: 1, scope: !21)
!94 = distinct !DISubprogram(name: "bst_insert", scope: !11, file: !11, line: 30, type: !95, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!95 = !DISubroutineType(types: !96)
!96 = !{!9, !9, !7}
!97 = !DILocalVariable(name: "root", arg: 1, scope: !94, file: !11, line: 30, type: !9)
!98 = !DILocation(line: 30, column: 45, scope: !94)
!99 = !DILocalVariable(name: "key", arg: 2, scope: !94, file: !11, line: 30, type: !7)
!100 = !DILocation(line: 30, column: 55, scope: !94)
!101 = !DILocation(line: 32, column: 10, scope: !102)
!102 = distinct !DILexicalBlock(scope: !94, file: !11, line: 32, column: 9)
!103 = !DILocalVariable(name: "node", scope: !104, file: !11, line: 33, type: !9)
!104 = distinct !DILexicalBlock(scope: !102, file: !11, line: 32, column: 16)
!105 = !DILocation(line: 33, column: 22, scope: !104)
!106 = !DILocation(line: 33, column: 44, scope: !104)
!107 = !DILocation(line: 33, column: 29, scope: !104)
!108 = !DILocation(line: 34, column: 14, scope: !109)
!109 = distinct !DILexicalBlock(scope: !104, file: !11, line: 34, column: 13)
!110 = !DILocation(line: 34, column: 20, scope: !109)
!111 = !DILocation(line: 35, column: 21, scope: !104)
!112 = !DILocation(line: 35, column: 9, scope: !104)
!113 = !DILocation(line: 35, column: 15, scope: !104)
!114 = !DILocation(line: 35, column: 19, scope: !104)
!115 = !DILocation(line: 36, column: 9, scope: !104)
!116 = !DILocation(line: 36, column: 15, scope: !104)
!117 = !DILocation(line: 36, column: 20, scope: !104)
!118 = !DILocation(line: 37, column: 9, scope: !104)
!119 = !DILocation(line: 37, column: 15, scope: !104)
!120 = !DILocation(line: 37, column: 21, scope: !104)
!121 = !DILocation(line: 38, column: 16, scope: !104)
!122 = !DILocation(line: 38, column: 9, scope: !104)
!123 = !DILocation(line: 40, column: 9, scope: !124)
!124 = distinct !DILexicalBlock(scope: !94, file: !11, line: 40, column: 9)
!125 = !DILocation(line: 40, column: 15, scope: !124)
!126 = !DILocation(line: 40, column: 21, scope: !124)
!127 = !DILocation(line: 40, column: 13, scope: !124)
!128 = !DILocation(line: 41, column: 34, scope: !124)
!129 = !DILocation(line: 41, column: 40, scope: !124)
!130 = !DILocation(line: 41, column: 47, scope: !124)
!131 = !DILocation(line: 41, column: 23, scope: !124)
!132 = !DILocation(line: 41, column: 9, scope: !124)
!133 = !DILocation(line: 41, column: 15, scope: !124)
!134 = !DILocation(line: 41, column: 21, scope: !124)
!135 = !DILocation(line: 43, column: 34, scope: !124)
!136 = !DILocation(line: 43, column: 40, scope: !124)
!137 = !DILocation(line: 43, column: 47, scope: !124)
!138 = !DILocation(line: 43, column: 23, scope: !124)
!139 = !DILocation(line: 43, column: 9, scope: !124)
!140 = !DILocation(line: 43, column: 15, scope: !124)
!141 = !DILocation(line: 43, column: 21, scope: !124)
!142 = !DILocation(line: 44, column: 12, scope: !94)
!143 = !DILocation(line: 44, column: 5, scope: !94)
!144 = !DILocation(line: 45, column: 1, scope: !94)
!145 = distinct !DISubprogram(name: "bst_free", scope: !11, file: !11, line: 57, type: !146, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!146 = !DISubroutineType(types: !147)
!147 = !{null, !9}
!148 = !DILocalVariable(name: "root", arg: 1, scope: !145, file: !11, line: 57, type: !9)
!149 = !DILocation(line: 57, column: 35, scope: !145)
!150 = !DILocation(line: 59, column: 10, scope: !151)
!151 = distinct !DILexicalBlock(scope: !145, file: !11, line: 59, column: 9)
!152 = !DILocation(line: 60, column: 14, scope: !145)
!153 = !DILocation(line: 60, column: 20, scope: !145)
!154 = !DILocation(line: 60, column: 5, scope: !145)
!155 = !DILocation(line: 61, column: 14, scope: !145)
!156 = !DILocation(line: 61, column: 20, scope: !145)
!157 = !DILocation(line: 61, column: 5, scope: !145)
!158 = !DILocation(line: 62, column: 10, scope: !145)
!159 = !DILocation(line: 62, column: 5, scope: !145)
!160 = !DILocation(line: 63, column: 1, scope: !145)
!161 = distinct !DISubprogram(name: "bst_inorder", scope: !11, file: !11, line: 48, type: !162, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!162 = !DISubroutineType(types: !163)
!163 = !{null, !9, !6, !6}
!164 = !DILocalVariable(name: "root", arg: 1, scope: !161, file: !11, line: 48, type: !9)
!165 = !DILocation(line: 48, column: 38, scope: !161)
!166 = !DILocalVariable(name: "arr", arg: 2, scope: !161, file: !11, line: 48, type: !6)
!167 = !DILocation(line: 48, column: 49, scope: !161)
!168 = !DILocalVariable(name: "idx", arg: 3, scope: !161, file: !11, line: 48, type: !6)
!169 = !DILocation(line: 48, column: 59, scope: !161)
!170 = !DILocation(line: 50, column: 10, scope: !171)
!171 = distinct !DILexicalBlock(scope: !161, file: !11, line: 50, column: 9)
!172 = !DILocation(line: 51, column: 17, scope: !161)
!173 = !DILocation(line: 51, column: 23, scope: !161)
!174 = !DILocation(line: 51, column: 30, scope: !161)
!175 = !DILocation(line: 51, column: 35, scope: !161)
!176 = !DILocation(line: 51, column: 5, scope: !161)
!177 = !DILocation(line: 52, column: 21, scope: !161)
!178 = !DILocation(line: 52, column: 27, scope: !161)
!179 = !DILocation(line: 52, column: 5, scope: !161)
!180 = !DILocation(line: 52, column: 11, scope: !161)
!181 = !DILocation(line: 52, column: 15, scope: !161)
!182 = !DILocation(line: 52, column: 19, scope: !161)
!183 = !DILocation(line: 53, column: 17, scope: !161)
!184 = !DILocation(line: 53, column: 23, scope: !161)
!185 = !DILocation(line: 53, column: 30, scope: !161)
!186 = !DILocation(line: 53, column: 35, scope: !161)
!187 = !DILocation(line: 53, column: 5, scope: !161)
!188 = !DILocation(line: 54, column: 1, scope: !161)

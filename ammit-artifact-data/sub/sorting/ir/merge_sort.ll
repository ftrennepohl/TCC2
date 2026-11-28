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
  br label %while.cond, !dbg !37

while.cond:                                       ; preds = %if.end, %entry
  %3 = load i32, i32* %i, align 4, !dbg !38
  %4 = load i32, i32* %mid.addr, align 4, !dbg !39
  %cmp = icmp slt i32 %3, %4, !dbg !40
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !41

land.rhs:                                         ; preds = %while.cond
  %5 = load i32, i32* %j, align 4, !dbg !42
  %6 = load i32, i32* %right.addr, align 4, !dbg !43
  %cmp1 = icmp slt i32 %5, %6, !dbg !44
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %7 = phi i1 [ false, %while.cond ], [ %cmp1, %land.rhs ], !dbg !45
  br i1 %7, label %while.body, label %while.end, !dbg !37

while.body:                                       ; preds = %land.end
  %8 = load i32*, i32** %data.addr, align 8, !dbg !46
  %9 = load i32, i32* %i, align 4, !dbg !49
  %idxprom = sext i32 %9 to i64, !dbg !46
  %arrayidx = getelementptr inbounds i32, i32* %8, i64 %idxprom, !dbg !46
  %10 = load i32, i32* %arrayidx, align 4, !dbg !46
  %11 = load i32*, i32** %data.addr, align 8, !dbg !50
  %12 = load i32, i32* %j, align 4, !dbg !51
  %idxprom2 = sext i32 %12 to i64, !dbg !50
  %arrayidx3 = getelementptr inbounds i32, i32* %11, i64 %idxprom2, !dbg !50
  %13 = load i32, i32* %arrayidx3, align 4, !dbg !50
  %cmp4 = icmp sle i32 %10, %13, !dbg !52
  br i1 %cmp4, label %if.then, label %if.else, !dbg !53

if.then:                                          ; preds = %while.body
  %14 = load i32*, i32** %data.addr, align 8, !dbg !54
  %15 = load i32, i32* %i, align 4, !dbg !56
  %16 = sub i32 0, 1
  %17 = sub i32 %15, %16
  %inc = add nsw i32 %15, 1, !dbg !56
  store i32 %17, i32* %i, align 4, !dbg !56
  %idxprom5 = sext i32 %15 to i64, !dbg !54
  %arrayidx6 = getelementptr inbounds i32, i32* %14, i64 %idxprom5, !dbg !54
  %18 = load i32, i32* %arrayidx6, align 4, !dbg !54
  %19 = load i32*, i32** %temp.addr, align 8, !dbg !57
  %20 = load i32, i32* %k, align 4, !dbg !58
  %21 = sub i32 0, 1
  %22 = sub i32 %20, %21
  %inc7 = add nsw i32 %20, 1, !dbg !58
  store i32 %22, i32* %k, align 4, !dbg !58
  %idxprom8 = sext i32 %20 to i64, !dbg !57
  %arrayidx9 = getelementptr inbounds i32, i32* %19, i64 %idxprom8, !dbg !57
  store i32 %18, i32* %arrayidx9, align 4, !dbg !59
  br label %if.end, !dbg !60

if.else:                                          ; preds = %while.body
  %23 = load i32*, i32** %data.addr, align 8, !dbg !61
  %24 = load i32, i32* %j, align 4, !dbg !63
  %25 = sub i32 0, 1
  %26 = sub i32 %24, %25
  %inc10 = add nsw i32 %24, 1, !dbg !63
  store i32 %26, i32* %j, align 4, !dbg !63
  %idxprom11 = sext i32 %24 to i64, !dbg !61
  %arrayidx12 = getelementptr inbounds i32, i32* %23, i64 %idxprom11, !dbg !61
  %27 = load i32, i32* %arrayidx12, align 4, !dbg !61
  %28 = load i32*, i32** %temp.addr, align 8, !dbg !64
  %29 = load i32, i32* %k, align 4, !dbg !65
  %30 = sub i32 0, 1
  %31 = sub i32 %29, %30
  %inc13 = add nsw i32 %29, 1, !dbg !65
  store i32 %31, i32* %k, align 4, !dbg !65
  %idxprom14 = sext i32 %29 to i64, !dbg !64
  %arrayidx15 = getelementptr inbounds i32, i32* %28, i64 %idxprom14, !dbg !64
  store i32 %27, i32* %arrayidx15, align 4, !dbg !66
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond, !dbg !37, !llvm.loop !67

while.end:                                        ; preds = %land.end
  br label %while.cond16, !dbg !69

while.cond16:                                     ; preds = %while.body18, %while.end
  %32 = load i32, i32* %i, align 4, !dbg !70
  %33 = load i32, i32* %mid.addr, align 4, !dbg !71
  %cmp17 = icmp slt i32 %32, %33, !dbg !72
  br i1 %cmp17, label %while.body18, label %while.end25, !dbg !69

while.body18:                                     ; preds = %while.cond16
  %34 = load i32*, i32** %data.addr, align 8, !dbg !73
  %35 = load i32, i32* %i, align 4, !dbg !75
  %36 = sub i32 0, %35
  %37 = sub i32 0, 1
  %38 = add i32 %36, %37
  %39 = sub i32 0, %38
  %inc19 = add nsw i32 %35, 1, !dbg !75
  store i32 %39, i32* %i, align 4, !dbg !75
  %idxprom20 = sext i32 %35 to i64, !dbg !73
  %arrayidx21 = getelementptr inbounds i32, i32* %34, i64 %idxprom20, !dbg !73
  %40 = load i32, i32* %arrayidx21, align 4, !dbg !73
  %41 = load i32*, i32** %temp.addr, align 8, !dbg !76
  %42 = load i32, i32* %k, align 4, !dbg !77
  %43 = add i32 %42, 1070937511
  %44 = add i32 %43, 1
  %45 = sub i32 %44, 1070937511
  %inc22 = add nsw i32 %42, 1, !dbg !77
  store i32 %45, i32* %k, align 4, !dbg !77
  %idxprom23 = sext i32 %42 to i64, !dbg !76
  %arrayidx24 = getelementptr inbounds i32, i32* %41, i64 %idxprom23, !dbg !76
  store i32 %40, i32* %arrayidx24, align 4, !dbg !78
  br label %while.cond16, !dbg !69, !llvm.loop !79

while.end25:                                      ; preds = %while.cond16
  br label %while.cond26, !dbg !81

while.cond26:                                     ; preds = %while.body28, %while.end25
  %46 = load i32, i32* %j, align 4, !dbg !82
  %47 = load i32, i32* %right.addr, align 4, !dbg !83
  %cmp27 = icmp slt i32 %46, %47, !dbg !84
  br i1 %cmp27, label %while.body28, label %while.end35, !dbg !81

while.body28:                                     ; preds = %while.cond26
  %48 = load i32*, i32** %data.addr, align 8, !dbg !85
  %49 = load i32, i32* %j, align 4, !dbg !87
  %50 = add i32 %49, 463044511
  %51 = add i32 %50, 1
  %52 = sub i32 %51, 463044511
  %inc29 = add nsw i32 %49, 1, !dbg !87
  store i32 %52, i32* %j, align 4, !dbg !87
  %idxprom30 = sext i32 %49 to i64, !dbg !85
  %arrayidx31 = getelementptr inbounds i32, i32* %48, i64 %idxprom30, !dbg !85
  %53 = load i32, i32* %arrayidx31, align 4, !dbg !85
  %54 = load i32*, i32** %temp.addr, align 8, !dbg !88
  %55 = load i32, i32* %k, align 4, !dbg !89
  %56 = add i32 %55, -245227656
  %57 = add i32 %56, 1
  %58 = sub i32 %57, -245227656
  %inc32 = add nsw i32 %55, 1, !dbg !89
  store i32 %58, i32* %k, align 4, !dbg !89
  %idxprom33 = sext i32 %55 to i64, !dbg !88
  %arrayidx34 = getelementptr inbounds i32, i32* %54, i64 %idxprom33, !dbg !88
  store i32 %53, i32* %arrayidx34, align 4, !dbg !90
  br label %while.cond26, !dbg !81, !llvm.loop !91

while.end35:                                      ; preds = %while.cond26
  call void @llvm.dbg.declare(metadata i32* %l, metadata !93, metadata !DIExpression()), !dbg !95
  %59 = load i32, i32* %left.addr, align 4, !dbg !96
  store i32 %59, i32* %l, align 4, !dbg !95
  br label %for.cond, !dbg !97

for.cond:                                         ; preds = %for.inc, %while.end35
  %60 = load i32, i32* %l, align 4, !dbg !98
  %61 = load i32, i32* %right.addr, align 4, !dbg !100
  %cmp36 = icmp slt i32 %60, %61, !dbg !101
  br i1 %cmp36, label %for.body, label %for.end, !dbg !102

for.body:                                         ; preds = %for.cond
  %62 = load i32*, i32** %temp.addr, align 8, !dbg !103
  %63 = load i32, i32* %l, align 4, !dbg !105
  %idxprom37 = sext i32 %63 to i64, !dbg !103
  %arrayidx38 = getelementptr inbounds i32, i32* %62, i64 %idxprom37, !dbg !103
  %64 = load i32, i32* %arrayidx38, align 4, !dbg !103
  %65 = load i32*, i32** %data.addr, align 8, !dbg !106
  %66 = load i32, i32* %l, align 4, !dbg !107
  %idxprom39 = sext i32 %66 to i64, !dbg !106
  %arrayidx40 = getelementptr inbounds i32, i32* %65, i64 %idxprom39, !dbg !106
  store i32 %64, i32* %arrayidx40, align 4, !dbg !108
  br label %for.inc, !dbg !109

for.inc:                                          ; preds = %for.body
  %67 = load i32, i32* %l, align 4, !dbg !110
  %68 = sub i32 0, 1
  %69 = sub i32 %67, %68
  %inc41 = add nsw i32 %67, 1, !dbg !110
  store i32 %69, i32* %l, align 4, !dbg !110
  br label %for.cond, !dbg !111, !llvm.loop !112

for.end:                                          ; preds = %for.cond
  ret void, !dbg !114
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @merge_sort(i32* %data, i32* %temp, i32 %left, i32 %right) #0 !dbg !115 {
entry:
  %data.addr = alloca i32*, align 8
  %temp.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %mid = alloca i32, align 4
  store i32* %data, i32** %data.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %data.addr, metadata !118, metadata !DIExpression()), !dbg !119
  store i32* %temp, i32** %temp.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addr, metadata !120, metadata !DIExpression()), !dbg !121
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !122, metadata !DIExpression()), !dbg !123
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !124, metadata !DIExpression()), !dbg !125
  %0 = load i32, i32* %right.addr, align 4, !dbg !126
  %1 = load i32, i32* %left.addr, align 4, !dbg !128
  %2 = add i32 %0, 223562698
  %3 = sub i32 %2, %1
  %4 = sub i32 %3, 223562698
  %sub = sub nsw i32 %0, %1, !dbg !129
  %cmp = icmp sle i32 %4, 1, !dbg !130
  br i1 %cmp, label %if.then, label %if.end, !dbg !131

if.then:                                          ; preds = %entry
  br label %return, !dbg !132

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %mid, metadata !133, metadata !DIExpression()), !dbg !134
  %5 = load i32, i32* %left.addr, align 4, !dbg !135
  %6 = load i32, i32* %right.addr, align 4, !dbg !136
  %7 = sub i32 0, %6
  %8 = sub i32 %5, %7
  %add = add nsw i32 %5, %6, !dbg !137
  %div = sdiv i32 %8, 2, !dbg !138
  store i32 %div, i32* %mid, align 4, !dbg !134
  %9 = load i32*, i32** %data.addr, align 8, !dbg !139
  %10 = load i32*, i32** %temp.addr, align 8, !dbg !140
  %11 = load i32, i32* %left.addr, align 4, !dbg !141
  %12 = load i32, i32* %mid, align 4, !dbg !142
  call void @merge_sort(i32* %9, i32* %10, i32 %11, i32 %12), !dbg !143
  %13 = load i32*, i32** %data.addr, align 8, !dbg !144
  %14 = load i32*, i32** %temp.addr, align 8, !dbg !145
  %15 = load i32, i32* %mid, align 4, !dbg !146
  %16 = load i32, i32* %right.addr, align 4, !dbg !147
  call void @merge_sort(i32* %13, i32* %14, i32 %15, i32 %16), !dbg !148
  %17 = load i32*, i32** %data.addr, align 8, !dbg !149
  %18 = load i32*, i32** %temp.addr, align 8, !dbg !150
  %19 = load i32, i32* %left.addr, align 4, !dbg !151
  %20 = load i32, i32* %mid, align 4, !dbg !152
  %21 = load i32, i32* %right.addr, align 4, !dbg !153
  call void @merge(i32* %17, i32* %18, i32 %19, i32 %20, i32 %21), !dbg !154
  br label %return, !dbg !155

return:                                           ; preds = %if.end, %if.then
  ret void, !dbg !155
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !156 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %temp = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !162, metadata !DIExpression()), !dbg !163
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !164, metadata !DIExpression()), !dbg !165
  %0 = load i32, i32* %argc.addr, align 4, !dbg !166
  %cmp = icmp sle i32 %0, 1, !dbg !168
  br i1 %cmp, label %if.then, label %if.end, !dbg !169

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !170
  br label %return, !dbg !170

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !172, metadata !DIExpression()), !dbg !173
  %1 = load i32, i32* %argc.addr, align 4, !dbg !174
  %2 = sub i32 0, 1
  %3 = add i32 %1, %2
  %sub = sub nsw i32 %1, 1, !dbg !175
  store i32 %3, i32* %n, align 4, !dbg !173
  call void @llvm.dbg.declare(metadata i32** %data, metadata !176, metadata !DIExpression()), !dbg !177
  %4 = load i32, i32* %n, align 4, !dbg !178
  %conv = sext i32 %4 to i64, !dbg !179
  %mul = mul i64 %conv, 4, !dbg !180
  %call = call i8* @malloc(i64 %mul), !dbg !181
  %5 = bitcast i8* %call to i32*, !dbg !182
  store i32* %5, i32** %data, align 8, !dbg !177
  %6 = load i32*, i32** %data, align 8, !dbg !183
  %tobool = icmp ne i32* %6, null, !dbg !183
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !185

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !186
  br label %return, !dbg !186

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32** %temp, metadata !187, metadata !DIExpression()), !dbg !188
  %7 = load i32, i32* %n, align 4, !dbg !189
  %conv3 = sext i32 %7 to i64, !dbg !190
  %mul4 = mul i64 %conv3, 4, !dbg !191
  %call5 = call i8* @malloc(i64 %mul4), !dbg !192
  %8 = bitcast i8* %call5 to i32*, !dbg !193
  store i32* %8, i32** %temp, align 8, !dbg !188
  %9 = load i32*, i32** %temp, align 8, !dbg !194
  %tobool6 = icmp ne i32* %9, null, !dbg !194
  br i1 %tobool6, label %if.end8, label %if.then7, !dbg !196

if.then7:                                         ; preds = %if.end2
  %10 = load i32*, i32** %data, align 8, !dbg !197
  %11 = bitcast i32* %10 to i8*, !dbg !197
  call void @free(i8* %11), !dbg !199
  store i32 1, i32* %retval, align 4, !dbg !200
  br label %return, !dbg !200

if.end8:                                          ; preds = %if.end2
  call void @llvm.dbg.declare(metadata i32* %i, metadata !201, metadata !DIExpression()), !dbg !203
  store i32 0, i32* %i, align 4, !dbg !203
  br label %for.cond, !dbg !204

for.cond:                                         ; preds = %for.inc, %if.end8
  %12 = load i32, i32* %i, align 4, !dbg !205
  %13 = load i32, i32* %n, align 4, !dbg !207
  %cmp9 = icmp slt i32 %12, %13, !dbg !208
  br i1 %cmp9, label %for.body, label %for.end, !dbg !209

for.body:                                         ; preds = %for.cond
  %14 = load i8**, i8*** %argv.addr, align 8, !dbg !210
  %15 = load i32, i32* %i, align 4, !dbg !212
  %16 = sub i32 %15, -1850090566
  %17 = add i32 %16, 1
  %18 = add i32 %17, -1850090566
  %add = add nsw i32 %15, 1, !dbg !213
  %idxprom = sext i32 %18 to i64, !dbg !210
  %arrayidx = getelementptr inbounds i8*, i8** %14, i64 %idxprom, !dbg !210
  %19 = load i8*, i8** %arrayidx, align 8, !dbg !210
  %call11 = call i32 @atoi(i8* %19), !dbg !214
  %20 = load i32*, i32** %data, align 8, !dbg !215
  %21 = load i32, i32* %i, align 4, !dbg !216
  %idxprom12 = sext i32 %21 to i64, !dbg !215
  %arrayidx13 = getelementptr inbounds i32, i32* %20, i64 %idxprom12, !dbg !215
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !217
  br label %for.inc, !dbg !218

for.inc:                                          ; preds = %for.body
  %22 = load i32, i32* %i, align 4, !dbg !219
  %23 = sub i32 0, %22
  %24 = sub i32 0, 1
  %25 = add i32 %23, %24
  %26 = sub i32 0, %25
  %inc = add nsw i32 %22, 1, !dbg !219
  store i32 %26, i32* %i, align 4, !dbg !219
  br label %for.cond, !dbg !220, !llvm.loop !221

for.end:                                          ; preds = %for.cond
  %27 = load i32*, i32** %data, align 8, !dbg !223
  %28 = load i32*, i32** %temp, align 8, !dbg !224
  %29 = load i32, i32* %n, align 4, !dbg !225
  call void @merge_sort(i32* %27, i32* %28, i32 0, i32 %29), !dbg !226
  %30 = load i32*, i32** %data, align 8, !dbg !227
  %arrayidx14 = getelementptr inbounds i32, i32* %30, i64 0, !dbg !227
  %31 = load i32, i32* %arrayidx14, align 4, !dbg !227
  store i32 %31, i32* @result, align 4, !dbg !228
  %32 = load i32*, i32** %temp, align 8, !dbg !229
  %33 = bitcast i32* %32 to i8*, !dbg !229
  call void @free(i8* %33), !dbg !230
  %34 = load i32*, i32** %data, align 8, !dbg !231
  %35 = bitcast i32* %34 to i8*, !dbg !231
  call void @free(i8* %35), !dbg !232
  %call15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !233
  store i32 0, i32* %retval, align 4, !dbg !234
  br label %return, !dbg !234

return:                                           ; preds = %for.end, %if.then7, %if.then1, %if.then
  %36 = load i32, i32* %retval, align 4, !dbg !235
  ret i32 %36, !dbg !235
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
!37 = !DILocation(line: 26, column: 5, scope: !15)
!38 = !DILocation(line: 26, column: 12, scope: !15)
!39 = !DILocation(line: 26, column: 16, scope: !15)
!40 = !DILocation(line: 26, column: 14, scope: !15)
!41 = !DILocation(line: 26, column: 20, scope: !15)
!42 = !DILocation(line: 26, column: 23, scope: !15)
!43 = !DILocation(line: 26, column: 27, scope: !15)
!44 = !DILocation(line: 26, column: 25, scope: !15)
!45 = !DILocation(line: 0, scope: !15)
!46 = !DILocation(line: 27, column: 13, scope: !47)
!47 = distinct !DILexicalBlock(scope: !48, file: !10, line: 27, column: 13)
!48 = distinct !DILexicalBlock(scope: !15, file: !10, line: 26, column: 34)
!49 = !DILocation(line: 27, column: 18, scope: !47)
!50 = !DILocation(line: 27, column: 24, scope: !47)
!51 = !DILocation(line: 27, column: 29, scope: !47)
!52 = !DILocation(line: 27, column: 21, scope: !47)
!53 = !DILocation(line: 27, column: 13, scope: !48)
!54 = !DILocation(line: 28, column: 25, scope: !55)
!55 = distinct !DILexicalBlock(scope: !47, file: !10, line: 27, column: 33)
!56 = !DILocation(line: 28, column: 31, scope: !55)
!57 = !DILocation(line: 28, column: 13, scope: !55)
!58 = !DILocation(line: 28, column: 19, scope: !55)
!59 = !DILocation(line: 28, column: 23, scope: !55)
!60 = !DILocation(line: 29, column: 9, scope: !55)
!61 = !DILocation(line: 30, column: 25, scope: !62)
!62 = distinct !DILexicalBlock(scope: !47, file: !10, line: 29, column: 16)
!63 = !DILocation(line: 30, column: 31, scope: !62)
!64 = !DILocation(line: 30, column: 13, scope: !62)
!65 = !DILocation(line: 30, column: 19, scope: !62)
!66 = !DILocation(line: 30, column: 23, scope: !62)
!67 = distinct !{!67, !37, !68}
!68 = !DILocation(line: 32, column: 5, scope: !15)
!69 = !DILocation(line: 34, column: 5, scope: !15)
!70 = !DILocation(line: 34, column: 12, scope: !15)
!71 = !DILocation(line: 34, column: 16, scope: !15)
!72 = !DILocation(line: 34, column: 14, scope: !15)
!73 = !DILocation(line: 35, column: 21, scope: !74)
!74 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 21)
!75 = !DILocation(line: 35, column: 27, scope: !74)
!76 = !DILocation(line: 35, column: 9, scope: !74)
!77 = !DILocation(line: 35, column: 15, scope: !74)
!78 = !DILocation(line: 35, column: 19, scope: !74)
!79 = distinct !{!79, !69, !80}
!80 = !DILocation(line: 36, column: 5, scope: !15)
!81 = !DILocation(line: 38, column: 5, scope: !15)
!82 = !DILocation(line: 38, column: 12, scope: !15)
!83 = !DILocation(line: 38, column: 16, scope: !15)
!84 = !DILocation(line: 38, column: 14, scope: !15)
!85 = !DILocation(line: 39, column: 21, scope: !86)
!86 = distinct !DILexicalBlock(scope: !15, file: !10, line: 38, column: 23)
!87 = !DILocation(line: 39, column: 27, scope: !86)
!88 = !DILocation(line: 39, column: 9, scope: !86)
!89 = !DILocation(line: 39, column: 15, scope: !86)
!90 = !DILocation(line: 39, column: 19, scope: !86)
!91 = distinct !{!91, !81, !92}
!92 = !DILocation(line: 40, column: 5, scope: !15)
!93 = !DILocalVariable(name: "l", scope: !94, file: !10, line: 42, type: !7)
!94 = distinct !DILexicalBlock(scope: !15, file: !10, line: 42, column: 5)
!95 = !DILocation(line: 42, column: 14, scope: !94)
!96 = !DILocation(line: 42, column: 18, scope: !94)
!97 = !DILocation(line: 42, column: 10, scope: !94)
!98 = !DILocation(line: 42, column: 24, scope: !99)
!99 = distinct !DILexicalBlock(scope: !94, file: !10, line: 42, column: 5)
!100 = !DILocation(line: 42, column: 28, scope: !99)
!101 = !DILocation(line: 42, column: 26, scope: !99)
!102 = !DILocation(line: 42, column: 5, scope: !94)
!103 = !DILocation(line: 43, column: 19, scope: !104)
!104 = distinct !DILexicalBlock(scope: !99, file: !10, line: 42, column: 40)
!105 = !DILocation(line: 43, column: 24, scope: !104)
!106 = !DILocation(line: 43, column: 9, scope: !104)
!107 = !DILocation(line: 43, column: 14, scope: !104)
!108 = !DILocation(line: 43, column: 17, scope: !104)
!109 = !DILocation(line: 44, column: 5, scope: !104)
!110 = !DILocation(line: 42, column: 35, scope: !99)
!111 = !DILocation(line: 42, column: 5, scope: !99)
!112 = distinct !{!112, !102, !113}
!113 = !DILocation(line: 44, column: 5, scope: !94)
!114 = !DILocation(line: 45, column: 1, scope: !15)
!115 = distinct !DISubprogram(name: "merge_sort", scope: !10, file: !10, line: 47, type: !116, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!116 = !DISubroutineType(types: !117)
!117 = !{null, !6, !6, !7, !7}
!118 = !DILocalVariable(name: "data", arg: 1, scope: !115, file: !10, line: 47, type: !6)
!119 = !DILocation(line: 47, column: 22, scope: !115)
!120 = !DILocalVariable(name: "temp", arg: 2, scope: !115, file: !10, line: 47, type: !6)
!121 = !DILocation(line: 47, column: 33, scope: !115)
!122 = !DILocalVariable(name: "left", arg: 3, scope: !115, file: !10, line: 47, type: !7)
!123 = !DILocation(line: 47, column: 43, scope: !115)
!124 = !DILocalVariable(name: "right", arg: 4, scope: !115, file: !10, line: 47, type: !7)
!125 = !DILocation(line: 47, column: 53, scope: !115)
!126 = !DILocation(line: 48, column: 9, scope: !127)
!127 = distinct !DILexicalBlock(scope: !115, file: !10, line: 48, column: 9)
!128 = !DILocation(line: 48, column: 17, scope: !127)
!129 = !DILocation(line: 48, column: 15, scope: !127)
!130 = !DILocation(line: 48, column: 22, scope: !127)
!131 = !DILocation(line: 48, column: 9, scope: !115)
!132 = !DILocation(line: 48, column: 28, scope: !127)
!133 = !DILocalVariable(name: "mid", scope: !115, file: !10, line: 50, type: !7)
!134 = !DILocation(line: 50, column: 9, scope: !115)
!135 = !DILocation(line: 50, column: 16, scope: !115)
!136 = !DILocation(line: 50, column: 23, scope: !115)
!137 = !DILocation(line: 50, column: 21, scope: !115)
!138 = !DILocation(line: 50, column: 30, scope: !115)
!139 = !DILocation(line: 51, column: 16, scope: !115)
!140 = !DILocation(line: 51, column: 22, scope: !115)
!141 = !DILocation(line: 51, column: 28, scope: !115)
!142 = !DILocation(line: 51, column: 34, scope: !115)
!143 = !DILocation(line: 51, column: 5, scope: !115)
!144 = !DILocation(line: 52, column: 16, scope: !115)
!145 = !DILocation(line: 52, column: 22, scope: !115)
!146 = !DILocation(line: 52, column: 28, scope: !115)
!147 = !DILocation(line: 52, column: 33, scope: !115)
!148 = !DILocation(line: 52, column: 5, scope: !115)
!149 = !DILocation(line: 53, column: 11, scope: !115)
!150 = !DILocation(line: 53, column: 17, scope: !115)
!151 = !DILocation(line: 53, column: 23, scope: !115)
!152 = !DILocation(line: 53, column: 29, scope: !115)
!153 = !DILocation(line: 53, column: 34, scope: !115)
!154 = !DILocation(line: 53, column: 5, scope: !115)
!155 = !DILocation(line: 54, column: 1, scope: !115)
!156 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 56, type: !157, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!157 = !DISubroutineType(types: !158)
!158 = !{!7, !7, !159}
!159 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !160, size: 64)
!160 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !161, size: 64)
!161 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!162 = !DILocalVariable(name: "argc", arg: 1, scope: !156, file: !10, line: 56, type: !7)
!163 = !DILocation(line: 56, column: 14, scope: !156)
!164 = !DILocalVariable(name: "argv", arg: 2, scope: !156, file: !10, line: 56, type: !159)
!165 = !DILocation(line: 56, column: 26, scope: !156)
!166 = !DILocation(line: 57, column: 9, scope: !167)
!167 = distinct !DILexicalBlock(scope: !156, file: !10, line: 57, column: 9)
!168 = !DILocation(line: 57, column: 14, scope: !167)
!169 = !DILocation(line: 57, column: 9, scope: !156)
!170 = !DILocation(line: 58, column: 9, scope: !171)
!171 = distinct !DILexicalBlock(scope: !167, file: !10, line: 57, column: 20)
!172 = !DILocalVariable(name: "n", scope: !156, file: !10, line: 61, type: !7)
!173 = !DILocation(line: 61, column: 9, scope: !156)
!174 = !DILocation(line: 61, column: 13, scope: !156)
!175 = !DILocation(line: 61, column: 18, scope: !156)
!176 = !DILocalVariable(name: "data", scope: !156, file: !10, line: 63, type: !6)
!177 = !DILocation(line: 63, column: 10, scope: !156)
!178 = !DILocation(line: 63, column: 46, scope: !156)
!179 = !DILocation(line: 63, column: 31, scope: !156)
!180 = !DILocation(line: 63, column: 48, scope: !156)
!181 = !DILocation(line: 63, column: 24, scope: !156)
!182 = !DILocation(line: 63, column: 17, scope: !156)
!183 = !DILocation(line: 64, column: 10, scope: !184)
!184 = distinct !DILexicalBlock(scope: !156, file: !10, line: 64, column: 9)
!185 = !DILocation(line: 64, column: 9, scope: !156)
!186 = !DILocation(line: 64, column: 16, scope: !184)
!187 = !DILocalVariable(name: "temp", scope: !156, file: !10, line: 66, type: !6)
!188 = !DILocation(line: 66, column: 10, scope: !156)
!189 = !DILocation(line: 66, column: 46, scope: !156)
!190 = !DILocation(line: 66, column: 31, scope: !156)
!191 = !DILocation(line: 66, column: 48, scope: !156)
!192 = !DILocation(line: 66, column: 24, scope: !156)
!193 = !DILocation(line: 66, column: 17, scope: !156)
!194 = !DILocation(line: 67, column: 10, scope: !195)
!195 = distinct !DILexicalBlock(scope: !156, file: !10, line: 67, column: 9)
!196 = !DILocation(line: 67, column: 9, scope: !156)
!197 = !DILocation(line: 68, column: 14, scope: !198)
!198 = distinct !DILexicalBlock(scope: !195, file: !10, line: 67, column: 16)
!199 = !DILocation(line: 68, column: 9, scope: !198)
!200 = !DILocation(line: 69, column: 9, scope: !198)
!201 = !DILocalVariable(name: "i", scope: !202, file: !10, line: 72, type: !7)
!202 = distinct !DILexicalBlock(scope: !156, file: !10, line: 72, column: 5)
!203 = !DILocation(line: 72, column: 14, scope: !202)
!204 = !DILocation(line: 72, column: 10, scope: !202)
!205 = !DILocation(line: 72, column: 21, scope: !206)
!206 = distinct !DILexicalBlock(scope: !202, file: !10, line: 72, column: 5)
!207 = !DILocation(line: 72, column: 25, scope: !206)
!208 = !DILocation(line: 72, column: 23, scope: !206)
!209 = !DILocation(line: 72, column: 5, scope: !202)
!210 = !DILocation(line: 73, column: 24, scope: !211)
!211 = distinct !DILexicalBlock(scope: !206, file: !10, line: 72, column: 33)
!212 = !DILocation(line: 73, column: 29, scope: !211)
!213 = !DILocation(line: 73, column: 31, scope: !211)
!214 = !DILocation(line: 73, column: 19, scope: !211)
!215 = !DILocation(line: 73, column: 9, scope: !211)
!216 = !DILocation(line: 73, column: 14, scope: !211)
!217 = !DILocation(line: 73, column: 17, scope: !211)
!218 = !DILocation(line: 74, column: 5, scope: !211)
!219 = !DILocation(line: 72, column: 28, scope: !206)
!220 = !DILocation(line: 72, column: 5, scope: !206)
!221 = distinct !{!221, !209, !222}
!222 = !DILocation(line: 74, column: 5, scope: !202)
!223 = !DILocation(line: 76, column: 16, scope: !156)
!224 = !DILocation(line: 76, column: 22, scope: !156)
!225 = !DILocation(line: 76, column: 31, scope: !156)
!226 = !DILocation(line: 76, column: 5, scope: !156)
!227 = !DILocation(line: 78, column: 14, scope: !156)
!228 = !DILocation(line: 78, column: 12, scope: !156)
!229 = !DILocation(line: 80, column: 10, scope: !156)
!230 = !DILocation(line: 80, column: 5, scope: !156)
!231 = !DILocation(line: 81, column: 10, scope: !156)
!232 = !DILocation(line: 81, column: 5, scope: !156)
!233 = !DILocation(line: 83, column: 5, scope: !156)
!234 = !DILocation(line: 84, column: 5, scope: !156)
!235 = !DILocation(line: 85, column: 1, scope: !156)

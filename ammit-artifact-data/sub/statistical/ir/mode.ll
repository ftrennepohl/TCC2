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
  %1 = load i32, i32* %right.addr, align 4, !dbg !44
  %cmp = icmp sge i32 %0, %1, !dbg !45
  br i1 %cmp, label %if.then, label %if.end, !dbg !46

if.then:                                          ; preds = %entry
  br label %if.end28, !dbg !47

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %pivot, metadata !48, metadata !DIExpression()), !dbg !49
  %2 = load i32*, i32** %arr.addr, align 8, !dbg !50
  %3 = load i32, i32* %left.addr, align 4, !dbg !51
  %4 = load i32, i32* %right.addr, align 4, !dbg !52
  %5 = sub i32 %3, 566092561
  %6 = add i32 %5, %4
  %7 = add i32 %6, 566092561
  %add = add nsw i32 %3, %4, !dbg !53
  %div = sdiv i32 %7, 2, !dbg !54
  %idxprom = sext i32 %div to i64, !dbg !50
  %arrayidx = getelementptr inbounds i32, i32* %2, i64 %idxprom, !dbg !50
  %8 = load i32, i32* %arrayidx, align 4, !dbg !50
  store i32 %8, i32* %pivot, align 4, !dbg !49
  call void @llvm.dbg.declare(metadata i32* %i, metadata !55, metadata !DIExpression()), !dbg !56
  %9 = load i32, i32* %left.addr, align 4, !dbg !57
  store i32 %9, i32* %i, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata i32* %j, metadata !58, metadata !DIExpression()), !dbg !59
  %10 = load i32, i32* %right.addr, align 4, !dbg !60
  store i32 %10, i32* %j, align 4, !dbg !59
  br label %while.cond, !dbg !61

while.cond:                                       ; preds = %if.end21, %if.end
  %11 = load i32, i32* %i, align 4, !dbg !62
  %12 = load i32, i32* %j, align 4, !dbg !63
  %cmp1 = icmp sle i32 %11, %12, !dbg !64
  br i1 %cmp1, label %while.body, label %while.end22, !dbg !61

while.body:                                       ; preds = %while.cond
  br label %while.cond2, !dbg !65

while.cond2:                                      ; preds = %while.body6, %while.body
  %13 = load i32*, i32** %arr.addr, align 8, !dbg !67
  %14 = load i32, i32* %i, align 4, !dbg !68
  %idxprom3 = sext i32 %14 to i64, !dbg !67
  %arrayidx4 = getelementptr inbounds i32, i32* %13, i64 %idxprom3, !dbg !67
  %15 = load i32, i32* %arrayidx4, align 4, !dbg !67
  %16 = load i32, i32* %pivot, align 4, !dbg !69
  %cmp5 = icmp slt i32 %15, %16, !dbg !70
  br i1 %cmp5, label %while.body6, label %while.end, !dbg !65

while.body6:                                      ; preds = %while.cond2
  %17 = load i32, i32* %i, align 4, !dbg !71
  %18 = add i32 %17, -22932100
  %19 = add i32 %18, 1
  %20 = sub i32 %19, -22932100
  %inc = add nsw i32 %17, 1, !dbg !71
  store i32 %20, i32* %i, align 4, !dbg !71
  br label %while.cond2, !dbg !65, !llvm.loop !72

while.end:                                        ; preds = %while.cond2
  br label %while.cond7, !dbg !73

while.cond7:                                      ; preds = %while.body11, %while.end
  %21 = load i32*, i32** %arr.addr, align 8, !dbg !74
  %22 = load i32, i32* %j, align 4, !dbg !75
  %idxprom8 = sext i32 %22 to i64, !dbg !74
  %arrayidx9 = getelementptr inbounds i32, i32* %21, i64 %idxprom8, !dbg !74
  %23 = load i32, i32* %arrayidx9, align 4, !dbg !74
  %24 = load i32, i32* %pivot, align 4, !dbg !76
  %cmp10 = icmp sgt i32 %23, %24, !dbg !77
  br i1 %cmp10, label %while.body11, label %while.end12, !dbg !73

while.body11:                                     ; preds = %while.cond7
  %25 = load i32, i32* %j, align 4, !dbg !78
  %26 = sub i32 0, %25
  %27 = sub i32 0, -1
  %28 = add i32 %26, %27
  %29 = sub i32 0, %28
  %dec = add nsw i32 %25, -1, !dbg !78
  store i32 %29, i32* %j, align 4, !dbg !78
  br label %while.cond7, !dbg !73, !llvm.loop !79

while.end12:                                      ; preds = %while.cond7
  %30 = load i32, i32* %i, align 4, !dbg !80
  %31 = load i32, i32* %j, align 4, !dbg !82
  %cmp13 = icmp sle i32 %30, %31, !dbg !83
  br i1 %cmp13, label %if.then14, label %if.end21, !dbg !84

if.then14:                                        ; preds = %while.end12
  %32 = load i32*, i32** %arr.addr, align 8, !dbg !85
  %33 = load i32, i32* %i, align 4, !dbg !87
  %idxprom15 = sext i32 %33 to i64, !dbg !85
  %arrayidx16 = getelementptr inbounds i32, i32* %32, i64 %idxprom15, !dbg !85
  %34 = load i32*, i32** %arr.addr, align 8, !dbg !88
  %35 = load i32, i32* %j, align 4, !dbg !89
  %idxprom17 = sext i32 %35 to i64, !dbg !88
  %arrayidx18 = getelementptr inbounds i32, i32* %34, i64 %idxprom17, !dbg !88
  call void @swap(i32* %arrayidx16, i32* %arrayidx18), !dbg !90
  %36 = load i32, i32* %i, align 4, !dbg !91
  %37 = sub i32 %36, -1067609301
  %38 = add i32 %37, 1
  %39 = add i32 %38, -1067609301
  %inc19 = add nsw i32 %36, 1, !dbg !91
  store i32 %39, i32* %i, align 4, !dbg !91
  %40 = load i32, i32* %j, align 4, !dbg !92
  %41 = sub i32 0, -1
  %42 = sub i32 %40, %41
  %dec20 = add nsw i32 %40, -1, !dbg !92
  store i32 %42, i32* %j, align 4, !dbg !92
  br label %if.end21, !dbg !93

if.end21:                                         ; preds = %if.then14, %while.end12
  br label %while.cond, !dbg !61, !llvm.loop !94

while.end22:                                      ; preds = %while.cond
  %43 = load i32, i32* %left.addr, align 4, !dbg !96
  %44 = load i32, i32* %j, align 4, !dbg !98
  %cmp23 = icmp slt i32 %43, %44, !dbg !99
  br i1 %cmp23, label %if.then24, label %if.end25, !dbg !100

if.then24:                                        ; preds = %while.end22
  %45 = load i32*, i32** %arr.addr, align 8, !dbg !101
  %46 = load i32, i32* %left.addr, align 4, !dbg !102
  %47 = load i32, i32* %j, align 4, !dbg !103
  call void @quicksort(i32* %45, i32 %46, i32 %47), !dbg !104
  br label %if.end25, !dbg !104

if.end25:                                         ; preds = %if.then24, %while.end22
  %48 = load i32, i32* %i, align 4, !dbg !105
  %49 = load i32, i32* %right.addr, align 4, !dbg !107
  %cmp26 = icmp slt i32 %48, %49, !dbg !108
  br i1 %cmp26, label %if.then27, label %if.end28, !dbg !109

if.then27:                                        ; preds = %if.end25
  %50 = load i32*, i32** %arr.addr, align 8, !dbg !110
  %51 = load i32, i32* %i, align 4, !dbg !111
  %52 = load i32, i32* %right.addr, align 4, !dbg !112
  call void @quicksort(i32* %50, i32 %51, i32 %52), !dbg !113
  br label %if.end28, !dbg !113

if.end28:                                         ; preds = %if.then, %if.then27, %if.end25
  ret void, !dbg !114
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !115 {
entry:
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
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !121, metadata !DIExpression()), !dbg !122
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !123, metadata !DIExpression()), !dbg !124
  %0 = load i32, i32* %argc.addr, align 4, !dbg !125
  %cmp = icmp sle i32 %0, 1, !dbg !127
  br i1 %cmp, label %if.then, label %if.end, !dbg !128

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !129
  br label %return, !dbg !129

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !131, metadata !DIExpression()), !dbg !132
  %1 = load i32, i32* %argc.addr, align 4, !dbg !133
  %2 = sub i32 %1, -315814549
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -315814549
  %sub = sub nsw i32 %1, 1, !dbg !134
  store i32 %4, i32* %n, align 4, !dbg !132
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !135, metadata !DIExpression()), !dbg !136
  %5 = load i32, i32* %n, align 4, !dbg !137
  %conv = sext i32 %5 to i64, !dbg !137
  %mul = mul i64 %conv, 4, !dbg !138
  %call = call i8* @malloc(i64 %mul), !dbg !139
  %6 = bitcast i8* %call to i32*, !dbg !140
  store i32* %6, i32** %arr, align 8, !dbg !136
  %7 = load i32*, i32** %arr, align 8, !dbg !141
  %tobool = icmp ne i32* %7, null, !dbg !141
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !143

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !144
  br label %return, !dbg !144

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !146, metadata !DIExpression()), !dbg !148
  store i32 0, i32* %i, align 4, !dbg !148
  br label %for.cond, !dbg !149

for.cond:                                         ; preds = %for.inc, %if.end2
  %8 = load i32, i32* %i, align 4, !dbg !150
  %9 = load i32, i32* %n, align 4, !dbg !152
  %cmp3 = icmp slt i32 %8, %9, !dbg !153
  br i1 %cmp3, label %for.body, label %for.end, !dbg !154

for.body:                                         ; preds = %for.cond
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !155
  %11 = load i32, i32* %i, align 4, !dbg !157
  %12 = add i32 %11, -1742769158
  %13 = add i32 %12, 1
  %14 = sub i32 %13, -1742769158
  %add = add nsw i32 %11, 1, !dbg !158
  %idxprom = sext i32 %14 to i64, !dbg !155
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !155
  %15 = load i8*, i8** %arrayidx, align 8, !dbg !155
  %call5 = call i32 @atoi(i8* %15), !dbg !159
  %16 = load i32*, i32** %arr, align 8, !dbg !160
  %17 = load i32, i32* %i, align 4, !dbg !161
  %idxprom6 = sext i32 %17 to i64, !dbg !160
  %arrayidx7 = getelementptr inbounds i32, i32* %16, i64 %idxprom6, !dbg !160
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !162
  br label %for.inc, !dbg !163

for.inc:                                          ; preds = %for.body
  %18 = load i32, i32* %i, align 4, !dbg !164
  %19 = sub i32 %18, 1316453117
  %20 = add i32 %19, 1
  %21 = add i32 %20, 1316453117
  %inc = add nsw i32 %18, 1, !dbg !164
  store i32 %21, i32* %i, align 4, !dbg !164
  br label %for.cond, !dbg !165, !llvm.loop !166

for.end:                                          ; preds = %for.cond
  %22 = load i32*, i32** %arr, align 8, !dbg !168
  %23 = load i32, i32* %n, align 4, !dbg !169
  %24 = sub i32 %23, -1648661398
  %25 = sub i32 %24, 1
  %26 = add i32 %25, -1648661398
  %sub8 = sub nsw i32 %23, 1, !dbg !170
  call void @quicksort(i32* %22, i32 0, i32 %26), !dbg !171
  call void @llvm.dbg.declare(metadata i32* %mode, metadata !172, metadata !DIExpression()), !dbg !173
  %27 = load i32*, i32** %arr, align 8, !dbg !174
  %arrayidx9 = getelementptr inbounds i32, i32* %27, i64 0, !dbg !174
  %28 = load i32, i32* %arrayidx9, align 4, !dbg !174
  store i32 %28, i32* %mode, align 4, !dbg !173
  call void @llvm.dbg.declare(metadata i32* %mode_count, metadata !175, metadata !DIExpression()), !dbg !176
  store i32 1, i32* %mode_count, align 4, !dbg !176
  call void @llvm.dbg.declare(metadata i32* %current, metadata !177, metadata !DIExpression()), !dbg !178
  %29 = load i32*, i32** %arr, align 8, !dbg !179
  %arrayidx10 = getelementptr inbounds i32, i32* %29, i64 0, !dbg !179
  %30 = load i32, i32* %arrayidx10, align 4, !dbg !179
  store i32 %30, i32* %current, align 4, !dbg !178
  call void @llvm.dbg.declare(metadata i32* %current_count, metadata !180, metadata !DIExpression()), !dbg !181
  store i32 1, i32* %current_count, align 4, !dbg !181
  call void @llvm.dbg.declare(metadata i32* %i11, metadata !182, metadata !DIExpression()), !dbg !184
  store i32 1, i32* %i11, align 4, !dbg !184
  br label %for.cond12, !dbg !185

for.cond12:                                       ; preds = %for.inc29, %for.end
  %31 = load i32, i32* %i11, align 4, !dbg !186
  %32 = load i32, i32* %n, align 4, !dbg !188
  %cmp13 = icmp slt i32 %31, %32, !dbg !189
  br i1 %cmp13, label %for.body15, label %for.end31, !dbg !190

for.body15:                                       ; preds = %for.cond12
  %33 = load i32*, i32** %arr, align 8, !dbg !191
  %34 = load i32, i32* %i11, align 4, !dbg !194
  %idxprom16 = sext i32 %34 to i64, !dbg !191
  %arrayidx17 = getelementptr inbounds i32, i32* %33, i64 %idxprom16, !dbg !191
  %35 = load i32, i32* %arrayidx17, align 4, !dbg !191
  %36 = load i32, i32* %current, align 4, !dbg !195
  %cmp18 = icmp eq i32 %35, %36, !dbg !196
  br i1 %cmp18, label %if.then20, label %if.else, !dbg !197

if.then20:                                        ; preds = %for.body15
  %37 = load i32, i32* %current_count, align 4, !dbg !198
  %38 = sub i32 0, %37
  %39 = sub i32 0, 1
  %40 = add i32 %38, %39
  %41 = sub i32 0, %40
  %inc21 = add nsw i32 %37, 1, !dbg !198
  store i32 %41, i32* %current_count, align 4, !dbg !198
  br label %if.end28, !dbg !200

if.else:                                          ; preds = %for.body15
  %42 = load i32, i32* %current_count, align 4, !dbg !201
  %43 = load i32, i32* %mode_count, align 4, !dbg !204
  %cmp22 = icmp sgt i32 %42, %43, !dbg !205
  br i1 %cmp22, label %if.then24, label %if.end25, !dbg !206

if.then24:                                        ; preds = %if.else
  %44 = load i32, i32* %current, align 4, !dbg !207
  store i32 %44, i32* %mode, align 4, !dbg !209
  %45 = load i32, i32* %current_count, align 4, !dbg !210
  store i32 %45, i32* %mode_count, align 4, !dbg !211
  br label %if.end25, !dbg !212

if.end25:                                         ; preds = %if.then24, %if.else
  %46 = load i32*, i32** %arr, align 8, !dbg !213
  %47 = load i32, i32* %i11, align 4, !dbg !214
  %idxprom26 = sext i32 %47 to i64, !dbg !213
  %arrayidx27 = getelementptr inbounds i32, i32* %46, i64 %idxprom26, !dbg !213
  %48 = load i32, i32* %arrayidx27, align 4, !dbg !213
  store i32 %48, i32* %current, align 4, !dbg !215
  store i32 1, i32* %current_count, align 4, !dbg !216
  br label %if.end28

if.end28:                                         ; preds = %if.end25, %if.then20
  br label %for.inc29, !dbg !217

for.inc29:                                        ; preds = %if.end28
  %49 = load i32, i32* %i11, align 4, !dbg !218
  %50 = sub i32 0, 1
  %51 = sub i32 %49, %50
  %inc30 = add nsw i32 %49, 1, !dbg !218
  store i32 %51, i32* %i11, align 4, !dbg !218
  br label %for.cond12, !dbg !219, !llvm.loop !220

for.end31:                                        ; preds = %for.cond12
  %52 = load i32, i32* %current_count, align 4, !dbg !222
  %53 = load i32, i32* %mode_count, align 4, !dbg !224
  %cmp32 = icmp sgt i32 %52, %53, !dbg !225
  br i1 %cmp32, label %if.then34, label %if.end35, !dbg !226

if.then34:                                        ; preds = %for.end31
  %54 = load i32, i32* %current, align 4, !dbg !227
  store i32 %54, i32* %mode, align 4, !dbg !229
  %55 = load i32, i32* %current_count, align 4, !dbg !230
  store i32 %55, i32* %mode_count, align 4, !dbg !231
  br label %if.end35, !dbg !232

if.end35:                                         ; preds = %if.then34, %for.end31
  %56 = load i32, i32* %mode, align 4, !dbg !233
  store i32 %56, i32* @result, align 4, !dbg !234
  %57 = load i32*, i32** %arr, align 8, !dbg !235
  %58 = bitcast i32* %57 to i8*, !dbg !235
  call void @free(i8* %58), !dbg !236
  %call36 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !237
  store i32 0, i32* %retval, align 4, !dbg !238
  br label %return, !dbg !238

return:                                           ; preds = %if.end35, %if.then1, %if.then
  %59 = load i32, i32* %retval, align 4, !dbg !239
  ret i32 %59, !dbg !239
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
!46 = !DILocation(line: 32, column: 9, scope: !33)
!47 = !DILocation(line: 32, column: 24, scope: !43)
!48 = !DILocalVariable(name: "pivot", scope: !33, file: !9, line: 33, type: !7)
!49 = !DILocation(line: 33, column: 9, scope: !33)
!50 = !DILocation(line: 33, column: 17, scope: !33)
!51 = !DILocation(line: 33, column: 22, scope: !33)
!52 = !DILocation(line: 33, column: 29, scope: !33)
!53 = !DILocation(line: 33, column: 27, scope: !33)
!54 = !DILocation(line: 33, column: 36, scope: !33)
!55 = !DILocalVariable(name: "i", scope: !33, file: !9, line: 34, type: !7)
!56 = !DILocation(line: 34, column: 9, scope: !33)
!57 = !DILocation(line: 34, column: 13, scope: !33)
!58 = !DILocalVariable(name: "j", scope: !33, file: !9, line: 35, type: !7)
!59 = !DILocation(line: 35, column: 9, scope: !33)
!60 = !DILocation(line: 35, column: 13, scope: !33)
!61 = !DILocation(line: 36, column: 5, scope: !33)
!62 = !DILocation(line: 36, column: 12, scope: !33)
!63 = !DILocation(line: 36, column: 17, scope: !33)
!64 = !DILocation(line: 36, column: 14, scope: !33)
!65 = !DILocation(line: 37, column: 9, scope: !66)
!66 = distinct !DILexicalBlock(scope: !33, file: !9, line: 36, column: 20)
!67 = !DILocation(line: 37, column: 16, scope: !66)
!68 = !DILocation(line: 37, column: 20, scope: !66)
!69 = !DILocation(line: 37, column: 25, scope: !66)
!70 = !DILocation(line: 37, column: 23, scope: !66)
!71 = !DILocation(line: 37, column: 33, scope: !66)
!72 = distinct !{!72, !65, !71}
!73 = !DILocation(line: 38, column: 9, scope: !66)
!74 = !DILocation(line: 38, column: 16, scope: !66)
!75 = !DILocation(line: 38, column: 20, scope: !66)
!76 = !DILocation(line: 38, column: 25, scope: !66)
!77 = !DILocation(line: 38, column: 23, scope: !66)
!78 = !DILocation(line: 38, column: 33, scope: !66)
!79 = distinct !{!79, !73, !78}
!80 = !DILocation(line: 39, column: 13, scope: !81)
!81 = distinct !DILexicalBlock(scope: !66, file: !9, line: 39, column: 13)
!82 = !DILocation(line: 39, column: 18, scope: !81)
!83 = !DILocation(line: 39, column: 15, scope: !81)
!84 = !DILocation(line: 39, column: 13, scope: !66)
!85 = !DILocation(line: 40, column: 19, scope: !86)
!86 = distinct !DILexicalBlock(scope: !81, file: !9, line: 39, column: 21)
!87 = !DILocation(line: 40, column: 23, scope: !86)
!88 = !DILocation(line: 40, column: 28, scope: !86)
!89 = !DILocation(line: 40, column: 32, scope: !86)
!90 = !DILocation(line: 40, column: 13, scope: !86)
!91 = !DILocation(line: 41, column: 14, scope: !86)
!92 = !DILocation(line: 42, column: 14, scope: !86)
!93 = !DILocation(line: 43, column: 9, scope: !86)
!94 = distinct !{!94, !61, !95}
!95 = !DILocation(line: 44, column: 5, scope: !33)
!96 = !DILocation(line: 45, column: 9, scope: !97)
!97 = distinct !DILexicalBlock(scope: !33, file: !9, line: 45, column: 9)
!98 = !DILocation(line: 45, column: 16, scope: !97)
!99 = !DILocation(line: 45, column: 14, scope: !97)
!100 = !DILocation(line: 45, column: 9, scope: !33)
!101 = !DILocation(line: 45, column: 29, scope: !97)
!102 = !DILocation(line: 45, column: 34, scope: !97)
!103 = !DILocation(line: 45, column: 40, scope: !97)
!104 = !DILocation(line: 45, column: 19, scope: !97)
!105 = !DILocation(line: 46, column: 9, scope: !106)
!106 = distinct !DILexicalBlock(scope: !33, file: !9, line: 46, column: 9)
!107 = !DILocation(line: 46, column: 13, scope: !106)
!108 = !DILocation(line: 46, column: 11, scope: !106)
!109 = !DILocation(line: 46, column: 9, scope: !33)
!110 = !DILocation(line: 46, column: 30, scope: !106)
!111 = !DILocation(line: 46, column: 35, scope: !106)
!112 = !DILocation(line: 46, column: 38, scope: !106)
!113 = !DILocation(line: 46, column: 20, scope: !106)
!114 = !DILocation(line: 47, column: 1, scope: !33)
!115 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 49, type: !116, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!116 = !DISubroutineType(types: !117)
!117 = !{!7, !7, !118}
!118 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 64)
!119 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !120, size: 64)
!120 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!121 = !DILocalVariable(name: "argc", arg: 1, scope: !115, file: !9, line: 49, type: !7)
!122 = !DILocation(line: 49, column: 14, scope: !115)
!123 = !DILocalVariable(name: "argv", arg: 2, scope: !115, file: !9, line: 49, type: !118)
!124 = !DILocation(line: 49, column: 26, scope: !115)
!125 = !DILocation(line: 50, column: 9, scope: !126)
!126 = distinct !DILexicalBlock(scope: !115, file: !9, line: 50, column: 9)
!127 = !DILocation(line: 50, column: 14, scope: !126)
!128 = !DILocation(line: 50, column: 9, scope: !115)
!129 = !DILocation(line: 51, column: 9, scope: !130)
!130 = distinct !DILexicalBlock(scope: !126, file: !9, line: 50, column: 20)
!131 = !DILocalVariable(name: "n", scope: !115, file: !9, line: 54, type: !7)
!132 = !DILocation(line: 54, column: 9, scope: !115)
!133 = !DILocation(line: 54, column: 13, scope: !115)
!134 = !DILocation(line: 54, column: 18, scope: !115)
!135 = !DILocalVariable(name: "arr", scope: !115, file: !9, line: 55, type: !6)
!136 = !DILocation(line: 55, column: 10, scope: !115)
!137 = !DILocation(line: 55, column: 30, scope: !115)
!138 = !DILocation(line: 55, column: 32, scope: !115)
!139 = !DILocation(line: 55, column: 23, scope: !115)
!140 = !DILocation(line: 55, column: 16, scope: !115)
!141 = !DILocation(line: 56, column: 10, scope: !142)
!142 = distinct !DILexicalBlock(scope: !115, file: !9, line: 56, column: 9)
!143 = !DILocation(line: 56, column: 9, scope: !115)
!144 = !DILocation(line: 57, column: 9, scope: !145)
!145 = distinct !DILexicalBlock(scope: !142, file: !9, line: 56, column: 15)
!146 = !DILocalVariable(name: "i", scope: !147, file: !9, line: 60, type: !7)
!147 = distinct !DILexicalBlock(scope: !115, file: !9, line: 60, column: 5)
!148 = !DILocation(line: 60, column: 14, scope: !147)
!149 = !DILocation(line: 60, column: 10, scope: !147)
!150 = !DILocation(line: 60, column: 21, scope: !151)
!151 = distinct !DILexicalBlock(scope: !147, file: !9, line: 60, column: 5)
!152 = !DILocation(line: 60, column: 25, scope: !151)
!153 = !DILocation(line: 60, column: 23, scope: !151)
!154 = !DILocation(line: 60, column: 5, scope: !147)
!155 = !DILocation(line: 61, column: 23, scope: !156)
!156 = distinct !DILexicalBlock(scope: !151, file: !9, line: 60, column: 33)
!157 = !DILocation(line: 61, column: 28, scope: !156)
!158 = !DILocation(line: 61, column: 30, scope: !156)
!159 = !DILocation(line: 61, column: 18, scope: !156)
!160 = !DILocation(line: 61, column: 9, scope: !156)
!161 = !DILocation(line: 61, column: 13, scope: !156)
!162 = !DILocation(line: 61, column: 16, scope: !156)
!163 = !DILocation(line: 62, column: 5, scope: !156)
!164 = !DILocation(line: 60, column: 28, scope: !151)
!165 = !DILocation(line: 60, column: 5, scope: !151)
!166 = distinct !{!166, !154, !167}
!167 = !DILocation(line: 62, column: 5, scope: !147)
!168 = !DILocation(line: 65, column: 15, scope: !115)
!169 = !DILocation(line: 65, column: 23, scope: !115)
!170 = !DILocation(line: 65, column: 25, scope: !115)
!171 = !DILocation(line: 65, column: 5, scope: !115)
!172 = !DILocalVariable(name: "mode", scope: !115, file: !9, line: 67, type: !7)
!173 = !DILocation(line: 67, column: 9, scope: !115)
!174 = !DILocation(line: 67, column: 16, scope: !115)
!175 = !DILocalVariable(name: "mode_count", scope: !115, file: !9, line: 68, type: !7)
!176 = !DILocation(line: 68, column: 9, scope: !115)
!177 = !DILocalVariable(name: "current", scope: !115, file: !9, line: 69, type: !7)
!178 = !DILocation(line: 69, column: 9, scope: !115)
!179 = !DILocation(line: 69, column: 19, scope: !115)
!180 = !DILocalVariable(name: "current_count", scope: !115, file: !9, line: 70, type: !7)
!181 = !DILocation(line: 70, column: 9, scope: !115)
!182 = !DILocalVariable(name: "i", scope: !183, file: !9, line: 72, type: !7)
!183 = distinct !DILexicalBlock(scope: !115, file: !9, line: 72, column: 5)
!184 = !DILocation(line: 72, column: 14, scope: !183)
!185 = !DILocation(line: 72, column: 10, scope: !183)
!186 = !DILocation(line: 72, column: 21, scope: !187)
!187 = distinct !DILexicalBlock(scope: !183, file: !9, line: 72, column: 5)
!188 = !DILocation(line: 72, column: 25, scope: !187)
!189 = !DILocation(line: 72, column: 23, scope: !187)
!190 = !DILocation(line: 72, column: 5, scope: !183)
!191 = !DILocation(line: 73, column: 13, scope: !192)
!192 = distinct !DILexicalBlock(scope: !193, file: !9, line: 73, column: 13)
!193 = distinct !DILexicalBlock(scope: !187, file: !9, line: 72, column: 33)
!194 = !DILocation(line: 73, column: 17, scope: !192)
!195 = !DILocation(line: 73, column: 23, scope: !192)
!196 = !DILocation(line: 73, column: 20, scope: !192)
!197 = !DILocation(line: 73, column: 13, scope: !193)
!198 = !DILocation(line: 74, column: 26, scope: !199)
!199 = distinct !DILexicalBlock(scope: !192, file: !9, line: 73, column: 32)
!200 = !DILocation(line: 75, column: 9, scope: !199)
!201 = !DILocation(line: 76, column: 17, scope: !202)
!202 = distinct !DILexicalBlock(scope: !203, file: !9, line: 76, column: 17)
!203 = distinct !DILexicalBlock(scope: !192, file: !9, line: 75, column: 16)
!204 = !DILocation(line: 76, column: 33, scope: !202)
!205 = !DILocation(line: 76, column: 31, scope: !202)
!206 = !DILocation(line: 76, column: 17, scope: !203)
!207 = !DILocation(line: 77, column: 24, scope: !208)
!208 = distinct !DILexicalBlock(scope: !202, file: !9, line: 76, column: 45)
!209 = !DILocation(line: 77, column: 22, scope: !208)
!210 = !DILocation(line: 78, column: 30, scope: !208)
!211 = !DILocation(line: 78, column: 28, scope: !208)
!212 = !DILocation(line: 79, column: 13, scope: !208)
!213 = !DILocation(line: 80, column: 23, scope: !203)
!214 = !DILocation(line: 80, column: 27, scope: !203)
!215 = !DILocation(line: 80, column: 21, scope: !203)
!216 = !DILocation(line: 81, column: 27, scope: !203)
!217 = !DILocation(line: 83, column: 5, scope: !193)
!218 = !DILocation(line: 72, column: 28, scope: !187)
!219 = !DILocation(line: 72, column: 5, scope: !187)
!220 = distinct !{!220, !190, !221}
!221 = !DILocation(line: 83, column: 5, scope: !183)
!222 = !DILocation(line: 86, column: 9, scope: !223)
!223 = distinct !DILexicalBlock(scope: !115, file: !9, line: 86, column: 9)
!224 = !DILocation(line: 86, column: 25, scope: !223)
!225 = !DILocation(line: 86, column: 23, scope: !223)
!226 = !DILocation(line: 86, column: 9, scope: !115)
!227 = !DILocation(line: 87, column: 16, scope: !228)
!228 = distinct !DILexicalBlock(scope: !223, file: !9, line: 86, column: 37)
!229 = !DILocation(line: 87, column: 14, scope: !228)
!230 = !DILocation(line: 88, column: 22, scope: !228)
!231 = !DILocation(line: 88, column: 20, scope: !228)
!232 = !DILocation(line: 89, column: 5, scope: !228)
!233 = !DILocation(line: 91, column: 14, scope: !115)
!234 = !DILocation(line: 91, column: 12, scope: !115)
!235 = !DILocation(line: 93, column: 10, scope: !115)
!236 = !DILocation(line: 93, column: 5, scope: !115)
!237 = !DILocation(line: 95, column: 5, scope: !115)
!238 = !DILocation(line: 97, column: 5, scope: !115)
!239 = !DILocation(line: 98, column: 1, scope: !115)

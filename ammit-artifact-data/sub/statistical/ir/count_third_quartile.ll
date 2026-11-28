; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_third_quartile.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_third_quartile.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !14 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %t = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %t, metadata !21, metadata !DIExpression()), !dbg !22
  %0 = load i32*, i32** %a.addr, align 8, !dbg !23
  %1 = load i32, i32* %0, align 4, !dbg !24
  store i32 %1, i32* %t, align 4, !dbg !22
  %2 = load i32*, i32** %b.addr, align 8, !dbg !25
  %3 = load i32, i32* %2, align 4, !dbg !26
  %4 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %3, i32* %4, align 4, !dbg !28
  %5 = load i32, i32* %t, align 4, !dbg !29
  %6 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %5, i32* %6, align 4, !dbg !31
  ret void, !dbg !32
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @partition(i32* %arr, i32 %left, i32 %right, i32 %pivot_index) #0 !dbg !33 {
entry:
  %arr.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %pivot_index.addr = alloca i32, align 4
  %pivot_value = alloca i32, align 4
  %store_index = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !36, metadata !DIExpression()), !dbg !37
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !38, metadata !DIExpression()), !dbg !39
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !40, metadata !DIExpression()), !dbg !41
  store i32 %pivot_index, i32* %pivot_index.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %pivot_index.addr, metadata !42, metadata !DIExpression()), !dbg !43
  call void @llvm.dbg.declare(metadata i32* %pivot_value, metadata !44, metadata !DIExpression()), !dbg !45
  %0 = load i32*, i32** %arr.addr, align 8, !dbg !46
  %1 = load i32, i32* %pivot_index.addr, align 4, !dbg !47
  %idxprom = sext i32 %1 to i64, !dbg !46
  %arrayidx = getelementptr inbounds i32, i32* %0, i64 %idxprom, !dbg !46
  %2 = load i32, i32* %arrayidx, align 4, !dbg !46
  store i32 %2, i32* %pivot_value, align 4, !dbg !45
  %3 = load i32*, i32** %arr.addr, align 8, !dbg !48
  %4 = load i32, i32* %pivot_index.addr, align 4, !dbg !49
  %idxprom1 = sext i32 %4 to i64, !dbg !48
  %arrayidx2 = getelementptr inbounds i32, i32* %3, i64 %idxprom1, !dbg !48
  %5 = load i32*, i32** %arr.addr, align 8, !dbg !50
  %6 = load i32, i32* %right.addr, align 4, !dbg !51
  %idxprom3 = sext i32 %6 to i64, !dbg !50
  %arrayidx4 = getelementptr inbounds i32, i32* %5, i64 %idxprom3, !dbg !50
  call void @swap(i32* %arrayidx2, i32* %arrayidx4), !dbg !52
  call void @llvm.dbg.declare(metadata i32* %store_index, metadata !53, metadata !DIExpression()), !dbg !54
  %7 = load i32, i32* %left.addr, align 4, !dbg !55
  store i32 %7, i32* %store_index, align 4, !dbg !54
  call void @llvm.dbg.declare(metadata i32* %i, metadata !56, metadata !DIExpression()), !dbg !58
  %8 = load i32, i32* %left.addr, align 4, !dbg !59
  store i32 %8, i32* %i, align 4, !dbg !58
  br label %for.cond, !dbg !60

for.cond:                                         ; preds = %for.inc, %entry
  %9 = load i32, i32* %i, align 4, !dbg !61
  %10 = load i32, i32* %right.addr, align 4, !dbg !63
  %cmp = icmp slt i32 %9, %10, !dbg !64
  br i1 %cmp, label %for.body, label %for.end, !dbg !65

for.body:                                         ; preds = %for.cond
  %11 = load i32*, i32** %arr.addr, align 8, !dbg !66
  %12 = load i32, i32* %i, align 4, !dbg !69
  %idxprom5 = sext i32 %12 to i64, !dbg !66
  %arrayidx6 = getelementptr inbounds i32, i32* %11, i64 %idxprom5, !dbg !66
  %13 = load i32, i32* %arrayidx6, align 4, !dbg !66
  %14 = load i32, i32* %pivot_value, align 4, !dbg !70
  %cmp7 = icmp slt i32 %13, %14, !dbg !71
  br i1 %cmp7, label %if.then, label %if.end, !dbg !72

if.then:                                          ; preds = %for.body
  %15 = load i32*, i32** %arr.addr, align 8, !dbg !73
  %16 = load i32, i32* %store_index, align 4, !dbg !75
  %idxprom8 = sext i32 %16 to i64, !dbg !73
  %arrayidx9 = getelementptr inbounds i32, i32* %15, i64 %idxprom8, !dbg !73
  %17 = load i32*, i32** %arr.addr, align 8, !dbg !76
  %18 = load i32, i32* %i, align 4, !dbg !77
  %idxprom10 = sext i32 %18 to i64, !dbg !76
  %arrayidx11 = getelementptr inbounds i32, i32* %17, i64 %idxprom10, !dbg !76
  call void @swap(i32* %arrayidx9, i32* %arrayidx11), !dbg !78
  %19 = load i32, i32* %store_index, align 4, !dbg !79
  %20 = sub i32 %19, 1054617719
  %21 = add i32 %20, 1
  %22 = add i32 %21, 1054617719
  %inc = add nsw i32 %19, 1, !dbg !79
  store i32 %22, i32* %store_index, align 4, !dbg !79
  br label %if.end, !dbg !80

if.end:                                           ; preds = %if.then, %for.body
  br label %for.inc, !dbg !81

for.inc:                                          ; preds = %if.end
  %23 = load i32, i32* %i, align 4, !dbg !82
  %24 = sub i32 %23, -1218530162
  %25 = add i32 %24, 1
  %26 = add i32 %25, -1218530162
  %inc12 = add nsw i32 %23, 1, !dbg !82
  store i32 %26, i32* %i, align 4, !dbg !82
  br label %for.cond, !dbg !83, !llvm.loop !84

for.end:                                          ; preds = %for.cond
  %27 = load i32*, i32** %arr.addr, align 8, !dbg !86
  %28 = load i32, i32* %right.addr, align 4, !dbg !87
  %idxprom13 = sext i32 %28 to i64, !dbg !86
  %arrayidx14 = getelementptr inbounds i32, i32* %27, i64 %idxprom13, !dbg !86
  %29 = load i32*, i32** %arr.addr, align 8, !dbg !88
  %30 = load i32, i32* %store_index, align 4, !dbg !89
  %idxprom15 = sext i32 %30 to i64, !dbg !88
  %arrayidx16 = getelementptr inbounds i32, i32* %29, i64 %idxprom15, !dbg !88
  call void @swap(i32* %arrayidx14, i32* %arrayidx16), !dbg !90
  %31 = load i32, i32* %store_index, align 4, !dbg !91
  ret i32 %31, !dbg !92
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @quickselect(i32* %arr, i32 %left, i32 %right, i32 %k) #0 !dbg !93 {
entry:
  %retval = alloca i32, align 4
  %arr.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %k.addr = alloca i32, align 4
  %pivot_index = alloca i32, align 4
  %pivot_new_index = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !94, metadata !DIExpression()), !dbg !95
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !96, metadata !DIExpression()), !dbg !97
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !98, metadata !DIExpression()), !dbg !99
  store i32 %k, i32* %k.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addr, metadata !100, metadata !DIExpression()), !dbg !101
  br label %while.cond, !dbg !102

while.cond:                                       ; preds = %if.end7, %entry
  %0 = load i32, i32* %left.addr, align 4, !dbg !103
  %1 = load i32, i32* %right.addr, align 4, !dbg !104
  %cmp = icmp sle i32 %0, %1, !dbg !105
  br i1 %cmp, label %while.body, label %while.end, !dbg !102

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata i32* %pivot_index, metadata !106, metadata !DIExpression()), !dbg !108
  %2 = load i32, i32* %left.addr, align 4, !dbg !109
  %3 = load i32, i32* %right.addr, align 4, !dbg !110
  %4 = load i32, i32* %left.addr, align 4, !dbg !111
  %5 = sub i32 %3, -1451445542
  %6 = sub i32 %5, %4
  %7 = add i32 %6, -1451445542
  %sub = sub nsw i32 %3, %4, !dbg !112
  %div = sdiv i32 %7, 2, !dbg !113
  %8 = sub i32 0, %2
  %9 = sub i32 0, %div
  %10 = add i32 %8, %9
  %11 = sub i32 0, %10
  %add = add nsw i32 %2, %div, !dbg !114
  store i32 %11, i32* %pivot_index, align 4, !dbg !108
  call void @llvm.dbg.declare(metadata i32* %pivot_new_index, metadata !115, metadata !DIExpression()), !dbg !116
  %12 = load i32*, i32** %arr.addr, align 8, !dbg !117
  %13 = load i32, i32* %left.addr, align 4, !dbg !118
  %14 = load i32, i32* %right.addr, align 4, !dbg !119
  %15 = load i32, i32* %pivot_index, align 4, !dbg !120
  %call = call i32 @partition(i32* %12, i32 %13, i32 %14, i32 %15), !dbg !121
  store i32 %call, i32* %pivot_new_index, align 4, !dbg !116
  %16 = load i32, i32* %pivot_new_index, align 4, !dbg !122
  %17 = load i32, i32* %k.addr, align 4, !dbg !124
  %cmp1 = icmp eq i32 %16, %17, !dbg !125
  br i1 %cmp1, label %if.then, label %if.else, !dbg !126

if.then:                                          ; preds = %while.body
  %18 = load i32*, i32** %arr.addr, align 8, !dbg !127
  %19 = load i32, i32* %k.addr, align 4, !dbg !129
  %idxprom = sext i32 %19 to i64, !dbg !127
  %arrayidx = getelementptr inbounds i32, i32* %18, i64 %idxprom, !dbg !127
  %20 = load i32, i32* %arrayidx, align 4, !dbg !127
  store i32 %20, i32* %retval, align 4, !dbg !130
  br label %return, !dbg !130

if.else:                                          ; preds = %while.body
  %21 = load i32, i32* %pivot_new_index, align 4, !dbg !131
  %22 = load i32, i32* %k.addr, align 4, !dbg !133
  %cmp2 = icmp slt i32 %21, %22, !dbg !134
  br i1 %cmp2, label %if.then3, label %if.else5, !dbg !135

if.then3:                                         ; preds = %if.else
  %23 = load i32, i32* %pivot_new_index, align 4, !dbg !136
  %24 = add i32 %23, 821160890
  %25 = add i32 %24, 1
  %26 = sub i32 %25, 821160890
  %add4 = add nsw i32 %23, 1, !dbg !138
  store i32 %26, i32* %left.addr, align 4, !dbg !139
  br label %if.end, !dbg !140

if.else5:                                         ; preds = %if.else
  %27 = load i32, i32* %pivot_new_index, align 4, !dbg !141
  %28 = sub i32 %27, 1805212843
  %29 = sub i32 %28, 1
  %30 = add i32 %29, 1805212843
  %sub6 = sub nsw i32 %27, 1, !dbg !143
  store i32 %30, i32* %right.addr, align 4, !dbg !144
  br label %if.end

if.end:                                           ; preds = %if.else5, %if.then3
  br label %if.end7

if.end7:                                          ; preds = %if.end
  br label %while.cond, !dbg !102, !llvm.loop !145

while.end:                                        ; preds = %while.cond
  %31 = load i32*, i32** %arr.addr, align 8, !dbg !147
  %32 = load i32, i32* %left.addr, align 4, !dbg !148
  %idxprom8 = sext i32 %32 to i64, !dbg !147
  %arrayidx9 = getelementptr inbounds i32, i32* %31, i64 %idxprom8, !dbg !147
  %33 = load i32, i32* %arrayidx9, align 4, !dbg !147
  store i32 %33, i32* %retval, align 4, !dbg !149
  br label %return, !dbg !149

return:                                           ; preds = %while.end, %if.then
  %34 = load i32, i32* %retval, align 4, !dbg !150
  ret i32 %34, !dbg !150
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !151 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %values = alloca i32*, align 8
  %i = alloca i32, align 4
  %median_index = alloca i32, align 4
  %q3_index = alloca i32, align 4
  %median = alloca i32, align 4
  %q3 = alloca i32, align 4
  %count_q3 = alloca i32, align 4
  %i16 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !157, metadata !DIExpression()), !dbg !158
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !159, metadata !DIExpression()), !dbg !160
  %0 = load i32, i32* %argc.addr, align 4, !dbg !161
  %cmp = icmp sle i32 %0, 1, !dbg !163
  br i1 %cmp, label %if.then, label %if.end, !dbg !164

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !165
  br label %return, !dbg !165

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !167, metadata !DIExpression()), !dbg !168
  %1 = load i32, i32* %argc.addr, align 4, !dbg !169
  %2 = sub i32 %1, -367413788
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -367413788
  %sub = sub nsw i32 %1, 1, !dbg !170
  store i32 %4, i32* %n, align 4, !dbg !168
  call void @llvm.dbg.declare(metadata i32** %values, metadata !171, metadata !DIExpression()), !dbg !172
  %5 = load i32, i32* %n, align 4, !dbg !173
  %conv = sext i32 %5 to i64, !dbg !173
  %mul = mul i64 %conv, 4, !dbg !174
  %call = call i8* @malloc(i64 %mul), !dbg !175
  %6 = bitcast i8* %call to i32*, !dbg !176
  store i32* %6, i32** %values, align 8, !dbg !172
  %7 = load i32*, i32** %values, align 8, !dbg !177
  %tobool = icmp ne i32* %7, null, !dbg !177
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !179

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !180
  br label %return, !dbg !180

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !182, metadata !DIExpression()), !dbg !184
  store i32 0, i32* %i, align 4, !dbg !184
  br label %for.cond, !dbg !185

for.cond:                                         ; preds = %for.inc, %if.end2
  %8 = load i32, i32* %i, align 4, !dbg !186
  %9 = load i32, i32* %n, align 4, !dbg !188
  %cmp3 = icmp slt i32 %8, %9, !dbg !189
  br i1 %cmp3, label %for.body, label %for.end, !dbg !190

for.body:                                         ; preds = %for.cond
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !191
  %11 = load i32, i32* %i, align 4, !dbg !193
  %12 = add i32 %11, 337704020
  %13 = add i32 %12, 1
  %14 = sub i32 %13, 337704020
  %add = add nsw i32 %11, 1, !dbg !194
  %idxprom = sext i32 %14 to i64, !dbg !191
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !191
  %15 = load i8*, i8** %arrayidx, align 8, !dbg !191
  %call5 = call i32 @atoi(i8* %15), !dbg !195
  %16 = load i32*, i32** %values, align 8, !dbg !196
  %17 = load i32, i32* %i, align 4, !dbg !197
  %idxprom6 = sext i32 %17 to i64, !dbg !196
  %arrayidx7 = getelementptr inbounds i32, i32* %16, i64 %idxprom6, !dbg !196
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !198
  br label %for.inc, !dbg !199

for.inc:                                          ; preds = %for.body
  %18 = load i32, i32* %i, align 4, !dbg !200
  %19 = add i32 %18, -406534251
  %20 = add i32 %19, 1
  %21 = sub i32 %20, -406534251
  %inc = add nsw i32 %18, 1, !dbg !200
  store i32 %21, i32* %i, align 4, !dbg !200
  br label %for.cond, !dbg !201, !llvm.loop !202

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %median_index, metadata !204, metadata !DIExpression()), !dbg !205
  %22 = load i32, i32* %n, align 4, !dbg !206
  %23 = sub i32 0, 1
  %24 = add i32 %22, %23
  %sub8 = sub nsw i32 %22, 1, !dbg !207
  %div = sdiv i32 %24, 2, !dbg !208
  store i32 %div, i32* %median_index, align 4, !dbg !205
  call void @llvm.dbg.declare(metadata i32* %q3_index, metadata !209, metadata !DIExpression()), !dbg !210
  %25 = load i32, i32* %n, align 4, !dbg !211
  %26 = sub i32 %25, 1730081257
  %27 = sub i32 %26, 1
  %28 = add i32 %27, 1730081257
  %sub9 = sub nsw i32 %25, 1, !dbg !212
  %mul10 = mul nsw i32 3, %28, !dbg !213
  %div11 = sdiv i32 %mul10, 4, !dbg !214
  store i32 %div11, i32* %q3_index, align 4, !dbg !210
  call void @llvm.dbg.declare(metadata i32* %median, metadata !215, metadata !DIExpression()), !dbg !216
  %29 = load i32*, i32** %values, align 8, !dbg !217
  %30 = load i32, i32* %n, align 4, !dbg !218
  %31 = sub i32 %30, 1705144921
  %32 = sub i32 %31, 1
  %33 = add i32 %32, 1705144921
  %sub12 = sub nsw i32 %30, 1, !dbg !219
  %34 = load i32, i32* %median_index, align 4, !dbg !220
  %call13 = call i32 @quickselect(i32* %29, i32 0, i32 %33, i32 %34), !dbg !221
  store i32 %call13, i32* %median, align 4, !dbg !216
  call void @llvm.dbg.declare(metadata i32* %q3, metadata !222, metadata !DIExpression()), !dbg !223
  %35 = load i32*, i32** %values, align 8, !dbg !224
  %36 = load i32, i32* %n, align 4, !dbg !225
  %37 = sub i32 0, 1
  %38 = add i32 %36, %37
  %sub14 = sub nsw i32 %36, 1, !dbg !226
  %39 = load i32, i32* %q3_index, align 4, !dbg !227
  %call15 = call i32 @quickselect(i32* %35, i32 0, i32 %38, i32 %39), !dbg !228
  store i32 %call15, i32* %q3, align 4, !dbg !223
  call void @llvm.dbg.declare(metadata i32* %count_q3, metadata !229, metadata !DIExpression()), !dbg !230
  store i32 0, i32* %count_q3, align 4, !dbg !230
  call void @llvm.dbg.declare(metadata i32* %i16, metadata !231, metadata !DIExpression()), !dbg !233
  store i32 0, i32* %i16, align 4, !dbg !233
  br label %for.cond17, !dbg !234

for.cond17:                                       ; preds = %for.inc32, %for.end
  %40 = load i32, i32* %i16, align 4, !dbg !235
  %41 = load i32, i32* %n, align 4, !dbg !237
  %cmp18 = icmp slt i32 %40, %41, !dbg !238
  br i1 %cmp18, label %for.body20, label %for.end34, !dbg !239

for.body20:                                       ; preds = %for.cond17
  %42 = load i32*, i32** %values, align 8, !dbg !240
  %43 = load i32, i32* %i16, align 4, !dbg !243
  %idxprom21 = sext i32 %43 to i64, !dbg !240
  %arrayidx22 = getelementptr inbounds i32, i32* %42, i64 %idxprom21, !dbg !240
  %44 = load i32, i32* %arrayidx22, align 4, !dbg !240
  %45 = load i32, i32* %median, align 4, !dbg !244
  %cmp23 = icmp sgt i32 %44, %45, !dbg !245
  br i1 %cmp23, label %land.lhs.true, label %if.end31, !dbg !246

land.lhs.true:                                    ; preds = %for.body20
  %46 = load i32*, i32** %values, align 8, !dbg !247
  %47 = load i32, i32* %i16, align 4, !dbg !248
  %idxprom25 = sext i32 %47 to i64, !dbg !247
  %arrayidx26 = getelementptr inbounds i32, i32* %46, i64 %idxprom25, !dbg !247
  %48 = load i32, i32* %arrayidx26, align 4, !dbg !247
  %49 = load i32, i32* %q3, align 4, !dbg !249
  %cmp27 = icmp sle i32 %48, %49, !dbg !250
  br i1 %cmp27, label %if.then29, label %if.end31, !dbg !251

if.then29:                                        ; preds = %land.lhs.true
  %50 = load i32, i32* %count_q3, align 4, !dbg !252
  %51 = add i32 %50, 155816969
  %52 = add i32 %51, 1
  %53 = sub i32 %52, 155816969
  %inc30 = add nsw i32 %50, 1, !dbg !252
  store i32 %53, i32* %count_q3, align 4, !dbg !252
  br label %if.end31, !dbg !254

if.end31:                                         ; preds = %if.then29, %land.lhs.true, %for.body20
  br label %for.inc32, !dbg !255

for.inc32:                                        ; preds = %if.end31
  %54 = load i32, i32* %i16, align 4, !dbg !256
  %55 = sub i32 %54, -1179145073
  %56 = add i32 %55, 1
  %57 = add i32 %56, -1179145073
  %inc33 = add nsw i32 %54, 1, !dbg !256
  store i32 %57, i32* %i16, align 4, !dbg !256
  br label %for.cond17, !dbg !257, !llvm.loop !258

for.end34:                                        ; preds = %for.cond17
  %58 = load i32, i32* %count_q3, align 4, !dbg !260
  store i32 %58, i32* @result, align 4, !dbg !261
  %59 = load i32*, i32** %values, align 8, !dbg !262
  %60 = bitcast i32* %59 to i8*, !dbg !262
  call void @free(i8* %60), !dbg !263
  %call35 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !264
  store i32 0, i32* %retval, align 4, !dbg !265
  br label %return, !dbg !265

return:                                           ; preds = %for.end34, %if.then1, %if.then
  %61 = load i32, i32* %retval, align 4, !dbg !266
  ret i32 %61, !dbg !266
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_third_quartile.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/count_third_quartile.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !6, !6}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 25, type: !6)
!18 = !DILocation(line: 25, column: 16, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 25, type: !6)
!20 = !DILocation(line: 25, column: 24, scope: !14)
!21 = !DILocalVariable(name: "t", scope: !14, file: !9, line: 26, type: !7)
!22 = !DILocation(line: 26, column: 9, scope: !14)
!23 = !DILocation(line: 26, column: 14, scope: !14)
!24 = !DILocation(line: 26, column: 13, scope: !14)
!25 = !DILocation(line: 26, column: 23, scope: !14)
!26 = !DILocation(line: 26, column: 22, scope: !14)
!27 = !DILocation(line: 26, column: 18, scope: !14)
!28 = !DILocation(line: 26, column: 20, scope: !14)
!29 = !DILocation(line: 26, column: 31, scope: !14)
!30 = !DILocation(line: 26, column: 27, scope: !14)
!31 = !DILocation(line: 26, column: 29, scope: !14)
!32 = !DILocation(line: 27, column: 1, scope: !14)
!33 = distinct !DISubprogram(name: "partition", scope: !9, file: !9, line: 29, type: !34, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DISubroutineType(types: !35)
!35 = !{!7, !6, !7, !7, !7}
!36 = !DILocalVariable(name: "arr", arg: 1, scope: !33, file: !9, line: 29, type: !6)
!37 = !DILocation(line: 29, column: 19, scope: !33)
!38 = !DILocalVariable(name: "left", arg: 2, scope: !33, file: !9, line: 29, type: !7)
!39 = !DILocation(line: 29, column: 30, scope: !33)
!40 = !DILocalVariable(name: "right", arg: 3, scope: !33, file: !9, line: 29, type: !7)
!41 = !DILocation(line: 29, column: 40, scope: !33)
!42 = !DILocalVariable(name: "pivot_index", arg: 4, scope: !33, file: !9, line: 29, type: !7)
!43 = !DILocation(line: 29, column: 51, scope: !33)
!44 = !DILocalVariable(name: "pivot_value", scope: !33, file: !9, line: 30, type: !7)
!45 = !DILocation(line: 30, column: 9, scope: !33)
!46 = !DILocation(line: 30, column: 23, scope: !33)
!47 = !DILocation(line: 30, column: 27, scope: !33)
!48 = !DILocation(line: 31, column: 11, scope: !33)
!49 = !DILocation(line: 31, column: 15, scope: !33)
!50 = !DILocation(line: 31, column: 30, scope: !33)
!51 = !DILocation(line: 31, column: 34, scope: !33)
!52 = !DILocation(line: 31, column: 5, scope: !33)
!53 = !DILocalVariable(name: "store_index", scope: !33, file: !9, line: 32, type: !7)
!54 = !DILocation(line: 32, column: 9, scope: !33)
!55 = !DILocation(line: 32, column: 23, scope: !33)
!56 = !DILocalVariable(name: "i", scope: !57, file: !9, line: 33, type: !7)
!57 = distinct !DILexicalBlock(scope: !33, file: !9, line: 33, column: 5)
!58 = !DILocation(line: 33, column: 14, scope: !57)
!59 = !DILocation(line: 33, column: 18, scope: !57)
!60 = !DILocation(line: 33, column: 10, scope: !57)
!61 = !DILocation(line: 33, column: 24, scope: !62)
!62 = distinct !DILexicalBlock(scope: !57, file: !9, line: 33, column: 5)
!63 = !DILocation(line: 33, column: 28, scope: !62)
!64 = !DILocation(line: 33, column: 26, scope: !62)
!65 = !DILocation(line: 33, column: 5, scope: !57)
!66 = !DILocation(line: 34, column: 13, scope: !67)
!67 = distinct !DILexicalBlock(scope: !68, file: !9, line: 34, column: 13)
!68 = distinct !DILexicalBlock(scope: !62, file: !9, line: 33, column: 40)
!69 = !DILocation(line: 34, column: 17, scope: !67)
!70 = !DILocation(line: 34, column: 22, scope: !67)
!71 = !DILocation(line: 34, column: 20, scope: !67)
!72 = !DILocation(line: 34, column: 13, scope: !68)
!73 = !DILocation(line: 35, column: 19, scope: !74)
!74 = distinct !DILexicalBlock(scope: !67, file: !9, line: 34, column: 35)
!75 = !DILocation(line: 35, column: 23, scope: !74)
!76 = !DILocation(line: 35, column: 38, scope: !74)
!77 = !DILocation(line: 35, column: 42, scope: !74)
!78 = !DILocation(line: 35, column: 13, scope: !74)
!79 = !DILocation(line: 36, column: 24, scope: !74)
!80 = !DILocation(line: 37, column: 9, scope: !74)
!81 = !DILocation(line: 38, column: 5, scope: !68)
!82 = !DILocation(line: 33, column: 35, scope: !62)
!83 = !DILocation(line: 33, column: 5, scope: !62)
!84 = distinct !{!84, !65, !85}
!85 = !DILocation(line: 38, column: 5, scope: !57)
!86 = !DILocation(line: 39, column: 11, scope: !33)
!87 = !DILocation(line: 39, column: 15, scope: !33)
!88 = !DILocation(line: 39, column: 24, scope: !33)
!89 = !DILocation(line: 39, column: 28, scope: !33)
!90 = !DILocation(line: 39, column: 5, scope: !33)
!91 = !DILocation(line: 40, column: 12, scope: !33)
!92 = !DILocation(line: 40, column: 5, scope: !33)
!93 = distinct !DISubprogram(name: "quickselect", scope: !9, file: !9, line: 43, type: !34, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!94 = !DILocalVariable(name: "arr", arg: 1, scope: !93, file: !9, line: 43, type: !6)
!95 = !DILocation(line: 43, column: 21, scope: !93)
!96 = !DILocalVariable(name: "left", arg: 2, scope: !93, file: !9, line: 43, type: !7)
!97 = !DILocation(line: 43, column: 32, scope: !93)
!98 = !DILocalVariable(name: "right", arg: 3, scope: !93, file: !9, line: 43, type: !7)
!99 = !DILocation(line: 43, column: 42, scope: !93)
!100 = !DILocalVariable(name: "k", arg: 4, scope: !93, file: !9, line: 43, type: !7)
!101 = !DILocation(line: 43, column: 53, scope: !93)
!102 = !DILocation(line: 44, column: 5, scope: !93)
!103 = !DILocation(line: 44, column: 12, scope: !93)
!104 = !DILocation(line: 44, column: 20, scope: !93)
!105 = !DILocation(line: 44, column: 17, scope: !93)
!106 = !DILocalVariable(name: "pivot_index", scope: !107, file: !9, line: 45, type: !7)
!107 = distinct !DILexicalBlock(scope: !93, file: !9, line: 44, column: 27)
!108 = !DILocation(line: 45, column: 13, scope: !107)
!109 = !DILocation(line: 45, column: 27, scope: !107)
!110 = !DILocation(line: 45, column: 35, scope: !107)
!111 = !DILocation(line: 45, column: 43, scope: !107)
!112 = !DILocation(line: 45, column: 41, scope: !107)
!113 = !DILocation(line: 45, column: 49, scope: !107)
!114 = !DILocation(line: 45, column: 32, scope: !107)
!115 = !DILocalVariable(name: "pivot_new_index", scope: !107, file: !9, line: 46, type: !7)
!116 = !DILocation(line: 46, column: 13, scope: !107)
!117 = !DILocation(line: 46, column: 41, scope: !107)
!118 = !DILocation(line: 46, column: 46, scope: !107)
!119 = !DILocation(line: 46, column: 52, scope: !107)
!120 = !DILocation(line: 46, column: 59, scope: !107)
!121 = !DILocation(line: 46, column: 31, scope: !107)
!122 = !DILocation(line: 47, column: 13, scope: !123)
!123 = distinct !DILexicalBlock(scope: !107, file: !9, line: 47, column: 13)
!124 = !DILocation(line: 47, column: 32, scope: !123)
!125 = !DILocation(line: 47, column: 29, scope: !123)
!126 = !DILocation(line: 47, column: 13, scope: !107)
!127 = !DILocation(line: 48, column: 20, scope: !128)
!128 = distinct !DILexicalBlock(scope: !123, file: !9, line: 47, column: 35)
!129 = !DILocation(line: 48, column: 24, scope: !128)
!130 = !DILocation(line: 48, column: 13, scope: !128)
!131 = !DILocation(line: 49, column: 20, scope: !132)
!132 = distinct !DILexicalBlock(scope: !123, file: !9, line: 49, column: 20)
!133 = !DILocation(line: 49, column: 38, scope: !132)
!134 = !DILocation(line: 49, column: 36, scope: !132)
!135 = !DILocation(line: 49, column: 20, scope: !123)
!136 = !DILocation(line: 50, column: 20, scope: !137)
!137 = distinct !DILexicalBlock(scope: !132, file: !9, line: 49, column: 41)
!138 = !DILocation(line: 50, column: 36, scope: !137)
!139 = !DILocation(line: 50, column: 18, scope: !137)
!140 = !DILocation(line: 51, column: 9, scope: !137)
!141 = !DILocation(line: 52, column: 21, scope: !142)
!142 = distinct !DILexicalBlock(scope: !132, file: !9, line: 51, column: 16)
!143 = !DILocation(line: 52, column: 37, scope: !142)
!144 = !DILocation(line: 52, column: 19, scope: !142)
!145 = distinct !{!145, !102, !146}
!146 = !DILocation(line: 54, column: 5, scope: !93)
!147 = !DILocation(line: 55, column: 12, scope: !93)
!148 = !DILocation(line: 55, column: 16, scope: !93)
!149 = !DILocation(line: 55, column: 5, scope: !93)
!150 = !DILocation(line: 56, column: 1, scope: !93)
!151 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 58, type: !152, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!152 = !DISubroutineType(types: !153)
!153 = !{!7, !7, !154}
!154 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !155, size: 64)
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !156, size: 64)
!156 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!157 = !DILocalVariable(name: "argc", arg: 1, scope: !151, file: !9, line: 58, type: !7)
!158 = !DILocation(line: 58, column: 14, scope: !151)
!159 = !DILocalVariable(name: "argv", arg: 2, scope: !151, file: !9, line: 58, type: !154)
!160 = !DILocation(line: 58, column: 26, scope: !151)
!161 = !DILocation(line: 59, column: 9, scope: !162)
!162 = distinct !DILexicalBlock(scope: !151, file: !9, line: 59, column: 9)
!163 = !DILocation(line: 59, column: 14, scope: !162)
!164 = !DILocation(line: 59, column: 9, scope: !151)
!165 = !DILocation(line: 60, column: 9, scope: !166)
!166 = distinct !DILexicalBlock(scope: !162, file: !9, line: 59, column: 20)
!167 = !DILocalVariable(name: "n", scope: !151, file: !9, line: 63, type: !7)
!168 = !DILocation(line: 63, column: 9, scope: !151)
!169 = !DILocation(line: 63, column: 13, scope: !151)
!170 = !DILocation(line: 63, column: 18, scope: !151)
!171 = !DILocalVariable(name: "values", scope: !151, file: !9, line: 64, type: !6)
!172 = !DILocation(line: 64, column: 10, scope: !151)
!173 = !DILocation(line: 64, column: 33, scope: !151)
!174 = !DILocation(line: 64, column: 35, scope: !151)
!175 = !DILocation(line: 64, column: 26, scope: !151)
!176 = !DILocation(line: 64, column: 19, scope: !151)
!177 = !DILocation(line: 65, column: 10, scope: !178)
!178 = distinct !DILexicalBlock(scope: !151, file: !9, line: 65, column: 9)
!179 = !DILocation(line: 65, column: 9, scope: !151)
!180 = !DILocation(line: 66, column: 9, scope: !181)
!181 = distinct !DILexicalBlock(scope: !178, file: !9, line: 65, column: 18)
!182 = !DILocalVariable(name: "i", scope: !183, file: !9, line: 69, type: !7)
!183 = distinct !DILexicalBlock(scope: !151, file: !9, line: 69, column: 5)
!184 = !DILocation(line: 69, column: 14, scope: !183)
!185 = !DILocation(line: 69, column: 10, scope: !183)
!186 = !DILocation(line: 69, column: 21, scope: !187)
!187 = distinct !DILexicalBlock(scope: !183, file: !9, line: 69, column: 5)
!188 = !DILocation(line: 69, column: 25, scope: !187)
!189 = !DILocation(line: 69, column: 23, scope: !187)
!190 = !DILocation(line: 69, column: 5, scope: !183)
!191 = !DILocation(line: 70, column: 26, scope: !192)
!192 = distinct !DILexicalBlock(scope: !187, file: !9, line: 69, column: 33)
!193 = !DILocation(line: 70, column: 31, scope: !192)
!194 = !DILocation(line: 70, column: 33, scope: !192)
!195 = !DILocation(line: 70, column: 21, scope: !192)
!196 = !DILocation(line: 70, column: 9, scope: !192)
!197 = !DILocation(line: 70, column: 16, scope: !192)
!198 = !DILocation(line: 70, column: 19, scope: !192)
!199 = !DILocation(line: 71, column: 5, scope: !192)
!200 = !DILocation(line: 69, column: 28, scope: !187)
!201 = !DILocation(line: 69, column: 5, scope: !187)
!202 = distinct !{!202, !190, !203}
!203 = !DILocation(line: 71, column: 5, scope: !183)
!204 = !DILocalVariable(name: "median_index", scope: !151, file: !9, line: 73, type: !7)
!205 = !DILocation(line: 73, column: 9, scope: !151)
!206 = !DILocation(line: 73, column: 25, scope: !151)
!207 = !DILocation(line: 73, column: 27, scope: !151)
!208 = !DILocation(line: 73, column: 32, scope: !151)
!209 = !DILocalVariable(name: "q3_index", scope: !151, file: !9, line: 74, type: !7)
!210 = !DILocation(line: 74, column: 9, scope: !151)
!211 = !DILocation(line: 74, column: 25, scope: !151)
!212 = !DILocation(line: 74, column: 27, scope: !151)
!213 = !DILocation(line: 74, column: 22, scope: !151)
!214 = !DILocation(line: 74, column: 32, scope: !151)
!215 = !DILocalVariable(name: "median", scope: !151, file: !9, line: 76, type: !7)
!216 = !DILocation(line: 76, column: 9, scope: !151)
!217 = !DILocation(line: 76, column: 30, scope: !151)
!218 = !DILocation(line: 76, column: 41, scope: !151)
!219 = !DILocation(line: 76, column: 43, scope: !151)
!220 = !DILocation(line: 76, column: 48, scope: !151)
!221 = !DILocation(line: 76, column: 18, scope: !151)
!222 = !DILocalVariable(name: "q3", scope: !151, file: !9, line: 77, type: !7)
!223 = !DILocation(line: 77, column: 9, scope: !151)
!224 = !DILocation(line: 77, column: 26, scope: !151)
!225 = !DILocation(line: 77, column: 37, scope: !151)
!226 = !DILocation(line: 77, column: 39, scope: !151)
!227 = !DILocation(line: 77, column: 44, scope: !151)
!228 = !DILocation(line: 77, column: 14, scope: !151)
!229 = !DILocalVariable(name: "count_q3", scope: !151, file: !9, line: 79, type: !7)
!230 = !DILocation(line: 79, column: 9, scope: !151)
!231 = !DILocalVariable(name: "i", scope: !232, file: !9, line: 80, type: !7)
!232 = distinct !DILexicalBlock(scope: !151, file: !9, line: 80, column: 5)
!233 = !DILocation(line: 80, column: 14, scope: !232)
!234 = !DILocation(line: 80, column: 10, scope: !232)
!235 = !DILocation(line: 80, column: 21, scope: !236)
!236 = distinct !DILexicalBlock(scope: !232, file: !9, line: 80, column: 5)
!237 = !DILocation(line: 80, column: 25, scope: !236)
!238 = !DILocation(line: 80, column: 23, scope: !236)
!239 = !DILocation(line: 80, column: 5, scope: !232)
!240 = !DILocation(line: 81, column: 13, scope: !241)
!241 = distinct !DILexicalBlock(scope: !242, file: !9, line: 81, column: 13)
!242 = distinct !DILexicalBlock(scope: !236, file: !9, line: 80, column: 33)
!243 = !DILocation(line: 81, column: 20, scope: !241)
!244 = !DILocation(line: 81, column: 25, scope: !241)
!245 = !DILocation(line: 81, column: 23, scope: !241)
!246 = !DILocation(line: 81, column: 32, scope: !241)
!247 = !DILocation(line: 81, column: 35, scope: !241)
!248 = !DILocation(line: 81, column: 42, scope: !241)
!249 = !DILocation(line: 81, column: 48, scope: !241)
!250 = !DILocation(line: 81, column: 45, scope: !241)
!251 = !DILocation(line: 81, column: 13, scope: !242)
!252 = !DILocation(line: 82, column: 21, scope: !253)
!253 = distinct !DILexicalBlock(scope: !241, file: !9, line: 81, column: 52)
!254 = !DILocation(line: 83, column: 9, scope: !253)
!255 = !DILocation(line: 84, column: 5, scope: !242)
!256 = !DILocation(line: 80, column: 28, scope: !236)
!257 = !DILocation(line: 80, column: 5, scope: !236)
!258 = distinct !{!258, !239, !259}
!259 = !DILocation(line: 84, column: 5, scope: !232)
!260 = !DILocation(line: 86, column: 14, scope: !151)
!261 = !DILocation(line: 86, column: 12, scope: !151)
!262 = !DILocation(line: 88, column: 10, scope: !151)
!263 = !DILocation(line: 88, column: 5, scope: !151)
!264 = !DILocation(line: 90, column: 5, scope: !151)
!265 = !DILocation(line: 92, column: 5, scope: !151)
!266 = !DILocation(line: 93, column: 1, scope: !151)

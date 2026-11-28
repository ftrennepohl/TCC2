; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32, %struct.Pair* }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @hash(i32 %x, i32 %size) #0 !dbg !20 {
entry:
  %x.addr = alloca i32, align 4
  %size.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %x.addr, metadata !23, metadata !DIExpression()), !dbg !24
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !25, metadata !DIExpression()), !dbg !26
  %0 = load i32, i32* %x.addr, align 4, !dbg !27
  %cmp = icmp slt i32 %0, 0, !dbg !29
  br i1 %cmp, label %if.then, label %if.end, !dbg !30

if.then:                                          ; preds = %entry
  %1 = load i32, i32* %x.addr, align 4, !dbg !31
  %2 = add i32 0, -184858287
  %3 = sub i32 %2, %1
  %4 = sub i32 %3, -184858287
  %sub = sub nsw i32 0, %1, !dbg !32
  %mul = mul nsw i32 %4, 31, !dbg !33
  store i32 %mul, i32* %x.addr, align 4, !dbg !34
  br label %if.end, !dbg !35

if.end:                                           ; preds = %if.then, %entry
  %5 = load i32, i32* %x.addr, align 4, !dbg !36
  %6 = load i32, i32* %size.addr, align 4, !dbg !37
  %rem = srem i32 %5, %6, !dbg !38
  ret i32 %rem, !dbg !39
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @insert(%struct.Pair** %table, i32 %size, i32 %sum) #0 !dbg !40 {
entry:
  %table.addr = alloca %struct.Pair**, align 8
  %size.addr = alloca i32, align 4
  %sum.addr = alloca i32, align 4
  %h = alloca i32, align 4
  %node = alloca %struct.Pair*, align 8
  %new_node = alloca %struct.Pair*, align 8
  store %struct.Pair** %table, %struct.Pair*** %table.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table.addr, metadata !43, metadata !DIExpression()), !dbg !44
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !45, metadata !DIExpression()), !dbg !46
  store i32 %sum, i32* %sum.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %sum.addr, metadata !47, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.declare(metadata i32* %h, metadata !49, metadata !DIExpression()), !dbg !50
  %0 = load i32, i32* %sum.addr, align 4, !dbg !51
  %1 = load i32, i32* %size.addr, align 4, !dbg !52
  %call = call i32 @hash(i32 %0, i32 %1), !dbg !53
  store i32 %call, i32* %h, align 4, !dbg !50
  call void @llvm.dbg.declare(metadata %struct.Pair** %node, metadata !54, metadata !DIExpression()), !dbg !55
  %2 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !56
  %3 = load i32, i32* %h, align 4, !dbg !57
  %idxprom = sext i32 %3 to i64, !dbg !56
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %2, i64 %idxprom, !dbg !56
  %4 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !56
  store %struct.Pair* %4, %struct.Pair** %node, align 8, !dbg !55
  br label %while.cond, !dbg !58

while.cond:                                       ; preds = %if.end, %entry
  %5 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !59
  %tobool = icmp ne %struct.Pair* %5, null, !dbg !58
  br i1 %tobool, label %while.body, label %while.end, !dbg !58

while.body:                                       ; preds = %while.cond
  %6 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !60
  %sum1 = getelementptr inbounds %struct.Pair, %struct.Pair* %6, i32 0, i32 0, !dbg !63
  %7 = load i32, i32* %sum1, align 8, !dbg !63
  %8 = load i32, i32* %sum.addr, align 4, !dbg !64
  %cmp = icmp eq i32 %7, %8, !dbg !65
  br i1 %cmp, label %if.then, label %if.end, !dbg !66

if.then:                                          ; preds = %while.body
  %9 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !67
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %9, i32 0, i32 1, !dbg !69
  %10 = load i32, i32* %count, align 4, !dbg !70
  %11 = sub i32 0, %10
  %12 = sub i32 0, 1
  %13 = add i32 %11, %12
  %14 = sub i32 0, %13
  %inc = add nsw i32 %10, 1, !dbg !70
  store i32 %14, i32* %count, align 4, !dbg !70
  br label %return, !dbg !71

if.end:                                           ; preds = %while.body
  %15 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !72
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %15, i32 0, i32 2, !dbg !73
  %16 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !73
  store %struct.Pair* %16, %struct.Pair** %node, align 8, !dbg !74
  br label %while.cond, !dbg !58, !llvm.loop !75

while.end:                                        ; preds = %while.cond
  call void @llvm.dbg.declare(metadata %struct.Pair** %new_node, metadata !77, metadata !DIExpression()), !dbg !78
  %call2 = call i8* @malloc(i64 16), !dbg !79
  %17 = bitcast i8* %call2 to %struct.Pair*, !dbg !80
  store %struct.Pair* %17, %struct.Pair** %new_node, align 8, !dbg !78
  %18 = load i32, i32* %sum.addr, align 4, !dbg !81
  %19 = load %struct.Pair*, %struct.Pair** %new_node, align 8, !dbg !82
  %sum3 = getelementptr inbounds %struct.Pair, %struct.Pair* %19, i32 0, i32 0, !dbg !83
  store i32 %18, i32* %sum3, align 8, !dbg !84
  %20 = load %struct.Pair*, %struct.Pair** %new_node, align 8, !dbg !85
  %count4 = getelementptr inbounds %struct.Pair, %struct.Pair* %20, i32 0, i32 1, !dbg !86
  store i32 1, i32* %count4, align 4, !dbg !87
  %21 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !88
  %22 = load i32, i32* %h, align 4, !dbg !89
  %idxprom5 = sext i32 %22 to i64, !dbg !88
  %arrayidx6 = getelementptr inbounds %struct.Pair*, %struct.Pair** %21, i64 %idxprom5, !dbg !88
  %23 = load %struct.Pair*, %struct.Pair** %arrayidx6, align 8, !dbg !88
  %24 = load %struct.Pair*, %struct.Pair** %new_node, align 8, !dbg !90
  %next7 = getelementptr inbounds %struct.Pair, %struct.Pair* %24, i32 0, i32 2, !dbg !91
  store %struct.Pair* %23, %struct.Pair** %next7, align 8, !dbg !92
  %25 = load %struct.Pair*, %struct.Pair** %new_node, align 8, !dbg !93
  %26 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !94
  %27 = load i32, i32* %h, align 4, !dbg !95
  %idxprom8 = sext i32 %27 to i64, !dbg !94
  %arrayidx9 = getelementptr inbounds %struct.Pair*, %struct.Pair** %26, i64 %idxprom8, !dbg !94
  store %struct.Pair* %25, %struct.Pair** %arrayidx9, align 8, !dbg !96
  br label %return, !dbg !97

return:                                           ; preds = %while.end, %if.then
  ret void, !dbg !97
}

declare dso_local i8* @malloc(i64) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @get(%struct.Pair** %table, i32 %size, i32 %sum) #0 !dbg !98 {
entry:
  %retval = alloca i32, align 4
  %table.addr = alloca %struct.Pair**, align 8
  %size.addr = alloca i32, align 4
  %sum.addr = alloca i32, align 4
  %h = alloca i32, align 4
  %node = alloca %struct.Pair*, align 8
  store %struct.Pair** %table, %struct.Pair*** %table.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table.addr, metadata !101, metadata !DIExpression()), !dbg !102
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !103, metadata !DIExpression()), !dbg !104
  store i32 %sum, i32* %sum.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %sum.addr, metadata !105, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.declare(metadata i32* %h, metadata !107, metadata !DIExpression()), !dbg !108
  %0 = load i32, i32* %sum.addr, align 4, !dbg !109
  %1 = load i32, i32* %size.addr, align 4, !dbg !110
  %call = call i32 @hash(i32 %0, i32 %1), !dbg !111
  store i32 %call, i32* %h, align 4, !dbg !108
  call void @llvm.dbg.declare(metadata %struct.Pair** %node, metadata !112, metadata !DIExpression()), !dbg !113
  %2 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !114
  %3 = load i32, i32* %h, align 4, !dbg !115
  %idxprom = sext i32 %3 to i64, !dbg !114
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %2, i64 %idxprom, !dbg !114
  %4 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !114
  store %struct.Pair* %4, %struct.Pair** %node, align 8, !dbg !113
  br label %while.cond, !dbg !116

while.cond:                                       ; preds = %if.end, %entry
  %5 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !117
  %tobool = icmp ne %struct.Pair* %5, null, !dbg !116
  br i1 %tobool, label %while.body, label %while.end, !dbg !116

while.body:                                       ; preds = %while.cond
  %6 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !118
  %sum1 = getelementptr inbounds %struct.Pair, %struct.Pair* %6, i32 0, i32 0, !dbg !121
  %7 = load i32, i32* %sum1, align 8, !dbg !121
  %8 = load i32, i32* %sum.addr, align 4, !dbg !122
  %cmp = icmp eq i32 %7, %8, !dbg !123
  br i1 %cmp, label %if.then, label %if.end, !dbg !124

if.then:                                          ; preds = %while.body
  %9 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !125
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %9, i32 0, i32 1, !dbg !127
  %10 = load i32, i32* %count, align 4, !dbg !127
  store i32 %10, i32* %retval, align 4, !dbg !128
  br label %return, !dbg !128

if.end:                                           ; preds = %while.body
  %11 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !129
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %11, i32 0, i32 2, !dbg !130
  %12 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !130
  store %struct.Pair* %12, %struct.Pair** %node, align 8, !dbg !131
  br label %while.cond, !dbg !116, !llvm.loop !132

while.end:                                        ; preds = %while.cond
  store i32 0, i32* %retval, align 4, !dbg !134
  br label %return, !dbg !134

return:                                           ; preds = %while.end, %if.then
  %13 = load i32, i32* %retval, align 4, !dbg !135
  ret i32 %13, !dbg !135
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_table(%struct.Pair** %table, i32 %size) #0 !dbg !136 {
entry:
  %table.addr = alloca %struct.Pair**, align 8
  %size.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %node = alloca %struct.Pair*, align 8
  %tmp = alloca %struct.Pair*, align 8
  store %struct.Pair** %table, %struct.Pair*** %table.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table.addr, metadata !139, metadata !DIExpression()), !dbg !140
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !141, metadata !DIExpression()), !dbg !142
  call void @llvm.dbg.declare(metadata i32* %i, metadata !143, metadata !DIExpression()), !dbg !145
  store i32 0, i32* %i, align 4, !dbg !145
  br label %for.cond, !dbg !146

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i32, i32* %i, align 4, !dbg !147
  %1 = load i32, i32* %size.addr, align 4, !dbg !149
  %cmp = icmp slt i32 %0, %1, !dbg !150
  br i1 %cmp, label %for.body, label %for.end, !dbg !151

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata %struct.Pair** %node, metadata !152, metadata !DIExpression()), !dbg !154
  %2 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !155
  %3 = load i32, i32* %i, align 4, !dbg !156
  %idxprom = sext i32 %3 to i64, !dbg !155
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %2, i64 %idxprom, !dbg !155
  %4 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !155
  store %struct.Pair* %4, %struct.Pair** %node, align 8, !dbg !154
  br label %while.cond, !dbg !157

while.cond:                                       ; preds = %while.body, %for.body
  %5 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !158
  %tobool = icmp ne %struct.Pair* %5, null, !dbg !157
  br i1 %tobool, label %while.body, label %while.end, !dbg !157

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata %struct.Pair** %tmp, metadata !159, metadata !DIExpression()), !dbg !161
  %6 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !162
  store %struct.Pair* %6, %struct.Pair** %tmp, align 8, !dbg !161
  %7 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !163
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %7, i32 0, i32 2, !dbg !164
  %8 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !164
  store %struct.Pair* %8, %struct.Pair** %node, align 8, !dbg !165
  %9 = load %struct.Pair*, %struct.Pair** %tmp, align 8, !dbg !166
  %10 = bitcast %struct.Pair* %9 to i8*, !dbg !166
  call void @free(i8* %10), !dbg !167
  br label %while.cond, !dbg !157, !llvm.loop !168

while.end:                                        ; preds = %while.cond
  br label %for.inc, !dbg !170

for.inc:                                          ; preds = %while.end
  %11 = load i32, i32* %i, align 4, !dbg !171
  %12 = sub i32 0, 1
  %13 = sub i32 %11, %12
  %inc = add nsw i32 %11, 1, !dbg !171
  store i32 %13, i32* %i, align 4, !dbg !171
  br label %for.cond, !dbg !172, !llvm.loop !173

for.end:                                          ; preds = %for.cond
  %14 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !175
  %15 = bitcast %struct.Pair** %14 to i8*, !dbg !175
  call void @free(i8* %15), !dbg !176
  ret void, !dbg !177
}

declare dso_local void @free(i8*) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !178 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %prefix_sum = alloca i32, align 4
  %total = alloca i32, align 4
  %size = alloca i32, align 4
  %table = alloca %struct.Pair**, align 8
  %i = alloca i32, align 4
  %i4 = alloca i32, align 4
  %value = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !184, metadata !DIExpression()), !dbg !185
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !186, metadata !DIExpression()), !dbg !187
  %0 = load i32, i32* %argc.addr, align 4, !dbg !188
  %cmp = icmp sle i32 %0, 1, !dbg !190
  br i1 %cmp, label %if.then, label %if.end, !dbg !191

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !192
  br label %return, !dbg !192

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !194, metadata !DIExpression()), !dbg !195
  %1 = load i32, i32* %argc.addr, align 4, !dbg !196
  %2 = add i32 %1, 511586225
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, 511586225
  %sub = sub nsw i32 %1, 1, !dbg !197
  store i32 %4, i32* %n, align 4, !dbg !195
  call void @llvm.dbg.declare(metadata i32* %prefix_sum, metadata !198, metadata !DIExpression()), !dbg !199
  store i32 0, i32* %prefix_sum, align 4, !dbg !199
  call void @llvm.dbg.declare(metadata i32* %total, metadata !200, metadata !DIExpression()), !dbg !201
  store i32 0, i32* %total, align 4, !dbg !201
  call void @llvm.dbg.declare(metadata i32* %size, metadata !202, metadata !DIExpression()), !dbg !203
  %5 = load i32, i32* %n, align 4, !dbg !204
  %mul = mul nsw i32 %5, 2, !dbg !205
  %6 = sub i32 0, %mul
  %7 = sub i32 0, 1
  %8 = add i32 %6, %7
  %9 = sub i32 0, %8
  %add = add nsw i32 %mul, 1, !dbg !206
  store i32 %9, i32* %size, align 4, !dbg !203
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table, metadata !207, metadata !DIExpression()), !dbg !208
  %10 = load i32, i32* %size, align 4, !dbg !209
  %conv = sext i32 %10 to i64, !dbg !209
  %mul1 = mul i64 %conv, 8, !dbg !210
  %call = call i8* @malloc(i64 %mul1), !dbg !211
  %11 = bitcast i8* %call to %struct.Pair**, !dbg !212
  store %struct.Pair** %11, %struct.Pair*** %table, align 8, !dbg !208
  call void @llvm.dbg.declare(metadata i32* %i, metadata !213, metadata !DIExpression()), !dbg !215
  store i32 0, i32* %i, align 4, !dbg !215
  br label %for.cond, !dbg !216

for.cond:                                         ; preds = %for.inc, %if.end
  %12 = load i32, i32* %i, align 4, !dbg !217
  %13 = load i32, i32* %size, align 4, !dbg !219
  %cmp2 = icmp slt i32 %12, %13, !dbg !220
  br i1 %cmp2, label %for.body, label %for.end, !dbg !221

for.body:                                         ; preds = %for.cond
  %14 = load %struct.Pair**, %struct.Pair*** %table, align 8, !dbg !222
  %15 = load i32, i32* %i, align 4, !dbg !224
  %idxprom = sext i32 %15 to i64, !dbg !222
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %14, i64 %idxprom, !dbg !222
  store %struct.Pair* null, %struct.Pair** %arrayidx, align 8, !dbg !225
  br label %for.inc, !dbg !226

for.inc:                                          ; preds = %for.body
  %16 = load i32, i32* %i, align 4, !dbg !227
  %17 = sub i32 0, 1
  %18 = sub i32 %16, %17
  %inc = add nsw i32 %16, 1, !dbg !227
  store i32 %18, i32* %i, align 4, !dbg !227
  br label %for.cond, !dbg !228, !llvm.loop !229

for.end:                                          ; preds = %for.cond
  %19 = load %struct.Pair**, %struct.Pair*** %table, align 8, !dbg !231
  %20 = load i32, i32* %size, align 4, !dbg !232
  call void @insert(%struct.Pair** %19, i32 %20, i32 0), !dbg !233
  call void @llvm.dbg.declare(metadata i32* %i4, metadata !234, metadata !DIExpression()), !dbg !236
  store i32 1, i32* %i4, align 4, !dbg !236
  br label %for.cond5, !dbg !237

for.cond5:                                        ; preds = %for.inc15, %for.end
  %21 = load i32, i32* %i4, align 4, !dbg !238
  %22 = load i32, i32* %n, align 4, !dbg !240
  %cmp6 = icmp sle i32 %21, %22, !dbg !241
  br i1 %cmp6, label %for.body8, label %for.end17, !dbg !242

for.body8:                                        ; preds = %for.cond5
  call void @llvm.dbg.declare(metadata i32* %value, metadata !243, metadata !DIExpression()), !dbg !245
  %23 = load i8**, i8*** %argv.addr, align 8, !dbg !246
  %24 = load i32, i32* %i4, align 4, !dbg !247
  %idxprom9 = sext i32 %24 to i64, !dbg !246
  %arrayidx10 = getelementptr inbounds i8*, i8** %23, i64 %idxprom9, !dbg !246
  %25 = load i8*, i8** %arrayidx10, align 8, !dbg !246
  %call11 = call i32 @atoi(i8* %25), !dbg !248
  store i32 %call11, i32* %value, align 4, !dbg !245
  %26 = load i32, i32* %value, align 4, !dbg !249
  %27 = load i32, i32* %prefix_sum, align 4, !dbg !250
  %28 = sub i32 0, %26
  %29 = sub i32 %27, %28
  %add12 = add nsw i32 %27, %26, !dbg !250
  store i32 %29, i32* %prefix_sum, align 4, !dbg !250
  call void @llvm.dbg.declare(metadata i32* %count, metadata !251, metadata !DIExpression()), !dbg !252
  %30 = load %struct.Pair**, %struct.Pair*** %table, align 8, !dbg !253
  %31 = load i32, i32* %size, align 4, !dbg !254
  %32 = load i32, i32* %prefix_sum, align 4, !dbg !255
  %call13 = call i32 @get(%struct.Pair** %30, i32 %31, i32 %32), !dbg !256
  store i32 %call13, i32* %count, align 4, !dbg !252
  %33 = load i32, i32* %count, align 4, !dbg !257
  %34 = load i32, i32* %total, align 4, !dbg !258
  %35 = add i32 %34, 492216057
  %36 = add i32 %35, %33
  %37 = sub i32 %36, 492216057
  %add14 = add nsw i32 %34, %33, !dbg !258
  store i32 %37, i32* %total, align 4, !dbg !258
  %38 = load %struct.Pair**, %struct.Pair*** %table, align 8, !dbg !259
  %39 = load i32, i32* %size, align 4, !dbg !260
  %40 = load i32, i32* %prefix_sum, align 4, !dbg !261
  call void @insert(%struct.Pair** %38, i32 %39, i32 %40), !dbg !262
  br label %for.inc15, !dbg !263

for.inc15:                                        ; preds = %for.body8
  %41 = load i32, i32* %i4, align 4, !dbg !264
  %42 = add i32 %41, -1301205490
  %43 = add i32 %42, 1
  %44 = sub i32 %43, -1301205490
  %inc16 = add nsw i32 %41, 1, !dbg !264
  store i32 %44, i32* %i4, align 4, !dbg !264
  br label %for.cond5, !dbg !265, !llvm.loop !266

for.end17:                                        ; preds = %for.cond5
  %45 = load i32, i32* %total, align 4, !dbg !268
  store i32 %45, i32* @result, align 4, !dbg !269
  %46 = load %struct.Pair**, %struct.Pair*** %table, align 8, !dbg !270
  %47 = load i32, i32* %size, align 4, !dbg !271
  call void @free_table(%struct.Pair** %46, i32 %47), !dbg !272
  %call18 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !273
  store i32 0, i32* %retval, align 4, !dbg !274
  br label %return, !dbg !274

return:                                           ; preds = %for.end17, %if.then
  %48 = load i32, i32* %retval, align 4, !dbg !275
  ret i32 %48, !dbg !275
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!16, !17, !18}
!llvm.ident = !{!19}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !15, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !14}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 128, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c", directory: "/CC-Artifact")
!9 = !{!10, !12, !13}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "sum", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !7, file: !8, line: 30, baseType: !6, size: 64, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!15 = !{!0}
!16 = !{i32 7, !"Dwarf Version", i32 4}
!17 = !{i32 2, !"Debug Info Version", i32 3}
!18 = !{i32 1, !"wchar_size", i32 4}
!19 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!20 = distinct !DISubprogram(name: "hash", scope: !8, file: !8, line: 34, type: !21, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!21 = !DISubroutineType(types: !22)
!22 = !{!11, !11, !11}
!23 = !DILocalVariable(name: "x", arg: 1, scope: !20, file: !8, line: 34, type: !11)
!24 = !DILocation(line: 34, column: 14, scope: !20)
!25 = !DILocalVariable(name: "size", arg: 2, scope: !20, file: !8, line: 34, type: !11)
!26 = !DILocation(line: 34, column: 21, scope: !20)
!27 = !DILocation(line: 35, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !20, file: !8, line: 35, column: 9)
!29 = !DILocation(line: 35, column: 11, scope: !28)
!30 = !DILocation(line: 35, column: 9, scope: !20)
!31 = !DILocation(line: 35, column: 21, scope: !28)
!32 = !DILocation(line: 35, column: 20, scope: !28)
!33 = !DILocation(line: 35, column: 23, scope: !28)
!34 = !DILocation(line: 35, column: 18, scope: !28)
!35 = !DILocation(line: 35, column: 16, scope: !28)
!36 = !DILocation(line: 36, column: 12, scope: !20)
!37 = !DILocation(line: 36, column: 16, scope: !20)
!38 = !DILocation(line: 36, column: 14, scope: !20)
!39 = !DILocation(line: 36, column: 5, scope: !20)
!40 = distinct !DISubprogram(name: "insert", scope: !8, file: !8, line: 40, type: !41, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!41 = !DISubroutineType(types: !42)
!42 = !{null, !14, !11, !11}
!43 = !DILocalVariable(name: "table", arg: 1, scope: !40, file: !8, line: 40, type: !14)
!44 = !DILocation(line: 40, column: 27, scope: !40)
!45 = !DILocalVariable(name: "size", arg: 2, scope: !40, file: !8, line: 40, type: !11)
!46 = !DILocation(line: 40, column: 38, scope: !40)
!47 = !DILocalVariable(name: "sum", arg: 3, scope: !40, file: !8, line: 40, type: !11)
!48 = !DILocation(line: 40, column: 48, scope: !40)
!49 = !DILocalVariable(name: "h", scope: !40, file: !8, line: 41, type: !11)
!50 = !DILocation(line: 41, column: 9, scope: !40)
!51 = !DILocation(line: 41, column: 18, scope: !40)
!52 = !DILocation(line: 41, column: 23, scope: !40)
!53 = !DILocation(line: 41, column: 13, scope: !40)
!54 = !DILocalVariable(name: "node", scope: !40, file: !8, line: 42, type: !6)
!55 = !DILocation(line: 42, column: 18, scope: !40)
!56 = !DILocation(line: 42, column: 25, scope: !40)
!57 = !DILocation(line: 42, column: 31, scope: !40)
!58 = !DILocation(line: 43, column: 5, scope: !40)
!59 = !DILocation(line: 43, column: 12, scope: !40)
!60 = !DILocation(line: 44, column: 13, scope: !61)
!61 = distinct !DILexicalBlock(scope: !62, file: !8, line: 44, column: 13)
!62 = distinct !DILexicalBlock(scope: !40, file: !8, line: 43, column: 18)
!63 = !DILocation(line: 44, column: 19, scope: !61)
!64 = !DILocation(line: 44, column: 26, scope: !61)
!65 = !DILocation(line: 44, column: 23, scope: !61)
!66 = !DILocation(line: 44, column: 13, scope: !62)
!67 = !DILocation(line: 45, column: 13, scope: !68)
!68 = distinct !DILexicalBlock(scope: !61, file: !8, line: 44, column: 31)
!69 = !DILocation(line: 45, column: 19, scope: !68)
!70 = !DILocation(line: 45, column: 24, scope: !68)
!71 = !DILocation(line: 46, column: 13, scope: !68)
!72 = !DILocation(line: 48, column: 16, scope: !62)
!73 = !DILocation(line: 48, column: 22, scope: !62)
!74 = !DILocation(line: 48, column: 14, scope: !62)
!75 = distinct !{!75, !58, !76}
!76 = !DILocation(line: 49, column: 5, scope: !40)
!77 = !DILocalVariable(name: "new_node", scope: !40, file: !8, line: 50, type: !6)
!78 = !DILocation(line: 50, column: 18, scope: !40)
!79 = !DILocation(line: 50, column: 44, scope: !40)
!80 = !DILocation(line: 50, column: 29, scope: !40)
!81 = !DILocation(line: 51, column: 21, scope: !40)
!82 = !DILocation(line: 51, column: 5, scope: !40)
!83 = !DILocation(line: 51, column: 15, scope: !40)
!84 = !DILocation(line: 51, column: 19, scope: !40)
!85 = !DILocation(line: 52, column: 5, scope: !40)
!86 = !DILocation(line: 52, column: 15, scope: !40)
!87 = !DILocation(line: 52, column: 21, scope: !40)
!88 = !DILocation(line: 53, column: 22, scope: !40)
!89 = !DILocation(line: 53, column: 28, scope: !40)
!90 = !DILocation(line: 53, column: 5, scope: !40)
!91 = !DILocation(line: 53, column: 15, scope: !40)
!92 = !DILocation(line: 53, column: 20, scope: !40)
!93 = !DILocation(line: 54, column: 16, scope: !40)
!94 = !DILocation(line: 54, column: 5, scope: !40)
!95 = !DILocation(line: 54, column: 11, scope: !40)
!96 = !DILocation(line: 54, column: 14, scope: !40)
!97 = !DILocation(line: 55, column: 1, scope: !40)
!98 = distinct !DISubprogram(name: "get", scope: !8, file: !8, line: 58, type: !99, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!99 = !DISubroutineType(types: !100)
!100 = !{!11, !14, !11, !11}
!101 = !DILocalVariable(name: "table", arg: 1, scope: !98, file: !8, line: 58, type: !14)
!102 = !DILocation(line: 58, column: 23, scope: !98)
!103 = !DILocalVariable(name: "size", arg: 2, scope: !98, file: !8, line: 58, type: !11)
!104 = !DILocation(line: 58, column: 34, scope: !98)
!105 = !DILocalVariable(name: "sum", arg: 3, scope: !98, file: !8, line: 58, type: !11)
!106 = !DILocation(line: 58, column: 44, scope: !98)
!107 = !DILocalVariable(name: "h", scope: !98, file: !8, line: 59, type: !11)
!108 = !DILocation(line: 59, column: 9, scope: !98)
!109 = !DILocation(line: 59, column: 18, scope: !98)
!110 = !DILocation(line: 59, column: 23, scope: !98)
!111 = !DILocation(line: 59, column: 13, scope: !98)
!112 = !DILocalVariable(name: "node", scope: !98, file: !8, line: 60, type: !6)
!113 = !DILocation(line: 60, column: 18, scope: !98)
!114 = !DILocation(line: 60, column: 25, scope: !98)
!115 = !DILocation(line: 60, column: 31, scope: !98)
!116 = !DILocation(line: 61, column: 5, scope: !98)
!117 = !DILocation(line: 61, column: 12, scope: !98)
!118 = !DILocation(line: 62, column: 13, scope: !119)
!119 = distinct !DILexicalBlock(scope: !120, file: !8, line: 62, column: 13)
!120 = distinct !DILexicalBlock(scope: !98, file: !8, line: 61, column: 18)
!121 = !DILocation(line: 62, column: 19, scope: !119)
!122 = !DILocation(line: 62, column: 26, scope: !119)
!123 = !DILocation(line: 62, column: 23, scope: !119)
!124 = !DILocation(line: 62, column: 13, scope: !120)
!125 = !DILocation(line: 63, column: 20, scope: !126)
!126 = distinct !DILexicalBlock(scope: !119, file: !8, line: 62, column: 31)
!127 = !DILocation(line: 63, column: 26, scope: !126)
!128 = !DILocation(line: 63, column: 13, scope: !126)
!129 = !DILocation(line: 65, column: 16, scope: !120)
!130 = !DILocation(line: 65, column: 22, scope: !120)
!131 = !DILocation(line: 65, column: 14, scope: !120)
!132 = distinct !{!132, !116, !133}
!133 = !DILocation(line: 66, column: 5, scope: !98)
!134 = !DILocation(line: 67, column: 5, scope: !98)
!135 = !DILocation(line: 68, column: 1, scope: !98)
!136 = distinct !DISubprogram(name: "free_table", scope: !8, file: !8, line: 71, type: !137, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!137 = !DISubroutineType(types: !138)
!138 = !{null, !14, !11}
!139 = !DILocalVariable(name: "table", arg: 1, scope: !136, file: !8, line: 71, type: !14)
!140 = !DILocation(line: 71, column: 31, scope: !136)
!141 = !DILocalVariable(name: "size", arg: 2, scope: !136, file: !8, line: 71, type: !11)
!142 = !DILocation(line: 71, column: 42, scope: !136)
!143 = !DILocalVariable(name: "i", scope: !144, file: !8, line: 72, type: !11)
!144 = distinct !DILexicalBlock(scope: !136, file: !8, line: 72, column: 5)
!145 = !DILocation(line: 72, column: 14, scope: !144)
!146 = !DILocation(line: 72, column: 10, scope: !144)
!147 = !DILocation(line: 72, column: 21, scope: !148)
!148 = distinct !DILexicalBlock(scope: !144, file: !8, line: 72, column: 5)
!149 = !DILocation(line: 72, column: 25, scope: !148)
!150 = !DILocation(line: 72, column: 23, scope: !148)
!151 = !DILocation(line: 72, column: 5, scope: !144)
!152 = !DILocalVariable(name: "node", scope: !153, file: !8, line: 73, type: !6)
!153 = distinct !DILexicalBlock(scope: !148, file: !8, line: 72, column: 36)
!154 = !DILocation(line: 73, column: 22, scope: !153)
!155 = !DILocation(line: 73, column: 29, scope: !153)
!156 = !DILocation(line: 73, column: 35, scope: !153)
!157 = !DILocation(line: 74, column: 9, scope: !153)
!158 = !DILocation(line: 74, column: 16, scope: !153)
!159 = !DILocalVariable(name: "tmp", scope: !160, file: !8, line: 75, type: !6)
!160 = distinct !DILexicalBlock(scope: !153, file: !8, line: 74, column: 22)
!161 = !DILocation(line: 75, column: 26, scope: !160)
!162 = !DILocation(line: 75, column: 32, scope: !160)
!163 = !DILocation(line: 76, column: 20, scope: !160)
!164 = !DILocation(line: 76, column: 26, scope: !160)
!165 = !DILocation(line: 76, column: 18, scope: !160)
!166 = !DILocation(line: 77, column: 18, scope: !160)
!167 = !DILocation(line: 77, column: 13, scope: !160)
!168 = distinct !{!168, !157, !169}
!169 = !DILocation(line: 78, column: 9, scope: !153)
!170 = !DILocation(line: 79, column: 5, scope: !153)
!171 = !DILocation(line: 72, column: 32, scope: !148)
!172 = !DILocation(line: 72, column: 5, scope: !148)
!173 = distinct !{!173, !151, !174}
!174 = !DILocation(line: 79, column: 5, scope: !144)
!175 = !DILocation(line: 80, column: 10, scope: !136)
!176 = !DILocation(line: 80, column: 5, scope: !136)
!177 = !DILocation(line: 81, column: 1, scope: !136)
!178 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 83, type: !179, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!179 = !DISubroutineType(types: !180)
!180 = !{!11, !11, !181}
!181 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !182, size: 64)
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !183, size: 64)
!183 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!184 = !DILocalVariable(name: "argc", arg: 1, scope: !178, file: !8, line: 83, type: !11)
!185 = !DILocation(line: 83, column: 14, scope: !178)
!186 = !DILocalVariable(name: "argv", arg: 2, scope: !178, file: !8, line: 83, type: !181)
!187 = !DILocation(line: 83, column: 26, scope: !178)
!188 = !DILocation(line: 84, column: 9, scope: !189)
!189 = distinct !DILexicalBlock(scope: !178, file: !8, line: 84, column: 9)
!190 = !DILocation(line: 84, column: 14, scope: !189)
!191 = !DILocation(line: 84, column: 9, scope: !178)
!192 = !DILocation(line: 85, column: 9, scope: !193)
!193 = distinct !DILexicalBlock(scope: !189, file: !8, line: 84, column: 20)
!194 = !DILocalVariable(name: "n", scope: !178, file: !8, line: 88, type: !11)
!195 = !DILocation(line: 88, column: 9, scope: !178)
!196 = !DILocation(line: 88, column: 13, scope: !178)
!197 = !DILocation(line: 88, column: 18, scope: !178)
!198 = !DILocalVariable(name: "prefix_sum", scope: !178, file: !8, line: 89, type: !11)
!199 = !DILocation(line: 89, column: 9, scope: !178)
!200 = !DILocalVariable(name: "total", scope: !178, file: !8, line: 90, type: !11)
!201 = !DILocation(line: 90, column: 9, scope: !178)
!202 = !DILocalVariable(name: "size", scope: !178, file: !8, line: 93, type: !11)
!203 = !DILocation(line: 93, column: 9, scope: !178)
!204 = !DILocation(line: 93, column: 16, scope: !178)
!205 = !DILocation(line: 93, column: 18, scope: !178)
!206 = !DILocation(line: 93, column: 22, scope: !178)
!207 = !DILocalVariable(name: "table", scope: !178, file: !8, line: 94, type: !14)
!208 = !DILocation(line: 94, column: 19, scope: !178)
!209 = !DILocation(line: 94, column: 50, scope: !178)
!210 = !DILocation(line: 94, column: 55, scope: !178)
!211 = !DILocation(line: 94, column: 43, scope: !178)
!212 = !DILocation(line: 94, column: 27, scope: !178)
!213 = !DILocalVariable(name: "i", scope: !214, file: !8, line: 95, type: !11)
!214 = distinct !DILexicalBlock(scope: !178, file: !8, line: 95, column: 5)
!215 = !DILocation(line: 95, column: 14, scope: !214)
!216 = !DILocation(line: 95, column: 10, scope: !214)
!217 = !DILocation(line: 95, column: 21, scope: !218)
!218 = distinct !DILexicalBlock(scope: !214, file: !8, line: 95, column: 5)
!219 = !DILocation(line: 95, column: 25, scope: !218)
!220 = !DILocation(line: 95, column: 23, scope: !218)
!221 = !DILocation(line: 95, column: 5, scope: !214)
!222 = !DILocation(line: 96, column: 9, scope: !223)
!223 = distinct !DILexicalBlock(scope: !218, file: !8, line: 95, column: 36)
!224 = !DILocation(line: 96, column: 15, scope: !223)
!225 = !DILocation(line: 96, column: 18, scope: !223)
!226 = !DILocation(line: 97, column: 5, scope: !223)
!227 = !DILocation(line: 95, column: 32, scope: !218)
!228 = !DILocation(line: 95, column: 5, scope: !218)
!229 = distinct !{!229, !221, !230}
!230 = !DILocation(line: 97, column: 5, scope: !214)
!231 = !DILocation(line: 100, column: 12, scope: !178)
!232 = !DILocation(line: 100, column: 19, scope: !178)
!233 = !DILocation(line: 100, column: 5, scope: !178)
!234 = !DILocalVariable(name: "i", scope: !235, file: !8, line: 102, type: !11)
!235 = distinct !DILexicalBlock(scope: !178, file: !8, line: 102, column: 5)
!236 = !DILocation(line: 102, column: 14, scope: !235)
!237 = !DILocation(line: 102, column: 10, scope: !235)
!238 = !DILocation(line: 102, column: 21, scope: !239)
!239 = distinct !DILexicalBlock(scope: !235, file: !8, line: 102, column: 5)
!240 = !DILocation(line: 102, column: 26, scope: !239)
!241 = !DILocation(line: 102, column: 23, scope: !239)
!242 = !DILocation(line: 102, column: 5, scope: !235)
!243 = !DILocalVariable(name: "value", scope: !244, file: !8, line: 103, type: !11)
!244 = distinct !DILexicalBlock(scope: !239, file: !8, line: 102, column: 34)
!245 = !DILocation(line: 103, column: 13, scope: !244)
!246 = !DILocation(line: 103, column: 26, scope: !244)
!247 = !DILocation(line: 103, column: 31, scope: !244)
!248 = !DILocation(line: 103, column: 21, scope: !244)
!249 = !DILocation(line: 104, column: 23, scope: !244)
!250 = !DILocation(line: 104, column: 20, scope: !244)
!251 = !DILocalVariable(name: "count", scope: !244, file: !8, line: 106, type: !11)
!252 = !DILocation(line: 106, column: 13, scope: !244)
!253 = !DILocation(line: 106, column: 25, scope: !244)
!254 = !DILocation(line: 106, column: 32, scope: !244)
!255 = !DILocation(line: 106, column: 38, scope: !244)
!256 = !DILocation(line: 106, column: 21, scope: !244)
!257 = !DILocation(line: 107, column: 18, scope: !244)
!258 = !DILocation(line: 107, column: 15, scope: !244)
!259 = !DILocation(line: 108, column: 16, scope: !244)
!260 = !DILocation(line: 108, column: 23, scope: !244)
!261 = !DILocation(line: 108, column: 29, scope: !244)
!262 = !DILocation(line: 108, column: 9, scope: !244)
!263 = !DILocation(line: 109, column: 5, scope: !244)
!264 = !DILocation(line: 102, column: 30, scope: !239)
!265 = !DILocation(line: 102, column: 5, scope: !239)
!266 = distinct !{!266, !242, !267}
!267 = !DILocation(line: 109, column: 5, scope: !235)
!268 = !DILocation(line: 111, column: 14, scope: !178)
!269 = !DILocation(line: 111, column: 12, scope: !178)
!270 = !DILocation(line: 113, column: 16, scope: !178)
!271 = !DILocation(line: 113, column: 23, scope: !178)
!272 = !DILocation(line: 113, column: 5, scope: !178)
!273 = !DILocation(line: 115, column: 5, scope: !178)
!274 = !DILocation(line: 117, column: 5, scope: !178)
!275 = !DILocation(line: 118, column: 1, scope: !178)

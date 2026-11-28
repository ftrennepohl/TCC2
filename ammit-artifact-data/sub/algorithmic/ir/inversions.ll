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
  %2 = sub i32 0, 1
  %3 = sub i32 %1, %2
  %add = add nsw i32 %1, 1, !dbg !34
  store i32 %3, i32* %j, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %k, metadata !35, metadata !DIExpression()), !dbg !36
  %4 = load i32, i32* %left.addr, align 4, !dbg !37
  store i32 %4, i32* %k, align 4, !dbg !36
  call void @llvm.dbg.declare(metadata i64* %inv_count, metadata !38, metadata !DIExpression()), !dbg !39
  store i64 0, i64* %inv_count, align 8, !dbg !39
  br label %while.cond, !dbg !40

while.cond:                                       ; preds = %if.end, %entry
  %5 = load i32, i32* %i, align 4, !dbg !41
  %6 = load i32, i32* %mid.addr, align 4, !dbg !42
  %cmp = icmp sle i32 %5, %6, !dbg !43
  br i1 %cmp, label %land.rhs, label %land.end, !dbg !44

land.rhs:                                         ; preds = %while.cond
  %7 = load i32, i32* %j, align 4, !dbg !45
  %8 = load i32, i32* %right.addr, align 4, !dbg !46
  %cmp1 = icmp sle i32 %7, %8, !dbg !47
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %9 = phi i1 [ false, %while.cond ], [ %cmp1, %land.rhs ], !dbg !48
  br i1 %9, label %while.body, label %while.end, !dbg !40

while.body:                                       ; preds = %land.end
  %10 = load i32*, i32** %arr.addr, align 8, !dbg !49
  %11 = load i32, i32* %i, align 4, !dbg !52
  %idxprom = sext i32 %11 to i64, !dbg !49
  %arrayidx = getelementptr inbounds i32, i32* %10, i64 %idxprom, !dbg !49
  %12 = load i32, i32* %arrayidx, align 4, !dbg !49
  %13 = load i32*, i32** %arr.addr, align 8, !dbg !53
  %14 = load i32, i32* %j, align 4, !dbg !54
  %idxprom2 = sext i32 %14 to i64, !dbg !53
  %arrayidx3 = getelementptr inbounds i32, i32* %13, i64 %idxprom2, !dbg !53
  %15 = load i32, i32* %arrayidx3, align 4, !dbg !53
  %cmp4 = icmp sle i32 %12, %15, !dbg !55
  br i1 %cmp4, label %if.then, label %if.else, !dbg !56

if.then:                                          ; preds = %while.body
  %16 = load i32*, i32** %arr.addr, align 8, !dbg !57
  %17 = load i32, i32* %i, align 4, !dbg !59
  %18 = sub i32 0, 1
  %19 = sub i32 %17, %18
  %inc = add nsw i32 %17, 1, !dbg !59
  store i32 %19, i32* %i, align 4, !dbg !59
  %idxprom5 = sext i32 %17 to i64, !dbg !57
  %arrayidx6 = getelementptr inbounds i32, i32* %16, i64 %idxprom5, !dbg !57
  %20 = load i32, i32* %arrayidx6, align 4, !dbg !57
  %21 = load i32*, i32** %temp.addr, align 8, !dbg !60
  %22 = load i32, i32* %k, align 4, !dbg !61
  %23 = sub i32 %22, 1220563179
  %24 = add i32 %23, 1
  %25 = add i32 %24, 1220563179
  %inc7 = add nsw i32 %22, 1, !dbg !61
  store i32 %25, i32* %k, align 4, !dbg !61
  %idxprom8 = sext i32 %22 to i64, !dbg !60
  %arrayidx9 = getelementptr inbounds i32, i32* %21, i64 %idxprom8, !dbg !60
  store i32 %20, i32* %arrayidx9, align 4, !dbg !62
  br label %if.end, !dbg !63

if.else:                                          ; preds = %while.body
  %26 = load i32*, i32** %arr.addr, align 8, !dbg !64
  %27 = load i32, i32* %j, align 4, !dbg !66
  %28 = sub i32 0, 1
  %29 = sub i32 %27, %28
  %inc10 = add nsw i32 %27, 1, !dbg !66
  store i32 %29, i32* %j, align 4, !dbg !66
  %idxprom11 = sext i32 %27 to i64, !dbg !64
  %arrayidx12 = getelementptr inbounds i32, i32* %26, i64 %idxprom11, !dbg !64
  %30 = load i32, i32* %arrayidx12, align 4, !dbg !64
  %31 = load i32*, i32** %temp.addr, align 8, !dbg !67
  %32 = load i32, i32* %k, align 4, !dbg !68
  %33 = sub i32 0, %32
  %34 = sub i32 0, 1
  %35 = add i32 %33, %34
  %36 = sub i32 0, %35
  %inc13 = add nsw i32 %32, 1, !dbg !68
  store i32 %36, i32* %k, align 4, !dbg !68
  %idxprom14 = sext i32 %32 to i64, !dbg !67
  %arrayidx15 = getelementptr inbounds i32, i32* %31, i64 %idxprom14, !dbg !67
  store i32 %30, i32* %arrayidx15, align 4, !dbg !69
  %37 = load i32, i32* %mid.addr, align 4, !dbg !70
  %38 = load i32, i32* %i, align 4, !dbg !71
  %39 = sub i32 0, %38
  %40 = add i32 %37, %39
  %sub = sub nsw i32 %37, %38, !dbg !72
  %41 = add i32 %40, -718200428
  %42 = add i32 %41, 1
  %43 = sub i32 %42, -718200428
  %add16 = add nsw i32 %40, 1, !dbg !73
  %conv = sext i32 %43 to i64, !dbg !74
  %44 = load i64, i64* %inv_count, align 8, !dbg !75
  %45 = sub i64 %44, -2939874434863361506
  %46 = add i64 %45, %conv
  %47 = add i64 %46, -2939874434863361506
  %add17 = add nsw i64 %44, %conv, !dbg !75
  store i64 %47, i64* %inv_count, align 8, !dbg !75
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond, !dbg !40, !llvm.loop !76

while.end:                                        ; preds = %land.end
  br label %while.cond18, !dbg !78

while.cond18:                                     ; preds = %while.body21, %while.end
  %48 = load i32, i32* %i, align 4, !dbg !79
  %49 = load i32, i32* %mid.addr, align 4, !dbg !80
  %cmp19 = icmp sle i32 %48, %49, !dbg !81
  br i1 %cmp19, label %while.body21, label %while.end28, !dbg !78

while.body21:                                     ; preds = %while.cond18
  %50 = load i32*, i32** %arr.addr, align 8, !dbg !82
  %51 = load i32, i32* %i, align 4, !dbg !84
  %52 = sub i32 0, 1
  %53 = sub i32 %51, %52
  %inc22 = add nsw i32 %51, 1, !dbg !84
  store i32 %53, i32* %i, align 4, !dbg !84
  %idxprom23 = sext i32 %51 to i64, !dbg !82
  %arrayidx24 = getelementptr inbounds i32, i32* %50, i64 %idxprom23, !dbg !82
  %54 = load i32, i32* %arrayidx24, align 4, !dbg !82
  %55 = load i32*, i32** %temp.addr, align 8, !dbg !85
  %56 = load i32, i32* %k, align 4, !dbg !86
  %57 = add i32 %56, 1918141009
  %58 = add i32 %57, 1
  %59 = sub i32 %58, 1918141009
  %inc25 = add nsw i32 %56, 1, !dbg !86
  store i32 %59, i32* %k, align 4, !dbg !86
  %idxprom26 = sext i32 %56 to i64, !dbg !85
  %arrayidx27 = getelementptr inbounds i32, i32* %55, i64 %idxprom26, !dbg !85
  store i32 %54, i32* %arrayidx27, align 4, !dbg !87
  br label %while.cond18, !dbg !78, !llvm.loop !88

while.end28:                                      ; preds = %while.cond18
  br label %while.cond29, !dbg !90

while.cond29:                                     ; preds = %while.body32, %while.end28
  %60 = load i32, i32* %j, align 4, !dbg !91
  %61 = load i32, i32* %right.addr, align 4, !dbg !92
  %cmp30 = icmp sle i32 %60, %61, !dbg !93
  br i1 %cmp30, label %while.body32, label %while.end39, !dbg !90

while.body32:                                     ; preds = %while.cond29
  %62 = load i32*, i32** %arr.addr, align 8, !dbg !94
  %63 = load i32, i32* %j, align 4, !dbg !96
  %64 = sub i32 %63, -1657012805
  %65 = add i32 %64, 1
  %66 = add i32 %65, -1657012805
  %inc33 = add nsw i32 %63, 1, !dbg !96
  store i32 %66, i32* %j, align 4, !dbg !96
  %idxprom34 = sext i32 %63 to i64, !dbg !94
  %arrayidx35 = getelementptr inbounds i32, i32* %62, i64 %idxprom34, !dbg !94
  %67 = load i32, i32* %arrayidx35, align 4, !dbg !94
  %68 = load i32*, i32** %temp.addr, align 8, !dbg !97
  %69 = load i32, i32* %k, align 4, !dbg !98
  %70 = sub i32 %69, 249781910
  %71 = add i32 %70, 1
  %72 = add i32 %71, 249781910
  %inc36 = add nsw i32 %69, 1, !dbg !98
  store i32 %72, i32* %k, align 4, !dbg !98
  %idxprom37 = sext i32 %69 to i64, !dbg !97
  %arrayidx38 = getelementptr inbounds i32, i32* %68, i64 %idxprom37, !dbg !97
  store i32 %67, i32* %arrayidx38, align 4, !dbg !99
  br label %while.cond29, !dbg !90, !llvm.loop !100

while.end39:                                      ; preds = %while.cond29
  %73 = load i32, i32* %left.addr, align 4, !dbg !102
  store i32 %73, i32* %i, align 4, !dbg !104
  br label %for.cond, !dbg !105

for.cond:                                         ; preds = %for.inc, %while.end39
  %74 = load i32, i32* %i, align 4, !dbg !106
  %75 = load i32, i32* %right.addr, align 4, !dbg !108
  %cmp40 = icmp sle i32 %74, %75, !dbg !109
  br i1 %cmp40, label %for.body, label %for.end, !dbg !110

for.body:                                         ; preds = %for.cond
  %76 = load i32*, i32** %temp.addr, align 8, !dbg !111
  %77 = load i32, i32* %i, align 4, !dbg !113
  %idxprom42 = sext i32 %77 to i64, !dbg !111
  %arrayidx43 = getelementptr inbounds i32, i32* %76, i64 %idxprom42, !dbg !111
  %78 = load i32, i32* %arrayidx43, align 4, !dbg !111
  %79 = load i32*, i32** %arr.addr, align 8, !dbg !114
  %80 = load i32, i32* %i, align 4, !dbg !115
  %idxprom44 = sext i32 %80 to i64, !dbg !114
  %arrayidx45 = getelementptr inbounds i32, i32* %79, i64 %idxprom44, !dbg !114
  store i32 %78, i32* %arrayidx45, align 4, !dbg !116
  br label %for.inc, !dbg !117

for.inc:                                          ; preds = %for.body
  %81 = load i32, i32* %i, align 4, !dbg !118
  %82 = sub i32 0, 1
  %83 = sub i32 %81, %82
  %inc46 = add nsw i32 %81, 1, !dbg !118
  store i32 %83, i32* %i, align 4, !dbg !118
  br label %for.cond, !dbg !119, !llvm.loop !120

for.end:                                          ; preds = %for.cond
  %84 = load i64, i64* %inv_count, align 8, !dbg !122
  ret i64 %84, !dbg !123
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i64 @merge_sort_and_count(i32* %arr, i32* %temp, i32 %left, i32 %right) #0 !dbg !124 {
entry:
  %arr.addr = alloca i32*, align 8
  %temp.addr = alloca i32*, align 8
  %left.addr = alloca i32, align 4
  %right.addr = alloca i32, align 4
  %inv_count = alloca i64, align 8
  %mid = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !127, metadata !DIExpression()), !dbg !128
  store i32* %temp, i32** %temp.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %temp.addr, metadata !129, metadata !DIExpression()), !dbg !130
  store i32 %left, i32* %left.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %left.addr, metadata !131, metadata !DIExpression()), !dbg !132
  store i32 %right, i32* %right.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %right.addr, metadata !133, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.declare(metadata i64* %inv_count, metadata !135, metadata !DIExpression()), !dbg !136
  store i64 0, i64* %inv_count, align 8, !dbg !136
  %0 = load i32, i32* %left.addr, align 4, !dbg !137
  %1 = load i32, i32* %right.addr, align 4, !dbg !139
  %cmp = icmp slt i32 %0, %1, !dbg !140
  br i1 %cmp, label %if.then, label %if.end, !dbg !141

if.then:                                          ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %mid, metadata !142, metadata !DIExpression()), !dbg !144
  %2 = load i32, i32* %left.addr, align 4, !dbg !145
  %3 = load i32, i32* %right.addr, align 4, !dbg !146
  %4 = add i32 %2, 1226962942
  %5 = add i32 %4, %3
  %6 = sub i32 %5, 1226962942
  %add = add nsw i32 %2, %3, !dbg !147
  %div = sdiv i32 %6, 2, !dbg !148
  store i32 %div, i32* %mid, align 4, !dbg !144
  %7 = load i32*, i32** %arr.addr, align 8, !dbg !149
  %8 = load i32*, i32** %temp.addr, align 8, !dbg !150
  %9 = load i32, i32* %left.addr, align 4, !dbg !151
  %10 = load i32, i32* %mid, align 4, !dbg !152
  %call = call i64 @merge_sort_and_count(i32* %7, i32* %8, i32 %9, i32 %10), !dbg !153
  %11 = load i64, i64* %inv_count, align 8, !dbg !154
  %12 = sub i64 %11, 8061519403639859286
  %13 = add i64 %12, %call
  %14 = add i64 %13, 8061519403639859286
  %add1 = add nsw i64 %11, %call, !dbg !154
  store i64 %14, i64* %inv_count, align 8, !dbg !154
  %15 = load i32*, i32** %arr.addr, align 8, !dbg !155
  %16 = load i32*, i32** %temp.addr, align 8, !dbg !156
  %17 = load i32, i32* %mid, align 4, !dbg !157
  %18 = sub i32 0, %17
  %19 = sub i32 0, 1
  %20 = add i32 %18, %19
  %21 = sub i32 0, %20
  %add2 = add nsw i32 %17, 1, !dbg !158
  %22 = load i32, i32* %right.addr, align 4, !dbg !159
  %call3 = call i64 @merge_sort_and_count(i32* %15, i32* %16, i32 %21, i32 %22), !dbg !160
  %23 = load i64, i64* %inv_count, align 8, !dbg !161
  %24 = add i64 %23, 4286391899525171413
  %25 = add i64 %24, %call3
  %26 = sub i64 %25, 4286391899525171413
  %add4 = add nsw i64 %23, %call3, !dbg !161
  store i64 %26, i64* %inv_count, align 8, !dbg !161
  %27 = load i32*, i32** %arr.addr, align 8, !dbg !162
  %28 = load i32*, i32** %temp.addr, align 8, !dbg !163
  %29 = load i32, i32* %left.addr, align 4, !dbg !164
  %30 = load i32, i32* %mid, align 4, !dbg !165
  %31 = load i32, i32* %right.addr, align 4, !dbg !166
  %call5 = call i64 @merge_and_count(i32* %27, i32* %28, i32 %29, i32 %30, i32 %31), !dbg !167
  %32 = load i64, i64* %inv_count, align 8, !dbg !168
  %33 = add i64 %32, -6633737144605536595
  %34 = add i64 %33, %call5
  %35 = sub i64 %34, -6633737144605536595
  %add6 = add nsw i64 %32, %call5, !dbg !168
  store i64 %35, i64* %inv_count, align 8, !dbg !168
  br label %if.end, !dbg !169

if.end:                                           ; preds = %if.then, %entry
  %36 = load i64, i64* %inv_count, align 8, !dbg !170
  ret i64 %36, !dbg !171
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !172 {
entry:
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
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !178, metadata !DIExpression()), !dbg !179
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !180, metadata !DIExpression()), !dbg !181
  %0 = load i32, i32* %argc.addr, align 4, !dbg !182
  %cmp = icmp sle i32 %0, 1, !dbg !184
  br i1 %cmp, label %if.then, label %if.end, !dbg !185

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !186
  br label %return, !dbg !186

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !188, metadata !DIExpression()), !dbg !189
  %1 = load i32, i32* %argc.addr, align 4, !dbg !190
  %2 = add i32 %1, 667164777
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, 667164777
  %sub = sub nsw i32 %1, 1, !dbg !191
  store i32 %4, i32* %n, align 4, !dbg !189
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !192, metadata !DIExpression()), !dbg !193
  %5 = load i32, i32* %n, align 4, !dbg !194
  %conv = sext i32 %5 to i64, !dbg !194
  %mul = mul i64 %conv, 4, !dbg !195
  %call = call i8* @malloc(i64 %mul), !dbg !196
  %6 = bitcast i8* %call to i32*, !dbg !197
  store i32* %6, i32** %arr, align 8, !dbg !193
  call void @llvm.dbg.declare(metadata i32** %temp, metadata !198, metadata !DIExpression()), !dbg !199
  %7 = load i32, i32* %n, align 4, !dbg !200
  %conv1 = sext i32 %7 to i64, !dbg !200
  %mul2 = mul i64 %conv1, 4, !dbg !201
  %call3 = call i8* @malloc(i64 %mul2), !dbg !202
  %8 = bitcast i8* %call3 to i32*, !dbg !203
  store i32* %8, i32** %temp, align 8, !dbg !199
  %9 = load i32*, i32** %arr, align 8, !dbg !204
  %tobool = icmp ne i32* %9, null, !dbg !204
  br i1 %tobool, label %lor.lhs.false, label %if.then5, !dbg !206

lor.lhs.false:                                    ; preds = %if.end
  %10 = load i32*, i32** %temp, align 8, !dbg !207
  %tobool4 = icmp ne i32* %10, null, !dbg !207
  br i1 %tobool4, label %if.end6, label %if.then5, !dbg !208

if.then5:                                         ; preds = %lor.lhs.false, %if.end
  store i32 1, i32* %retval, align 4, !dbg !209
  br label %return, !dbg !209

if.end6:                                          ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i32* %i, metadata !211, metadata !DIExpression()), !dbg !213
  store i32 0, i32* %i, align 4, !dbg !213
  br label %for.cond, !dbg !214

for.cond:                                         ; preds = %for.inc, %if.end6
  %11 = load i32, i32* %i, align 4, !dbg !215
  %12 = load i32, i32* %n, align 4, !dbg !217
  %cmp7 = icmp slt i32 %11, %12, !dbg !218
  br i1 %cmp7, label %for.body, label %for.end, !dbg !219

for.body:                                         ; preds = %for.cond
  %13 = load i8**, i8*** %argv.addr, align 8, !dbg !220
  %14 = load i32, i32* %i, align 4, !dbg !222
  %15 = sub i32 %14, 1937448553
  %16 = add i32 %15, 1
  %17 = add i32 %16, 1937448553
  %add = add nsw i32 %14, 1, !dbg !223
  %idxprom = sext i32 %17 to i64, !dbg !220
  %arrayidx = getelementptr inbounds i8*, i8** %13, i64 %idxprom, !dbg !220
  %18 = load i8*, i8** %arrayidx, align 8, !dbg !220
  %call9 = call i32 @atoi(i8* %18), !dbg !224
  %19 = load i32*, i32** %arr, align 8, !dbg !225
  %20 = load i32, i32* %i, align 4, !dbg !226
  %idxprom10 = sext i32 %20 to i64, !dbg !225
  %arrayidx11 = getelementptr inbounds i32, i32* %19, i64 %idxprom10, !dbg !225
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !227
  br label %for.inc, !dbg !228

for.inc:                                          ; preds = %for.body
  %21 = load i32, i32* %i, align 4, !dbg !229
  %22 = sub i32 0, %21
  %23 = sub i32 0, 1
  %24 = add i32 %22, %23
  %25 = sub i32 0, %24
  %inc = add nsw i32 %21, 1, !dbg !229
  store i32 %25, i32* %i, align 4, !dbg !229
  br label %for.cond, !dbg !230, !llvm.loop !231

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i64* %inv_count, metadata !233, metadata !DIExpression()), !dbg !234
  %26 = load i32*, i32** %arr, align 8, !dbg !235
  %27 = load i32*, i32** %temp, align 8, !dbg !236
  %28 = load i32, i32* %n, align 4, !dbg !237
  %29 = sub i32 %28, 1362202980
  %30 = sub i32 %29, 1
  %31 = add i32 %30, 1362202980
  %sub12 = sub nsw i32 %28, 1, !dbg !238
  %call13 = call i64 @merge_sort_and_count(i32* %26, i32* %27, i32 0, i32 %31), !dbg !239
  store i64 %call13, i64* %inv_count, align 8, !dbg !234
  %32 = load i64, i64* %inv_count, align 8, !dbg !240
  %conv14 = trunc i64 %32 to i32, !dbg !241
  store i32 %conv14, i32* @result, align 4, !dbg !242
  %33 = load i32*, i32** %arr, align 8, !dbg !243
  %34 = bitcast i32* %33 to i8*, !dbg !243
  call void @free(i8* %34), !dbg !244
  %35 = load i32*, i32** %temp, align 8, !dbg !245
  %36 = bitcast i32* %35 to i8*, !dbg !245
  call void @free(i8* %36), !dbg !246
  %call15 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !247
  store i32 0, i32* %retval, align 4, !dbg !248
  br label %return, !dbg !248

return:                                           ; preds = %for.end, %if.then5, %if.then
  %37 = load i32, i32* %retval, align 4, !dbg !249
  ret i32 %37, !dbg !249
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
!40 = !DILocation(line: 33, column: 5, scope: !14)
!41 = !DILocation(line: 33, column: 12, scope: !14)
!42 = !DILocation(line: 33, column: 17, scope: !14)
!43 = !DILocation(line: 33, column: 14, scope: !14)
!44 = !DILocation(line: 33, column: 21, scope: !14)
!45 = !DILocation(line: 33, column: 24, scope: !14)
!46 = !DILocation(line: 33, column: 29, scope: !14)
!47 = !DILocation(line: 33, column: 26, scope: !14)
!48 = !DILocation(line: 0, scope: !14)
!49 = !DILocation(line: 34, column: 13, scope: !50)
!50 = distinct !DILexicalBlock(scope: !51, file: !9, line: 34, column: 13)
!51 = distinct !DILexicalBlock(scope: !14, file: !9, line: 33, column: 36)
!52 = !DILocation(line: 34, column: 17, scope: !50)
!53 = !DILocation(line: 34, column: 23, scope: !50)
!54 = !DILocation(line: 34, column: 27, scope: !50)
!55 = !DILocation(line: 34, column: 20, scope: !50)
!56 = !DILocation(line: 34, column: 13, scope: !51)
!57 = !DILocation(line: 35, column: 25, scope: !58)
!58 = distinct !DILexicalBlock(scope: !50, file: !9, line: 34, column: 31)
!59 = !DILocation(line: 35, column: 30, scope: !58)
!60 = !DILocation(line: 35, column: 13, scope: !58)
!61 = !DILocation(line: 35, column: 19, scope: !58)
!62 = !DILocation(line: 35, column: 23, scope: !58)
!63 = !DILocation(line: 36, column: 9, scope: !58)
!64 = !DILocation(line: 37, column: 25, scope: !65)
!65 = distinct !DILexicalBlock(scope: !50, file: !9, line: 36, column: 16)
!66 = !DILocation(line: 37, column: 30, scope: !65)
!67 = !DILocation(line: 37, column: 13, scope: !65)
!68 = !DILocation(line: 37, column: 19, scope: !65)
!69 = !DILocation(line: 37, column: 23, scope: !65)
!70 = !DILocation(line: 38, column: 27, scope: !65)
!71 = !DILocation(line: 38, column: 33, scope: !65)
!72 = !DILocation(line: 38, column: 31, scope: !65)
!73 = !DILocation(line: 38, column: 35, scope: !65)
!74 = !DILocation(line: 38, column: 26, scope: !65)
!75 = !DILocation(line: 38, column: 23, scope: !65)
!76 = distinct !{!76, !40, !77}
!77 = !DILocation(line: 40, column: 5, scope: !14)
!78 = !DILocation(line: 42, column: 5, scope: !14)
!79 = !DILocation(line: 42, column: 12, scope: !14)
!80 = !DILocation(line: 42, column: 17, scope: !14)
!81 = !DILocation(line: 42, column: 14, scope: !14)
!82 = !DILocation(line: 43, column: 21, scope: !83)
!83 = distinct !DILexicalBlock(scope: !14, file: !9, line: 42, column: 22)
!84 = !DILocation(line: 43, column: 26, scope: !83)
!85 = !DILocation(line: 43, column: 9, scope: !83)
!86 = !DILocation(line: 43, column: 15, scope: !83)
!87 = !DILocation(line: 43, column: 19, scope: !83)
!88 = distinct !{!88, !78, !89}
!89 = !DILocation(line: 44, column: 5, scope: !14)
!90 = !DILocation(line: 45, column: 5, scope: !14)
!91 = !DILocation(line: 45, column: 12, scope: !14)
!92 = !DILocation(line: 45, column: 17, scope: !14)
!93 = !DILocation(line: 45, column: 14, scope: !14)
!94 = !DILocation(line: 46, column: 21, scope: !95)
!95 = distinct !DILexicalBlock(scope: !14, file: !9, line: 45, column: 24)
!96 = !DILocation(line: 46, column: 26, scope: !95)
!97 = !DILocation(line: 46, column: 9, scope: !95)
!98 = !DILocation(line: 46, column: 15, scope: !95)
!99 = !DILocation(line: 46, column: 19, scope: !95)
!100 = distinct !{!100, !90, !101}
!101 = !DILocation(line: 47, column: 5, scope: !14)
!102 = !DILocation(line: 49, column: 14, scope: !103)
!103 = distinct !DILexicalBlock(scope: !14, file: !9, line: 49, column: 5)
!104 = !DILocation(line: 49, column: 12, scope: !103)
!105 = !DILocation(line: 49, column: 10, scope: !103)
!106 = !DILocation(line: 49, column: 20, scope: !107)
!107 = distinct !DILexicalBlock(scope: !103, file: !9, line: 49, column: 5)
!108 = !DILocation(line: 49, column: 25, scope: !107)
!109 = !DILocation(line: 49, column: 22, scope: !107)
!110 = !DILocation(line: 49, column: 5, scope: !103)
!111 = !DILocation(line: 50, column: 18, scope: !112)
!112 = distinct !DILexicalBlock(scope: !107, file: !9, line: 49, column: 37)
!113 = !DILocation(line: 50, column: 23, scope: !112)
!114 = !DILocation(line: 50, column: 9, scope: !112)
!115 = !DILocation(line: 50, column: 13, scope: !112)
!116 = !DILocation(line: 50, column: 16, scope: !112)
!117 = !DILocation(line: 51, column: 5, scope: !112)
!118 = !DILocation(line: 49, column: 33, scope: !107)
!119 = !DILocation(line: 49, column: 5, scope: !107)
!120 = distinct !{!120, !110, !121}
!121 = !DILocation(line: 51, column: 5, scope: !103)
!122 = !DILocation(line: 53, column: 12, scope: !14)
!123 = !DILocation(line: 53, column: 5, scope: !14)
!124 = distinct !DISubprogram(name: "merge_sort_and_count", scope: !9, file: !9, line: 56, type: !125, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!125 = !DISubroutineType(types: !126)
!126 = !{!17, !6, !6, !7, !7}
!127 = !DILocalVariable(name: "arr", arg: 1, scope: !124, file: !9, line: 56, type: !6)
!128 = !DILocation(line: 56, column: 31, scope: !124)
!129 = !DILocalVariable(name: "temp", arg: 2, scope: !124, file: !9, line: 56, type: !6)
!130 = !DILocation(line: 56, column: 42, scope: !124)
!131 = !DILocalVariable(name: "left", arg: 3, scope: !124, file: !9, line: 56, type: !7)
!132 = !DILocation(line: 56, column: 54, scope: !124)
!133 = !DILocalVariable(name: "right", arg: 4, scope: !124, file: !9, line: 56, type: !7)
!134 = !DILocation(line: 56, column: 64, scope: !124)
!135 = !DILocalVariable(name: "inv_count", scope: !124, file: !9, line: 57, type: !17)
!136 = !DILocation(line: 57, column: 10, scope: !124)
!137 = !DILocation(line: 58, column: 9, scope: !138)
!138 = distinct !DILexicalBlock(scope: !124, file: !9, line: 58, column: 9)
!139 = !DILocation(line: 58, column: 16, scope: !138)
!140 = !DILocation(line: 58, column: 14, scope: !138)
!141 = !DILocation(line: 58, column: 9, scope: !124)
!142 = !DILocalVariable(name: "mid", scope: !143, file: !9, line: 59, type: !7)
!143 = distinct !DILexicalBlock(scope: !138, file: !9, line: 58, column: 23)
!144 = !DILocation(line: 59, column: 13, scope: !143)
!145 = !DILocation(line: 59, column: 20, scope: !143)
!146 = !DILocation(line: 59, column: 27, scope: !143)
!147 = !DILocation(line: 59, column: 25, scope: !143)
!148 = !DILocation(line: 59, column: 34, scope: !143)
!149 = !DILocation(line: 61, column: 43, scope: !143)
!150 = !DILocation(line: 61, column: 48, scope: !143)
!151 = !DILocation(line: 61, column: 54, scope: !143)
!152 = !DILocation(line: 61, column: 60, scope: !143)
!153 = !DILocation(line: 61, column: 22, scope: !143)
!154 = !DILocation(line: 61, column: 19, scope: !143)
!155 = !DILocation(line: 62, column: 43, scope: !143)
!156 = !DILocation(line: 62, column: 48, scope: !143)
!157 = !DILocation(line: 62, column: 54, scope: !143)
!158 = !DILocation(line: 62, column: 58, scope: !143)
!159 = !DILocation(line: 62, column: 63, scope: !143)
!160 = !DILocation(line: 62, column: 22, scope: !143)
!161 = !DILocation(line: 62, column: 19, scope: !143)
!162 = !DILocation(line: 63, column: 38, scope: !143)
!163 = !DILocation(line: 63, column: 43, scope: !143)
!164 = !DILocation(line: 63, column: 49, scope: !143)
!165 = !DILocation(line: 63, column: 55, scope: !143)
!166 = !DILocation(line: 63, column: 60, scope: !143)
!167 = !DILocation(line: 63, column: 22, scope: !143)
!168 = !DILocation(line: 63, column: 19, scope: !143)
!169 = !DILocation(line: 64, column: 5, scope: !143)
!170 = !DILocation(line: 65, column: 12, scope: !124)
!171 = !DILocation(line: 65, column: 5, scope: !124)
!172 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 68, type: !173, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!173 = !DISubroutineType(types: !174)
!174 = !{!7, !7, !175}
!175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !176, size: 64)
!176 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !177, size: 64)
!177 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!178 = !DILocalVariable(name: "argc", arg: 1, scope: !172, file: !9, line: 68, type: !7)
!179 = !DILocation(line: 68, column: 14, scope: !172)
!180 = !DILocalVariable(name: "argv", arg: 2, scope: !172, file: !9, line: 68, type: !175)
!181 = !DILocation(line: 68, column: 26, scope: !172)
!182 = !DILocation(line: 69, column: 9, scope: !183)
!183 = distinct !DILexicalBlock(scope: !172, file: !9, line: 69, column: 9)
!184 = !DILocation(line: 69, column: 14, scope: !183)
!185 = !DILocation(line: 69, column: 9, scope: !172)
!186 = !DILocation(line: 70, column: 9, scope: !187)
!187 = distinct !DILexicalBlock(scope: !183, file: !9, line: 69, column: 20)
!188 = !DILocalVariable(name: "n", scope: !172, file: !9, line: 73, type: !7)
!189 = !DILocation(line: 73, column: 9, scope: !172)
!190 = !DILocation(line: 73, column: 13, scope: !172)
!191 = !DILocation(line: 73, column: 18, scope: !172)
!192 = !DILocalVariable(name: "arr", scope: !172, file: !9, line: 74, type: !6)
!193 = !DILocation(line: 74, column: 10, scope: !172)
!194 = !DILocation(line: 74, column: 30, scope: !172)
!195 = !DILocation(line: 74, column: 32, scope: !172)
!196 = !DILocation(line: 74, column: 23, scope: !172)
!197 = !DILocation(line: 74, column: 16, scope: !172)
!198 = !DILocalVariable(name: "temp", scope: !172, file: !9, line: 75, type: !6)
!199 = !DILocation(line: 75, column: 10, scope: !172)
!200 = !DILocation(line: 75, column: 31, scope: !172)
!201 = !DILocation(line: 75, column: 33, scope: !172)
!202 = !DILocation(line: 75, column: 24, scope: !172)
!203 = !DILocation(line: 75, column: 17, scope: !172)
!204 = !DILocation(line: 76, column: 10, scope: !205)
!205 = distinct !DILexicalBlock(scope: !172, file: !9, line: 76, column: 9)
!206 = !DILocation(line: 76, column: 14, scope: !205)
!207 = !DILocation(line: 76, column: 18, scope: !205)
!208 = !DILocation(line: 76, column: 9, scope: !172)
!209 = !DILocation(line: 77, column: 9, scope: !210)
!210 = distinct !DILexicalBlock(scope: !205, file: !9, line: 76, column: 24)
!211 = !DILocalVariable(name: "i", scope: !212, file: !9, line: 80, type: !7)
!212 = distinct !DILexicalBlock(scope: !172, file: !9, line: 80, column: 5)
!213 = !DILocation(line: 80, column: 14, scope: !212)
!214 = !DILocation(line: 80, column: 10, scope: !212)
!215 = !DILocation(line: 80, column: 21, scope: !216)
!216 = distinct !DILexicalBlock(scope: !212, file: !9, line: 80, column: 5)
!217 = !DILocation(line: 80, column: 25, scope: !216)
!218 = !DILocation(line: 80, column: 23, scope: !216)
!219 = !DILocation(line: 80, column: 5, scope: !212)
!220 = !DILocation(line: 81, column: 23, scope: !221)
!221 = distinct !DILexicalBlock(scope: !216, file: !9, line: 80, column: 33)
!222 = !DILocation(line: 81, column: 28, scope: !221)
!223 = !DILocation(line: 81, column: 30, scope: !221)
!224 = !DILocation(line: 81, column: 18, scope: !221)
!225 = !DILocation(line: 81, column: 9, scope: !221)
!226 = !DILocation(line: 81, column: 13, scope: !221)
!227 = !DILocation(line: 81, column: 16, scope: !221)
!228 = !DILocation(line: 82, column: 5, scope: !221)
!229 = !DILocation(line: 80, column: 28, scope: !216)
!230 = !DILocation(line: 80, column: 5, scope: !216)
!231 = distinct !{!231, !219, !232}
!232 = !DILocation(line: 82, column: 5, scope: !212)
!233 = !DILocalVariable(name: "inv_count", scope: !172, file: !9, line: 84, type: !17)
!234 = !DILocation(line: 84, column: 10, scope: !172)
!235 = !DILocation(line: 84, column: 43, scope: !172)
!236 = !DILocation(line: 84, column: 48, scope: !172)
!237 = !DILocation(line: 84, column: 57, scope: !172)
!238 = !DILocation(line: 84, column: 59, scope: !172)
!239 = !DILocation(line: 84, column: 22, scope: !172)
!240 = !DILocation(line: 86, column: 19, scope: !172)
!241 = !DILocation(line: 86, column: 14, scope: !172)
!242 = !DILocation(line: 86, column: 12, scope: !172)
!243 = !DILocation(line: 88, column: 10, scope: !172)
!244 = !DILocation(line: 88, column: 5, scope: !172)
!245 = !DILocation(line: 89, column: 10, scope: !172)
!246 = !DILocation(line: 89, column: 5, scope: !172)
!247 = !DILocation(line: 91, column: 5, scope: !172)
!248 = !DILocation(line: 92, column: 5, scope: !172)
!249 = !DILocation(line: 93, column: 1, scope: !172)

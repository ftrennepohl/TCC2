; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/stooge_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/stooge_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0
@x.3 = common global i32 0
@y.4 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !15 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %t = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !20, metadata !DIExpression()), !dbg !21
  call void @llvm.dbg.declare(metadata i32* %t, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32*, i32** %a.addr, align 8, !dbg !24
  %1 = load i32, i32* %0, align 4, !dbg !25
  store i32 %1, i32* %t, align 4, !dbg !23
  %2 = load i32*, i32** %b.addr, align 8, !dbg !26
  %3 = load i32, i32* %2, align 4, !dbg !27
  %4 = load i32*, i32** %a.addr, align 8, !dbg !28
  store i32 %3, i32* %4, align 4, !dbg !29
  %5 = load i32, i32* %t, align 4, !dbg !30
  %6 = load i32*, i32** %b.addr, align 8, !dbg !31
  store i32 %5, i32* %6, align 4, !dbg !32
  ret void, !dbg !33
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @stooge_sort(i32* %arr, i32 %l, i32 %h) #0 !dbg !34 {
entry:
  %arr.addr = alloca i32*, align 8
  %l.addr = alloca i32, align 4
  %h.addr = alloca i32, align 4
  %t = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !37, metadata !DIExpression()), !dbg !38
  store i32 %l, i32* %l.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !39, metadata !DIExpression()), !dbg !40
  store i32 %h, i32* %h.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %h.addr, metadata !41, metadata !DIExpression()), !dbg !42
  %0 = load i32, i32* %l.addr, align 4, !dbg !43
  %1 = load i32, i32* %h.addr, align 4, !dbg !45
  %cmp = icmp sge i32 %0, %1, !dbg !46
  br i1 %cmp, label %if.then, label %if.end, !dbg !47

if.then:                                          ; preds = %entry
  br label %if.end17, !dbg !48

if.end:                                           ; preds = %entry
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
  %4 = sub i32 %2, 1
  %5 = mul i32 %2, %4
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  %8 = icmp slt i32 %3, 10
  %9 = or i1 %7, %8
  br i1 %9, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end, %originalBBalteredBB
  %10 = load i32*, i32** %arr.addr, align 8, !dbg !49
  %11 = load i32, i32* %l.addr, align 4, !dbg !51
  %idxprom = sext i32 %11 to i64, !dbg !49
  %arrayidx = getelementptr inbounds i32, i32* %10, i64 %idxprom, !dbg !49
  %12 = load i32, i32* %arrayidx, align 4, !dbg !49
  %13 = load i32*, i32** %arr.addr, align 8, !dbg !52
  %14 = load i32, i32* %h.addr, align 4, !dbg !53
  %idxprom1 = sext i32 %14 to i64, !dbg !52
  %arrayidx2 = getelementptr inbounds i32, i32* %13, i64 %idxprom1, !dbg !52
  %15 = load i32, i32* %arrayidx2, align 4, !dbg !52
  %cmp3 = icmp sgt i32 %12, %15, !dbg !54
  %16 = load i32, i32* @x.1
  %17 = load i32, i32* @y.2
  %18 = sub i32 %16, 1
  %19 = mul i32 %16, %18
  %20 = urem i32 %19, 2
  %21 = icmp eq i32 %20, 0
  %22 = icmp slt i32 %17, 10
  %23 = or i1 %21, %22
  br i1 %23, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp3, label %if.then4, label %if.end9, !dbg !55

if.then4:                                         ; preds = %originalBBpart2
  %24 = load i32, i32* @x.1
  %25 = load i32, i32* @y.2
  %26 = sub i32 %24, 1
  %27 = mul i32 %24, %26
  %28 = urem i32 %27, 2
  %29 = icmp eq i32 %28, 0
  %30 = icmp slt i32 %25, 10
  %31 = or i1 %29, %30
  br i1 %31, label %originalBB18, label %originalBB18alteredBB

originalBB18:                                     ; preds = %if.then4, %originalBB18alteredBB
  %32 = load i32*, i32** %arr.addr, align 8, !dbg !56
  %33 = load i32, i32* %l.addr, align 4, !dbg !58
  %idxprom5 = sext i32 %33 to i64, !dbg !56
  %arrayidx6 = getelementptr inbounds i32, i32* %32, i64 %idxprom5, !dbg !56
  %34 = load i32*, i32** %arr.addr, align 8, !dbg !59
  %35 = load i32, i32* %h.addr, align 4, !dbg !60
  %idxprom7 = sext i32 %35 to i64, !dbg !59
  %arrayidx8 = getelementptr inbounds i32, i32* %34, i64 %idxprom7, !dbg !59
  call void @swap(i32* %arrayidx6, i32* %arrayidx8), !dbg !61
  %36 = load i32, i32* @x.1
  %37 = load i32, i32* @y.2
  %38 = sub i32 %36, 1
  %39 = mul i32 %36, %38
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %37, 10
  %43 = or i1 %41, %42
  br i1 %43, label %originalBBpart220, label %originalBB18alteredBB

originalBBpart220:                                ; preds = %originalBB18
  br label %if.end9, !dbg !62

if.end9:                                          ; preds = %originalBBpart220, %originalBBpart2
  %44 = load i32, i32* %h.addr, align 4, !dbg !63
  %45 = load i32, i32* %l.addr, align 4, !dbg !65
  %sub = sub nsw i32 %44, %45, !dbg !66
  %add = add nsw i32 %sub, 1, !dbg !67
  %cmp10 = icmp sgt i32 %add, 2, !dbg !68
  br i1 %cmp10, label %if.then11, label %if.end17, !dbg !69

if.then11:                                        ; preds = %if.end9
  call void @llvm.dbg.declare(metadata i32* %t, metadata !70, metadata !DIExpression()), !dbg !72
  %46 = load i32, i32* %h.addr, align 4, !dbg !73
  %47 = load i32, i32* %l.addr, align 4, !dbg !74
  %sub12 = sub nsw i32 %46, %47, !dbg !75
  %add13 = add nsw i32 %sub12, 1, !dbg !76
  %div = sdiv i32 %add13, 3, !dbg !77
  store i32 %div, i32* %t, align 4, !dbg !72
  %48 = load i32*, i32** %arr.addr, align 8, !dbg !78
  %49 = load i32, i32* %l.addr, align 4, !dbg !79
  %50 = load i32, i32* %h.addr, align 4, !dbg !80
  %51 = load i32, i32* %t, align 4, !dbg !81
  %sub14 = sub nsw i32 %50, %51, !dbg !82
  call void @stooge_sort(i32* %48, i32 %49, i32 %sub14), !dbg !83
  %52 = load i32*, i32** %arr.addr, align 8, !dbg !84
  %53 = load i32, i32* %l.addr, align 4, !dbg !85
  %54 = load i32, i32* %t, align 4, !dbg !86
  %add15 = add nsw i32 %53, %54, !dbg !87
  %55 = load i32, i32* %h.addr, align 4, !dbg !88
  call void @stooge_sort(i32* %52, i32 %add15, i32 %55), !dbg !89
  %56 = load i32*, i32** %arr.addr, align 8, !dbg !90
  %57 = load i32, i32* %l.addr, align 4, !dbg !91
  %58 = load i32, i32* %h.addr, align 4, !dbg !92
  %59 = load i32, i32* %t, align 4, !dbg !93
  %sub16 = sub nsw i32 %58, %59, !dbg !94
  call void @stooge_sort(i32* %56, i32 %57, i32 %sub16), !dbg !95
  br label %if.end17, !dbg !96

if.end17:                                         ; preds = %if.then, %if.then11, %if.end9
  ret void, !dbg !97

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %60 = load i32*, i32** %arr.addr, align 8, !dbg !49
  %61 = load i32, i32* %l.addr, align 4, !dbg !51
  %idxpromalteredBB = sext i32 %61 to i64, !dbg !49
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %60, i64 %idxpromalteredBB, !dbg !49
  %62 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !49
  %63 = load i32*, i32** %arr.addr, align 8, !dbg !52
  %64 = load i32, i32* %h.addr, align 4, !dbg !53
  %idxprom1alteredBB = sext i32 %64 to i64, !dbg !52
  %arrayidx2alteredBB = getelementptr inbounds i32, i32* %63, i64 %idxprom1alteredBB, !dbg !52
  %65 = load i32, i32* %arrayidx2alteredBB, align 4, !dbg !52
  %cmp3alteredBB = icmp sgt i32 %62, %65, !dbg !54
  br label %originalBB

originalBB18alteredBB:                            ; preds = %originalBB18, %if.then4
  %66 = load i32*, i32** %arr.addr, align 8, !dbg !56
  %67 = load i32, i32* %l.addr, align 4, !dbg !58
  %idxprom5alteredBB = sext i32 %67 to i64, !dbg !56
  %arrayidx6alteredBB = getelementptr inbounds i32, i32* %66, i64 %idxprom5alteredBB, !dbg !56
  %68 = load i32*, i32** %arr.addr, align 8, !dbg !59
  %69 = load i32, i32* %h.addr, align 4, !dbg !60
  %idxprom7alteredBB = sext i32 %69 to i64, !dbg !59
  %arrayidx8alteredBB = getelementptr inbounds i32, i32* %68, i64 %idxprom7alteredBB, !dbg !59
  call void @swap(i32* %arrayidx6alteredBB, i32* %arrayidx8alteredBB), !dbg !61
  br label %originalBB18
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !98 {
entry:
  %0 = load i32, i32* @x.3
  %1 = load i32, i32* @y.4
  %2 = sub i32 %0, 1
  %3 = mul i32 %0, %2
  %4 = urem i32 %3, 2
  %5 = icmp eq i32 %4, 0
  %6 = icmp slt i32 %1, 10
  %7 = or i1 %5, %6
  br i1 %7, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %entry, %originalBBalteredBB
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !104, metadata !DIExpression()), !dbg !105
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !106, metadata !DIExpression()), !dbg !107
  %8 = load i32, i32* %argc.addr, align 4, !dbg !108
  %cmp = icmp sle i32 %8, 1, !dbg !110
  %9 = load i32, i32* @x.3
  %10 = load i32, i32* @y.4
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp, label %if.then, label %if.end, !dbg !111

if.then:                                          ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !112
  br label %return, !dbg !112

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %n, metadata !114, metadata !DIExpression()), !dbg !115
  %17 = load i32, i32* %argc.addr, align 4, !dbg !116
  %sub = sub nsw i32 %17, 1, !dbg !117
  store i32 %sub, i32* %n, align 4, !dbg !115
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !118, metadata !DIExpression()), !dbg !119
  %18 = load i32, i32* %n, align 4, !dbg !120
  %conv = sext i32 %18 to i64, !dbg !121
  %mul = mul i64 %conv, 4, !dbg !122
  %call = call i8* @malloc(i64 %mul), !dbg !123
  %19 = bitcast i8* %call to i32*, !dbg !124
  store i32* %19, i32** %arr, align 8, !dbg !119
  %20 = load i32*, i32** %arr, align 8, !dbg !125
  %tobool = icmp ne i32* %20, null, !dbg !125
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !127

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !128
  br label %return, !dbg !128

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !129, metadata !DIExpression()), !dbg !131
  store i32 0, i32* %i, align 4, !dbg !131
  br label %for.cond, !dbg !132

for.cond:                                         ; preds = %originalBBpart226, %if.end2
  %21 = load i32, i32* %i, align 4, !dbg !133
  %22 = load i32, i32* %n, align 4, !dbg !135
  %cmp3 = icmp slt i32 %21, %22, !dbg !136
  br i1 %cmp3, label %for.body, label %for.end, !dbg !137

for.body:                                         ; preds = %for.cond
  %23 = load i32, i32* @x.3
  %24 = load i32, i32* @y.4
  %25 = sub i32 %23, 1
  %26 = mul i32 %23, %25
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %24, 10
  %30 = or i1 %28, %29
  br i1 %30, label %originalBB11, label %originalBB11alteredBB

originalBB11:                                     ; preds = %for.body, %originalBB11alteredBB
  %31 = load i8**, i8*** %argv.addr, align 8, !dbg !138
  %32 = load i32, i32* %i, align 4, !dbg !140
  %add = add nsw i32 %32, 1, !dbg !141
  %idxprom = sext i32 %add to i64, !dbg !138
  %arrayidx = getelementptr inbounds i8*, i8** %31, i64 %idxprom, !dbg !138
  %33 = load i8*, i8** %arrayidx, align 8, !dbg !138
  %call5 = call i32 @atoi(i8* %33), !dbg !142
  %34 = load i32*, i32** %arr, align 8, !dbg !143
  %35 = load i32, i32* %i, align 4, !dbg !144
  %idxprom6 = sext i32 %35 to i64, !dbg !143
  %arrayidx7 = getelementptr inbounds i32, i32* %34, i64 %idxprom6, !dbg !143
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !145
  %36 = load i32, i32* @x.3
  %37 = load i32, i32* @y.4
  %38 = sub i32 %36, 1
  %39 = mul i32 %36, %38
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %37, 10
  %43 = or i1 %41, %42
  br i1 %43, label %originalBBpart217, label %originalBB11alteredBB

originalBBpart217:                                ; preds = %originalBB11
  br label %for.inc, !dbg !146

for.inc:                                          ; preds = %originalBBpart217
  %44 = load i32, i32* @x.3
  %45 = load i32, i32* @y.4
  %46 = sub i32 %44, 1
  %47 = mul i32 %44, %46
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %45, 10
  %51 = or i1 %49, %50
  br i1 %51, label %originalBB19, label %originalBB19alteredBB

originalBB19:                                     ; preds = %for.inc, %originalBB19alteredBB
  %52 = load i32, i32* %i, align 4, !dbg !147
  %inc = add nsw i32 %52, 1, !dbg !147
  store i32 %inc, i32* %i, align 4, !dbg !147
  %53 = load i32, i32* @x.3
  %54 = load i32, i32* @y.4
  %55 = sub i32 %53, 1
  %56 = mul i32 %53, %55
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %54, 10
  %60 = or i1 %58, %59
  br i1 %60, label %originalBBpart226, label %originalBB19alteredBB

originalBBpart226:                                ; preds = %originalBB19
  br label %for.cond, !dbg !148, !llvm.loop !149

for.end:                                          ; preds = %for.cond
  %61 = load i32*, i32** %arr, align 8, !dbg !151
  %62 = load i32, i32* %n, align 4, !dbg !152
  %sub8 = sub nsw i32 %62, 1, !dbg !153
  call void @stooge_sort(i32* %61, i32 0, i32 %sub8), !dbg !154
  %63 = load i32*, i32** %arr, align 8, !dbg !155
  %arrayidx9 = getelementptr inbounds i32, i32* %63, i64 0, !dbg !155
  %64 = load i32, i32* %arrayidx9, align 4, !dbg !155
  store i32 %64, i32* @result, align 4, !dbg !156
  %65 = load i32*, i32** %arr, align 8, !dbg !157
  %66 = bitcast i32* %65 to i8*, !dbg !157
  call void @free(i8* %66), !dbg !158
  %call10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !159
  store i32 0, i32* %retval, align 4, !dbg !160
  br label %return, !dbg !160

return:                                           ; preds = %for.end, %if.then1, %if.then
  %67 = load i32, i32* %retval, align 4, !dbg !161
  ret i32 %67, !dbg !161

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %arralteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !162, metadata !DIExpression()), !dbg !105
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !168, metadata !DIExpression()), !dbg !107
  %68 = load i32, i32* %argc.addralteredBB, align 4, !dbg !108
  %cmpalteredBB = icmp sle i32 %68, 1, !dbg !110
  br label %originalBB

originalBB11alteredBB:                            ; preds = %originalBB11, %for.body
  %69 = load i8**, i8*** %argv.addr, align 8, !dbg !138
  %70 = load i32, i32* %i, align 4, !dbg !140
  %_ = shl i32 %70, 1
  %_12 = sub i32 0, %70
  %gen = add i32 %_12, 1
  %_13 = shl i32 %70, 1
  %_14 = sub i32 %70, 1
  %gen15 = mul i32 %_14, 1
  %addalteredBB = add nsw i32 %70, 1, !dbg !141
  %idxpromalteredBB = sext i32 %addalteredBB to i64, !dbg !138
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %69, i64 %idxpromalteredBB, !dbg !138
  %71 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !138
  %call5alteredBB = call i32 @atoi(i8* %71), !dbg !142
  %72 = load i32*, i32** %arr, align 8, !dbg !143
  %73 = load i32, i32* %i, align 4, !dbg !144
  %idxprom6alteredBB = sext i32 %73 to i64, !dbg !143
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %72, i64 %idxprom6alteredBB, !dbg !143
  store i32 %call5alteredBB, i32* %arrayidx7alteredBB, align 4, !dbg !145
  br label %originalBB11

originalBB19alteredBB:                            ; preds = %originalBB19, %for.inc
  %74 = load i32, i32* %i, align 4, !dbg !147
  %_20 = shl i32 %74, 1
  %_21 = sub i32 0, %74
  %gen22 = add i32 %_21, 1
  %_23 = sub i32 0, %74
  %gen24 = add i32 %_23, 1
  %incalteredBB = add nsw i32 %74, 1, !dbg !147
  store i32 %incalteredBB, i32* %i, align 4, !dbg !147
  br label %originalBB19
}

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/stooge_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/stooge_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 24, type: !16, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !6, !6}
!18 = !DILocalVariable(name: "a", arg: 1, scope: !15, file: !10, line: 24, type: !6)
!19 = !DILocation(line: 24, column: 16, scope: !15)
!20 = !DILocalVariable(name: "b", arg: 2, scope: !15, file: !10, line: 24, type: !6)
!21 = !DILocation(line: 24, column: 24, scope: !15)
!22 = !DILocalVariable(name: "t", scope: !15, file: !10, line: 25, type: !7)
!23 = !DILocation(line: 25, column: 9, scope: !15)
!24 = !DILocation(line: 25, column: 14, scope: !15)
!25 = !DILocation(line: 25, column: 13, scope: !15)
!26 = !DILocation(line: 26, column: 11, scope: !15)
!27 = !DILocation(line: 26, column: 10, scope: !15)
!28 = !DILocation(line: 26, column: 6, scope: !15)
!29 = !DILocation(line: 26, column: 8, scope: !15)
!30 = !DILocation(line: 27, column: 10, scope: !15)
!31 = !DILocation(line: 27, column: 6, scope: !15)
!32 = !DILocation(line: 27, column: 8, scope: !15)
!33 = !DILocation(line: 28, column: 1, scope: !15)
!34 = distinct !DISubprogram(name: "stooge_sort", scope: !10, file: !10, line: 30, type: !35, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!35 = !DISubroutineType(types: !36)
!36 = !{null, !6, !7, !7}
!37 = !DILocalVariable(name: "arr", arg: 1, scope: !34, file: !10, line: 30, type: !6)
!38 = !DILocation(line: 30, column: 23, scope: !34)
!39 = !DILocalVariable(name: "l", arg: 2, scope: !34, file: !10, line: 30, type: !7)
!40 = !DILocation(line: 30, column: 32, scope: !34)
!41 = !DILocalVariable(name: "h", arg: 3, scope: !34, file: !10, line: 30, type: !7)
!42 = !DILocation(line: 30, column: 39, scope: !34)
!43 = !DILocation(line: 31, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !34, file: !10, line: 31, column: 9)
!45 = !DILocation(line: 31, column: 14, scope: !44)
!46 = !DILocation(line: 31, column: 11, scope: !44)
!47 = !DILocation(line: 31, column: 9, scope: !34)
!48 = !DILocation(line: 31, column: 17, scope: !44)
!49 = !DILocation(line: 33, column: 9, scope: !50)
!50 = distinct !DILexicalBlock(scope: !34, file: !10, line: 33, column: 9)
!51 = !DILocation(line: 33, column: 13, scope: !50)
!52 = !DILocation(line: 33, column: 18, scope: !50)
!53 = !DILocation(line: 33, column: 22, scope: !50)
!54 = !DILocation(line: 33, column: 16, scope: !50)
!55 = !DILocation(line: 33, column: 9, scope: !34)
!56 = !DILocation(line: 34, column: 15, scope: !57)
!57 = distinct !DILexicalBlock(scope: !50, file: !10, line: 33, column: 26)
!58 = !DILocation(line: 34, column: 19, scope: !57)
!59 = !DILocation(line: 34, column: 24, scope: !57)
!60 = !DILocation(line: 34, column: 28, scope: !57)
!61 = !DILocation(line: 34, column: 9, scope: !57)
!62 = !DILocation(line: 35, column: 5, scope: !57)
!63 = !DILocation(line: 37, column: 9, scope: !64)
!64 = distinct !DILexicalBlock(scope: !34, file: !10, line: 37, column: 9)
!65 = !DILocation(line: 37, column: 13, scope: !64)
!66 = !DILocation(line: 37, column: 11, scope: !64)
!67 = !DILocation(line: 37, column: 15, scope: !64)
!68 = !DILocation(line: 37, column: 19, scope: !64)
!69 = !DILocation(line: 37, column: 9, scope: !34)
!70 = !DILocalVariable(name: "t", scope: !71, file: !10, line: 38, type: !7)
!71 = distinct !DILexicalBlock(scope: !64, file: !10, line: 37, column: 24)
!72 = !DILocation(line: 38, column: 13, scope: !71)
!73 = !DILocation(line: 38, column: 18, scope: !71)
!74 = !DILocation(line: 38, column: 22, scope: !71)
!75 = !DILocation(line: 38, column: 20, scope: !71)
!76 = !DILocation(line: 38, column: 24, scope: !71)
!77 = !DILocation(line: 38, column: 29, scope: !71)
!78 = !DILocation(line: 39, column: 21, scope: !71)
!79 = !DILocation(line: 39, column: 26, scope: !71)
!80 = !DILocation(line: 39, column: 29, scope: !71)
!81 = !DILocation(line: 39, column: 33, scope: !71)
!82 = !DILocation(line: 39, column: 31, scope: !71)
!83 = !DILocation(line: 39, column: 9, scope: !71)
!84 = !DILocation(line: 40, column: 21, scope: !71)
!85 = !DILocation(line: 40, column: 26, scope: !71)
!86 = !DILocation(line: 40, column: 30, scope: !71)
!87 = !DILocation(line: 40, column: 28, scope: !71)
!88 = !DILocation(line: 40, column: 33, scope: !71)
!89 = !DILocation(line: 40, column: 9, scope: !71)
!90 = !DILocation(line: 41, column: 21, scope: !71)
!91 = !DILocation(line: 41, column: 26, scope: !71)
!92 = !DILocation(line: 41, column: 29, scope: !71)
!93 = !DILocation(line: 41, column: 33, scope: !71)
!94 = !DILocation(line: 41, column: 31, scope: !71)
!95 = !DILocation(line: 41, column: 9, scope: !71)
!96 = !DILocation(line: 42, column: 5, scope: !71)
!97 = !DILocation(line: 43, column: 1, scope: !34)
!98 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 45, type: !99, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!99 = !DISubroutineType(types: !100)
!100 = !{!7, !7, !101}
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 64)
!102 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 64)
!103 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!104 = !DILocalVariable(name: "argc", arg: 1, scope: !98, file: !10, line: 45, type: !7)
!105 = !DILocation(line: 45, column: 14, scope: !98)
!106 = !DILocalVariable(name: "argv", arg: 2, scope: !98, file: !10, line: 45, type: !101)
!107 = !DILocation(line: 45, column: 26, scope: !98)
!108 = !DILocation(line: 46, column: 9, scope: !109)
!109 = distinct !DILexicalBlock(scope: !98, file: !10, line: 46, column: 9)
!110 = !DILocation(line: 46, column: 14, scope: !109)
!111 = !DILocation(line: 46, column: 9, scope: !98)
!112 = !DILocation(line: 47, column: 9, scope: !113)
!113 = distinct !DILexicalBlock(scope: !109, file: !10, line: 46, column: 20)
!114 = !DILocalVariable(name: "n", scope: !98, file: !10, line: 50, type: !7)
!115 = !DILocation(line: 50, column: 9, scope: !98)
!116 = !DILocation(line: 50, column: 13, scope: !98)
!117 = !DILocation(line: 50, column: 18, scope: !98)
!118 = !DILocalVariable(name: "arr", scope: !98, file: !10, line: 51, type: !6)
!119 = !DILocation(line: 51, column: 10, scope: !98)
!120 = !DILocation(line: 51, column: 45, scope: !98)
!121 = !DILocation(line: 51, column: 30, scope: !98)
!122 = !DILocation(line: 51, column: 47, scope: !98)
!123 = !DILocation(line: 51, column: 23, scope: !98)
!124 = !DILocation(line: 51, column: 16, scope: !98)
!125 = !DILocation(line: 52, column: 10, scope: !126)
!126 = distinct !DILexicalBlock(scope: !98, file: !10, line: 52, column: 9)
!127 = !DILocation(line: 52, column: 9, scope: !98)
!128 = !DILocation(line: 52, column: 15, scope: !126)
!129 = !DILocalVariable(name: "i", scope: !130, file: !10, line: 54, type: !7)
!130 = distinct !DILexicalBlock(scope: !98, file: !10, line: 54, column: 5)
!131 = !DILocation(line: 54, column: 14, scope: !130)
!132 = !DILocation(line: 54, column: 10, scope: !130)
!133 = !DILocation(line: 54, column: 21, scope: !134)
!134 = distinct !DILexicalBlock(scope: !130, file: !10, line: 54, column: 5)
!135 = !DILocation(line: 54, column: 25, scope: !134)
!136 = !DILocation(line: 54, column: 23, scope: !134)
!137 = !DILocation(line: 54, column: 5, scope: !130)
!138 = !DILocation(line: 55, column: 23, scope: !139)
!139 = distinct !DILexicalBlock(scope: !134, file: !10, line: 54, column: 33)
!140 = !DILocation(line: 55, column: 28, scope: !139)
!141 = !DILocation(line: 55, column: 30, scope: !139)
!142 = !DILocation(line: 55, column: 18, scope: !139)
!143 = !DILocation(line: 55, column: 9, scope: !139)
!144 = !DILocation(line: 55, column: 13, scope: !139)
!145 = !DILocation(line: 55, column: 16, scope: !139)
!146 = !DILocation(line: 56, column: 5, scope: !139)
!147 = !DILocation(line: 54, column: 28, scope: !134)
!148 = !DILocation(line: 54, column: 5, scope: !134)
!149 = distinct !{!149, !137, !150}
!150 = !DILocation(line: 56, column: 5, scope: !130)
!151 = !DILocation(line: 58, column: 17, scope: !98)
!152 = !DILocation(line: 58, column: 25, scope: !98)
!153 = !DILocation(line: 58, column: 27, scope: !98)
!154 = !DILocation(line: 58, column: 5, scope: !98)
!155 = !DILocation(line: 60, column: 14, scope: !98)
!156 = !DILocation(line: 60, column: 12, scope: !98)
!157 = !DILocation(line: 62, column: 10, scope: !98)
!158 = !DILocation(line: 62, column: 5, scope: !98)
!159 = !DILocation(line: 64, column: 5, scope: !98)
!160 = !DILocation(line: 65, column: 5, scope: !98)
!161 = !DILocation(line: 66, column: 1, scope: !98)
!162 = !DILocalVariable(name: "argc", arg: 1, scope: !163, file: !10, line: 45, type: !7)
!163 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 45, type: !99, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !164, retainedNodes: !4)
!164 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !165, splitDebugInlining: false, nameTableKind: None)
!165 = !{!166}
!166 = !DIGlobalVariableExpression(var: !167, expr: !DIExpression())
!167 = distinct !DIGlobalVariable(name: "result", scope: !164, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)
!168 = !DILocalVariable(name: "argv", arg: 2, scope: !163, file: !10, line: 45, type: !101)

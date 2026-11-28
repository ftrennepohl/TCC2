; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c"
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
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !14 {
entry:
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, 1
  %3 = mul i32 %0, %2
  %4 = urem i32 %3, 2
  %5 = icmp eq i32 %4, 0
  %6 = icmp slt i32 %1, 10
  %7 = or i1 %5, %6
  br i1 %7, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %entry, %originalBBalteredBB
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !21, metadata !DIExpression()), !dbg !22
  %8 = load i32*, i32** %a.addr, align 8, !dbg !23
  %9 = load i32, i32* %8, align 4, !dbg !24
  store i32 %9, i32* %tmp, align 4, !dbg !22
  %10 = load i32*, i32** %b.addr, align 8, !dbg !25
  %11 = load i32, i32* %10, align 4, !dbg !26
  %12 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %11, i32* %12, align 4, !dbg !28
  %13 = load i32, i32* %tmp, align 4, !dbg !29
  %14 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %13, i32* %14, align 4, !dbg !31
  %15 = load i32, i32* @x
  %16 = load i32, i32* @y
  %17 = sub i32 %15, 1
  %18 = mul i32 %15, %17
  %19 = urem i32 %18, 2
  %20 = icmp eq i32 %19, 0
  %21 = icmp slt i32 %16, 10
  %22 = or i1 %20, %21
  br i1 %22, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  ret void, !dbg !32

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %a.addralteredBB = alloca i32*, align 8
  %b.addralteredBB = alloca i32*, align 8
  %tmpalteredBB = alloca i32, align 4
  store i32* %a, i32** %a.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addralteredBB, metadata !33, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addralteredBB, metadata !39, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmpalteredBB, metadata !40, metadata !DIExpression()), !dbg !22
  %23 = load i32*, i32** %a.addralteredBB, align 8, !dbg !23
  %24 = load i32, i32* %23, align 4, !dbg !24
  store i32 %24, i32* %tmpalteredBB, align 4, !dbg !22
  %25 = load i32*, i32** %b.addralteredBB, align 8, !dbg !25
  %26 = load i32, i32* %25, align 4, !dbg !26
  %27 = load i32*, i32** %a.addralteredBB, align 8, !dbg !27
  store i32 %26, i32* %27, align 4, !dbg !28
  %28 = load i32, i32* %tmpalteredBB, align 4, !dbg !29
  %29 = load i32*, i32** %b.addralteredBB, align 8, !dbg !30
  store i32 %28, i32* %29, align 4, !dbg !31
  br label %originalBB
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @bubble_sort(i32* %arr, i32 %n) #0 !dbg !41 {
entry:
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = sub i32 %0, 1
  %3 = mul i32 %0, %2
  %4 = urem i32 %3, 2
  %5 = icmp eq i32 %4, 0
  %6 = icmp slt i32 %1, 10
  %7 = or i1 %5, %6
  br i1 %7, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %entry, %originalBBalteredBB
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !44, metadata !DIExpression()), !dbg !45
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !46, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.declare(metadata i32* %i, metadata !48, metadata !DIExpression()), !dbg !50
  store i32 0, i32* %i, align 4, !dbg !50
  %8 = load i32, i32* @x.1
  %9 = load i32, i32* @y.2
  %10 = sub i32 %8, 1
  %11 = mul i32 %8, %10
  %12 = urem i32 %11, 2
  %13 = icmp eq i32 %12, 0
  %14 = icmp slt i32 %9, 10
  %15 = or i1 %13, %14
  br i1 %15, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %for.cond, !dbg !51

for.cond:                                         ; preds = %for.inc14, %originalBBpart2
  %16 = load i32, i32* %i, align 4, !dbg !52
  %17 = load i32, i32* %n.addr, align 4, !dbg !54
  %sub = sub nsw i32 %17, 1, !dbg !55
  %cmp = icmp slt i32 %16, %sub, !dbg !56
  br i1 %cmp, label %for.body, label %for.end16, !dbg !57

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %j, metadata !58, metadata !DIExpression()), !dbg !61
  store i32 0, i32* %j, align 4, !dbg !61
  br label %for.cond1, !dbg !62

for.cond1:                                        ; preds = %for.inc, %for.body
  %18 = load i32, i32* %j, align 4, !dbg !63
  %19 = load i32, i32* %n.addr, align 4, !dbg !65
  %20 = load i32, i32* %i, align 4, !dbg !66
  %sub2 = sub nsw i32 %19, %20, !dbg !67
  %sub3 = sub nsw i32 %sub2, 1, !dbg !68
  %cmp4 = icmp slt i32 %18, %sub3, !dbg !69
  br i1 %cmp4, label %for.body5, label %for.end, !dbg !70

for.body5:                                        ; preds = %for.cond1
  %21 = load i32*, i32** %arr.addr, align 8, !dbg !71
  %22 = load i32, i32* %j, align 4, !dbg !74
  %idxprom = sext i32 %22 to i64, !dbg !71
  %arrayidx = getelementptr inbounds i32, i32* %21, i64 %idxprom, !dbg !71
  %23 = load i32, i32* %arrayidx, align 4, !dbg !71
  %24 = load i32*, i32** %arr.addr, align 8, !dbg !75
  %25 = load i32, i32* %j, align 4, !dbg !76
  %add = add nsw i32 %25, 1, !dbg !77
  %idxprom6 = sext i32 %add to i64, !dbg !75
  %arrayidx7 = getelementptr inbounds i32, i32* %24, i64 %idxprom6, !dbg !75
  %26 = load i32, i32* %arrayidx7, align 4, !dbg !75
  %cmp8 = icmp sgt i32 %23, %26, !dbg !78
  br i1 %cmp8, label %if.then, label %if.end, !dbg !79

if.then:                                          ; preds = %for.body5
  %27 = load i32*, i32** %arr.addr, align 8, !dbg !80
  %28 = load i32, i32* %j, align 4, !dbg !82
  %idxprom9 = sext i32 %28 to i64, !dbg !80
  %arrayidx10 = getelementptr inbounds i32, i32* %27, i64 %idxprom9, !dbg !80
  %29 = load i32*, i32** %arr.addr, align 8, !dbg !83
  %30 = load i32, i32* %j, align 4, !dbg !84
  %add11 = add nsw i32 %30, 1, !dbg !85
  %idxprom12 = sext i32 %add11 to i64, !dbg !83
  %arrayidx13 = getelementptr inbounds i32, i32* %29, i64 %idxprom12, !dbg !83
  call void @swap(i32* %arrayidx10, i32* %arrayidx13), !dbg !86
  br label %if.end, !dbg !87

if.end:                                           ; preds = %if.then, %for.body5
  br label %for.inc, !dbg !88

for.inc:                                          ; preds = %if.end
  %31 = load i32, i32* %j, align 4, !dbg !89
  %inc = add nsw i32 %31, 1, !dbg !89
  store i32 %inc, i32* %j, align 4, !dbg !89
  br label %for.cond1, !dbg !90, !llvm.loop !91

for.end:                                          ; preds = %for.cond1
  br label %for.inc14, !dbg !93

for.inc14:                                        ; preds = %for.end
  %32 = load i32, i32* %i, align 4, !dbg !94
  %inc15 = add nsw i32 %32, 1, !dbg !94
  store i32 %inc15, i32* %i, align 4, !dbg !94
  br label %for.cond, !dbg !95, !llvm.loop !96

for.end16:                                        ; preds = %for.cond
  ret void, !dbg !98

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %arr.addralteredBB = alloca i32*, align 8
  %n.addralteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %jalteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !99, metadata !DIExpression()), !dbg !45
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !105, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.declare(metadata i32* %ialteredBB, metadata !106, metadata !DIExpression()), !dbg !50
  store i32 0, i32* %ialteredBB, align 4, !dbg !50
  br label %originalBB
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !108 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %k = alloca i32, align 4
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %kth = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !114, metadata !DIExpression()), !dbg !115
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !116, metadata !DIExpression()), !dbg !117
  %0 = load i32, i32* %argc.addr, align 4, !dbg !118
  %cmp = icmp sle i32 %0, 2, !dbg !120
  br i1 %cmp, label %if.then, label %if.end, !dbg !121

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @x.3
  %2 = load i32, i32* @y.4
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then, %originalBBalteredBB
  store i32 1, i32* %retval, align 4, !dbg !122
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
  br label %return, !dbg !122

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %k, metadata !124, metadata !DIExpression()), !dbg !125
  %17 = load i8**, i8*** %argv.addr, align 8, !dbg !126
  %arrayidx = getelementptr inbounds i8*, i8** %17, i64 1, !dbg !126
  %18 = load i8*, i8** %arrayidx, align 8, !dbg !126
  %call = call i32 @atoi(i8* %18), !dbg !127
  store i32 %call, i32* %k, align 4, !dbg !125
  call void @llvm.dbg.declare(metadata i32* %n, metadata !128, metadata !DIExpression()), !dbg !129
  %19 = load i32, i32* %argc.addr, align 4, !dbg !130
  %sub = sub nsw i32 %19, 2, !dbg !131
  store i32 %sub, i32* %n, align 4, !dbg !129
  %20 = load i32, i32* %k, align 4, !dbg !132
  %cmp1 = icmp slt i32 %20, 1, !dbg !134
  br i1 %cmp1, label %if.then3, label %lor.lhs.false, !dbg !135

lor.lhs.false:                                    ; preds = %if.end
  %21 = load i32, i32* %k, align 4, !dbg !136
  %22 = load i32, i32* %n, align 4, !dbg !137
  %cmp2 = icmp sgt i32 %21, %22, !dbg !138
  br i1 %cmp2, label %if.then3, label %if.end4, !dbg !139

if.then3:                                         ; preds = %lor.lhs.false, %if.end
  store i32 1, i32* %retval, align 4, !dbg !140
  br label %return, !dbg !140

if.end4:                                          ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !142, metadata !DIExpression()), !dbg !143
  %23 = load i32, i32* %n, align 4, !dbg !144
  %conv = sext i32 %23 to i64, !dbg !144
  %mul = mul i64 %conv, 4, !dbg !145
  %call5 = call i8* @malloc(i64 %mul), !dbg !146
  %24 = bitcast i8* %call5 to i32*, !dbg !147
  store i32* %24, i32** %arr, align 8, !dbg !143
  %25 = load i32*, i32** %arr, align 8, !dbg !148
  %tobool = icmp ne i32* %25, null, !dbg !148
  br i1 %tobool, label %if.end7, label %if.then6, !dbg !150

if.then6:                                         ; preds = %if.end4
  %26 = load i32, i32* @x.3
  %27 = load i32, i32* @y.4
  %28 = sub i32 %26, 1
  %29 = mul i32 %26, %28
  %30 = urem i32 %29, 2
  %31 = icmp eq i32 %30, 0
  %32 = icmp slt i32 %27, 10
  %33 = or i1 %31, %32
  br i1 %33, label %originalBB18, label %originalBB18alteredBB

originalBB18:                                     ; preds = %if.then6, %originalBB18alteredBB
  store i32 1, i32* %retval, align 4, !dbg !151
  %34 = load i32, i32* @x.3
  %35 = load i32, i32* @y.4
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart220, label %originalBB18alteredBB

originalBBpart220:                                ; preds = %originalBB18
  br label %return, !dbg !151

if.end7:                                          ; preds = %if.end4
  call void @llvm.dbg.declare(metadata i32* %i, metadata !153, metadata !DIExpression()), !dbg !155
  store i32 0, i32* %i, align 4, !dbg !155
  br label %for.cond, !dbg !156

for.cond:                                         ; preds = %for.inc, %if.end7
  %42 = load i32, i32* @x.3
  %43 = load i32, i32* @y.4
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBB22, label %originalBB22alteredBB

originalBB22:                                     ; preds = %for.cond, %originalBB22alteredBB
  %50 = load i32, i32* %i, align 4, !dbg !157
  %51 = load i32, i32* %n, align 4, !dbg !159
  %cmp8 = icmp slt i32 %50, %51, !dbg !160
  %52 = load i32, i32* @x.3
  %53 = load i32, i32* @y.4
  %54 = sub i32 %52, 1
  %55 = mul i32 %52, %54
  %56 = urem i32 %55, 2
  %57 = icmp eq i32 %56, 0
  %58 = icmp slt i32 %53, 10
  %59 = or i1 %57, %58
  br i1 %59, label %originalBBpart224, label %originalBB22alteredBB

originalBBpart224:                                ; preds = %originalBB22
  br i1 %cmp8, label %for.body, label %for.end, !dbg !161

for.body:                                         ; preds = %originalBBpart224
  %60 = load i8**, i8*** %argv.addr, align 8, !dbg !162
  %61 = load i32, i32* %i, align 4, !dbg !164
  %add = add nsw i32 %61, 2, !dbg !165
  %idxprom = sext i32 %add to i64, !dbg !162
  %arrayidx10 = getelementptr inbounds i8*, i8** %60, i64 %idxprom, !dbg !162
  %62 = load i8*, i8** %arrayidx10, align 8, !dbg !162
  %call11 = call i32 @atoi(i8* %62), !dbg !166
  %63 = load i32*, i32** %arr, align 8, !dbg !167
  %64 = load i32, i32* %i, align 4, !dbg !168
  %idxprom12 = sext i32 %64 to i64, !dbg !167
  %arrayidx13 = getelementptr inbounds i32, i32* %63, i64 %idxprom12, !dbg !167
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !169
  br label %for.inc, !dbg !170

for.inc:                                          ; preds = %for.body
  %65 = load i32, i32* %i, align 4, !dbg !171
  %inc = add nsw i32 %65, 1, !dbg !171
  store i32 %inc, i32* %i, align 4, !dbg !171
  br label %for.cond, !dbg !172, !llvm.loop !173

for.end:                                          ; preds = %originalBBpart224
  %66 = load i32*, i32** %arr, align 8, !dbg !175
  %67 = load i32, i32* %n, align 4, !dbg !176
  call void @bubble_sort(i32* %66, i32 %67), !dbg !177
  call void @llvm.dbg.declare(metadata i32* %kth, metadata !178, metadata !DIExpression()), !dbg !179
  %68 = load i32*, i32** %arr, align 8, !dbg !180
  %69 = load i32, i32* %k, align 4, !dbg !181
  %sub14 = sub nsw i32 %69, 1, !dbg !182
  %idxprom15 = sext i32 %sub14 to i64, !dbg !180
  %arrayidx16 = getelementptr inbounds i32, i32* %68, i64 %idxprom15, !dbg !180
  %70 = load i32, i32* %arrayidx16, align 4, !dbg !180
  store i32 %70, i32* %kth, align 4, !dbg !179
  %71 = load i32, i32* %kth, align 4, !dbg !183
  store i32 %71, i32* @result, align 4, !dbg !184
  %72 = load i32*, i32** %arr, align 8, !dbg !185
  %73 = bitcast i32* %72 to i8*, !dbg !185
  call void @free(i8* %73), !dbg !186
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !187
  store i32 0, i32* %retval, align 4, !dbg !188
  br label %return, !dbg !188

return:                                           ; preds = %for.end, %originalBBpart220, %if.then3, %originalBBpart2
  %74 = load i32, i32* @x.3
  %75 = load i32, i32* @y.4
  %76 = sub i32 %74, 1
  %77 = mul i32 %74, %76
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %75, 10
  %81 = or i1 %79, %80
  br i1 %81, label %originalBB26, label %originalBB26alteredBB

originalBB26:                                     ; preds = %return, %originalBB26alteredBB
  %82 = load i32, i32* %retval, align 4, !dbg !189
  %83 = load i32, i32* @x.3
  %84 = load i32, i32* @y.4
  %85 = sub i32 %83, 1
  %86 = mul i32 %83, %85
  %87 = urem i32 %86, 2
  %88 = icmp eq i32 %87, 0
  %89 = icmp slt i32 %84, 10
  %90 = or i1 %88, %89
  br i1 %90, label %originalBBpart228, label %originalBB26alteredBB

originalBBpart228:                                ; preds = %originalBB26
  ret i32 %82, !dbg !189

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !122
  br label %originalBB

originalBB18alteredBB:                            ; preds = %originalBB18, %if.then6
  store i32 1, i32* %retval, align 4, !dbg !151
  br label %originalBB18

originalBB22alteredBB:                            ; preds = %originalBB22, %for.cond
  %91 = load i32, i32* %i, align 4, !dbg !157
  %92 = load i32, i32* %n, align 4, !dbg !159
  %cmp8alteredBB = icmp slt i32 %91, %92, !dbg !160
  br label %originalBB22

originalBB26alteredBB:                            ; preds = %originalBB26, %return
  %93 = load i32, i32* %retval, align 4, !dbg !189
  br label %originalBB26
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i8* @malloc(i64) #2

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/kth_smallest_simple.c", directory: "/CC-Artifact")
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
!21 = !DILocalVariable(name: "tmp", scope: !14, file: !9, line: 26, type: !7)
!22 = !DILocation(line: 26, column: 9, scope: !14)
!23 = !DILocation(line: 26, column: 16, scope: !14)
!24 = !DILocation(line: 26, column: 15, scope: !14)
!25 = !DILocation(line: 27, column: 11, scope: !14)
!26 = !DILocation(line: 27, column: 10, scope: !14)
!27 = !DILocation(line: 27, column: 6, scope: !14)
!28 = !DILocation(line: 27, column: 8, scope: !14)
!29 = !DILocation(line: 28, column: 10, scope: !14)
!30 = !DILocation(line: 28, column: 6, scope: !14)
!31 = !DILocation(line: 28, column: 8, scope: !14)
!32 = !DILocation(line: 29, column: 1, scope: !14)
!33 = !DILocalVariable(name: "a", arg: 1, scope: !34, file: !9, line: 25, type: !6)
!34 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !35, retainedNodes: !4)
!35 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !36, splitDebugInlining: false, nameTableKind: None)
!36 = !{!37}
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "result", scope: !35, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!39 = !DILocalVariable(name: "b", arg: 2, scope: !34, file: !9, line: 25, type: !6)
!40 = !DILocalVariable(name: "tmp", scope: !34, file: !9, line: 26, type: !7)
!41 = distinct !DISubprogram(name: "bubble_sort", scope: !9, file: !9, line: 31, type: !42, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!42 = !DISubroutineType(types: !43)
!43 = !{null, !6, !7}
!44 = !DILocalVariable(name: "arr", arg: 1, scope: !41, file: !9, line: 31, type: !6)
!45 = !DILocation(line: 31, column: 22, scope: !41)
!46 = !DILocalVariable(name: "n", arg: 2, scope: !41, file: !9, line: 31, type: !7)
!47 = !DILocation(line: 31, column: 33, scope: !41)
!48 = !DILocalVariable(name: "i", scope: !49, file: !9, line: 32, type: !7)
!49 = distinct !DILexicalBlock(scope: !41, file: !9, line: 32, column: 5)
!50 = !DILocation(line: 32, column: 14, scope: !49)
!51 = !DILocation(line: 32, column: 10, scope: !49)
!52 = !DILocation(line: 32, column: 21, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !9, line: 32, column: 5)
!54 = !DILocation(line: 32, column: 25, scope: !53)
!55 = !DILocation(line: 32, column: 27, scope: !53)
!56 = !DILocation(line: 32, column: 23, scope: !53)
!57 = !DILocation(line: 32, column: 5, scope: !49)
!58 = !DILocalVariable(name: "j", scope: !59, file: !9, line: 33, type: !7)
!59 = distinct !DILexicalBlock(scope: !60, file: !9, line: 33, column: 9)
!60 = distinct !DILexicalBlock(scope: !53, file: !9, line: 32, column: 37)
!61 = !DILocation(line: 33, column: 18, scope: !59)
!62 = !DILocation(line: 33, column: 14, scope: !59)
!63 = !DILocation(line: 33, column: 25, scope: !64)
!64 = distinct !DILexicalBlock(scope: !59, file: !9, line: 33, column: 9)
!65 = !DILocation(line: 33, column: 29, scope: !64)
!66 = !DILocation(line: 33, column: 33, scope: !64)
!67 = !DILocation(line: 33, column: 31, scope: !64)
!68 = !DILocation(line: 33, column: 35, scope: !64)
!69 = !DILocation(line: 33, column: 27, scope: !64)
!70 = !DILocation(line: 33, column: 9, scope: !59)
!71 = !DILocation(line: 34, column: 17, scope: !72)
!72 = distinct !DILexicalBlock(scope: !73, file: !9, line: 34, column: 17)
!73 = distinct !DILexicalBlock(scope: !64, file: !9, line: 33, column: 45)
!74 = !DILocation(line: 34, column: 21, scope: !72)
!75 = !DILocation(line: 34, column: 26, scope: !72)
!76 = !DILocation(line: 34, column: 30, scope: !72)
!77 = !DILocation(line: 34, column: 32, scope: !72)
!78 = !DILocation(line: 34, column: 24, scope: !72)
!79 = !DILocation(line: 34, column: 17, scope: !73)
!80 = !DILocation(line: 35, column: 23, scope: !81)
!81 = distinct !DILexicalBlock(scope: !72, file: !9, line: 34, column: 38)
!82 = !DILocation(line: 35, column: 27, scope: !81)
!83 = !DILocation(line: 35, column: 32, scope: !81)
!84 = !DILocation(line: 35, column: 36, scope: !81)
!85 = !DILocation(line: 35, column: 38, scope: !81)
!86 = !DILocation(line: 35, column: 17, scope: !81)
!87 = !DILocation(line: 36, column: 13, scope: !81)
!88 = !DILocation(line: 37, column: 9, scope: !73)
!89 = !DILocation(line: 33, column: 40, scope: !64)
!90 = !DILocation(line: 33, column: 9, scope: !64)
!91 = distinct !{!91, !70, !92}
!92 = !DILocation(line: 37, column: 9, scope: !59)
!93 = !DILocation(line: 38, column: 5, scope: !60)
!94 = !DILocation(line: 32, column: 32, scope: !53)
!95 = !DILocation(line: 32, column: 5, scope: !53)
!96 = distinct !{!96, !57, !97}
!97 = !DILocation(line: 38, column: 5, scope: !49)
!98 = !DILocation(line: 39, column: 1, scope: !41)
!99 = !DILocalVariable(name: "arr", arg: 1, scope: !100, file: !9, line: 31, type: !6)
!100 = distinct !DISubprogram(name: "bubble_sort", scope: !9, file: !9, line: 31, type: !42, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !4)
!101 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !102, splitDebugInlining: false, nameTableKind: None)
!102 = !{!103}
!103 = !DIGlobalVariableExpression(var: !104, expr: !DIExpression())
!104 = distinct !DIGlobalVariable(name: "result", scope: !101, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!105 = !DILocalVariable(name: "n", arg: 2, scope: !100, file: !9, line: 31, type: !7)
!106 = !DILocalVariable(name: "i", scope: !107, file: !9, line: 32, type: !7)
!107 = distinct !DILexicalBlock(scope: !100, file: !9, line: 32, column: 5)
!108 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 41, type: !109, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!109 = !DISubroutineType(types: !110)
!110 = !{!7, !7, !111}
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 64)
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!113 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!114 = !DILocalVariable(name: "argc", arg: 1, scope: !108, file: !9, line: 41, type: !7)
!115 = !DILocation(line: 41, column: 14, scope: !108)
!116 = !DILocalVariable(name: "argv", arg: 2, scope: !108, file: !9, line: 41, type: !111)
!117 = !DILocation(line: 41, column: 26, scope: !108)
!118 = !DILocation(line: 42, column: 9, scope: !119)
!119 = distinct !DILexicalBlock(scope: !108, file: !9, line: 42, column: 9)
!120 = !DILocation(line: 42, column: 14, scope: !119)
!121 = !DILocation(line: 42, column: 9, scope: !108)
!122 = !DILocation(line: 43, column: 9, scope: !123)
!123 = distinct !DILexicalBlock(scope: !119, file: !9, line: 42, column: 20)
!124 = !DILocalVariable(name: "k", scope: !108, file: !9, line: 46, type: !7)
!125 = !DILocation(line: 46, column: 9, scope: !108)
!126 = !DILocation(line: 46, column: 18, scope: !108)
!127 = !DILocation(line: 46, column: 13, scope: !108)
!128 = !DILocalVariable(name: "n", scope: !108, file: !9, line: 47, type: !7)
!129 = !DILocation(line: 47, column: 9, scope: !108)
!130 = !DILocation(line: 47, column: 13, scope: !108)
!131 = !DILocation(line: 47, column: 18, scope: !108)
!132 = !DILocation(line: 49, column: 9, scope: !133)
!133 = distinct !DILexicalBlock(scope: !108, file: !9, line: 49, column: 9)
!134 = !DILocation(line: 49, column: 11, scope: !133)
!135 = !DILocation(line: 49, column: 15, scope: !133)
!136 = !DILocation(line: 49, column: 18, scope: !133)
!137 = !DILocation(line: 49, column: 22, scope: !133)
!138 = !DILocation(line: 49, column: 20, scope: !133)
!139 = !DILocation(line: 49, column: 9, scope: !108)
!140 = !DILocation(line: 50, column: 9, scope: !141)
!141 = distinct !DILexicalBlock(scope: !133, file: !9, line: 49, column: 25)
!142 = !DILocalVariable(name: "arr", scope: !108, file: !9, line: 53, type: !6)
!143 = !DILocation(line: 53, column: 10, scope: !108)
!144 = !DILocation(line: 53, column: 30, scope: !108)
!145 = !DILocation(line: 53, column: 32, scope: !108)
!146 = !DILocation(line: 53, column: 23, scope: !108)
!147 = !DILocation(line: 53, column: 16, scope: !108)
!148 = !DILocation(line: 54, column: 10, scope: !149)
!149 = distinct !DILexicalBlock(scope: !108, file: !9, line: 54, column: 9)
!150 = !DILocation(line: 54, column: 9, scope: !108)
!151 = !DILocation(line: 55, column: 9, scope: !152)
!152 = distinct !DILexicalBlock(scope: !149, file: !9, line: 54, column: 15)
!153 = !DILocalVariable(name: "i", scope: !154, file: !9, line: 58, type: !7)
!154 = distinct !DILexicalBlock(scope: !108, file: !9, line: 58, column: 5)
!155 = !DILocation(line: 58, column: 14, scope: !154)
!156 = !DILocation(line: 58, column: 10, scope: !154)
!157 = !DILocation(line: 58, column: 21, scope: !158)
!158 = distinct !DILexicalBlock(scope: !154, file: !9, line: 58, column: 5)
!159 = !DILocation(line: 58, column: 25, scope: !158)
!160 = !DILocation(line: 58, column: 23, scope: !158)
!161 = !DILocation(line: 58, column: 5, scope: !154)
!162 = !DILocation(line: 59, column: 23, scope: !163)
!163 = distinct !DILexicalBlock(scope: !158, file: !9, line: 58, column: 33)
!164 = !DILocation(line: 59, column: 28, scope: !163)
!165 = !DILocation(line: 59, column: 30, scope: !163)
!166 = !DILocation(line: 59, column: 18, scope: !163)
!167 = !DILocation(line: 59, column: 9, scope: !163)
!168 = !DILocation(line: 59, column: 13, scope: !163)
!169 = !DILocation(line: 59, column: 16, scope: !163)
!170 = !DILocation(line: 60, column: 5, scope: !163)
!171 = !DILocation(line: 58, column: 28, scope: !158)
!172 = !DILocation(line: 58, column: 5, scope: !158)
!173 = distinct !{!173, !161, !174}
!174 = !DILocation(line: 60, column: 5, scope: !154)
!175 = !DILocation(line: 62, column: 17, scope: !108)
!176 = !DILocation(line: 62, column: 22, scope: !108)
!177 = !DILocation(line: 62, column: 5, scope: !108)
!178 = !DILocalVariable(name: "kth", scope: !108, file: !9, line: 64, type: !7)
!179 = !DILocation(line: 64, column: 9, scope: !108)
!180 = !DILocation(line: 64, column: 15, scope: !108)
!181 = !DILocation(line: 64, column: 19, scope: !108)
!182 = !DILocation(line: 64, column: 21, scope: !108)
!183 = !DILocation(line: 66, column: 14, scope: !108)
!184 = !DILocation(line: 66, column: 12, scope: !108)
!185 = !DILocation(line: 68, column: 10, scope: !108)
!186 = !DILocation(line: 68, column: 5, scope: !108)
!187 = !DILocation(line: 70, column: 5, scope: !108)
!188 = !DILocation(line: 71, column: 5, scope: !108)
!189 = !DILocation(line: 72, column: 1, scope: !108)

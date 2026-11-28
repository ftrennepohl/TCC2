; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/binary_search_17.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/binary_search_17.c"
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
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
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
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %target = alloca i32, align 4
  %found_index = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %8 = load i32, i32* %argc.addr, align 4, !dbg !25
  %cmp = icmp sle i32 %8, 1, !dbg !27
  %9 = load i32, i32* @x
  %10 = load i32, i32* @y
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp, label %if.then, label %if.end, !dbg !28

if.then:                                          ; preds = %originalBBpart2
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB10, label %originalBB10alteredBB

originalBB10:                                     ; preds = %if.then, %originalBB10alteredBB
  store i32 1, i32* %retval, align 4, !dbg !29
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart212, label %originalBB10alteredBB

originalBBpart212:                                ; preds = %originalBB10
  br label %return, !dbg !29

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %count, metadata !31, metadata !DIExpression()), !dbg !32
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBB14, label %originalBB14alteredBB

originalBB14:                                     ; preds = %if.end, %originalBB14alteredBB
  %41 = load i32, i32* %argc.addr, align 4, !dbg !33
  %sub = sub nsw i32 %41, 1, !dbg !34
  store i32 %sub, i32* %count, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !35, metadata !DIExpression()), !dbg !36
  %42 = load i32, i32* %count, align 4, !dbg !37
  %conv = sext i32 %42 to i64, !dbg !37
  %mul = mul i64 %conv, 4, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %43 = bitcast i8* %call to i32*, !dbg !40
  store i32* %43, i32** %arr, align 8, !dbg !36
  %44 = load i32*, i32** %arr, align 8, !dbg !41
  %tobool = icmp ne i32* %44, null, !dbg !41
  %45 = load i32, i32* @x
  %46 = load i32, i32* @y
  %47 = sub i32 %45, 1
  %48 = mul i32 %45, %47
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %46, 10
  %52 = or i1 %50, %51
  br i1 %52, label %originalBBpart224, label %originalBB14alteredBB

originalBBpart224:                                ; preds = %originalBB14
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !43

if.then1:                                         ; preds = %originalBBpart224
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = sub i32 %53, 1
  %56 = mul i32 %53, %55
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %54, 10
  %60 = or i1 %58, %59
  br i1 %60, label %originalBB26, label %originalBB26alteredBB

originalBB26:                                     ; preds = %if.then1, %originalBB26alteredBB
  store i32 1, i32* %retval, align 4, !dbg !44
  %61 = load i32, i32* @x
  %62 = load i32, i32* @y
  %63 = sub i32 %61, 1
  %64 = mul i32 %61, %63
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %62, 10
  %68 = or i1 %66, %67
  br i1 %68, label %originalBBpart228, label %originalBB26alteredBB

originalBBpart228:                                ; preds = %originalBB26
  br label %return, !dbg !44

if.end2:                                          ; preds = %originalBBpart224
  call void @llvm.dbg.declare(metadata i32* %i, metadata !46, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %i, align 4, !dbg !48
  br label %for.cond, !dbg !49

for.cond:                                         ; preds = %for.inc, %if.end2
  %69 = load i32, i32* %i, align 4, !dbg !50
  %70 = load i32, i32* %count, align 4, !dbg !52
  %cmp3 = icmp slt i32 %69, %70, !dbg !53
  br i1 %cmp3, label %for.body, label %for.end, !dbg !54

for.body:                                         ; preds = %for.cond
  %71 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %72 = load i32, i32* %i, align 4, !dbg !57
  %add = add nsw i32 %72, 1, !dbg !58
  %idxprom = sext i32 %add to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %71, i64 %idxprom, !dbg !55
  %73 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %73), !dbg !59
  %74 = load i32*, i32** %arr, align 8, !dbg !60
  %75 = load i32, i32* %i, align 4, !dbg !61
  %idxprom6 = sext i32 %75 to i64, !dbg !60
  %arrayidx7 = getelementptr inbounds i32, i32* %74, i64 %idxprom6, !dbg !60
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !62
  br label %for.inc, !dbg !63

for.inc:                                          ; preds = %for.body
  %76 = load i32, i32* %i, align 4, !dbg !64
  %inc = add nsw i32 %76, 1, !dbg !64
  store i32 %inc, i32* %i, align 4, !dbg !64
  br label %for.cond, !dbg !65, !llvm.loop !66

for.end:                                          ; preds = %for.cond
  %77 = load i32*, i32** %arr, align 8, !dbg !68
  %78 = load i32, i32* %count, align 4, !dbg !69
  call void @bubble_sort(i32* %77, i32 %78), !dbg !70
  call void @llvm.dbg.declare(metadata i32* %target, metadata !71, metadata !DIExpression()), !dbg !72
  store i32 17, i32* %target, align 4, !dbg !72
  call void @llvm.dbg.declare(metadata i32* %found_index, metadata !73, metadata !DIExpression()), !dbg !74
  %79 = load i32*, i32** %arr, align 8, !dbg !75
  %80 = load i32, i32* %count, align 4, !dbg !76
  %81 = load i32, i32* %target, align 4, !dbg !77
  %call8 = call i32 @binary_search(i32* %79, i32 %80, i32 %81), !dbg !78
  store i32 %call8, i32* %found_index, align 4, !dbg !74
  %82 = load i32, i32* %found_index, align 4, !dbg !79
  store i32 %82, i32* @result, align 4, !dbg !80
  %83 = load i32*, i32** %arr, align 8, !dbg !81
  %84 = bitcast i32* %83 to i8*, !dbg !81
  call void @free(i8* %84), !dbg !82
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !83
  store i32 0, i32* %retval, align 4, !dbg !84
  br label %return, !dbg !84

return:                                           ; preds = %for.end, %originalBBpart228, %originalBBpart212
  %85 = load i32, i32* %retval, align 4, !dbg !85
  ret i32 %85, !dbg !85

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %countalteredBB = alloca i32, align 4
  %arralteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  %targetalteredBB = alloca i32, align 4
  %found_indexalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !86, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !92, metadata !DIExpression()), !dbg !24
  %86 = load i32, i32* %argc.addralteredBB, align 4, !dbg !25
  %cmpalteredBB = icmp sle i32 %86, 1, !dbg !27
  br label %originalBB

originalBB10alteredBB:                            ; preds = %originalBB10, %if.then
  store i32 1, i32* %retval, align 4, !dbg !29
  br label %originalBB10

originalBB14alteredBB:                            ; preds = %originalBB14, %if.end
  %87 = load i32, i32* %argc.addr, align 4, !dbg !33
  %_ = sub i32 0, %87
  %gen = add i32 %_, 1
  %_15 = shl i32 %87, 1
  %_16 = shl i32 %87, 1
  %subalteredBB = sub nsw i32 %87, 1, !dbg !34
  store i32 %subalteredBB, i32* %count, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata !4, metadata !93, metadata !DIExpression()), !dbg !36
  %88 = load i32, i32* %count, align 4, !dbg !37
  %convalteredBB = sext i32 %88 to i64, !dbg !37
  %_17 = shl i64 %convalteredBB, 4
  %_18 = sub i64 %convalteredBB, 4
  %gen19 = mul i64 %_18, 4
  %_20 = shl i64 %convalteredBB, 4
  %_21 = sub i64 %convalteredBB, 4
  %gen22 = mul i64 %_21, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !38
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !39
  %89 = bitcast i8* %callalteredBB to i32*, !dbg !40
  store i32* %89, i32** %arr, align 8, !dbg !36
  %90 = load i32*, i32** %arr, align 8, !dbg !41
  %toboolalteredBB = icmp ne i32* %90, null, !dbg !41
  br label %originalBB14

originalBB26alteredBB:                            ; preds = %originalBB26, %if.then1
  store i32 1, i32* %retval, align 4, !dbg !44
  br label %originalBB26
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal void @bubble_sort(i32* %arr, i32 %n) #0 !dbg !99 {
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
  %tmp = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !102, metadata !DIExpression()), !dbg !103
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !104, metadata !DIExpression()), !dbg !105
  call void @llvm.dbg.declare(metadata i32* %i, metadata !106, metadata !DIExpression()), !dbg !108
  store i32 0, i32* %i, align 4, !dbg !108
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
  br label %for.cond, !dbg !109

for.cond:                                         ; preds = %for.inc19, %originalBBpart2
  %16 = load i32, i32* %i, align 4, !dbg !110
  %17 = load i32, i32* %n.addr, align 4, !dbg !112
  %sub = sub nsw i32 %17, 1, !dbg !113
  %cmp = icmp slt i32 %16, %sub, !dbg !114
  br i1 %cmp, label %for.body, label %for.end21, !dbg !115

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %j, metadata !116, metadata !DIExpression()), !dbg !119
  store i32 0, i32* %j, align 4, !dbg !119
  br label %for.cond1, !dbg !120

for.cond1:                                        ; preds = %for.inc, %for.body
  %18 = load i32, i32* %j, align 4, !dbg !121
  %19 = load i32, i32* %n.addr, align 4, !dbg !123
  %20 = load i32, i32* %i, align 4, !dbg !124
  %sub2 = sub nsw i32 %19, %20, !dbg !125
  %sub3 = sub nsw i32 %sub2, 1, !dbg !126
  %cmp4 = icmp slt i32 %18, %sub3, !dbg !127
  br i1 %cmp4, label %for.body5, label %for.end, !dbg !128

for.body5:                                        ; preds = %for.cond1
  %21 = load i32, i32* @x.1
  %22 = load i32, i32* @y.2
  %23 = sub i32 %21, 1
  %24 = mul i32 %21, %23
  %25 = urem i32 %24, 2
  %26 = icmp eq i32 %25, 0
  %27 = icmp slt i32 %22, 10
  %28 = or i1 %26, %27
  br i1 %28, label %originalBB22, label %originalBB22alteredBB

originalBB22:                                     ; preds = %for.body5, %originalBB22alteredBB
  %29 = load i32*, i32** %arr.addr, align 8, !dbg !129
  %30 = load i32, i32* %j, align 4, !dbg !132
  %idxprom = sext i32 %30 to i64, !dbg !129
  %arrayidx = getelementptr inbounds i32, i32* %29, i64 %idxprom, !dbg !129
  %31 = load i32, i32* %arrayidx, align 4, !dbg !129
  %32 = load i32*, i32** %arr.addr, align 8, !dbg !133
  %33 = load i32, i32* %j, align 4, !dbg !134
  %add = add nsw i32 %33, 1, !dbg !135
  %idxprom6 = sext i32 %add to i64, !dbg !133
  %arrayidx7 = getelementptr inbounds i32, i32* %32, i64 %idxprom6, !dbg !133
  %34 = load i32, i32* %arrayidx7, align 4, !dbg !133
  %cmp8 = icmp sgt i32 %31, %34, !dbg !136
  %35 = load i32, i32* @x.1
  %36 = load i32, i32* @y.2
  %37 = sub i32 %35, 1
  %38 = mul i32 %35, %37
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %36, 10
  %42 = or i1 %40, %41
  br i1 %42, label %originalBBpart232, label %originalBB22alteredBB

originalBBpart232:                                ; preds = %originalBB22
  br i1 %cmp8, label %if.then, label %if.end, !dbg !137

if.then:                                          ; preds = %originalBBpart232
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !138, metadata !DIExpression()), !dbg !140
  %43 = load i32, i32* @x.1
  %44 = load i32, i32* @y.2
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBB34, label %originalBB34alteredBB

originalBB34:                                     ; preds = %if.then, %originalBB34alteredBB
  %51 = load i32*, i32** %arr.addr, align 8, !dbg !141
  %52 = load i32, i32* %j, align 4, !dbg !142
  %idxprom9 = sext i32 %52 to i64, !dbg !141
  %arrayidx10 = getelementptr inbounds i32, i32* %51, i64 %idxprom9, !dbg !141
  %53 = load i32, i32* %arrayidx10, align 4, !dbg !141
  store i32 %53, i32* %tmp, align 4, !dbg !140
  %54 = load i32*, i32** %arr.addr, align 8, !dbg !143
  %55 = load i32, i32* %j, align 4, !dbg !144
  %add11 = add nsw i32 %55, 1, !dbg !145
  %idxprom12 = sext i32 %add11 to i64, !dbg !143
  %arrayidx13 = getelementptr inbounds i32, i32* %54, i64 %idxprom12, !dbg !143
  %56 = load i32, i32* %arrayidx13, align 4, !dbg !143
  %57 = load i32*, i32** %arr.addr, align 8, !dbg !146
  %58 = load i32, i32* %j, align 4, !dbg !147
  %idxprom14 = sext i32 %58 to i64, !dbg !146
  %arrayidx15 = getelementptr inbounds i32, i32* %57, i64 %idxprom14, !dbg !146
  store i32 %56, i32* %arrayidx15, align 4, !dbg !148
  %59 = load i32, i32* %tmp, align 4, !dbg !149
  %60 = load i32*, i32** %arr.addr, align 8, !dbg !150
  %61 = load i32, i32* %j, align 4, !dbg !151
  %add16 = add nsw i32 %61, 1, !dbg !152
  %idxprom17 = sext i32 %add16 to i64, !dbg !150
  %arrayidx18 = getelementptr inbounds i32, i32* %60, i64 %idxprom17, !dbg !150
  store i32 %59, i32* %arrayidx18, align 4, !dbg !153
  %62 = load i32, i32* @x.1
  %63 = load i32, i32* @y.2
  %64 = sub i32 %62, 1
  %65 = mul i32 %62, %64
  %66 = urem i32 %65, 2
  %67 = icmp eq i32 %66, 0
  %68 = icmp slt i32 %63, 10
  %69 = or i1 %67, %68
  br i1 %69, label %originalBBpart255, label %originalBB34alteredBB

originalBBpart255:                                ; preds = %originalBB34
  br label %if.end, !dbg !154

if.end:                                           ; preds = %originalBBpart255, %originalBBpart232
  br label %for.inc, !dbg !155

for.inc:                                          ; preds = %if.end
  %70 = load i32, i32* %j, align 4, !dbg !156
  %inc = add nsw i32 %70, 1, !dbg !156
  store i32 %inc, i32* %j, align 4, !dbg !156
  br label %for.cond1, !dbg !157, !llvm.loop !158

for.end:                                          ; preds = %for.cond1
  br label %for.inc19, !dbg !160

for.inc19:                                        ; preds = %for.end
  %71 = load i32, i32* %i, align 4, !dbg !161
  %inc20 = add nsw i32 %71, 1, !dbg !161
  store i32 %inc20, i32* %i, align 4, !dbg !161
  br label %for.cond, !dbg !162, !llvm.loop !163

for.end21:                                        ; preds = %for.cond
  ret void, !dbg !165

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %arr.addralteredBB = alloca i32*, align 8
  %n.addralteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %jalteredBB = alloca i32, align 4
  %tmpalteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !166, metadata !DIExpression()), !dbg !103
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !172, metadata !DIExpression()), !dbg !105
  call void @llvm.dbg.declare(metadata i32* %ialteredBB, metadata !173, metadata !DIExpression()), !dbg !108
  store i32 0, i32* %ialteredBB, align 4, !dbg !108
  br label %originalBB

originalBB22alteredBB:                            ; preds = %originalBB22, %for.body5
  %72 = load i32*, i32** %arr.addr, align 8, !dbg !129
  %73 = load i32, i32* %j, align 4, !dbg !132
  %idxpromalteredBB = sext i32 %73 to i64, !dbg !129
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %72, i64 %idxpromalteredBB, !dbg !129
  %74 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !129
  %75 = load i32*, i32** %arr.addr, align 8, !dbg !133
  %76 = load i32, i32* %j, align 4, !dbg !134
  %_ = sub i32 %76, 1
  %gen = mul i32 %_, 1
  %_23 = shl i32 %76, 1
  %_24 = sub i32 0, %76
  %gen25 = add i32 %_24, 1
  %_26 = shl i32 %76, 1
  %_27 = sub i32 0, %76
  %gen28 = add i32 %_27, 1
  %_29 = sub i32 %76, 1
  %gen30 = mul i32 %_29, 1
  %addalteredBB = add nsw i32 %76, 1, !dbg !135
  %idxprom6alteredBB = sext i32 %addalteredBB to i64, !dbg !133
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %75, i64 %idxprom6alteredBB, !dbg !133
  %77 = load i32, i32* %arrayidx7alteredBB, align 4, !dbg !133
  %cmp8alteredBB = icmp sgt i32 %74, %77, !dbg !136
  br label %originalBB22

originalBB34alteredBB:                            ; preds = %originalBB34, %if.then
  %78 = load i32*, i32** %arr.addr, align 8, !dbg !141
  %79 = load i32, i32* %j, align 4, !dbg !142
  %idxprom9alteredBB = sext i32 %79 to i64, !dbg !141
  %arrayidx10alteredBB = getelementptr inbounds i32, i32* %78, i64 %idxprom9alteredBB, !dbg !141
  %80 = load i32, i32* %arrayidx10alteredBB, align 4, !dbg !141
  store i32 %80, i32* %tmp, align 4, !dbg !140
  %81 = load i32*, i32** %arr.addr, align 8, !dbg !143
  %82 = load i32, i32* %j, align 4, !dbg !144
  %_35 = shl i32 %82, 1
  %_36 = sub i32 %82, 1
  %gen37 = mul i32 %_36, 1
  %_38 = sub i32 0, %82
  %gen39 = add i32 %_38, 1
  %_40 = sub i32 0, %82
  %gen41 = add i32 %_40, 1
  %_42 = shl i32 %82, 1
  %_43 = sub i32 0, %82
  %gen44 = add i32 %_43, 1
  %_45 = sub i32 %82, 1
  %gen46 = mul i32 %_45, 1
  %_47 = sub i32 0, %82
  %gen48 = add i32 %_47, 1
  %_49 = shl i32 %82, 1
  %add11alteredBB = add nsw i32 %82, 1, !dbg !145
  %idxprom12alteredBB = sext i32 %add11alteredBB to i64, !dbg !143
  %arrayidx13alteredBB = getelementptr inbounds i32, i32* %81, i64 %idxprom12alteredBB, !dbg !143
  %83 = load i32, i32* %arrayidx13alteredBB, align 4, !dbg !143
  %84 = load i32*, i32** %arr.addr, align 8, !dbg !146
  %85 = load i32, i32* %j, align 4, !dbg !147
  %idxprom14alteredBB = sext i32 %85 to i64, !dbg !146
  %arrayidx15alteredBB = getelementptr inbounds i32, i32* %84, i64 %idxprom14alteredBB, !dbg !146
  store i32 %83, i32* %arrayidx15alteredBB, align 4, !dbg !148
  %86 = load i32, i32* %tmp, align 4, !dbg !149
  %87 = load i32*, i32** %arr.addr, align 8, !dbg !150
  %88 = load i32, i32* %j, align 4, !dbg !151
  %_50 = sub i32 %88, 1
  %gen51 = mul i32 %_50, 1
  %_52 = sub i32 0, %88
  %gen53 = add i32 %_52, 1
  %add16alteredBB = add nsw i32 %88, 1, !dbg !152
  %idxprom17alteredBB = sext i32 %add16alteredBB to i64, !dbg !150
  %arrayidx18alteredBB = getelementptr inbounds i32, i32* %87, i64 %idxprom17alteredBB, !dbg !150
  store i32 %86, i32* %arrayidx18alteredBB, align 4, !dbg !153
  br label %originalBB34
}

; Function Attrs: noinline nounwind uwtable
define internal i32 @binary_search(i32* %arr, i32 %n, i32 %target) #0 !dbg !175 {
entry:
  %retval = alloca i32, align 4
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %target.addr = alloca i32, align 4
  %left = alloca i32, align 4
  %right = alloca i32, align 4
  %mid = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !178, metadata !DIExpression()), !dbg !179
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !180, metadata !DIExpression()), !dbg !181
  store i32 %target, i32* %target.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %target.addr, metadata !182, metadata !DIExpression()), !dbg !183
  call void @llvm.dbg.declare(metadata i32* %left, metadata !184, metadata !DIExpression()), !dbg !185
  store i32 0, i32* %left, align 4, !dbg !185
  call void @llvm.dbg.declare(metadata i32* %right, metadata !186, metadata !DIExpression()), !dbg !187
  %0 = load i32, i32* %n.addr, align 4, !dbg !188
  %sub = sub nsw i32 %0, 1, !dbg !189
  store i32 %sub, i32* %right, align 4, !dbg !187
  br label %while.cond, !dbg !190

while.cond:                                       ; preds = %originalBBpart2, %entry
  %1 = load i32, i32* %left, align 4, !dbg !191
  %2 = load i32, i32* %right, align 4, !dbg !192
  %cmp = icmp sle i32 %1, %2, !dbg !193
  br i1 %cmp, label %while.body, label %while.end, !dbg !190

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata i32* %mid, metadata !194, metadata !DIExpression()), !dbg !196
  %3 = load i32, i32* %left, align 4, !dbg !197
  %4 = load i32, i32* %right, align 4, !dbg !198
  %5 = load i32, i32* %left, align 4, !dbg !199
  %sub1 = sub nsw i32 %4, %5, !dbg !200
  %div = sdiv i32 %sub1, 2, !dbg !201
  %add = add nsw i32 %3, %div, !dbg !202
  store i32 %add, i32* %mid, align 4, !dbg !196
  %6 = load i32*, i32** %arr.addr, align 8, !dbg !203
  %7 = load i32, i32* %mid, align 4, !dbg !205
  %idxprom = sext i32 %7 to i64, !dbg !203
  %arrayidx = getelementptr inbounds i32, i32* %6, i64 %idxprom, !dbg !203
  %8 = load i32, i32* %arrayidx, align 4, !dbg !203
  %9 = load i32, i32* %target.addr, align 4, !dbg !206
  %cmp2 = icmp eq i32 %8, %9, !dbg !207
  br i1 %cmp2, label %if.then, label %if.else, !dbg !208

if.then:                                          ; preds = %while.body
  %10 = load i32, i32* %mid, align 4, !dbg !209
  store i32 %10, i32* %retval, align 4, !dbg !211
  br label %return, !dbg !211

if.else:                                          ; preds = %while.body
  %11 = load i32*, i32** %arr.addr, align 8, !dbg !212
  %12 = load i32, i32* %mid, align 4, !dbg !214
  %idxprom3 = sext i32 %12 to i64, !dbg !212
  %arrayidx4 = getelementptr inbounds i32, i32* %11, i64 %idxprom3, !dbg !212
  %13 = load i32, i32* %arrayidx4, align 4, !dbg !212
  %14 = load i32, i32* %target.addr, align 4, !dbg !215
  %cmp5 = icmp slt i32 %13, %14, !dbg !216
  br i1 %cmp5, label %if.then6, label %if.else8, !dbg !217

if.then6:                                         ; preds = %if.else
  %15 = load i32, i32* %mid, align 4, !dbg !218
  %add7 = add nsw i32 %15, 1, !dbg !220
  store i32 %add7, i32* %left, align 4, !dbg !221
  br label %if.end, !dbg !222

if.else8:                                         ; preds = %if.else
  %16 = load i32, i32* %mid, align 4, !dbg !223
  %sub9 = sub nsw i32 %16, 1, !dbg !225
  store i32 %sub9, i32* %right, align 4, !dbg !226
  br label %if.end

if.end:                                           ; preds = %if.else8, %if.then6
  br label %if.end10

if.end10:                                         ; preds = %if.end
  %17 = load i32, i32* @x.3
  %18 = load i32, i32* @y.4
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end10, %originalBBalteredBB
  %25 = load i32, i32* @x.3
  %26 = load i32, i32* @y.4
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %while.cond, !dbg !190, !llvm.loop !227

while.end:                                        ; preds = %while.cond
  store i32 -1, i32* %retval, align 4, !dbg !229
  br label %return, !dbg !229

return:                                           ; preds = %while.end, %if.then
  %33 = load i32, i32* @x.3
  %34 = load i32, i32* @y.4
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBB11, label %originalBB11alteredBB

originalBB11:                                     ; preds = %return, %originalBB11alteredBB
  %41 = load i32, i32* %retval, align 4, !dbg !230
  %42 = load i32, i32* @x.3
  %43 = load i32, i32* @y.4
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBBpart213, label %originalBB11alteredBB

originalBBpart213:                                ; preds = %originalBB11
  ret i32 %41, !dbg !230

originalBBalteredBB:                              ; preds = %originalBB, %if.end10
  br label %originalBB

originalBB11alteredBB:                            ; preds = %originalBB11, %return
  %50 = load i32, i32* %retval, align 4, !dbg !230
  br label %originalBB11
}

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/binary_search_17.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/binary_search_17.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 57, type: !16, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 57, type: !7)
!22 = !DILocation(line: 57, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 57, type: !18)
!24 = !DILocation(line: 57, column: 26, scope: !15)
!25 = !DILocation(line: 58, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 58, column: 9)
!27 = !DILocation(line: 58, column: 14, scope: !26)
!28 = !DILocation(line: 58, column: 9, scope: !15)
!29 = !DILocation(line: 59, column: 9, scope: !30)
!30 = distinct !DILexicalBlock(scope: !26, file: !10, line: 58, column: 20)
!31 = !DILocalVariable(name: "count", scope: !15, file: !10, line: 62, type: !7)
!32 = !DILocation(line: 62, column: 9, scope: !15)
!33 = !DILocation(line: 62, column: 17, scope: !15)
!34 = !DILocation(line: 62, column: 22, scope: !15)
!35 = !DILocalVariable(name: "arr", scope: !15, file: !10, line: 63, type: !6)
!36 = !DILocation(line: 63, column: 10, scope: !15)
!37 = !DILocation(line: 63, column: 47, scope: !15)
!38 = !DILocation(line: 63, column: 53, scope: !15)
!39 = !DILocation(line: 63, column: 24, scope: !15)
!40 = !DILocation(line: 63, column: 16, scope: !15)
!41 = !DILocation(line: 64, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !15, file: !10, line: 64, column: 9)
!43 = !DILocation(line: 64, column: 9, scope: !15)
!44 = !DILocation(line: 65, column: 9, scope: !45)
!45 = distinct !DILexicalBlock(scope: !42, file: !10, line: 64, column: 15)
!46 = !DILocalVariable(name: "i", scope: !47, file: !10, line: 68, type: !7)
!47 = distinct !DILexicalBlock(scope: !15, file: !10, line: 68, column: 5)
!48 = !DILocation(line: 68, column: 14, scope: !47)
!49 = !DILocation(line: 68, column: 10, scope: !47)
!50 = !DILocation(line: 68, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !10, line: 68, column: 5)
!52 = !DILocation(line: 68, column: 25, scope: !51)
!53 = !DILocation(line: 68, column: 23, scope: !51)
!54 = !DILocation(line: 68, column: 5, scope: !47)
!55 = !DILocation(line: 69, column: 23, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !10, line: 68, column: 37)
!57 = !DILocation(line: 69, column: 28, scope: !56)
!58 = !DILocation(line: 69, column: 30, scope: !56)
!59 = !DILocation(line: 69, column: 18, scope: !56)
!60 = !DILocation(line: 69, column: 9, scope: !56)
!61 = !DILocation(line: 69, column: 13, scope: !56)
!62 = !DILocation(line: 69, column: 16, scope: !56)
!63 = !DILocation(line: 70, column: 5, scope: !56)
!64 = !DILocation(line: 68, column: 32, scope: !51)
!65 = !DILocation(line: 68, column: 5, scope: !51)
!66 = distinct !{!66, !54, !67}
!67 = !DILocation(line: 70, column: 5, scope: !47)
!68 = !DILocation(line: 72, column: 17, scope: !15)
!69 = !DILocation(line: 72, column: 22, scope: !15)
!70 = !DILocation(line: 72, column: 5, scope: !15)
!71 = !DILocalVariable(name: "target", scope: !15, file: !10, line: 74, type: !7)
!72 = !DILocation(line: 74, column: 9, scope: !15)
!73 = !DILocalVariable(name: "found_index", scope: !15, file: !10, line: 75, type: !7)
!74 = !DILocation(line: 75, column: 9, scope: !15)
!75 = !DILocation(line: 75, column: 37, scope: !15)
!76 = !DILocation(line: 75, column: 42, scope: !15)
!77 = !DILocation(line: 75, column: 49, scope: !15)
!78 = !DILocation(line: 75, column: 23, scope: !15)
!79 = !DILocation(line: 77, column: 14, scope: !15)
!80 = !DILocation(line: 77, column: 12, scope: !15)
!81 = !DILocation(line: 79, column: 10, scope: !15)
!82 = !DILocation(line: 79, column: 5, scope: !15)
!83 = !DILocation(line: 81, column: 5, scope: !15)
!84 = !DILocation(line: 83, column: 5, scope: !15)
!85 = !DILocation(line: 84, column: 1, scope: !15)
!86 = !DILocalVariable(name: "argc", arg: 1, scope: !87, file: !10, line: 57, type: !7)
!87 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 57, type: !16, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !88, retainedNodes: !4)
!88 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !89, splitDebugInlining: false, nameTableKind: None)
!89 = !{!90}
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(name: "result", scope: !88, file: !10, line: 22, type: !7, isLocal: false, isDefinition: true)
!92 = !DILocalVariable(name: "argv", arg: 2, scope: !87, file: !10, line: 57, type: !18)
!93 = !DILocalVariable(name: "arr", scope: !94, file: !10, line: 63, type: !6)
!94 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 57, type: !16, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !95, retainedNodes: !4)
!95 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !96, splitDebugInlining: false, nameTableKind: None)
!96 = !{!97}
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(name: "result", scope: !95, file: !10, line: 22, type: !7, isLocal: false, isDefinition: true)
!99 = distinct !DISubprogram(name: "bubble_sort", scope: !10, file: !10, line: 29, type: !100, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!100 = !DISubroutineType(types: !101)
!101 = !{null, !6, !7}
!102 = !DILocalVariable(name: "arr", arg: 1, scope: !99, file: !10, line: 29, type: !6)
!103 = !DILocation(line: 29, column: 30, scope: !99)
!104 = !DILocalVariable(name: "n", arg: 2, scope: !99, file: !10, line: 29, type: !7)
!105 = !DILocation(line: 29, column: 39, scope: !99)
!106 = !DILocalVariable(name: "i", scope: !107, file: !10, line: 30, type: !7)
!107 = distinct !DILexicalBlock(scope: !99, file: !10, line: 30, column: 5)
!108 = !DILocation(line: 30, column: 14, scope: !107)
!109 = !DILocation(line: 30, column: 10, scope: !107)
!110 = !DILocation(line: 30, column: 21, scope: !111)
!111 = distinct !DILexicalBlock(scope: !107, file: !10, line: 30, column: 5)
!112 = !DILocation(line: 30, column: 25, scope: !111)
!113 = !DILocation(line: 30, column: 27, scope: !111)
!114 = !DILocation(line: 30, column: 23, scope: !111)
!115 = !DILocation(line: 30, column: 5, scope: !107)
!116 = !DILocalVariable(name: "j", scope: !117, file: !10, line: 31, type: !7)
!117 = distinct !DILexicalBlock(scope: !118, file: !10, line: 31, column: 9)
!118 = distinct !DILexicalBlock(scope: !111, file: !10, line: 30, column: 37)
!119 = !DILocation(line: 31, column: 18, scope: !117)
!120 = !DILocation(line: 31, column: 14, scope: !117)
!121 = !DILocation(line: 31, column: 25, scope: !122)
!122 = distinct !DILexicalBlock(scope: !117, file: !10, line: 31, column: 9)
!123 = !DILocation(line: 31, column: 29, scope: !122)
!124 = !DILocation(line: 31, column: 33, scope: !122)
!125 = !DILocation(line: 31, column: 31, scope: !122)
!126 = !DILocation(line: 31, column: 35, scope: !122)
!127 = !DILocation(line: 31, column: 27, scope: !122)
!128 = !DILocation(line: 31, column: 9, scope: !117)
!129 = !DILocation(line: 32, column: 17, scope: !130)
!130 = distinct !DILexicalBlock(scope: !131, file: !10, line: 32, column: 17)
!131 = distinct !DILexicalBlock(scope: !122, file: !10, line: 31, column: 45)
!132 = !DILocation(line: 32, column: 21, scope: !130)
!133 = !DILocation(line: 32, column: 26, scope: !130)
!134 = !DILocation(line: 32, column: 30, scope: !130)
!135 = !DILocation(line: 32, column: 32, scope: !130)
!136 = !DILocation(line: 32, column: 24, scope: !130)
!137 = !DILocation(line: 32, column: 17, scope: !131)
!138 = !DILocalVariable(name: "tmp", scope: !139, file: !10, line: 33, type: !7)
!139 = distinct !DILexicalBlock(scope: !130, file: !10, line: 32, column: 38)
!140 = !DILocation(line: 33, column: 21, scope: !139)
!141 = !DILocation(line: 33, column: 27, scope: !139)
!142 = !DILocation(line: 33, column: 31, scope: !139)
!143 = !DILocation(line: 34, column: 26, scope: !139)
!144 = !DILocation(line: 34, column: 30, scope: !139)
!145 = !DILocation(line: 34, column: 32, scope: !139)
!146 = !DILocation(line: 34, column: 17, scope: !139)
!147 = !DILocation(line: 34, column: 21, scope: !139)
!148 = !DILocation(line: 34, column: 24, scope: !139)
!149 = !DILocation(line: 35, column: 30, scope: !139)
!150 = !DILocation(line: 35, column: 17, scope: !139)
!151 = !DILocation(line: 35, column: 21, scope: !139)
!152 = !DILocation(line: 35, column: 23, scope: !139)
!153 = !DILocation(line: 35, column: 28, scope: !139)
!154 = !DILocation(line: 36, column: 13, scope: !139)
!155 = !DILocation(line: 37, column: 9, scope: !131)
!156 = !DILocation(line: 31, column: 40, scope: !122)
!157 = !DILocation(line: 31, column: 9, scope: !122)
!158 = distinct !{!158, !128, !159}
!159 = !DILocation(line: 37, column: 9, scope: !117)
!160 = !DILocation(line: 38, column: 5, scope: !118)
!161 = !DILocation(line: 30, column: 32, scope: !111)
!162 = !DILocation(line: 30, column: 5, scope: !111)
!163 = distinct !{!163, !115, !164}
!164 = !DILocation(line: 38, column: 5, scope: !107)
!165 = !DILocation(line: 39, column: 1, scope: !99)
!166 = !DILocalVariable(name: "arr", arg: 1, scope: !167, file: !10, line: 29, type: !6)
!167 = distinct !DISubprogram(name: "bubble_sort", scope: !10, file: !10, line: 29, type: !100, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !168, retainedNodes: !4)
!168 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !169, splitDebugInlining: false, nameTableKind: None)
!169 = !{!170}
!170 = !DIGlobalVariableExpression(var: !171, expr: !DIExpression())
!171 = distinct !DIGlobalVariable(name: "result", scope: !168, file: !10, line: 22, type: !7, isLocal: false, isDefinition: true)
!172 = !DILocalVariable(name: "n", arg: 2, scope: !167, file: !10, line: 29, type: !7)
!173 = !DILocalVariable(name: "i", scope: !174, file: !10, line: 30, type: !7)
!174 = distinct !DILexicalBlock(scope: !167, file: !10, line: 30, column: 5)
!175 = distinct !DISubprogram(name: "binary_search", scope: !10, file: !10, line: 41, type: !176, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!176 = !DISubroutineType(types: !177)
!177 = !{!7, !6, !7, !7}
!178 = !DILocalVariable(name: "arr", arg: 1, scope: !175, file: !10, line: 41, type: !6)
!179 = !DILocation(line: 41, column: 31, scope: !175)
!180 = !DILocalVariable(name: "n", arg: 2, scope: !175, file: !10, line: 41, type: !7)
!181 = !DILocation(line: 41, column: 40, scope: !175)
!182 = !DILocalVariable(name: "target", arg: 3, scope: !175, file: !10, line: 41, type: !7)
!183 = !DILocation(line: 41, column: 47, scope: !175)
!184 = !DILocalVariable(name: "left", scope: !175, file: !10, line: 42, type: !7)
!185 = !DILocation(line: 42, column: 9, scope: !175)
!186 = !DILocalVariable(name: "right", scope: !175, file: !10, line: 43, type: !7)
!187 = !DILocation(line: 43, column: 9, scope: !175)
!188 = !DILocation(line: 43, column: 17, scope: !175)
!189 = !DILocation(line: 43, column: 19, scope: !175)
!190 = !DILocation(line: 44, column: 5, scope: !175)
!191 = !DILocation(line: 44, column: 12, scope: !175)
!192 = !DILocation(line: 44, column: 20, scope: !175)
!193 = !DILocation(line: 44, column: 17, scope: !175)
!194 = !DILocalVariable(name: "mid", scope: !195, file: !10, line: 45, type: !7)
!195 = distinct !DILexicalBlock(scope: !175, file: !10, line: 44, column: 27)
!196 = !DILocation(line: 45, column: 13, scope: !195)
!197 = !DILocation(line: 45, column: 19, scope: !195)
!198 = !DILocation(line: 45, column: 27, scope: !195)
!199 = !DILocation(line: 45, column: 35, scope: !195)
!200 = !DILocation(line: 45, column: 33, scope: !195)
!201 = !DILocation(line: 45, column: 41, scope: !195)
!202 = !DILocation(line: 45, column: 24, scope: !195)
!203 = !DILocation(line: 46, column: 13, scope: !204)
!204 = distinct !DILexicalBlock(scope: !195, file: !10, line: 46, column: 13)
!205 = !DILocation(line: 46, column: 17, scope: !204)
!206 = !DILocation(line: 46, column: 25, scope: !204)
!207 = !DILocation(line: 46, column: 22, scope: !204)
!208 = !DILocation(line: 46, column: 13, scope: !195)
!209 = !DILocation(line: 47, column: 20, scope: !210)
!210 = distinct !DILexicalBlock(scope: !204, file: !10, line: 46, column: 33)
!211 = !DILocation(line: 47, column: 13, scope: !210)
!212 = !DILocation(line: 48, column: 20, scope: !213)
!213 = distinct !DILexicalBlock(scope: !204, file: !10, line: 48, column: 20)
!214 = !DILocation(line: 48, column: 24, scope: !213)
!215 = !DILocation(line: 48, column: 31, scope: !213)
!216 = !DILocation(line: 48, column: 29, scope: !213)
!217 = !DILocation(line: 48, column: 20, scope: !204)
!218 = !DILocation(line: 49, column: 20, scope: !219)
!219 = distinct !DILexicalBlock(scope: !213, file: !10, line: 48, column: 39)
!220 = !DILocation(line: 49, column: 24, scope: !219)
!221 = !DILocation(line: 49, column: 18, scope: !219)
!222 = !DILocation(line: 50, column: 9, scope: !219)
!223 = !DILocation(line: 51, column: 21, scope: !224)
!224 = distinct !DILexicalBlock(scope: !213, file: !10, line: 50, column: 16)
!225 = !DILocation(line: 51, column: 25, scope: !224)
!226 = !DILocation(line: 51, column: 19, scope: !224)
!227 = distinct !{!227, !190, !228}
!228 = !DILocation(line: 53, column: 5, scope: !175)
!229 = !DILocation(line: 54, column: 5, scope: !175)
!230 = !DILocation(line: 55, column: 1, scope: !175)

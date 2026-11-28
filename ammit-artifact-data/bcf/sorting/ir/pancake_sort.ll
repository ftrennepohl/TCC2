; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c"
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
@x.5 = common global i32 0
@y.6 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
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
  %cmp = icmp sle i32 %0, 1, !dbg !27
  br i1 %cmp, label %if.then, label %if.end, !dbg !28

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @x
  %2 = load i32, i32* @y
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then, %originalBBalteredBB
  store i32 1, i32* %retval, align 4, !dbg !29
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
  br label %return, !dbg !29

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !31, metadata !DIExpression()), !dbg !32
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB10, label %originalBB10alteredBB

originalBB10:                                     ; preds = %if.end, %originalBB10alteredBB
  %25 = load i32, i32* %argc.addr, align 4, !dbg !33
  %sub = sub nsw i32 %25, 1, !dbg !34
  store i32 %sub, i32* %n, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32** %data, metadata !35, metadata !DIExpression()), !dbg !36
  %26 = load i32, i32* %n, align 4, !dbg !37
  %conv = sext i32 %26 to i64, !dbg !38
  %mul = mul i64 %conv, 4, !dbg !39
  %call = call i8* @malloc(i64 %mul), !dbg !40
  %27 = bitcast i8* %call to i32*, !dbg !41
  store i32* %27, i32** %data, align 8, !dbg !36
  %28 = load i32*, i32** %data, align 8, !dbg !42
  %tobool = icmp ne i32* %28, null, !dbg !42
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 %29, 1
  %32 = mul i32 %29, %31
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %30, 10
  %36 = or i1 %34, %35
  br i1 %36, label %originalBBpart221, label %originalBB10alteredBB

originalBBpart221:                                ; preds = %originalBB10
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !44

if.then1:                                         ; preds = %originalBBpart221
  %37 = load i32, i32* @x
  %38 = load i32, i32* @y
  %39 = sub i32 %37, 1
  %40 = mul i32 %37, %39
  %41 = urem i32 %40, 2
  %42 = icmp eq i32 %41, 0
  %43 = icmp slt i32 %38, 10
  %44 = or i1 %42, %43
  br i1 %44, label %originalBB23, label %originalBB23alteredBB

originalBB23:                                     ; preds = %if.then1, %originalBB23alteredBB
  store i32 1, i32* %retval, align 4, !dbg !45
  %45 = load i32, i32* @x
  %46 = load i32, i32* @y
  %47 = sub i32 %45, 1
  %48 = mul i32 %45, %47
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %46, 10
  %52 = or i1 %50, %51
  br i1 %52, label %originalBBpart225, label %originalBB23alteredBB

originalBBpart225:                                ; preds = %originalBB23
  br label %return, !dbg !45

if.end2:                                          ; preds = %originalBBpart221
  call void @llvm.dbg.declare(metadata i32* %i, metadata !46, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %i, align 4, !dbg !48
  br label %for.cond, !dbg !49

for.cond:                                         ; preds = %for.inc, %if.end2
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = sub i32 %53, 1
  %56 = mul i32 %53, %55
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %54, 10
  %60 = or i1 %58, %59
  br i1 %60, label %originalBB27, label %originalBB27alteredBB

originalBB27:                                     ; preds = %for.cond, %originalBB27alteredBB
  %61 = load i32, i32* %i, align 4, !dbg !50
  %62 = load i32, i32* %n, align 4, !dbg !52
  %cmp3 = icmp slt i32 %61, %62, !dbg !53
  %63 = load i32, i32* @x
  %64 = load i32, i32* @y
  %65 = sub i32 %63, 1
  %66 = mul i32 %63, %65
  %67 = urem i32 %66, 2
  %68 = icmp eq i32 %67, 0
  %69 = icmp slt i32 %64, 10
  %70 = or i1 %68, %69
  br i1 %70, label %originalBBpart229, label %originalBB27alteredBB

originalBBpart229:                                ; preds = %originalBB27
  br i1 %cmp3, label %for.body, label %for.end, !dbg !54

for.body:                                         ; preds = %originalBBpart229
  %71 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %72 = load i32, i32* %i, align 4, !dbg !57
  %add = add nsw i32 %72, 1, !dbg !58
  %idxprom = sext i32 %add to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %71, i64 %idxprom, !dbg !55
  %73 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %73), !dbg !59
  %74 = load i32*, i32** %data, align 8, !dbg !60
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

for.end:                                          ; preds = %originalBBpart229
  %77 = load i32, i32* @x
  %78 = load i32, i32* @y
  %79 = sub i32 %77, 1
  %80 = mul i32 %77, %79
  %81 = urem i32 %80, 2
  %82 = icmp eq i32 %81, 0
  %83 = icmp slt i32 %78, 10
  %84 = or i1 %82, %83
  br i1 %84, label %originalBB31, label %originalBB31alteredBB

originalBB31:                                     ; preds = %for.end, %originalBB31alteredBB
  %85 = load i32*, i32** %data, align 8, !dbg !68
  %86 = load i32, i32* %n, align 4, !dbg !69
  call void @pancake_sort(i32* %85, i32 %86), !dbg !70
  %87 = load i32*, i32** %data, align 8, !dbg !71
  %arrayidx8 = getelementptr inbounds i32, i32* %87, i64 0, !dbg !71
  %88 = load i32, i32* %arrayidx8, align 4, !dbg !71
  store i32 %88, i32* @result, align 4, !dbg !72
  %89 = load i32*, i32** %data, align 8, !dbg !73
  %90 = bitcast i32* %89 to i8*, !dbg !73
  call void @free(i8* %90), !dbg !74
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !75
  store i32 0, i32* %retval, align 4, !dbg !76
  %91 = load i32, i32* @x
  %92 = load i32, i32* @y
  %93 = sub i32 %91, 1
  %94 = mul i32 %91, %93
  %95 = urem i32 %94, 2
  %96 = icmp eq i32 %95, 0
  %97 = icmp slt i32 %92, 10
  %98 = or i1 %96, %97
  br i1 %98, label %originalBBpart233, label %originalBB31alteredBB

originalBBpart233:                                ; preds = %originalBB31
  br label %return, !dbg !76

return:                                           ; preds = %originalBBpart233, %originalBBpart225, %originalBBpart2
  %99 = load i32, i32* @x
  %100 = load i32, i32* @y
  %101 = sub i32 %99, 1
  %102 = mul i32 %99, %101
  %103 = urem i32 %102, 2
  %104 = icmp eq i32 %103, 0
  %105 = icmp slt i32 %100, 10
  %106 = or i1 %104, %105
  br i1 %106, label %originalBB35, label %originalBB35alteredBB

originalBB35:                                     ; preds = %return, %originalBB35alteredBB
  %107 = load i32, i32* %retval, align 4, !dbg !77
  %108 = load i32, i32* @x
  %109 = load i32, i32* @y
  %110 = sub i32 %108, 1
  %111 = mul i32 %108, %110
  %112 = urem i32 %111, 2
  %113 = icmp eq i32 %112, 0
  %114 = icmp slt i32 %109, 10
  %115 = or i1 %113, %114
  br i1 %115, label %originalBBpart237, label %originalBB35alteredBB

originalBBpart237:                                ; preds = %originalBB35
  ret i32 %107, !dbg !77

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !29
  br label %originalBB

originalBB10alteredBB:                            ; preds = %originalBB10, %if.end
  %116 = load i32, i32* %argc.addr, align 4, !dbg !33
  %_ = shl i32 %116, 1
  %_11 = shl i32 %116, 1
  %_12 = sub i32 0, %116
  %gen = add i32 %_12, 1
  %_13 = sub i32 %116, 1
  %gen14 = mul i32 %_13, 1
  %_15 = shl i32 %116, 1
  %_16 = sub i32 %116, 1
  %gen17 = mul i32 %_16, 1
  %subalteredBB = sub nsw i32 %116, 1, !dbg !34
  store i32 %subalteredBB, i32* %n, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata !4, metadata !78, metadata !DIExpression()), !dbg !36
  %117 = load i32, i32* %n, align 4, !dbg !37
  %convalteredBB = sext i32 %117 to i64, !dbg !38
  %_18 = shl i64 %convalteredBB, 4
  %_19 = shl i64 %convalteredBB, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !39
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !40
  %118 = bitcast i8* %callalteredBB to i32*, !dbg !41
  store i32* %118, i32** %data, align 8, !dbg !36
  %119 = load i32*, i32** %data, align 8, !dbg !42
  %toboolalteredBB = icmp ne i32* %119, null, !dbg !42
  br label %originalBB10

originalBB23alteredBB:                            ; preds = %originalBB23, %if.then1
  store i32 1, i32* %retval, align 4, !dbg !45
  br label %originalBB23

originalBB27alteredBB:                            ; preds = %originalBB27, %for.cond
  %120 = load i32, i32* %i, align 4, !dbg !50
  %121 = load i32, i32* %n, align 4, !dbg !52
  %cmp3alteredBB = icmp slt i32 %120, %121, !dbg !53
  br label %originalBB27

originalBB31alteredBB:                            ; preds = %originalBB31, %for.end
  %122 = load i32*, i32** %data, align 8, !dbg !68
  %123 = load i32, i32* %n, align 4, !dbg !69
  call void @pancake_sort(i32* %122, i32 %123), !dbg !70
  %124 = load i32*, i32** %data, align 8, !dbg !71
  %arrayidx8alteredBB = getelementptr inbounds i32, i32* %124, i64 0, !dbg !71
  %125 = load i32, i32* %arrayidx8alteredBB, align 4, !dbg !71
  store i32 %125, i32* @result, align 4, !dbg !72
  %126 = load i32*, i32** %data, align 8, !dbg !73
  %127 = bitcast i32* %126 to i8*, !dbg !73
  call void @free(i8* %127), !dbg !74
  %call9alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !75
  store i32 0, i32* %retval, align 4, !dbg !76
  br label %originalBB31

originalBB35alteredBB:                            ; preds = %originalBB35, %return
  %128 = load i32, i32* %retval, align 4, !dbg !77
  br label %originalBB35
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal void @pancake_sort(i32* %arr, i32 %n) #0 !dbg !84 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %curr_size = alloca i32, align 4
  %max_idx = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !87, metadata !DIExpression()), !dbg !88
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !89, metadata !DIExpression()), !dbg !90
  call void @llvm.dbg.declare(metadata i32* %curr_size, metadata !91, metadata !DIExpression()), !dbg !93
  %0 = load i32, i32* %n.addr, align 4, !dbg !94
  store i32 %0, i32* %curr_size, align 4, !dbg !93
  br label %for.cond, !dbg !95

for.cond:                                         ; preds = %for.inc, %entry
  %1 = load i32, i32* %curr_size, align 4, !dbg !96
  %cmp = icmp sgt i32 %1, 1, !dbg !98
  br i1 %cmp, label %for.body, label %for.end, !dbg !99

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %max_idx, metadata !100, metadata !DIExpression()), !dbg !102
  %2 = load i32*, i32** %arr.addr, align 8, !dbg !103
  %3 = load i32, i32* %curr_size, align 4, !dbg !104
  %call = call i32 @max_index(i32* %2, i32 %3), !dbg !105
  store i32 %call, i32* %max_idx, align 4, !dbg !102
  %4 = load i32, i32* %max_idx, align 4, !dbg !106
  %5 = load i32, i32* %curr_size, align 4, !dbg !108
  %sub = sub nsw i32 %5, 1, !dbg !109
  %cmp1 = icmp eq i32 %4, %sub, !dbg !110
  br i1 %cmp1, label %if.then, label %if.end, !dbg !111

if.then:                                          ; preds = %for.body
  %6 = load i32, i32* @x.1
  %7 = load i32, i32* @y.2
  %8 = sub i32 %6, 1
  %9 = mul i32 %6, %8
  %10 = urem i32 %9, 2
  %11 = icmp eq i32 %10, 0
  %12 = icmp slt i32 %7, 10
  %13 = or i1 %11, %12
  br i1 %13, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then, %originalBBalteredBB
  %14 = load i32, i32* @x.1
  %15 = load i32, i32* @y.2
  %16 = sub i32 %14, 1
  %17 = mul i32 %14, %16
  %18 = urem i32 %17, 2
  %19 = icmp eq i32 %18, 0
  %20 = icmp slt i32 %15, 10
  %21 = or i1 %19, %20
  br i1 %21, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %for.inc, !dbg !112

if.end:                                           ; preds = %for.body
  %22 = load i32, i32* %max_idx, align 4, !dbg !113
  %cmp2 = icmp sgt i32 %22, 0, !dbg !115
  br i1 %cmp2, label %if.then3, label %if.end4, !dbg !116

if.then3:                                         ; preds = %if.end
  %23 = load i32, i32* @x.1
  %24 = load i32, i32* @y.2
  %25 = sub i32 %23, 1
  %26 = mul i32 %23, %25
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %24, 10
  %30 = or i1 %28, %29
  br i1 %30, label %originalBB6, label %originalBB6alteredBB

originalBB6:                                      ; preds = %if.then3, %originalBB6alteredBB
  %31 = load i32*, i32** %arr.addr, align 8, !dbg !117
  %32 = load i32, i32* %max_idx, align 4, !dbg !119
  call void @flip(i32* %31, i32 %32), !dbg !120
  %33 = load i32, i32* @x.1
  %34 = load i32, i32* @y.2
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBBpart28, label %originalBB6alteredBB

originalBBpart28:                                 ; preds = %originalBB6
  br label %if.end4, !dbg !121

if.end4:                                          ; preds = %originalBBpart28, %if.end
  %41 = load i32, i32* @x.1
  %42 = load i32, i32* @y.2
  %43 = sub i32 %41, 1
  %44 = mul i32 %41, %43
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %42, 10
  %48 = or i1 %46, %47
  br i1 %48, label %originalBB10, label %originalBB10alteredBB

originalBB10:                                     ; preds = %if.end4, %originalBB10alteredBB
  %49 = load i32*, i32** %arr.addr, align 8, !dbg !122
  %50 = load i32, i32* %curr_size, align 4, !dbg !123
  %sub5 = sub nsw i32 %50, 1, !dbg !124
  call void @flip(i32* %49, i32 %sub5), !dbg !125
  %51 = load i32, i32* @x.1
  %52 = load i32, i32* @y.2
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart216, label %originalBB10alteredBB

originalBBpart216:                                ; preds = %originalBB10
  br label %for.inc, !dbg !126

for.inc:                                          ; preds = %originalBBpart216, %originalBBpart2
  %59 = load i32, i32* %curr_size, align 4, !dbg !127
  %dec = add nsw i32 %59, -1, !dbg !127
  store i32 %dec, i32* %curr_size, align 4, !dbg !127
  br label %for.cond, !dbg !128, !llvm.loop !129

for.end:                                          ; preds = %for.cond
  ret void, !dbg !131

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  br label %originalBB

originalBB6alteredBB:                             ; preds = %originalBB6, %if.then3
  %60 = load i32*, i32** %arr.addr, align 8, !dbg !117
  %61 = load i32, i32* %max_idx, align 4, !dbg !119
  call void @flip(i32* %60, i32 %61), !dbg !120
  br label %originalBB6

originalBB10alteredBB:                            ; preds = %originalBB10, %if.end4
  %62 = load i32*, i32** %arr.addr, align 8, !dbg !122
  %63 = load i32, i32* %curr_size, align 4, !dbg !123
  %_ = sub i32 %63, 1
  %gen = mul i32 %_, 1
  %_11 = sub i32 %63, 1
  %gen12 = mul i32 %_11, 1
  %_13 = sub i32 %63, 1
  %gen14 = mul i32 %_13, 1
  %sub5alteredBB = sub nsw i32 %63, 1, !dbg !124
  call void @flip(i32* %62, i32 %sub5alteredBB), !dbg !125
  br label %originalBB10
}

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @max_index(i32* %arr, i32 %n) #0 !dbg !132 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %idx = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !135, metadata !DIExpression()), !dbg !136
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !137, metadata !DIExpression()), !dbg !138
  call void @llvm.dbg.declare(metadata i32* %idx, metadata !139, metadata !DIExpression()), !dbg !140
  store i32 0, i32* %idx, align 4, !dbg !140
  call void @llvm.dbg.declare(metadata i32* %i, metadata !141, metadata !DIExpression()), !dbg !143
  store i32 1, i32* %i, align 4, !dbg !143
  br label %for.cond, !dbg !144

for.cond:                                         ; preds = %originalBBpart211, %entry
  %0 = load i32, i32* %i, align 4, !dbg !145
  %1 = load i32, i32* %n.addr, align 4, !dbg !147
  %cmp = icmp slt i32 %0, %1, !dbg !148
  br i1 %cmp, label %for.body, label %for.end, !dbg !149

for.body:                                         ; preds = %for.cond
  %2 = load i32, i32* @x.3
  %3 = load i32, i32* @y.4
  %4 = sub i32 %2, 1
  %5 = mul i32 %2, %4
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  %8 = icmp slt i32 %3, 10
  %9 = or i1 %7, %8
  br i1 %9, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.body, %originalBBalteredBB
  %10 = load i32*, i32** %arr.addr, align 8, !dbg !150
  %11 = load i32, i32* %i, align 4, !dbg !153
  %idxprom = sext i32 %11 to i64, !dbg !150
  %arrayidx = getelementptr inbounds i32, i32* %10, i64 %idxprom, !dbg !150
  %12 = load i32, i32* %arrayidx, align 4, !dbg !150
  %13 = load i32*, i32** %arr.addr, align 8, !dbg !154
  %14 = load i32, i32* %idx, align 4, !dbg !155
  %idxprom1 = sext i32 %14 to i64, !dbg !154
  %arrayidx2 = getelementptr inbounds i32, i32* %13, i64 %idxprom1, !dbg !154
  %15 = load i32, i32* %arrayidx2, align 4, !dbg !154
  %cmp3 = icmp sgt i32 %12, %15, !dbg !156
  %16 = load i32, i32* @x.3
  %17 = load i32, i32* @y.4
  %18 = sub i32 %16, 1
  %19 = mul i32 %16, %18
  %20 = urem i32 %19, 2
  %21 = icmp eq i32 %20, 0
  %22 = icmp slt i32 %17, 10
  %23 = or i1 %21, %22
  br i1 %23, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp3, label %if.then, label %if.end, !dbg !157

if.then:                                          ; preds = %originalBBpart2
  %24 = load i32, i32* %i, align 4, !dbg !158
  store i32 %24, i32* %idx, align 4, !dbg !159
  br label %if.end, !dbg !160

if.end:                                           ; preds = %if.then, %originalBBpart2
  br label %for.inc, !dbg !161

for.inc:                                          ; preds = %if.end
  %25 = load i32, i32* @x.3
  %26 = load i32, i32* @y.4
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBB4, label %originalBB4alteredBB

originalBB4:                                      ; preds = %for.inc, %originalBB4alteredBB
  %33 = load i32, i32* %i, align 4, !dbg !162
  %inc = add nsw i32 %33, 1, !dbg !162
  store i32 %inc, i32* %i, align 4, !dbg !162
  %34 = load i32, i32* @x.3
  %35 = load i32, i32* @y.4
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart211, label %originalBB4alteredBB

originalBBpart211:                                ; preds = %originalBB4
  br label %for.cond, !dbg !163, !llvm.loop !164

for.end:                                          ; preds = %for.cond
  %42 = load i32, i32* %idx, align 4, !dbg !166
  ret i32 %42, !dbg !167

originalBBalteredBB:                              ; preds = %originalBB, %for.body
  %43 = load i32*, i32** %arr.addr, align 8, !dbg !150
  %44 = load i32, i32* %i, align 4, !dbg !153
  %idxpromalteredBB = sext i32 %44 to i64, !dbg !150
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %43, i64 %idxpromalteredBB, !dbg !150
  %45 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !150
  %46 = load i32*, i32** %arr.addr, align 8, !dbg !154
  %47 = load i32, i32* %idx, align 4, !dbg !155
  %idxprom1alteredBB = sext i32 %47 to i64, !dbg !154
  %arrayidx2alteredBB = getelementptr inbounds i32, i32* %46, i64 %idxprom1alteredBB, !dbg !154
  %48 = load i32, i32* %arrayidx2alteredBB, align 4, !dbg !154
  %cmp3alteredBB = icmp sgt i32 %45, %48, !dbg !156
  br label %originalBB

originalBB4alteredBB:                             ; preds = %originalBB4, %for.inc
  %49 = load i32, i32* %i, align 4, !dbg !162
  %_ = sub i32 %49, 1
  %gen = mul i32 %_, 1
  %_5 = sub i32 %49, 1
  %gen6 = mul i32 %_5, 1
  %_7 = sub i32 0, %49
  %gen8 = add i32 %_7, 1
  %_9 = shl i32 %49, 1
  %incalteredBB = add nsw i32 %49, 1, !dbg !162
  store i32 %incalteredBB, i32* %i, align 4, !dbg !162
  br label %originalBB4
}

; Function Attrs: noinline nounwind uwtable
define internal void @flip(i32* %arr, i32 %k) #0 !dbg !168 {
entry:
  %0 = load i32, i32* @x.5
  %1 = load i32, i32* @y.6
  %2 = sub i32 %0, 1
  %3 = mul i32 %0, %2
  %4 = urem i32 %3, 2
  %5 = icmp eq i32 %4, 0
  %6 = icmp slt i32 %1, 10
  %7 = or i1 %5, %6
  br i1 %7, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %entry, %originalBBalteredBB
  %arr.addr = alloca i32*, align 8
  %k.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %tmp = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !169, metadata !DIExpression()), !dbg !170
  store i32 %k, i32* %k.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addr, metadata !171, metadata !DIExpression()), !dbg !172
  call void @llvm.dbg.declare(metadata i32* %i, metadata !173, metadata !DIExpression()), !dbg !174
  store i32 0, i32* %i, align 4, !dbg !174
  %8 = load i32, i32* @x.5
  %9 = load i32, i32* @y.6
  %10 = sub i32 %8, 1
  %11 = mul i32 %8, %10
  %12 = urem i32 %11, 2
  %13 = icmp eq i32 %12, 0
  %14 = icmp slt i32 %9, 10
  %15 = or i1 %13, %14
  br i1 %15, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %while.cond, !dbg !175

while.cond:                                       ; preds = %originalBBpart230, %originalBBpart2
  %16 = load i32, i32* %i, align 4, !dbg !176
  %17 = load i32, i32* %k.addr, align 4, !dbg !177
  %cmp = icmp slt i32 %16, %17, !dbg !178
  br i1 %cmp, label %while.body, label %while.end, !dbg !175

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !179, metadata !DIExpression()), !dbg !181
  %18 = load i32, i32* @x.5
  %19 = load i32, i32* @y.6
  %20 = sub i32 %18, 1
  %21 = mul i32 %18, %20
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %19, 10
  %25 = or i1 %23, %24
  br i1 %25, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %while.body, %originalBB7alteredBB
  %26 = load i32*, i32** %arr.addr, align 8, !dbg !182
  %27 = load i32, i32* %i, align 4, !dbg !183
  %idxprom = sext i32 %27 to i64, !dbg !182
  %arrayidx = getelementptr inbounds i32, i32* %26, i64 %idxprom, !dbg !182
  %28 = load i32, i32* %arrayidx, align 4, !dbg !182
  store i32 %28, i32* %tmp, align 4, !dbg !181
  %29 = load i32*, i32** %arr.addr, align 8, !dbg !184
  %30 = load i32, i32* %k.addr, align 4, !dbg !185
  %idxprom1 = sext i32 %30 to i64, !dbg !184
  %arrayidx2 = getelementptr inbounds i32, i32* %29, i64 %idxprom1, !dbg !184
  %31 = load i32, i32* %arrayidx2, align 4, !dbg !184
  %32 = load i32*, i32** %arr.addr, align 8, !dbg !186
  %33 = load i32, i32* %i, align 4, !dbg !187
  %idxprom3 = sext i32 %33 to i64, !dbg !186
  %arrayidx4 = getelementptr inbounds i32, i32* %32, i64 %idxprom3, !dbg !186
  store i32 %31, i32* %arrayidx4, align 4, !dbg !188
  %34 = load i32, i32* %tmp, align 4, !dbg !189
  %35 = load i32*, i32** %arr.addr, align 8, !dbg !190
  %36 = load i32, i32* %k.addr, align 4, !dbg !191
  %idxprom5 = sext i32 %36 to i64, !dbg !190
  %arrayidx6 = getelementptr inbounds i32, i32* %35, i64 %idxprom5, !dbg !190
  store i32 %34, i32* %arrayidx6, align 4, !dbg !192
  %37 = load i32, i32* %i, align 4, !dbg !193
  %inc = add nsw i32 %37, 1, !dbg !193
  store i32 %inc, i32* %i, align 4, !dbg !193
  %38 = load i32, i32* %k.addr, align 4, !dbg !194
  %dec = add nsw i32 %38, -1, !dbg !194
  store i32 %dec, i32* %k.addr, align 4, !dbg !194
  %39 = load i32, i32* @x.5
  %40 = load i32, i32* @y.6
  %41 = sub i32 %39, 1
  %42 = mul i32 %39, %41
  %43 = urem i32 %42, 2
  %44 = icmp eq i32 %43, 0
  %45 = icmp slt i32 %40, 10
  %46 = or i1 %44, %45
  br i1 %46, label %originalBBpart230, label %originalBB7alteredBB

originalBBpart230:                                ; preds = %originalBB7
  br label %while.cond, !dbg !175, !llvm.loop !195

while.end:                                        ; preds = %while.cond
  %47 = load i32, i32* @x.5
  %48 = load i32, i32* @y.6
  %49 = sub i32 %47, 1
  %50 = mul i32 %47, %49
  %51 = urem i32 %50, 2
  %52 = icmp eq i32 %51, 0
  %53 = icmp slt i32 %48, 10
  %54 = or i1 %52, %53
  br i1 %54, label %originalBB32, label %originalBB32alteredBB

originalBB32:                                     ; preds = %while.end, %originalBB32alteredBB
  %55 = load i32, i32* @x.5
  %56 = load i32, i32* @y.6
  %57 = sub i32 %55, 1
  %58 = mul i32 %55, %57
  %59 = urem i32 %58, 2
  %60 = icmp eq i32 %59, 0
  %61 = icmp slt i32 %56, 10
  %62 = or i1 %60, %61
  br i1 %62, label %originalBBpart234, label %originalBB32alteredBB

originalBBpart234:                                ; preds = %originalBB32
  ret void, !dbg !197

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %arr.addralteredBB = alloca i32*, align 8
  %k.addralteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %tmpalteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !198, metadata !DIExpression()), !dbg !170
  store i32 %k, i32* %k.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addralteredBB, metadata !204, metadata !DIExpression()), !dbg !172
  call void @llvm.dbg.declare(metadata i32* %ialteredBB, metadata !205, metadata !DIExpression()), !dbg !174
  store i32 0, i32* %ialteredBB, align 4, !dbg !174
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %while.body
  %63 = load i32*, i32** %arr.addr, align 8, !dbg !182
  %64 = load i32, i32* %i, align 4, !dbg !183
  %idxpromalteredBB = sext i32 %64 to i64, !dbg !182
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %63, i64 %idxpromalteredBB, !dbg !182
  %65 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !182
  store i32 %65, i32* %tmp, align 4, !dbg !181
  %66 = load i32*, i32** %arr.addr, align 8, !dbg !184
  %67 = load i32, i32* %k.addr, align 4, !dbg !185
  %idxprom1alteredBB = sext i32 %67 to i64, !dbg !184
  %arrayidx2alteredBB = getelementptr inbounds i32, i32* %66, i64 %idxprom1alteredBB, !dbg !184
  %68 = load i32, i32* %arrayidx2alteredBB, align 4, !dbg !184
  %69 = load i32*, i32** %arr.addr, align 8, !dbg !186
  %70 = load i32, i32* %i, align 4, !dbg !187
  %idxprom3alteredBB = sext i32 %70 to i64, !dbg !186
  %arrayidx4alteredBB = getelementptr inbounds i32, i32* %69, i64 %idxprom3alteredBB, !dbg !186
  store i32 %68, i32* %arrayidx4alteredBB, align 4, !dbg !188
  %71 = load i32, i32* %tmp, align 4, !dbg !189
  %72 = load i32*, i32** %arr.addr, align 8, !dbg !190
  %73 = load i32, i32* %k.addr, align 4, !dbg !191
  %idxprom5alteredBB = sext i32 %73 to i64, !dbg !190
  %arrayidx6alteredBB = getelementptr inbounds i32, i32* %72, i64 %idxprom5alteredBB, !dbg !190
  store i32 %71, i32* %arrayidx6alteredBB, align 4, !dbg !192
  %74 = load i32, i32* %i, align 4, !dbg !193
  %_ = shl i32 %74, 1
  %_8 = sub i32 0, %74
  %gen = add i32 %_8, 1
  %_9 = sub i32 %74, 1
  %gen10 = mul i32 %_9, 1
  %_11 = shl i32 %74, 1
  %_12 = sub i32 %74, 1
  %gen13 = mul i32 %_12, 1
  %incalteredBB = add nsw i32 %74, 1, !dbg !193
  store i32 %incalteredBB, i32* %i, align 4, !dbg !193
  %75 = load i32, i32* %k.addr, align 4, !dbg !194
  %_14 = shl i32 %75, -1
  %_15 = sub i32 %75, -1
  %gen16 = mul i32 %_15, -1
  %_17 = sub i32 0, %75
  %gen18 = add i32 %_17, -1
  %_19 = sub i32 0, %75
  %gen20 = add i32 %_19, -1
  %_21 = shl i32 %75, -1
  %_22 = sub i32 0, %75
  %gen23 = add i32 %_22, -1
  %_24 = shl i32 %75, -1
  %_25 = sub i32 0, %75
  %gen26 = add i32 %_25, -1
  %_27 = sub i32 %75, -1
  %gen28 = mul i32 %_27, -1
  %decalteredBB = add nsw i32 %75, -1, !dbg !194
  store i32 %decalteredBB, i32* %k.addr, align 4, !dbg !194
  br label %originalBB7

originalBB32alteredBB:                            ; preds = %originalBB32, %while.end
  br label %originalBB32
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
!28 = !DILocation(line: 61, column: 9, scope: !15)
!29 = !DILocation(line: 62, column: 9, scope: !30)
!30 = distinct !DILexicalBlock(scope: !26, file: !10, line: 61, column: 20)
!31 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 65, type: !7)
!32 = !DILocation(line: 65, column: 9, scope: !15)
!33 = !DILocation(line: 65, column: 13, scope: !15)
!34 = !DILocation(line: 65, column: 18, scope: !15)
!35 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 68, type: !6)
!36 = !DILocation(line: 68, column: 10, scope: !15)
!37 = !DILocation(line: 68, column: 46, scope: !15)
!38 = !DILocation(line: 68, column: 31, scope: !15)
!39 = !DILocation(line: 68, column: 48, scope: !15)
!40 = !DILocation(line: 68, column: 24, scope: !15)
!41 = !DILocation(line: 68, column: 17, scope: !15)
!42 = !DILocation(line: 69, column: 10, scope: !43)
!43 = distinct !DILexicalBlock(scope: !15, file: !10, line: 69, column: 9)
!44 = !DILocation(line: 69, column: 9, scope: !15)
!45 = !DILocation(line: 69, column: 16, scope: !43)
!46 = !DILocalVariable(name: "i", scope: !47, file: !10, line: 72, type: !7)
!47 = distinct !DILexicalBlock(scope: !15, file: !10, line: 72, column: 5)
!48 = !DILocation(line: 72, column: 14, scope: !47)
!49 = !DILocation(line: 72, column: 10, scope: !47)
!50 = !DILocation(line: 72, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !10, line: 72, column: 5)
!52 = !DILocation(line: 72, column: 25, scope: !51)
!53 = !DILocation(line: 72, column: 23, scope: !51)
!54 = !DILocation(line: 72, column: 5, scope: !47)
!55 = !DILocation(line: 73, column: 24, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !10, line: 72, column: 33)
!57 = !DILocation(line: 73, column: 29, scope: !56)
!58 = !DILocation(line: 73, column: 31, scope: !56)
!59 = !DILocation(line: 73, column: 19, scope: !56)
!60 = !DILocation(line: 73, column: 9, scope: !56)
!61 = !DILocation(line: 73, column: 14, scope: !56)
!62 = !DILocation(line: 73, column: 17, scope: !56)
!63 = !DILocation(line: 74, column: 5, scope: !56)
!64 = !DILocation(line: 72, column: 28, scope: !51)
!65 = !DILocation(line: 72, column: 5, scope: !51)
!66 = distinct !{!66, !54, !67}
!67 = !DILocation(line: 74, column: 5, scope: !47)
!68 = !DILocation(line: 77, column: 18, scope: !15)
!69 = !DILocation(line: 77, column: 24, scope: !15)
!70 = !DILocation(line: 77, column: 5, scope: !15)
!71 = !DILocation(line: 80, column: 14, scope: !15)
!72 = !DILocation(line: 80, column: 12, scope: !15)
!73 = !DILocation(line: 82, column: 10, scope: !15)
!74 = !DILocation(line: 82, column: 5, scope: !15)
!75 = !DILocation(line: 84, column: 5, scope: !15)
!76 = !DILocation(line: 85, column: 5, scope: !15)
!77 = !DILocation(line: 86, column: 1, scope: !15)
!78 = !DILocalVariable(name: "data", scope: !79, file: !10, line: 68, type: !6)
!79 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 59, type: !16, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !80, retainedNodes: !4)
!80 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !81, splitDebugInlining: false, nameTableKind: None)
!81 = !{!82}
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(name: "result", scope: !80, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!84 = distinct !DISubprogram(name: "pancake_sort", scope: !10, file: !10, line: 45, type: !85, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!85 = !DISubroutineType(types: !86)
!86 = !{null, !6, !7}
!87 = !DILocalVariable(name: "arr", arg: 1, scope: !84, file: !10, line: 45, type: !6)
!88 = !DILocation(line: 45, column: 31, scope: !84)
!89 = !DILocalVariable(name: "n", arg: 2, scope: !84, file: !10, line: 45, type: !7)
!90 = !DILocation(line: 45, column: 40, scope: !84)
!91 = !DILocalVariable(name: "curr_size", scope: !92, file: !10, line: 47, type: !7)
!92 = distinct !DILexicalBlock(scope: !84, file: !10, line: 47, column: 5)
!93 = !DILocation(line: 47, column: 14, scope: !92)
!94 = !DILocation(line: 47, column: 26, scope: !92)
!95 = !DILocation(line: 47, column: 10, scope: !92)
!96 = !DILocation(line: 47, column: 29, scope: !97)
!97 = distinct !DILexicalBlock(scope: !92, file: !10, line: 47, column: 5)
!98 = !DILocation(line: 47, column: 39, scope: !97)
!99 = !DILocation(line: 47, column: 5, scope: !92)
!100 = !DILocalVariable(name: "max_idx", scope: !101, file: !10, line: 48, type: !7)
!101 = distinct !DILexicalBlock(scope: !97, file: !10, line: 47, column: 57)
!102 = !DILocation(line: 48, column: 13, scope: !101)
!103 = !DILocation(line: 48, column: 33, scope: !101)
!104 = !DILocation(line: 48, column: 38, scope: !101)
!105 = !DILocation(line: 48, column: 23, scope: !101)
!106 = !DILocation(line: 50, column: 13, scope: !107)
!107 = distinct !DILexicalBlock(scope: !101, file: !10, line: 50, column: 13)
!108 = !DILocation(line: 50, column: 24, scope: !107)
!109 = !DILocation(line: 50, column: 34, scope: !107)
!110 = !DILocation(line: 50, column: 21, scope: !107)
!111 = !DILocation(line: 50, column: 13, scope: !101)
!112 = !DILocation(line: 50, column: 39, scope: !107)
!113 = !DILocation(line: 52, column: 13, scope: !114)
!114 = distinct !DILexicalBlock(scope: !101, file: !10, line: 52, column: 13)
!115 = !DILocation(line: 52, column: 21, scope: !114)
!116 = !DILocation(line: 52, column: 13, scope: !101)
!117 = !DILocation(line: 53, column: 18, scope: !118)
!118 = distinct !DILexicalBlock(scope: !114, file: !10, line: 52, column: 26)
!119 = !DILocation(line: 53, column: 23, scope: !118)
!120 = !DILocation(line: 53, column: 13, scope: !118)
!121 = !DILocation(line: 54, column: 9, scope: !118)
!122 = !DILocation(line: 55, column: 14, scope: !101)
!123 = !DILocation(line: 55, column: 19, scope: !101)
!124 = !DILocation(line: 55, column: 29, scope: !101)
!125 = !DILocation(line: 55, column: 9, scope: !101)
!126 = !DILocation(line: 56, column: 5, scope: !101)
!127 = !DILocation(line: 47, column: 44, scope: !97)
!128 = !DILocation(line: 47, column: 5, scope: !97)
!129 = distinct !{!129, !99, !130}
!130 = !DILocation(line: 56, column: 5, scope: !92)
!131 = !DILocation(line: 57, column: 1, scope: !84)
!132 = distinct !DISubprogram(name: "max_index", scope: !10, file: !10, line: 35, type: !133, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!133 = !DISubroutineType(types: !134)
!134 = !{!7, !6, !7}
!135 = !DILocalVariable(name: "arr", arg: 1, scope: !132, file: !10, line: 35, type: !6)
!136 = !DILocation(line: 35, column: 27, scope: !132)
!137 = !DILocalVariable(name: "n", arg: 2, scope: !132, file: !10, line: 35, type: !7)
!138 = !DILocation(line: 35, column: 36, scope: !132)
!139 = !DILocalVariable(name: "idx", scope: !132, file: !10, line: 37, type: !7)
!140 = !DILocation(line: 37, column: 9, scope: !132)
!141 = !DILocalVariable(name: "i", scope: !142, file: !10, line: 38, type: !7)
!142 = distinct !DILexicalBlock(scope: !132, file: !10, line: 38, column: 5)
!143 = !DILocation(line: 38, column: 14, scope: !142)
!144 = !DILocation(line: 38, column: 10, scope: !142)
!145 = !DILocation(line: 38, column: 21, scope: !146)
!146 = distinct !DILexicalBlock(scope: !142, file: !10, line: 38, column: 5)
!147 = !DILocation(line: 38, column: 25, scope: !146)
!148 = !DILocation(line: 38, column: 23, scope: !146)
!149 = !DILocation(line: 38, column: 5, scope: !142)
!150 = !DILocation(line: 39, column: 13, scope: !151)
!151 = distinct !DILexicalBlock(scope: !152, file: !10, line: 39, column: 13)
!152 = distinct !DILexicalBlock(scope: !146, file: !10, line: 38, column: 33)
!153 = !DILocation(line: 39, column: 17, scope: !151)
!154 = !DILocation(line: 39, column: 22, scope: !151)
!155 = !DILocation(line: 39, column: 26, scope: !151)
!156 = !DILocation(line: 39, column: 20, scope: !151)
!157 = !DILocation(line: 39, column: 13, scope: !152)
!158 = !DILocation(line: 39, column: 38, scope: !151)
!159 = !DILocation(line: 39, column: 36, scope: !151)
!160 = !DILocation(line: 39, column: 32, scope: !151)
!161 = !DILocation(line: 40, column: 5, scope: !152)
!162 = !DILocation(line: 38, column: 28, scope: !146)
!163 = !DILocation(line: 38, column: 5, scope: !146)
!164 = distinct !{!164, !149, !165}
!165 = !DILocation(line: 40, column: 5, scope: !142)
!166 = !DILocation(line: 41, column: 12, scope: !132)
!167 = !DILocation(line: 41, column: 5, scope: !132)
!168 = distinct !DISubprogram(name: "flip", scope: !10, file: !10, line: 22, type: !85, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!169 = !DILocalVariable(name: "arr", arg: 1, scope: !168, file: !10, line: 22, type: !6)
!170 = !DILocation(line: 22, column: 23, scope: !168)
!171 = !DILocalVariable(name: "k", arg: 2, scope: !168, file: !10, line: 22, type: !7)
!172 = !DILocation(line: 22, column: 32, scope: !168)
!173 = !DILocalVariable(name: "i", scope: !168, file: !10, line: 24, type: !7)
!174 = !DILocation(line: 24, column: 9, scope: !168)
!175 = !DILocation(line: 25, column: 5, scope: !168)
!176 = !DILocation(line: 25, column: 12, scope: !168)
!177 = !DILocation(line: 25, column: 16, scope: !168)
!178 = !DILocation(line: 25, column: 14, scope: !168)
!179 = !DILocalVariable(name: "tmp", scope: !180, file: !10, line: 26, type: !7)
!180 = distinct !DILexicalBlock(scope: !168, file: !10, line: 25, column: 19)
!181 = !DILocation(line: 26, column: 13, scope: !180)
!182 = !DILocation(line: 26, column: 23, scope: !180)
!183 = !DILocation(line: 26, column: 27, scope: !180)
!184 = !DILocation(line: 27, column: 23, scope: !180)
!185 = !DILocation(line: 27, column: 27, scope: !180)
!186 = !DILocation(line: 27, column: 9, scope: !180)
!187 = !DILocation(line: 27, column: 13, scope: !180)
!188 = !DILocation(line: 27, column: 21, scope: !180)
!189 = !DILocation(line: 28, column: 23, scope: !180)
!190 = !DILocation(line: 28, column: 9, scope: !180)
!191 = !DILocation(line: 28, column: 13, scope: !180)
!192 = !DILocation(line: 28, column: 21, scope: !180)
!193 = !DILocation(line: 29, column: 9, scope: !180)
!194 = !DILocation(line: 30, column: 9, scope: !180)
!195 = distinct !{!195, !175, !196}
!196 = !DILocation(line: 31, column: 5, scope: !168)
!197 = !DILocation(line: 32, column: 1, scope: !168)
!198 = !DILocalVariable(name: "arr", arg: 1, scope: !199, file: !10, line: 22, type: !6)
!199 = distinct !DISubprogram(name: "flip", scope: !10, file: !10, line: 22, type: !85, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !200, retainedNodes: !4)
!200 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !201, splitDebugInlining: false, nameTableKind: None)
!201 = !{!202}
!202 = !DIGlobalVariableExpression(var: !203, expr: !DIExpression())
!203 = distinct !DIGlobalVariable(name: "result", scope: !200, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!204 = !DILocalVariable(name: "k", arg: 2, scope: !199, file: !10, line: 22, type: !7)
!205 = !DILocalVariable(name: "i", scope: !199, file: !10, line: 24, type: !7)

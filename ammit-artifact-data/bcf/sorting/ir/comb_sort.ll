; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/comb_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/comb_sort.c"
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
define dso_local void @comb_sort(i32* %arr, i32 %n) #0 !dbg !15 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %gap = alloca i32, align 4
  %swapped = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !20, metadata !DIExpression()), !dbg !21
  call void @llvm.dbg.declare(metadata i32* %gap, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %n.addr, align 4, !dbg !24
  store i32 %0, i32* %gap, align 4, !dbg !23
  call void @llvm.dbg.declare(metadata i32* %swapped, metadata !25, metadata !DIExpression()), !dbg !26
  store i32 1, i32* %swapped, align 4, !dbg !26
  br label %while.cond, !dbg !27

while.cond:                                       ; preds = %for.end, %entry
  %1 = load i32, i32* @x
  %2 = load i32, i32* @y
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %while.cond, %originalBBalteredBB
  %9 = load i32, i32* %gap, align 4, !dbg !28
  %cmp = icmp sgt i32 %9, 1, !dbg !29
  %10 = load i32, i32* @x
  %11 = load i32, i32* @y
  %12 = sub i32 %10, 1
  %13 = mul i32 %10, %12
  %14 = urem i32 %13, 2
  %15 = icmp eq i32 %14, 0
  %16 = icmp slt i32 %11, 10
  %17 = or i1 %15, %16
  br i1 %17, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp, label %lor.end, label %lor.rhs, !dbg !30

lor.rhs:                                          ; preds = %originalBBpart2
  %18 = load i32, i32* %swapped, align 4, !dbg !31
  %tobool = icmp ne i32 %18, 0, !dbg !30
  br label %lor.end, !dbg !30

lor.end:                                          ; preds = %lor.rhs, %originalBBpart2
  %19 = phi i1 [ true, %originalBBpart2 ], [ %tobool, %lor.rhs ]
  br i1 %19, label %while.body, label %while.end, !dbg !27

while.body:                                       ; preds = %lor.end
  %20 = load i32, i32* %gap, align 4, !dbg !32
  %mul = mul nsw i32 %20, 10, !dbg !34
  %div = sdiv i32 %mul, 13, !dbg !35
  store i32 %div, i32* %gap, align 4, !dbg !36
  %21 = load i32, i32* %gap, align 4, !dbg !37
  %cmp1 = icmp eq i32 %21, 9, !dbg !39
  br i1 %cmp1, label %if.then, label %lor.lhs.false, !dbg !40

lor.lhs.false:                                    ; preds = %while.body
  %22 = load i32, i32* %gap, align 4, !dbg !41
  %cmp2 = icmp eq i32 %22, 10, !dbg !42
  br i1 %cmp2, label %if.then, label %if.end, !dbg !43

if.then:                                          ; preds = %lor.lhs.false, %while.body
  store i32 11, i32* %gap, align 4, !dbg !44
  br label %if.end, !dbg !45

if.end:                                           ; preds = %if.then, %lor.lhs.false
  %23 = load i32, i32* %gap, align 4, !dbg !46
  %cmp3 = icmp slt i32 %23, 1, !dbg !48
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !49

if.then4:                                         ; preds = %if.end
  store i32 1, i32* %gap, align 4, !dbg !50
  br label %if.end5, !dbg !51

if.end5:                                          ; preds = %if.then4, %if.end
  %24 = load i32, i32* @x
  %25 = load i32, i32* @y
  %26 = sub i32 %24, 1
  %27 = mul i32 %24, %26
  %28 = urem i32 %27, 2
  %29 = icmp eq i32 %28, 0
  %30 = icmp slt i32 %25, 10
  %31 = or i1 %29, %30
  br i1 %31, label %originalBB18, label %originalBB18alteredBB

originalBB18:                                     ; preds = %if.end5, %originalBB18alteredBB
  store i32 0, i32* %swapped, align 4, !dbg !52
  call void @llvm.dbg.declare(metadata i32* %i, metadata !53, metadata !DIExpression()), !dbg !55
  store i32 0, i32* %i, align 4, !dbg !55
  %32 = load i32, i32* @x
  %33 = load i32, i32* @y
  %34 = sub i32 %32, 1
  %35 = mul i32 %32, %34
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %33, 10
  %39 = or i1 %37, %38
  br i1 %39, label %originalBBpart220, label %originalBB18alteredBB

originalBBpart220:                                ; preds = %originalBB18
  br label %for.cond, !dbg !56

for.cond:                                         ; preds = %originalBBpart240, %originalBBpart220
  %40 = load i32, i32* @x
  %41 = load i32, i32* @y
  %42 = sub i32 %40, 1
  %43 = mul i32 %40, %42
  %44 = urem i32 %43, 2
  %45 = icmp eq i32 %44, 0
  %46 = icmp slt i32 %41, 10
  %47 = or i1 %45, %46
  br i1 %47, label %originalBB22, label %originalBB22alteredBB

originalBB22:                                     ; preds = %for.cond, %originalBB22alteredBB
  %48 = load i32, i32* %i, align 4, !dbg !57
  %49 = load i32, i32* %gap, align 4, !dbg !59
  %add = add nsw i32 %48, %49, !dbg !60
  %50 = load i32, i32* %n.addr, align 4, !dbg !61
  %cmp6 = icmp slt i32 %add, %50, !dbg !62
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart227, label %originalBB22alteredBB

originalBBpart227:                                ; preds = %originalBB22
  br i1 %cmp6, label %for.body, label %for.end, !dbg !63

for.body:                                         ; preds = %originalBBpart227
  %59 = load i32, i32* @x
  %60 = load i32, i32* @y
  %61 = sub i32 %59, 1
  %62 = mul i32 %59, %61
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %60, 10
  %66 = or i1 %64, %65
  br i1 %66, label %originalBB29, label %originalBB29alteredBB

originalBB29:                                     ; preds = %for.body, %originalBB29alteredBB
  %67 = load i32*, i32** %arr.addr, align 8, !dbg !64
  %68 = load i32, i32* %i, align 4, !dbg !67
  %idxprom = sext i32 %68 to i64, !dbg !64
  %arrayidx = getelementptr inbounds i32, i32* %67, i64 %idxprom, !dbg !64
  %69 = load i32, i32* %arrayidx, align 4, !dbg !64
  %70 = load i32*, i32** %arr.addr, align 8, !dbg !68
  %71 = load i32, i32* %i, align 4, !dbg !69
  %72 = load i32, i32* %gap, align 4, !dbg !70
  %add7 = add nsw i32 %71, %72, !dbg !71
  %idxprom8 = sext i32 %add7 to i64, !dbg !68
  %arrayidx9 = getelementptr inbounds i32, i32* %70, i64 %idxprom8, !dbg !68
  %73 = load i32, i32* %arrayidx9, align 4, !dbg !68
  %cmp10 = icmp sgt i32 %69, %73, !dbg !72
  %74 = load i32, i32* @x
  %75 = load i32, i32* @y
  %76 = sub i32 %74, 1
  %77 = mul i32 %74, %76
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %75, 10
  %81 = or i1 %79, %80
  br i1 %81, label %originalBBpart235, label %originalBB29alteredBB

originalBBpart235:                                ; preds = %originalBB29
  br i1 %cmp10, label %if.then11, label %if.end17, !dbg !73

if.then11:                                        ; preds = %originalBBpart235
  %82 = load i32*, i32** %arr.addr, align 8, !dbg !74
  %83 = load i32, i32* %i, align 4, !dbg !76
  %idxprom12 = sext i32 %83 to i64, !dbg !74
  %arrayidx13 = getelementptr inbounds i32, i32* %82, i64 %idxprom12, !dbg !74
  %84 = load i32*, i32** %arr.addr, align 8, !dbg !77
  %85 = load i32, i32* %i, align 4, !dbg !78
  %86 = load i32, i32* %gap, align 4, !dbg !79
  %add14 = add nsw i32 %85, %86, !dbg !80
  %idxprom15 = sext i32 %add14 to i64, !dbg !77
  %arrayidx16 = getelementptr inbounds i32, i32* %84, i64 %idxprom15, !dbg !77
  call void @swap(i32* %arrayidx13, i32* %arrayidx16), !dbg !81
  store i32 1, i32* %swapped, align 4, !dbg !82
  br label %if.end17, !dbg !83

if.end17:                                         ; preds = %if.then11, %originalBBpart235
  br label %for.inc, !dbg !84

for.inc:                                          ; preds = %if.end17
  %87 = load i32, i32* @x
  %88 = load i32, i32* @y
  %89 = sub i32 %87, 1
  %90 = mul i32 %87, %89
  %91 = urem i32 %90, 2
  %92 = icmp eq i32 %91, 0
  %93 = icmp slt i32 %88, 10
  %94 = or i1 %92, %93
  br i1 %94, label %originalBB37, label %originalBB37alteredBB

originalBB37:                                     ; preds = %for.inc, %originalBB37alteredBB
  %95 = load i32, i32* %i, align 4, !dbg !85
  %inc = add nsw i32 %95, 1, !dbg !85
  store i32 %inc, i32* %i, align 4, !dbg !85
  %96 = load i32, i32* @x
  %97 = load i32, i32* @y
  %98 = sub i32 %96, 1
  %99 = mul i32 %96, %98
  %100 = urem i32 %99, 2
  %101 = icmp eq i32 %100, 0
  %102 = icmp slt i32 %97, 10
  %103 = or i1 %101, %102
  br i1 %103, label %originalBBpart240, label %originalBB37alteredBB

originalBBpart240:                                ; preds = %originalBB37
  br label %for.cond, !dbg !86, !llvm.loop !87

for.end:                                          ; preds = %originalBBpart227
  br label %while.cond, !dbg !27, !llvm.loop !89

while.end:                                        ; preds = %lor.end
  ret void, !dbg !91

originalBBalteredBB:                              ; preds = %originalBB, %while.cond
  %104 = load i32, i32* %gap, align 4, !dbg !28
  %cmpalteredBB = icmp sgt i32 %104, 1, !dbg !29
  br label %originalBB

originalBB18alteredBB:                            ; preds = %originalBB18, %if.end5
  store i32 0, i32* %swapped, align 4, !dbg !52
  call void @llvm.dbg.declare(metadata !4, metadata !92, metadata !DIExpression()), !dbg !55
  store i32 0, i32* %i, align 4, !dbg !55
  br label %originalBB18

originalBB22alteredBB:                            ; preds = %originalBB22, %for.cond
  %105 = load i32, i32* %i, align 4, !dbg !57
  %106 = load i32, i32* %gap, align 4, !dbg !59
  %_ = shl i32 %105, %106
  %_23 = sub i32 %105, %106
  %gen = mul i32 %_23, %106
  %_24 = sub i32 %105, %106
  %gen25 = mul i32 %_24, %106
  %addalteredBB = add nsw i32 %105, %106, !dbg !60
  %107 = load i32, i32* %n.addr, align 4, !dbg !61
  %cmp6alteredBB = icmp slt i32 %addalteredBB, %107, !dbg !62
  br label %originalBB22

originalBB29alteredBB:                            ; preds = %originalBB29, %for.body
  %108 = load i32*, i32** %arr.addr, align 8, !dbg !64
  %109 = load i32, i32* %i, align 4, !dbg !67
  %idxpromalteredBB = sext i32 %109 to i64, !dbg !64
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %108, i64 %idxpromalteredBB, !dbg !64
  %110 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !64
  %111 = load i32*, i32** %arr.addr, align 8, !dbg !68
  %112 = load i32, i32* %i, align 4, !dbg !69
  %113 = load i32, i32* %gap, align 4, !dbg !70
  %_30 = shl i32 %112, %113
  %_31 = shl i32 %112, %113
  %_32 = sub i32 %112, %113
  %gen33 = mul i32 %_32, %113
  %add7alteredBB = add nsw i32 %112, %113, !dbg !71
  %idxprom8alteredBB = sext i32 %add7alteredBB to i64, !dbg !68
  %arrayidx9alteredBB = getelementptr inbounds i32, i32* %111, i64 %idxprom8alteredBB, !dbg !68
  %114 = load i32, i32* %arrayidx9alteredBB, align 4, !dbg !68
  %cmp10alteredBB = icmp sgt i32 %110, %114, !dbg !72
  br label %originalBB29

originalBB37alteredBB:                            ; preds = %originalBB37, %for.inc
  %115 = load i32, i32* %i, align 4, !dbg !85
  %_38 = shl i32 %115, 1
  %incalteredBB = add nsw i32 %115, 1, !dbg !85
  store i32 %incalteredBB, i32* %i, align 4, !dbg !85
  br label %originalBB37
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define internal void @swap(i32* %a, i32* %b) #0 !dbg !100 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !103, metadata !DIExpression()), !dbg !104
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !105, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !107, metadata !DIExpression()), !dbg !108
  %0 = load i32*, i32** %a.addr, align 8, !dbg !109
  %1 = load i32, i32* %0, align 4, !dbg !110
  store i32 %1, i32* %tmp, align 4, !dbg !108
  %2 = load i32*, i32** %b.addr, align 8, !dbg !111
  %3 = load i32, i32* %2, align 4, !dbg !112
  %4 = load i32*, i32** %a.addr, align 8, !dbg !113
  store i32 %3, i32* %4, align 4, !dbg !114
  %5 = load i32, i32* %tmp, align 4, !dbg !115
  %6 = load i32*, i32** %b.addr, align 8, !dbg !116
  store i32 %5, i32* %6, align 4, !dbg !117
  ret void, !dbg !118
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !119 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !125, metadata !DIExpression()), !dbg !126
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !127, metadata !DIExpression()), !dbg !128
  %0 = load i32, i32* %argc.addr, align 4, !dbg !129
  %cmp = icmp sle i32 %0, 1, !dbg !131
  br i1 %cmp, label %if.then, label %if.end, !dbg !132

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
  store i32 1, i32* %retval, align 4, !dbg !133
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
  br label %return, !dbg !133

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !135, metadata !DIExpression()), !dbg !136
  %17 = load i32, i32* @x.3
  %18 = load i32, i32* @y.4
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB10, label %originalBB10alteredBB

originalBB10:                                     ; preds = %if.end, %originalBB10alteredBB
  %25 = load i32, i32* %argc.addr, align 4, !dbg !137
  %sub = sub nsw i32 %25, 1, !dbg !138
  store i32 %sub, i32* %n, align 4, !dbg !136
  call void @llvm.dbg.declare(metadata i32** %data, metadata !139, metadata !DIExpression()), !dbg !140
  %26 = load i32, i32* %n, align 4, !dbg !141
  %conv = sext i32 %26 to i64, !dbg !142
  %mul = mul i64 %conv, 4, !dbg !143
  %call = call i8* @malloc(i64 %mul), !dbg !144
  %27 = bitcast i8* %call to i32*, !dbg !145
  store i32* %27, i32** %data, align 8, !dbg !140
  %28 = load i32*, i32** %data, align 8, !dbg !146
  %tobool = icmp ne i32* %28, null, !dbg !146
  %29 = load i32, i32* @x.3
  %30 = load i32, i32* @y.4
  %31 = sub i32 %29, 1
  %32 = mul i32 %29, %31
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %30, 10
  %36 = or i1 %34, %35
  br i1 %36, label %originalBBpart224, label %originalBB10alteredBB

originalBBpart224:                                ; preds = %originalBB10
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !148

if.then1:                                         ; preds = %originalBBpart224
  %37 = load i32, i32* @x.3
  %38 = load i32, i32* @y.4
  %39 = sub i32 %37, 1
  %40 = mul i32 %37, %39
  %41 = urem i32 %40, 2
  %42 = icmp eq i32 %41, 0
  %43 = icmp slt i32 %38, 10
  %44 = or i1 %42, %43
  br i1 %44, label %originalBB26, label %originalBB26alteredBB

originalBB26:                                     ; preds = %if.then1, %originalBB26alteredBB
  store i32 1, i32* %retval, align 4, !dbg !149
  %45 = load i32, i32* @x.3
  %46 = load i32, i32* @y.4
  %47 = sub i32 %45, 1
  %48 = mul i32 %45, %47
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %46, 10
  %52 = or i1 %50, %51
  br i1 %52, label %originalBBpart228, label %originalBB26alteredBB

originalBBpart228:                                ; preds = %originalBB26
  br label %return, !dbg !149

if.end2:                                          ; preds = %originalBBpart224
  call void @llvm.dbg.declare(metadata i32* %i, metadata !150, metadata !DIExpression()), !dbg !152
  %53 = load i32, i32* @x.3
  %54 = load i32, i32* @y.4
  %55 = sub i32 %53, 1
  %56 = mul i32 %53, %55
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %54, 10
  %60 = or i1 %58, %59
  br i1 %60, label %originalBB30, label %originalBB30alteredBB

originalBB30:                                     ; preds = %if.end2, %originalBB30alteredBB
  store i32 0, i32* %i, align 4, !dbg !152
  %61 = load i32, i32* @x.3
  %62 = load i32, i32* @y.4
  %63 = sub i32 %61, 1
  %64 = mul i32 %61, %63
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %62, 10
  %68 = or i1 %66, %67
  br i1 %68, label %originalBBpart232, label %originalBB30alteredBB

originalBBpart232:                                ; preds = %originalBB30
  br label %for.cond, !dbg !153

for.cond:                                         ; preds = %originalBBpart245, %originalBBpart232
  %69 = load i32, i32* @x.3
  %70 = load i32, i32* @y.4
  %71 = sub i32 %69, 1
  %72 = mul i32 %69, %71
  %73 = urem i32 %72, 2
  %74 = icmp eq i32 %73, 0
  %75 = icmp slt i32 %70, 10
  %76 = or i1 %74, %75
  br i1 %76, label %originalBB34, label %originalBB34alteredBB

originalBB34:                                     ; preds = %for.cond, %originalBB34alteredBB
  %77 = load i32, i32* %i, align 4, !dbg !154
  %78 = load i32, i32* %n, align 4, !dbg !156
  %cmp3 = icmp slt i32 %77, %78, !dbg !157
  %79 = load i32, i32* @x.3
  %80 = load i32, i32* @y.4
  %81 = sub i32 %79, 1
  %82 = mul i32 %79, %81
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %80, 10
  %86 = or i1 %84, %85
  br i1 %86, label %originalBBpart236, label %originalBB34alteredBB

originalBBpart236:                                ; preds = %originalBB34
  br i1 %cmp3, label %for.body, label %for.end, !dbg !158

for.body:                                         ; preds = %originalBBpart236
  %87 = load i8**, i8*** %argv.addr, align 8, !dbg !159
  %88 = load i32, i32* %i, align 4, !dbg !161
  %add = add nsw i32 %88, 1, !dbg !162
  %idxprom = sext i32 %add to i64, !dbg !159
  %arrayidx = getelementptr inbounds i8*, i8** %87, i64 %idxprom, !dbg !159
  %89 = load i8*, i8** %arrayidx, align 8, !dbg !159
  %call5 = call i32 @atoi(i8* %89), !dbg !163
  %90 = load i32*, i32** %data, align 8, !dbg !164
  %91 = load i32, i32* %i, align 4, !dbg !165
  %idxprom6 = sext i32 %91 to i64, !dbg !164
  %arrayidx7 = getelementptr inbounds i32, i32* %90, i64 %idxprom6, !dbg !164
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !166
  br label %for.inc, !dbg !167

for.inc:                                          ; preds = %for.body
  %92 = load i32, i32* @x.3
  %93 = load i32, i32* @y.4
  %94 = sub i32 %92, 1
  %95 = mul i32 %92, %94
  %96 = urem i32 %95, 2
  %97 = icmp eq i32 %96, 0
  %98 = icmp slt i32 %93, 10
  %99 = or i1 %97, %98
  br i1 %99, label %originalBB38, label %originalBB38alteredBB

originalBB38:                                     ; preds = %for.inc, %originalBB38alteredBB
  %100 = load i32, i32* %i, align 4, !dbg !168
  %inc = add nsw i32 %100, 1, !dbg !168
  store i32 %inc, i32* %i, align 4, !dbg !168
  %101 = load i32, i32* @x.3
  %102 = load i32, i32* @y.4
  %103 = sub i32 %101, 1
  %104 = mul i32 %101, %103
  %105 = urem i32 %104, 2
  %106 = icmp eq i32 %105, 0
  %107 = icmp slt i32 %102, 10
  %108 = or i1 %106, %107
  br i1 %108, label %originalBBpart245, label %originalBB38alteredBB

originalBBpart245:                                ; preds = %originalBB38
  br label %for.cond, !dbg !169, !llvm.loop !170

for.end:                                          ; preds = %originalBBpart236
  %109 = load i32*, i32** %data, align 8, !dbg !172
  %110 = load i32, i32* %n, align 4, !dbg !173
  call void @comb_sort(i32* %109, i32 %110), !dbg !174
  %111 = load i32*, i32** %data, align 8, !dbg !175
  %arrayidx8 = getelementptr inbounds i32, i32* %111, i64 0, !dbg !175
  %112 = load i32, i32* %arrayidx8, align 4, !dbg !175
  store i32 %112, i32* @result, align 4, !dbg !176
  %113 = load i32*, i32** %data, align 8, !dbg !177
  %114 = bitcast i32* %113 to i8*, !dbg !177
  call void @free(i8* %114), !dbg !178
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !179
  store i32 0, i32* %retval, align 4, !dbg !180
  br label %return, !dbg !180

return:                                           ; preds = %for.end, %originalBBpart228, %originalBBpart2
  %115 = load i32, i32* %retval, align 4, !dbg !181
  ret i32 %115, !dbg !181

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !133
  br label %originalBB

originalBB10alteredBB:                            ; preds = %originalBB10, %if.end
  %116 = load i32, i32* %argc.addr, align 4, !dbg !137
  %_ = shl i32 %116, 1
  %_11 = sub i32 0, %116
  %gen = add i32 %_11, 1
  %subalteredBB = sub nsw i32 %116, 1, !dbg !138
  store i32 %subalteredBB, i32* %n, align 4, !dbg !136
  call void @llvm.dbg.declare(metadata !4, metadata !182, metadata !DIExpression()), !dbg !140
  %117 = load i32, i32* %n, align 4, !dbg !141
  %convalteredBB = sext i32 %117 to i64, !dbg !142
  %_12 = sub i64 %convalteredBB, 4
  %gen13 = mul i64 %_12, 4
  %_14 = sub i64 %convalteredBB, 4
  %gen15 = mul i64 %_14, 4
  %_16 = sub i64 0, %convalteredBB
  %gen17 = add i64 %_16, 4
  %_18 = sub i64 0, %convalteredBB
  %gen19 = add i64 %_18, 4
  %_20 = shl i64 %convalteredBB, 4
  %_21 = sub i64 0, %convalteredBB
  %gen22 = add i64 %_21, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !143
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !144
  %118 = bitcast i8* %callalteredBB to i32*, !dbg !145
  store i32* %118, i32** %data, align 8, !dbg !140
  %119 = load i32*, i32** %data, align 8, !dbg !146
  %toboolalteredBB = icmp ne i32* %119, null, !dbg !146
  br label %originalBB10

originalBB26alteredBB:                            ; preds = %originalBB26, %if.then1
  store i32 1, i32* %retval, align 4, !dbg !149
  br label %originalBB26

originalBB30alteredBB:                            ; preds = %originalBB30, %if.end2
  store i32 0, i32* %i, align 4, !dbg !152
  br label %originalBB30

originalBB34alteredBB:                            ; preds = %originalBB34, %for.cond
  %120 = load i32, i32* %i, align 4, !dbg !154
  %121 = load i32, i32* %n, align 4, !dbg !156
  %cmp3alteredBB = icmp slt i32 %120, %121, !dbg !157
  br label %originalBB34

originalBB38alteredBB:                            ; preds = %originalBB38, %for.inc
  %122 = load i32, i32* %i, align 4, !dbg !168
  %_39 = shl i32 %122, 1
  %_40 = sub i32 %122, 1
  %gen41 = mul i32 %_40, 1
  %_42 = sub i32 0, %122
  %gen43 = add i32 %_42, 1
  %incalteredBB = add nsw i32 %122, 1, !dbg !168
  store i32 %incalteredBB, i32* %i, align 4, !dbg !168
  br label %originalBB38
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/comb_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/comb_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "comb_sort", scope: !10, file: !10, line: 30, type: !16, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !6, !7}
!18 = !DILocalVariable(name: "arr", arg: 1, scope: !15, file: !10, line: 30, type: !6)
!19 = !DILocation(line: 30, column: 21, scope: !15)
!20 = !DILocalVariable(name: "n", arg: 2, scope: !15, file: !10, line: 30, type: !7)
!21 = !DILocation(line: 30, column: 30, scope: !15)
!22 = !DILocalVariable(name: "gap", scope: !15, file: !10, line: 32, type: !7)
!23 = !DILocation(line: 32, column: 9, scope: !15)
!24 = !DILocation(line: 32, column: 15, scope: !15)
!25 = !DILocalVariable(name: "swapped", scope: !15, file: !10, line: 33, type: !7)
!26 = !DILocation(line: 33, column: 9, scope: !15)
!27 = !DILocation(line: 35, column: 5, scope: !15)
!28 = !DILocation(line: 35, column: 12, scope: !15)
!29 = !DILocation(line: 35, column: 16, scope: !15)
!30 = !DILocation(line: 35, column: 20, scope: !15)
!31 = !DILocation(line: 35, column: 23, scope: !15)
!32 = !DILocation(line: 37, column: 16, scope: !33)
!33 = distinct !DILexicalBlock(scope: !15, file: !10, line: 35, column: 32)
!34 = !DILocation(line: 37, column: 20, scope: !33)
!35 = !DILocation(line: 37, column: 26, scope: !33)
!36 = !DILocation(line: 37, column: 13, scope: !33)
!37 = !DILocation(line: 38, column: 13, scope: !38)
!38 = distinct !DILexicalBlock(scope: !33, file: !10, line: 38, column: 13)
!39 = !DILocation(line: 38, column: 17, scope: !38)
!40 = !DILocation(line: 38, column: 22, scope: !38)
!41 = !DILocation(line: 38, column: 25, scope: !38)
!42 = !DILocation(line: 38, column: 29, scope: !38)
!43 = !DILocation(line: 38, column: 13, scope: !33)
!44 = !DILocation(line: 38, column: 40, scope: !38)
!45 = !DILocation(line: 38, column: 36, scope: !38)
!46 = !DILocation(line: 39, column: 13, scope: !47)
!47 = distinct !DILexicalBlock(scope: !33, file: !10, line: 39, column: 13)
!48 = !DILocation(line: 39, column: 17, scope: !47)
!49 = !DILocation(line: 39, column: 13, scope: !33)
!50 = !DILocation(line: 39, column: 26, scope: !47)
!51 = !DILocation(line: 39, column: 22, scope: !47)
!52 = !DILocation(line: 41, column: 17, scope: !33)
!53 = !DILocalVariable(name: "i", scope: !54, file: !10, line: 42, type: !7)
!54 = distinct !DILexicalBlock(scope: !33, file: !10, line: 42, column: 9)
!55 = !DILocation(line: 42, column: 18, scope: !54)
!56 = !DILocation(line: 42, column: 14, scope: !54)
!57 = !DILocation(line: 42, column: 25, scope: !58)
!58 = distinct !DILexicalBlock(scope: !54, file: !10, line: 42, column: 9)
!59 = !DILocation(line: 42, column: 29, scope: !58)
!60 = !DILocation(line: 42, column: 27, scope: !58)
!61 = !DILocation(line: 42, column: 35, scope: !58)
!62 = !DILocation(line: 42, column: 33, scope: !58)
!63 = !DILocation(line: 42, column: 9, scope: !54)
!64 = !DILocation(line: 43, column: 17, scope: !65)
!65 = distinct !DILexicalBlock(scope: !66, file: !10, line: 43, column: 17)
!66 = distinct !DILexicalBlock(scope: !58, file: !10, line: 42, column: 43)
!67 = !DILocation(line: 43, column: 21, scope: !65)
!68 = !DILocation(line: 43, column: 26, scope: !65)
!69 = !DILocation(line: 43, column: 30, scope: !65)
!70 = !DILocation(line: 43, column: 34, scope: !65)
!71 = !DILocation(line: 43, column: 32, scope: !65)
!72 = !DILocation(line: 43, column: 24, scope: !65)
!73 = !DILocation(line: 43, column: 17, scope: !66)
!74 = !DILocation(line: 44, column: 23, scope: !75)
!75 = distinct !DILexicalBlock(scope: !65, file: !10, line: 43, column: 40)
!76 = !DILocation(line: 44, column: 27, scope: !75)
!77 = !DILocation(line: 44, column: 32, scope: !75)
!78 = !DILocation(line: 44, column: 36, scope: !75)
!79 = !DILocation(line: 44, column: 40, scope: !75)
!80 = !DILocation(line: 44, column: 38, scope: !75)
!81 = !DILocation(line: 44, column: 17, scope: !75)
!82 = !DILocation(line: 45, column: 25, scope: !75)
!83 = !DILocation(line: 46, column: 13, scope: !75)
!84 = !DILocation(line: 47, column: 9, scope: !66)
!85 = !DILocation(line: 42, column: 38, scope: !58)
!86 = !DILocation(line: 42, column: 9, scope: !58)
!87 = distinct !{!87, !63, !88}
!88 = !DILocation(line: 47, column: 9, scope: !54)
!89 = distinct !{!89, !27, !90}
!90 = !DILocation(line: 48, column: 5, scope: !15)
!91 = !DILocation(line: 49, column: 1, scope: !15)
!92 = !DILocalVariable(name: "i", scope: !93, file: !10, line: 42, type: !7)
!93 = distinct !DILexicalBlock(scope: !94, file: !10, line: 42, column: 9)
!94 = distinct !DILexicalBlock(scope: !95, file: !10, line: 35, column: 32)
!95 = distinct !DISubprogram(name: "comb_sort", scope: !10, file: !10, line: 30, type: !16, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !96, retainedNodes: !4)
!96 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !97, splitDebugInlining: false, nameTableKind: None)
!97 = !{!98}
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(name: "result", scope: !96, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!100 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 22, type: !101, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!101 = !DISubroutineType(types: !102)
!102 = !{null, !6, !6}
!103 = !DILocalVariable(name: "a", arg: 1, scope: !100, file: !10, line: 22, type: !6)
!104 = !DILocation(line: 22, column: 30, scope: !100)
!105 = !DILocalVariable(name: "b", arg: 2, scope: !100, file: !10, line: 22, type: !6)
!106 = !DILocation(line: 22, column: 38, scope: !100)
!107 = !DILocalVariable(name: "tmp", scope: !100, file: !10, line: 24, type: !7)
!108 = !DILocation(line: 24, column: 9, scope: !100)
!109 = !DILocation(line: 24, column: 16, scope: !100)
!110 = !DILocation(line: 24, column: 15, scope: !100)
!111 = !DILocation(line: 25, column: 11, scope: !100)
!112 = !DILocation(line: 25, column: 10, scope: !100)
!113 = !DILocation(line: 25, column: 6, scope: !100)
!114 = !DILocation(line: 25, column: 8, scope: !100)
!115 = !DILocation(line: 26, column: 10, scope: !100)
!116 = !DILocation(line: 26, column: 6, scope: !100)
!117 = !DILocation(line: 26, column: 8, scope: !100)
!118 = !DILocation(line: 27, column: 1, scope: !100)
!119 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 51, type: !120, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!120 = !DISubroutineType(types: !121)
!121 = !{!7, !7, !122}
!122 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !123, size: 64)
!123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 64)
!124 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!125 = !DILocalVariable(name: "argc", arg: 1, scope: !119, file: !10, line: 51, type: !7)
!126 = !DILocation(line: 51, column: 14, scope: !119)
!127 = !DILocalVariable(name: "argv", arg: 2, scope: !119, file: !10, line: 51, type: !122)
!128 = !DILocation(line: 51, column: 26, scope: !119)
!129 = !DILocation(line: 53, column: 9, scope: !130)
!130 = distinct !DILexicalBlock(scope: !119, file: !10, line: 53, column: 9)
!131 = !DILocation(line: 53, column: 14, scope: !130)
!132 = !DILocation(line: 53, column: 9, scope: !119)
!133 = !DILocation(line: 54, column: 9, scope: !134)
!134 = distinct !DILexicalBlock(scope: !130, file: !10, line: 53, column: 20)
!135 = !DILocalVariable(name: "n", scope: !119, file: !10, line: 57, type: !7)
!136 = !DILocation(line: 57, column: 9, scope: !119)
!137 = !DILocation(line: 57, column: 13, scope: !119)
!138 = !DILocation(line: 57, column: 18, scope: !119)
!139 = !DILocalVariable(name: "data", scope: !119, file: !10, line: 60, type: !6)
!140 = !DILocation(line: 60, column: 10, scope: !119)
!141 = !DILocation(line: 60, column: 46, scope: !119)
!142 = !DILocation(line: 60, column: 31, scope: !119)
!143 = !DILocation(line: 60, column: 48, scope: !119)
!144 = !DILocation(line: 60, column: 24, scope: !119)
!145 = !DILocation(line: 60, column: 17, scope: !119)
!146 = !DILocation(line: 61, column: 10, scope: !147)
!147 = distinct !DILexicalBlock(scope: !119, file: !10, line: 61, column: 9)
!148 = !DILocation(line: 61, column: 9, scope: !119)
!149 = !DILocation(line: 61, column: 16, scope: !147)
!150 = !DILocalVariable(name: "i", scope: !151, file: !10, line: 64, type: !7)
!151 = distinct !DILexicalBlock(scope: !119, file: !10, line: 64, column: 5)
!152 = !DILocation(line: 64, column: 14, scope: !151)
!153 = !DILocation(line: 64, column: 10, scope: !151)
!154 = !DILocation(line: 64, column: 21, scope: !155)
!155 = distinct !DILexicalBlock(scope: !151, file: !10, line: 64, column: 5)
!156 = !DILocation(line: 64, column: 25, scope: !155)
!157 = !DILocation(line: 64, column: 23, scope: !155)
!158 = !DILocation(line: 64, column: 5, scope: !151)
!159 = !DILocation(line: 65, column: 24, scope: !160)
!160 = distinct !DILexicalBlock(scope: !155, file: !10, line: 64, column: 33)
!161 = !DILocation(line: 65, column: 29, scope: !160)
!162 = !DILocation(line: 65, column: 31, scope: !160)
!163 = !DILocation(line: 65, column: 19, scope: !160)
!164 = !DILocation(line: 65, column: 9, scope: !160)
!165 = !DILocation(line: 65, column: 14, scope: !160)
!166 = !DILocation(line: 65, column: 17, scope: !160)
!167 = !DILocation(line: 66, column: 5, scope: !160)
!168 = !DILocation(line: 64, column: 28, scope: !155)
!169 = !DILocation(line: 64, column: 5, scope: !155)
!170 = distinct !{!170, !158, !171}
!171 = !DILocation(line: 66, column: 5, scope: !151)
!172 = !DILocation(line: 69, column: 15, scope: !119)
!173 = !DILocation(line: 69, column: 21, scope: !119)
!174 = !DILocation(line: 69, column: 5, scope: !119)
!175 = !DILocation(line: 72, column: 14, scope: !119)
!176 = !DILocation(line: 72, column: 12, scope: !119)
!177 = !DILocation(line: 74, column: 10, scope: !119)
!178 = !DILocation(line: 74, column: 5, scope: !119)
!179 = !DILocation(line: 76, column: 5, scope: !119)
!180 = !DILocation(line: 77, column: 5, scope: !119)
!181 = !DILocation(line: 78, column: 1, scope: !119)
!182 = !DILocalVariable(name: "data", scope: !183, file: !10, line: 60, type: !6)
!183 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 51, type: !120, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !184, retainedNodes: !4)
!184 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !185, splitDebugInlining: false, nameTableKind: None)
!185 = !{!186}
!186 = !DIGlobalVariableExpression(var: !187, expr: !DIExpression())
!187 = distinct !DIGlobalVariable(name: "result", scope: !184, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)

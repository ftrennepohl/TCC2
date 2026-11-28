; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/iqr.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/iqr.c"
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
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
  %4 = sub i32 %2, 1
  %5 = mul i32 %2, %4
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  %8 = icmp slt i32 %3, 10
  %9 = or i1 %7, %8
  br i1 %9, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then, %originalBBalteredBB
  %10 = load i32, i32* @x.1
  %11 = load i32, i32* @y.2
  %12 = sub i32 %10, 1
  %13 = mul i32 %10, %12
  %14 = urem i32 %13, 2
  %15 = icmp eq i32 %14, 0
  %16 = icmp slt i32 %11, 10
  %17 = or i1 %15, %16
  br i1 %17, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %if.end28, !dbg !47

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %pivot, metadata !48, metadata !DIExpression()), !dbg !49
  %18 = load i32, i32* @x.1
  %19 = load i32, i32* @y.2
  %20 = sub i32 %18, 1
  %21 = mul i32 %18, %20
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %19, 10
  %25 = or i1 %23, %24
  br i1 %25, label %originalBB29, label %originalBB29alteredBB

originalBB29:                                     ; preds = %if.end, %originalBB29alteredBB
  %26 = load i32*, i32** %arr.addr, align 8, !dbg !50
  %27 = load i32, i32* %left.addr, align 4, !dbg !51
  %28 = load i32, i32* %right.addr, align 4, !dbg !52
  %add = add nsw i32 %27, %28, !dbg !53
  %div = sdiv i32 %add, 2, !dbg !54
  %idxprom = sext i32 %div to i64, !dbg !50
  %arrayidx = getelementptr inbounds i32, i32* %26, i64 %idxprom, !dbg !50
  %29 = load i32, i32* %arrayidx, align 4, !dbg !50
  store i32 %29, i32* %pivot, align 4, !dbg !49
  call void @llvm.dbg.declare(metadata i32* %i, metadata !55, metadata !DIExpression()), !dbg !56
  %30 = load i32, i32* %left.addr, align 4, !dbg !57
  store i32 %30, i32* %i, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata i32* %j, metadata !58, metadata !DIExpression()), !dbg !59
  %31 = load i32, i32* %right.addr, align 4, !dbg !60
  store i32 %31, i32* %j, align 4, !dbg !59
  %32 = load i32, i32* @x.1
  %33 = load i32, i32* @y.2
  %34 = sub i32 %32, 1
  %35 = mul i32 %32, %34
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %33, 10
  %39 = or i1 %37, %38
  br i1 %39, label %originalBBpart249, label %originalBB29alteredBB

originalBBpart249:                                ; preds = %originalBB29
  br label %while.cond, !dbg !61

while.cond:                                       ; preds = %if.end21, %originalBBpart249
  %40 = load i32, i32* %i, align 4, !dbg !62
  %41 = load i32, i32* %j, align 4, !dbg !63
  %cmp1 = icmp sle i32 %40, %41, !dbg !64
  br i1 %cmp1, label %while.body, label %while.end22, !dbg !61

while.body:                                       ; preds = %while.cond
  br label %while.cond2, !dbg !65

while.cond2:                                      ; preds = %while.body6, %while.body
  %42 = load i32*, i32** %arr.addr, align 8, !dbg !67
  %43 = load i32, i32* %i, align 4, !dbg !68
  %idxprom3 = sext i32 %43 to i64, !dbg !67
  %arrayidx4 = getelementptr inbounds i32, i32* %42, i64 %idxprom3, !dbg !67
  %44 = load i32, i32* %arrayidx4, align 4, !dbg !67
  %45 = load i32, i32* %pivot, align 4, !dbg !69
  %cmp5 = icmp slt i32 %44, %45, !dbg !70
  br i1 %cmp5, label %while.body6, label %while.end, !dbg !65

while.body6:                                      ; preds = %while.cond2
  %46 = load i32, i32* %i, align 4, !dbg !71
  %inc = add nsw i32 %46, 1, !dbg !71
  store i32 %inc, i32* %i, align 4, !dbg !71
  br label %while.cond2, !dbg !65, !llvm.loop !72

while.end:                                        ; preds = %while.cond2
  br label %while.cond7, !dbg !73

while.cond7:                                      ; preds = %while.body11, %while.end
  %47 = load i32, i32* @x.1
  %48 = load i32, i32* @y.2
  %49 = sub i32 %47, 1
  %50 = mul i32 %47, %49
  %51 = urem i32 %50, 2
  %52 = icmp eq i32 %51, 0
  %53 = icmp slt i32 %48, 10
  %54 = or i1 %52, %53
  br i1 %54, label %originalBB51, label %originalBB51alteredBB

originalBB51:                                     ; preds = %while.cond7, %originalBB51alteredBB
  %55 = load i32*, i32** %arr.addr, align 8, !dbg !74
  %56 = load i32, i32* %j, align 4, !dbg !75
  %idxprom8 = sext i32 %56 to i64, !dbg !74
  %arrayidx9 = getelementptr inbounds i32, i32* %55, i64 %idxprom8, !dbg !74
  %57 = load i32, i32* %arrayidx9, align 4, !dbg !74
  %58 = load i32, i32* %pivot, align 4, !dbg !76
  %cmp10 = icmp sgt i32 %57, %58, !dbg !77
  %59 = load i32, i32* @x.1
  %60 = load i32, i32* @y.2
  %61 = sub i32 %59, 1
  %62 = mul i32 %59, %61
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %60, 10
  %66 = or i1 %64, %65
  br i1 %66, label %originalBBpart253, label %originalBB51alteredBB

originalBBpart253:                                ; preds = %originalBB51
  br i1 %cmp10, label %while.body11, label %while.end12, !dbg !73

while.body11:                                     ; preds = %originalBBpart253
  %67 = load i32, i32* %j, align 4, !dbg !78
  %dec = add nsw i32 %67, -1, !dbg !78
  store i32 %dec, i32* %j, align 4, !dbg !78
  br label %while.cond7, !dbg !73, !llvm.loop !79

while.end12:                                      ; preds = %originalBBpart253
  %68 = load i32, i32* %i, align 4, !dbg !80
  %69 = load i32, i32* %j, align 4, !dbg !82
  %cmp13 = icmp sle i32 %68, %69, !dbg !83
  br i1 %cmp13, label %if.then14, label %if.end21, !dbg !84

if.then14:                                        ; preds = %while.end12
  %70 = load i32*, i32** %arr.addr, align 8, !dbg !85
  %71 = load i32, i32* %i, align 4, !dbg !87
  %idxprom15 = sext i32 %71 to i64, !dbg !85
  %arrayidx16 = getelementptr inbounds i32, i32* %70, i64 %idxprom15, !dbg !85
  %72 = load i32*, i32** %arr.addr, align 8, !dbg !88
  %73 = load i32, i32* %j, align 4, !dbg !89
  %idxprom17 = sext i32 %73 to i64, !dbg !88
  %arrayidx18 = getelementptr inbounds i32, i32* %72, i64 %idxprom17, !dbg !88
  call void @swap(i32* %arrayidx16, i32* %arrayidx18), !dbg !90
  %74 = load i32, i32* %i, align 4, !dbg !91
  %inc19 = add nsw i32 %74, 1, !dbg !91
  store i32 %inc19, i32* %i, align 4, !dbg !91
  %75 = load i32, i32* %j, align 4, !dbg !92
  %dec20 = add nsw i32 %75, -1, !dbg !92
  store i32 %dec20, i32* %j, align 4, !dbg !92
  br label %if.end21, !dbg !93

if.end21:                                         ; preds = %if.then14, %while.end12
  br label %while.cond, !dbg !61, !llvm.loop !94

while.end22:                                      ; preds = %while.cond
  %76 = load i32, i32* %left.addr, align 4, !dbg !96
  %77 = load i32, i32* %j, align 4, !dbg !98
  %cmp23 = icmp slt i32 %76, %77, !dbg !99
  br i1 %cmp23, label %if.then24, label %if.end25, !dbg !100

if.then24:                                        ; preds = %while.end22
  %78 = load i32, i32* @x.1
  %79 = load i32, i32* @y.2
  %80 = sub i32 %78, 1
  %81 = mul i32 %78, %80
  %82 = urem i32 %81, 2
  %83 = icmp eq i32 %82, 0
  %84 = icmp slt i32 %79, 10
  %85 = or i1 %83, %84
  br i1 %85, label %originalBB55, label %originalBB55alteredBB

originalBB55:                                     ; preds = %if.then24, %originalBB55alteredBB
  %86 = load i32*, i32** %arr.addr, align 8, !dbg !101
  %87 = load i32, i32* %left.addr, align 4, !dbg !102
  %88 = load i32, i32* %j, align 4, !dbg !103
  call void @quicksort(i32* %86, i32 %87, i32 %88), !dbg !104
  %89 = load i32, i32* @x.1
  %90 = load i32, i32* @y.2
  %91 = sub i32 %89, 1
  %92 = mul i32 %89, %91
  %93 = urem i32 %92, 2
  %94 = icmp eq i32 %93, 0
  %95 = icmp slt i32 %90, 10
  %96 = or i1 %94, %95
  br i1 %96, label %originalBBpart257, label %originalBB55alteredBB

originalBBpart257:                                ; preds = %originalBB55
  br label %if.end25, !dbg !104

if.end25:                                         ; preds = %originalBBpart257, %while.end22
  %97 = load i32, i32* @x.1
  %98 = load i32, i32* @y.2
  %99 = sub i32 %97, 1
  %100 = mul i32 %97, %99
  %101 = urem i32 %100, 2
  %102 = icmp eq i32 %101, 0
  %103 = icmp slt i32 %98, 10
  %104 = or i1 %102, %103
  br i1 %104, label %originalBB59, label %originalBB59alteredBB

originalBB59:                                     ; preds = %if.end25, %originalBB59alteredBB
  %105 = load i32, i32* %i, align 4, !dbg !105
  %106 = load i32, i32* %right.addr, align 4, !dbg !107
  %cmp26 = icmp slt i32 %105, %106, !dbg !108
  %107 = load i32, i32* @x.1
  %108 = load i32, i32* @y.2
  %109 = sub i32 %107, 1
  %110 = mul i32 %107, %109
  %111 = urem i32 %110, 2
  %112 = icmp eq i32 %111, 0
  %113 = icmp slt i32 %108, 10
  %114 = or i1 %112, %113
  br i1 %114, label %originalBBpart261, label %originalBB59alteredBB

originalBBpart261:                                ; preds = %originalBB59
  br i1 %cmp26, label %if.then27, label %if.end28, !dbg !109

if.then27:                                        ; preds = %originalBBpart261
  %115 = load i32*, i32** %arr.addr, align 8, !dbg !110
  %116 = load i32, i32* %i, align 4, !dbg !111
  %117 = load i32, i32* %right.addr, align 4, !dbg !112
  call void @quicksort(i32* %115, i32 %116, i32 %117), !dbg !113
  br label %if.end28, !dbg !113

if.end28:                                         ; preds = %originalBBpart2, %if.then27, %originalBBpart261
  %118 = load i32, i32* @x.1
  %119 = load i32, i32* @y.2
  %120 = sub i32 %118, 1
  %121 = mul i32 %118, %120
  %122 = urem i32 %121, 2
  %123 = icmp eq i32 %122, 0
  %124 = icmp slt i32 %119, 10
  %125 = or i1 %123, %124
  br i1 %125, label %originalBB63, label %originalBB63alteredBB

originalBB63:                                     ; preds = %if.end28, %originalBB63alteredBB
  %126 = load i32, i32* @x.1
  %127 = load i32, i32* @y.2
  %128 = sub i32 %126, 1
  %129 = mul i32 %126, %128
  %130 = urem i32 %129, 2
  %131 = icmp eq i32 %130, 0
  %132 = icmp slt i32 %127, 10
  %133 = or i1 %131, %132
  br i1 %133, label %originalBBpart265, label %originalBB63alteredBB

originalBBpart265:                                ; preds = %originalBB63
  ret void, !dbg !114

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  br label %originalBB

originalBB29alteredBB:                            ; preds = %originalBB29, %if.end
  %134 = load i32*, i32** %arr.addr, align 8, !dbg !50
  %135 = load i32, i32* %left.addr, align 4, !dbg !51
  %136 = load i32, i32* %right.addr, align 4, !dbg !52
  %_ = sub i32 0, %135
  %gen = add i32 %_, %136
  %_30 = shl i32 %135, %136
  %_31 = sub i32 %135, %136
  %gen32 = mul i32 %_31, %136
  %_33 = sub i32 %135, %136
  %gen34 = mul i32 %_33, %136
  %_35 = shl i32 %135, %136
  %_36 = sub i32 %135, %136
  %gen37 = mul i32 %_36, %136
  %addalteredBB = add nsw i32 %135, %136, !dbg !53
  %_38 = shl i32 %addalteredBB, 2
  %_39 = sub i32 0, %addalteredBB
  %gen40 = add i32 %_39, 2
  %_41 = sub i32 0, %addalteredBB
  %gen42 = add i32 %_41, 2
  %_43 = sub i32 0, %addalteredBB
  %gen44 = add i32 %_43, 2
  %_45 = shl i32 %addalteredBB, 2
  %_46 = sub i32 %addalteredBB, 2
  %gen47 = mul i32 %_46, 2
  %divalteredBB = sdiv i32 %addalteredBB, 2, !dbg !54
  %idxpromalteredBB = sext i32 %divalteredBB to i64, !dbg !50
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %134, i64 %idxpromalteredBB, !dbg !50
  %137 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !50
  store i32 %137, i32* %pivot, align 4, !dbg !49
  call void @llvm.dbg.declare(metadata !4, metadata !115, metadata !DIExpression()), !dbg !56
  %138 = load i32, i32* %left.addr, align 4, !dbg !57
  store i32 %138, i32* %i, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata !4, metadata !121, metadata !DIExpression()), !dbg !59
  %139 = load i32, i32* %right.addr, align 4, !dbg !60
  store i32 %139, i32* %j, align 4, !dbg !59
  br label %originalBB29

originalBB51alteredBB:                            ; preds = %originalBB51, %while.cond7
  %140 = load i32*, i32** %arr.addr, align 8, !dbg !74
  %141 = load i32, i32* %j, align 4, !dbg !75
  %idxprom8alteredBB = sext i32 %141 to i64, !dbg !74
  %arrayidx9alteredBB = getelementptr inbounds i32, i32* %140, i64 %idxprom8alteredBB, !dbg !74
  %142 = load i32, i32* %arrayidx9alteredBB, align 4, !dbg !74
  %143 = load i32, i32* %pivot, align 4, !dbg !76
  %cmp10alteredBB = icmp sgt i32 %142, %143, !dbg !77
  br label %originalBB51

originalBB55alteredBB:                            ; preds = %originalBB55, %if.then24
  %144 = load i32*, i32** %arr.addr, align 8, !dbg !101
  %145 = load i32, i32* %left.addr, align 4, !dbg !102
  %146 = load i32, i32* %j, align 4, !dbg !103
  call void @quicksort(i32* %144, i32 %145, i32 %146), !dbg !104
  br label %originalBB55

originalBB59alteredBB:                            ; preds = %originalBB59, %if.end25
  %147 = load i32, i32* %i, align 4, !dbg !105
  %148 = load i32, i32* %right.addr, align 4, !dbg !107
  %cmp26alteredBB = icmp slt i32 %147, %148, !dbg !108
  br label %originalBB59

originalBB63alteredBB:                            ; preds = %originalBB63, %if.end28
  br label %originalBB63
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @get_quartile(i32* %sorted, i32 %n, i32 %quartile) #0 !dbg !122 {
entry:
  %sorted.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %quartile.addr = alloca i32, align 4
  %index = alloca i32, align 4
  store i32* %sorted, i32** %sorted.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %sorted.addr, metadata !125, metadata !DIExpression()), !dbg !126
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !127, metadata !DIExpression()), !dbg !128
  store i32 %quartile, i32* %quartile.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %quartile.addr, metadata !129, metadata !DIExpression()), !dbg !130
  call void @llvm.dbg.declare(metadata i32* %index, metadata !131, metadata !DIExpression()), !dbg !132
  %0 = load i32, i32* %quartile.addr, align 4, !dbg !133
  %1 = load i32, i32* %n.addr, align 4, !dbg !134
  %sub = sub nsw i32 %1, 1, !dbg !135
  %mul = mul nsw i32 %0, %sub, !dbg !136
  %div = sdiv i32 %mul, 4, !dbg !137
  store i32 %div, i32* %index, align 4, !dbg !132
  %2 = load i32*, i32** %sorted.addr, align 8, !dbg !138
  %3 = load i32, i32* %index, align 4, !dbg !139
  %idxprom = sext i32 %3 to i64, !dbg !138
  %arrayidx = getelementptr inbounds i32, i32* %2, i64 %idxprom, !dbg !138
  %4 = load i32, i32* %arrayidx, align 4, !dbg !138
  ret i32 %4, !dbg !140
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !141 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %q1 = alloca i32, align 4
  %q3 = alloca i32, align 4
  %iqr = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !147, metadata !DIExpression()), !dbg !148
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !149, metadata !DIExpression()), !dbg !150
  %0 = load i32, i32* %argc.addr, align 4, !dbg !151
  %cmp = icmp sle i32 %0, 1, !dbg !153
  br i1 %cmp, label %if.then, label %if.end, !dbg !154

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !155
  br label %return, !dbg !155

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !157, metadata !DIExpression()), !dbg !158
  %1 = load i32, i32* %argc.addr, align 4, !dbg !159
  %sub = sub nsw i32 %1, 1, !dbg !160
  store i32 %sub, i32* %n, align 4, !dbg !158
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !161, metadata !DIExpression()), !dbg !162
  %2 = load i32, i32* %n, align 4, !dbg !163
  %conv = sext i32 %2 to i64, !dbg !163
  %mul = mul i64 %conv, 4, !dbg !164
  %call = call i8* @malloc(i64 %mul), !dbg !165
  %3 = bitcast i8* %call to i32*, !dbg !166
  store i32* %3, i32** %arr, align 8, !dbg !162
  %4 = load i32*, i32** %arr, align 8, !dbg !167
  %tobool = icmp ne i32* %4, null, !dbg !167
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !169

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !170
  br label %return, !dbg !170

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !172, metadata !DIExpression()), !dbg !174
  store i32 0, i32* %i, align 4, !dbg !174
  br label %for.cond, !dbg !175

for.cond:                                         ; preds = %for.inc, %if.end2
  %5 = load i32, i32* %i, align 4, !dbg !176
  %6 = load i32, i32* %n, align 4, !dbg !178
  %cmp3 = icmp slt i32 %5, %6, !dbg !179
  br i1 %cmp3, label %for.body, label %for.end, !dbg !180

for.body:                                         ; preds = %for.cond
  %7 = load i8**, i8*** %argv.addr, align 8, !dbg !181
  %8 = load i32, i32* %i, align 4, !dbg !183
  %add = add nsw i32 %8, 1, !dbg !184
  %idxprom = sext i32 %add to i64, !dbg !181
  %arrayidx = getelementptr inbounds i8*, i8** %7, i64 %idxprom, !dbg !181
  %9 = load i8*, i8** %arrayidx, align 8, !dbg !181
  %call5 = call i32 @atoi(i8* %9), !dbg !185
  %10 = load i32*, i32** %arr, align 8, !dbg !186
  %11 = load i32, i32* %i, align 4, !dbg !187
  %idxprom6 = sext i32 %11 to i64, !dbg !186
  %arrayidx7 = getelementptr inbounds i32, i32* %10, i64 %idxprom6, !dbg !186
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !188
  br label %for.inc, !dbg !189

for.inc:                                          ; preds = %for.body
  %12 = load i32, i32* %i, align 4, !dbg !190
  %inc = add nsw i32 %12, 1, !dbg !190
  store i32 %inc, i32* %i, align 4, !dbg !190
  br label %for.cond, !dbg !191, !llvm.loop !192

for.end:                                          ; preds = %for.cond
  %13 = load i32*, i32** %arr, align 8, !dbg !194
  %14 = load i32, i32* %n, align 4, !dbg !195
  %sub8 = sub nsw i32 %14, 1, !dbg !196
  call void @quicksort(i32* %13, i32 0, i32 %sub8), !dbg !197
  call void @llvm.dbg.declare(metadata i32* %q1, metadata !198, metadata !DIExpression()), !dbg !199
  %15 = load i32*, i32** %arr, align 8, !dbg !200
  %16 = load i32, i32* %n, align 4, !dbg !201
  %call9 = call i32 @get_quartile(i32* %15, i32 %16, i32 1), !dbg !202
  store i32 %call9, i32* %q1, align 4, !dbg !199
  call void @llvm.dbg.declare(metadata i32* %q3, metadata !203, metadata !DIExpression()), !dbg !204
  %17 = load i32*, i32** %arr, align 8, !dbg !205
  %18 = load i32, i32* %n, align 4, !dbg !206
  %call10 = call i32 @get_quartile(i32* %17, i32 %18, i32 3), !dbg !207
  store i32 %call10, i32* %q3, align 4, !dbg !204
  call void @llvm.dbg.declare(metadata i32* %iqr, metadata !208, metadata !DIExpression()), !dbg !209
  %19 = load i32, i32* %q3, align 4, !dbg !210
  %20 = load i32, i32* %q1, align 4, !dbg !211
  %sub11 = sub nsw i32 %19, %20, !dbg !212
  store i32 %sub11, i32* %iqr, align 4, !dbg !209
  %21 = load i32, i32* %iqr, align 4, !dbg !213
  store i32 %21, i32* @result, align 4, !dbg !214
  %22 = load i32*, i32** %arr, align 8, !dbg !215
  %23 = bitcast i32* %22 to i8*, !dbg !215
  call void @free(i8* %23), !dbg !216
  %call12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !217
  store i32 0, i32* %retval, align 4, !dbg !218
  br label %return, !dbg !218

return:                                           ; preds = %for.end, %if.then1, %if.then
  %24 = load i32, i32* @x.5
  %25 = load i32, i32* @y.6
  %26 = sub i32 %24, 1
  %27 = mul i32 %24, %26
  %28 = urem i32 %27, 2
  %29 = icmp eq i32 %28, 0
  %30 = icmp slt i32 %25, 10
  %31 = or i1 %29, %30
  br i1 %31, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %return, %originalBBalteredBB
  %32 = load i32, i32* %retval, align 4, !dbg !219
  %33 = load i32, i32* @x.5
  %34 = load i32, i32* @y.6
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  ret i32 %32, !dbg !219

originalBBalteredBB:                              ; preds = %originalBB, %return
  %41 = load i32, i32* %retval, align 4, !dbg !219
  br label %originalBB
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/iqr.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/iqr.c", directory: "/CC-Artifact")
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
!33 = distinct !DISubprogram(name: "quicksort", scope: !9, file: !9, line: 32, type: !34, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DISubroutineType(types: !35)
!35 = !{null, !6, !7, !7}
!36 = !DILocalVariable(name: "arr", arg: 1, scope: !33, file: !9, line: 32, type: !6)
!37 = !DILocation(line: 32, column: 21, scope: !33)
!38 = !DILocalVariable(name: "left", arg: 2, scope: !33, file: !9, line: 32, type: !7)
!39 = !DILocation(line: 32, column: 30, scope: !33)
!40 = !DILocalVariable(name: "right", arg: 3, scope: !33, file: !9, line: 32, type: !7)
!41 = !DILocation(line: 32, column: 40, scope: !33)
!42 = !DILocation(line: 33, column: 9, scope: !43)
!43 = distinct !DILexicalBlock(scope: !33, file: !9, line: 33, column: 9)
!44 = !DILocation(line: 33, column: 17, scope: !43)
!45 = !DILocation(line: 33, column: 14, scope: !43)
!46 = !DILocation(line: 33, column: 9, scope: !33)
!47 = !DILocation(line: 33, column: 24, scope: !43)
!48 = !DILocalVariable(name: "pivot", scope: !33, file: !9, line: 34, type: !7)
!49 = !DILocation(line: 34, column: 9, scope: !33)
!50 = !DILocation(line: 34, column: 17, scope: !33)
!51 = !DILocation(line: 34, column: 22, scope: !33)
!52 = !DILocation(line: 34, column: 29, scope: !33)
!53 = !DILocation(line: 34, column: 27, scope: !33)
!54 = !DILocation(line: 34, column: 36, scope: !33)
!55 = !DILocalVariable(name: "i", scope: !33, file: !9, line: 35, type: !7)
!56 = !DILocation(line: 35, column: 9, scope: !33)
!57 = !DILocation(line: 35, column: 13, scope: !33)
!58 = !DILocalVariable(name: "j", scope: !33, file: !9, line: 35, type: !7)
!59 = !DILocation(line: 35, column: 19, scope: !33)
!60 = !DILocation(line: 35, column: 23, scope: !33)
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
!115 = !DILocalVariable(name: "i", scope: !116, file: !9, line: 35, type: !7)
!116 = distinct !DISubprogram(name: "quicksort", scope: !9, file: !9, line: 32, type: !34, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !117, retainedNodes: !4)
!117 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !118, splitDebugInlining: false, nameTableKind: None)
!118 = !{!119}
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(name: "result", scope: !117, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!121 = !DILocalVariable(name: "j", scope: !116, file: !9, line: 35, type: !7)
!122 = distinct !DISubprogram(name: "get_quartile", scope: !9, file: !9, line: 50, type: !123, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!123 = !DISubroutineType(types: !124)
!124 = !{!7, !6, !7, !7}
!125 = !DILocalVariable(name: "sorted", arg: 1, scope: !122, file: !9, line: 50, type: !6)
!126 = !DILocation(line: 50, column: 23, scope: !122)
!127 = !DILocalVariable(name: "n", arg: 2, scope: !122, file: !9, line: 50, type: !7)
!128 = !DILocation(line: 50, column: 35, scope: !122)
!129 = !DILocalVariable(name: "quartile", arg: 3, scope: !122, file: !9, line: 50, type: !7)
!130 = !DILocation(line: 50, column: 42, scope: !122)
!131 = !DILocalVariable(name: "index", scope: !122, file: !9, line: 51, type: !7)
!132 = !DILocation(line: 51, column: 9, scope: !122)
!133 = !DILocation(line: 51, column: 18, scope: !122)
!134 = !DILocation(line: 51, column: 30, scope: !122)
!135 = !DILocation(line: 51, column: 32, scope: !122)
!136 = !DILocation(line: 51, column: 27, scope: !122)
!137 = !DILocation(line: 51, column: 38, scope: !122)
!138 = !DILocation(line: 52, column: 12, scope: !122)
!139 = !DILocation(line: 52, column: 19, scope: !122)
!140 = !DILocation(line: 52, column: 5, scope: !122)
!141 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 55, type: !142, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!142 = !DISubroutineType(types: !143)
!143 = !{!7, !7, !144}
!144 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !145, size: 64)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !146, size: 64)
!146 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!147 = !DILocalVariable(name: "argc", arg: 1, scope: !141, file: !9, line: 55, type: !7)
!148 = !DILocation(line: 55, column: 14, scope: !141)
!149 = !DILocalVariable(name: "argv", arg: 2, scope: !141, file: !9, line: 55, type: !144)
!150 = !DILocation(line: 55, column: 26, scope: !141)
!151 = !DILocation(line: 56, column: 9, scope: !152)
!152 = distinct !DILexicalBlock(scope: !141, file: !9, line: 56, column: 9)
!153 = !DILocation(line: 56, column: 14, scope: !152)
!154 = !DILocation(line: 56, column: 9, scope: !141)
!155 = !DILocation(line: 57, column: 9, scope: !156)
!156 = distinct !DILexicalBlock(scope: !152, file: !9, line: 56, column: 20)
!157 = !DILocalVariable(name: "n", scope: !141, file: !9, line: 60, type: !7)
!158 = !DILocation(line: 60, column: 9, scope: !141)
!159 = !DILocation(line: 60, column: 13, scope: !141)
!160 = !DILocation(line: 60, column: 18, scope: !141)
!161 = !DILocalVariable(name: "arr", scope: !141, file: !9, line: 61, type: !6)
!162 = !DILocation(line: 61, column: 10, scope: !141)
!163 = !DILocation(line: 61, column: 30, scope: !141)
!164 = !DILocation(line: 61, column: 32, scope: !141)
!165 = !DILocation(line: 61, column: 23, scope: !141)
!166 = !DILocation(line: 61, column: 16, scope: !141)
!167 = !DILocation(line: 62, column: 10, scope: !168)
!168 = distinct !DILexicalBlock(scope: !141, file: !9, line: 62, column: 9)
!169 = !DILocation(line: 62, column: 9, scope: !141)
!170 = !DILocation(line: 63, column: 9, scope: !171)
!171 = distinct !DILexicalBlock(scope: !168, file: !9, line: 62, column: 15)
!172 = !DILocalVariable(name: "i", scope: !173, file: !9, line: 66, type: !7)
!173 = distinct !DILexicalBlock(scope: !141, file: !9, line: 66, column: 5)
!174 = !DILocation(line: 66, column: 14, scope: !173)
!175 = !DILocation(line: 66, column: 10, scope: !173)
!176 = !DILocation(line: 66, column: 21, scope: !177)
!177 = distinct !DILexicalBlock(scope: !173, file: !9, line: 66, column: 5)
!178 = !DILocation(line: 66, column: 25, scope: !177)
!179 = !DILocation(line: 66, column: 23, scope: !177)
!180 = !DILocation(line: 66, column: 5, scope: !173)
!181 = !DILocation(line: 67, column: 23, scope: !182)
!182 = distinct !DILexicalBlock(scope: !177, file: !9, line: 66, column: 33)
!183 = !DILocation(line: 67, column: 28, scope: !182)
!184 = !DILocation(line: 67, column: 30, scope: !182)
!185 = !DILocation(line: 67, column: 18, scope: !182)
!186 = !DILocation(line: 67, column: 9, scope: !182)
!187 = !DILocation(line: 67, column: 13, scope: !182)
!188 = !DILocation(line: 67, column: 16, scope: !182)
!189 = !DILocation(line: 68, column: 5, scope: !182)
!190 = !DILocation(line: 66, column: 28, scope: !177)
!191 = !DILocation(line: 66, column: 5, scope: !177)
!192 = distinct !{!192, !180, !193}
!193 = !DILocation(line: 68, column: 5, scope: !173)
!194 = !DILocation(line: 71, column: 15, scope: !141)
!195 = !DILocation(line: 71, column: 23, scope: !141)
!196 = !DILocation(line: 71, column: 25, scope: !141)
!197 = !DILocation(line: 71, column: 5, scope: !141)
!198 = !DILocalVariable(name: "q1", scope: !141, file: !9, line: 73, type: !7)
!199 = !DILocation(line: 73, column: 9, scope: !141)
!200 = !DILocation(line: 73, column: 27, scope: !141)
!201 = !DILocation(line: 73, column: 32, scope: !141)
!202 = !DILocation(line: 73, column: 14, scope: !141)
!203 = !DILocalVariable(name: "q3", scope: !141, file: !9, line: 74, type: !7)
!204 = !DILocation(line: 74, column: 9, scope: !141)
!205 = !DILocation(line: 74, column: 27, scope: !141)
!206 = !DILocation(line: 74, column: 32, scope: !141)
!207 = !DILocation(line: 74, column: 14, scope: !141)
!208 = !DILocalVariable(name: "iqr", scope: !141, file: !9, line: 76, type: !7)
!209 = !DILocation(line: 76, column: 9, scope: !141)
!210 = !DILocation(line: 76, column: 15, scope: !141)
!211 = !DILocation(line: 76, column: 20, scope: !141)
!212 = !DILocation(line: 76, column: 18, scope: !141)
!213 = !DILocation(line: 77, column: 14, scope: !141)
!214 = !DILocation(line: 77, column: 12, scope: !141)
!215 = !DILocation(line: 79, column: 10, scope: !141)
!216 = !DILocation(line: 79, column: 5, scope: !141)
!217 = !DILocation(line: 81, column: 5, scope: !141)
!218 = !DILocation(line: 83, column: 5, scope: !141)
!219 = !DILocation(line: 84, column: 1, scope: !141)

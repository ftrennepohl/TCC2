; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/cocktail_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/cocktail_sort.c"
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
define dso_local void @cocktail_sort(i32* %arr, i32 %n) #0 !dbg !34 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %start = alloca i32, align 4
  %end = alloca i32, align 4
  %swapped = alloca i32, align 4
  %i = alloca i32, align 4
  %i12 = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !37, metadata !DIExpression()), !dbg !38
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !39, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.declare(metadata i32* %start, metadata !41, metadata !DIExpression()), !dbg !42
  store i32 0, i32* %start, align 4, !dbg !42
  call void @llvm.dbg.declare(metadata i32* %end, metadata !43, metadata !DIExpression()), !dbg !44
  %0 = load i32, i32* %n.addr, align 4, !dbg !45
  %sub = sub nsw i32 %0, 1, !dbg !46
  store i32 %sub, i32* %end, align 4, !dbg !44
  call void @llvm.dbg.declare(metadata i32* %swapped, metadata !47, metadata !DIExpression()), !dbg !48
  store i32 1, i32* %swapped, align 4, !dbg !48
  br label %while.cond, !dbg !49

while.cond:                                       ; preds = %for.end31, %entry
  %1 = load i32, i32* @x.1
  %2 = load i32, i32* @y.2
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %while.cond, %originalBBalteredBB
  %9 = load i32, i32* %swapped, align 4, !dbg !50
  %tobool = icmp ne i32 %9, 0, !dbg !49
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
  br i1 %tobool, label %while.body, label %while.end, !dbg !49

while.body:                                       ; preds = %originalBBpart2
  store i32 0, i32* %swapped, align 4, !dbg !51
  call void @llvm.dbg.declare(metadata i32* %i, metadata !53, metadata !DIExpression()), !dbg !55
  %18 = load i32, i32* %start, align 4, !dbg !56
  store i32 %18, i32* %i, align 4, !dbg !55
  br label %for.cond, !dbg !57

for.cond:                                         ; preds = %for.inc, %while.body
  %19 = load i32, i32* %i, align 4, !dbg !58
  %20 = load i32, i32* %end, align 4, !dbg !60
  %cmp = icmp slt i32 %19, %20, !dbg !61
  br i1 %cmp, label %for.body, label %for.end, !dbg !62

for.body:                                         ; preds = %for.cond
  %21 = load i32, i32* @x.1
  %22 = load i32, i32* @y.2
  %23 = sub i32 %21, 1
  %24 = mul i32 %21, %23
  %25 = urem i32 %24, 2
  %26 = icmp eq i32 %25, 0
  %27 = icmp slt i32 %22, 10
  %28 = or i1 %26, %27
  br i1 %28, label %originalBB33, label %originalBB33alteredBB

originalBB33:                                     ; preds = %for.body, %originalBB33alteredBB
  %29 = load i32*, i32** %arr.addr, align 8, !dbg !63
  %30 = load i32, i32* %i, align 4, !dbg !66
  %idxprom = sext i32 %30 to i64, !dbg !63
  %arrayidx = getelementptr inbounds i32, i32* %29, i64 %idxprom, !dbg !63
  %31 = load i32, i32* %arrayidx, align 4, !dbg !63
  %32 = load i32*, i32** %arr.addr, align 8, !dbg !67
  %33 = load i32, i32* %i, align 4, !dbg !68
  %add = add nsw i32 %33, 1, !dbg !69
  %idxprom1 = sext i32 %add to i64, !dbg !67
  %arrayidx2 = getelementptr inbounds i32, i32* %32, i64 %idxprom1, !dbg !67
  %34 = load i32, i32* %arrayidx2, align 4, !dbg !67
  %cmp3 = icmp sgt i32 %31, %34, !dbg !70
  %35 = load i32, i32* @x.1
  %36 = load i32, i32* @y.2
  %37 = sub i32 %35, 1
  %38 = mul i32 %35, %37
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %36, 10
  %42 = or i1 %40, %41
  br i1 %42, label %originalBBpart235, label %originalBB33alteredBB

originalBBpart235:                                ; preds = %originalBB33
  br i1 %cmp3, label %if.then, label %if.end, !dbg !71

if.then:                                          ; preds = %originalBBpart235
  %43 = load i32, i32* @x.1
  %44 = load i32, i32* @y.2
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBB37, label %originalBB37alteredBB

originalBB37:                                     ; preds = %if.then, %originalBB37alteredBB
  %51 = load i32*, i32** %arr.addr, align 8, !dbg !72
  %52 = load i32, i32* %i, align 4, !dbg !74
  %idxprom4 = sext i32 %52 to i64, !dbg !72
  %arrayidx5 = getelementptr inbounds i32, i32* %51, i64 %idxprom4, !dbg !72
  %53 = load i32*, i32** %arr.addr, align 8, !dbg !75
  %54 = load i32, i32* %i, align 4, !dbg !76
  %add6 = add nsw i32 %54, 1, !dbg !77
  %idxprom7 = sext i32 %add6 to i64, !dbg !75
  %arrayidx8 = getelementptr inbounds i32, i32* %53, i64 %idxprom7, !dbg !75
  call void @swap(i32* %arrayidx5, i32* %arrayidx8), !dbg !78
  store i32 1, i32* %swapped, align 4, !dbg !79
  %55 = load i32, i32* @x.1
  %56 = load i32, i32* @y.2
  %57 = sub i32 %55, 1
  %58 = mul i32 %55, %57
  %59 = urem i32 %58, 2
  %60 = icmp eq i32 %59, 0
  %61 = icmp slt i32 %56, 10
  %62 = or i1 %60, %61
  br i1 %62, label %originalBBpart245, label %originalBB37alteredBB

originalBBpart245:                                ; preds = %originalBB37
  br label %if.end, !dbg !80

if.end:                                           ; preds = %originalBBpart245, %originalBBpart235
  br label %for.inc, !dbg !81

for.inc:                                          ; preds = %if.end
  %63 = load i32, i32* %i, align 4, !dbg !82
  %inc = add nsw i32 %63, 1, !dbg !82
  store i32 %inc, i32* %i, align 4, !dbg !82
  br label %for.cond, !dbg !83, !llvm.loop !84

for.end:                                          ; preds = %for.cond
  %64 = load i32, i32* %swapped, align 4, !dbg !86
  %tobool9 = icmp ne i32 %64, 0, !dbg !86
  br i1 %tobool9, label %if.end11, label %if.then10, !dbg !88

if.then10:                                        ; preds = %for.end
  br label %while.end, !dbg !89

if.end11:                                         ; preds = %for.end
  store i32 0, i32* %swapped, align 4, !dbg !90
  %65 = load i32, i32* %end, align 4, !dbg !91
  %dec = add nsw i32 %65, -1, !dbg !91
  store i32 %dec, i32* %end, align 4, !dbg !91
  call void @llvm.dbg.declare(metadata i32* %i12, metadata !92, metadata !DIExpression()), !dbg !94
  %66 = load i32, i32* %end, align 4, !dbg !95
  store i32 %66, i32* %i12, align 4, !dbg !94
  br label %for.cond13, !dbg !96

for.cond13:                                       ; preds = %for.inc29, %if.end11
  %67 = load i32, i32* @x.1
  %68 = load i32, i32* @y.2
  %69 = sub i32 %67, 1
  %70 = mul i32 %67, %69
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %68, 10
  %74 = or i1 %72, %73
  br i1 %74, label %originalBB47, label %originalBB47alteredBB

originalBB47:                                     ; preds = %for.cond13, %originalBB47alteredBB
  %75 = load i32, i32* %i12, align 4, !dbg !97
  %76 = load i32, i32* %start, align 4, !dbg !99
  %cmp14 = icmp sgt i32 %75, %76, !dbg !100
  %77 = load i32, i32* @x.1
  %78 = load i32, i32* @y.2
  %79 = sub i32 %77, 1
  %80 = mul i32 %77, %79
  %81 = urem i32 %80, 2
  %82 = icmp eq i32 %81, 0
  %83 = icmp slt i32 %78, 10
  %84 = or i1 %82, %83
  br i1 %84, label %originalBBpart249, label %originalBB47alteredBB

originalBBpart249:                                ; preds = %originalBB47
  br i1 %cmp14, label %for.body15, label %for.end31, !dbg !101

for.body15:                                       ; preds = %originalBBpart249
  %85 = load i32*, i32** %arr.addr, align 8, !dbg !102
  %86 = load i32, i32* %i12, align 4, !dbg !105
  %sub16 = sub nsw i32 %86, 1, !dbg !106
  %idxprom17 = sext i32 %sub16 to i64, !dbg !102
  %arrayidx18 = getelementptr inbounds i32, i32* %85, i64 %idxprom17, !dbg !102
  %87 = load i32, i32* %arrayidx18, align 4, !dbg !102
  %88 = load i32*, i32** %arr.addr, align 8, !dbg !107
  %89 = load i32, i32* %i12, align 4, !dbg !108
  %idxprom19 = sext i32 %89 to i64, !dbg !107
  %arrayidx20 = getelementptr inbounds i32, i32* %88, i64 %idxprom19, !dbg !107
  %90 = load i32, i32* %arrayidx20, align 4, !dbg !107
  %cmp21 = icmp sgt i32 %87, %90, !dbg !109
  br i1 %cmp21, label %if.then22, label %if.end28, !dbg !110

if.then22:                                        ; preds = %for.body15
  %91 = load i32*, i32** %arr.addr, align 8, !dbg !111
  %92 = load i32, i32* %i12, align 4, !dbg !113
  %sub23 = sub nsw i32 %92, 1, !dbg !114
  %idxprom24 = sext i32 %sub23 to i64, !dbg !111
  %arrayidx25 = getelementptr inbounds i32, i32* %91, i64 %idxprom24, !dbg !111
  %93 = load i32*, i32** %arr.addr, align 8, !dbg !115
  %94 = load i32, i32* %i12, align 4, !dbg !116
  %idxprom26 = sext i32 %94 to i64, !dbg !115
  %arrayidx27 = getelementptr inbounds i32, i32* %93, i64 %idxprom26, !dbg !115
  call void @swap(i32* %arrayidx25, i32* %arrayidx27), !dbg !117
  store i32 1, i32* %swapped, align 4, !dbg !118
  br label %if.end28, !dbg !119

if.end28:                                         ; preds = %if.then22, %for.body15
  br label %for.inc29, !dbg !120

for.inc29:                                        ; preds = %if.end28
  %95 = load i32, i32* %i12, align 4, !dbg !121
  %dec30 = add nsw i32 %95, -1, !dbg !121
  store i32 %dec30, i32* %i12, align 4, !dbg !121
  br label %for.cond13, !dbg !122, !llvm.loop !123

for.end31:                                        ; preds = %originalBBpart249
  %96 = load i32, i32* %start, align 4, !dbg !125
  %inc32 = add nsw i32 %96, 1, !dbg !125
  store i32 %inc32, i32* %start, align 4, !dbg !125
  br label %while.cond, !dbg !49, !llvm.loop !126

while.end:                                        ; preds = %if.then10, %originalBBpart2
  %97 = load i32, i32* @x.1
  %98 = load i32, i32* @y.2
  %99 = sub i32 %97, 1
  %100 = mul i32 %97, %99
  %101 = urem i32 %100, 2
  %102 = icmp eq i32 %101, 0
  %103 = icmp slt i32 %98, 10
  %104 = or i1 %102, %103
  br i1 %104, label %originalBB51, label %originalBB51alteredBB

originalBB51:                                     ; preds = %while.end, %originalBB51alteredBB
  %105 = load i32, i32* @x.1
  %106 = load i32, i32* @y.2
  %107 = sub i32 %105, 1
  %108 = mul i32 %105, %107
  %109 = urem i32 %108, 2
  %110 = icmp eq i32 %109, 0
  %111 = icmp slt i32 %106, 10
  %112 = or i1 %110, %111
  br i1 %112, label %originalBBpart253, label %originalBB51alteredBB

originalBBpart253:                                ; preds = %originalBB51
  ret void, !dbg !128

originalBBalteredBB:                              ; preds = %originalBB, %while.cond
  %113 = load i32, i32* %swapped, align 4, !dbg !50
  %toboolalteredBB = icmp ne i32 %113, 0, !dbg !49
  br label %originalBB

originalBB33alteredBB:                            ; preds = %originalBB33, %for.body
  %114 = load i32*, i32** %arr.addr, align 8, !dbg !63
  %115 = load i32, i32* %i, align 4, !dbg !66
  %idxpromalteredBB = sext i32 %115 to i64, !dbg !63
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %114, i64 %idxpromalteredBB, !dbg !63
  %116 = load i32, i32* %arrayidxalteredBB, align 4, !dbg !63
  %117 = load i32*, i32** %arr.addr, align 8, !dbg !67
  %118 = load i32, i32* %i, align 4, !dbg !68
  %_ = sub i32 %118, 1
  %gen = mul i32 %_, 1
  %addalteredBB = add nsw i32 %118, 1, !dbg !69
  %idxprom1alteredBB = sext i32 %addalteredBB to i64, !dbg !67
  %arrayidx2alteredBB = getelementptr inbounds i32, i32* %117, i64 %idxprom1alteredBB, !dbg !67
  %119 = load i32, i32* %arrayidx2alteredBB, align 4, !dbg !67
  %cmp3alteredBB = icmp sgt i32 %116, %119, !dbg !70
  br label %originalBB33

originalBB37alteredBB:                            ; preds = %originalBB37, %if.then
  %120 = load i32*, i32** %arr.addr, align 8, !dbg !72
  %121 = load i32, i32* %i, align 4, !dbg !74
  %idxprom4alteredBB = sext i32 %121 to i64, !dbg !72
  %arrayidx5alteredBB = getelementptr inbounds i32, i32* %120, i64 %idxprom4alteredBB, !dbg !72
  %122 = load i32*, i32** %arr.addr, align 8, !dbg !75
  %123 = load i32, i32* %i, align 4, !dbg !76
  %_38 = sub i32 %123, 1
  %gen39 = mul i32 %_38, 1
  %_40 = sub i32 0, %123
  %gen41 = add i32 %_40, 1
  %_42 = sub i32 0, %123
  %gen43 = add i32 %_42, 1
  %add6alteredBB = add nsw i32 %123, 1, !dbg !77
  %idxprom7alteredBB = sext i32 %add6alteredBB to i64, !dbg !75
  %arrayidx8alteredBB = getelementptr inbounds i32, i32* %122, i64 %idxprom7alteredBB, !dbg !75
  call void @swap(i32* %arrayidx5alteredBB, i32* %arrayidx8alteredBB), !dbg !78
  store i32 1, i32* %swapped, align 4, !dbg !79
  br label %originalBB37

originalBB47alteredBB:                            ; preds = %originalBB47, %for.cond13
  %124 = load i32, i32* %i12, align 4, !dbg !97
  %125 = load i32, i32* %start, align 4, !dbg !99
  %cmp14alteredBB = icmp sgt i32 %124, %125, !dbg !100
  br label %originalBB47

originalBB51alteredBB:                            ; preds = %originalBB51, %while.end
  br label %originalBB51
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !129 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !135, metadata !DIExpression()), !dbg !136
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !137, metadata !DIExpression()), !dbg !138
  %0 = load i32, i32* %argc.addr, align 4, !dbg !139
  %cmp = icmp sle i32 %0, 1, !dbg !141
  br i1 %cmp, label %if.then, label %if.end, !dbg !142

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !143
  br label %return, !dbg !143

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !145, metadata !DIExpression()), !dbg !146
  %1 = load i32, i32* @x.3
  %2 = load i32, i32* @y.4
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end, %originalBBalteredBB
  %9 = load i32, i32* %argc.addr, align 4, !dbg !147
  %sub = sub nsw i32 %9, 1, !dbg !148
  store i32 %sub, i32* %n, align 4, !dbg !146
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !149, metadata !DIExpression()), !dbg !150
  %10 = load i32, i32* %n, align 4, !dbg !151
  %conv = sext i32 %10 to i64, !dbg !152
  %mul = mul i64 %conv, 4, !dbg !153
  %call = call i8* @malloc(i64 %mul), !dbg !154
  %11 = bitcast i8* %call to i32*, !dbg !155
  store i32* %11, i32** %arr, align 8, !dbg !150
  %12 = load i32*, i32** %arr, align 8, !dbg !156
  %tobool = icmp ne i32* %12, null, !dbg !156
  %13 = load i32, i32* @x.3
  %14 = load i32, i32* @y.4
  %15 = sub i32 %13, 1
  %16 = mul i32 %13, %15
  %17 = urem i32 %16, 2
  %18 = icmp eq i32 %17, 0
  %19 = icmp slt i32 %14, 10
  %20 = or i1 %18, %19
  br i1 %20, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !158

if.then1:                                         ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !159
  br label %return, !dbg !159

if.end2:                                          ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %i, metadata !160, metadata !DIExpression()), !dbg !162
  store i32 0, i32* %i, align 4, !dbg !162
  br label %for.cond, !dbg !163

for.cond:                                         ; preds = %originalBBpart235, %if.end2
  %21 = load i32, i32* %i, align 4, !dbg !164
  %22 = load i32, i32* %n, align 4, !dbg !166
  %cmp3 = icmp slt i32 %21, %22, !dbg !167
  br i1 %cmp3, label %for.body, label %for.end, !dbg !168

for.body:                                         ; preds = %for.cond
  %23 = load i32, i32* @x.3
  %24 = load i32, i32* @y.4
  %25 = sub i32 %23, 1
  %26 = mul i32 %23, %25
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %24, 10
  %30 = or i1 %28, %29
  br i1 %30, label %originalBB19, label %originalBB19alteredBB

originalBB19:                                     ; preds = %for.body, %originalBB19alteredBB
  %31 = load i8**, i8*** %argv.addr, align 8, !dbg !169
  %32 = load i32, i32* %i, align 4, !dbg !171
  %add = add nsw i32 %32, 1, !dbg !172
  %idxprom = sext i32 %add to i64, !dbg !169
  %arrayidx = getelementptr inbounds i8*, i8** %31, i64 %idxprom, !dbg !169
  %33 = load i8*, i8** %arrayidx, align 8, !dbg !169
  %call5 = call i32 @atoi(i8* %33), !dbg !173
  %34 = load i32*, i32** %arr, align 8, !dbg !174
  %35 = load i32, i32* %i, align 4, !dbg !175
  %idxprom6 = sext i32 %35 to i64, !dbg !174
  %arrayidx7 = getelementptr inbounds i32, i32* %34, i64 %idxprom6, !dbg !174
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !176
  %36 = load i32, i32* @x.3
  %37 = load i32, i32* @y.4
  %38 = sub i32 %36, 1
  %39 = mul i32 %36, %38
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %37, 10
  %43 = or i1 %41, %42
  br i1 %43, label %originalBBpart229, label %originalBB19alteredBB

originalBBpart229:                                ; preds = %originalBB19
  br label %for.inc, !dbg !177

for.inc:                                          ; preds = %originalBBpart229
  %44 = load i32, i32* @x.3
  %45 = load i32, i32* @y.4
  %46 = sub i32 %44, 1
  %47 = mul i32 %44, %46
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %45, 10
  %51 = or i1 %49, %50
  br i1 %51, label %originalBB31, label %originalBB31alteredBB

originalBB31:                                     ; preds = %for.inc, %originalBB31alteredBB
  %52 = load i32, i32* %i, align 4, !dbg !178
  %inc = add nsw i32 %52, 1, !dbg !178
  store i32 %inc, i32* %i, align 4, !dbg !178
  %53 = load i32, i32* @x.3
  %54 = load i32, i32* @y.4
  %55 = sub i32 %53, 1
  %56 = mul i32 %53, %55
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %54, 10
  %60 = or i1 %58, %59
  br i1 %60, label %originalBBpart235, label %originalBB31alteredBB

originalBBpart235:                                ; preds = %originalBB31
  br label %for.cond, !dbg !179, !llvm.loop !180

for.end:                                          ; preds = %for.cond
  %61 = load i32, i32* @x.3
  %62 = load i32, i32* @y.4
  %63 = sub i32 %61, 1
  %64 = mul i32 %61, %63
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %62, 10
  %68 = or i1 %66, %67
  br i1 %68, label %originalBB37, label %originalBB37alteredBB

originalBB37:                                     ; preds = %for.end, %originalBB37alteredBB
  %69 = load i32*, i32** %arr, align 8, !dbg !182
  %70 = load i32, i32* %n, align 4, !dbg !183
  call void @cocktail_sort(i32* %69, i32 %70), !dbg !184
  %71 = load i32*, i32** %arr, align 8, !dbg !185
  %arrayidx8 = getelementptr inbounds i32, i32* %71, i64 0, !dbg !185
  %72 = load i32, i32* %arrayidx8, align 4, !dbg !185
  store i32 %72, i32* @result, align 4, !dbg !186
  %73 = load i32*, i32** %arr, align 8, !dbg !187
  %74 = bitcast i32* %73 to i8*, !dbg !187
  call void @free(i8* %74), !dbg !188
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !189
  store i32 0, i32* %retval, align 4, !dbg !190
  %75 = load i32, i32* @x.3
  %76 = load i32, i32* @y.4
  %77 = sub i32 %75, 1
  %78 = mul i32 %75, %77
  %79 = urem i32 %78, 2
  %80 = icmp eq i32 %79, 0
  %81 = icmp slt i32 %76, 10
  %82 = or i1 %80, %81
  br i1 %82, label %originalBBpart239, label %originalBB37alteredBB

originalBBpart239:                                ; preds = %originalBB37
  br label %return, !dbg !190

return:                                           ; preds = %originalBBpart239, %if.then1, %if.then
  %83 = load i32, i32* @x.3
  %84 = load i32, i32* @y.4
  %85 = sub i32 %83, 1
  %86 = mul i32 %83, %85
  %87 = urem i32 %86, 2
  %88 = icmp eq i32 %87, 0
  %89 = icmp slt i32 %84, 10
  %90 = or i1 %88, %89
  br i1 %90, label %originalBB41, label %originalBB41alteredBB

originalBB41:                                     ; preds = %return, %originalBB41alteredBB
  %91 = load i32, i32* %retval, align 4, !dbg !191
  %92 = load i32, i32* @x.3
  %93 = load i32, i32* @y.4
  %94 = sub i32 %92, 1
  %95 = mul i32 %92, %94
  %96 = urem i32 %95, 2
  %97 = icmp eq i32 %96, 0
  %98 = icmp slt i32 %93, 10
  %99 = or i1 %97, %98
  br i1 %99, label %originalBBpart243, label %originalBB41alteredBB

originalBBpart243:                                ; preds = %originalBB41
  ret i32 %91, !dbg !191

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %100 = load i32, i32* %argc.addr, align 4, !dbg !147
  %_ = sub i32 %100, 1
  %gen = mul i32 %_, 1
  %_10 = shl i32 %100, 1
  %_11 = sub i32 %100, 1
  %gen12 = mul i32 %_11, 1
  %_13 = sub i32 %100, 1
  %gen14 = mul i32 %_13, 1
  %_15 = sub i32 0, %100
  %gen16 = add i32 %_15, 1
  %subalteredBB = sub nsw i32 %100, 1, !dbg !148
  store i32 %subalteredBB, i32* %n, align 4, !dbg !146
  call void @llvm.dbg.declare(metadata !4, metadata !192, metadata !DIExpression()), !dbg !150
  %101 = load i32, i32* %n, align 4, !dbg !151
  %convalteredBB = sext i32 %101 to i64, !dbg !152
  %_17 = sub i64 0, %convalteredBB
  %gen18 = add i64 %_17, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !153
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !154
  %102 = bitcast i8* %callalteredBB to i32*, !dbg !155
  store i32* %102, i32** %arr, align 8, !dbg !150
  %103 = load i32*, i32** %arr, align 8, !dbg !156
  %toboolalteredBB = icmp ne i32* %103, null, !dbg !156
  br label %originalBB

originalBB19alteredBB:                            ; preds = %originalBB19, %for.body
  %104 = load i8**, i8*** %argv.addr, align 8, !dbg !169
  %105 = load i32, i32* %i, align 4, !dbg !171
  %_20 = sub i32 %105, 1
  %gen21 = mul i32 %_20, 1
  %_22 = sub i32 %105, 1
  %gen23 = mul i32 %_22, 1
  %_24 = sub i32 %105, 1
  %gen25 = mul i32 %_24, 1
  %_26 = shl i32 %105, 1
  %_27 = shl i32 %105, 1
  %addalteredBB = add nsw i32 %105, 1, !dbg !172
  %idxpromalteredBB = sext i32 %addalteredBB to i64, !dbg !169
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %104, i64 %idxpromalteredBB, !dbg !169
  %106 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !169
  %call5alteredBB = call i32 @atoi(i8* %106), !dbg !173
  %107 = load i32*, i32** %arr, align 8, !dbg !174
  %108 = load i32, i32* %i, align 4, !dbg !175
  %idxprom6alteredBB = sext i32 %108 to i64, !dbg !174
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %107, i64 %idxprom6alteredBB, !dbg !174
  store i32 %call5alteredBB, i32* %arrayidx7alteredBB, align 4, !dbg !176
  br label %originalBB19

originalBB31alteredBB:                            ; preds = %originalBB31, %for.inc
  %109 = load i32, i32* %i, align 4, !dbg !178
  %_32 = sub i32 0, %109
  %gen33 = add i32 %_32, 1
  %incalteredBB = add nsw i32 %109, 1, !dbg !178
  store i32 %incalteredBB, i32* %i, align 4, !dbg !178
  br label %originalBB31

originalBB37alteredBB:                            ; preds = %originalBB37, %for.end
  %110 = load i32*, i32** %arr, align 8, !dbg !182
  %111 = load i32, i32* %n, align 4, !dbg !183
  call void @cocktail_sort(i32* %110, i32 %111), !dbg !184
  %112 = load i32*, i32** %arr, align 8, !dbg !185
  %arrayidx8alteredBB = getelementptr inbounds i32, i32* %112, i64 0, !dbg !185
  %113 = load i32, i32* %arrayidx8alteredBB, align 4, !dbg !185
  store i32 %113, i32* @result, align 4, !dbg !186
  %114 = load i32*, i32** %arr, align 8, !dbg !187
  %115 = bitcast i32* %114 to i8*, !dbg !187
  call void @free(i8* %115), !dbg !188
  %call9alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !189
  store i32 0, i32* %retval, align 4, !dbg !190
  br label %originalBB37

originalBB41alteredBB:                            ; preds = %originalBB41, %return
  %116 = load i32, i32* %retval, align 4, !dbg !191
  br label %originalBB41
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/cocktail_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/cocktail_sort.c", directory: "/CC-Artifact")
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
!34 = distinct !DISubprogram(name: "cocktail_sort", scope: !10, file: !10, line: 30, type: !35, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!35 = !DISubroutineType(types: !36)
!36 = !{null, !6, !7}
!37 = !DILocalVariable(name: "arr", arg: 1, scope: !34, file: !10, line: 30, type: !6)
!38 = !DILocation(line: 30, column: 25, scope: !34)
!39 = !DILocalVariable(name: "n", arg: 2, scope: !34, file: !10, line: 30, type: !7)
!40 = !DILocation(line: 30, column: 34, scope: !34)
!41 = !DILocalVariable(name: "start", scope: !34, file: !10, line: 31, type: !7)
!42 = !DILocation(line: 31, column: 9, scope: !34)
!43 = !DILocalVariable(name: "end", scope: !34, file: !10, line: 31, type: !7)
!44 = !DILocation(line: 31, column: 20, scope: !34)
!45 = !DILocation(line: 31, column: 26, scope: !34)
!46 = !DILocation(line: 31, column: 28, scope: !34)
!47 = !DILocalVariable(name: "swapped", scope: !34, file: !10, line: 32, type: !7)
!48 = !DILocation(line: 32, column: 9, scope: !34)
!49 = !DILocation(line: 34, column: 5, scope: !34)
!50 = !DILocation(line: 34, column: 12, scope: !34)
!51 = !DILocation(line: 35, column: 17, scope: !52)
!52 = distinct !DILexicalBlock(scope: !34, file: !10, line: 34, column: 21)
!53 = !DILocalVariable(name: "i", scope: !54, file: !10, line: 37, type: !7)
!54 = distinct !DILexicalBlock(scope: !52, file: !10, line: 37, column: 9)
!55 = !DILocation(line: 37, column: 18, scope: !54)
!56 = !DILocation(line: 37, column: 22, scope: !54)
!57 = !DILocation(line: 37, column: 14, scope: !54)
!58 = !DILocation(line: 37, column: 29, scope: !59)
!59 = distinct !DILexicalBlock(scope: !54, file: !10, line: 37, column: 9)
!60 = !DILocation(line: 37, column: 33, scope: !59)
!61 = !DILocation(line: 37, column: 31, scope: !59)
!62 = !DILocation(line: 37, column: 9, scope: !54)
!63 = !DILocation(line: 38, column: 17, scope: !64)
!64 = distinct !DILexicalBlock(scope: !65, file: !10, line: 38, column: 17)
!65 = distinct !DILexicalBlock(scope: !59, file: !10, line: 37, column: 43)
!66 = !DILocation(line: 38, column: 21, scope: !64)
!67 = !DILocation(line: 38, column: 26, scope: !64)
!68 = !DILocation(line: 38, column: 30, scope: !64)
!69 = !DILocation(line: 38, column: 32, scope: !64)
!70 = !DILocation(line: 38, column: 24, scope: !64)
!71 = !DILocation(line: 38, column: 17, scope: !65)
!72 = !DILocation(line: 39, column: 23, scope: !73)
!73 = distinct !DILexicalBlock(scope: !64, file: !10, line: 38, column: 38)
!74 = !DILocation(line: 39, column: 27, scope: !73)
!75 = !DILocation(line: 39, column: 32, scope: !73)
!76 = !DILocation(line: 39, column: 36, scope: !73)
!77 = !DILocation(line: 39, column: 38, scope: !73)
!78 = !DILocation(line: 39, column: 17, scope: !73)
!79 = !DILocation(line: 40, column: 25, scope: !73)
!80 = !DILocation(line: 41, column: 13, scope: !73)
!81 = !DILocation(line: 42, column: 9, scope: !65)
!82 = !DILocation(line: 37, column: 38, scope: !59)
!83 = !DILocation(line: 37, column: 9, scope: !59)
!84 = distinct !{!84, !62, !85}
!85 = !DILocation(line: 42, column: 9, scope: !54)
!86 = !DILocation(line: 44, column: 14, scope: !87)
!87 = distinct !DILexicalBlock(scope: !52, file: !10, line: 44, column: 13)
!88 = !DILocation(line: 44, column: 13, scope: !52)
!89 = !DILocation(line: 44, column: 23, scope: !87)
!90 = !DILocation(line: 46, column: 17, scope: !52)
!91 = !DILocation(line: 47, column: 9, scope: !52)
!92 = !DILocalVariable(name: "i", scope: !93, file: !10, line: 49, type: !7)
!93 = distinct !DILexicalBlock(scope: !52, file: !10, line: 49, column: 9)
!94 = !DILocation(line: 49, column: 18, scope: !93)
!95 = !DILocation(line: 49, column: 22, scope: !93)
!96 = !DILocation(line: 49, column: 14, scope: !93)
!97 = !DILocation(line: 49, column: 27, scope: !98)
!98 = distinct !DILexicalBlock(scope: !93, file: !10, line: 49, column: 9)
!99 = !DILocation(line: 49, column: 31, scope: !98)
!100 = !DILocation(line: 49, column: 29, scope: !98)
!101 = !DILocation(line: 49, column: 9, scope: !93)
!102 = !DILocation(line: 50, column: 17, scope: !103)
!103 = distinct !DILexicalBlock(scope: !104, file: !10, line: 50, column: 17)
!104 = distinct !DILexicalBlock(scope: !98, file: !10, line: 49, column: 43)
!105 = !DILocation(line: 50, column: 21, scope: !103)
!106 = !DILocation(line: 50, column: 23, scope: !103)
!107 = !DILocation(line: 50, column: 30, scope: !103)
!108 = !DILocation(line: 50, column: 34, scope: !103)
!109 = !DILocation(line: 50, column: 28, scope: !103)
!110 = !DILocation(line: 50, column: 17, scope: !104)
!111 = !DILocation(line: 51, column: 23, scope: !112)
!112 = distinct !DILexicalBlock(scope: !103, file: !10, line: 50, column: 38)
!113 = !DILocation(line: 51, column: 27, scope: !112)
!114 = !DILocation(line: 51, column: 29, scope: !112)
!115 = !DILocation(line: 51, column: 36, scope: !112)
!116 = !DILocation(line: 51, column: 40, scope: !112)
!117 = !DILocation(line: 51, column: 17, scope: !112)
!118 = !DILocation(line: 52, column: 25, scope: !112)
!119 = !DILocation(line: 53, column: 13, scope: !112)
!120 = !DILocation(line: 54, column: 9, scope: !104)
!121 = !DILocation(line: 49, column: 38, scope: !98)
!122 = !DILocation(line: 49, column: 9, scope: !98)
!123 = distinct !{!123, !101, !124}
!124 = !DILocation(line: 54, column: 9, scope: !93)
!125 = !DILocation(line: 56, column: 9, scope: !52)
!126 = distinct !{!126, !49, !127}
!127 = !DILocation(line: 57, column: 5, scope: !34)
!128 = !DILocation(line: 58, column: 1, scope: !34)
!129 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 60, type: !130, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!130 = !DISubroutineType(types: !131)
!131 = !{!7, !7, !132}
!132 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 64)
!133 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !134, size: 64)
!134 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!135 = !DILocalVariable(name: "argc", arg: 1, scope: !129, file: !10, line: 60, type: !7)
!136 = !DILocation(line: 60, column: 14, scope: !129)
!137 = !DILocalVariable(name: "argv", arg: 2, scope: !129, file: !10, line: 60, type: !132)
!138 = !DILocation(line: 60, column: 26, scope: !129)
!139 = !DILocation(line: 61, column: 9, scope: !140)
!140 = distinct !DILexicalBlock(scope: !129, file: !10, line: 61, column: 9)
!141 = !DILocation(line: 61, column: 14, scope: !140)
!142 = !DILocation(line: 61, column: 9, scope: !129)
!143 = !DILocation(line: 62, column: 9, scope: !144)
!144 = distinct !DILexicalBlock(scope: !140, file: !10, line: 61, column: 20)
!145 = !DILocalVariable(name: "n", scope: !129, file: !10, line: 65, type: !7)
!146 = !DILocation(line: 65, column: 9, scope: !129)
!147 = !DILocation(line: 65, column: 13, scope: !129)
!148 = !DILocation(line: 65, column: 18, scope: !129)
!149 = !DILocalVariable(name: "arr", scope: !129, file: !10, line: 66, type: !6)
!150 = !DILocation(line: 66, column: 10, scope: !129)
!151 = !DILocation(line: 66, column: 45, scope: !129)
!152 = !DILocation(line: 66, column: 30, scope: !129)
!153 = !DILocation(line: 66, column: 47, scope: !129)
!154 = !DILocation(line: 66, column: 23, scope: !129)
!155 = !DILocation(line: 66, column: 16, scope: !129)
!156 = !DILocation(line: 67, column: 10, scope: !157)
!157 = distinct !DILexicalBlock(scope: !129, file: !10, line: 67, column: 9)
!158 = !DILocation(line: 67, column: 9, scope: !129)
!159 = !DILocation(line: 67, column: 15, scope: !157)
!160 = !DILocalVariable(name: "i", scope: !161, file: !10, line: 69, type: !7)
!161 = distinct !DILexicalBlock(scope: !129, file: !10, line: 69, column: 5)
!162 = !DILocation(line: 69, column: 14, scope: !161)
!163 = !DILocation(line: 69, column: 10, scope: !161)
!164 = !DILocation(line: 69, column: 21, scope: !165)
!165 = distinct !DILexicalBlock(scope: !161, file: !10, line: 69, column: 5)
!166 = !DILocation(line: 69, column: 25, scope: !165)
!167 = !DILocation(line: 69, column: 23, scope: !165)
!168 = !DILocation(line: 69, column: 5, scope: !161)
!169 = !DILocation(line: 70, column: 23, scope: !170)
!170 = distinct !DILexicalBlock(scope: !165, file: !10, line: 69, column: 33)
!171 = !DILocation(line: 70, column: 28, scope: !170)
!172 = !DILocation(line: 70, column: 30, scope: !170)
!173 = !DILocation(line: 70, column: 18, scope: !170)
!174 = !DILocation(line: 70, column: 9, scope: !170)
!175 = !DILocation(line: 70, column: 13, scope: !170)
!176 = !DILocation(line: 70, column: 16, scope: !170)
!177 = !DILocation(line: 71, column: 5, scope: !170)
!178 = !DILocation(line: 69, column: 28, scope: !165)
!179 = !DILocation(line: 69, column: 5, scope: !165)
!180 = distinct !{!180, !168, !181}
!181 = !DILocation(line: 71, column: 5, scope: !161)
!182 = !DILocation(line: 73, column: 19, scope: !129)
!183 = !DILocation(line: 73, column: 24, scope: !129)
!184 = !DILocation(line: 73, column: 5, scope: !129)
!185 = !DILocation(line: 75, column: 14, scope: !129)
!186 = !DILocation(line: 75, column: 12, scope: !129)
!187 = !DILocation(line: 77, column: 10, scope: !129)
!188 = !DILocation(line: 77, column: 5, scope: !129)
!189 = !DILocation(line: 79, column: 5, scope: !129)
!190 = !DILocation(line: 80, column: 5, scope: !129)
!191 = !DILocation(line: 81, column: 1, scope: !129)
!192 = !DILocalVariable(name: "arr", scope: !193, file: !10, line: 66, type: !6)
!193 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 60, type: !130, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !194, retainedNodes: !4)
!194 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !195, splitDebugInlining: false, nameTableKind: None)
!195 = !{!196}
!196 = !DIGlobalVariableExpression(var: !197, expr: !DIExpression())
!197 = distinct !DIGlobalVariable(name: "result", scope: !194, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)

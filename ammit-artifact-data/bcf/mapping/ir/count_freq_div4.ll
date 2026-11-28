; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_freq_div4.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_freq_div4.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32 }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !18 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %hist = alloca %struct.Pair*, align 8
  %hist_size = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %found = alloca i32, align 4
  %j = alloca i32, align 4
  %count_div4 = alloca i32, align 4
  %i33 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !24, metadata !DIExpression()), !dbg !25
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !26, metadata !DIExpression()), !dbg !27
  %0 = load i32, i32* %argc.addr, align 4, !dbg !28
  %cmp = icmp sle i32 %0, 1, !dbg !30
  br i1 %cmp, label %if.then, label %if.end, !dbg !31

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !32
  br label %return, !dbg !32

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata %struct.Pair** %hist, metadata !34, metadata !DIExpression()), !dbg !35
  %1 = load i32, i32* @x
  %2 = load i32, i32* @y
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end, %originalBBalteredBB
  %9 = load i32, i32* %argc.addr, align 4, !dbg !36
  %sub = sub nsw i32 %9, 1, !dbg !37
  %conv = sext i32 %sub to i64, !dbg !38
  %mul = mul i64 %conv, 8, !dbg !39
  %call = call i8* @malloc(i64 %mul), !dbg !40
  %10 = bitcast i8* %call to %struct.Pair*, !dbg !41
  store %struct.Pair* %10, %struct.Pair** %hist, align 8, !dbg !35
  %11 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !42
  %tobool = icmp ne %struct.Pair* %11, null, !dbg !42
  %12 = load i32, i32* @x
  %13 = load i32, i32* @y
  %14 = sub i32 %12, 1
  %15 = mul i32 %12, %14
  %16 = urem i32 %15, 2
  %17 = icmp eq i32 %16, 0
  %18 = icmp slt i32 %13, 10
  %19 = or i1 %17, %18
  br i1 %19, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !44

if.then1:                                         ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !45
  br label %return, !dbg !45

if.end2:                                          ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %hist_size, metadata !47, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %hist_size, align 4, !dbg !48
  call void @llvm.dbg.declare(metadata i32* %i, metadata !49, metadata !DIExpression()), !dbg !51
  store i32 1, i32* %i, align 4, !dbg !51
  br label %for.cond, !dbg !52

for.cond:                                         ; preds = %originalBBpart272, %if.end2
  %20 = load i32, i32* %i, align 4, !dbg !53
  %21 = load i32, i32* %argc.addr, align 4, !dbg !55
  %cmp3 = icmp slt i32 %20, %21, !dbg !56
  br i1 %cmp3, label %for.body, label %for.end32, !dbg !57

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !58, metadata !DIExpression()), !dbg !60
  %22 = load i32, i32* @x
  %23 = load i32, i32* @y
  %24 = sub i32 %22, 1
  %25 = mul i32 %22, %24
  %26 = urem i32 %25, 2
  %27 = icmp eq i32 %26, 0
  %28 = icmp slt i32 %23, 10
  %29 = or i1 %27, %28
  br i1 %29, label %originalBB57, label %originalBB57alteredBB

originalBB57:                                     ; preds = %for.body, %originalBB57alteredBB
  %30 = load i8**, i8*** %argv.addr, align 8, !dbg !61
  %31 = load i32, i32* %i, align 4, !dbg !62
  %idxprom = sext i32 %31 to i64, !dbg !61
  %arrayidx = getelementptr inbounds i8*, i8** %30, i64 %idxprom, !dbg !61
  %32 = load i8*, i8** %arrayidx, align 8, !dbg !61
  %call5 = call i32 @atoi(i8* %32), !dbg !63
  store i32 %call5, i32* %value, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata i32* %found, metadata !64, metadata !DIExpression()), !dbg !65
  store i32 0, i32* %found, align 4, !dbg !65
  call void @llvm.dbg.declare(metadata i32* %j, metadata !66, metadata !DIExpression()), !dbg !68
  store i32 0, i32* %j, align 4, !dbg !68
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBBpart259, label %originalBB57alteredBB

originalBBpart259:                                ; preds = %originalBB57
  br label %for.cond6, !dbg !69

for.cond6:                                        ; preds = %for.inc, %originalBBpart259
  %41 = load i32, i32* %j, align 4, !dbg !70
  %42 = load i32, i32* %hist_size, align 4, !dbg !72
  %cmp7 = icmp slt i32 %41, %42, !dbg !73
  br i1 %cmp7, label %for.body9, label %for.end, !dbg !74

for.body9:                                        ; preds = %for.cond6
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBB61, label %originalBB61alteredBB

originalBB61:                                     ; preds = %for.body9, %originalBB61alteredBB
  %51 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !75
  %52 = load i32, i32* %j, align 4, !dbg !78
  %idxprom10 = sext i32 %52 to i64, !dbg !75
  %arrayidx11 = getelementptr inbounds %struct.Pair, %struct.Pair* %51, i64 %idxprom10, !dbg !75
  %value12 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11, i32 0, i32 0, !dbg !79
  %53 = load i32, i32* %value12, align 4, !dbg !79
  %54 = load i32, i32* %value, align 4, !dbg !80
  %cmp13 = icmp eq i32 %53, %54, !dbg !81
  %55 = load i32, i32* @x
  %56 = load i32, i32* @y
  %57 = sub i32 %55, 1
  %58 = mul i32 %55, %57
  %59 = urem i32 %58, 2
  %60 = icmp eq i32 %59, 0
  %61 = icmp slt i32 %56, 10
  %62 = or i1 %60, %61
  br i1 %62, label %originalBBpart263, label %originalBB61alteredBB

originalBBpart263:                                ; preds = %originalBB61
  br i1 %cmp13, label %if.then15, label %if.end18, !dbg !82

if.then15:                                        ; preds = %originalBBpart263
  %63 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !83
  %64 = load i32, i32* %j, align 4, !dbg !85
  %idxprom16 = sext i32 %64 to i64, !dbg !83
  %arrayidx17 = getelementptr inbounds %struct.Pair, %struct.Pair* %63, i64 %idxprom16, !dbg !83
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17, i32 0, i32 1, !dbg !86
  %65 = load i32, i32* %count, align 4, !dbg !87
  %inc = add nsw i32 %65, 1, !dbg !87
  store i32 %inc, i32* %count, align 4, !dbg !87
  store i32 1, i32* %found, align 4, !dbg !88
  br label %for.end, !dbg !89

if.end18:                                         ; preds = %originalBBpart263
  %66 = load i32, i32* @x
  %67 = load i32, i32* @y
  %68 = sub i32 %66, 1
  %69 = mul i32 %66, %68
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %67, 10
  %73 = or i1 %71, %72
  br i1 %73, label %originalBB65, label %originalBB65alteredBB

originalBB65:                                     ; preds = %if.end18, %originalBB65alteredBB
  %74 = load i32, i32* @x
  %75 = load i32, i32* @y
  %76 = sub i32 %74, 1
  %77 = mul i32 %74, %76
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %75, 10
  %81 = or i1 %79, %80
  br i1 %81, label %originalBBpart267, label %originalBB65alteredBB

originalBBpart267:                                ; preds = %originalBB65
  br label %for.inc, !dbg !90

for.inc:                                          ; preds = %originalBBpart267
  %82 = load i32, i32* %j, align 4, !dbg !91
  %inc19 = add nsw i32 %82, 1, !dbg !91
  store i32 %inc19, i32* %j, align 4, !dbg !91
  br label %for.cond6, !dbg !92, !llvm.loop !93

for.end:                                          ; preds = %if.then15, %for.cond6
  %83 = load i32, i32* %found, align 4, !dbg !95
  %tobool20 = icmp ne i32 %83, 0, !dbg !95
  br i1 %tobool20, label %if.end29, label %if.then21, !dbg !97

if.then21:                                        ; preds = %for.end
  %84 = load i32, i32* %value, align 4, !dbg !98
  %85 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !100
  %86 = load i32, i32* %hist_size, align 4, !dbg !101
  %idxprom22 = sext i32 %86 to i64, !dbg !100
  %arrayidx23 = getelementptr inbounds %struct.Pair, %struct.Pair* %85, i64 %idxprom22, !dbg !100
  %value24 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23, i32 0, i32 0, !dbg !102
  store i32 %84, i32* %value24, align 4, !dbg !103
  %87 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !104
  %88 = load i32, i32* %hist_size, align 4, !dbg !105
  %idxprom25 = sext i32 %88 to i64, !dbg !104
  %arrayidx26 = getelementptr inbounds %struct.Pair, %struct.Pair* %87, i64 %idxprom25, !dbg !104
  %count27 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26, i32 0, i32 1, !dbg !106
  store i32 1, i32* %count27, align 4, !dbg !107
  %89 = load i32, i32* %hist_size, align 4, !dbg !108
  %inc28 = add nsw i32 %89, 1, !dbg !108
  store i32 %inc28, i32* %hist_size, align 4, !dbg !108
  br label %if.end29, !dbg !109

if.end29:                                         ; preds = %if.then21, %for.end
  br label %for.inc30, !dbg !110

for.inc30:                                        ; preds = %if.end29
  %90 = load i32, i32* @x
  %91 = load i32, i32* @y
  %92 = sub i32 %90, 1
  %93 = mul i32 %90, %92
  %94 = urem i32 %93, 2
  %95 = icmp eq i32 %94, 0
  %96 = icmp slt i32 %91, 10
  %97 = or i1 %95, %96
  br i1 %97, label %originalBB69, label %originalBB69alteredBB

originalBB69:                                     ; preds = %for.inc30, %originalBB69alteredBB
  %98 = load i32, i32* %i, align 4, !dbg !111
  %inc31 = add nsw i32 %98, 1, !dbg !111
  store i32 %inc31, i32* %i, align 4, !dbg !111
  %99 = load i32, i32* @x
  %100 = load i32, i32* @y
  %101 = sub i32 %99, 1
  %102 = mul i32 %99, %101
  %103 = urem i32 %102, 2
  %104 = icmp eq i32 %103, 0
  %105 = icmp slt i32 %100, 10
  %106 = or i1 %104, %105
  br i1 %106, label %originalBBpart272, label %originalBB69alteredBB

originalBBpart272:                                ; preds = %originalBB69
  br label %for.cond, !dbg !112, !llvm.loop !113

for.end32:                                        ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %count_div4, metadata !115, metadata !DIExpression()), !dbg !116
  %107 = load i32, i32* @x
  %108 = load i32, i32* @y
  %109 = sub i32 %107, 1
  %110 = mul i32 %107, %109
  %111 = urem i32 %110, 2
  %112 = icmp eq i32 %111, 0
  %113 = icmp slt i32 %108, 10
  %114 = or i1 %112, %113
  br i1 %114, label %originalBB74, label %originalBB74alteredBB

originalBB74:                                     ; preds = %for.end32, %originalBB74alteredBB
  store i32 0, i32* %count_div4, align 4, !dbg !116
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !117, metadata !DIExpression()), !dbg !119
  store i32 0, i32* %i33, align 4, !dbg !119
  %115 = load i32, i32* @x
  %116 = load i32, i32* @y
  %117 = sub i32 %115, 1
  %118 = mul i32 %115, %117
  %119 = urem i32 %118, 2
  %120 = icmp eq i32 %119, 0
  %121 = icmp slt i32 %116, 10
  %122 = or i1 %120, %121
  br i1 %122, label %originalBBpart276, label %originalBB74alteredBB

originalBBpart276:                                ; preds = %originalBB74
  br label %for.cond34, !dbg !120

for.cond34:                                       ; preds = %for.inc46, %originalBBpart276
  %123 = load i32, i32* %i33, align 4, !dbg !121
  %124 = load i32, i32* %hist_size, align 4, !dbg !123
  %cmp35 = icmp slt i32 %123, %124, !dbg !124
  br i1 %cmp35, label %for.body37, label %for.end48, !dbg !125

for.body37:                                       ; preds = %for.cond34
  %125 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !126
  %126 = load i32, i32* %i33, align 4, !dbg !129
  %idxprom38 = sext i32 %126 to i64, !dbg !126
  %arrayidx39 = getelementptr inbounds %struct.Pair, %struct.Pair* %125, i64 %idxprom38, !dbg !126
  %count40 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx39, i32 0, i32 1, !dbg !130
  %127 = load i32, i32* %count40, align 4, !dbg !130
  %rem = srem i32 %127, 4, !dbg !131
  %cmp41 = icmp eq i32 %rem, 0, !dbg !132
  br i1 %cmp41, label %if.then43, label %if.end45, !dbg !133

if.then43:                                        ; preds = %for.body37
  %128 = load i32, i32* @x
  %129 = load i32, i32* @y
  %130 = sub i32 %128, 1
  %131 = mul i32 %128, %130
  %132 = urem i32 %131, 2
  %133 = icmp eq i32 %132, 0
  %134 = icmp slt i32 %129, 10
  %135 = or i1 %133, %134
  br i1 %135, label %originalBB78, label %originalBB78alteredBB

originalBB78:                                     ; preds = %if.then43, %originalBB78alteredBB
  %136 = load i32, i32* %count_div4, align 4, !dbg !134
  %inc44 = add nsw i32 %136, 1, !dbg !134
  store i32 %inc44, i32* %count_div4, align 4, !dbg !134
  %137 = load i32, i32* @x
  %138 = load i32, i32* @y
  %139 = sub i32 %137, 1
  %140 = mul i32 %137, %139
  %141 = urem i32 %140, 2
  %142 = icmp eq i32 %141, 0
  %143 = icmp slt i32 %138, 10
  %144 = or i1 %142, %143
  br i1 %144, label %originalBBpart294, label %originalBB78alteredBB

originalBBpart294:                                ; preds = %originalBB78
  br label %if.end45, !dbg !136

if.end45:                                         ; preds = %originalBBpart294, %for.body37
  %145 = load i32, i32* @x
  %146 = load i32, i32* @y
  %147 = sub i32 %145, 1
  %148 = mul i32 %145, %147
  %149 = urem i32 %148, 2
  %150 = icmp eq i32 %149, 0
  %151 = icmp slt i32 %146, 10
  %152 = or i1 %150, %151
  br i1 %152, label %originalBB96, label %originalBB96alteredBB

originalBB96:                                     ; preds = %if.end45, %originalBB96alteredBB
  %153 = load i32, i32* @x
  %154 = load i32, i32* @y
  %155 = sub i32 %153, 1
  %156 = mul i32 %153, %155
  %157 = urem i32 %156, 2
  %158 = icmp eq i32 %157, 0
  %159 = icmp slt i32 %154, 10
  %160 = or i1 %158, %159
  br i1 %160, label %originalBBpart298, label %originalBB96alteredBB

originalBBpart298:                                ; preds = %originalBB96
  br label %for.inc46, !dbg !137

for.inc46:                                        ; preds = %originalBBpart298
  %161 = load i32, i32* %i33, align 4, !dbg !138
  %inc47 = add nsw i32 %161, 1, !dbg !138
  store i32 %inc47, i32* %i33, align 4, !dbg !138
  br label %for.cond34, !dbg !139, !llvm.loop !140

for.end48:                                        ; preds = %for.cond34
  %162 = load i32, i32* %count_div4, align 4, !dbg !142
  store i32 %162, i32* @result, align 4, !dbg !143
  %163 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !144
  %164 = bitcast %struct.Pair* %163 to i8*, !dbg !144
  call void @free(i8* %164), !dbg !145
  %call49 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !146
  store i32 0, i32* %retval, align 4, !dbg !147
  br label %return, !dbg !147

return:                                           ; preds = %for.end48, %if.then1, %if.then
  %165 = load i32, i32* %retval, align 4, !dbg !148
  ret i32 %165, !dbg !148

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %166 = load i32, i32* %argc.addr, align 4, !dbg !36
  %_ = shl i32 %166, 1
  %_50 = sub i32 %166, 1
  %gen = mul i32 %_50, 1
  %_51 = sub i32 %166, 1
  %gen52 = mul i32 %_51, 1
  %_53 = shl i32 %166, 1
  %subalteredBB = sub nsw i32 %166, 1, !dbg !37
  %convalteredBB = sext i32 %subalteredBB to i64, !dbg !38
  %_54 = sub i64 %convalteredBB, 8
  %gen55 = mul i64 %_54, 8
  %_56 = shl i64 %convalteredBB, 8
  %mulalteredBB = mul i64 %convalteredBB, 8, !dbg !39
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !40
  %167 = bitcast i8* %callalteredBB to %struct.Pair*, !dbg !41
  store %struct.Pair* %167, %struct.Pair** %hist, align 8, !dbg !35
  %168 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !42
  %toboolalteredBB = icmp ne %struct.Pair* %168, null, !dbg !42
  br label %originalBB

originalBB57alteredBB:                            ; preds = %originalBB57, %for.body
  %169 = load i8**, i8*** %argv.addr, align 8, !dbg !61
  %170 = load i32, i32* %i, align 4, !dbg !62
  %idxpromalteredBB = sext i32 %170 to i64, !dbg !61
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %169, i64 %idxpromalteredBB, !dbg !61
  %171 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !61
  %call5alteredBB = call i32 @atoi(i8* %171), !dbg !63
  store i32 %call5alteredBB, i32* %value, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata !4, metadata !149, metadata !DIExpression()), !dbg !65
  store i32 0, i32* %found, align 4, !dbg !65
  call void @llvm.dbg.declare(metadata !4, metadata !164, metadata !DIExpression()), !dbg !68
  store i32 0, i32* %j, align 4, !dbg !68
  br label %originalBB57

originalBB61alteredBB:                            ; preds = %originalBB61, %for.body9
  %172 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !75
  %173 = load i32, i32* %j, align 4, !dbg !78
  %idxprom10alteredBB = sext i32 %173 to i64, !dbg !75
  %arrayidx11alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %172, i64 %idxprom10alteredBB, !dbg !75
  %value12alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11alteredBB, i32 0, i32 0, !dbg !79
  %174 = load i32, i32* %value12alteredBB, align 4, !dbg !79
  %175 = load i32, i32* %value, align 4, !dbg !80
  %cmp13alteredBB = icmp eq i32 %174, %175, !dbg !81
  br label %originalBB61

originalBB65alteredBB:                            ; preds = %originalBB65, %if.end18
  br label %originalBB65

originalBB69alteredBB:                            ; preds = %originalBB69, %for.inc30
  %176 = load i32, i32* %i, align 4, !dbg !111
  %_70 = shl i32 %176, 1
  %inc31alteredBB = add nsw i32 %176, 1, !dbg !111
  store i32 %inc31alteredBB, i32* %i, align 4, !dbg !111
  br label %originalBB69

originalBB74alteredBB:                            ; preds = %originalBB74, %for.end32
  store i32 0, i32* %count_div4, align 4, !dbg !116
  call void @llvm.dbg.declare(metadata !4, metadata !166, metadata !DIExpression()), !dbg !119
  store i32 0, i32* %i33, align 4, !dbg !119
  br label %originalBB74

originalBB78alteredBB:                            ; preds = %originalBB78, %if.then43
  %177 = load i32, i32* %count_div4, align 4, !dbg !134
  %_79 = sub i32 %177, 1
  %gen80 = mul i32 %_79, 1
  %_81 = sub i32 %177, 1
  %gen82 = mul i32 %_81, 1
  %_83 = sub i32 0, %177
  %gen84 = add i32 %_83, 1
  %_85 = sub i32 0, %177
  %gen86 = add i32 %_85, 1
  %_87 = sub i32 0, %177
  %gen88 = add i32 %_87, 1
  %_89 = sub i32 %177, 1
  %gen90 = mul i32 %_89, 1
  %_91 = sub i32 %177, 1
  %gen92 = mul i32 %_91, 1
  %inc44alteredBB = add nsw i32 %177, 1, !dbg !134
  store i32 %inc44alteredBB, i32* %count_div4, align 4, !dbg !134
  br label %originalBB78

originalBB96alteredBB:                            ; preds = %originalBB96, %if.end45
  br label %originalBB96
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!14, !15, !16}
!llvm.ident = !{!17}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_freq_div4.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/count_freq_div4.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !{!0}
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!11, !11, !21}
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!24 = !DILocalVariable(name: "argc", arg: 1, scope: !18, file: !8, line: 32, type: !11)
!25 = !DILocation(line: 32, column: 14, scope: !18)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !18, file: !8, line: 32, type: !21)
!27 = !DILocation(line: 32, column: 26, scope: !18)
!28 = !DILocation(line: 33, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !18, file: !8, line: 33, column: 9)
!30 = !DILocation(line: 33, column: 14, scope: !29)
!31 = !DILocation(line: 33, column: 9, scope: !18)
!32 = !DILocation(line: 34, column: 9, scope: !33)
!33 = distinct !DILexicalBlock(scope: !29, file: !8, line: 33, column: 20)
!34 = !DILocalVariable(name: "hist", scope: !18, file: !8, line: 38, type: !6)
!35 = !DILocation(line: 38, column: 18, scope: !18)
!36 = !DILocation(line: 38, column: 48, scope: !18)
!37 = !DILocation(line: 38, column: 53, scope: !18)
!38 = !DILocation(line: 38, column: 47, scope: !18)
!39 = !DILocation(line: 38, column: 58, scope: !18)
!40 = !DILocation(line: 38, column: 40, scope: !18)
!41 = !DILocation(line: 38, column: 25, scope: !18)
!42 = !DILocation(line: 39, column: 10, scope: !43)
!43 = distinct !DILexicalBlock(scope: !18, file: !8, line: 39, column: 9)
!44 = !DILocation(line: 39, column: 9, scope: !18)
!45 = !DILocation(line: 40, column: 9, scope: !46)
!46 = distinct !DILexicalBlock(scope: !43, file: !8, line: 39, column: 16)
!47 = !DILocalVariable(name: "hist_size", scope: !18, file: !8, line: 43, type: !11)
!48 = !DILocation(line: 43, column: 9, scope: !18)
!49 = !DILocalVariable(name: "i", scope: !50, file: !8, line: 45, type: !11)
!50 = distinct !DILexicalBlock(scope: !18, file: !8, line: 45, column: 5)
!51 = !DILocation(line: 45, column: 14, scope: !50)
!52 = !DILocation(line: 45, column: 10, scope: !50)
!53 = !DILocation(line: 45, column: 21, scope: !54)
!54 = distinct !DILexicalBlock(scope: !50, file: !8, line: 45, column: 5)
!55 = !DILocation(line: 45, column: 25, scope: !54)
!56 = !DILocation(line: 45, column: 23, scope: !54)
!57 = !DILocation(line: 45, column: 5, scope: !50)
!58 = !DILocalVariable(name: "value", scope: !59, file: !8, line: 46, type: !11)
!59 = distinct !DILexicalBlock(scope: !54, file: !8, line: 45, column: 36)
!60 = !DILocation(line: 46, column: 13, scope: !59)
!61 = !DILocation(line: 46, column: 26, scope: !59)
!62 = !DILocation(line: 46, column: 31, scope: !59)
!63 = !DILocation(line: 46, column: 21, scope: !59)
!64 = !DILocalVariable(name: "found", scope: !59, file: !8, line: 47, type: !11)
!65 = !DILocation(line: 47, column: 13, scope: !59)
!66 = !DILocalVariable(name: "j", scope: !67, file: !8, line: 48, type: !11)
!67 = distinct !DILexicalBlock(scope: !59, file: !8, line: 48, column: 9)
!68 = !DILocation(line: 48, column: 18, scope: !67)
!69 = !DILocation(line: 48, column: 14, scope: !67)
!70 = !DILocation(line: 48, column: 25, scope: !71)
!71 = distinct !DILexicalBlock(scope: !67, file: !8, line: 48, column: 9)
!72 = !DILocation(line: 48, column: 29, scope: !71)
!73 = !DILocation(line: 48, column: 27, scope: !71)
!74 = !DILocation(line: 48, column: 9, scope: !67)
!75 = !DILocation(line: 49, column: 17, scope: !76)
!76 = distinct !DILexicalBlock(scope: !77, file: !8, line: 49, column: 17)
!77 = distinct !DILexicalBlock(scope: !71, file: !8, line: 48, column: 45)
!78 = !DILocation(line: 49, column: 22, scope: !76)
!79 = !DILocation(line: 49, column: 25, scope: !76)
!80 = !DILocation(line: 49, column: 34, scope: !76)
!81 = !DILocation(line: 49, column: 31, scope: !76)
!82 = !DILocation(line: 49, column: 17, scope: !77)
!83 = !DILocation(line: 50, column: 17, scope: !84)
!84 = distinct !DILexicalBlock(scope: !76, file: !8, line: 49, column: 41)
!85 = !DILocation(line: 50, column: 22, scope: !84)
!86 = !DILocation(line: 50, column: 25, scope: !84)
!87 = !DILocation(line: 50, column: 30, scope: !84)
!88 = !DILocation(line: 51, column: 23, scope: !84)
!89 = !DILocation(line: 52, column: 17, scope: !84)
!90 = !DILocation(line: 54, column: 9, scope: !77)
!91 = !DILocation(line: 48, column: 40, scope: !71)
!92 = !DILocation(line: 48, column: 9, scope: !71)
!93 = distinct !{!93, !74, !94}
!94 = !DILocation(line: 54, column: 9, scope: !67)
!95 = !DILocation(line: 55, column: 14, scope: !96)
!96 = distinct !DILexicalBlock(scope: !59, file: !8, line: 55, column: 13)
!97 = !DILocation(line: 55, column: 13, scope: !59)
!98 = !DILocation(line: 56, column: 37, scope: !99)
!99 = distinct !DILexicalBlock(scope: !96, file: !8, line: 55, column: 21)
!100 = !DILocation(line: 56, column: 13, scope: !99)
!101 = !DILocation(line: 56, column: 18, scope: !99)
!102 = !DILocation(line: 56, column: 29, scope: !99)
!103 = !DILocation(line: 56, column: 35, scope: !99)
!104 = !DILocation(line: 57, column: 13, scope: !99)
!105 = !DILocation(line: 57, column: 18, scope: !99)
!106 = !DILocation(line: 57, column: 29, scope: !99)
!107 = !DILocation(line: 57, column: 35, scope: !99)
!108 = !DILocation(line: 58, column: 22, scope: !99)
!109 = !DILocation(line: 59, column: 9, scope: !99)
!110 = !DILocation(line: 60, column: 5, scope: !59)
!111 = !DILocation(line: 45, column: 31, scope: !54)
!112 = !DILocation(line: 45, column: 5, scope: !54)
!113 = distinct !{!113, !57, !114}
!114 = !DILocation(line: 60, column: 5, scope: !50)
!115 = !DILocalVariable(name: "count_div4", scope: !18, file: !8, line: 63, type: !11)
!116 = !DILocation(line: 63, column: 9, scope: !18)
!117 = !DILocalVariable(name: "i", scope: !118, file: !8, line: 64, type: !11)
!118 = distinct !DILexicalBlock(scope: !18, file: !8, line: 64, column: 5)
!119 = !DILocation(line: 64, column: 14, scope: !118)
!120 = !DILocation(line: 64, column: 10, scope: !118)
!121 = !DILocation(line: 64, column: 21, scope: !122)
!122 = distinct !DILexicalBlock(scope: !118, file: !8, line: 64, column: 5)
!123 = !DILocation(line: 64, column: 25, scope: !122)
!124 = !DILocation(line: 64, column: 23, scope: !122)
!125 = !DILocation(line: 64, column: 5, scope: !118)
!126 = !DILocation(line: 65, column: 13, scope: !127)
!127 = distinct !DILexicalBlock(scope: !128, file: !8, line: 65, column: 13)
!128 = distinct !DILexicalBlock(scope: !122, file: !8, line: 64, column: 41)
!129 = !DILocation(line: 65, column: 18, scope: !127)
!130 = !DILocation(line: 65, column: 21, scope: !127)
!131 = !DILocation(line: 65, column: 27, scope: !127)
!132 = !DILocation(line: 65, column: 31, scope: !127)
!133 = !DILocation(line: 65, column: 13, scope: !128)
!134 = !DILocation(line: 66, column: 23, scope: !135)
!135 = distinct !DILexicalBlock(scope: !127, file: !8, line: 65, column: 37)
!136 = !DILocation(line: 67, column: 9, scope: !135)
!137 = !DILocation(line: 68, column: 5, scope: !128)
!138 = !DILocation(line: 64, column: 36, scope: !122)
!139 = !DILocation(line: 64, column: 5, scope: !122)
!140 = distinct !{!140, !125, !141}
!141 = !DILocation(line: 68, column: 5, scope: !118)
!142 = !DILocation(line: 70, column: 14, scope: !18)
!143 = !DILocation(line: 70, column: 12, scope: !18)
!144 = !DILocation(line: 72, column: 10, scope: !18)
!145 = !DILocation(line: 72, column: 5, scope: !18)
!146 = !DILocation(line: 74, column: 5, scope: !18)
!147 = !DILocation(line: 76, column: 5, scope: !18)
!148 = !DILocation(line: 77, column: 1, scope: !18)
!149 = !DILocalVariable(name: "found", scope: !150, file: !8, line: 47, type: !11)
!150 = distinct !DILexicalBlock(scope: !151, file: !8, line: 45, column: 36)
!151 = distinct !DILexicalBlock(scope: !152, file: !8, line: 45, column: 5)
!152 = distinct !DILexicalBlock(scope: !153, file: !8, line: 45, column: 5)
!153 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !154, retainedNodes: !4)
!154 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !155, globals: !161, splitDebugInlining: false, nameTableKind: None)
!155 = !{!156}
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !157, size: 64)
!157 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !158)
!158 = !{!159, !160}
!159 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !157, file: !8, line: 28, baseType: !11, size: 32)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !157, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!161 = !{!162}
!162 = !DIGlobalVariableExpression(var: !163, expr: !DIExpression())
!163 = distinct !DIGlobalVariable(name: "result", scope: !154, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!164 = !DILocalVariable(name: "j", scope: !165, file: !8, line: 48, type: !11)
!165 = distinct !DILexicalBlock(scope: !150, file: !8, line: 48, column: 9)
!166 = !DILocalVariable(name: "i", scope: !167, file: !8, line: 64, type: !11)
!167 = distinct !DILexicalBlock(scope: !168, file: !8, line: 64, column: 5)
!168 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !169, retainedNodes: !4)
!169 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !170, globals: !176, splitDebugInlining: false, nameTableKind: None)
!170 = !{!171}
!171 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !172, size: 64)
!172 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !173)
!173 = !{!174, !175}
!174 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !172, file: !8, line: 28, baseType: !11, size: 32)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !172, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!176 = !{!177}
!177 = !DIGlobalVariableExpression(var: !178, expr: !DIExpression())
!178 = distinct !DIGlobalVariable(name: "result", scope: !169, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)

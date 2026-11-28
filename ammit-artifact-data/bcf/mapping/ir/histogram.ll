; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/histogram.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/histogram.c"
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
  %checksum = alloca i32, align 4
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
  store i32 1, i32* %retval, align 4, !dbg !32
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
  br label %return, !dbg !32

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata %struct.Pair** %hist, metadata !34, metadata !DIExpression()), !dbg !35
  %17 = load i32, i32* %argc.addr, align 4, !dbg !36
  %sub = sub nsw i32 %17, 1, !dbg !37
  %conv = sext i32 %sub to i64, !dbg !38
  %mul = mul i64 %conv, 8, !dbg !39
  %call = call i8* @malloc(i64 %mul), !dbg !40
  %18 = bitcast i8* %call to %struct.Pair*, !dbg !41
  store %struct.Pair* %18, %struct.Pair** %hist, align 8, !dbg !35
  %19 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !42
  %tobool = icmp ne %struct.Pair* %19, null, !dbg !42
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !44

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !45
  br label %return, !dbg !45

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %hist_size, metadata !47, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %hist_size, align 4, !dbg !48
  call void @llvm.dbg.declare(metadata i32* %i, metadata !49, metadata !DIExpression()), !dbg !51
  store i32 1, i32* %i, align 4, !dbg !51
  br label %for.cond, !dbg !52

for.cond:                                         ; preds = %for.inc30, %if.end2
  %20 = load i32, i32* %i, align 4, !dbg !53
  %21 = load i32, i32* %argc.addr, align 4, !dbg !55
  %cmp3 = icmp slt i32 %20, %21, !dbg !56
  br i1 %cmp3, label %for.body, label %for.end32, !dbg !57

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !58, metadata !DIExpression()), !dbg !60
  %22 = load i8**, i8*** %argv.addr, align 8, !dbg !61
  %23 = load i32, i32* %i, align 4, !dbg !62
  %idxprom = sext i32 %23 to i64, !dbg !61
  %arrayidx = getelementptr inbounds i8*, i8** %22, i64 %idxprom, !dbg !61
  %24 = load i8*, i8** %arrayidx, align 8, !dbg !61
  %call5 = call i32 @atoi(i8* %24), !dbg !63
  store i32 %call5, i32* %value, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata i32* %found, metadata !64, metadata !DIExpression()), !dbg !65
  store i32 0, i32* %found, align 4, !dbg !65
  call void @llvm.dbg.declare(metadata i32* %j, metadata !66, metadata !DIExpression()), !dbg !68
  store i32 0, i32* %j, align 4, !dbg !68
  br label %for.cond6, !dbg !69

for.cond6:                                        ; preds = %originalBBpart272, %for.body
  %25 = load i32, i32* %j, align 4, !dbg !70
  %26 = load i32, i32* %hist_size, align 4, !dbg !72
  %cmp7 = icmp slt i32 %25, %26, !dbg !73
  br i1 %cmp7, label %for.body9, label %for.end, !dbg !74

for.body9:                                        ; preds = %for.cond6
  %27 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !75
  %28 = load i32, i32* %j, align 4, !dbg !78
  %idxprom10 = sext i32 %28 to i64, !dbg !75
  %arrayidx11 = getelementptr inbounds %struct.Pair, %struct.Pair* %27, i64 %idxprom10, !dbg !75
  %value12 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11, i32 0, i32 0, !dbg !79
  %29 = load i32, i32* %value12, align 4, !dbg !79
  %30 = load i32, i32* %value, align 4, !dbg !80
  %cmp13 = icmp eq i32 %29, %30, !dbg !81
  br i1 %cmp13, label %if.then15, label %if.end18, !dbg !82

if.then15:                                        ; preds = %for.body9
  %31 = load i32, i32* @x
  %32 = load i32, i32* @y
  %33 = sub i32 %31, 1
  %34 = mul i32 %31, %33
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %32, 10
  %38 = or i1 %36, %37
  br i1 %38, label %originalBB49, label %originalBB49alteredBB

originalBB49:                                     ; preds = %if.then15, %originalBB49alteredBB
  %39 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !83
  %40 = load i32, i32* %j, align 4, !dbg !85
  %idxprom16 = sext i32 %40 to i64, !dbg !83
  %arrayidx17 = getelementptr inbounds %struct.Pair, %struct.Pair* %39, i64 %idxprom16, !dbg !83
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17, i32 0, i32 1, !dbg !86
  %41 = load i32, i32* %count, align 4, !dbg !87
  %inc = add nsw i32 %41, 1, !dbg !87
  store i32 %inc, i32* %count, align 4, !dbg !87
  store i32 1, i32* %found, align 4, !dbg !88
  %42 = load i32, i32* @x
  %43 = load i32, i32* @y
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBBpart260, label %originalBB49alteredBB

originalBBpart260:                                ; preds = %originalBB49
  br label %for.end, !dbg !89

if.end18:                                         ; preds = %for.body9
  br label %for.inc, !dbg !90

for.inc:                                          ; preds = %if.end18
  %50 = load i32, i32* @x
  %51 = load i32, i32* @y
  %52 = sub i32 %50, 1
  %53 = mul i32 %50, %52
  %54 = urem i32 %53, 2
  %55 = icmp eq i32 %54, 0
  %56 = icmp slt i32 %51, 10
  %57 = or i1 %55, %56
  br i1 %57, label %originalBB62, label %originalBB62alteredBB

originalBB62:                                     ; preds = %for.inc, %originalBB62alteredBB
  %58 = load i32, i32* %j, align 4, !dbg !91
  %inc19 = add nsw i32 %58, 1, !dbg !91
  store i32 %inc19, i32* %j, align 4, !dbg !91
  %59 = load i32, i32* @x
  %60 = load i32, i32* @y
  %61 = sub i32 %59, 1
  %62 = mul i32 %59, %61
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %60, 10
  %66 = or i1 %64, %65
  br i1 %66, label %originalBBpart272, label %originalBB62alteredBB

originalBBpart272:                                ; preds = %originalBB62
  br label %for.cond6, !dbg !92, !llvm.loop !93

for.end:                                          ; preds = %originalBBpart260, %for.cond6
  %67 = load i32, i32* %found, align 4, !dbg !95
  %tobool20 = icmp ne i32 %67, 0, !dbg !95
  br i1 %tobool20, label %if.end29, label %if.then21, !dbg !97

if.then21:                                        ; preds = %for.end
  %68 = load i32, i32* %value, align 4, !dbg !98
  %69 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !100
  %70 = load i32, i32* %hist_size, align 4, !dbg !101
  %idxprom22 = sext i32 %70 to i64, !dbg !100
  %arrayidx23 = getelementptr inbounds %struct.Pair, %struct.Pair* %69, i64 %idxprom22, !dbg !100
  %value24 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23, i32 0, i32 0, !dbg !102
  store i32 %68, i32* %value24, align 4, !dbg !103
  %71 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !104
  %72 = load i32, i32* %hist_size, align 4, !dbg !105
  %idxprom25 = sext i32 %72 to i64, !dbg !104
  %arrayidx26 = getelementptr inbounds %struct.Pair, %struct.Pair* %71, i64 %idxprom25, !dbg !104
  %count27 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26, i32 0, i32 1, !dbg !106
  store i32 1, i32* %count27, align 4, !dbg !107
  %73 = load i32, i32* %hist_size, align 4, !dbg !108
  %inc28 = add nsw i32 %73, 1, !dbg !108
  store i32 %inc28, i32* %hist_size, align 4, !dbg !108
  br label %if.end29, !dbg !109

if.end29:                                         ; preds = %if.then21, %for.end
  %74 = load i32, i32* @x
  %75 = load i32, i32* @y
  %76 = sub i32 %74, 1
  %77 = mul i32 %74, %76
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %75, 10
  %81 = or i1 %79, %80
  br i1 %81, label %originalBB74, label %originalBB74alteredBB

originalBB74:                                     ; preds = %if.end29, %originalBB74alteredBB
  %82 = load i32, i32* @x
  %83 = load i32, i32* @y
  %84 = sub i32 %82, 1
  %85 = mul i32 %82, %84
  %86 = urem i32 %85, 2
  %87 = icmp eq i32 %86, 0
  %88 = icmp slt i32 %83, 10
  %89 = or i1 %87, %88
  br i1 %89, label %originalBBpart276, label %originalBB74alteredBB

originalBBpart276:                                ; preds = %originalBB74
  br label %for.inc30, !dbg !110

for.inc30:                                        ; preds = %originalBBpart276
  %90 = load i32, i32* %i, align 4, !dbg !111
  %inc31 = add nsw i32 %90, 1, !dbg !111
  store i32 %inc31, i32* %i, align 4, !dbg !111
  br label %for.cond, !dbg !112, !llvm.loop !113

for.end32:                                        ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %checksum, metadata !115, metadata !DIExpression()), !dbg !116
  %91 = load i32, i32* @x
  %92 = load i32, i32* @y
  %93 = sub i32 %91, 1
  %94 = mul i32 %91, %93
  %95 = urem i32 %94, 2
  %96 = icmp eq i32 %95, 0
  %97 = icmp slt i32 %92, 10
  %98 = or i1 %96, %97
  br i1 %98, label %originalBB78, label %originalBB78alteredBB

originalBB78:                                     ; preds = %for.end32, %originalBB78alteredBB
  store i32 0, i32* %checksum, align 4, !dbg !116
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !117, metadata !DIExpression()), !dbg !119
  store i32 0, i32* %i33, align 4, !dbg !119
  %99 = load i32, i32* @x
  %100 = load i32, i32* @y
  %101 = sub i32 %99, 1
  %102 = mul i32 %99, %101
  %103 = urem i32 %102, 2
  %104 = icmp eq i32 %103, 0
  %105 = icmp slt i32 %100, 10
  %106 = or i1 %104, %105
  br i1 %106, label %originalBBpart280, label %originalBB78alteredBB

originalBBpart280:                                ; preds = %originalBB78
  br label %for.cond34, !dbg !120

for.cond34:                                       ; preds = %for.inc45, %originalBBpart280
  %107 = load i32, i32* %i33, align 4, !dbg !121
  %108 = load i32, i32* %hist_size, align 4, !dbg !123
  %cmp35 = icmp slt i32 %107, %108, !dbg !124
  br i1 %cmp35, label %for.body37, label %for.end47, !dbg !125

for.body37:                                       ; preds = %for.cond34
  %109 = load i32, i32* @x
  %110 = load i32, i32* @y
  %111 = sub i32 %109, 1
  %112 = mul i32 %109, %111
  %113 = urem i32 %112, 2
  %114 = icmp eq i32 %113, 0
  %115 = icmp slt i32 %110, 10
  %116 = or i1 %114, %115
  br i1 %116, label %originalBB82, label %originalBB82alteredBB

originalBB82:                                     ; preds = %for.body37, %originalBB82alteredBB
  %117 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !126
  %118 = load i32, i32* %i33, align 4, !dbg !128
  %idxprom38 = sext i32 %118 to i64, !dbg !126
  %arrayidx39 = getelementptr inbounds %struct.Pair, %struct.Pair* %117, i64 %idxprom38, !dbg !126
  %value40 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx39, i32 0, i32 0, !dbg !129
  %119 = load i32, i32* %value40, align 4, !dbg !129
  %120 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !130
  %121 = load i32, i32* %i33, align 4, !dbg !131
  %idxprom41 = sext i32 %121 to i64, !dbg !130
  %arrayidx42 = getelementptr inbounds %struct.Pair, %struct.Pair* %120, i64 %idxprom41, !dbg !130
  %count43 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx42, i32 0, i32 1, !dbg !132
  %122 = load i32, i32* %count43, align 4, !dbg !132
  %mul44 = mul nsw i32 %119, %122, !dbg !133
  %123 = load i32, i32* %checksum, align 4, !dbg !134
  %add = add nsw i32 %123, %mul44, !dbg !134
  store i32 %add, i32* %checksum, align 4, !dbg !134
  %124 = load i32, i32* @x
  %125 = load i32, i32* @y
  %126 = sub i32 %124, 1
  %127 = mul i32 %124, %126
  %128 = urem i32 %127, 2
  %129 = icmp eq i32 %128, 0
  %130 = icmp slt i32 %125, 10
  %131 = or i1 %129, %130
  br i1 %131, label %originalBBpart2101, label %originalBB82alteredBB

originalBBpart2101:                               ; preds = %originalBB82
  br label %for.inc45, !dbg !135

for.inc45:                                        ; preds = %originalBBpart2101
  %132 = load i32, i32* %i33, align 4, !dbg !136
  %inc46 = add nsw i32 %132, 1, !dbg !136
  store i32 %inc46, i32* %i33, align 4, !dbg !136
  br label %for.cond34, !dbg !137, !llvm.loop !138

for.end47:                                        ; preds = %for.cond34
  %133 = load i32, i32* @x
  %134 = load i32, i32* @y
  %135 = sub i32 %133, 1
  %136 = mul i32 %133, %135
  %137 = urem i32 %136, 2
  %138 = icmp eq i32 %137, 0
  %139 = icmp slt i32 %134, 10
  %140 = or i1 %138, %139
  br i1 %140, label %originalBB103, label %originalBB103alteredBB

originalBB103:                                    ; preds = %for.end47, %originalBB103alteredBB
  %141 = load i32, i32* %checksum, align 4, !dbg !140
  store i32 %141, i32* @result, align 4, !dbg !141
  %142 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !142
  %143 = bitcast %struct.Pair* %142 to i8*, !dbg !142
  call void @free(i8* %143), !dbg !143
  %call48 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !144
  store i32 0, i32* %retval, align 4, !dbg !145
  %144 = load i32, i32* @x
  %145 = load i32, i32* @y
  %146 = sub i32 %144, 1
  %147 = mul i32 %144, %146
  %148 = urem i32 %147, 2
  %149 = icmp eq i32 %148, 0
  %150 = icmp slt i32 %145, 10
  %151 = or i1 %149, %150
  br i1 %151, label %originalBBpart2105, label %originalBB103alteredBB

originalBBpart2105:                               ; preds = %originalBB103
  br label %return, !dbg !145

return:                                           ; preds = %originalBBpart2105, %if.then1, %originalBBpart2
  %152 = load i32, i32* %retval, align 4, !dbg !146
  ret i32 %152, !dbg !146

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !32
  br label %originalBB

originalBB49alteredBB:                            ; preds = %originalBB49, %if.then15
  %153 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !83
  %154 = load i32, i32* %j, align 4, !dbg !85
  %idxprom16alteredBB = sext i32 %154 to i64, !dbg !83
  %arrayidx17alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %153, i64 %idxprom16alteredBB, !dbg !83
  %countalteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17alteredBB, i32 0, i32 1, !dbg !86
  %155 = load i32, i32* %countalteredBB, align 4, !dbg !87
  %_ = sub i32 %155, 1
  %gen = mul i32 %_, 1
  %_50 = sub i32 %155, 1
  %gen51 = mul i32 %_50, 1
  %_52 = sub i32 %155, 1
  %gen53 = mul i32 %_52, 1
  %_54 = shl i32 %155, 1
  %_55 = sub i32 0, %155
  %gen56 = add i32 %_55, 1
  %_57 = shl i32 %155, 1
  %_58 = shl i32 %155, 1
  %incalteredBB = add nsw i32 %155, 1, !dbg !87
  store i32 %incalteredBB, i32* %countalteredBB, align 4, !dbg !87
  store i32 1, i32* %found, align 4, !dbg !88
  br label %originalBB49

originalBB62alteredBB:                            ; preds = %originalBB62, %for.inc
  %156 = load i32, i32* %j, align 4, !dbg !91
  %_63 = sub i32 %156, 1
  %gen64 = mul i32 %_63, 1
  %_65 = sub i32 %156, 1
  %gen66 = mul i32 %_65, 1
  %_67 = sub i32 %156, 1
  %gen68 = mul i32 %_67, 1
  %_69 = shl i32 %156, 1
  %_70 = shl i32 %156, 1
  %inc19alteredBB = add nsw i32 %156, 1, !dbg !91
  store i32 %inc19alteredBB, i32* %j, align 4, !dbg !91
  br label %originalBB62

originalBB74alteredBB:                            ; preds = %originalBB74, %if.end29
  br label %originalBB74

originalBB78alteredBB:                            ; preds = %originalBB78, %for.end32
  store i32 0, i32* %checksum, align 4, !dbg !116
  call void @llvm.dbg.declare(metadata !4, metadata !147, metadata !DIExpression()), !dbg !119
  store i32 0, i32* %i33, align 4, !dbg !119
  br label %originalBB78

originalBB82alteredBB:                            ; preds = %originalBB82, %for.body37
  %157 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !126
  %158 = load i32, i32* %i33, align 4, !dbg !128
  %idxprom38alteredBB = sext i32 %158 to i64, !dbg !126
  %arrayidx39alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %157, i64 %idxprom38alteredBB, !dbg !126
  %value40alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx39alteredBB, i32 0, i32 0, !dbg !129
  %159 = load i32, i32* %value40alteredBB, align 4, !dbg !129
  %160 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !130
  %161 = load i32, i32* %i33, align 4, !dbg !131
  %idxprom41alteredBB = sext i32 %161 to i64, !dbg !130
  %arrayidx42alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %160, i64 %idxprom41alteredBB, !dbg !130
  %count43alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx42alteredBB, i32 0, i32 1, !dbg !132
  %162 = load i32, i32* %count43alteredBB, align 4, !dbg !132
  %_83 = shl i32 %159, %162
  %_84 = shl i32 %159, %162
  %_85 = sub i32 0, %159
  %gen86 = add i32 %_85, %162
  %mul44alteredBB = mul nsw i32 %159, %162, !dbg !133
  %163 = load i32, i32* %checksum, align 4, !dbg !134
  %_87 = sub i32 %163, %mul44alteredBB
  %gen88 = mul i32 %_87, %mul44alteredBB
  %_89 = sub i32 %163, %mul44alteredBB
  %gen90 = mul i32 %_89, %mul44alteredBB
  %_91 = shl i32 %163, %mul44alteredBB
  %_92 = shl i32 %163, %mul44alteredBB
  %_93 = shl i32 %163, %mul44alteredBB
  %_94 = sub i32 0, %163
  %gen95 = add i32 %_94, %mul44alteredBB
  %_96 = sub i32 0, %163
  %gen97 = add i32 %_96, %mul44alteredBB
  %_98 = sub i32 %163, %mul44alteredBB
  %gen99 = mul i32 %_98, %mul44alteredBB
  %addalteredBB = add nsw i32 %163, %mul44alteredBB, !dbg !134
  store i32 %addalteredBB, i32* %checksum, align 4, !dbg !134
  br label %originalBB82

originalBB103alteredBB:                           ; preds = %originalBB103, %for.end47
  %164 = load i32, i32* %checksum, align 4, !dbg !140
  store i32 %164, i32* @result, align 4, !dbg !141
  %165 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !142
  %166 = bitcast %struct.Pair* %165 to i8*, !dbg !142
  call void @free(i8* %166), !dbg !143
  %call48alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !144
  store i32 0, i32* %retval, align 4, !dbg !145
  br label %originalBB103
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 21, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/histogram.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 28, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/histogram.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 29, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 30, baseType: !11, size: 32, offset: 32)
!13 = !{!0}
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 33, type: !19, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!11, !11, !21}
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!24 = !DILocalVariable(name: "argc", arg: 1, scope: !18, file: !8, line: 33, type: !11)
!25 = !DILocation(line: 33, column: 14, scope: !18)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !18, file: !8, line: 33, type: !21)
!27 = !DILocation(line: 33, column: 26, scope: !18)
!28 = !DILocation(line: 34, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !18, file: !8, line: 34, column: 9)
!30 = !DILocation(line: 34, column: 14, scope: !29)
!31 = !DILocation(line: 34, column: 9, scope: !18)
!32 = !DILocation(line: 35, column: 9, scope: !33)
!33 = distinct !DILexicalBlock(scope: !29, file: !8, line: 34, column: 20)
!34 = !DILocalVariable(name: "hist", scope: !18, file: !8, line: 39, type: !6)
!35 = !DILocation(line: 39, column: 18, scope: !18)
!36 = !DILocation(line: 39, column: 48, scope: !18)
!37 = !DILocation(line: 39, column: 53, scope: !18)
!38 = !DILocation(line: 39, column: 47, scope: !18)
!39 = !DILocation(line: 39, column: 58, scope: !18)
!40 = !DILocation(line: 39, column: 40, scope: !18)
!41 = !DILocation(line: 39, column: 25, scope: !18)
!42 = !DILocation(line: 40, column: 10, scope: !43)
!43 = distinct !DILexicalBlock(scope: !18, file: !8, line: 40, column: 9)
!44 = !DILocation(line: 40, column: 9, scope: !18)
!45 = !DILocation(line: 41, column: 9, scope: !46)
!46 = distinct !DILexicalBlock(scope: !43, file: !8, line: 40, column: 16)
!47 = !DILocalVariable(name: "hist_size", scope: !18, file: !8, line: 44, type: !11)
!48 = !DILocation(line: 44, column: 9, scope: !18)
!49 = !DILocalVariable(name: "i", scope: !50, file: !8, line: 46, type: !11)
!50 = distinct !DILexicalBlock(scope: !18, file: !8, line: 46, column: 5)
!51 = !DILocation(line: 46, column: 14, scope: !50)
!52 = !DILocation(line: 46, column: 10, scope: !50)
!53 = !DILocation(line: 46, column: 21, scope: !54)
!54 = distinct !DILexicalBlock(scope: !50, file: !8, line: 46, column: 5)
!55 = !DILocation(line: 46, column: 25, scope: !54)
!56 = !DILocation(line: 46, column: 23, scope: !54)
!57 = !DILocation(line: 46, column: 5, scope: !50)
!58 = !DILocalVariable(name: "value", scope: !59, file: !8, line: 47, type: !11)
!59 = distinct !DILexicalBlock(scope: !54, file: !8, line: 46, column: 36)
!60 = !DILocation(line: 47, column: 13, scope: !59)
!61 = !DILocation(line: 47, column: 26, scope: !59)
!62 = !DILocation(line: 47, column: 31, scope: !59)
!63 = !DILocation(line: 47, column: 21, scope: !59)
!64 = !DILocalVariable(name: "found", scope: !59, file: !8, line: 48, type: !11)
!65 = !DILocation(line: 48, column: 13, scope: !59)
!66 = !DILocalVariable(name: "j", scope: !67, file: !8, line: 49, type: !11)
!67 = distinct !DILexicalBlock(scope: !59, file: !8, line: 49, column: 9)
!68 = !DILocation(line: 49, column: 18, scope: !67)
!69 = !DILocation(line: 49, column: 14, scope: !67)
!70 = !DILocation(line: 49, column: 25, scope: !71)
!71 = distinct !DILexicalBlock(scope: !67, file: !8, line: 49, column: 9)
!72 = !DILocation(line: 49, column: 29, scope: !71)
!73 = !DILocation(line: 49, column: 27, scope: !71)
!74 = !DILocation(line: 49, column: 9, scope: !67)
!75 = !DILocation(line: 50, column: 17, scope: !76)
!76 = distinct !DILexicalBlock(scope: !77, file: !8, line: 50, column: 17)
!77 = distinct !DILexicalBlock(scope: !71, file: !8, line: 49, column: 45)
!78 = !DILocation(line: 50, column: 22, scope: !76)
!79 = !DILocation(line: 50, column: 25, scope: !76)
!80 = !DILocation(line: 50, column: 34, scope: !76)
!81 = !DILocation(line: 50, column: 31, scope: !76)
!82 = !DILocation(line: 50, column: 17, scope: !77)
!83 = !DILocation(line: 51, column: 17, scope: !84)
!84 = distinct !DILexicalBlock(scope: !76, file: !8, line: 50, column: 41)
!85 = !DILocation(line: 51, column: 22, scope: !84)
!86 = !DILocation(line: 51, column: 25, scope: !84)
!87 = !DILocation(line: 51, column: 30, scope: !84)
!88 = !DILocation(line: 52, column: 23, scope: !84)
!89 = !DILocation(line: 53, column: 17, scope: !84)
!90 = !DILocation(line: 55, column: 9, scope: !77)
!91 = !DILocation(line: 49, column: 40, scope: !71)
!92 = !DILocation(line: 49, column: 9, scope: !71)
!93 = distinct !{!93, !74, !94}
!94 = !DILocation(line: 55, column: 9, scope: !67)
!95 = !DILocation(line: 56, column: 14, scope: !96)
!96 = distinct !DILexicalBlock(scope: !59, file: !8, line: 56, column: 13)
!97 = !DILocation(line: 56, column: 13, scope: !59)
!98 = !DILocation(line: 57, column: 37, scope: !99)
!99 = distinct !DILexicalBlock(scope: !96, file: !8, line: 56, column: 21)
!100 = !DILocation(line: 57, column: 13, scope: !99)
!101 = !DILocation(line: 57, column: 18, scope: !99)
!102 = !DILocation(line: 57, column: 29, scope: !99)
!103 = !DILocation(line: 57, column: 35, scope: !99)
!104 = !DILocation(line: 58, column: 13, scope: !99)
!105 = !DILocation(line: 58, column: 18, scope: !99)
!106 = !DILocation(line: 58, column: 29, scope: !99)
!107 = !DILocation(line: 58, column: 35, scope: !99)
!108 = !DILocation(line: 59, column: 22, scope: !99)
!109 = !DILocation(line: 60, column: 9, scope: !99)
!110 = !DILocation(line: 61, column: 5, scope: !59)
!111 = !DILocation(line: 46, column: 31, scope: !54)
!112 = !DILocation(line: 46, column: 5, scope: !54)
!113 = distinct !{!113, !57, !114}
!114 = !DILocation(line: 61, column: 5, scope: !50)
!115 = !DILocalVariable(name: "checksum", scope: !18, file: !8, line: 64, type: !11)
!116 = !DILocation(line: 64, column: 9, scope: !18)
!117 = !DILocalVariable(name: "i", scope: !118, file: !8, line: 65, type: !11)
!118 = distinct !DILexicalBlock(scope: !18, file: !8, line: 65, column: 5)
!119 = !DILocation(line: 65, column: 14, scope: !118)
!120 = !DILocation(line: 65, column: 10, scope: !118)
!121 = !DILocation(line: 65, column: 21, scope: !122)
!122 = distinct !DILexicalBlock(scope: !118, file: !8, line: 65, column: 5)
!123 = !DILocation(line: 65, column: 25, scope: !122)
!124 = !DILocation(line: 65, column: 23, scope: !122)
!125 = !DILocation(line: 65, column: 5, scope: !118)
!126 = !DILocation(line: 66, column: 21, scope: !127)
!127 = distinct !DILexicalBlock(scope: !122, file: !8, line: 65, column: 41)
!128 = !DILocation(line: 66, column: 26, scope: !127)
!129 = !DILocation(line: 66, column: 29, scope: !127)
!130 = !DILocation(line: 66, column: 37, scope: !127)
!131 = !DILocation(line: 66, column: 42, scope: !127)
!132 = !DILocation(line: 66, column: 45, scope: !127)
!133 = !DILocation(line: 66, column: 35, scope: !127)
!134 = !DILocation(line: 66, column: 18, scope: !127)
!135 = !DILocation(line: 67, column: 5, scope: !127)
!136 = !DILocation(line: 65, column: 36, scope: !122)
!137 = !DILocation(line: 65, column: 5, scope: !122)
!138 = distinct !{!138, !125, !139}
!139 = !DILocation(line: 67, column: 5, scope: !118)
!140 = !DILocation(line: 69, column: 14, scope: !18)
!141 = !DILocation(line: 69, column: 12, scope: !18)
!142 = !DILocation(line: 71, column: 10, scope: !18)
!143 = !DILocation(line: 71, column: 5, scope: !18)
!144 = !DILocation(line: 73, column: 5, scope: !18)
!145 = !DILocation(line: 75, column: 5, scope: !18)
!146 = !DILocation(line: 76, column: 1, scope: !18)
!147 = !DILocalVariable(name: "i", scope: !148, file: !8, line: 65, type: !11)
!148 = distinct !DILexicalBlock(scope: !149, file: !8, line: 65, column: 5)
!149 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 33, type: !19, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !150, retainedNodes: !4)
!150 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !151, globals: !157, splitDebugInlining: false, nameTableKind: None)
!151 = !{!152}
!152 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !153, size: 64)
!153 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 28, size: 64, elements: !154)
!154 = !{!155, !156}
!155 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !153, file: !8, line: 29, baseType: !11, size: 32)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !153, file: !8, line: 30, baseType: !11, size: 32, offset: 32)
!157 = !{!158}
!158 = !DIGlobalVariableExpression(var: !159, expr: !DIExpression())
!159 = distinct !DIGlobalVariable(name: "result", scope: !150, file: !8, line: 21, type: !11, isLocal: false, isDefinition: true)

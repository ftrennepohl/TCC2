; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/selection_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/selection_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  %i8 = alloca i32, align 4
  %min_idx = alloca i32, align 4
  %j = alloca i32, align 4
  %temp = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  %cmp = icmp sle i32 %0, 1, !dbg !27
  br i1 %cmp, label %if.then, label %if.end, !dbg !28

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !29
  br label %return, !dbg !29

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !31, metadata !DIExpression()), !dbg !32
  %1 = load i32, i32* %argc.addr, align 4, !dbg !33
  %sub = sub nsw i32 %1, 1, !dbg !34
  store i32 %sub, i32* %n, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32** %data, metadata !35, metadata !DIExpression()), !dbg !36
  %2 = load i32, i32* %n, align 4, !dbg !37
  %conv = sext i32 %2 to i64, !dbg !38
  %mul = mul i64 %conv, 4, !dbg !39
  %call = call i8* @malloc(i64 %mul), !dbg !40
  %3 = bitcast i8* %call to i32*, !dbg !41
  store i32* %3, i32** %data, align 8, !dbg !36
  %4 = load i32*, i32** %data, align 8, !dbg !42
  %tobool = icmp ne i32* %4, null, !dbg !42
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !44

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !45
  br label %return, !dbg !45

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !46, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %i, align 4, !dbg !48
  br label %for.cond, !dbg !49

for.cond:                                         ; preds = %originalBBpart274, %if.end2
  %5 = load i32, i32* @x
  %6 = load i32, i32* @y
  %7 = sub i32 %5, 1
  %8 = mul i32 %5, %7
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %6, 10
  %12 = or i1 %10, %11
  br i1 %12, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.cond, %originalBBalteredBB
  %13 = load i32, i32* %i, align 4, !dbg !50
  %14 = load i32, i32* %n, align 4, !dbg !52
  %cmp3 = icmp slt i32 %13, %14, !dbg !53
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
  br i1 %cmp3, label %for.body, label %for.end, !dbg !54

for.body:                                         ; preds = %originalBBpart2
  %23 = load i32, i32* @x
  %24 = load i32, i32* @y
  %25 = sub i32 %23, 1
  %26 = mul i32 %23, %25
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %24, 10
  %30 = or i1 %28, %29
  br i1 %30, label %originalBB47, label %originalBB47alteredBB

originalBB47:                                     ; preds = %for.body, %originalBB47alteredBB
  %31 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %32 = load i32, i32* %i, align 4, !dbg !57
  %add = add nsw i32 %32, 1, !dbg !58
  %idxprom = sext i32 %add to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %31, i64 %idxprom, !dbg !55
  %33 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %33), !dbg !59
  %34 = load i32*, i32** %data, align 8, !dbg !60
  %35 = load i32, i32* %i, align 4, !dbg !61
  %idxprom6 = sext i32 %35 to i64, !dbg !60
  %arrayidx7 = getelementptr inbounds i32, i32* %34, i64 %idxprom6, !dbg !60
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !62
  %36 = load i32, i32* @x
  %37 = load i32, i32* @y
  %38 = sub i32 %36, 1
  %39 = mul i32 %36, %38
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %37, 10
  %43 = or i1 %41, %42
  br i1 %43, label %originalBBpart259, label %originalBB47alteredBB

originalBBpart259:                                ; preds = %originalBB47
  br label %for.inc, !dbg !63

for.inc:                                          ; preds = %originalBBpart259
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = sub i32 %44, 1
  %47 = mul i32 %44, %46
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %45, 10
  %51 = or i1 %49, %50
  br i1 %51, label %originalBB61, label %originalBB61alteredBB

originalBB61:                                     ; preds = %for.inc, %originalBB61alteredBB
  %52 = load i32, i32* %i, align 4, !dbg !64
  %inc = add nsw i32 %52, 1, !dbg !64
  store i32 %inc, i32* %i, align 4, !dbg !64
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = sub i32 %53, 1
  %56 = mul i32 %53, %55
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %54, 10
  %60 = or i1 %58, %59
  br i1 %60, label %originalBBpart274, label %originalBB61alteredBB

originalBBpart274:                                ; preds = %originalBB61
  br label %for.cond, !dbg !65, !llvm.loop !66

for.end:                                          ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !68, metadata !DIExpression()), !dbg !70
  %61 = load i32, i32* @x
  %62 = load i32, i32* @y
  %63 = sub i32 %61, 1
  %64 = mul i32 %61, %63
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %62, 10
  %68 = or i1 %66, %67
  br i1 %68, label %originalBB76, label %originalBB76alteredBB

originalBB76:                                     ; preds = %for.end, %originalBB76alteredBB
  store i32 0, i32* %i8, align 4, !dbg !70
  %69 = load i32, i32* @x
  %70 = load i32, i32* @y
  %71 = sub i32 %69, 1
  %72 = mul i32 %69, %71
  %73 = urem i32 %72, 2
  %74 = icmp eq i32 %73, 0
  %75 = icmp slt i32 %70, 10
  %76 = or i1 %74, %75
  br i1 %76, label %originalBBpart278, label %originalBB76alteredBB

originalBBpart278:                                ; preds = %originalBB76
  br label %for.cond9, !dbg !71

for.cond9:                                        ; preds = %for.inc42, %originalBBpart278
  %77 = load i32, i32* @x
  %78 = load i32, i32* @y
  %79 = sub i32 %77, 1
  %80 = mul i32 %77, %79
  %81 = urem i32 %80, 2
  %82 = icmp eq i32 %81, 0
  %83 = icmp slt i32 %78, 10
  %84 = or i1 %82, %83
  br i1 %84, label %originalBB80, label %originalBB80alteredBB

originalBB80:                                     ; preds = %for.cond9, %originalBB80alteredBB
  %85 = load i32, i32* %i8, align 4, !dbg !72
  %86 = load i32, i32* %n, align 4, !dbg !74
  %sub10 = sub nsw i32 %86, 1, !dbg !75
  %cmp11 = icmp slt i32 %85, %sub10, !dbg !76
  %87 = load i32, i32* @x
  %88 = load i32, i32* @y
  %89 = sub i32 %87, 1
  %90 = mul i32 %87, %89
  %91 = urem i32 %90, 2
  %92 = icmp eq i32 %91, 0
  %93 = icmp slt i32 %88, 10
  %94 = or i1 %92, %93
  br i1 %94, label %originalBBpart292, label %originalBB80alteredBB

originalBBpart292:                                ; preds = %originalBB80
  br i1 %cmp11, label %for.body13, label %for.end44, !dbg !77

for.body13:                                       ; preds = %originalBBpart292
  call void @llvm.dbg.declare(metadata i32* %min_idx, metadata !78, metadata !DIExpression()), !dbg !80
  %95 = load i32, i32* @x
  %96 = load i32, i32* @y
  %97 = sub i32 %95, 1
  %98 = mul i32 %95, %97
  %99 = urem i32 %98, 2
  %100 = icmp eq i32 %99, 0
  %101 = icmp slt i32 %96, 10
  %102 = or i1 %100, %101
  br i1 %102, label %originalBB94, label %originalBB94alteredBB

originalBB94:                                     ; preds = %for.body13, %originalBB94alteredBB
  %103 = load i32, i32* %i8, align 4, !dbg !81
  store i32 %103, i32* %min_idx, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata i32* %j, metadata !82, metadata !DIExpression()), !dbg !84
  %104 = load i32, i32* %i8, align 4, !dbg !85
  %add14 = add nsw i32 %104, 1, !dbg !86
  store i32 %add14, i32* %j, align 4, !dbg !84
  %105 = load i32, i32* @x
  %106 = load i32, i32* @y
  %107 = sub i32 %105, 1
  %108 = mul i32 %105, %107
  %109 = urem i32 %108, 2
  %110 = icmp eq i32 %109, 0
  %111 = icmp slt i32 %106, 10
  %112 = or i1 %110, %111
  br i1 %112, label %originalBBpart2106, label %originalBB94alteredBB

originalBBpart2106:                               ; preds = %originalBB94
  br label %for.cond15, !dbg !87

for.cond15:                                       ; preds = %for.inc27, %originalBBpart2106
  %113 = load i32, i32* %j, align 4, !dbg !88
  %114 = load i32, i32* %n, align 4, !dbg !90
  %cmp16 = icmp slt i32 %113, %114, !dbg !91
  br i1 %cmp16, label %for.body18, label %for.end29, !dbg !92

for.body18:                                       ; preds = %for.cond15
  %115 = load i32, i32* @x
  %116 = load i32, i32* @y
  %117 = sub i32 %115, 1
  %118 = mul i32 %115, %117
  %119 = urem i32 %118, 2
  %120 = icmp eq i32 %119, 0
  %121 = icmp slt i32 %116, 10
  %122 = or i1 %120, %121
  br i1 %122, label %originalBB108, label %originalBB108alteredBB

originalBB108:                                    ; preds = %for.body18, %originalBB108alteredBB
  %123 = load i32*, i32** %data, align 8, !dbg !93
  %124 = load i32, i32* %j, align 4, !dbg !96
  %idxprom19 = sext i32 %124 to i64, !dbg !93
  %arrayidx20 = getelementptr inbounds i32, i32* %123, i64 %idxprom19, !dbg !93
  %125 = load i32, i32* %arrayidx20, align 4, !dbg !93
  %126 = load i32*, i32** %data, align 8, !dbg !97
  %127 = load i32, i32* %min_idx, align 4, !dbg !98
  %idxprom21 = sext i32 %127 to i64, !dbg !97
  %arrayidx22 = getelementptr inbounds i32, i32* %126, i64 %idxprom21, !dbg !97
  %128 = load i32, i32* %arrayidx22, align 4, !dbg !97
  %cmp23 = icmp slt i32 %125, %128, !dbg !99
  %129 = load i32, i32* @x
  %130 = load i32, i32* @y
  %131 = sub i32 %129, 1
  %132 = mul i32 %129, %131
  %133 = urem i32 %132, 2
  %134 = icmp eq i32 %133, 0
  %135 = icmp slt i32 %130, 10
  %136 = or i1 %134, %135
  br i1 %136, label %originalBBpart2110, label %originalBB108alteredBB

originalBBpart2110:                               ; preds = %originalBB108
  br i1 %cmp23, label %if.then25, label %if.end26, !dbg !100

if.then25:                                        ; preds = %originalBBpart2110
  %137 = load i32, i32* %j, align 4, !dbg !101
  store i32 %137, i32* %min_idx, align 4, !dbg !103
  br label %if.end26, !dbg !104

if.end26:                                         ; preds = %if.then25, %originalBBpart2110
  br label %for.inc27, !dbg !105

for.inc27:                                        ; preds = %if.end26
  %138 = load i32, i32* %j, align 4, !dbg !106
  %inc28 = add nsw i32 %138, 1, !dbg !106
  store i32 %inc28, i32* %j, align 4, !dbg !106
  br label %for.cond15, !dbg !107, !llvm.loop !108

for.end29:                                        ; preds = %for.cond15
  %139 = load i32, i32* %min_idx, align 4, !dbg !110
  %140 = load i32, i32* %i8, align 4, !dbg !112
  %cmp30 = icmp ne i32 %139, %140, !dbg !113
  br i1 %cmp30, label %if.then32, label %if.end41, !dbg !114

if.then32:                                        ; preds = %for.end29
  call void @llvm.dbg.declare(metadata i32* %temp, metadata !115, metadata !DIExpression()), !dbg !117
  %141 = load i32*, i32** %data, align 8, !dbg !118
  %142 = load i32, i32* %i8, align 4, !dbg !119
  %idxprom33 = sext i32 %142 to i64, !dbg !118
  %arrayidx34 = getelementptr inbounds i32, i32* %141, i64 %idxprom33, !dbg !118
  %143 = load i32, i32* %arrayidx34, align 4, !dbg !118
  store i32 %143, i32* %temp, align 4, !dbg !117
  %144 = load i32*, i32** %data, align 8, !dbg !120
  %145 = load i32, i32* %min_idx, align 4, !dbg !121
  %idxprom35 = sext i32 %145 to i64, !dbg !120
  %arrayidx36 = getelementptr inbounds i32, i32* %144, i64 %idxprom35, !dbg !120
  %146 = load i32, i32* %arrayidx36, align 4, !dbg !120
  %147 = load i32*, i32** %data, align 8, !dbg !122
  %148 = load i32, i32* %i8, align 4, !dbg !123
  %idxprom37 = sext i32 %148 to i64, !dbg !122
  %arrayidx38 = getelementptr inbounds i32, i32* %147, i64 %idxprom37, !dbg !122
  store i32 %146, i32* %arrayidx38, align 4, !dbg !124
  %149 = load i32, i32* %temp, align 4, !dbg !125
  %150 = load i32*, i32** %data, align 8, !dbg !126
  %151 = load i32, i32* %min_idx, align 4, !dbg !127
  %idxprom39 = sext i32 %151 to i64, !dbg !126
  %arrayidx40 = getelementptr inbounds i32, i32* %150, i64 %idxprom39, !dbg !126
  store i32 %149, i32* %arrayidx40, align 4, !dbg !128
  br label %if.end41, !dbg !129

if.end41:                                         ; preds = %if.then32, %for.end29
  br label %for.inc42, !dbg !130

for.inc42:                                        ; preds = %if.end41
  %152 = load i32, i32* %i8, align 4, !dbg !131
  %inc43 = add nsw i32 %152, 1, !dbg !131
  store i32 %inc43, i32* %i8, align 4, !dbg !131
  br label %for.cond9, !dbg !132, !llvm.loop !133

for.end44:                                        ; preds = %originalBBpart292
  %153 = load i32*, i32** %data, align 8, !dbg !135
  %arrayidx45 = getelementptr inbounds i32, i32* %153, i64 0, !dbg !135
  %154 = load i32, i32* %arrayidx45, align 4, !dbg !135
  store i32 %154, i32* @result, align 4, !dbg !136
  %155 = load i32*, i32** %data, align 8, !dbg !137
  %156 = bitcast i32* %155 to i8*, !dbg !137
  call void @free(i8* %156), !dbg !138
  %call46 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !139
  store i32 0, i32* %retval, align 4, !dbg !140
  br label %return, !dbg !140

return:                                           ; preds = %for.end44, %if.then1, %if.then
  %157 = load i32, i32* %retval, align 4, !dbg !141
  ret i32 %157, !dbg !141

originalBBalteredBB:                              ; preds = %originalBB, %for.cond
  %158 = load i32, i32* %i, align 4, !dbg !50
  %159 = load i32, i32* %n, align 4, !dbg !52
  %cmp3alteredBB = icmp slt i32 %158, %159, !dbg !53
  br label %originalBB

originalBB47alteredBB:                            ; preds = %originalBB47, %for.body
  %160 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %161 = load i32, i32* %i, align 4, !dbg !57
  %_ = sub i32 0, %161
  %gen = add i32 %_, 1
  %_48 = shl i32 %161, 1
  %_49 = sub i32 %161, 1
  %gen50 = mul i32 %_49, 1
  %_51 = sub i32 %161, 1
  %gen52 = mul i32 %_51, 1
  %_53 = shl i32 %161, 1
  %_54 = sub i32 %161, 1
  %gen55 = mul i32 %_54, 1
  %_56 = sub i32 0, %161
  %gen57 = add i32 %_56, 1
  %addalteredBB = add nsw i32 %161, 1, !dbg !58
  %idxpromalteredBB = sext i32 %addalteredBB to i64, !dbg !55
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %160, i64 %idxpromalteredBB, !dbg !55
  %162 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !55
  %call5alteredBB = call i32 @atoi(i8* %162), !dbg !59
  %163 = load i32*, i32** %data, align 8, !dbg !60
  %164 = load i32, i32* %i, align 4, !dbg !61
  %idxprom6alteredBB = sext i32 %164 to i64, !dbg !60
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %163, i64 %idxprom6alteredBB, !dbg !60
  store i32 %call5alteredBB, i32* %arrayidx7alteredBB, align 4, !dbg !62
  br label %originalBB47

originalBB61alteredBB:                            ; preds = %originalBB61, %for.inc
  %165 = load i32, i32* %i, align 4, !dbg !64
  %_62 = shl i32 %165, 1
  %_63 = sub i32 0, %165
  %gen64 = add i32 %_63, 1
  %_65 = sub i32 %165, 1
  %gen66 = mul i32 %_65, 1
  %_67 = sub i32 0, %165
  %gen68 = add i32 %_67, 1
  %_69 = sub i32 %165, 1
  %gen70 = mul i32 %_69, 1
  %_71 = sub i32 0, %165
  %gen72 = add i32 %_71, 1
  %incalteredBB = add nsw i32 %165, 1, !dbg !64
  store i32 %incalteredBB, i32* %i, align 4, !dbg !64
  br label %originalBB61

originalBB76alteredBB:                            ; preds = %originalBB76, %for.end
  store i32 0, i32* %i8, align 4, !dbg !70
  br label %originalBB76

originalBB80alteredBB:                            ; preds = %originalBB80, %for.cond9
  %166 = load i32, i32* %i8, align 4, !dbg !72
  %167 = load i32, i32* %n, align 4, !dbg !74
  %_81 = sub i32 0, %167
  %gen82 = add i32 %_81, 1
  %_83 = sub i32 0, %167
  %gen84 = add i32 %_83, 1
  %_85 = sub i32 %167, 1
  %gen86 = mul i32 %_85, 1
  %_87 = sub i32 0, %167
  %gen88 = add i32 %_87, 1
  %_89 = shl i32 %167, 1
  %_90 = shl i32 %167, 1
  %sub10alteredBB = sub nsw i32 %167, 1, !dbg !75
  %cmp11alteredBB = icmp slt i32 %166, %sub10alteredBB, !dbg !76
  br label %originalBB80

originalBB94alteredBB:                            ; preds = %originalBB94, %for.body13
  %168 = load i32, i32* %i8, align 4, !dbg !81
  store i32 %168, i32* %min_idx, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata !4, metadata !142, metadata !DIExpression()), !dbg !84
  %169 = load i32, i32* %i8, align 4, !dbg !85
  %_95 = sub i32 %169, 1
  %gen96 = mul i32 %_95, 1
  %_97 = sub i32 %169, 1
  %gen98 = mul i32 %_97, 1
  %_99 = sub i32 0, %169
  %gen100 = add i32 %_99, 1
  %_101 = sub i32 %169, 1
  %gen102 = mul i32 %_101, 1
  %_103 = sub i32 %169, 1
  %gen104 = mul i32 %_103, 1
  %add14alteredBB = add nsw i32 %169, 1, !dbg !86
  store i32 %add14alteredBB, i32* %j, align 4, !dbg !84
  br label %originalBB94

originalBB108alteredBB:                           ; preds = %originalBB108, %for.body18
  %170 = load i32*, i32** %data, align 8, !dbg !93
  %171 = load i32, i32* %j, align 4, !dbg !96
  %idxprom19alteredBB = sext i32 %171 to i64, !dbg !93
  %arrayidx20alteredBB = getelementptr inbounds i32, i32* %170, i64 %idxprom19alteredBB, !dbg !93
  %172 = load i32, i32* %arrayidx20alteredBB, align 4, !dbg !93
  %173 = load i32*, i32** %data, align 8, !dbg !97
  %174 = load i32, i32* %min_idx, align 4, !dbg !98
  %idxprom21alteredBB = sext i32 %174 to i64, !dbg !97
  %arrayidx22alteredBB = getelementptr inbounds i32, i32* %173, i64 %idxprom21alteredBB, !dbg !97
  %175 = load i32, i32* %arrayidx22alteredBB, align 4, !dbg !97
  %cmp23alteredBB = icmp slt i32 %172, %175, !dbg !99
  br label %originalBB108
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
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/selection_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/selection_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 21, type: !7)
!22 = !DILocation(line: 21, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 21, type: !18)
!24 = !DILocation(line: 21, column: 26, scope: !15)
!25 = !DILocation(line: 23, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 23, column: 9)
!27 = !DILocation(line: 23, column: 14, scope: !26)
!28 = !DILocation(line: 23, column: 9, scope: !15)
!29 = !DILocation(line: 24, column: 9, scope: !30)
!30 = distinct !DILexicalBlock(scope: !26, file: !10, line: 23, column: 20)
!31 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 27, type: !7)
!32 = !DILocation(line: 27, column: 9, scope: !15)
!33 = !DILocation(line: 27, column: 13, scope: !15)
!34 = !DILocation(line: 27, column: 18, scope: !15)
!35 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 29, type: !6)
!36 = !DILocation(line: 29, column: 10, scope: !15)
!37 = !DILocation(line: 29, column: 46, scope: !15)
!38 = !DILocation(line: 29, column: 31, scope: !15)
!39 = !DILocation(line: 29, column: 48, scope: !15)
!40 = !DILocation(line: 29, column: 24, scope: !15)
!41 = !DILocation(line: 29, column: 17, scope: !15)
!42 = !DILocation(line: 30, column: 10, scope: !43)
!43 = distinct !DILexicalBlock(scope: !15, file: !10, line: 30, column: 9)
!44 = !DILocation(line: 30, column: 9, scope: !15)
!45 = !DILocation(line: 30, column: 16, scope: !43)
!46 = !DILocalVariable(name: "i", scope: !47, file: !10, line: 32, type: !7)
!47 = distinct !DILexicalBlock(scope: !15, file: !10, line: 32, column: 5)
!48 = !DILocation(line: 32, column: 14, scope: !47)
!49 = !DILocation(line: 32, column: 10, scope: !47)
!50 = !DILocation(line: 32, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !10, line: 32, column: 5)
!52 = !DILocation(line: 32, column: 25, scope: !51)
!53 = !DILocation(line: 32, column: 23, scope: !51)
!54 = !DILocation(line: 32, column: 5, scope: !47)
!55 = !DILocation(line: 33, column: 24, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !10, line: 32, column: 33)
!57 = !DILocation(line: 33, column: 29, scope: !56)
!58 = !DILocation(line: 33, column: 31, scope: !56)
!59 = !DILocation(line: 33, column: 19, scope: !56)
!60 = !DILocation(line: 33, column: 9, scope: !56)
!61 = !DILocation(line: 33, column: 14, scope: !56)
!62 = !DILocation(line: 33, column: 17, scope: !56)
!63 = !DILocation(line: 34, column: 5, scope: !56)
!64 = !DILocation(line: 32, column: 28, scope: !51)
!65 = !DILocation(line: 32, column: 5, scope: !51)
!66 = distinct !{!66, !54, !67}
!67 = !DILocation(line: 34, column: 5, scope: !47)
!68 = !DILocalVariable(name: "i", scope: !69, file: !10, line: 37, type: !7)
!69 = distinct !DILexicalBlock(scope: !15, file: !10, line: 37, column: 5)
!70 = !DILocation(line: 37, column: 14, scope: !69)
!71 = !DILocation(line: 37, column: 10, scope: !69)
!72 = !DILocation(line: 37, column: 21, scope: !73)
!73 = distinct !DILexicalBlock(scope: !69, file: !10, line: 37, column: 5)
!74 = !DILocation(line: 37, column: 25, scope: !73)
!75 = !DILocation(line: 37, column: 27, scope: !73)
!76 = !DILocation(line: 37, column: 23, scope: !73)
!77 = !DILocation(line: 37, column: 5, scope: !69)
!78 = !DILocalVariable(name: "min_idx", scope: !79, file: !10, line: 38, type: !7)
!79 = distinct !DILexicalBlock(scope: !73, file: !10, line: 37, column: 37)
!80 = !DILocation(line: 38, column: 13, scope: !79)
!81 = !DILocation(line: 38, column: 23, scope: !79)
!82 = !DILocalVariable(name: "j", scope: !83, file: !10, line: 39, type: !7)
!83 = distinct !DILexicalBlock(scope: !79, file: !10, line: 39, column: 9)
!84 = !DILocation(line: 39, column: 18, scope: !83)
!85 = !DILocation(line: 39, column: 22, scope: !83)
!86 = !DILocation(line: 39, column: 24, scope: !83)
!87 = !DILocation(line: 39, column: 14, scope: !83)
!88 = !DILocation(line: 39, column: 29, scope: !89)
!89 = distinct !DILexicalBlock(scope: !83, file: !10, line: 39, column: 9)
!90 = !DILocation(line: 39, column: 33, scope: !89)
!91 = !DILocation(line: 39, column: 31, scope: !89)
!92 = !DILocation(line: 39, column: 9, scope: !83)
!93 = !DILocation(line: 40, column: 17, scope: !94)
!94 = distinct !DILexicalBlock(scope: !95, file: !10, line: 40, column: 17)
!95 = distinct !DILexicalBlock(scope: !89, file: !10, line: 39, column: 41)
!96 = !DILocation(line: 40, column: 22, scope: !94)
!97 = !DILocation(line: 40, column: 27, scope: !94)
!98 = !DILocation(line: 40, column: 32, scope: !94)
!99 = !DILocation(line: 40, column: 25, scope: !94)
!100 = !DILocation(line: 40, column: 17, scope: !95)
!101 = !DILocation(line: 41, column: 27, scope: !102)
!102 = distinct !DILexicalBlock(scope: !94, file: !10, line: 40, column: 42)
!103 = !DILocation(line: 41, column: 25, scope: !102)
!104 = !DILocation(line: 42, column: 13, scope: !102)
!105 = !DILocation(line: 43, column: 9, scope: !95)
!106 = !DILocation(line: 39, column: 36, scope: !89)
!107 = !DILocation(line: 39, column: 9, scope: !89)
!108 = distinct !{!108, !92, !109}
!109 = !DILocation(line: 43, column: 9, scope: !83)
!110 = !DILocation(line: 44, column: 13, scope: !111)
!111 = distinct !DILexicalBlock(scope: !79, file: !10, line: 44, column: 13)
!112 = !DILocation(line: 44, column: 24, scope: !111)
!113 = !DILocation(line: 44, column: 21, scope: !111)
!114 = !DILocation(line: 44, column: 13, scope: !79)
!115 = !DILocalVariable(name: "temp", scope: !116, file: !10, line: 45, type: !7)
!116 = distinct !DILexicalBlock(scope: !111, file: !10, line: 44, column: 27)
!117 = !DILocation(line: 45, column: 17, scope: !116)
!118 = !DILocation(line: 45, column: 24, scope: !116)
!119 = !DILocation(line: 45, column: 29, scope: !116)
!120 = !DILocation(line: 46, column: 23, scope: !116)
!121 = !DILocation(line: 46, column: 28, scope: !116)
!122 = !DILocation(line: 46, column: 13, scope: !116)
!123 = !DILocation(line: 46, column: 18, scope: !116)
!124 = !DILocation(line: 46, column: 21, scope: !116)
!125 = !DILocation(line: 47, column: 29, scope: !116)
!126 = !DILocation(line: 47, column: 13, scope: !116)
!127 = !DILocation(line: 47, column: 18, scope: !116)
!128 = !DILocation(line: 47, column: 27, scope: !116)
!129 = !DILocation(line: 48, column: 9, scope: !116)
!130 = !DILocation(line: 49, column: 5, scope: !79)
!131 = !DILocation(line: 37, column: 32, scope: !73)
!132 = !DILocation(line: 37, column: 5, scope: !73)
!133 = distinct !{!133, !77, !134}
!134 = !DILocation(line: 49, column: 5, scope: !69)
!135 = !DILocation(line: 51, column: 14, scope: !15)
!136 = !DILocation(line: 51, column: 12, scope: !15)
!137 = !DILocation(line: 53, column: 10, scope: !15)
!138 = !DILocation(line: 53, column: 5, scope: !15)
!139 = !DILocation(line: 55, column: 5, scope: !15)
!140 = !DILocation(line: 56, column: 5, scope: !15)
!141 = !DILocation(line: 57, column: 1, scope: !15)
!142 = !DILocalVariable(name: "j", scope: !143, file: !10, line: 39, type: !7)
!143 = distinct !DILexicalBlock(scope: !144, file: !10, line: 39, column: 9)
!144 = distinct !DILexicalBlock(scope: !145, file: !10, line: 37, column: 37)
!145 = distinct !DILexicalBlock(scope: !146, file: !10, line: 37, column: 5)
!146 = distinct !DILexicalBlock(scope: !147, file: !10, line: 37, column: 5)
!147 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !148, retainedNodes: !4)
!148 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !149, splitDebugInlining: false, nameTableKind: None)
!149 = !{!150}
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(name: "result", scope: !148, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)

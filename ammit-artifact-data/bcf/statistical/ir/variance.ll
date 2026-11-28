; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %values = alloca i32*, align 8
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  %val = alloca i32, align 4
  %mean = alloca i32, align 4
  %squared_diff_sum = alloca i32, align 4
  %i9 = alloca i32, align 4
  %diff = alloca i32, align 4
  %variance = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  %cmp = icmp sle i32 %0, 1, !dbg !26
  br i1 %cmp, label %if.then, label %if.end, !dbg !27

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !28
  br label %return, !dbg !28

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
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
  %9 = load i32, i32* %argc.addr, align 4, !dbg !32
  %sub = sub nsw i32 %9, 1, !dbg !33
  store i32 %sub, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %values, metadata !34, metadata !DIExpression()), !dbg !35
  %10 = load i32, i32* %n, align 4, !dbg !36
  %conv = sext i32 %10 to i64, !dbg !36
  %mul = mul i64 %conv, 4, !dbg !37
  %call = call i8* @malloc(i64 %mul), !dbg !38
  %11 = bitcast i8* %call to i32*, !dbg !39
  store i32* %11, i32** %values, align 8, !dbg !35
  %12 = load i32*, i32** %values, align 8, !dbg !40
  %tobool = icmp ne i32* %12, null, !dbg !40
  %13 = load i32, i32* @x
  %14 = load i32, i32* @y
  %15 = sub i32 %13, 1
  %16 = mul i32 %13, %15
  %17 = urem i32 %16, 2
  %18 = icmp eq i32 %17, 0
  %19 = icmp slt i32 %14, 10
  %20 = or i1 %18, %19
  br i1 %20, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !42

if.then1:                                         ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !43
  br label %return, !dbg !43

if.end2:                                          ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !45, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %sum, align 4, !dbg !46
  call void @llvm.dbg.declare(metadata i32* %i, metadata !47, metadata !DIExpression()), !dbg !49
  store i32 0, i32* %i, align 4, !dbg !49
  br label %for.cond, !dbg !50

for.cond:                                         ; preds = %originalBBpart291, %if.end2
  %21 = load i32, i32* @x
  %22 = load i32, i32* @y
  %23 = sub i32 %21, 1
  %24 = mul i32 %21, %23
  %25 = urem i32 %24, 2
  %26 = icmp eq i32 %25, 0
  %27 = icmp slt i32 %22, 10
  %28 = or i1 %26, %27
  br i1 %28, label %originalBB55, label %originalBB55alteredBB

originalBB55:                                     ; preds = %for.cond, %originalBB55alteredBB
  %29 = load i32, i32* %i, align 4, !dbg !51
  %30 = load i32, i32* %n, align 4, !dbg !53
  %cmp3 = icmp slt i32 %29, %30, !dbg !54
  %31 = load i32, i32* @x
  %32 = load i32, i32* @y
  %33 = sub i32 %31, 1
  %34 = mul i32 %31, %33
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %32, 10
  %38 = or i1 %36, %37
  br i1 %38, label %originalBBpart257, label %originalBB55alteredBB

originalBBpart257:                                ; preds = %originalBB55
  br i1 %cmp3, label %for.body, label %for.end, !dbg !55

for.body:                                         ; preds = %originalBBpart257
  call void @llvm.dbg.declare(metadata i32* %val, metadata !56, metadata !DIExpression()), !dbg !58
  %39 = load i32, i32* @x
  %40 = load i32, i32* @y
  %41 = sub i32 %39, 1
  %42 = mul i32 %39, %41
  %43 = urem i32 %42, 2
  %44 = icmp eq i32 %43, 0
  %45 = icmp slt i32 %40, 10
  %46 = or i1 %44, %45
  br i1 %46, label %originalBB59, label %originalBB59alteredBB

originalBB59:                                     ; preds = %for.body, %originalBB59alteredBB
  %47 = load i8**, i8*** %argv.addr, align 8, !dbg !59
  %48 = load i32, i32* %i, align 4, !dbg !60
  %add = add nsw i32 %48, 1, !dbg !61
  %idxprom = sext i32 %add to i64, !dbg !59
  %arrayidx = getelementptr inbounds i8*, i8** %47, i64 %idxprom, !dbg !59
  %49 = load i8*, i8** %arrayidx, align 8, !dbg !59
  %call5 = call i32 @atoi(i8* %49), !dbg !62
  store i32 %call5, i32* %val, align 4, !dbg !58
  %50 = load i32, i32* %val, align 4, !dbg !63
  %51 = load i32*, i32** %values, align 8, !dbg !64
  %52 = load i32, i32* %i, align 4, !dbg !65
  %idxprom6 = sext i32 %52 to i64, !dbg !64
  %arrayidx7 = getelementptr inbounds i32, i32* %51, i64 %idxprom6, !dbg !64
  store i32 %50, i32* %arrayidx7, align 4, !dbg !66
  %53 = load i32, i32* %val, align 4, !dbg !67
  %54 = load i32, i32* %sum, align 4, !dbg !68
  %add8 = add nsw i32 %54, %53, !dbg !68
  store i32 %add8, i32* %sum, align 4, !dbg !68
  %55 = load i32, i32* @x
  %56 = load i32, i32* @y
  %57 = sub i32 %55, 1
  %58 = mul i32 %55, %57
  %59 = urem i32 %58, 2
  %60 = icmp eq i32 %59, 0
  %61 = icmp slt i32 %56, 10
  %62 = or i1 %60, %61
  br i1 %62, label %originalBBpart275, label %originalBB59alteredBB

originalBBpart275:                                ; preds = %originalBB59
  br label %for.inc, !dbg !69

for.inc:                                          ; preds = %originalBBpart275
  %63 = load i32, i32* @x
  %64 = load i32, i32* @y
  %65 = sub i32 %63, 1
  %66 = mul i32 %63, %65
  %67 = urem i32 %66, 2
  %68 = icmp eq i32 %67, 0
  %69 = icmp slt i32 %64, 10
  %70 = or i1 %68, %69
  br i1 %70, label %originalBB77, label %originalBB77alteredBB

originalBB77:                                     ; preds = %for.inc, %originalBB77alteredBB
  %71 = load i32, i32* %i, align 4, !dbg !70
  %inc = add nsw i32 %71, 1, !dbg !70
  store i32 %inc, i32* %i, align 4, !dbg !70
  %72 = load i32, i32* @x
  %73 = load i32, i32* @y
  %74 = sub i32 %72, 1
  %75 = mul i32 %72, %74
  %76 = urem i32 %75, 2
  %77 = icmp eq i32 %76, 0
  %78 = icmp slt i32 %73, 10
  %79 = or i1 %77, %78
  br i1 %79, label %originalBBpart291, label %originalBB77alteredBB

originalBBpart291:                                ; preds = %originalBB77
  br label %for.cond, !dbg !71, !llvm.loop !72

for.end:                                          ; preds = %originalBBpart257
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !74, metadata !DIExpression()), !dbg !75
  %80 = load i32, i32* %sum, align 4, !dbg !76
  %81 = load i32, i32* %n, align 4, !dbg !77
  %div = sdiv i32 %80, %81, !dbg !78
  store i32 %div, i32* %mean, align 4, !dbg !75
  call void @llvm.dbg.declare(metadata i32* %squared_diff_sum, metadata !79, metadata !DIExpression()), !dbg !80
  store i32 0, i32* %squared_diff_sum, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata i32* %i9, metadata !81, metadata !DIExpression()), !dbg !83
  store i32 0, i32* %i9, align 4, !dbg !83
  br label %for.cond10, !dbg !84

for.cond10:                                       ; preds = %for.inc19, %for.end
  %82 = load i32, i32* @x
  %83 = load i32, i32* @y
  %84 = sub i32 %82, 1
  %85 = mul i32 %82, %84
  %86 = urem i32 %85, 2
  %87 = icmp eq i32 %86, 0
  %88 = icmp slt i32 %83, 10
  %89 = or i1 %87, %88
  br i1 %89, label %originalBB93, label %originalBB93alteredBB

originalBB93:                                     ; preds = %for.cond10, %originalBB93alteredBB
  %90 = load i32, i32* %i9, align 4, !dbg !85
  %91 = load i32, i32* %n, align 4, !dbg !87
  %cmp11 = icmp slt i32 %90, %91, !dbg !88
  %92 = load i32, i32* @x
  %93 = load i32, i32* @y
  %94 = sub i32 %92, 1
  %95 = mul i32 %92, %94
  %96 = urem i32 %95, 2
  %97 = icmp eq i32 %96, 0
  %98 = icmp slt i32 %93, 10
  %99 = or i1 %97, %98
  br i1 %99, label %originalBBpart295, label %originalBB93alteredBB

originalBBpart295:                                ; preds = %originalBB93
  br i1 %cmp11, label %for.body13, label %for.end21, !dbg !89

for.body13:                                       ; preds = %originalBBpart295
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !90, metadata !DIExpression()), !dbg !92
  %100 = load i32, i32* @x
  %101 = load i32, i32* @y
  %102 = sub i32 %100, 1
  %103 = mul i32 %100, %102
  %104 = urem i32 %103, 2
  %105 = icmp eq i32 %104, 0
  %106 = icmp slt i32 %101, 10
  %107 = or i1 %105, %106
  br i1 %107, label %originalBB97, label %originalBB97alteredBB

originalBB97:                                     ; preds = %for.body13, %originalBB97alteredBB
  %108 = load i32*, i32** %values, align 8, !dbg !93
  %109 = load i32, i32* %i9, align 4, !dbg !94
  %idxprom14 = sext i32 %109 to i64, !dbg !93
  %arrayidx15 = getelementptr inbounds i32, i32* %108, i64 %idxprom14, !dbg !93
  %110 = load i32, i32* %arrayidx15, align 4, !dbg !93
  %111 = load i32, i32* %mean, align 4, !dbg !95
  %sub16 = sub nsw i32 %110, %111, !dbg !96
  store i32 %sub16, i32* %diff, align 4, !dbg !92
  %112 = load i32, i32* %diff, align 4, !dbg !97
  %113 = load i32, i32* %diff, align 4, !dbg !98
  %mul17 = mul nsw i32 %112, %113, !dbg !99
  %114 = load i32, i32* %squared_diff_sum, align 4, !dbg !100
  %add18 = add nsw i32 %114, %mul17, !dbg !100
  store i32 %add18, i32* %squared_diff_sum, align 4, !dbg !100
  %115 = load i32, i32* @x
  %116 = load i32, i32* @y
  %117 = sub i32 %115, 1
  %118 = mul i32 %115, %117
  %119 = urem i32 %118, 2
  %120 = icmp eq i32 %119, 0
  %121 = icmp slt i32 %116, 10
  %122 = or i1 %120, %121
  br i1 %122, label %originalBBpart2118, label %originalBB97alteredBB

originalBBpart2118:                               ; preds = %originalBB97
  br label %for.inc19, !dbg !101

for.inc19:                                        ; preds = %originalBBpart2118
  %123 = load i32, i32* %i9, align 4, !dbg !102
  %inc20 = add nsw i32 %123, 1, !dbg !102
  store i32 %inc20, i32* %i9, align 4, !dbg !102
  br label %for.cond10, !dbg !103, !llvm.loop !104

for.end21:                                        ; preds = %originalBBpart295
  call void @llvm.dbg.declare(metadata i32* %variance, metadata !106, metadata !DIExpression()), !dbg !107
  %124 = load i32, i32* @x
  %125 = load i32, i32* @y
  %126 = sub i32 %124, 1
  %127 = mul i32 %124, %126
  %128 = urem i32 %127, 2
  %129 = icmp eq i32 %128, 0
  %130 = icmp slt i32 %125, 10
  %131 = or i1 %129, %130
  br i1 %131, label %originalBB120, label %originalBB120alteredBB

originalBB120:                                    ; preds = %for.end21, %originalBB120alteredBB
  %132 = load i32, i32* %squared_diff_sum, align 4, !dbg !108
  %133 = load i32, i32* %n, align 4, !dbg !109
  %div22 = sdiv i32 %132, %133, !dbg !110
  store i32 %div22, i32* %variance, align 4, !dbg !107
  %134 = load i32, i32* %variance, align 4, !dbg !111
  store i32 %134, i32* @result, align 4, !dbg !112
  %135 = load i32*, i32** %values, align 8, !dbg !113
  %136 = bitcast i32* %135 to i8*, !dbg !113
  call void @free(i8* %136), !dbg !114
  %call23 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !115
  store i32 0, i32* %retval, align 4, !dbg !116
  %137 = load i32, i32* @x
  %138 = load i32, i32* @y
  %139 = sub i32 %137, 1
  %140 = mul i32 %137, %139
  %141 = urem i32 %140, 2
  %142 = icmp eq i32 %141, 0
  %143 = icmp slt i32 %138, 10
  %144 = or i1 %142, %143
  br i1 %144, label %originalBBpart2129, label %originalBB120alteredBB

originalBBpart2129:                               ; preds = %originalBB120
  br label %return, !dbg !116

return:                                           ; preds = %originalBBpart2129, %if.then1, %if.then
  %145 = load i32, i32* %retval, align 4, !dbg !117
  ret i32 %145, !dbg !117

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %146 = load i32, i32* %argc.addr, align 4, !dbg !32
  %_ = shl i32 %146, 1
  %_24 = sub i32 0, %146
  %gen = add i32 %_24, 1
  %_25 = sub i32 0, %146
  %gen26 = add i32 %_25, 1
  %_27 = shl i32 %146, 1
  %_28 = sub i32 0, %146
  %gen29 = add i32 %_28, 1
  %_30 = sub i32 0, %146
  %gen31 = add i32 %_30, 1
  %_32 = sub i32 0, %146
  %gen33 = add i32 %_32, 1
  %_34 = shl i32 %146, 1
  %_35 = sub i32 0, %146
  %gen36 = add i32 %_35, 1
  %subalteredBB = sub nsw i32 %146, 1, !dbg !33
  store i32 %subalteredBB, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !118, metadata !DIExpression()), !dbg !35
  %147 = load i32, i32* %n, align 4, !dbg !36
  %convalteredBB = sext i32 %147 to i64, !dbg !36
  %_37 = sub i64 %convalteredBB, 4
  %gen38 = mul i64 %_37, 4
  %_39 = sub i64 0, %convalteredBB
  %gen40 = add i64 %_39, 4
  %_41 = sub i64 %convalteredBB, 4
  %gen42 = mul i64 %_41, 4
  %_43 = shl i64 %convalteredBB, 4
  %_44 = sub i64 %convalteredBB, 4
  %gen45 = mul i64 %_44, 4
  %_46 = sub i64 0, %convalteredBB
  %gen47 = add i64 %_46, 4
  %_48 = sub i64 %convalteredBB, 4
  %gen49 = mul i64 %_48, 4
  %_50 = sub i64 0, %convalteredBB
  %gen51 = add i64 %_50, 4
  %_52 = shl i64 %convalteredBB, 4
  %_53 = sub i64 0, %convalteredBB
  %gen54 = add i64 %_53, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !37
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !38
  %148 = bitcast i8* %callalteredBB to i32*, !dbg !39
  store i32* %148, i32** %values, align 8, !dbg !35
  %149 = load i32*, i32** %values, align 8, !dbg !40
  %toboolalteredBB = icmp ne i32* %149, null, !dbg !40
  br label %originalBB

originalBB55alteredBB:                            ; preds = %originalBB55, %for.cond
  %150 = load i32, i32* %i, align 4, !dbg !51
  %151 = load i32, i32* %n, align 4, !dbg !53
  %cmp3alteredBB = icmp slt i32 %150, %151, !dbg !54
  br label %originalBB55

originalBB59alteredBB:                            ; preds = %originalBB59, %for.body
  %152 = load i8**, i8*** %argv.addr, align 8, !dbg !59
  %153 = load i32, i32* %i, align 4, !dbg !60
  %_60 = shl i32 %153, 1
  %_61 = sub i32 0, %153
  %gen62 = add i32 %_61, 1
  %_63 = shl i32 %153, 1
  %addalteredBB = add nsw i32 %153, 1, !dbg !61
  %idxpromalteredBB = sext i32 %addalteredBB to i64, !dbg !59
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %152, i64 %idxpromalteredBB, !dbg !59
  %154 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !59
  %call5alteredBB = call i32 @atoi(i8* %154), !dbg !62
  store i32 %call5alteredBB, i32* %val, align 4, !dbg !58
  %155 = load i32, i32* %val, align 4, !dbg !63
  %156 = load i32*, i32** %values, align 8, !dbg !64
  %157 = load i32, i32* %i, align 4, !dbg !65
  %idxprom6alteredBB = sext i32 %157 to i64, !dbg !64
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %156, i64 %idxprom6alteredBB, !dbg !64
  store i32 %155, i32* %arrayidx7alteredBB, align 4, !dbg !66
  %158 = load i32, i32* %val, align 4, !dbg !67
  %159 = load i32, i32* %sum, align 4, !dbg !68
  %_64 = sub i32 0, %159
  %gen65 = add i32 %_64, %158
  %_66 = shl i32 %159, %158
  %_67 = sub i32 %159, %158
  %gen68 = mul i32 %_67, %158
  %_69 = shl i32 %159, %158
  %_70 = sub i32 %159, %158
  %gen71 = mul i32 %_70, %158
  %_72 = sub i32 0, %159
  %gen73 = add i32 %_72, %158
  %add8alteredBB = add nsw i32 %159, %158, !dbg !68
  store i32 %add8alteredBB, i32* %sum, align 4, !dbg !68
  br label %originalBB59

originalBB77alteredBB:                            ; preds = %originalBB77, %for.inc
  %160 = load i32, i32* %i, align 4, !dbg !70
  %_78 = sub i32 0, %160
  %gen79 = add i32 %_78, 1
  %_80 = shl i32 %160, 1
  %_81 = sub i32 %160, 1
  %gen82 = mul i32 %_81, 1
  %_83 = sub i32 0, %160
  %gen84 = add i32 %_83, 1
  %_85 = sub i32 %160, 1
  %gen86 = mul i32 %_85, 1
  %_87 = shl i32 %160, 1
  %_88 = sub i32 %160, 1
  %gen89 = mul i32 %_88, 1
  %incalteredBB = add nsw i32 %160, 1, !dbg !70
  store i32 %incalteredBB, i32* %i, align 4, !dbg !70
  br label %originalBB77

originalBB93alteredBB:                            ; preds = %originalBB93, %for.cond10
  %161 = load i32, i32* %i9, align 4, !dbg !85
  %162 = load i32, i32* %n, align 4, !dbg !87
  %cmp11alteredBB = icmp slt i32 %161, %162, !dbg !88
  br label %originalBB93

originalBB97alteredBB:                            ; preds = %originalBB97, %for.body13
  %163 = load i32*, i32** %values, align 8, !dbg !93
  %164 = load i32, i32* %i9, align 4, !dbg !94
  %idxprom14alteredBB = sext i32 %164 to i64, !dbg !93
  %arrayidx15alteredBB = getelementptr inbounds i32, i32* %163, i64 %idxprom14alteredBB, !dbg !93
  %165 = load i32, i32* %arrayidx15alteredBB, align 4, !dbg !93
  %166 = load i32, i32* %mean, align 4, !dbg !95
  %_98 = sub i32 %165, %166
  %gen99 = mul i32 %_98, %166
  %_100 = shl i32 %165, %166
  %sub16alteredBB = sub nsw i32 %165, %166, !dbg !96
  store i32 %sub16alteredBB, i32* %diff, align 4, !dbg !92
  %167 = load i32, i32* %diff, align 4, !dbg !97
  %168 = load i32, i32* %diff, align 4, !dbg !98
  %_101 = shl i32 %167, %168
  %_102 = sub i32 0, %167
  %gen103 = add i32 %_102, %168
  %_104 = shl i32 %167, %168
  %_105 = shl i32 %167, %168
  %_106 = sub i32 %167, %168
  %gen107 = mul i32 %_106, %168
  %mul17alteredBB = mul nsw i32 %167, %168, !dbg !99
  %169 = load i32, i32* %squared_diff_sum, align 4, !dbg !100
  %_108 = shl i32 %169, %mul17alteredBB
  %_109 = shl i32 %169, %mul17alteredBB
  %_110 = shl i32 %169, %mul17alteredBB
  %_111 = sub i32 %169, %mul17alteredBB
  %gen112 = mul i32 %_111, %mul17alteredBB
  %_113 = sub i32 0, %169
  %gen114 = add i32 %_113, %mul17alteredBB
  %_115 = sub i32 %169, %mul17alteredBB
  %gen116 = mul i32 %_115, %mul17alteredBB
  %add18alteredBB = add nsw i32 %169, %mul17alteredBB, !dbg !100
  store i32 %add18alteredBB, i32* %squared_diff_sum, align 4, !dbg !100
  br label %originalBB97

originalBB120alteredBB:                           ; preds = %originalBB120, %for.end21
  %170 = load i32, i32* %squared_diff_sum, align 4, !dbg !108
  %171 = load i32, i32* %n, align 4, !dbg !109
  %_121 = shl i32 %170, %171
  %_122 = sub i32 0, %170
  %gen123 = add i32 %_122, %171
  %_124 = sub i32 0, %170
  %gen125 = add i32 %_124, %171
  %_126 = sub i32 0, %170
  %gen127 = add i32 %_126, %171
  %div22alteredBB = sdiv i32 %170, %171, !dbg !110
  store i32 %div22alteredBB, i32* %variance, align 4, !dbg !107
  %172 = load i32, i32* %variance, align 4, !dbg !111
  store i32 %172, i32* @result, align 4, !dbg !112
  %173 = load i32*, i32** %values, align 8, !dbg !113
  %174 = bitcast i32* %173 to i8*, !dbg !113
  call void @free(i8* %174), !dbg !114
  %call23alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !115
  store i32 0, i32* %retval, align 4, !dbg !116
  br label %originalBB120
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
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/variance.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 24, type: !7)
!21 = !DILocation(line: 24, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 24, type: !17)
!23 = !DILocation(line: 24, column: 26, scope: !14)
!24 = !DILocation(line: 25, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 25, column: 9)
!26 = !DILocation(line: 25, column: 14, scope: !25)
!27 = !DILocation(line: 25, column: 9, scope: !14)
!28 = !DILocation(line: 26, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !25, file: !9, line: 25, column: 20)
!30 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 29, type: !7)
!31 = !DILocation(line: 29, column: 9, scope: !14)
!32 = !DILocation(line: 29, column: 13, scope: !14)
!33 = !DILocation(line: 29, column: 18, scope: !14)
!34 = !DILocalVariable(name: "values", scope: !14, file: !9, line: 30, type: !6)
!35 = !DILocation(line: 30, column: 10, scope: !14)
!36 = !DILocation(line: 30, column: 33, scope: !14)
!37 = !DILocation(line: 30, column: 35, scope: !14)
!38 = !DILocation(line: 30, column: 26, scope: !14)
!39 = !DILocation(line: 30, column: 19, scope: !14)
!40 = !DILocation(line: 31, column: 10, scope: !41)
!41 = distinct !DILexicalBlock(scope: !14, file: !9, line: 31, column: 9)
!42 = !DILocation(line: 31, column: 9, scope: !14)
!43 = !DILocation(line: 32, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !41, file: !9, line: 31, column: 18)
!45 = !DILocalVariable(name: "sum", scope: !14, file: !9, line: 35, type: !7)
!46 = !DILocation(line: 35, column: 9, scope: !14)
!47 = !DILocalVariable(name: "i", scope: !48, file: !9, line: 36, type: !7)
!48 = distinct !DILexicalBlock(scope: !14, file: !9, line: 36, column: 5)
!49 = !DILocation(line: 36, column: 14, scope: !48)
!50 = !DILocation(line: 36, column: 10, scope: !48)
!51 = !DILocation(line: 36, column: 21, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !9, line: 36, column: 5)
!53 = !DILocation(line: 36, column: 25, scope: !52)
!54 = !DILocation(line: 36, column: 23, scope: !52)
!55 = !DILocation(line: 36, column: 5, scope: !48)
!56 = !DILocalVariable(name: "val", scope: !57, file: !9, line: 37, type: !7)
!57 = distinct !DILexicalBlock(scope: !52, file: !9, line: 36, column: 33)
!58 = !DILocation(line: 37, column: 13, scope: !57)
!59 = !DILocation(line: 37, column: 24, scope: !57)
!60 = !DILocation(line: 37, column: 29, scope: !57)
!61 = !DILocation(line: 37, column: 31, scope: !57)
!62 = !DILocation(line: 37, column: 19, scope: !57)
!63 = !DILocation(line: 38, column: 21, scope: !57)
!64 = !DILocation(line: 38, column: 9, scope: !57)
!65 = !DILocation(line: 38, column: 16, scope: !57)
!66 = !DILocation(line: 38, column: 19, scope: !57)
!67 = !DILocation(line: 39, column: 16, scope: !57)
!68 = !DILocation(line: 39, column: 13, scope: !57)
!69 = !DILocation(line: 40, column: 5, scope: !57)
!70 = !DILocation(line: 36, column: 28, scope: !52)
!71 = !DILocation(line: 36, column: 5, scope: !52)
!72 = distinct !{!72, !55, !73}
!73 = !DILocation(line: 40, column: 5, scope: !48)
!74 = !DILocalVariable(name: "mean", scope: !14, file: !9, line: 42, type: !7)
!75 = !DILocation(line: 42, column: 9, scope: !14)
!76 = !DILocation(line: 42, column: 16, scope: !14)
!77 = !DILocation(line: 42, column: 22, scope: !14)
!78 = !DILocation(line: 42, column: 20, scope: !14)
!79 = !DILocalVariable(name: "squared_diff_sum", scope: !14, file: !9, line: 44, type: !7)
!80 = !DILocation(line: 44, column: 9, scope: !14)
!81 = !DILocalVariable(name: "i", scope: !82, file: !9, line: 45, type: !7)
!82 = distinct !DILexicalBlock(scope: !14, file: !9, line: 45, column: 5)
!83 = !DILocation(line: 45, column: 14, scope: !82)
!84 = !DILocation(line: 45, column: 10, scope: !82)
!85 = !DILocation(line: 45, column: 21, scope: !86)
!86 = distinct !DILexicalBlock(scope: !82, file: !9, line: 45, column: 5)
!87 = !DILocation(line: 45, column: 25, scope: !86)
!88 = !DILocation(line: 45, column: 23, scope: !86)
!89 = !DILocation(line: 45, column: 5, scope: !82)
!90 = !DILocalVariable(name: "diff", scope: !91, file: !9, line: 46, type: !7)
!91 = distinct !DILexicalBlock(scope: !86, file: !9, line: 45, column: 33)
!92 = !DILocation(line: 46, column: 13, scope: !91)
!93 = !DILocation(line: 46, column: 20, scope: !91)
!94 = !DILocation(line: 46, column: 27, scope: !91)
!95 = !DILocation(line: 46, column: 32, scope: !91)
!96 = !DILocation(line: 46, column: 30, scope: !91)
!97 = !DILocation(line: 47, column: 29, scope: !91)
!98 = !DILocation(line: 47, column: 36, scope: !91)
!99 = !DILocation(line: 47, column: 34, scope: !91)
!100 = !DILocation(line: 47, column: 26, scope: !91)
!101 = !DILocation(line: 48, column: 5, scope: !91)
!102 = !DILocation(line: 45, column: 28, scope: !86)
!103 = !DILocation(line: 45, column: 5, scope: !86)
!104 = distinct !{!104, !89, !105}
!105 = !DILocation(line: 48, column: 5, scope: !82)
!106 = !DILocalVariable(name: "variance", scope: !14, file: !9, line: 50, type: !7)
!107 = !DILocation(line: 50, column: 9, scope: !14)
!108 = !DILocation(line: 50, column: 20, scope: !14)
!109 = !DILocation(line: 50, column: 39, scope: !14)
!110 = !DILocation(line: 50, column: 37, scope: !14)
!111 = !DILocation(line: 52, column: 14, scope: !14)
!112 = !DILocation(line: 52, column: 12, scope: !14)
!113 = !DILocation(line: 54, column: 10, scope: !14)
!114 = !DILocation(line: 54, column: 5, scope: !14)
!115 = !DILocation(line: 56, column: 5, scope: !14)
!116 = !DILocation(line: 58, column: 5, scope: !14)
!117 = !DILocation(line: 59, column: 1, scope: !14)
!118 = !DILocalVariable(name: "values", scope: !119, file: !9, line: 30, type: !6)
!119 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !120, retainedNodes: !4)
!120 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !121, splitDebugInlining: false, nameTableKind: None)
!121 = !{!122}
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(name: "result", scope: !120, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)

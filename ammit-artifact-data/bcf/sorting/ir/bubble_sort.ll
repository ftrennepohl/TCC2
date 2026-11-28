; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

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
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  %swapped = alloca i32, align 4
  %i8 = alloca i32, align 4
  %tmp = alloca i32, align 4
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
  store i32 1, i32* %retval, align 4, !dbg !29
  br label %return, !dbg !29

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %n, metadata !31, metadata !DIExpression()), !dbg !32
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB41, label %originalBB41alteredBB

originalBB41:                                     ; preds = %if.end, %originalBB41alteredBB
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
  br i1 %36, label %originalBBpart260, label %originalBB41alteredBB

originalBBpart260:                                ; preds = %originalBB41
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !44

if.then1:                                         ; preds = %originalBBpart260
  store i32 1, i32* %retval, align 4, !dbg !45
  br label %return, !dbg !45

if.end2:                                          ; preds = %originalBBpart260
  call void @llvm.dbg.declare(metadata i32* %i, metadata !46, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %i, align 4, !dbg !48
  br label %for.cond, !dbg !49

for.cond:                                         ; preds = %for.inc, %if.end2
  %37 = load i32, i32* %i, align 4, !dbg !50
  %38 = load i32, i32* %n, align 4, !dbg !52
  %cmp3 = icmp slt i32 %37, %38, !dbg !53
  br i1 %cmp3, label %for.body, label %for.end, !dbg !54

for.body:                                         ; preds = %for.cond
  %39 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %40 = load i32, i32* %i, align 4, !dbg !57
  %add = add nsw i32 %40, 1, !dbg !58
  %idxprom = sext i32 %add to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %39, i64 %idxprom, !dbg !55
  %41 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %41), !dbg !59
  %42 = load i32*, i32** %data, align 8, !dbg !60
  %43 = load i32, i32* %i, align 4, !dbg !61
  %idxprom6 = sext i32 %43 to i64, !dbg !60
  %arrayidx7 = getelementptr inbounds i32, i32* %42, i64 %idxprom6, !dbg !60
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !62
  br label %for.inc, !dbg !63

for.inc:                                          ; preds = %for.body
  %44 = load i32, i32* %i, align 4, !dbg !64
  %inc = add nsw i32 %44, 1, !dbg !64
  store i32 %inc, i32* %i, align 4, !dbg !64
  br label %for.cond, !dbg !65, !llvm.loop !66

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %swapped, metadata !68, metadata !DIExpression()), !dbg !69
  %45 = load i32, i32* @x
  %46 = load i32, i32* @y
  %47 = sub i32 %45, 1
  %48 = mul i32 %45, %47
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %46, 10
  %52 = or i1 %50, %51
  br i1 %52, label %originalBB62, label %originalBB62alteredBB

originalBB62:                                     ; preds = %for.end, %originalBB62alteredBB
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = sub i32 %53, 1
  %56 = mul i32 %53, %55
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %54, 10
  %60 = or i1 %58, %59
  br i1 %60, label %originalBBpart264, label %originalBB62alteredBB

originalBBpart264:                                ; preds = %originalBB62
  br label %do.body, !dbg !70

do.body:                                          ; preds = %originalBBpart276, %originalBBpart264
  store i32 0, i32* %swapped, align 4, !dbg !71
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !73, metadata !DIExpression()), !dbg !75
  store i32 0, i32* %i8, align 4, !dbg !75
  br label %for.cond9, !dbg !76

for.cond9:                                        ; preds = %for.inc33, %do.body
  %61 = load i32, i32* %i8, align 4, !dbg !77
  %62 = load i32, i32* %n, align 4, !dbg !79
  %sub10 = sub nsw i32 %62, 1, !dbg !80
  %cmp11 = icmp slt i32 %61, %sub10, !dbg !81
  br i1 %cmp11, label %for.body13, label %for.end35, !dbg !82

for.body13:                                       ; preds = %for.cond9
  %63 = load i32*, i32** %data, align 8, !dbg !83
  %64 = load i32, i32* %i8, align 4, !dbg !86
  %idxprom14 = sext i32 %64 to i64, !dbg !83
  %arrayidx15 = getelementptr inbounds i32, i32* %63, i64 %idxprom14, !dbg !83
  %65 = load i32, i32* %arrayidx15, align 4, !dbg !83
  %66 = load i32*, i32** %data, align 8, !dbg !87
  %67 = load i32, i32* %i8, align 4, !dbg !88
  %add16 = add nsw i32 %67, 1, !dbg !89
  %idxprom17 = sext i32 %add16 to i64, !dbg !87
  %arrayidx18 = getelementptr inbounds i32, i32* %66, i64 %idxprom17, !dbg !87
  %68 = load i32, i32* %arrayidx18, align 4, !dbg !87
  %cmp19 = icmp sgt i32 %65, %68, !dbg !90
  br i1 %cmp19, label %if.then21, label %if.end32, !dbg !91

if.then21:                                        ; preds = %for.body13
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !92, metadata !DIExpression()), !dbg !94
  %69 = load i32*, i32** %data, align 8, !dbg !95
  %70 = load i32, i32* %i8, align 4, !dbg !96
  %idxprom22 = sext i32 %70 to i64, !dbg !95
  %arrayidx23 = getelementptr inbounds i32, i32* %69, i64 %idxprom22, !dbg !95
  %71 = load i32, i32* %arrayidx23, align 4, !dbg !95
  store i32 %71, i32* %tmp, align 4, !dbg !94
  %72 = load i32*, i32** %data, align 8, !dbg !97
  %73 = load i32, i32* %i8, align 4, !dbg !98
  %add24 = add nsw i32 %73, 1, !dbg !99
  %idxprom25 = sext i32 %add24 to i64, !dbg !97
  %arrayidx26 = getelementptr inbounds i32, i32* %72, i64 %idxprom25, !dbg !97
  %74 = load i32, i32* %arrayidx26, align 4, !dbg !97
  %75 = load i32*, i32** %data, align 8, !dbg !100
  %76 = load i32, i32* %i8, align 4, !dbg !101
  %idxprom27 = sext i32 %76 to i64, !dbg !100
  %arrayidx28 = getelementptr inbounds i32, i32* %75, i64 %idxprom27, !dbg !100
  store i32 %74, i32* %arrayidx28, align 4, !dbg !102
  %77 = load i32, i32* %tmp, align 4, !dbg !103
  %78 = load i32*, i32** %data, align 8, !dbg !104
  %79 = load i32, i32* %i8, align 4, !dbg !105
  %add29 = add nsw i32 %79, 1, !dbg !106
  %idxprom30 = sext i32 %add29 to i64, !dbg !104
  %arrayidx31 = getelementptr inbounds i32, i32* %78, i64 %idxprom30, !dbg !104
  store i32 %77, i32* %arrayidx31, align 4, !dbg !107
  store i32 1, i32* %swapped, align 4, !dbg !108
  br label %if.end32, !dbg !109

if.end32:                                         ; preds = %if.then21, %for.body13
  br label %for.inc33, !dbg !110

for.inc33:                                        ; preds = %if.end32
  %80 = load i32, i32* %i8, align 4, !dbg !111
  %inc34 = add nsw i32 %80, 1, !dbg !111
  store i32 %inc34, i32* %i8, align 4, !dbg !111
  br label %for.cond9, !dbg !112, !llvm.loop !113

for.end35:                                        ; preds = %for.cond9
  %81 = load i32, i32* %n, align 4, !dbg !115
  %dec = add nsw i32 %81, -1, !dbg !115
  store i32 %dec, i32* %n, align 4, !dbg !115
  br label %do.cond, !dbg !116

do.cond:                                          ; preds = %for.end35
  %82 = load i32, i32* @x
  %83 = load i32, i32* @y
  %84 = sub i32 %82, 1
  %85 = mul i32 %82, %84
  %86 = urem i32 %85, 2
  %87 = icmp eq i32 %86, 0
  %88 = icmp slt i32 %83, 10
  %89 = or i1 %87, %88
  br i1 %89, label %originalBB66, label %originalBB66alteredBB

originalBB66:                                     ; preds = %do.cond, %originalBB66alteredBB
  %90 = load i32, i32* %swapped, align 4, !dbg !117
  %tobool36 = icmp ne i32 %90, 0, !dbg !117
  %91 = load i32, i32* @x
  %92 = load i32, i32* @y
  %93 = sub i32 %91, 1
  %94 = mul i32 %91, %93
  %95 = urem i32 %94, 2
  %96 = icmp eq i32 %95, 0
  %97 = icmp slt i32 %92, 10
  %98 = or i1 %96, %97
  br i1 %98, label %originalBBpart268, label %originalBB66alteredBB

originalBBpart268:                                ; preds = %originalBB66
  br i1 %tobool36, label %land.rhs, label %land.end, !dbg !118

land.rhs:                                         ; preds = %originalBBpart268
  %99 = load i32, i32* @x
  %100 = load i32, i32* @y
  %101 = sub i32 %99, 1
  %102 = mul i32 %99, %101
  %103 = urem i32 %102, 2
  %104 = icmp eq i32 %103, 0
  %105 = icmp slt i32 %100, 10
  %106 = or i1 %104, %105
  br i1 %106, label %originalBB70, label %originalBB70alteredBB

originalBB70:                                     ; preds = %land.rhs, %originalBB70alteredBB
  %107 = load i32, i32* %n, align 4, !dbg !119
  %cmp37 = icmp sgt i32 %107, 1, !dbg !120
  %108 = load i32, i32* @x
  %109 = load i32, i32* @y
  %110 = sub i32 %108, 1
  %111 = mul i32 %108, %110
  %112 = urem i32 %111, 2
  %113 = icmp eq i32 %112, 0
  %114 = icmp slt i32 %109, 10
  %115 = or i1 %113, %114
  br i1 %115, label %originalBBpart272, label %originalBB70alteredBB

originalBBpart272:                                ; preds = %originalBB70
  br label %land.end

land.end:                                         ; preds = %originalBBpart272, %originalBBpart268
  %116 = phi i1 [ false, %originalBBpart268 ], [ %cmp37, %originalBBpart272 ], !dbg !121
  %117 = load i32, i32* @x
  %118 = load i32, i32* @y
  %119 = sub i32 %117, 1
  %120 = mul i32 %117, %119
  %121 = urem i32 %120, 2
  %122 = icmp eq i32 %121, 0
  %123 = icmp slt i32 %118, 10
  %124 = or i1 %122, %123
  br i1 %124, label %originalBB74, label %originalBB74alteredBB

originalBB74:                                     ; preds = %land.end, %originalBB74alteredBB
  %125 = load i32, i32* @x
  %126 = load i32, i32* @y
  %127 = sub i32 %125, 1
  %128 = mul i32 %125, %127
  %129 = urem i32 %128, 2
  %130 = icmp eq i32 %129, 0
  %131 = icmp slt i32 %126, 10
  %132 = or i1 %130, %131
  br i1 %132, label %originalBBpart276, label %originalBB74alteredBB

originalBBpart276:                                ; preds = %originalBB74
  br i1 %116, label %do.body, label %do.end, !dbg !116, !llvm.loop !122

do.end:                                           ; preds = %originalBBpart276
  %133 = load i32, i32* @x
  %134 = load i32, i32* @y
  %135 = sub i32 %133, 1
  %136 = mul i32 %133, %135
  %137 = urem i32 %136, 2
  %138 = icmp eq i32 %137, 0
  %139 = icmp slt i32 %134, 10
  %140 = or i1 %138, %139
  br i1 %140, label %originalBB78, label %originalBB78alteredBB

originalBB78:                                     ; preds = %do.end, %originalBB78alteredBB
  %141 = load i32*, i32** %data, align 8, !dbg !124
  %arrayidx39 = getelementptr inbounds i32, i32* %141, i64 0, !dbg !124
  %142 = load i32, i32* %arrayidx39, align 4, !dbg !124
  store i32 %142, i32* @result, align 4, !dbg !125
  %143 = load i32*, i32** %data, align 8, !dbg !126
  %144 = bitcast i32* %143 to i8*, !dbg !126
  call void @free(i8* %144), !dbg !127
  %call40 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !128
  store i32 0, i32* %retval, align 4, !dbg !129
  %145 = load i32, i32* @x
  %146 = load i32, i32* @y
  %147 = sub i32 %145, 1
  %148 = mul i32 %145, %147
  %149 = urem i32 %148, 2
  %150 = icmp eq i32 %149, 0
  %151 = icmp slt i32 %146, 10
  %152 = or i1 %150, %151
  br i1 %152, label %originalBBpart280, label %originalBB78alteredBB

originalBBpart280:                                ; preds = %originalBB78
  br label %return, !dbg !129

return:                                           ; preds = %originalBBpart280, %if.then1, %if.then
  %153 = load i32, i32* @x
  %154 = load i32, i32* @y
  %155 = sub i32 %153, 1
  %156 = mul i32 %153, %155
  %157 = urem i32 %156, 2
  %158 = icmp eq i32 %157, 0
  %159 = icmp slt i32 %154, 10
  %160 = or i1 %158, %159
  br i1 %160, label %originalBB82, label %originalBB82alteredBB

originalBB82:                                     ; preds = %return, %originalBB82alteredBB
  %161 = load i32, i32* %retval, align 4, !dbg !130
  %162 = load i32, i32* @x
  %163 = load i32, i32* @y
  %164 = sub i32 %162, 1
  %165 = mul i32 %162, %164
  %166 = urem i32 %165, 2
  %167 = icmp eq i32 %166, 0
  %168 = icmp slt i32 %163, 10
  %169 = or i1 %167, %168
  br i1 %169, label %originalBBpart284, label %originalBB82alteredBB

originalBBpart284:                                ; preds = %originalBB82
  ret i32 %161, !dbg !130

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %dataalteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  %swappedalteredBB = alloca i32, align 4
  %i8alteredBB = alloca i32, align 4
  %tmpalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !131, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !137, metadata !DIExpression()), !dbg !24
  %170 = load i32, i32* %argc.addralteredBB, align 4, !dbg !25
  %cmpalteredBB = icmp sle i32 %170, 1, !dbg !27
  br label %originalBB

originalBB41alteredBB:                            ; preds = %originalBB41, %if.end
  %171 = load i32, i32* %argc.addr, align 4, !dbg !33
  %_ = shl i32 %171, 1
  %_42 = sub i32 %171, 1
  %gen = mul i32 %_42, 1
  %_43 = sub i32 0, %171
  %gen44 = add i32 %_43, 1
  %_45 = sub i32 %171, 1
  %gen46 = mul i32 %_45, 1
  %subalteredBB = sub nsw i32 %171, 1, !dbg !34
  store i32 %subalteredBB, i32* %n, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata !4, metadata !138, metadata !DIExpression()), !dbg !36
  %172 = load i32, i32* %n, align 4, !dbg !37
  %convalteredBB = sext i32 %172 to i64, !dbg !38
  %_47 = sub i64 %convalteredBB, 4
  %gen48 = mul i64 %_47, 4
  %_49 = shl i64 %convalteredBB, 4
  %_50 = shl i64 %convalteredBB, 4
  %_51 = shl i64 %convalteredBB, 4
  %_52 = sub i64 %convalteredBB, 4
  %gen53 = mul i64 %_52, 4
  %_54 = sub i64 0, %convalteredBB
  %gen55 = add i64 %_54, 4
  %_56 = sub i64 0, %convalteredBB
  %gen57 = add i64 %_56, 4
  %_58 = shl i64 %convalteredBB, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !39
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !40
  %173 = bitcast i8* %callalteredBB to i32*, !dbg !41
  store i32* %173, i32** %data, align 8, !dbg !36
  %174 = load i32*, i32** %data, align 8, !dbg !42
  %toboolalteredBB = icmp ne i32* %174, null, !dbg !42
  br label %originalBB41

originalBB62alteredBB:                            ; preds = %originalBB62, %for.end
  br label %originalBB62

originalBB66alteredBB:                            ; preds = %originalBB66, %do.cond
  %175 = load i32, i32* %swapped, align 4, !dbg !117
  %tobool36alteredBB = icmp ne i32 %175, 0, !dbg !117
  br label %originalBB66

originalBB70alteredBB:                            ; preds = %originalBB70, %land.rhs
  %176 = load i32, i32* %n, align 4, !dbg !119
  %cmp37alteredBB = icmp sgt i32 %176, 1, !dbg !120
  br label %originalBB70

originalBB74alteredBB:                            ; preds = %originalBB74, %land.end
  br label %originalBB74

originalBB78alteredBB:                            ; preds = %originalBB78, %do.end
  %177 = load i32*, i32** %data, align 8, !dbg !124
  %arrayidx39alteredBB = getelementptr inbounds i32, i32* %177, i64 0, !dbg !124
  %178 = load i32, i32* %arrayidx39alteredBB, align 4, !dbg !124
  store i32 %178, i32* @result, align 4, !dbg !125
  %179 = load i32*, i32** %data, align 8, !dbg !126
  %180 = bitcast i32* %179 to i8*, !dbg !126
  call void @free(i8* %180), !dbg !127
  %call40alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !128
  store i32 0, i32* %retval, align 4, !dbg !129
  br label %originalBB78

originalBB82alteredBB:                            ; preds = %originalBB82, %return
  %181 = load i32, i32* %retval, align 4, !dbg !130
  br label %originalBB82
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bubble_sort.c", directory: "/CC-Artifact")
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
!35 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 30, type: !6)
!36 = !DILocation(line: 30, column: 10, scope: !15)
!37 = !DILocation(line: 30, column: 46, scope: !15)
!38 = !DILocation(line: 30, column: 31, scope: !15)
!39 = !DILocation(line: 30, column: 48, scope: !15)
!40 = !DILocation(line: 30, column: 24, scope: !15)
!41 = !DILocation(line: 30, column: 17, scope: !15)
!42 = !DILocation(line: 31, column: 10, scope: !43)
!43 = distinct !DILexicalBlock(scope: !15, file: !10, line: 31, column: 9)
!44 = !DILocation(line: 31, column: 9, scope: !15)
!45 = !DILocation(line: 31, column: 16, scope: !43)
!46 = !DILocalVariable(name: "i", scope: !47, file: !10, line: 34, type: !7)
!47 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 5)
!48 = !DILocation(line: 34, column: 14, scope: !47)
!49 = !DILocation(line: 34, column: 10, scope: !47)
!50 = !DILocation(line: 34, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !10, line: 34, column: 5)
!52 = !DILocation(line: 34, column: 25, scope: !51)
!53 = !DILocation(line: 34, column: 23, scope: !51)
!54 = !DILocation(line: 34, column: 5, scope: !47)
!55 = !DILocation(line: 35, column: 24, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !10, line: 34, column: 33)
!57 = !DILocation(line: 35, column: 29, scope: !56)
!58 = !DILocation(line: 35, column: 31, scope: !56)
!59 = !DILocation(line: 35, column: 19, scope: !56)
!60 = !DILocation(line: 35, column: 9, scope: !56)
!61 = !DILocation(line: 35, column: 14, scope: !56)
!62 = !DILocation(line: 35, column: 17, scope: !56)
!63 = !DILocation(line: 36, column: 5, scope: !56)
!64 = !DILocation(line: 34, column: 28, scope: !51)
!65 = !DILocation(line: 34, column: 5, scope: !51)
!66 = distinct !{!66, !54, !67}
!67 = !DILocation(line: 36, column: 5, scope: !47)
!68 = !DILocalVariable(name: "swapped", scope: !15, file: !10, line: 39, type: !7)
!69 = !DILocation(line: 39, column: 9, scope: !15)
!70 = !DILocation(line: 40, column: 5, scope: !15)
!71 = !DILocation(line: 41, column: 17, scope: !72)
!72 = distinct !DILexicalBlock(scope: !15, file: !10, line: 40, column: 8)
!73 = !DILocalVariable(name: "i", scope: !74, file: !10, line: 42, type: !7)
!74 = distinct !DILexicalBlock(scope: !72, file: !10, line: 42, column: 9)
!75 = !DILocation(line: 42, column: 18, scope: !74)
!76 = !DILocation(line: 42, column: 14, scope: !74)
!77 = !DILocation(line: 42, column: 25, scope: !78)
!78 = distinct !DILexicalBlock(scope: !74, file: !10, line: 42, column: 9)
!79 = !DILocation(line: 42, column: 29, scope: !78)
!80 = !DILocation(line: 42, column: 31, scope: !78)
!81 = !DILocation(line: 42, column: 27, scope: !78)
!82 = !DILocation(line: 42, column: 9, scope: !74)
!83 = !DILocation(line: 43, column: 17, scope: !84)
!84 = distinct !DILexicalBlock(scope: !85, file: !10, line: 43, column: 17)
!85 = distinct !DILexicalBlock(scope: !78, file: !10, line: 42, column: 41)
!86 = !DILocation(line: 43, column: 22, scope: !84)
!87 = !DILocation(line: 43, column: 27, scope: !84)
!88 = !DILocation(line: 43, column: 32, scope: !84)
!89 = !DILocation(line: 43, column: 34, scope: !84)
!90 = !DILocation(line: 43, column: 25, scope: !84)
!91 = !DILocation(line: 43, column: 17, scope: !85)
!92 = !DILocalVariable(name: "tmp", scope: !93, file: !10, line: 44, type: !7)
!93 = distinct !DILexicalBlock(scope: !84, file: !10, line: 43, column: 40)
!94 = !DILocation(line: 44, column: 21, scope: !93)
!95 = !DILocation(line: 44, column: 31, scope: !93)
!96 = !DILocation(line: 44, column: 36, scope: !93)
!97 = !DILocation(line: 45, column: 31, scope: !93)
!98 = !DILocation(line: 45, column: 36, scope: !93)
!99 = !DILocation(line: 45, column: 38, scope: !93)
!100 = !DILocation(line: 45, column: 17, scope: !93)
!101 = !DILocation(line: 45, column: 22, scope: !93)
!102 = !DILocation(line: 45, column: 29, scope: !93)
!103 = !DILocation(line: 46, column: 31, scope: !93)
!104 = !DILocation(line: 46, column: 17, scope: !93)
!105 = !DILocation(line: 46, column: 22, scope: !93)
!106 = !DILocation(line: 46, column: 24, scope: !93)
!107 = !DILocation(line: 46, column: 29, scope: !93)
!108 = !DILocation(line: 47, column: 25, scope: !93)
!109 = !DILocation(line: 48, column: 13, scope: !93)
!110 = !DILocation(line: 49, column: 9, scope: !85)
!111 = !DILocation(line: 42, column: 36, scope: !78)
!112 = !DILocation(line: 42, column: 9, scope: !78)
!113 = distinct !{!113, !82, !114}
!114 = !DILocation(line: 49, column: 9, scope: !74)
!115 = !DILocation(line: 52, column: 9, scope: !72)
!116 = !DILocation(line: 53, column: 5, scope: !72)
!117 = !DILocation(line: 53, column: 14, scope: !15)
!118 = !DILocation(line: 53, column: 22, scope: !15)
!119 = !DILocation(line: 53, column: 25, scope: !15)
!120 = !DILocation(line: 53, column: 27, scope: !15)
!121 = !DILocation(line: 0, scope: !15)
!122 = distinct !{!122, !70, !123}
!123 = !DILocation(line: 53, column: 30, scope: !15)
!124 = !DILocation(line: 56, column: 14, scope: !15)
!125 = !DILocation(line: 56, column: 12, scope: !15)
!126 = !DILocation(line: 58, column: 10, scope: !15)
!127 = !DILocation(line: 58, column: 5, scope: !15)
!128 = !DILocation(line: 60, column: 5, scope: !15)
!129 = !DILocation(line: 61, column: 5, scope: !15)
!130 = !DILocation(line: 62, column: 1, scope: !15)
!131 = !DILocalVariable(name: "argc", arg: 1, scope: !132, file: !10, line: 21, type: !7)
!132 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !133, retainedNodes: !4)
!133 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !134, splitDebugInlining: false, nameTableKind: None)
!134 = !{!135}
!135 = !DIGlobalVariableExpression(var: !136, expr: !DIExpression())
!136 = distinct !DIGlobalVariable(name: "result", scope: !133, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!137 = !DILocalVariable(name: "argv", arg: 2, scope: !132, file: !10, line: 21, type: !18)
!138 = !DILocalVariable(name: "data", scope: !139, file: !10, line: 30, type: !6)
!139 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !140, retainedNodes: !4)
!140 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !141, splitDebugInlining: false, nameTableKind: None)
!141 = !{!142}
!142 = !DIGlobalVariableExpression(var: !143, expr: !DIExpression())
!143 = distinct !DIGlobalVariable(name: "result", scope: !140, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)

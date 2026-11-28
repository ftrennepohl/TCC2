; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/min_difference.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_difference.c"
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
  %count = alloca i32, align 4
  %values = alloca i32*, align 8
  %i = alloca i32, align 4
  %min_diff = alloca i32, align 4
  %i18 = alloca i32, align 4
  %j = alloca i32, align 4
  %diff = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  %cmp = icmp sle i32 %0, 2, !dbg !26
  br i1 %cmp, label %if.then, label %if.end, !dbg !27

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !28
  br label %return, !dbg !28

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !30, metadata !DIExpression()), !dbg !31
  %1 = load i32, i32* %argc.addr, align 4, !dbg !32
  %sub = sub nsw i32 %1, 1, !dbg !33
  store i32 %sub, i32* %count, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %values, metadata !34, metadata !DIExpression()), !dbg !35
  %2 = load i32, i32* %count, align 4, !dbg !36
  %conv = sext i32 %2 to i64, !dbg !36
  %mul = mul i64 %conv, 4, !dbg !37
  %call = call i8* @malloc(i64 %mul), !dbg !38
  %3 = bitcast i8* %call to i32*, !dbg !39
  store i32* %3, i32** %values, align 8, !dbg !35
  %4 = load i32*, i32** %values, align 8, !dbg !40
  %tobool = icmp ne i32* %4, null, !dbg !40
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !42

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !43
  br label %return, !dbg !43

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !45, metadata !DIExpression()), !dbg !47
  %5 = load i32, i32* @x
  %6 = load i32, i32* @y
  %7 = sub i32 %5, 1
  %8 = mul i32 %5, %7
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %6, 10
  %12 = or i1 %10, %11
  br i1 %12, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end2, %originalBBalteredBB
  store i32 0, i32* %i, align 4, !dbg !47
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
  br label %for.cond, !dbg !48

for.cond:                                         ; preds = %for.inc, %originalBBpart2
  %21 = load i32, i32* %i, align 4, !dbg !49
  %22 = load i32, i32* %count, align 4, !dbg !51
  %cmp3 = icmp slt i32 %21, %22, !dbg !52
  br i1 %cmp3, label %for.body, label %for.end, !dbg !53

for.body:                                         ; preds = %for.cond
  %23 = load i32, i32* @x
  %24 = load i32, i32* @y
  %25 = sub i32 %23, 1
  %26 = mul i32 %23, %25
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %24, 10
  %30 = or i1 %28, %29
  br i1 %30, label %originalBB49, label %originalBB49alteredBB

originalBB49:                                     ; preds = %for.body, %originalBB49alteredBB
  %31 = load i8**, i8*** %argv.addr, align 8, !dbg !54
  %32 = load i32, i32* %i, align 4, !dbg !56
  %add = add nsw i32 %32, 1, !dbg !57
  %idxprom = sext i32 %add to i64, !dbg !54
  %arrayidx = getelementptr inbounds i8*, i8** %31, i64 %idxprom, !dbg !54
  %33 = load i8*, i8** %arrayidx, align 8, !dbg !54
  %call5 = call i32 @atoi(i8* %33), !dbg !58
  %34 = load i32*, i32** %values, align 8, !dbg !59
  %35 = load i32, i32* %i, align 4, !dbg !60
  %idxprom6 = sext i32 %35 to i64, !dbg !59
  %arrayidx7 = getelementptr inbounds i32, i32* %34, i64 %idxprom6, !dbg !59
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !61
  %36 = load i32, i32* @x
  %37 = load i32, i32* @y
  %38 = sub i32 %36, 1
  %39 = mul i32 %36, %38
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %37, 10
  %43 = or i1 %41, %42
  br i1 %43, label %originalBBpart252, label %originalBB49alteredBB

originalBBpart252:                                ; preds = %originalBB49
  br label %for.inc, !dbg !62

for.inc:                                          ; preds = %originalBBpart252
  %44 = load i32, i32* %i, align 4, !dbg !63
  %inc = add nsw i32 %44, 1, !dbg !63
  store i32 %inc, i32* %i, align 4, !dbg !63
  br label %for.cond, !dbg !64, !llvm.loop !65

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %min_diff, metadata !67, metadata !DIExpression()), !dbg !68
  %45 = load i32, i32* @x
  %46 = load i32, i32* @y
  %47 = sub i32 %45, 1
  %48 = mul i32 %45, %47
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %46, 10
  %52 = or i1 %50, %51
  br i1 %52, label %originalBB54, label %originalBB54alteredBB

originalBB54:                                     ; preds = %for.end, %originalBB54alteredBB
  %53 = load i32*, i32** %values, align 8, !dbg !69
  %arrayidx8 = getelementptr inbounds i32, i32* %53, i64 0, !dbg !69
  %54 = load i32, i32* %arrayidx8, align 4, !dbg !69
  %55 = load i32*, i32** %values, align 8, !dbg !70
  %arrayidx9 = getelementptr inbounds i32, i32* %55, i64 1, !dbg !70
  %56 = load i32, i32* %arrayidx9, align 4, !dbg !70
  %cmp10 = icmp sgt i32 %54, %56, !dbg !71
  %57 = load i32, i32* @x
  %58 = load i32, i32* @y
  %59 = sub i32 %57, 1
  %60 = mul i32 %57, %59
  %61 = urem i32 %60, 2
  %62 = icmp eq i32 %61, 0
  %63 = icmp slt i32 %58, 10
  %64 = or i1 %62, %63
  br i1 %64, label %originalBBpart256, label %originalBB54alteredBB

originalBBpart256:                                ; preds = %originalBB54
  br i1 %cmp10, label %cond.true, label %cond.false, !dbg !69

cond.true:                                        ; preds = %originalBBpart256
  %65 = load i32*, i32** %values, align 8, !dbg !72
  %arrayidx12 = getelementptr inbounds i32, i32* %65, i64 0, !dbg !72
  %66 = load i32, i32* %arrayidx12, align 4, !dbg !72
  %67 = load i32*, i32** %values, align 8, !dbg !73
  %arrayidx13 = getelementptr inbounds i32, i32* %67, i64 1, !dbg !73
  %68 = load i32, i32* %arrayidx13, align 4, !dbg !73
  %sub14 = sub nsw i32 %66, %68, !dbg !74
  br label %cond.end, !dbg !69

cond.false:                                       ; preds = %originalBBpart256
  %69 = load i32*, i32** %values, align 8, !dbg !75
  %arrayidx15 = getelementptr inbounds i32, i32* %69, i64 1, !dbg !75
  %70 = load i32, i32* %arrayidx15, align 4, !dbg !75
  %71 = load i32*, i32** %values, align 8, !dbg !76
  %arrayidx16 = getelementptr inbounds i32, i32* %71, i64 0, !dbg !76
  %72 = load i32, i32* %arrayidx16, align 4, !dbg !76
  %sub17 = sub nsw i32 %70, %72, !dbg !77
  br label %cond.end, !dbg !69

cond.end:                                         ; preds = %cond.false, %cond.true
  %cond = phi i32 [ %sub14, %cond.true ], [ %sub17, %cond.false ], !dbg !69
  %73 = load i32, i32* @x
  %74 = load i32, i32* @y
  %75 = sub i32 %73, 1
  %76 = mul i32 %73, %75
  %77 = urem i32 %76, 2
  %78 = icmp eq i32 %77, 0
  %79 = icmp slt i32 %74, 10
  %80 = or i1 %78, %79
  br i1 %80, label %originalBB58, label %originalBB58alteredBB

originalBB58:                                     ; preds = %cond.end, %originalBB58alteredBB
  store i32 %cond, i32* %min_diff, align 4, !dbg !68
  call void @llvm.dbg.declare(metadata i32* %i18, metadata !78, metadata !DIExpression()), !dbg !80
  store i32 0, i32* %i18, align 4, !dbg !80
  %81 = load i32, i32* @x
  %82 = load i32, i32* @y
  %83 = sub i32 %81, 1
  %84 = mul i32 %81, %83
  %85 = urem i32 %84, 2
  %86 = icmp eq i32 %85, 0
  %87 = icmp slt i32 %82, 10
  %88 = or i1 %86, %87
  br i1 %88, label %originalBBpart260, label %originalBB58alteredBB

originalBBpart260:                                ; preds = %originalBB58
  br label %for.cond19, !dbg !81

for.cond19:                                       ; preds = %for.inc45, %originalBBpart260
  %89 = load i32, i32* @x
  %90 = load i32, i32* @y
  %91 = sub i32 %89, 1
  %92 = mul i32 %89, %91
  %93 = urem i32 %92, 2
  %94 = icmp eq i32 %93, 0
  %95 = icmp slt i32 %90, 10
  %96 = or i1 %94, %95
  br i1 %96, label %originalBB62, label %originalBB62alteredBB

originalBB62:                                     ; preds = %for.cond19, %originalBB62alteredBB
  %97 = load i32, i32* %i18, align 4, !dbg !82
  %98 = load i32, i32* %count, align 4, !dbg !84
  %cmp20 = icmp slt i32 %97, %98, !dbg !85
  %99 = load i32, i32* @x
  %100 = load i32, i32* @y
  %101 = sub i32 %99, 1
  %102 = mul i32 %99, %101
  %103 = urem i32 %102, 2
  %104 = icmp eq i32 %103, 0
  %105 = icmp slt i32 %100, 10
  %106 = or i1 %104, %105
  br i1 %106, label %originalBBpart264, label %originalBB62alteredBB

originalBBpart264:                                ; preds = %originalBB62
  br i1 %cmp20, label %for.body22, label %for.end47, !dbg !86

for.body22:                                       ; preds = %originalBBpart264
  call void @llvm.dbg.declare(metadata i32* %j, metadata !87, metadata !DIExpression()), !dbg !90
  %107 = load i32, i32* %i18, align 4, !dbg !91
  %add23 = add nsw i32 %107, 1, !dbg !92
  store i32 %add23, i32* %j, align 4, !dbg !90
  br label %for.cond24, !dbg !93

for.cond24:                                       ; preds = %for.inc42, %for.body22
  %108 = load i32, i32* %j, align 4, !dbg !94
  %109 = load i32, i32* %count, align 4, !dbg !96
  %cmp25 = icmp slt i32 %108, %109, !dbg !97
  br i1 %cmp25, label %for.body27, label %for.end44, !dbg !98

for.body27:                                       ; preds = %for.cond24
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !99, metadata !DIExpression()), !dbg !101
  %110 = load i32*, i32** %values, align 8, !dbg !102
  %111 = load i32, i32* %i18, align 4, !dbg !103
  %idxprom28 = sext i32 %111 to i64, !dbg !102
  %arrayidx29 = getelementptr inbounds i32, i32* %110, i64 %idxprom28, !dbg !102
  %112 = load i32, i32* %arrayidx29, align 4, !dbg !102
  %113 = load i32*, i32** %values, align 8, !dbg !104
  %114 = load i32, i32* %j, align 4, !dbg !105
  %idxprom30 = sext i32 %114 to i64, !dbg !104
  %arrayidx31 = getelementptr inbounds i32, i32* %113, i64 %idxprom30, !dbg !104
  %115 = load i32, i32* %arrayidx31, align 4, !dbg !104
  %sub32 = sub nsw i32 %112, %115, !dbg !106
  store i32 %sub32, i32* %diff, align 4, !dbg !101
  %116 = load i32, i32* %diff, align 4, !dbg !107
  %cmp33 = icmp slt i32 %116, 0, !dbg !109
  br i1 %cmp33, label %if.then35, label %if.end37, !dbg !110

if.then35:                                        ; preds = %for.body27
  %117 = load i32, i32* %diff, align 4, !dbg !111
  %sub36 = sub nsw i32 0, %117, !dbg !113
  store i32 %sub36, i32* %diff, align 4, !dbg !114
  br label %if.end37, !dbg !115

if.end37:                                         ; preds = %if.then35, %for.body27
  %118 = load i32, i32* %diff, align 4, !dbg !116
  %119 = load i32, i32* %min_diff, align 4, !dbg !118
  %cmp38 = icmp slt i32 %118, %119, !dbg !119
  br i1 %cmp38, label %if.then40, label %if.end41, !dbg !120

if.then40:                                        ; preds = %if.end37
  %120 = load i32, i32* %diff, align 4, !dbg !121
  store i32 %120, i32* %min_diff, align 4, !dbg !123
  br label %if.end41, !dbg !124

if.end41:                                         ; preds = %if.then40, %if.end37
  br label %for.inc42, !dbg !125

for.inc42:                                        ; preds = %if.end41
  %121 = load i32, i32* %j, align 4, !dbg !126
  %inc43 = add nsw i32 %121, 1, !dbg !126
  store i32 %inc43, i32* %j, align 4, !dbg !126
  br label %for.cond24, !dbg !127, !llvm.loop !128

for.end44:                                        ; preds = %for.cond24
  br label %for.inc45, !dbg !130

for.inc45:                                        ; preds = %for.end44
  %122 = load i32, i32* %i18, align 4, !dbg !131
  %inc46 = add nsw i32 %122, 1, !dbg !131
  store i32 %inc46, i32* %i18, align 4, !dbg !131
  br label %for.cond19, !dbg !132, !llvm.loop !133

for.end47:                                        ; preds = %originalBBpart264
  %123 = load i32, i32* @x
  %124 = load i32, i32* @y
  %125 = sub i32 %123, 1
  %126 = mul i32 %123, %125
  %127 = urem i32 %126, 2
  %128 = icmp eq i32 %127, 0
  %129 = icmp slt i32 %124, 10
  %130 = or i1 %128, %129
  br i1 %130, label %originalBB66, label %originalBB66alteredBB

originalBB66:                                     ; preds = %for.end47, %originalBB66alteredBB
  %131 = load i32, i32* %min_diff, align 4, !dbg !135
  store i32 %131, i32* @result, align 4, !dbg !136
  %132 = load i32*, i32** %values, align 8, !dbg !137
  %133 = bitcast i32* %132 to i8*, !dbg !137
  call void @free(i8* %133), !dbg !138
  %call48 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !139
  store i32 0, i32* %retval, align 4, !dbg !140
  %134 = load i32, i32* @x
  %135 = load i32, i32* @y
  %136 = sub i32 %134, 1
  %137 = mul i32 %134, %136
  %138 = urem i32 %137, 2
  %139 = icmp eq i32 %138, 0
  %140 = icmp slt i32 %135, 10
  %141 = or i1 %139, %140
  br i1 %141, label %originalBBpart268, label %originalBB66alteredBB

originalBBpart268:                                ; preds = %originalBB66
  br label %return, !dbg !140

return:                                           ; preds = %originalBBpart268, %if.then1, %if.then
  %142 = load i32, i32* @x
  %143 = load i32, i32* @y
  %144 = sub i32 %142, 1
  %145 = mul i32 %142, %144
  %146 = urem i32 %145, 2
  %147 = icmp eq i32 %146, 0
  %148 = icmp slt i32 %143, 10
  %149 = or i1 %147, %148
  br i1 %149, label %originalBB70, label %originalBB70alteredBB

originalBB70:                                     ; preds = %return, %originalBB70alteredBB
  %150 = load i32, i32* %retval, align 4, !dbg !141
  %151 = load i32, i32* @x
  %152 = load i32, i32* @y
  %153 = sub i32 %151, 1
  %154 = mul i32 %151, %153
  %155 = urem i32 %154, 2
  %156 = icmp eq i32 %155, 0
  %157 = icmp slt i32 %152, 10
  %158 = or i1 %156, %157
  br i1 %158, label %originalBBpart272, label %originalBB70alteredBB

originalBBpart272:                                ; preds = %originalBB70
  ret i32 %150, !dbg !141

originalBBalteredBB:                              ; preds = %originalBB, %if.end2
  store i32 0, i32* %i, align 4, !dbg !47
  br label %originalBB

originalBB49alteredBB:                            ; preds = %originalBB49, %for.body
  %159 = load i8**, i8*** %argv.addr, align 8, !dbg !54
  %160 = load i32, i32* %i, align 4, !dbg !56
  %_ = sub i32 0, %160
  %gen = add i32 %_, 1
  %_50 = shl i32 %160, 1
  %addalteredBB = add nsw i32 %160, 1, !dbg !57
  %idxpromalteredBB = sext i32 %addalteredBB to i64, !dbg !54
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %159, i64 %idxpromalteredBB, !dbg !54
  %161 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !54
  %call5alteredBB = call i32 @atoi(i8* %161), !dbg !58
  %162 = load i32*, i32** %values, align 8, !dbg !59
  %163 = load i32, i32* %i, align 4, !dbg !60
  %idxprom6alteredBB = sext i32 %163 to i64, !dbg !59
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %162, i64 %idxprom6alteredBB, !dbg !59
  store i32 %call5alteredBB, i32* %arrayidx7alteredBB, align 4, !dbg !61
  br label %originalBB49

originalBB54alteredBB:                            ; preds = %originalBB54, %for.end
  %164 = load i32*, i32** %values, align 8, !dbg !69
  %arrayidx8alteredBB = getelementptr inbounds i32, i32* %164, i64 0, !dbg !69
  %165 = load i32, i32* %arrayidx8alteredBB, align 4, !dbg !69
  %166 = load i32*, i32** %values, align 8, !dbg !70
  %arrayidx9alteredBB = getelementptr inbounds i32, i32* %166, i64 1, !dbg !70
  %167 = load i32, i32* %arrayidx9alteredBB, align 4, !dbg !70
  %cmp10alteredBB = icmp sgt i32 %165, %167, !dbg !71
  br label %originalBB54

originalBB58alteredBB:                            ; preds = %originalBB58, %cond.end
  store i32 %cond, i32* %min_diff, align 4, !dbg !68
  call void @llvm.dbg.declare(metadata !4, metadata !142, metadata !DIExpression()), !dbg !80
  store i32 0, i32* %i18, align 4, !dbg !80
  br label %originalBB58

originalBB62alteredBB:                            ; preds = %originalBB62, %for.cond19
  %168 = load i32, i32* %i18, align 4, !dbg !82
  %169 = load i32, i32* %count, align 4, !dbg !84
  %cmp20alteredBB = icmp slt i32 %168, %169, !dbg !85
  br label %originalBB62

originalBB66alteredBB:                            ; preds = %originalBB66, %for.end47
  %170 = load i32, i32* %min_diff, align 4, !dbg !135
  store i32 %170, i32* @result, align 4, !dbg !136
  %171 = load i32*, i32** %values, align 8, !dbg !137
  %172 = bitcast i32* %171 to i8*, !dbg !137
  call void @free(i8* %172), !dbg !138
  %call48alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !139
  store i32 0, i32* %retval, align 4, !dbg !140
  br label %originalBB66

originalBB70alteredBB:                            ; preds = %originalBB70, %return
  %173 = load i32, i32* %retval, align 4, !dbg !141
  br label %originalBB70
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_difference.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/min_difference.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 27, type: !7)
!21 = !DILocation(line: 27, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 27, type: !17)
!23 = !DILocation(line: 27, column: 26, scope: !14)
!24 = !DILocation(line: 28, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 28, column: 9)
!26 = !DILocation(line: 28, column: 14, scope: !25)
!27 = !DILocation(line: 28, column: 9, scope: !14)
!28 = !DILocation(line: 29, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !25, file: !9, line: 28, column: 20)
!30 = !DILocalVariable(name: "count", scope: !14, file: !9, line: 32, type: !7)
!31 = !DILocation(line: 32, column: 9, scope: !14)
!32 = !DILocation(line: 32, column: 17, scope: !14)
!33 = !DILocation(line: 32, column: 22, scope: !14)
!34 = !DILocalVariable(name: "values", scope: !14, file: !9, line: 33, type: !6)
!35 = !DILocation(line: 33, column: 10, scope: !14)
!36 = !DILocation(line: 33, column: 33, scope: !14)
!37 = !DILocation(line: 33, column: 39, scope: !14)
!38 = !DILocation(line: 33, column: 26, scope: !14)
!39 = !DILocation(line: 33, column: 19, scope: !14)
!40 = !DILocation(line: 34, column: 10, scope: !41)
!41 = distinct !DILexicalBlock(scope: !14, file: !9, line: 34, column: 9)
!42 = !DILocation(line: 34, column: 9, scope: !14)
!43 = !DILocation(line: 35, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !41, file: !9, line: 34, column: 18)
!45 = !DILocalVariable(name: "i", scope: !46, file: !9, line: 38, type: !7)
!46 = distinct !DILexicalBlock(scope: !14, file: !9, line: 38, column: 5)
!47 = !DILocation(line: 38, column: 14, scope: !46)
!48 = !DILocation(line: 38, column: 10, scope: !46)
!49 = !DILocation(line: 38, column: 21, scope: !50)
!50 = distinct !DILexicalBlock(scope: !46, file: !9, line: 38, column: 5)
!51 = !DILocation(line: 38, column: 25, scope: !50)
!52 = !DILocation(line: 38, column: 23, scope: !50)
!53 = !DILocation(line: 38, column: 5, scope: !46)
!54 = !DILocation(line: 39, column: 26, scope: !55)
!55 = distinct !DILexicalBlock(scope: !50, file: !9, line: 38, column: 37)
!56 = !DILocation(line: 39, column: 31, scope: !55)
!57 = !DILocation(line: 39, column: 33, scope: !55)
!58 = !DILocation(line: 39, column: 21, scope: !55)
!59 = !DILocation(line: 39, column: 9, scope: !55)
!60 = !DILocation(line: 39, column: 16, scope: !55)
!61 = !DILocation(line: 39, column: 19, scope: !55)
!62 = !DILocation(line: 40, column: 5, scope: !55)
!63 = !DILocation(line: 38, column: 32, scope: !50)
!64 = !DILocation(line: 38, column: 5, scope: !50)
!65 = distinct !{!65, !53, !66}
!66 = !DILocation(line: 40, column: 5, scope: !46)
!67 = !DILocalVariable(name: "min_diff", scope: !14, file: !9, line: 42, type: !7)
!68 = !DILocation(line: 42, column: 9, scope: !14)
!69 = !DILocation(line: 42, column: 20, scope: !14)
!70 = !DILocation(line: 42, column: 32, scope: !14)
!71 = !DILocation(line: 42, column: 30, scope: !14)
!72 = !DILocation(line: 42, column: 44, scope: !14)
!73 = !DILocation(line: 42, column: 56, scope: !14)
!74 = !DILocation(line: 42, column: 54, scope: !14)
!75 = !DILocation(line: 42, column: 68, scope: !14)
!76 = !DILocation(line: 42, column: 80, scope: !14)
!77 = !DILocation(line: 42, column: 78, scope: !14)
!78 = !DILocalVariable(name: "i", scope: !79, file: !9, line: 44, type: !7)
!79 = distinct !DILexicalBlock(scope: !14, file: !9, line: 44, column: 5)
!80 = !DILocation(line: 44, column: 14, scope: !79)
!81 = !DILocation(line: 44, column: 10, scope: !79)
!82 = !DILocation(line: 44, column: 21, scope: !83)
!83 = distinct !DILexicalBlock(scope: !79, file: !9, line: 44, column: 5)
!84 = !DILocation(line: 44, column: 25, scope: !83)
!85 = !DILocation(line: 44, column: 23, scope: !83)
!86 = !DILocation(line: 44, column: 5, scope: !79)
!87 = !DILocalVariable(name: "j", scope: !88, file: !9, line: 45, type: !7)
!88 = distinct !DILexicalBlock(scope: !89, file: !9, line: 45, column: 9)
!89 = distinct !DILexicalBlock(scope: !83, file: !9, line: 44, column: 37)
!90 = !DILocation(line: 45, column: 18, scope: !88)
!91 = !DILocation(line: 45, column: 22, scope: !88)
!92 = !DILocation(line: 45, column: 24, scope: !88)
!93 = !DILocation(line: 45, column: 14, scope: !88)
!94 = !DILocation(line: 45, column: 29, scope: !95)
!95 = distinct !DILexicalBlock(scope: !88, file: !9, line: 45, column: 9)
!96 = !DILocation(line: 45, column: 33, scope: !95)
!97 = !DILocation(line: 45, column: 31, scope: !95)
!98 = !DILocation(line: 45, column: 9, scope: !88)
!99 = !DILocalVariable(name: "diff", scope: !100, file: !9, line: 46, type: !7)
!100 = distinct !DILexicalBlock(scope: !95, file: !9, line: 45, column: 45)
!101 = !DILocation(line: 46, column: 17, scope: !100)
!102 = !DILocation(line: 46, column: 24, scope: !100)
!103 = !DILocation(line: 46, column: 31, scope: !100)
!104 = !DILocation(line: 46, column: 36, scope: !100)
!105 = !DILocation(line: 46, column: 43, scope: !100)
!106 = !DILocation(line: 46, column: 34, scope: !100)
!107 = !DILocation(line: 47, column: 17, scope: !108)
!108 = distinct !DILexicalBlock(scope: !100, file: !9, line: 47, column: 17)
!109 = !DILocation(line: 47, column: 22, scope: !108)
!110 = !DILocation(line: 47, column: 17, scope: !100)
!111 = !DILocation(line: 48, column: 25, scope: !112)
!112 = distinct !DILexicalBlock(scope: !108, file: !9, line: 47, column: 27)
!113 = !DILocation(line: 48, column: 24, scope: !112)
!114 = !DILocation(line: 48, column: 22, scope: !112)
!115 = !DILocation(line: 49, column: 13, scope: !112)
!116 = !DILocation(line: 50, column: 17, scope: !117)
!117 = distinct !DILexicalBlock(scope: !100, file: !9, line: 50, column: 17)
!118 = !DILocation(line: 50, column: 24, scope: !117)
!119 = !DILocation(line: 50, column: 22, scope: !117)
!120 = !DILocation(line: 50, column: 17, scope: !100)
!121 = !DILocation(line: 51, column: 28, scope: !122)
!122 = distinct !DILexicalBlock(scope: !117, file: !9, line: 50, column: 34)
!123 = !DILocation(line: 51, column: 26, scope: !122)
!124 = !DILocation(line: 52, column: 13, scope: !122)
!125 = !DILocation(line: 53, column: 9, scope: !100)
!126 = !DILocation(line: 45, column: 40, scope: !95)
!127 = !DILocation(line: 45, column: 9, scope: !95)
!128 = distinct !{!128, !98, !129}
!129 = !DILocation(line: 53, column: 9, scope: !88)
!130 = !DILocation(line: 54, column: 5, scope: !89)
!131 = !DILocation(line: 44, column: 32, scope: !83)
!132 = !DILocation(line: 44, column: 5, scope: !83)
!133 = distinct !{!133, !86, !134}
!134 = !DILocation(line: 54, column: 5, scope: !79)
!135 = !DILocation(line: 56, column: 14, scope: !14)
!136 = !DILocation(line: 56, column: 12, scope: !14)
!137 = !DILocation(line: 58, column: 10, scope: !14)
!138 = !DILocation(line: 58, column: 5, scope: !14)
!139 = !DILocation(line: 60, column: 5, scope: !14)
!140 = !DILocation(line: 62, column: 5, scope: !14)
!141 = !DILocation(line: 63, column: 1, scope: !14)
!142 = !DILocalVariable(name: "i", scope: !143, file: !9, line: 44, type: !7)
!143 = distinct !DILexicalBlock(scope: !144, file: !9, line: 44, column: 5)
!144 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !145, retainedNodes: !4)
!145 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !146, splitDebugInlining: false, nameTableKind: None)
!146 = !{!147}
!147 = !DIGlobalVariableExpression(var: !148, expr: !DIExpression())
!148 = distinct !DIGlobalVariable(name: "result", scope: !145, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)

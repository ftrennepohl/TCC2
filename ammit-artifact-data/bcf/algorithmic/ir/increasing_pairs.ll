; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_pairs.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_pairs.c"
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
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %count = alloca i64, align 8
  %i8 = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  %cmp = icmp sle i32 %0, 1, !dbg !26
  br i1 %cmp, label %if.then, label %if.end, !dbg !27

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
  store i32 1, i32* %retval, align 4, !dbg !28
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
  br label %return, !dbg !28

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB35, label %originalBB35alteredBB

originalBB35:                                     ; preds = %if.end, %originalBB35alteredBB
  %25 = load i32, i32* %argc.addr, align 4, !dbg !32
  %sub = sub nsw i32 %25, 1, !dbg !33
  store i32 %sub, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !34, metadata !DIExpression()), !dbg !35
  %26 = load i32, i32* %n, align 4, !dbg !36
  %conv = sext i32 %26 to i64, !dbg !36
  %mul = mul i64 %conv, 4, !dbg !37
  %call = call i8* @malloc(i64 %mul), !dbg !38
  %27 = bitcast i8* %call to i32*, !dbg !39
  store i32* %27, i32** %arr, align 8, !dbg !35
  %28 = load i32*, i32** %arr, align 8, !dbg !40
  %tobool = icmp ne i32* %28, null, !dbg !40
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 %29, 1
  %32 = mul i32 %29, %31
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %30, 10
  %36 = or i1 %34, %35
  br i1 %36, label %originalBBpart254, label %originalBB35alteredBB

originalBBpart254:                                ; preds = %originalBB35
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !42

if.then1:                                         ; preds = %originalBBpart254
  store i32 1, i32* %retval, align 4, !dbg !43
  br label %return, !dbg !43

if.end2:                                          ; preds = %originalBBpart254
  call void @llvm.dbg.declare(metadata i32* %i, metadata !45, metadata !DIExpression()), !dbg !47
  store i32 0, i32* %i, align 4, !dbg !47
  br label %for.cond, !dbg !48

for.cond:                                         ; preds = %originalBBpart278, %if.end2
  %37 = load i32, i32* %i, align 4, !dbg !49
  %38 = load i32, i32* %n, align 4, !dbg !51
  %cmp3 = icmp slt i32 %37, %38, !dbg !52
  br i1 %cmp3, label %for.body, label %for.end, !dbg !53

for.body:                                         ; preds = %for.cond
  %39 = load i32, i32* @x
  %40 = load i32, i32* @y
  %41 = sub i32 %39, 1
  %42 = mul i32 %39, %41
  %43 = urem i32 %42, 2
  %44 = icmp eq i32 %43, 0
  %45 = icmp slt i32 %40, 10
  %46 = or i1 %44, %45
  br i1 %46, label %originalBB56, label %originalBB56alteredBB

originalBB56:                                     ; preds = %for.body, %originalBB56alteredBB
  %47 = load i8**, i8*** %argv.addr, align 8, !dbg !54
  %48 = load i32, i32* %i, align 4, !dbg !56
  %add = add nsw i32 %48, 1, !dbg !57
  %idxprom = sext i32 %add to i64, !dbg !54
  %arrayidx = getelementptr inbounds i8*, i8** %47, i64 %idxprom, !dbg !54
  %49 = load i8*, i8** %arrayidx, align 8, !dbg !54
  %call5 = call i32 @atoi(i8* %49), !dbg !58
  %50 = load i32*, i32** %arr, align 8, !dbg !59
  %51 = load i32, i32* %i, align 4, !dbg !60
  %idxprom6 = sext i32 %51 to i64, !dbg !59
  %arrayidx7 = getelementptr inbounds i32, i32* %50, i64 %idxprom6, !dbg !59
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !61
  %52 = load i32, i32* @x
  %53 = load i32, i32* @y
  %54 = sub i32 %52, 1
  %55 = mul i32 %52, %54
  %56 = urem i32 %55, 2
  %57 = icmp eq i32 %56, 0
  %58 = icmp slt i32 %53, 10
  %59 = or i1 %57, %58
  br i1 %59, label %originalBBpart266, label %originalBB56alteredBB

originalBBpart266:                                ; preds = %originalBB56
  br label %for.inc, !dbg !62

for.inc:                                          ; preds = %originalBBpart266
  %60 = load i32, i32* @x
  %61 = load i32, i32* @y
  %62 = sub i32 %60, 1
  %63 = mul i32 %60, %62
  %64 = urem i32 %63, 2
  %65 = icmp eq i32 %64, 0
  %66 = icmp slt i32 %61, 10
  %67 = or i1 %65, %66
  br i1 %67, label %originalBB68, label %originalBB68alteredBB

originalBB68:                                     ; preds = %for.inc, %originalBB68alteredBB
  %68 = load i32, i32* %i, align 4, !dbg !63
  %inc = add nsw i32 %68, 1, !dbg !63
  store i32 %inc, i32* %i, align 4, !dbg !63
  %69 = load i32, i32* @x
  %70 = load i32, i32* @y
  %71 = sub i32 %69, 1
  %72 = mul i32 %69, %71
  %73 = urem i32 %72, 2
  %74 = icmp eq i32 %73, 0
  %75 = icmp slt i32 %70, 10
  %76 = or i1 %74, %75
  br i1 %76, label %originalBBpart278, label %originalBB68alteredBB

originalBBpart278:                                ; preds = %originalBB68
  br label %for.cond, !dbg !64, !llvm.loop !65

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i64* %count, metadata !67, metadata !DIExpression()), !dbg !69
  %77 = load i32, i32* @x
  %78 = load i32, i32* @y
  %79 = sub i32 %77, 1
  %80 = mul i32 %77, %79
  %81 = urem i32 %80, 2
  %82 = icmp eq i32 %81, 0
  %83 = icmp slt i32 %78, 10
  %84 = or i1 %82, %83
  br i1 %84, label %originalBB80, label %originalBB80alteredBB

originalBB80:                                     ; preds = %for.end, %originalBB80alteredBB
  store i64 0, i64* %count, align 8, !dbg !69
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !70, metadata !DIExpression()), !dbg !72
  store i32 0, i32* %i8, align 4, !dbg !72
  %85 = load i32, i32* @x
  %86 = load i32, i32* @y
  %87 = sub i32 %85, 1
  %88 = mul i32 %85, %87
  %89 = urem i32 %88, 2
  %90 = icmp eq i32 %89, 0
  %91 = icmp slt i32 %86, 10
  %92 = or i1 %90, %91
  br i1 %92, label %originalBBpart282, label %originalBB80alteredBB

originalBBpart282:                                ; preds = %originalBB80
  br label %for.cond9, !dbg !73

for.cond9:                                        ; preds = %for.inc30, %originalBBpart282
  %93 = load i32, i32* @x
  %94 = load i32, i32* @y
  %95 = sub i32 %93, 1
  %96 = mul i32 %93, %95
  %97 = urem i32 %96, 2
  %98 = icmp eq i32 %97, 0
  %99 = icmp slt i32 %94, 10
  %100 = or i1 %98, %99
  br i1 %100, label %originalBB84, label %originalBB84alteredBB

originalBB84:                                     ; preds = %for.cond9, %originalBB84alteredBB
  %101 = load i32, i32* %i8, align 4, !dbg !74
  %102 = load i32, i32* %n, align 4, !dbg !76
  %cmp10 = icmp slt i32 %101, %102, !dbg !77
  %103 = load i32, i32* @x
  %104 = load i32, i32* @y
  %105 = sub i32 %103, 1
  %106 = mul i32 %103, %105
  %107 = urem i32 %106, 2
  %108 = icmp eq i32 %107, 0
  %109 = icmp slt i32 %104, 10
  %110 = or i1 %108, %109
  br i1 %110, label %originalBBpart286, label %originalBB84alteredBB

originalBBpart286:                                ; preds = %originalBB84
  br i1 %cmp10, label %for.body12, label %for.end32, !dbg !78

for.body12:                                       ; preds = %originalBBpart286
  call void @llvm.dbg.declare(metadata i32* %j, metadata !79, metadata !DIExpression()), !dbg !82
  %111 = load i32, i32* @x
  %112 = load i32, i32* @y
  %113 = sub i32 %111, 1
  %114 = mul i32 %111, %113
  %115 = urem i32 %114, 2
  %116 = icmp eq i32 %115, 0
  %117 = icmp slt i32 %112, 10
  %118 = or i1 %116, %117
  br i1 %118, label %originalBB88, label %originalBB88alteredBB

originalBB88:                                     ; preds = %for.body12, %originalBB88alteredBB
  %119 = load i32, i32* %i8, align 4, !dbg !83
  %add13 = add nsw i32 %119, 1, !dbg !84
  store i32 %add13, i32* %j, align 4, !dbg !82
  %120 = load i32, i32* @x
  %121 = load i32, i32* @y
  %122 = sub i32 %120, 1
  %123 = mul i32 %120, %122
  %124 = urem i32 %123, 2
  %125 = icmp eq i32 %124, 0
  %126 = icmp slt i32 %121, 10
  %127 = or i1 %125, %126
  br i1 %127, label %originalBBpart293, label %originalBB88alteredBB

originalBBpart293:                                ; preds = %originalBB88
  br label %for.cond14, !dbg !85

for.cond14:                                       ; preds = %originalBBpart2108, %originalBBpart293
  %128 = load i32, i32* %j, align 4, !dbg !86
  %129 = load i32, i32* %n, align 4, !dbg !88
  %cmp15 = icmp slt i32 %128, %129, !dbg !89
  br i1 %cmp15, label %for.body17, label %for.end29, !dbg !90

for.body17:                                       ; preds = %for.cond14
  %130 = load i32, i32* @x
  %131 = load i32, i32* @y
  %132 = sub i32 %130, 1
  %133 = mul i32 %130, %132
  %134 = urem i32 %133, 2
  %135 = icmp eq i32 %134, 0
  %136 = icmp slt i32 %131, 10
  %137 = or i1 %135, %136
  br i1 %137, label %originalBB95, label %originalBB95alteredBB

originalBB95:                                     ; preds = %for.body17, %originalBB95alteredBB
  %138 = load i32*, i32** %arr, align 8, !dbg !91
  %139 = load i32, i32* %i8, align 4, !dbg !94
  %idxprom18 = sext i32 %139 to i64, !dbg !91
  %arrayidx19 = getelementptr inbounds i32, i32* %138, i64 %idxprom18, !dbg !91
  %140 = load i32, i32* %arrayidx19, align 4, !dbg !91
  %141 = load i32*, i32** %arr, align 8, !dbg !95
  %142 = load i32, i32* %j, align 4, !dbg !96
  %idxprom20 = sext i32 %142 to i64, !dbg !95
  %arrayidx21 = getelementptr inbounds i32, i32* %141, i64 %idxprom20, !dbg !95
  %143 = load i32, i32* %arrayidx21, align 4, !dbg !95
  %cmp22 = icmp slt i32 %140, %143, !dbg !97
  %144 = load i32, i32* @x
  %145 = load i32, i32* @y
  %146 = sub i32 %144, 1
  %147 = mul i32 %144, %146
  %148 = urem i32 %147, 2
  %149 = icmp eq i32 %148, 0
  %150 = icmp slt i32 %145, 10
  %151 = or i1 %149, %150
  br i1 %151, label %originalBBpart297, label %originalBB95alteredBB

originalBBpart297:                                ; preds = %originalBB95
  br i1 %cmp22, label %if.then24, label %if.end26, !dbg !98

if.then24:                                        ; preds = %originalBBpart297
  %152 = load i32, i32* @x
  %153 = load i32, i32* @y
  %154 = sub i32 %152, 1
  %155 = mul i32 %152, %154
  %156 = urem i32 %155, 2
  %157 = icmp eq i32 %156, 0
  %158 = icmp slt i32 %153, 10
  %159 = or i1 %157, %158
  br i1 %159, label %originalBB99, label %originalBB99alteredBB

originalBB99:                                     ; preds = %if.then24, %originalBB99alteredBB
  %160 = load i64, i64* %count, align 8, !dbg !99
  %inc25 = add nsw i64 %160, 1, !dbg !99
  store i64 %inc25, i64* %count, align 8, !dbg !99
  %161 = load i32, i32* @x
  %162 = load i32, i32* @y
  %163 = sub i32 %161, 1
  %164 = mul i32 %161, %163
  %165 = urem i32 %164, 2
  %166 = icmp eq i32 %165, 0
  %167 = icmp slt i32 %162, 10
  %168 = or i1 %166, %167
  br i1 %168, label %originalBBpart2103, label %originalBB99alteredBB

originalBBpart2103:                               ; preds = %originalBB99
  br label %if.end26, !dbg !101

if.end26:                                         ; preds = %originalBBpart2103, %originalBBpart297
  br label %for.inc27, !dbg !102

for.inc27:                                        ; preds = %if.end26
  %169 = load i32, i32* @x
  %170 = load i32, i32* @y
  %171 = sub i32 %169, 1
  %172 = mul i32 %169, %171
  %173 = urem i32 %172, 2
  %174 = icmp eq i32 %173, 0
  %175 = icmp slt i32 %170, 10
  %176 = or i1 %174, %175
  br i1 %176, label %originalBB105, label %originalBB105alteredBB

originalBB105:                                    ; preds = %for.inc27, %originalBB105alteredBB
  %177 = load i32, i32* %j, align 4, !dbg !103
  %inc28 = add nsw i32 %177, 1, !dbg !103
  store i32 %inc28, i32* %j, align 4, !dbg !103
  %178 = load i32, i32* @x
  %179 = load i32, i32* @y
  %180 = sub i32 %178, 1
  %181 = mul i32 %178, %180
  %182 = urem i32 %181, 2
  %183 = icmp eq i32 %182, 0
  %184 = icmp slt i32 %179, 10
  %185 = or i1 %183, %184
  br i1 %185, label %originalBBpart2108, label %originalBB105alteredBB

originalBBpart2108:                               ; preds = %originalBB105
  br label %for.cond14, !dbg !104, !llvm.loop !105

for.end29:                                        ; preds = %for.cond14
  br label %for.inc30, !dbg !107

for.inc30:                                        ; preds = %for.end29
  %186 = load i32, i32* %i8, align 4, !dbg !108
  %inc31 = add nsw i32 %186, 1, !dbg !108
  store i32 %inc31, i32* %i8, align 4, !dbg !108
  br label %for.cond9, !dbg !109, !llvm.loop !110

for.end32:                                        ; preds = %originalBBpart286
  %187 = load i64, i64* %count, align 8, !dbg !112
  %conv33 = trunc i64 %187 to i32, !dbg !113
  store i32 %conv33, i32* @result, align 4, !dbg !114
  %188 = load i32*, i32** %arr, align 8, !dbg !115
  %189 = bitcast i32* %188 to i8*, !dbg !115
  call void @free(i8* %189), !dbg !116
  %call34 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !117
  store i32 0, i32* %retval, align 4, !dbg !118
  br label %return, !dbg !118

return:                                           ; preds = %for.end32, %if.then1, %originalBBpart2
  %190 = load i32, i32* %retval, align 4, !dbg !119
  ret i32 %190, !dbg !119

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !28
  br label %originalBB

originalBB35alteredBB:                            ; preds = %originalBB35, %if.end
  %191 = load i32, i32* %argc.addr, align 4, !dbg !32
  %_ = sub i32 %191, 1
  %gen = mul i32 %_, 1
  %_36 = sub i32 0, %191
  %gen37 = add i32 %_36, 1
  %_38 = shl i32 %191, 1
  %_39 = sub i32 %191, 1
  %gen40 = mul i32 %_39, 1
  %_41 = sub i32 0, %191
  %gen42 = add i32 %_41, 1
  %_43 = sub i32 0, %191
  %gen44 = add i32 %_43, 1
  %subalteredBB = sub nsw i32 %191, 1, !dbg !33
  store i32 %subalteredBB, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !120, metadata !DIExpression()), !dbg !35
  %192 = load i32, i32* %n, align 4, !dbg !36
  %convalteredBB = sext i32 %192 to i64, !dbg !36
  %_45 = sub i64 %convalteredBB, 4
  %gen46 = mul i64 %_45, 4
  %_47 = sub i64 %convalteredBB, 4
  %gen48 = mul i64 %_47, 4
  %_49 = sub i64 0, %convalteredBB
  %gen50 = add i64 %_49, 4
  %_51 = sub i64 0, %convalteredBB
  %gen52 = add i64 %_51, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !37
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !38
  %193 = bitcast i8* %callalteredBB to i32*, !dbg !39
  store i32* %193, i32** %arr, align 8, !dbg !35
  %194 = load i32*, i32** %arr, align 8, !dbg !40
  %toboolalteredBB = icmp ne i32* %194, null, !dbg !40
  br label %originalBB35

originalBB56alteredBB:                            ; preds = %originalBB56, %for.body
  %195 = load i8**, i8*** %argv.addr, align 8, !dbg !54
  %196 = load i32, i32* %i, align 4, !dbg !56
  %_57 = sub i32 %196, 1
  %gen58 = mul i32 %_57, 1
  %_59 = sub i32 %196, 1
  %gen60 = mul i32 %_59, 1
  %_61 = shl i32 %196, 1
  %_62 = sub i32 0, %196
  %gen63 = add i32 %_62, 1
  %_64 = shl i32 %196, 1
  %addalteredBB = add nsw i32 %196, 1, !dbg !57
  %idxpromalteredBB = sext i32 %addalteredBB to i64, !dbg !54
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %195, i64 %idxpromalteredBB, !dbg !54
  %197 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !54
  %call5alteredBB = call i32 @atoi(i8* %197), !dbg !58
  %198 = load i32*, i32** %arr, align 8, !dbg !59
  %199 = load i32, i32* %i, align 4, !dbg !60
  %idxprom6alteredBB = sext i32 %199 to i64, !dbg !59
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %198, i64 %idxprom6alteredBB, !dbg !59
  store i32 %call5alteredBB, i32* %arrayidx7alteredBB, align 4, !dbg !61
  br label %originalBB56

originalBB68alteredBB:                            ; preds = %originalBB68, %for.inc
  %200 = load i32, i32* %i, align 4, !dbg !63
  %_69 = sub i32 0, %200
  %gen70 = add i32 %_69, 1
  %_71 = shl i32 %200, 1
  %_72 = shl i32 %200, 1
  %_73 = shl i32 %200, 1
  %_74 = shl i32 %200, 1
  %_75 = sub i32 0, %200
  %gen76 = add i32 %_75, 1
  %incalteredBB = add nsw i32 %200, 1, !dbg !63
  store i32 %incalteredBB, i32* %i, align 4, !dbg !63
  br label %originalBB68

originalBB80alteredBB:                            ; preds = %originalBB80, %for.end
  store i64 0, i64* %count, align 8, !dbg !69
  call void @llvm.dbg.declare(metadata !4, metadata !126, metadata !DIExpression()), !dbg !72
  store i32 0, i32* %i8, align 4, !dbg !72
  br label %originalBB80

originalBB84alteredBB:                            ; preds = %originalBB84, %for.cond9
  %201 = load i32, i32* %i8, align 4, !dbg !74
  %202 = load i32, i32* %n, align 4, !dbg !76
  %cmp10alteredBB = icmp slt i32 %201, %202, !dbg !77
  br label %originalBB84

originalBB88alteredBB:                            ; preds = %originalBB88, %for.body12
  %203 = load i32, i32* %i8, align 4, !dbg !83
  %_89 = sub i32 %203, 1
  %gen90 = mul i32 %_89, 1
  %_91 = shl i32 %203, 1
  %add13alteredBB = add nsw i32 %203, 1, !dbg !84
  store i32 %add13alteredBB, i32* %j, align 4, !dbg !82
  br label %originalBB88

originalBB95alteredBB:                            ; preds = %originalBB95, %for.body17
  %204 = load i32*, i32** %arr, align 8, !dbg !91
  %205 = load i32, i32* %i8, align 4, !dbg !94
  %idxprom18alteredBB = sext i32 %205 to i64, !dbg !91
  %arrayidx19alteredBB = getelementptr inbounds i32, i32* %204, i64 %idxprom18alteredBB, !dbg !91
  %206 = load i32, i32* %arrayidx19alteredBB, align 4, !dbg !91
  %207 = load i32*, i32** %arr, align 8, !dbg !95
  %208 = load i32, i32* %j, align 4, !dbg !96
  %idxprom20alteredBB = sext i32 %208 to i64, !dbg !95
  %arrayidx21alteredBB = getelementptr inbounds i32, i32* %207, i64 %idxprom20alteredBB, !dbg !95
  %209 = load i32, i32* %arrayidx21alteredBB, align 4, !dbg !95
  %cmp22alteredBB = icmp slt i32 %206, %209, !dbg !97
  br label %originalBB95

originalBB99alteredBB:                            ; preds = %originalBB99, %if.then24
  %210 = load i64, i64* %count, align 8, !dbg !99
  %_100 = sub i64 %210, 1
  %gen101 = mul i64 %_100, 1
  %inc25alteredBB = add nsw i64 %210, 1, !dbg !99
  store i64 %inc25alteredBB, i64* %count, align 8, !dbg !99
  br label %originalBB99

originalBB105alteredBB:                           ; preds = %originalBB105, %for.inc27
  %211 = load i32, i32* %j, align 4, !dbg !103
  %_106 = shl i32 %211, 1
  %inc28alteredBB = add nsw i32 %211, 1, !dbg !103
  store i32 %inc28alteredBB, i32* %j, align 4, !dbg !103
  br label %originalBB105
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_pairs.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/increasing_pairs.c", directory: "/CC-Artifact")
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
!30 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 32, type: !7)
!31 = !DILocation(line: 32, column: 9, scope: !14)
!32 = !DILocation(line: 32, column: 13, scope: !14)
!33 = !DILocation(line: 32, column: 18, scope: !14)
!34 = !DILocalVariable(name: "arr", scope: !14, file: !9, line: 33, type: !6)
!35 = !DILocation(line: 33, column: 10, scope: !14)
!36 = !DILocation(line: 33, column: 30, scope: !14)
!37 = !DILocation(line: 33, column: 32, scope: !14)
!38 = !DILocation(line: 33, column: 23, scope: !14)
!39 = !DILocation(line: 33, column: 16, scope: !14)
!40 = !DILocation(line: 34, column: 10, scope: !41)
!41 = distinct !DILexicalBlock(scope: !14, file: !9, line: 34, column: 9)
!42 = !DILocation(line: 34, column: 9, scope: !14)
!43 = !DILocation(line: 35, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !41, file: !9, line: 34, column: 15)
!45 = !DILocalVariable(name: "i", scope: !46, file: !9, line: 38, type: !7)
!46 = distinct !DILexicalBlock(scope: !14, file: !9, line: 38, column: 5)
!47 = !DILocation(line: 38, column: 14, scope: !46)
!48 = !DILocation(line: 38, column: 10, scope: !46)
!49 = !DILocation(line: 38, column: 21, scope: !50)
!50 = distinct !DILexicalBlock(scope: !46, file: !9, line: 38, column: 5)
!51 = !DILocation(line: 38, column: 25, scope: !50)
!52 = !DILocation(line: 38, column: 23, scope: !50)
!53 = !DILocation(line: 38, column: 5, scope: !46)
!54 = !DILocation(line: 39, column: 23, scope: !55)
!55 = distinct !DILexicalBlock(scope: !50, file: !9, line: 38, column: 33)
!56 = !DILocation(line: 39, column: 28, scope: !55)
!57 = !DILocation(line: 39, column: 30, scope: !55)
!58 = !DILocation(line: 39, column: 18, scope: !55)
!59 = !DILocation(line: 39, column: 9, scope: !55)
!60 = !DILocation(line: 39, column: 13, scope: !55)
!61 = !DILocation(line: 39, column: 16, scope: !55)
!62 = !DILocation(line: 40, column: 5, scope: !55)
!63 = !DILocation(line: 38, column: 28, scope: !50)
!64 = !DILocation(line: 38, column: 5, scope: !50)
!65 = distinct !{!65, !53, !66}
!66 = !DILocation(line: 40, column: 5, scope: !46)
!67 = !DILocalVariable(name: "count", scope: !14, file: !9, line: 42, type: !68)
!68 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!69 = !DILocation(line: 42, column: 10, scope: !14)
!70 = !DILocalVariable(name: "i", scope: !71, file: !9, line: 43, type: !7)
!71 = distinct !DILexicalBlock(scope: !14, file: !9, line: 43, column: 5)
!72 = !DILocation(line: 43, column: 14, scope: !71)
!73 = !DILocation(line: 43, column: 10, scope: !71)
!74 = !DILocation(line: 43, column: 21, scope: !75)
!75 = distinct !DILexicalBlock(scope: !71, file: !9, line: 43, column: 5)
!76 = !DILocation(line: 43, column: 25, scope: !75)
!77 = !DILocation(line: 43, column: 23, scope: !75)
!78 = !DILocation(line: 43, column: 5, scope: !71)
!79 = !DILocalVariable(name: "j", scope: !80, file: !9, line: 44, type: !7)
!80 = distinct !DILexicalBlock(scope: !81, file: !9, line: 44, column: 9)
!81 = distinct !DILexicalBlock(scope: !75, file: !9, line: 43, column: 33)
!82 = !DILocation(line: 44, column: 18, scope: !80)
!83 = !DILocation(line: 44, column: 22, scope: !80)
!84 = !DILocation(line: 44, column: 24, scope: !80)
!85 = !DILocation(line: 44, column: 14, scope: !80)
!86 = !DILocation(line: 44, column: 29, scope: !87)
!87 = distinct !DILexicalBlock(scope: !80, file: !9, line: 44, column: 9)
!88 = !DILocation(line: 44, column: 33, scope: !87)
!89 = !DILocation(line: 44, column: 31, scope: !87)
!90 = !DILocation(line: 44, column: 9, scope: !80)
!91 = !DILocation(line: 45, column: 17, scope: !92)
!92 = distinct !DILexicalBlock(scope: !93, file: !9, line: 45, column: 17)
!93 = distinct !DILexicalBlock(scope: !87, file: !9, line: 44, column: 41)
!94 = !DILocation(line: 45, column: 21, scope: !92)
!95 = !DILocation(line: 45, column: 26, scope: !92)
!96 = !DILocation(line: 45, column: 30, scope: !92)
!97 = !DILocation(line: 45, column: 24, scope: !92)
!98 = !DILocation(line: 45, column: 17, scope: !93)
!99 = !DILocation(line: 46, column: 22, scope: !100)
!100 = distinct !DILexicalBlock(scope: !92, file: !9, line: 45, column: 34)
!101 = !DILocation(line: 47, column: 13, scope: !100)
!102 = !DILocation(line: 48, column: 9, scope: !93)
!103 = !DILocation(line: 44, column: 36, scope: !87)
!104 = !DILocation(line: 44, column: 9, scope: !87)
!105 = distinct !{!105, !90, !106}
!106 = !DILocation(line: 48, column: 9, scope: !80)
!107 = !DILocation(line: 49, column: 5, scope: !81)
!108 = !DILocation(line: 43, column: 28, scope: !75)
!109 = !DILocation(line: 43, column: 5, scope: !75)
!110 = distinct !{!110, !78, !111}
!111 = !DILocation(line: 49, column: 5, scope: !71)
!112 = !DILocation(line: 51, column: 19, scope: !14)
!113 = !DILocation(line: 51, column: 14, scope: !14)
!114 = !DILocation(line: 51, column: 12, scope: !14)
!115 = !DILocation(line: 53, column: 10, scope: !14)
!116 = !DILocation(line: 53, column: 5, scope: !14)
!117 = !DILocation(line: 55, column: 5, scope: !14)
!118 = !DILocation(line: 56, column: 5, scope: !14)
!119 = !DILocation(line: 57, column: 1, scope: !14)
!120 = !DILocalVariable(name: "arr", scope: !121, file: !9, line: 33, type: !6)
!121 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !122, retainedNodes: !4)
!122 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !123, splitDebugInlining: false, nameTableKind: None)
!123 = !{!124}
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(name: "result", scope: !122, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!126 = !DILocalVariable(name: "i", scope: !127, file: !9, line: 43, type: !7)
!127 = distinct !DILexicalBlock(scope: !128, file: !9, line: 43, column: 5)
!128 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !129, retainedNodes: !4)
!129 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !130, splitDebugInlining: false, nameTableKind: None)
!130 = !{!131}
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(name: "result", scope: !129, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)

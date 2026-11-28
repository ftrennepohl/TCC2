; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_above_mean.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_above_mean.c"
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
  %value = alloca i32, align 4
  %mean = alloca i32, align 4
  %count_above = alloca i32, align 4
  %i9 = alloca i32, align 4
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

for.cond:                                         ; preds = %for.inc, %if.end2
  %21 = load i32, i32* @x
  %22 = load i32, i32* @y
  %23 = sub i32 %21, 1
  %24 = mul i32 %21, %23
  %25 = urem i32 %24, 2
  %26 = icmp eq i32 %25, 0
  %27 = icmp slt i32 %22, 10
  %28 = or i1 %26, %27
  br i1 %28, label %originalBB38, label %originalBB38alteredBB

originalBB38:                                     ; preds = %for.cond, %originalBB38alteredBB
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
  br i1 %38, label %originalBBpart240, label %originalBB38alteredBB

originalBBpart240:                                ; preds = %originalBB38
  br i1 %cmp3, label %for.body, label %for.end, !dbg !55

for.body:                                         ; preds = %originalBBpart240
  call void @llvm.dbg.declare(metadata i32* %value, metadata !56, metadata !DIExpression()), !dbg !58
  %39 = load i8**, i8*** %argv.addr, align 8, !dbg !59
  %40 = load i32, i32* %i, align 4, !dbg !60
  %add = add nsw i32 %40, 1, !dbg !61
  %idxprom = sext i32 %add to i64, !dbg !59
  %arrayidx = getelementptr inbounds i8*, i8** %39, i64 %idxprom, !dbg !59
  %41 = load i8*, i8** %arrayidx, align 8, !dbg !59
  %call5 = call i32 @atoi(i8* %41), !dbg !62
  store i32 %call5, i32* %value, align 4, !dbg !58
  %42 = load i32, i32* %value, align 4, !dbg !63
  %43 = load i32*, i32** %values, align 8, !dbg !64
  %44 = load i32, i32* %i, align 4, !dbg !65
  %idxprom6 = sext i32 %44 to i64, !dbg !64
  %arrayidx7 = getelementptr inbounds i32, i32* %43, i64 %idxprom6, !dbg !64
  store i32 %42, i32* %arrayidx7, align 4, !dbg !66
  %45 = load i32, i32* %value, align 4, !dbg !67
  %46 = load i32, i32* %sum, align 4, !dbg !68
  %add8 = add nsw i32 %46, %45, !dbg !68
  store i32 %add8, i32* %sum, align 4, !dbg !68
  br label %for.inc, !dbg !69

for.inc:                                          ; preds = %for.body
  %47 = load i32, i32* %i, align 4, !dbg !70
  %inc = add nsw i32 %47, 1, !dbg !70
  store i32 %inc, i32* %i, align 4, !dbg !70
  br label %for.cond, !dbg !71, !llvm.loop !72

for.end:                                          ; preds = %originalBBpart240
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !74, metadata !DIExpression()), !dbg !75
  %48 = load i32, i32* @x
  %49 = load i32, i32* @y
  %50 = sub i32 %48, 1
  %51 = mul i32 %48, %50
  %52 = urem i32 %51, 2
  %53 = icmp eq i32 %52, 0
  %54 = icmp slt i32 %49, 10
  %55 = or i1 %53, %54
  br i1 %55, label %originalBB42, label %originalBB42alteredBB

originalBB42:                                     ; preds = %for.end, %originalBB42alteredBB
  %56 = load i32, i32* %sum, align 4, !dbg !76
  %57 = load i32, i32* %n, align 4, !dbg !77
  %div = sdiv i32 %56, %57, !dbg !78
  store i32 %div, i32* %mean, align 4, !dbg !75
  call void @llvm.dbg.declare(metadata i32* %count_above, metadata !79, metadata !DIExpression()), !dbg !80
  store i32 0, i32* %count_above, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata i32* %i9, metadata !81, metadata !DIExpression()), !dbg !83
  store i32 0, i32* %i9, align 4, !dbg !83
  %58 = load i32, i32* @x
  %59 = load i32, i32* @y
  %60 = sub i32 %58, 1
  %61 = mul i32 %58, %60
  %62 = urem i32 %61, 2
  %63 = icmp eq i32 %62, 0
  %64 = icmp slt i32 %59, 10
  %65 = or i1 %63, %64
  br i1 %65, label %originalBBpart253, label %originalBB42alteredBB

originalBBpart253:                                ; preds = %originalBB42
  br label %for.cond10, !dbg !84

for.cond10:                                       ; preds = %originalBBpart286, %originalBBpart253
  %66 = load i32, i32* @x
  %67 = load i32, i32* @y
  %68 = sub i32 %66, 1
  %69 = mul i32 %66, %68
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %67, 10
  %73 = or i1 %71, %72
  br i1 %73, label %originalBB55, label %originalBB55alteredBB

originalBB55:                                     ; preds = %for.cond10, %originalBB55alteredBB
  %74 = load i32, i32* %i9, align 4, !dbg !85
  %75 = load i32, i32* %n, align 4, !dbg !87
  %cmp11 = icmp slt i32 %74, %75, !dbg !88
  %76 = load i32, i32* @x
  %77 = load i32, i32* @y
  %78 = sub i32 %76, 1
  %79 = mul i32 %76, %78
  %80 = urem i32 %79, 2
  %81 = icmp eq i32 %80, 0
  %82 = icmp slt i32 %77, 10
  %83 = or i1 %81, %82
  br i1 %83, label %originalBBpart257, label %originalBB55alteredBB

originalBBpart257:                                ; preds = %originalBB55
  br i1 %cmp11, label %for.body13, label %for.end23, !dbg !89

for.body13:                                       ; preds = %originalBBpart257
  %84 = load i32*, i32** %values, align 8, !dbg !90
  %85 = load i32, i32* %i9, align 4, !dbg !93
  %idxprom14 = sext i32 %85 to i64, !dbg !90
  %arrayidx15 = getelementptr inbounds i32, i32* %84, i64 %idxprom14, !dbg !90
  %86 = load i32, i32* %arrayidx15, align 4, !dbg !90
  %87 = load i32, i32* %mean, align 4, !dbg !94
  %cmp16 = icmp sgt i32 %86, %87, !dbg !95
  br i1 %cmp16, label %if.then18, label %if.end20, !dbg !96

if.then18:                                        ; preds = %for.body13
  %88 = load i32, i32* @x
  %89 = load i32, i32* @y
  %90 = sub i32 %88, 1
  %91 = mul i32 %88, %90
  %92 = urem i32 %91, 2
  %93 = icmp eq i32 %92, 0
  %94 = icmp slt i32 %89, 10
  %95 = or i1 %93, %94
  br i1 %95, label %originalBB59, label %originalBB59alteredBB

originalBB59:                                     ; preds = %if.then18, %originalBB59alteredBB
  %96 = load i32, i32* %count_above, align 4, !dbg !97
  %inc19 = add nsw i32 %96, 1, !dbg !97
  store i32 %inc19, i32* %count_above, align 4, !dbg !97
  %97 = load i32, i32* @x
  %98 = load i32, i32* @y
  %99 = sub i32 %97, 1
  %100 = mul i32 %97, %99
  %101 = urem i32 %100, 2
  %102 = icmp eq i32 %101, 0
  %103 = icmp slt i32 %98, 10
  %104 = or i1 %102, %103
  br i1 %104, label %originalBBpart275, label %originalBB59alteredBB

originalBBpart275:                                ; preds = %originalBB59
  br label %if.end20, !dbg !99

if.end20:                                         ; preds = %originalBBpart275, %for.body13
  br label %for.inc21, !dbg !100

for.inc21:                                        ; preds = %if.end20
  %105 = load i32, i32* @x
  %106 = load i32, i32* @y
  %107 = sub i32 %105, 1
  %108 = mul i32 %105, %107
  %109 = urem i32 %108, 2
  %110 = icmp eq i32 %109, 0
  %111 = icmp slt i32 %106, 10
  %112 = or i1 %110, %111
  br i1 %112, label %originalBB77, label %originalBB77alteredBB

originalBB77:                                     ; preds = %for.inc21, %originalBB77alteredBB
  %113 = load i32, i32* %i9, align 4, !dbg !101
  %inc22 = add nsw i32 %113, 1, !dbg !101
  store i32 %inc22, i32* %i9, align 4, !dbg !101
  %114 = load i32, i32* @x
  %115 = load i32, i32* @y
  %116 = sub i32 %114, 1
  %117 = mul i32 %114, %116
  %118 = urem i32 %117, 2
  %119 = icmp eq i32 %118, 0
  %120 = icmp slt i32 %115, 10
  %121 = or i1 %119, %120
  br i1 %121, label %originalBBpart286, label %originalBB77alteredBB

originalBBpart286:                                ; preds = %originalBB77
  br label %for.cond10, !dbg !102, !llvm.loop !103

for.end23:                                        ; preds = %originalBBpart257
  %122 = load i32, i32* %count_above, align 4, !dbg !105
  store i32 %122, i32* @result, align 4, !dbg !106
  %123 = load i32*, i32** %values, align 8, !dbg !107
  %124 = bitcast i32* %123 to i8*, !dbg !107
  call void @free(i8* %124), !dbg !108
  %call24 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !109
  store i32 0, i32* %retval, align 4, !dbg !110
  br label %return, !dbg !110

return:                                           ; preds = %for.end23, %if.then1, %if.then
  %125 = load i32, i32* %retval, align 4, !dbg !111
  ret i32 %125, !dbg !111

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %126 = load i32, i32* %argc.addr, align 4, !dbg !32
  %_ = sub i32 0, %126
  %gen = add i32 %_, 1
  %subalteredBB = sub nsw i32 %126, 1, !dbg !33
  store i32 %subalteredBB, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !112, metadata !DIExpression()), !dbg !35
  %127 = load i32, i32* %n, align 4, !dbg !36
  %convalteredBB = sext i32 %127 to i64, !dbg !36
  %_25 = shl i64 %convalteredBB, 4
  %_26 = sub i64 0, %convalteredBB
  %gen27 = add i64 %_26, 4
  %_28 = sub i64 0, %convalteredBB
  %gen29 = add i64 %_28, 4
  %_30 = sub i64 %convalteredBB, 4
  %gen31 = mul i64 %_30, 4
  %_32 = sub i64 0, %convalteredBB
  %gen33 = add i64 %_32, 4
  %_34 = sub i64 0, %convalteredBB
  %gen35 = add i64 %_34, 4
  %_36 = sub i64 0, %convalteredBB
  %gen37 = add i64 %_36, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !37
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !38
  %128 = bitcast i8* %callalteredBB to i32*, !dbg !39
  store i32* %128, i32** %values, align 8, !dbg !35
  %129 = load i32*, i32** %values, align 8, !dbg !40
  %toboolalteredBB = icmp ne i32* %129, null, !dbg !40
  br label %originalBB

originalBB38alteredBB:                            ; preds = %originalBB38, %for.cond
  %130 = load i32, i32* %i, align 4, !dbg !51
  %131 = load i32, i32* %n, align 4, !dbg !53
  %cmp3alteredBB = icmp slt i32 %130, %131, !dbg !54
  br label %originalBB38

originalBB42alteredBB:                            ; preds = %originalBB42, %for.end
  %132 = load i32, i32* %sum, align 4, !dbg !76
  %133 = load i32, i32* %n, align 4, !dbg !77
  %_43 = shl i32 %132, %133
  %_44 = sub i32 %132, %133
  %gen45 = mul i32 %_44, %133
  %_46 = shl i32 %132, %133
  %_47 = sub i32 %132, %133
  %gen48 = mul i32 %_47, %133
  %_49 = shl i32 %132, %133
  %_50 = shl i32 %132, %133
  %_51 = shl i32 %132, %133
  %divalteredBB = sdiv i32 %132, %133, !dbg !78
  store i32 %divalteredBB, i32* %mean, align 4, !dbg !75
  call void @llvm.dbg.declare(metadata !4, metadata !118, metadata !DIExpression()), !dbg !80
  store i32 0, i32* %count_above, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata !4, metadata !124, metadata !DIExpression()), !dbg !83
  store i32 0, i32* %i9, align 4, !dbg !83
  br label %originalBB42

originalBB55alteredBB:                            ; preds = %originalBB55, %for.cond10
  %134 = load i32, i32* %i9, align 4, !dbg !85
  %135 = load i32, i32* %n, align 4, !dbg !87
  %cmp11alteredBB = icmp slt i32 %134, %135, !dbg !88
  br label %originalBB55

originalBB59alteredBB:                            ; preds = %originalBB59, %if.then18
  %136 = load i32, i32* %count_above, align 4, !dbg !97
  %_60 = sub i32 0, %136
  %gen61 = add i32 %_60, 1
  %_62 = sub i32 %136, 1
  %gen63 = mul i32 %_62, 1
  %_64 = shl i32 %136, 1
  %_65 = shl i32 %136, 1
  %_66 = sub i32 0, %136
  %gen67 = add i32 %_66, 1
  %_68 = sub i32 %136, 1
  %gen69 = mul i32 %_68, 1
  %_70 = sub i32 0, %136
  %gen71 = add i32 %_70, 1
  %_72 = sub i32 0, %136
  %gen73 = add i32 %_72, 1
  %inc19alteredBB = add nsw i32 %136, 1, !dbg !97
  store i32 %inc19alteredBB, i32* %count_above, align 4, !dbg !97
  br label %originalBB59

originalBB77alteredBB:                            ; preds = %originalBB77, %for.inc21
  %137 = load i32, i32* %i9, align 4, !dbg !101
  %_78 = sub i32 %137, 1
  %gen79 = mul i32 %_78, 1
  %_80 = sub i32 %137, 1
  %gen81 = mul i32 %_80, 1
  %_82 = shl i32 %137, 1
  %_83 = sub i32 0, %137
  %gen84 = add i32 %_83, 1
  %inc22alteredBB = add nsw i32 %137, 1, !dbg !101
  store i32 %inc22alteredBB, i32* %i9, align 4, !dbg !101
  br label %originalBB77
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_above_mean.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/count_above_mean.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 25, type: !7)
!21 = !DILocation(line: 25, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 25, type: !17)
!23 = !DILocation(line: 25, column: 26, scope: !14)
!24 = !DILocation(line: 26, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 26, column: 9)
!26 = !DILocation(line: 26, column: 14, scope: !25)
!27 = !DILocation(line: 26, column: 9, scope: !14)
!28 = !DILocation(line: 27, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !25, file: !9, line: 26, column: 20)
!30 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 30, type: !7)
!31 = !DILocation(line: 30, column: 9, scope: !14)
!32 = !DILocation(line: 30, column: 13, scope: !14)
!33 = !DILocation(line: 30, column: 18, scope: !14)
!34 = !DILocalVariable(name: "values", scope: !14, file: !9, line: 31, type: !6)
!35 = !DILocation(line: 31, column: 10, scope: !14)
!36 = !DILocation(line: 31, column: 33, scope: !14)
!37 = !DILocation(line: 31, column: 35, scope: !14)
!38 = !DILocation(line: 31, column: 26, scope: !14)
!39 = !DILocation(line: 31, column: 19, scope: !14)
!40 = !DILocation(line: 32, column: 10, scope: !41)
!41 = distinct !DILexicalBlock(scope: !14, file: !9, line: 32, column: 9)
!42 = !DILocation(line: 32, column: 9, scope: !14)
!43 = !DILocation(line: 33, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !41, file: !9, line: 32, column: 18)
!45 = !DILocalVariable(name: "sum", scope: !14, file: !9, line: 36, type: !7)
!46 = !DILocation(line: 36, column: 9, scope: !14)
!47 = !DILocalVariable(name: "i", scope: !48, file: !9, line: 37, type: !7)
!48 = distinct !DILexicalBlock(scope: !14, file: !9, line: 37, column: 5)
!49 = !DILocation(line: 37, column: 14, scope: !48)
!50 = !DILocation(line: 37, column: 10, scope: !48)
!51 = !DILocation(line: 37, column: 21, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !9, line: 37, column: 5)
!53 = !DILocation(line: 37, column: 25, scope: !52)
!54 = !DILocation(line: 37, column: 23, scope: !52)
!55 = !DILocation(line: 37, column: 5, scope: !48)
!56 = !DILocalVariable(name: "value", scope: !57, file: !9, line: 38, type: !7)
!57 = distinct !DILexicalBlock(scope: !52, file: !9, line: 37, column: 33)
!58 = !DILocation(line: 38, column: 13, scope: !57)
!59 = !DILocation(line: 38, column: 26, scope: !57)
!60 = !DILocation(line: 38, column: 31, scope: !57)
!61 = !DILocation(line: 38, column: 33, scope: !57)
!62 = !DILocation(line: 38, column: 21, scope: !57)
!63 = !DILocation(line: 39, column: 21, scope: !57)
!64 = !DILocation(line: 39, column: 9, scope: !57)
!65 = !DILocation(line: 39, column: 16, scope: !57)
!66 = !DILocation(line: 39, column: 19, scope: !57)
!67 = !DILocation(line: 40, column: 16, scope: !57)
!68 = !DILocation(line: 40, column: 13, scope: !57)
!69 = !DILocation(line: 41, column: 5, scope: !57)
!70 = !DILocation(line: 37, column: 28, scope: !52)
!71 = !DILocation(line: 37, column: 5, scope: !52)
!72 = distinct !{!72, !55, !73}
!73 = !DILocation(line: 41, column: 5, scope: !48)
!74 = !DILocalVariable(name: "mean", scope: !14, file: !9, line: 43, type: !7)
!75 = !DILocation(line: 43, column: 9, scope: !14)
!76 = !DILocation(line: 43, column: 16, scope: !14)
!77 = !DILocation(line: 43, column: 22, scope: !14)
!78 = !DILocation(line: 43, column: 20, scope: !14)
!79 = !DILocalVariable(name: "count_above", scope: !14, file: !9, line: 45, type: !7)
!80 = !DILocation(line: 45, column: 9, scope: !14)
!81 = !DILocalVariable(name: "i", scope: !82, file: !9, line: 46, type: !7)
!82 = distinct !DILexicalBlock(scope: !14, file: !9, line: 46, column: 5)
!83 = !DILocation(line: 46, column: 14, scope: !82)
!84 = !DILocation(line: 46, column: 10, scope: !82)
!85 = !DILocation(line: 46, column: 21, scope: !86)
!86 = distinct !DILexicalBlock(scope: !82, file: !9, line: 46, column: 5)
!87 = !DILocation(line: 46, column: 25, scope: !86)
!88 = !DILocation(line: 46, column: 23, scope: !86)
!89 = !DILocation(line: 46, column: 5, scope: !82)
!90 = !DILocation(line: 47, column: 13, scope: !91)
!91 = distinct !DILexicalBlock(scope: !92, file: !9, line: 47, column: 13)
!92 = distinct !DILexicalBlock(scope: !86, file: !9, line: 46, column: 33)
!93 = !DILocation(line: 47, column: 20, scope: !91)
!94 = !DILocation(line: 47, column: 25, scope: !91)
!95 = !DILocation(line: 47, column: 23, scope: !91)
!96 = !DILocation(line: 47, column: 13, scope: !92)
!97 = !DILocation(line: 48, column: 24, scope: !98)
!98 = distinct !DILexicalBlock(scope: !91, file: !9, line: 47, column: 31)
!99 = !DILocation(line: 49, column: 9, scope: !98)
!100 = !DILocation(line: 50, column: 5, scope: !92)
!101 = !DILocation(line: 46, column: 28, scope: !86)
!102 = !DILocation(line: 46, column: 5, scope: !86)
!103 = distinct !{!103, !89, !104}
!104 = !DILocation(line: 50, column: 5, scope: !82)
!105 = !DILocation(line: 52, column: 14, scope: !14)
!106 = !DILocation(line: 52, column: 12, scope: !14)
!107 = !DILocation(line: 54, column: 10, scope: !14)
!108 = !DILocation(line: 54, column: 5, scope: !14)
!109 = !DILocation(line: 56, column: 5, scope: !14)
!110 = !DILocation(line: 58, column: 5, scope: !14)
!111 = !DILocation(line: 59, column: 1, scope: !14)
!112 = !DILocalVariable(name: "values", scope: !113, file: !9, line: 31, type: !6)
!113 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !114, retainedNodes: !4)
!114 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !115, splitDebugInlining: false, nameTableKind: None)
!115 = !{!116}
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(name: "result", scope: !114, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!118 = !DILocalVariable(name: "count_above", scope: !119, file: !9, line: 45, type: !7)
!119 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !120, retainedNodes: !4)
!120 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !121, splitDebugInlining: false, nameTableKind: None)
!121 = !{!122}
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(name: "result", scope: !120, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!124 = !DILocalVariable(name: "i", scope: !125, file: !9, line: 46, type: !7)
!125 = distinct !DILexicalBlock(scope: !119, file: !9, line: 46, column: 5)

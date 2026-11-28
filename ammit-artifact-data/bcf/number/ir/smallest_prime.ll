; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_prime(i32 %n) #0 !dbg !12 {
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
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %8 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp sle i32 %8, 1, !dbg !19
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

if.then:                                          ; preds = %originalBBpart2
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %if.then, %originalBB12alteredBB
  store i32 0, i32* %retval, align 4, !dbg !21
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart214, label %originalBB12alteredBB

originalBBpart214:                                ; preds = %originalBB12
  br label %return, !dbg !21

if.end:                                           ; preds = %originalBBpart2
  %33 = load i32, i32* %n.addr, align 4, !dbg !23
  %cmp1 = icmp eq i32 %33, 2, !dbg !25
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !26

if.then2:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !27
  br label %return, !dbg !27

if.end3:                                          ; preds = %if.end
  %34 = load i32, i32* %n.addr, align 4, !dbg !29
  %rem = srem i32 %34, 2, !dbg !31
  %cmp4 = icmp eq i32 %rem, 0, !dbg !32
  br i1 %cmp4, label %if.then5, label %if.end6, !dbg !33

if.then5:                                         ; preds = %if.end3
  store i32 0, i32* %retval, align 4, !dbg !34
  br label %return, !dbg !34

if.end6:                                          ; preds = %if.end3
  call void @llvm.dbg.declare(metadata i32* %i, metadata !36, metadata !DIExpression()), !dbg !38
  store i32 3, i32* %i, align 4, !dbg !38
  br label %for.cond, !dbg !39

for.cond:                                         ; preds = %for.inc, %if.end6
  %35 = load i32, i32* %i, align 4, !dbg !40
  %36 = load i32, i32* %i, align 4, !dbg !42
  %mul = mul nsw i32 %35, %36, !dbg !43
  %37 = load i32, i32* %n.addr, align 4, !dbg !44
  %cmp7 = icmp sle i32 %mul, %37, !dbg !45
  br i1 %cmp7, label %for.body, label %for.end, !dbg !46

for.body:                                         ; preds = %for.cond
  %38 = load i32, i32* %n.addr, align 4, !dbg !47
  %39 = load i32, i32* %i, align 4, !dbg !50
  %rem8 = srem i32 %38, %39, !dbg !51
  %cmp9 = icmp eq i32 %rem8, 0, !dbg !52
  br i1 %cmp9, label %if.then10, label %if.end11, !dbg !53

if.then10:                                        ; preds = %for.body
  store i32 0, i32* %retval, align 4, !dbg !54
  br label %return, !dbg !54

if.end11:                                         ; preds = %for.body
  br label %for.inc, !dbg !56

for.inc:                                          ; preds = %if.end11
  %40 = load i32, i32* %i, align 4, !dbg !57
  %add = add nsw i32 %40, 2, !dbg !57
  store i32 %add, i32* %i, align 4, !dbg !57
  br label %for.cond, !dbg !58, !llvm.loop !59

for.end:                                          ; preds = %for.cond
  %41 = load i32, i32* @x
  %42 = load i32, i32* @y
  %43 = sub i32 %41, 1
  %44 = mul i32 %41, %43
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %42, 10
  %48 = or i1 %46, %47
  br i1 %48, label %originalBB16, label %originalBB16alteredBB

originalBB16:                                     ; preds = %for.end, %originalBB16alteredBB
  store i32 1, i32* %retval, align 4, !dbg !61
  %49 = load i32, i32* @x
  %50 = load i32, i32* @y
  %51 = sub i32 %49, 1
  %52 = mul i32 %49, %51
  %53 = urem i32 %52, 2
  %54 = icmp eq i32 %53, 0
  %55 = icmp slt i32 %50, 10
  %56 = or i1 %54, %55
  br i1 %56, label %originalBBpart218, label %originalBB16alteredBB

originalBBpart218:                                ; preds = %originalBB16
  br label %return, !dbg !61

return:                                           ; preds = %originalBBpart218, %if.then10, %if.then5, %if.then2, %originalBBpart214
  %57 = load i32, i32* %retval, align 4, !dbg !62
  ret i32 %57, !dbg !62

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %n.addralteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  store i32 %n, i32* %n.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addralteredBB, metadata !63, metadata !DIExpression()), !dbg !16
  %58 = load i32, i32* %n.addralteredBB, align 4, !dbg !17
  %cmpalteredBB = icmp sle i32 %58, 1, !dbg !19
  br label %originalBB

originalBB12alteredBB:                            ; preds = %originalBB12, %if.then
  store i32 0, i32* %retval, align 4, !dbg !21
  br label %originalBB12

originalBB16alteredBB:                            ; preds = %originalBB16, %for.end
  store i32 1, i32* %retval, align 4, !dbg !61
  br label %originalBB16
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !69 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %smallest_prime = alloca i32, align 4
  %found = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !75, metadata !DIExpression()), !dbg !76
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !77, metadata !DIExpression()), !dbg !78
  %0 = load i32, i32* %argc.addr, align 4, !dbg !79
  %cmp = icmp sle i32 %0, 1, !dbg !81
  br i1 %cmp, label %if.then, label %if.end, !dbg !82

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !83
  br label %return, !dbg !83

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %smallest_prime, metadata !85, metadata !DIExpression()), !dbg !86
  %1 = load i32, i32* @x.1
  %2 = load i32, i32* @y.2
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end, %originalBBalteredBB
  store i32 0, i32* %smallest_prime, align 4, !dbg !86
  call void @llvm.dbg.declare(metadata i32* %found, metadata !87, metadata !DIExpression()), !dbg !88
  store i32 0, i32* %found, align 4, !dbg !88
  call void @llvm.dbg.declare(metadata i32* %i, metadata !89, metadata !DIExpression()), !dbg !91
  store i32 1, i32* %i, align 4, !dbg !91
  %9 = load i32, i32* @x.1
  %10 = load i32, i32* @y.2
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %for.cond, !dbg !92

for.cond:                                         ; preds = %for.inc, %originalBBpart2
  %17 = load i32, i32* %i, align 4, !dbg !93
  %18 = load i32, i32* %argc.addr, align 4, !dbg !95
  %cmp1 = icmp slt i32 %17, %18, !dbg !96
  br i1 %cmp1, label %for.body, label %for.end, !dbg !97

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !98, metadata !DIExpression()), !dbg !100
  %19 = load i8**, i8*** %argv.addr, align 8, !dbg !101
  %20 = load i32, i32* %i, align 4, !dbg !102
  %idxprom = sext i32 %20 to i64, !dbg !101
  %arrayidx = getelementptr inbounds i8*, i8** %19, i64 %idxprom, !dbg !101
  %21 = load i8*, i8** %arrayidx, align 8, !dbg !101
  %call = call i32 @atoi(i8* %21), !dbg !103
  store i32 %call, i32* %value, align 4, !dbg !100
  %22 = load i32, i32* %value, align 4, !dbg !104
  %call2 = call i32 @is_prime(i32 %22), !dbg !106
  %tobool = icmp ne i32 %call2, 0, !dbg !106
  br i1 %tobool, label %if.then3, label %if.end8, !dbg !107

if.then3:                                         ; preds = %for.body
  %23 = load i32, i32* %found, align 4, !dbg !108
  %tobool4 = icmp ne i32 %23, 0, !dbg !108
  br i1 %tobool4, label %lor.lhs.false, label %if.then6, !dbg !111

lor.lhs.false:                                    ; preds = %if.then3
  %24 = load i32, i32* @x.1
  %25 = load i32, i32* @y.2
  %26 = sub i32 %24, 1
  %27 = mul i32 %24, %26
  %28 = urem i32 %27, 2
  %29 = icmp eq i32 %28, 0
  %30 = icmp slt i32 %25, 10
  %31 = or i1 %29, %30
  br i1 %31, label %originalBB13, label %originalBB13alteredBB

originalBB13:                                     ; preds = %lor.lhs.false, %originalBB13alteredBB
  %32 = load i32, i32* %value, align 4, !dbg !112
  %33 = load i32, i32* %smallest_prime, align 4, !dbg !113
  %cmp5 = icmp slt i32 %32, %33, !dbg !114
  %34 = load i32, i32* @x.1
  %35 = load i32, i32* @y.2
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart215, label %originalBB13alteredBB

originalBBpart215:                                ; preds = %originalBB13
  br i1 %cmp5, label %if.then6, label %if.end7, !dbg !115

if.then6:                                         ; preds = %originalBBpart215, %if.then3
  %42 = load i32, i32* @x.1
  %43 = load i32, i32* @y.2
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBB17, label %originalBB17alteredBB

originalBB17:                                     ; preds = %if.then6, %originalBB17alteredBB
  %50 = load i32, i32* %value, align 4, !dbg !116
  store i32 %50, i32* %smallest_prime, align 4, !dbg !118
  store i32 1, i32* %found, align 4, !dbg !119
  %51 = load i32, i32* @x.1
  %52 = load i32, i32* @y.2
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart219, label %originalBB17alteredBB

originalBBpart219:                                ; preds = %originalBB17
  br label %if.end7, !dbg !120

if.end7:                                          ; preds = %originalBBpart219, %originalBBpart215
  br label %if.end8, !dbg !121

if.end8:                                          ; preds = %if.end7, %for.body
  br label %for.inc, !dbg !122

for.inc:                                          ; preds = %if.end8
  %59 = load i32, i32* %i, align 4, !dbg !123
  %inc = add nsw i32 %59, 1, !dbg !123
  store i32 %inc, i32* %i, align 4, !dbg !123
  br label %for.cond, !dbg !124, !llvm.loop !125

for.end:                                          ; preds = %for.cond
  %60 = load i32, i32* %found, align 4, !dbg !127
  %tobool9 = icmp ne i32 %60, 0, !dbg !127
  br i1 %tobool9, label %if.then10, label %if.else, !dbg !129

if.then10:                                        ; preds = %for.end
  %61 = load i32, i32* @x.1
  %62 = load i32, i32* @y.2
  %63 = sub i32 %61, 1
  %64 = mul i32 %61, %63
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %62, 10
  %68 = or i1 %66, %67
  br i1 %68, label %originalBB21, label %originalBB21alteredBB

originalBB21:                                     ; preds = %if.then10, %originalBB21alteredBB
  %69 = load i32, i32* %smallest_prime, align 4, !dbg !130
  store i32 %69, i32* @result, align 4, !dbg !132
  %70 = load i32, i32* @x.1
  %71 = load i32, i32* @y.2
  %72 = sub i32 %70, 1
  %73 = mul i32 %70, %72
  %74 = urem i32 %73, 2
  %75 = icmp eq i32 %74, 0
  %76 = icmp slt i32 %71, 10
  %77 = or i1 %75, %76
  br i1 %77, label %originalBBpart223, label %originalBB21alteredBB

originalBBpart223:                                ; preds = %originalBB21
  br label %if.end11, !dbg !133

if.else:                                          ; preds = %for.end
  %78 = load i32, i32* @x.1
  %79 = load i32, i32* @y.2
  %80 = sub i32 %78, 1
  %81 = mul i32 %78, %80
  %82 = urem i32 %81, 2
  %83 = icmp eq i32 %82, 0
  %84 = icmp slt i32 %79, 10
  %85 = or i1 %83, %84
  br i1 %85, label %originalBB25, label %originalBB25alteredBB

originalBB25:                                     ; preds = %if.else, %originalBB25alteredBB
  store i32 -1, i32* @result, align 4, !dbg !134
  %86 = load i32, i32* @x.1
  %87 = load i32, i32* @y.2
  %88 = sub i32 %86, 1
  %89 = mul i32 %86, %88
  %90 = urem i32 %89, 2
  %91 = icmp eq i32 %90, 0
  %92 = icmp slt i32 %87, 10
  %93 = or i1 %91, %92
  br i1 %93, label %originalBBpart227, label %originalBB25alteredBB

originalBBpart227:                                ; preds = %originalBB25
  br label %if.end11

if.end11:                                         ; preds = %originalBBpart227, %originalBBpart223
  %call12 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !136
  store i32 0, i32* %retval, align 4, !dbg !137
  br label %return, !dbg !137

return:                                           ; preds = %if.end11, %if.then
  %94 = load i32, i32* %retval, align 4, !dbg !138
  ret i32 %94, !dbg !138

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  store i32 0, i32* %smallest_prime, align 4, !dbg !86
  call void @llvm.dbg.declare(metadata !4, metadata !139, metadata !DIExpression()), !dbg !88
  store i32 0, i32* %found, align 4, !dbg !88
  call void @llvm.dbg.declare(metadata !4, metadata !145, metadata !DIExpression()), !dbg !91
  store i32 1, i32* %i, align 4, !dbg !91
  br label %originalBB

originalBB13alteredBB:                            ; preds = %originalBB13, %lor.lhs.false
  %95 = load i32, i32* %value, align 4, !dbg !112
  %96 = load i32, i32* %smallest_prime, align 4, !dbg !113
  %cmp5alteredBB = icmp slt i32 %95, %96, !dbg !114
  br label %originalBB13

originalBB17alteredBB:                            ; preds = %originalBB17, %if.then6
  %97 = load i32, i32* %value, align 4, !dbg !116
  store i32 %97, i32* %smallest_prime, align 4, !dbg !118
  store i32 1, i32* %found, align 4, !dbg !119
  br label %originalBB17

originalBB21alteredBB:                            ; preds = %originalBB21, %if.then10
  %98 = load i32, i32* %smallest_prime, align 4, !dbg !130
  store i32 %98, i32* @result, align 4, !dbg !132
  br label %originalBB21

originalBB25alteredBB:                            ; preds = %originalBB25, %if.else
  store i32 -1, i32* @result, align 4, !dbg !134
  br label %originalBB25
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/smallest_prime.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/smallest_prime.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_prime", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 18, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 23, column: 9, scope: !12)
!21 = !DILocation(line: 24, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 17)
!23 = !DILocation(line: 26, column: 9, scope: !24)
!24 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!25 = !DILocation(line: 26, column: 11, scope: !24)
!26 = !DILocation(line: 26, column: 9, scope: !12)
!27 = !DILocation(line: 27, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !24, file: !6, line: 26, column: 17)
!29 = !DILocation(line: 29, column: 9, scope: !30)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 9)
!31 = !DILocation(line: 29, column: 11, scope: !30)
!32 = !DILocation(line: 29, column: 15, scope: !30)
!33 = !DILocation(line: 29, column: 9, scope: !12)
!34 = !DILocation(line: 30, column: 9, scope: !35)
!35 = distinct !DILexicalBlock(scope: !30, file: !6, line: 29, column: 21)
!36 = !DILocalVariable(name: "i", scope: !37, file: !6, line: 32, type: !7)
!37 = distinct !DILexicalBlock(scope: !12, file: !6, line: 32, column: 5)
!38 = !DILocation(line: 32, column: 14, scope: !37)
!39 = !DILocation(line: 32, column: 10, scope: !37)
!40 = !DILocation(line: 32, column: 21, scope: !41)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 32, column: 5)
!42 = !DILocation(line: 32, column: 25, scope: !41)
!43 = !DILocation(line: 32, column: 23, scope: !41)
!44 = !DILocation(line: 32, column: 30, scope: !41)
!45 = !DILocation(line: 32, column: 27, scope: !41)
!46 = !DILocation(line: 32, column: 5, scope: !37)
!47 = !DILocation(line: 33, column: 13, scope: !48)
!48 = distinct !DILexicalBlock(scope: !49, file: !6, line: 33, column: 13)
!49 = distinct !DILexicalBlock(scope: !41, file: !6, line: 32, column: 41)
!50 = !DILocation(line: 33, column: 17, scope: !48)
!51 = !DILocation(line: 33, column: 15, scope: !48)
!52 = !DILocation(line: 33, column: 19, scope: !48)
!53 = !DILocation(line: 33, column: 13, scope: !49)
!54 = !DILocation(line: 34, column: 13, scope: !55)
!55 = distinct !DILexicalBlock(scope: !48, file: !6, line: 33, column: 25)
!56 = !DILocation(line: 36, column: 5, scope: !49)
!57 = !DILocation(line: 32, column: 35, scope: !41)
!58 = !DILocation(line: 32, column: 5, scope: !41)
!59 = distinct !{!59, !46, !60}
!60 = !DILocation(line: 36, column: 5, scope: !37)
!61 = !DILocation(line: 37, column: 5, scope: !12)
!62 = !DILocation(line: 38, column: 1, scope: !12)
!63 = !DILocalVariable(name: "n", arg: 1, scope: !64, file: !6, line: 22, type: !7)
!64 = distinct !DISubprogram(name: "is_prime", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !65, retainedNodes: !4)
!65 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !66, splitDebugInlining: false, nameTableKind: None)
!66 = !{!67}
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "result", scope: !65, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!69 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 40, type: !70, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!70 = !DISubroutineType(types: !71)
!71 = !{!7, !7, !72}
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 64)
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!74 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!75 = !DILocalVariable(name: "argc", arg: 1, scope: !69, file: !6, line: 40, type: !7)
!76 = !DILocation(line: 40, column: 14, scope: !69)
!77 = !DILocalVariable(name: "argv", arg: 2, scope: !69, file: !6, line: 40, type: !72)
!78 = !DILocation(line: 40, column: 26, scope: !69)
!79 = !DILocation(line: 41, column: 9, scope: !80)
!80 = distinct !DILexicalBlock(scope: !69, file: !6, line: 41, column: 9)
!81 = !DILocation(line: 41, column: 14, scope: !80)
!82 = !DILocation(line: 41, column: 9, scope: !69)
!83 = !DILocation(line: 42, column: 9, scope: !84)
!84 = distinct !DILexicalBlock(scope: !80, file: !6, line: 41, column: 20)
!85 = !DILocalVariable(name: "smallest_prime", scope: !69, file: !6, line: 45, type: !7)
!86 = !DILocation(line: 45, column: 9, scope: !69)
!87 = !DILocalVariable(name: "found", scope: !69, file: !6, line: 46, type: !7)
!88 = !DILocation(line: 46, column: 9, scope: !69)
!89 = !DILocalVariable(name: "i", scope: !90, file: !6, line: 48, type: !7)
!90 = distinct !DILexicalBlock(scope: !69, file: !6, line: 48, column: 5)
!91 = !DILocation(line: 48, column: 14, scope: !90)
!92 = !DILocation(line: 48, column: 10, scope: !90)
!93 = !DILocation(line: 48, column: 21, scope: !94)
!94 = distinct !DILexicalBlock(scope: !90, file: !6, line: 48, column: 5)
!95 = !DILocation(line: 48, column: 25, scope: !94)
!96 = !DILocation(line: 48, column: 23, scope: !94)
!97 = !DILocation(line: 48, column: 5, scope: !90)
!98 = !DILocalVariable(name: "value", scope: !99, file: !6, line: 49, type: !7)
!99 = distinct !DILexicalBlock(scope: !94, file: !6, line: 48, column: 36)
!100 = !DILocation(line: 49, column: 13, scope: !99)
!101 = !DILocation(line: 49, column: 26, scope: !99)
!102 = !DILocation(line: 49, column: 31, scope: !99)
!103 = !DILocation(line: 49, column: 21, scope: !99)
!104 = !DILocation(line: 50, column: 22, scope: !105)
!105 = distinct !DILexicalBlock(scope: !99, file: !6, line: 50, column: 13)
!106 = !DILocation(line: 50, column: 13, scope: !105)
!107 = !DILocation(line: 50, column: 13, scope: !99)
!108 = !DILocation(line: 51, column: 18, scope: !109)
!109 = distinct !DILexicalBlock(scope: !110, file: !6, line: 51, column: 17)
!110 = distinct !DILexicalBlock(scope: !105, file: !6, line: 50, column: 30)
!111 = !DILocation(line: 51, column: 24, scope: !109)
!112 = !DILocation(line: 51, column: 27, scope: !109)
!113 = !DILocation(line: 51, column: 35, scope: !109)
!114 = !DILocation(line: 51, column: 33, scope: !109)
!115 = !DILocation(line: 51, column: 17, scope: !110)
!116 = !DILocation(line: 52, column: 34, scope: !117)
!117 = distinct !DILexicalBlock(scope: !109, file: !6, line: 51, column: 51)
!118 = !DILocation(line: 52, column: 32, scope: !117)
!119 = !DILocation(line: 53, column: 23, scope: !117)
!120 = !DILocation(line: 54, column: 13, scope: !117)
!121 = !DILocation(line: 55, column: 9, scope: !110)
!122 = !DILocation(line: 56, column: 5, scope: !99)
!123 = !DILocation(line: 48, column: 31, scope: !94)
!124 = !DILocation(line: 48, column: 5, scope: !94)
!125 = distinct !{!125, !97, !126}
!126 = !DILocation(line: 56, column: 5, scope: !90)
!127 = !DILocation(line: 58, column: 9, scope: !128)
!128 = distinct !DILexicalBlock(scope: !69, file: !6, line: 58, column: 9)
!129 = !DILocation(line: 58, column: 9, scope: !69)
!130 = !DILocation(line: 59, column: 18, scope: !131)
!131 = distinct !DILexicalBlock(scope: !128, file: !6, line: 58, column: 16)
!132 = !DILocation(line: 59, column: 16, scope: !131)
!133 = !DILocation(line: 60, column: 5, scope: !131)
!134 = !DILocation(line: 61, column: 16, scope: !135)
!135 = distinct !DILexicalBlock(scope: !128, file: !6, line: 60, column: 12)
!136 = !DILocation(line: 64, column: 5, scope: !69)
!137 = !DILocation(line: 66, column: 5, scope: !69)
!138 = !DILocation(line: 67, column: 1, scope: !69)
!139 = !DILocalVariable(name: "found", scope: !140, file: !6, line: 46, type: !7)
!140 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 40, type: !70, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !141, retainedNodes: !4)
!141 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !142, splitDebugInlining: false, nameTableKind: None)
!142 = !{!143}
!143 = !DIGlobalVariableExpression(var: !144, expr: !DIExpression())
!144 = distinct !DIGlobalVariable(name: "result", scope: !141, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!145 = !DILocalVariable(name: "i", scope: !146, file: !6, line: 48, type: !7)
!146 = distinct !DILexicalBlock(scope: !140, file: !6, line: 48, column: 5)

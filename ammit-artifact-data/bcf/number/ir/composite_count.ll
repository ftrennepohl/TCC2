; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/composite_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/composite_count.c"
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
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp sle i32 %0, 1, !dbg !19
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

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
  store i32 0, i32* %retval, align 4, !dbg !21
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
  br label %return, !dbg !21

if.end:                                           ; preds = %entry
  %17 = load i32, i32* %n.addr, align 4, !dbg !23
  %cmp1 = icmp eq i32 %17, 2, !dbg !25
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !26

if.then2:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !27
  br label %return, !dbg !27

if.end3:                                          ; preds = %if.end
  %18 = load i32, i32* %n.addr, align 4, !dbg !29
  %rem = srem i32 %18, 2, !dbg !31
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
  %19 = load i32, i32* %i, align 4, !dbg !40
  %20 = load i32, i32* %i, align 4, !dbg !42
  %mul = mul nsw i32 %19, %20, !dbg !43
  %21 = load i32, i32* %n.addr, align 4, !dbg !44
  %cmp7 = icmp sle i32 %mul, %21, !dbg !45
  br i1 %cmp7, label %for.body, label %for.end, !dbg !46

for.body:                                         ; preds = %for.cond
  %22 = load i32, i32* %n.addr, align 4, !dbg !47
  %23 = load i32, i32* %i, align 4, !dbg !50
  %rem8 = srem i32 %22, %23, !dbg !51
  %cmp9 = icmp eq i32 %rem8, 0, !dbg !52
  br i1 %cmp9, label %if.then10, label %if.end11, !dbg !53

if.then10:                                        ; preds = %for.body
  %24 = load i32, i32* @x
  %25 = load i32, i32* @y
  %26 = sub i32 %24, 1
  %27 = mul i32 %24, %26
  %28 = urem i32 %27, 2
  %29 = icmp eq i32 %28, 0
  %30 = icmp slt i32 %25, 10
  %31 = or i1 %29, %30
  br i1 %31, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %if.then10, %originalBB12alteredBB
  store i32 0, i32* %retval, align 4, !dbg !54
  %32 = load i32, i32* @x
  %33 = load i32, i32* @y
  %34 = sub i32 %32, 1
  %35 = mul i32 %32, %34
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %33, 10
  %39 = or i1 %37, %38
  br i1 %39, label %originalBBpart214, label %originalBB12alteredBB

originalBBpart214:                                ; preds = %originalBB12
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

return:                                           ; preds = %originalBBpart218, %originalBBpart214, %if.then5, %if.then2, %originalBBpart2
  %57 = load i32, i32* @x
  %58 = load i32, i32* @y
  %59 = sub i32 %57, 1
  %60 = mul i32 %57, %59
  %61 = urem i32 %60, 2
  %62 = icmp eq i32 %61, 0
  %63 = icmp slt i32 %58, 10
  %64 = or i1 %62, %63
  br i1 %64, label %originalBB20, label %originalBB20alteredBB

originalBB20:                                     ; preds = %return, %originalBB20alteredBB
  %65 = load i32, i32* %retval, align 4, !dbg !62
  %66 = load i32, i32* @x
  %67 = load i32, i32* @y
  %68 = sub i32 %66, 1
  %69 = mul i32 %66, %68
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %67, 10
  %73 = or i1 %71, %72
  br i1 %73, label %originalBBpart222, label %originalBB20alteredBB

originalBBpart222:                                ; preds = %originalBB20
  ret i32 %65, !dbg !62

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 0, i32* %retval, align 4, !dbg !21
  br label %originalBB

originalBB12alteredBB:                            ; preds = %originalBB12, %if.then10
  store i32 0, i32* %retval, align 4, !dbg !54
  br label %originalBB12

originalBB16alteredBB:                            ; preds = %originalBB16, %for.end
  store i32 1, i32* %retval, align 4, !dbg !61
  br label %originalBB16

originalBB20alteredBB:                            ; preds = %originalBB20, %return
  %74 = load i32, i32* %retval, align 4, !dbg !62
  br label %originalBB20
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !63 {
entry:
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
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
  %composite_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !69, metadata !DIExpression()), !dbg !70
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !71, metadata !DIExpression()), !dbg !72
  %8 = load i32, i32* %argc.addr, align 4, !dbg !73
  %cmp = icmp sle i32 %8, 1, !dbg !75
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !76

if.then:                                          ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !77
  br label %return, !dbg !77

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %composite_count, metadata !79, metadata !DIExpression()), !dbg !80
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB8, label %originalBB8alteredBB

originalBB8:                                      ; preds = %if.end, %originalBB8alteredBB
  store i32 0, i32* %composite_count, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata i32* %i, metadata !81, metadata !DIExpression()), !dbg !83
  store i32 1, i32* %i, align 4, !dbg !83
  %25 = load i32, i32* @x.1
  %26 = load i32, i32* @y.2
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart210, label %originalBB8alteredBB

originalBBpart210:                                ; preds = %originalBB8
  br label %for.cond, !dbg !84

for.cond:                                         ; preds = %for.inc, %originalBBpart210
  %33 = load i32, i32* %i, align 4, !dbg !85
  %34 = load i32, i32* %argc.addr, align 4, !dbg !87
  %cmp1 = icmp slt i32 %33, %34, !dbg !88
  br i1 %cmp1, label %for.body, label %for.end, !dbg !89

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !90, metadata !DIExpression()), !dbg !92
  %35 = load i8**, i8*** %argv.addr, align 8, !dbg !93
  %36 = load i32, i32* %i, align 4, !dbg !94
  %idxprom = sext i32 %36 to i64, !dbg !93
  %arrayidx = getelementptr inbounds i8*, i8** %35, i64 %idxprom, !dbg !93
  %37 = load i8*, i8** %arrayidx, align 8, !dbg !93
  %call = call i32 @atoi(i8* %37), !dbg !95
  store i32 %call, i32* %value, align 4, !dbg !92
  %38 = load i32, i32* %value, align 4, !dbg !96
  %cmp2 = icmp sgt i32 %38, 1, !dbg !98
  br i1 %cmp2, label %land.lhs.true, label %if.end5, !dbg !99

land.lhs.true:                                    ; preds = %for.body
  %39 = load i32, i32* %value, align 4, !dbg !100
  %call3 = call i32 @is_prime(i32 %39), !dbg !101
  %tobool = icmp ne i32 %call3, 0, !dbg !101
  br i1 %tobool, label %if.end5, label %if.then4, !dbg !102

if.then4:                                         ; preds = %land.lhs.true
  %40 = load i32, i32* %composite_count, align 4, !dbg !103
  %inc = add nsw i32 %40, 1, !dbg !103
  store i32 %inc, i32* %composite_count, align 4, !dbg !103
  br label %if.end5, !dbg !105

if.end5:                                          ; preds = %if.then4, %land.lhs.true, %for.body
  %41 = load i32, i32* @x.1
  %42 = load i32, i32* @y.2
  %43 = sub i32 %41, 1
  %44 = mul i32 %41, %43
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %42, 10
  %48 = or i1 %46, %47
  br i1 %48, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %if.end5, %originalBB12alteredBB
  %49 = load i32, i32* @x.1
  %50 = load i32, i32* @y.2
  %51 = sub i32 %49, 1
  %52 = mul i32 %49, %51
  %53 = urem i32 %52, 2
  %54 = icmp eq i32 %53, 0
  %55 = icmp slt i32 %50, 10
  %56 = or i1 %54, %55
  br i1 %56, label %originalBBpart214, label %originalBB12alteredBB

originalBBpart214:                                ; preds = %originalBB12
  br label %for.inc, !dbg !106

for.inc:                                          ; preds = %originalBBpart214
  %57 = load i32, i32* %i, align 4, !dbg !107
  %inc6 = add nsw i32 %57, 1, !dbg !107
  store i32 %inc6, i32* %i, align 4, !dbg !107
  br label %for.cond, !dbg !108, !llvm.loop !109

for.end:                                          ; preds = %for.cond
  %58 = load i32, i32* %composite_count, align 4, !dbg !111
  store i32 %58, i32* @result, align 4, !dbg !112
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !113
  store i32 0, i32* %retval, align 4, !dbg !114
  br label %return, !dbg !114

return:                                           ; preds = %for.end, %if.then
  %59 = load i32, i32* %retval, align 4, !dbg !115
  ret i32 %59, !dbg !115

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %composite_countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !116, metadata !DIExpression()), !dbg !70
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !122, metadata !DIExpression()), !dbg !72
  %60 = load i32, i32* %argc.addralteredBB, align 4, !dbg !73
  %cmpalteredBB = icmp sle i32 %60, 1, !dbg !75
  br label %originalBB

originalBB8alteredBB:                             ; preds = %originalBB8, %if.end
  store i32 0, i32* %composite_count, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata !4, metadata !123, metadata !DIExpression()), !dbg !83
  store i32 1, i32* %i, align 4, !dbg !83
  br label %originalBB8

originalBB12alteredBB:                            ; preds = %originalBB12, %if.end5
  br label %originalBB12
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/composite_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/composite_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_prime", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 23, type: !7)
!16 = !DILocation(line: 23, column: 18, scope: !12)
!17 = !DILocation(line: 24, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 24, column: 9)
!19 = !DILocation(line: 24, column: 11, scope: !18)
!20 = !DILocation(line: 24, column: 9, scope: !12)
!21 = !DILocation(line: 25, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 24, column: 17)
!23 = !DILocation(line: 27, column: 9, scope: !24)
!24 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!25 = !DILocation(line: 27, column: 11, scope: !24)
!26 = !DILocation(line: 27, column: 9, scope: !12)
!27 = !DILocation(line: 28, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !24, file: !6, line: 27, column: 17)
!29 = !DILocation(line: 30, column: 9, scope: !30)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 9)
!31 = !DILocation(line: 30, column: 11, scope: !30)
!32 = !DILocation(line: 30, column: 15, scope: !30)
!33 = !DILocation(line: 30, column: 9, scope: !12)
!34 = !DILocation(line: 31, column: 9, scope: !35)
!35 = distinct !DILexicalBlock(scope: !30, file: !6, line: 30, column: 21)
!36 = !DILocalVariable(name: "i", scope: !37, file: !6, line: 33, type: !7)
!37 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!38 = !DILocation(line: 33, column: 14, scope: !37)
!39 = !DILocation(line: 33, column: 10, scope: !37)
!40 = !DILocation(line: 33, column: 21, scope: !41)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 33, column: 5)
!42 = !DILocation(line: 33, column: 25, scope: !41)
!43 = !DILocation(line: 33, column: 23, scope: !41)
!44 = !DILocation(line: 33, column: 30, scope: !41)
!45 = !DILocation(line: 33, column: 27, scope: !41)
!46 = !DILocation(line: 33, column: 5, scope: !37)
!47 = !DILocation(line: 34, column: 13, scope: !48)
!48 = distinct !DILexicalBlock(scope: !49, file: !6, line: 34, column: 13)
!49 = distinct !DILexicalBlock(scope: !41, file: !6, line: 33, column: 41)
!50 = !DILocation(line: 34, column: 17, scope: !48)
!51 = !DILocation(line: 34, column: 15, scope: !48)
!52 = !DILocation(line: 34, column: 19, scope: !48)
!53 = !DILocation(line: 34, column: 13, scope: !49)
!54 = !DILocation(line: 35, column: 13, scope: !55)
!55 = distinct !DILexicalBlock(scope: !48, file: !6, line: 34, column: 25)
!56 = !DILocation(line: 37, column: 5, scope: !49)
!57 = !DILocation(line: 33, column: 35, scope: !41)
!58 = !DILocation(line: 33, column: 5, scope: !41)
!59 = distinct !{!59, !46, !60}
!60 = !DILocation(line: 37, column: 5, scope: !37)
!61 = !DILocation(line: 38, column: 5, scope: !12)
!62 = !DILocation(line: 39, column: 1, scope: !12)
!63 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !64, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!64 = !DISubroutineType(types: !65)
!65 = !{!7, !7, !66}
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64)
!68 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!69 = !DILocalVariable(name: "argc", arg: 1, scope: !63, file: !6, line: 41, type: !7)
!70 = !DILocation(line: 41, column: 14, scope: !63)
!71 = !DILocalVariable(name: "argv", arg: 2, scope: !63, file: !6, line: 41, type: !66)
!72 = !DILocation(line: 41, column: 26, scope: !63)
!73 = !DILocation(line: 42, column: 9, scope: !74)
!74 = distinct !DILexicalBlock(scope: !63, file: !6, line: 42, column: 9)
!75 = !DILocation(line: 42, column: 14, scope: !74)
!76 = !DILocation(line: 42, column: 9, scope: !63)
!77 = !DILocation(line: 43, column: 9, scope: !78)
!78 = distinct !DILexicalBlock(scope: !74, file: !6, line: 42, column: 20)
!79 = !DILocalVariable(name: "composite_count", scope: !63, file: !6, line: 46, type: !7)
!80 = !DILocation(line: 46, column: 9, scope: !63)
!81 = !DILocalVariable(name: "i", scope: !82, file: !6, line: 48, type: !7)
!82 = distinct !DILexicalBlock(scope: !63, file: !6, line: 48, column: 5)
!83 = !DILocation(line: 48, column: 14, scope: !82)
!84 = !DILocation(line: 48, column: 10, scope: !82)
!85 = !DILocation(line: 48, column: 21, scope: !86)
!86 = distinct !DILexicalBlock(scope: !82, file: !6, line: 48, column: 5)
!87 = !DILocation(line: 48, column: 25, scope: !86)
!88 = !DILocation(line: 48, column: 23, scope: !86)
!89 = !DILocation(line: 48, column: 5, scope: !82)
!90 = !DILocalVariable(name: "value", scope: !91, file: !6, line: 49, type: !7)
!91 = distinct !DILexicalBlock(scope: !86, file: !6, line: 48, column: 36)
!92 = !DILocation(line: 49, column: 13, scope: !91)
!93 = !DILocation(line: 49, column: 26, scope: !91)
!94 = !DILocation(line: 49, column: 31, scope: !91)
!95 = !DILocation(line: 49, column: 21, scope: !91)
!96 = !DILocation(line: 50, column: 13, scope: !97)
!97 = distinct !DILexicalBlock(scope: !91, file: !6, line: 50, column: 13)
!98 = !DILocation(line: 50, column: 19, scope: !97)
!99 = !DILocation(line: 50, column: 23, scope: !97)
!100 = !DILocation(line: 50, column: 36, scope: !97)
!101 = !DILocation(line: 50, column: 27, scope: !97)
!102 = !DILocation(line: 50, column: 13, scope: !91)
!103 = !DILocation(line: 51, column: 28, scope: !104)
!104 = distinct !DILexicalBlock(scope: !97, file: !6, line: 50, column: 44)
!105 = !DILocation(line: 52, column: 9, scope: !104)
!106 = !DILocation(line: 53, column: 5, scope: !91)
!107 = !DILocation(line: 48, column: 31, scope: !86)
!108 = !DILocation(line: 48, column: 5, scope: !86)
!109 = distinct !{!109, !89, !110}
!110 = !DILocation(line: 53, column: 5, scope: !82)
!111 = !DILocation(line: 55, column: 14, scope: !63)
!112 = !DILocation(line: 55, column: 12, scope: !63)
!113 = !DILocation(line: 57, column: 5, scope: !63)
!114 = !DILocation(line: 59, column: 5, scope: !63)
!115 = !DILocation(line: 60, column: 1, scope: !63)
!116 = !DILocalVariable(name: "argc", arg: 1, scope: !117, file: !6, line: 41, type: !7)
!117 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !64, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !118, retainedNodes: !4)
!118 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !119, splitDebugInlining: false, nameTableKind: None)
!119 = !{!120}
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(name: "result", scope: !118, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!122 = !DILocalVariable(name: "argv", arg: 2, scope: !117, file: !6, line: 41, type: !66)
!123 = !DILocalVariable(name: "i", scope: !124, file: !6, line: 48, type: !7)
!124 = distinct !DILexicalBlock(scope: !125, file: !6, line: 48, column: 5)
!125 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !64, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !126, retainedNodes: !4)
!126 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !127, splitDebugInlining: false, nameTableKind: None)
!127 = !{!128}
!128 = !DIGlobalVariableExpression(var: !129, expr: !DIExpression())
!129 = distinct !DIGlobalVariable(name: "result", scope: !126, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)

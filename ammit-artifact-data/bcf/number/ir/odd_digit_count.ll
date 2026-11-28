; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/odd_digit_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/odd_digit_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @digit_count(i32 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp eq i32 %0, 0, !dbg !19
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !21
  br label %return, !dbg !21

if.end:                                           ; preds = %entry
  %1 = load i32, i32* %n.addr, align 4, !dbg !23
  %cmp1 = icmp slt i32 %1, 0, !dbg !25
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !26

if.then2:                                         ; preds = %if.end
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, 1
  %5 = mul i32 %2, %4
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  %8 = icmp slt i32 %3, 10
  %9 = or i1 %7, %8
  br i1 %9, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then2, %originalBBalteredBB
  %10 = load i32, i32* %n.addr, align 4, !dbg !27
  %sub = sub nsw i32 0, %10, !dbg !29
  store i32 %sub, i32* %n.addr, align 4, !dbg !30
  %11 = load i32, i32* @x
  %12 = load i32, i32* @y
  %13 = sub i32 %11, 1
  %14 = mul i32 %11, %13
  %15 = urem i32 %14, 2
  %16 = icmp eq i32 %15, 0
  %17 = icmp slt i32 %12, 10
  %18 = or i1 %16, %17
  br i1 %18, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %if.end3, !dbg !31

if.end3:                                          ; preds = %originalBBpart2, %if.end
  call void @llvm.dbg.declare(metadata i32* %count, metadata !32, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %count, align 4, !dbg !33
  br label %while.cond, !dbg !34

while.cond:                                       ; preds = %while.body, %if.end3
  %19 = load i32, i32* @x
  %20 = load i32, i32* @y
  %21 = sub i32 %19, 1
  %22 = mul i32 %19, %21
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %20, 10
  %26 = or i1 %24, %25
  br i1 %26, label %originalBB5, label %originalBB5alteredBB

originalBB5:                                      ; preds = %while.cond, %originalBB5alteredBB
  %27 = load i32, i32* %n.addr, align 4, !dbg !35
  %cmp4 = icmp sgt i32 %27, 0, !dbg !36
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 %28, 1
  %31 = mul i32 %28, %30
  %32 = urem i32 %31, 2
  %33 = icmp eq i32 %32, 0
  %34 = icmp slt i32 %29, 10
  %35 = or i1 %33, %34
  br i1 %35, label %originalBBpart27, label %originalBB5alteredBB

originalBBpart27:                                 ; preds = %originalBB5
  br i1 %cmp4, label %while.body, label %while.end, !dbg !34

while.body:                                       ; preds = %originalBBpart27
  %36 = load i32, i32* %n.addr, align 4, !dbg !37
  %div = sdiv i32 %36, 10, !dbg !39
  store i32 %div, i32* %n.addr, align 4, !dbg !40
  %37 = load i32, i32* %count, align 4, !dbg !41
  %inc = add nsw i32 %37, 1, !dbg !41
  store i32 %inc, i32* %count, align 4, !dbg !41
  br label %while.cond, !dbg !34, !llvm.loop !42

while.end:                                        ; preds = %originalBBpart27
  %38 = load i32, i32* %count, align 4, !dbg !44
  store i32 %38, i32* %retval, align 4, !dbg !45
  br label %return, !dbg !45

return:                                           ; preds = %while.end, %if.then
  %39 = load i32, i32* @x
  %40 = load i32, i32* @y
  %41 = sub i32 %39, 1
  %42 = mul i32 %39, %41
  %43 = urem i32 %42, 2
  %44 = icmp eq i32 %43, 0
  %45 = icmp slt i32 %40, 10
  %46 = or i1 %44, %45
  br i1 %46, label %originalBB9, label %originalBB9alteredBB

originalBB9:                                      ; preds = %return, %originalBB9alteredBB
  %47 = load i32, i32* %retval, align 4, !dbg !46
  %48 = load i32, i32* @x
  %49 = load i32, i32* @y
  %50 = sub i32 %48, 1
  %51 = mul i32 %48, %50
  %52 = urem i32 %51, 2
  %53 = icmp eq i32 %52, 0
  %54 = icmp slt i32 %49, 10
  %55 = or i1 %53, %54
  br i1 %55, label %originalBBpart211, label %originalBB9alteredBB

originalBBpart211:                                ; preds = %originalBB9
  ret i32 %47, !dbg !46

originalBBalteredBB:                              ; preds = %originalBB, %if.then2
  %56 = load i32, i32* %n.addr, align 4, !dbg !27
  %subalteredBB = sub nsw i32 0, %56, !dbg !29
  store i32 %subalteredBB, i32* %n.addr, align 4, !dbg !30
  br label %originalBB

originalBB5alteredBB:                             ; preds = %originalBB5, %while.cond
  %57 = load i32, i32* %n.addr, align 4, !dbg !35
  %cmp4alteredBB = icmp sgt i32 %57, 0, !dbg !36
  br label %originalBB5

originalBB9alteredBB:                             ; preds = %originalBB9, %return
  %58 = load i32, i32* %retval, align 4, !dbg !46
  br label %originalBB9
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !47 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %odd_digit_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %digits = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !53, metadata !DIExpression()), !dbg !54
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !55, metadata !DIExpression()), !dbg !56
  %0 = load i32, i32* %argc.addr, align 4, !dbg !57
  %cmp = icmp sle i32 %0, 1, !dbg !59
  br i1 %cmp, label %if.then, label %if.end, !dbg !60

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !61
  br label %return, !dbg !61

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %odd_digit_count, metadata !63, metadata !DIExpression()), !dbg !64
  store i32 0, i32* %odd_digit_count, align 4, !dbg !64
  call void @llvm.dbg.declare(metadata i32* %i, metadata !65, metadata !DIExpression()), !dbg !67
  store i32 1, i32* %i, align 4, !dbg !67
  br label %for.cond, !dbg !68

for.cond:                                         ; preds = %originalBBpart221, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !69
  %2 = load i32, i32* %argc.addr, align 4, !dbg !71
  %cmp1 = icmp slt i32 %1, %2, !dbg !72
  br i1 %cmp1, label %for.body, label %for.end, !dbg !73

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !74, metadata !DIExpression()), !dbg !76
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !77
  %4 = load i32, i32* %i, align 4, !dbg !78
  %idxprom = sext i32 %4 to i64, !dbg !77
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !77
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !77
  %call = call i32 @atoi(i8* %5), !dbg !79
  store i32 %call, i32* %value, align 4, !dbg !76
  call void @llvm.dbg.declare(metadata i32* %digits, metadata !80, metadata !DIExpression()), !dbg !81
  %6 = load i32, i32* %value, align 4, !dbg !82
  %call2 = call i32 @digit_count(i32 %6), !dbg !83
  store i32 %call2, i32* %digits, align 4, !dbg !81
  %7 = load i32, i32* %digits, align 4, !dbg !84
  %rem = srem i32 %7, 2, !dbg !86
  %cmp3 = icmp eq i32 %rem, 1, !dbg !87
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !88

if.then4:                                         ; preds = %for.body
  %8 = load i32, i32* @x.1
  %9 = load i32, i32* @y.2
  %10 = sub i32 %8, 1
  %11 = mul i32 %8, %10
  %12 = urem i32 %11, 2
  %13 = icmp eq i32 %12, 0
  %14 = icmp slt i32 %9, 10
  %15 = or i1 %13, %14
  br i1 %15, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then4, %originalBBalteredBB
  %16 = load i32, i32* %odd_digit_count, align 4, !dbg !89
  %inc = add nsw i32 %16, 1, !dbg !89
  store i32 %inc, i32* %odd_digit_count, align 4, !dbg !89
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %if.end5, !dbg !91

if.end5:                                          ; preds = %originalBBpart2, %for.body
  br label %for.inc, !dbg !92

for.inc:                                          ; preds = %if.end5
  %25 = load i32, i32* @x.1
  %26 = load i32, i32* @y.2
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBB8, label %originalBB8alteredBB

originalBB8:                                      ; preds = %for.inc, %originalBB8alteredBB
  %33 = load i32, i32* %i, align 4, !dbg !93
  %inc6 = add nsw i32 %33, 1, !dbg !93
  store i32 %inc6, i32* %i, align 4, !dbg !93
  %34 = load i32, i32* @x.1
  %35 = load i32, i32* @y.2
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart221, label %originalBB8alteredBB

originalBBpart221:                                ; preds = %originalBB8
  br label %for.cond, !dbg !94, !llvm.loop !95

for.end:                                          ; preds = %for.cond
  %42 = load i32, i32* %odd_digit_count, align 4, !dbg !97
  store i32 %42, i32* @result, align 4, !dbg !98
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !99
  store i32 0, i32* %retval, align 4, !dbg !100
  br label %return, !dbg !100

return:                                           ; preds = %for.end, %if.then
  %43 = load i32, i32* @x.1
  %44 = load i32, i32* @y.2
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBB23, label %originalBB23alteredBB

originalBB23:                                     ; preds = %return, %originalBB23alteredBB
  %51 = load i32, i32* %retval, align 4, !dbg !101
  %52 = load i32, i32* @x.1
  %53 = load i32, i32* @y.2
  %54 = sub i32 %52, 1
  %55 = mul i32 %52, %54
  %56 = urem i32 %55, 2
  %57 = icmp eq i32 %56, 0
  %58 = icmp slt i32 %53, 10
  %59 = or i1 %57, %58
  br i1 %59, label %originalBBpart225, label %originalBB23alteredBB

originalBBpart225:                                ; preds = %originalBB23
  ret i32 %51, !dbg !101

originalBBalteredBB:                              ; preds = %originalBB, %if.then4
  %60 = load i32, i32* %odd_digit_count, align 4, !dbg !89
  %_ = shl i32 %60, 1
  %incalteredBB = add nsw i32 %60, 1, !dbg !89
  store i32 %incalteredBB, i32* %odd_digit_count, align 4, !dbg !89
  br label %originalBB

originalBB8alteredBB:                             ; preds = %originalBB8, %for.inc
  %61 = load i32, i32* %i, align 4, !dbg !93
  %_9 = shl i32 %61, 1
  %_10 = sub i32 %61, 1
  %gen = mul i32 %_10, 1
  %_11 = sub i32 %61, 1
  %gen12 = mul i32 %_11, 1
  %_13 = sub i32 %61, 1
  %gen14 = mul i32 %_13, 1
  %_15 = shl i32 %61, 1
  %_16 = sub i32 %61, 1
  %gen17 = mul i32 %_16, 1
  %_18 = sub i32 %61, 1
  %gen19 = mul i32 %_18, 1
  %inc6alteredBB = add nsw i32 %61, 1, !dbg !93
  store i32 %inc6alteredBB, i32* %i, align 4, !dbg !93
  br label %originalBB8

originalBB23alteredBB:                            ; preds = %originalBB23, %return
  %62 = load i32, i32* %retval, align 4, !dbg !101
  br label %originalBB23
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/odd_digit_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/odd_digit_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "digit_count", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 23, type: !7)
!16 = !DILocation(line: 23, column: 21, scope: !12)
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
!27 = !DILocation(line: 28, column: 14, scope: !28)
!28 = distinct !DILexicalBlock(scope: !24, file: !6, line: 27, column: 16)
!29 = !DILocation(line: 28, column: 13, scope: !28)
!30 = !DILocation(line: 28, column: 11, scope: !28)
!31 = !DILocation(line: 29, column: 5, scope: !28)
!32 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 30, type: !7)
!33 = !DILocation(line: 30, column: 9, scope: !12)
!34 = !DILocation(line: 31, column: 5, scope: !12)
!35 = !DILocation(line: 31, column: 12, scope: !12)
!36 = !DILocation(line: 31, column: 14, scope: !12)
!37 = !DILocation(line: 32, column: 13, scope: !38)
!38 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 19)
!39 = !DILocation(line: 32, column: 15, scope: !38)
!40 = !DILocation(line: 32, column: 11, scope: !38)
!41 = !DILocation(line: 33, column: 14, scope: !38)
!42 = distinct !{!42, !34, !43}
!43 = !DILocation(line: 34, column: 5, scope: !12)
!44 = !DILocation(line: 35, column: 12, scope: !12)
!45 = !DILocation(line: 35, column: 5, scope: !12)
!46 = !DILocation(line: 36, column: 1, scope: !12)
!47 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 38, type: !48, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!48 = !DISubroutineType(types: !49)
!49 = !{!7, !7, !50}
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!52 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!53 = !DILocalVariable(name: "argc", arg: 1, scope: !47, file: !6, line: 38, type: !7)
!54 = !DILocation(line: 38, column: 14, scope: !47)
!55 = !DILocalVariable(name: "argv", arg: 2, scope: !47, file: !6, line: 38, type: !50)
!56 = !DILocation(line: 38, column: 26, scope: !47)
!57 = !DILocation(line: 39, column: 9, scope: !58)
!58 = distinct !DILexicalBlock(scope: !47, file: !6, line: 39, column: 9)
!59 = !DILocation(line: 39, column: 14, scope: !58)
!60 = !DILocation(line: 39, column: 9, scope: !47)
!61 = !DILocation(line: 40, column: 9, scope: !62)
!62 = distinct !DILexicalBlock(scope: !58, file: !6, line: 39, column: 20)
!63 = !DILocalVariable(name: "odd_digit_count", scope: !47, file: !6, line: 43, type: !7)
!64 = !DILocation(line: 43, column: 9, scope: !47)
!65 = !DILocalVariable(name: "i", scope: !66, file: !6, line: 45, type: !7)
!66 = distinct !DILexicalBlock(scope: !47, file: !6, line: 45, column: 5)
!67 = !DILocation(line: 45, column: 14, scope: !66)
!68 = !DILocation(line: 45, column: 10, scope: !66)
!69 = !DILocation(line: 45, column: 21, scope: !70)
!70 = distinct !DILexicalBlock(scope: !66, file: !6, line: 45, column: 5)
!71 = !DILocation(line: 45, column: 25, scope: !70)
!72 = !DILocation(line: 45, column: 23, scope: !70)
!73 = !DILocation(line: 45, column: 5, scope: !66)
!74 = !DILocalVariable(name: "value", scope: !75, file: !6, line: 46, type: !7)
!75 = distinct !DILexicalBlock(scope: !70, file: !6, line: 45, column: 36)
!76 = !DILocation(line: 46, column: 13, scope: !75)
!77 = !DILocation(line: 46, column: 26, scope: !75)
!78 = !DILocation(line: 46, column: 31, scope: !75)
!79 = !DILocation(line: 46, column: 21, scope: !75)
!80 = !DILocalVariable(name: "digits", scope: !75, file: !6, line: 47, type: !7)
!81 = !DILocation(line: 47, column: 13, scope: !75)
!82 = !DILocation(line: 47, column: 34, scope: !75)
!83 = !DILocation(line: 47, column: 22, scope: !75)
!84 = !DILocation(line: 48, column: 13, scope: !85)
!85 = distinct !DILexicalBlock(scope: !75, file: !6, line: 48, column: 13)
!86 = !DILocation(line: 48, column: 20, scope: !85)
!87 = !DILocation(line: 48, column: 24, scope: !85)
!88 = !DILocation(line: 48, column: 13, scope: !75)
!89 = !DILocation(line: 49, column: 28, scope: !90)
!90 = distinct !DILexicalBlock(scope: !85, file: !6, line: 48, column: 30)
!91 = !DILocation(line: 50, column: 9, scope: !90)
!92 = !DILocation(line: 51, column: 5, scope: !75)
!93 = !DILocation(line: 45, column: 31, scope: !70)
!94 = !DILocation(line: 45, column: 5, scope: !70)
!95 = distinct !{!95, !73, !96}
!96 = !DILocation(line: 51, column: 5, scope: !66)
!97 = !DILocation(line: 53, column: 14, scope: !47)
!98 = !DILocation(line: 53, column: 12, scope: !47)
!99 = !DILocation(line: 55, column: 5, scope: !47)
!100 = !DILocation(line: 57, column: 5, scope: !47)
!101 = !DILocation(line: 58, column: 1, scope: !47)

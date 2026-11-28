; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/square_free_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/square_free_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_square_free(i32 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %square = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp eq i32 %0, 0, !dbg !19
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !21
  br label %return, !dbg !21

if.end:                                           ; preds = %entry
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
  %9 = load i32, i32* %n.addr, align 4, !dbg !23
  %cmp1 = icmp slt i32 %9, 0, !dbg !25
  %10 = load i32, i32* @x
  %11 = load i32, i32* @y
  %12 = sub i32 %10, 1
  %13 = mul i32 %10, %12
  %14 = urem i32 %13, 2
  %15 = icmp eq i32 %14, 0
  %16 = icmp slt i32 %11, 10
  %17 = or i1 %15, %16
  br i1 %17, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp1, label %if.then2, label %if.end3, !dbg !26

if.then2:                                         ; preds = %originalBBpart2
  %18 = load i32, i32* %n.addr, align 4, !dbg !27
  %sub = sub nsw i32 0, %18, !dbg !29
  store i32 %sub, i32* %n.addr, align 4, !dbg !30
  br label %if.end3, !dbg !31

if.end3:                                          ; preds = %if.then2, %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %i, metadata !32, metadata !DIExpression()), !dbg !34
  store i32 2, i32* %i, align 4, !dbg !34
  br label %for.cond, !dbg !35

for.cond:                                         ; preds = %for.inc, %if.end3
  %19 = load i32, i32* %i, align 4, !dbg !36
  %20 = load i32, i32* %i, align 4, !dbg !38
  %mul = mul nsw i32 %19, %20, !dbg !39
  %21 = load i32, i32* %n.addr, align 4, !dbg !40
  %cmp4 = icmp sle i32 %mul, %21, !dbg !41
  br i1 %cmp4, label %for.body, label %for.end, !dbg !42

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %square, metadata !43, metadata !DIExpression()), !dbg !45
  %22 = load i32, i32* @x
  %23 = load i32, i32* @y
  %24 = sub i32 %22, 1
  %25 = mul i32 %22, %24
  %26 = urem i32 %25, 2
  %27 = icmp eq i32 %26, 0
  %28 = icmp slt i32 %23, 10
  %29 = or i1 %27, %28
  br i1 %29, label %originalBB9, label %originalBB9alteredBB

originalBB9:                                      ; preds = %for.body, %originalBB9alteredBB
  %30 = load i32, i32* %i, align 4, !dbg !46
  %31 = load i32, i32* %i, align 4, !dbg !47
  %mul5 = mul nsw i32 %30, %31, !dbg !48
  store i32 %mul5, i32* %square, align 4, !dbg !45
  %32 = load i32, i32* %n.addr, align 4, !dbg !49
  %33 = load i32, i32* %square, align 4, !dbg !51
  %rem = srem i32 %32, %33, !dbg !52
  %cmp6 = icmp eq i32 %rem, 0, !dbg !53
  %34 = load i32, i32* @x
  %35 = load i32, i32* @y
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart224, label %originalBB9alteredBB

originalBBpart224:                                ; preds = %originalBB9
  br i1 %cmp6, label %if.then7, label %if.end8, !dbg !54

if.then7:                                         ; preds = %originalBBpart224
  store i32 0, i32* %retval, align 4, !dbg !55
  br label %return, !dbg !55

if.end8:                                          ; preds = %originalBBpart224
  br label %for.inc, !dbg !57

for.inc:                                          ; preds = %if.end8
  %42 = load i32, i32* %i, align 4, !dbg !58
  %inc = add nsw i32 %42, 1, !dbg !58
  store i32 %inc, i32* %i, align 4, !dbg !58
  br label %for.cond, !dbg !59, !llvm.loop !60

for.end:                                          ; preds = %for.cond
  store i32 1, i32* %retval, align 4, !dbg !62
  br label %return, !dbg !62

return:                                           ; preds = %for.end, %if.then7, %if.then
  %43 = load i32, i32* %retval, align 4, !dbg !63
  ret i32 %43, !dbg !63

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %44 = load i32, i32* %n.addr, align 4, !dbg !23
  %cmp1alteredBB = icmp slt i32 %44, 0, !dbg !25
  br label %originalBB

originalBB9alteredBB:                             ; preds = %originalBB9, %for.body
  %45 = load i32, i32* %i, align 4, !dbg !46
  %46 = load i32, i32* %i, align 4, !dbg !47
  %_ = shl i32 %45, %46
  %_10 = sub i32 0, %45
  %gen = add i32 %_10, %46
  %_11 = shl i32 %45, %46
  %_12 = sub i32 %45, %46
  %gen13 = mul i32 %_12, %46
  %mul5alteredBB = mul nsw i32 %45, %46, !dbg !48
  store i32 %mul5alteredBB, i32* %square, align 4, !dbg !45
  %47 = load i32, i32* %n.addr, align 4, !dbg !49
  %48 = load i32, i32* %square, align 4, !dbg !51
  %_14 = sub i32 %47, %48
  %gen15 = mul i32 %_14, %48
  %_16 = shl i32 %47, %48
  %_17 = shl i32 %47, %48
  %_18 = shl i32 %47, %48
  %_19 = sub i32 %47, %48
  %gen20 = mul i32 %_19, %48
  %_21 = sub i32 %47, %48
  %gen22 = mul i32 %_21, %48
  %remalteredBB = srem i32 %47, %48, !dbg !52
  %cmp6alteredBB = icmp eq i32 %remalteredBB, 0, !dbg !53
  br label %originalBB9
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !64 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %square_free_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !70, metadata !DIExpression()), !dbg !71
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !72, metadata !DIExpression()), !dbg !73
  %0 = load i32, i32* %argc.addr, align 4, !dbg !74
  %cmp = icmp sle i32 %0, 1, !dbg !76
  br i1 %cmp, label %if.then, label %if.end, !dbg !77

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !78
  br label %return, !dbg !78

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %square_free_count, metadata !80, metadata !DIExpression()), !dbg !81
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
  store i32 0, i32* %square_free_count, align 4, !dbg !81
  call void @llvm.dbg.declare(metadata i32* %i, metadata !82, metadata !DIExpression()), !dbg !84
  store i32 1, i32* %i, align 4, !dbg !84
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
  br label %for.cond, !dbg !85

for.cond:                                         ; preds = %for.inc, %originalBBpart2
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %for.cond, %originalBB7alteredBB
  %25 = load i32, i32* %i, align 4, !dbg !86
  %26 = load i32, i32* %argc.addr, align 4, !dbg !88
  %cmp1 = icmp slt i32 %25, %26, !dbg !89
  %27 = load i32, i32* @x.1
  %28 = load i32, i32* @y.2
  %29 = sub i32 %27, 1
  %30 = mul i32 %27, %29
  %31 = urem i32 %30, 2
  %32 = icmp eq i32 %31, 0
  %33 = icmp slt i32 %28, 10
  %34 = or i1 %32, %33
  br i1 %34, label %originalBBpart29, label %originalBB7alteredBB

originalBBpart29:                                 ; preds = %originalBB7
  br i1 %cmp1, label %for.body, label %for.end, !dbg !90

for.body:                                         ; preds = %originalBBpart29
  call void @llvm.dbg.declare(metadata i32* %value, metadata !91, metadata !DIExpression()), !dbg !93
  %35 = load i8**, i8*** %argv.addr, align 8, !dbg !94
  %36 = load i32, i32* %i, align 4, !dbg !95
  %idxprom = sext i32 %36 to i64, !dbg !94
  %arrayidx = getelementptr inbounds i8*, i8** %35, i64 %idxprom, !dbg !94
  %37 = load i8*, i8** %arrayidx, align 8, !dbg !94
  %call = call i32 @atoi(i8* %37), !dbg !96
  store i32 %call, i32* %value, align 4, !dbg !93
  %38 = load i32, i32* %value, align 4, !dbg !97
  %call2 = call i32 @is_square_free(i32 %38), !dbg !99
  %tobool = icmp ne i32 %call2, 0, !dbg !99
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !100

if.then3:                                         ; preds = %for.body
  %39 = load i32, i32* %square_free_count, align 4, !dbg !101
  %inc = add nsw i32 %39, 1, !dbg !101
  store i32 %inc, i32* %square_free_count, align 4, !dbg !101
  br label %if.end4, !dbg !103

if.end4:                                          ; preds = %if.then3, %for.body
  br label %for.inc, !dbg !104

for.inc:                                          ; preds = %if.end4
  %40 = load i32, i32* %i, align 4, !dbg !105
  %inc5 = add nsw i32 %40, 1, !dbg !105
  store i32 %inc5, i32* %i, align 4, !dbg !105
  br label %for.cond, !dbg !106, !llvm.loop !107

for.end:                                          ; preds = %originalBBpart29
  %41 = load i32, i32* %square_free_count, align 4, !dbg !109
  store i32 %41, i32* @result, align 4, !dbg !110
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !111
  store i32 0, i32* %retval, align 4, !dbg !112
  br label %return, !dbg !112

return:                                           ; preds = %for.end, %if.then
  %42 = load i32, i32* %retval, align 4, !dbg !113
  ret i32 %42, !dbg !113

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  store i32 0, i32* %square_free_count, align 4, !dbg !81
  call void @llvm.dbg.declare(metadata !4, metadata !114, metadata !DIExpression()), !dbg !84
  store i32 1, i32* %i, align 4, !dbg !84
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %for.cond
  %43 = load i32, i32* %i, align 4, !dbg !86
  %44 = load i32, i32* %argc.addr, align 4, !dbg !88
  %cmp1alteredBB = icmp slt i32 %43, %44, !dbg !89
  br label %originalBB7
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/square_free_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/square_free_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_square_free", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!16 = !DILocation(line: 26, column: 24, scope: !12)
!17 = !DILocation(line: 27, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!19 = !DILocation(line: 27, column: 11, scope: !18)
!20 = !DILocation(line: 27, column: 9, scope: !12)
!21 = !DILocation(line: 28, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 27, column: 17)
!23 = !DILocation(line: 30, column: 9, scope: !24)
!24 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 9)
!25 = !DILocation(line: 30, column: 11, scope: !24)
!26 = !DILocation(line: 30, column: 9, scope: !12)
!27 = !DILocation(line: 31, column: 14, scope: !28)
!28 = distinct !DILexicalBlock(scope: !24, file: !6, line: 30, column: 16)
!29 = !DILocation(line: 31, column: 13, scope: !28)
!30 = !DILocation(line: 31, column: 11, scope: !28)
!31 = !DILocation(line: 32, column: 5, scope: !28)
!32 = !DILocalVariable(name: "i", scope: !33, file: !6, line: 33, type: !7)
!33 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!34 = !DILocation(line: 33, column: 14, scope: !33)
!35 = !DILocation(line: 33, column: 10, scope: !33)
!36 = !DILocation(line: 33, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 33, column: 5)
!38 = !DILocation(line: 33, column: 25, scope: !37)
!39 = !DILocation(line: 33, column: 23, scope: !37)
!40 = !DILocation(line: 33, column: 30, scope: !37)
!41 = !DILocation(line: 33, column: 27, scope: !37)
!42 = !DILocation(line: 33, column: 5, scope: !33)
!43 = !DILocalVariable(name: "square", scope: !44, file: !6, line: 34, type: !7)
!44 = distinct !DILexicalBlock(scope: !37, file: !6, line: 33, column: 38)
!45 = !DILocation(line: 34, column: 13, scope: !44)
!46 = !DILocation(line: 34, column: 22, scope: !44)
!47 = !DILocation(line: 34, column: 26, scope: !44)
!48 = !DILocation(line: 34, column: 24, scope: !44)
!49 = !DILocation(line: 35, column: 13, scope: !50)
!50 = distinct !DILexicalBlock(scope: !44, file: !6, line: 35, column: 13)
!51 = !DILocation(line: 35, column: 17, scope: !50)
!52 = !DILocation(line: 35, column: 15, scope: !50)
!53 = !DILocation(line: 35, column: 24, scope: !50)
!54 = !DILocation(line: 35, column: 13, scope: !44)
!55 = !DILocation(line: 36, column: 13, scope: !56)
!56 = distinct !DILexicalBlock(scope: !50, file: !6, line: 35, column: 30)
!57 = !DILocation(line: 38, column: 5, scope: !44)
!58 = !DILocation(line: 33, column: 34, scope: !37)
!59 = !DILocation(line: 33, column: 5, scope: !37)
!60 = distinct !{!60, !42, !61}
!61 = !DILocation(line: 38, column: 5, scope: !33)
!62 = !DILocation(line: 39, column: 5, scope: !12)
!63 = !DILocation(line: 40, column: 1, scope: !12)
!64 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !65, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!65 = !DISubroutineType(types: !66)
!66 = !{!7, !7, !67}
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64)
!68 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 64)
!69 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!70 = !DILocalVariable(name: "argc", arg: 1, scope: !64, file: !6, line: 42, type: !7)
!71 = !DILocation(line: 42, column: 14, scope: !64)
!72 = !DILocalVariable(name: "argv", arg: 2, scope: !64, file: !6, line: 42, type: !67)
!73 = !DILocation(line: 42, column: 26, scope: !64)
!74 = !DILocation(line: 43, column: 9, scope: !75)
!75 = distinct !DILexicalBlock(scope: !64, file: !6, line: 43, column: 9)
!76 = !DILocation(line: 43, column: 14, scope: !75)
!77 = !DILocation(line: 43, column: 9, scope: !64)
!78 = !DILocation(line: 44, column: 9, scope: !79)
!79 = distinct !DILexicalBlock(scope: !75, file: !6, line: 43, column: 20)
!80 = !DILocalVariable(name: "square_free_count", scope: !64, file: !6, line: 47, type: !7)
!81 = !DILocation(line: 47, column: 9, scope: !64)
!82 = !DILocalVariable(name: "i", scope: !83, file: !6, line: 49, type: !7)
!83 = distinct !DILexicalBlock(scope: !64, file: !6, line: 49, column: 5)
!84 = !DILocation(line: 49, column: 14, scope: !83)
!85 = !DILocation(line: 49, column: 10, scope: !83)
!86 = !DILocation(line: 49, column: 21, scope: !87)
!87 = distinct !DILexicalBlock(scope: !83, file: !6, line: 49, column: 5)
!88 = !DILocation(line: 49, column: 25, scope: !87)
!89 = !DILocation(line: 49, column: 23, scope: !87)
!90 = !DILocation(line: 49, column: 5, scope: !83)
!91 = !DILocalVariable(name: "value", scope: !92, file: !6, line: 50, type: !7)
!92 = distinct !DILexicalBlock(scope: !87, file: !6, line: 49, column: 36)
!93 = !DILocation(line: 50, column: 13, scope: !92)
!94 = !DILocation(line: 50, column: 26, scope: !92)
!95 = !DILocation(line: 50, column: 31, scope: !92)
!96 = !DILocation(line: 50, column: 21, scope: !92)
!97 = !DILocation(line: 51, column: 28, scope: !98)
!98 = distinct !DILexicalBlock(scope: !92, file: !6, line: 51, column: 13)
!99 = !DILocation(line: 51, column: 13, scope: !98)
!100 = !DILocation(line: 51, column: 13, scope: !92)
!101 = !DILocation(line: 52, column: 30, scope: !102)
!102 = distinct !DILexicalBlock(scope: !98, file: !6, line: 51, column: 36)
!103 = !DILocation(line: 53, column: 9, scope: !102)
!104 = !DILocation(line: 54, column: 5, scope: !92)
!105 = !DILocation(line: 49, column: 31, scope: !87)
!106 = !DILocation(line: 49, column: 5, scope: !87)
!107 = distinct !{!107, !90, !108}
!108 = !DILocation(line: 54, column: 5, scope: !83)
!109 = !DILocation(line: 56, column: 14, scope: !64)
!110 = !DILocation(line: 56, column: 12, scope: !64)
!111 = !DILocation(line: 58, column: 5, scope: !64)
!112 = !DILocation(line: 60, column: 5, scope: !64)
!113 = !DILocation(line: 61, column: 1, scope: !64)
!114 = !DILocalVariable(name: "i", scope: !115, file: !6, line: 49, type: !7)
!115 = distinct !DILexicalBlock(scope: !116, file: !6, line: 49, column: 5)
!116 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !65, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !117, retainedNodes: !4)
!117 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !118, splitDebugInlining: false, nameTableKind: None)
!118 = !{!119}
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(name: "result", scope: !117, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)

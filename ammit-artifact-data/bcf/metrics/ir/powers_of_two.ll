; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_power_of_two(i32 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp sle i32 %0, 0, !dbg !19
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
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB2, label %originalBB2alteredBB

originalBB2:                                      ; preds = %if.end, %originalBB2alteredBB
  %25 = load i32, i32* %n.addr, align 4, !dbg !23
  %26 = load i32, i32* %n.addr, align 4, !dbg !24
  %sub = sub nsw i32 %26, 1, !dbg !25
  %and = and i32 %25, %sub, !dbg !26
  %cmp1 = icmp eq i32 %and, 0, !dbg !27
  %conv = zext i1 %cmp1 to i32, !dbg !27
  store i32 %conv, i32* %retval, align 4, !dbg !28
  %27 = load i32, i32* @x
  %28 = load i32, i32* @y
  %29 = sub i32 %27, 1
  %30 = mul i32 %27, %29
  %31 = urem i32 %30, 2
  %32 = icmp eq i32 %31, 0
  %33 = icmp slt i32 %28, 10
  %34 = or i1 %32, %33
  br i1 %34, label %originalBBpart220, label %originalBB2alteredBB

originalBBpart220:                                ; preds = %originalBB2
  br label %return, !dbg !28

return:                                           ; preds = %originalBBpart220, %originalBBpart2
  %35 = load i32, i32* %retval, align 4, !dbg !29
  ret i32 %35, !dbg !29

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 0, i32* %retval, align 4, !dbg !21
  br label %originalBB

originalBB2alteredBB:                             ; preds = %originalBB2, %if.end
  %36 = load i32, i32* %n.addr, align 4, !dbg !23
  %37 = load i32, i32* %n.addr, align 4, !dbg !24
  %_ = shl i32 %37, 1
  %_3 = sub i32 0, %37
  %gen = add i32 %_3, 1
  %_4 = sub i32 0, %37
  %gen5 = add i32 %_4, 1
  %_6 = sub i32 0, %37
  %gen7 = add i32 %_6, 1
  %_8 = sub i32 %37, 1
  %gen9 = mul i32 %_8, 1
  %_10 = shl i32 %37, 1
  %subalteredBB = sub nsw i32 %37, 1, !dbg !25
  %_11 = shl i32 %36, %subalteredBB
  %_12 = sub i32 %36, %subalteredBB
  %gen13 = mul i32 %_12, %subalteredBB
  %_14 = sub i32 %36, %subalteredBB
  %gen15 = mul i32 %_14, %subalteredBB
  %_16 = sub i32 %36, %subalteredBB
  %gen17 = mul i32 %_16, %subalteredBB
  %_18 = shl i32 %36, %subalteredBB
  %andalteredBB = and i32 %36, %subalteredBB, !dbg !26
  %cmp1alteredBB = icmp eq i32 %andalteredBB, 0, !dbg !27
  %convalteredBB = zext i1 %cmp1alteredBB to i32, !dbg !27
  store i32 %convalteredBB, i32* %retval, align 4, !dbg !28
  br label %originalBB2
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !30 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !36, metadata !DIExpression()), !dbg !37
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !38, metadata !DIExpression()), !dbg !39
  %0 = load i32, i32* %argc.addr, align 4, !dbg !40
  %cmp = icmp sle i32 %0, 1, !dbg !42
  br i1 %cmp, label %if.then, label %if.end, !dbg !43

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !44
  br label %return, !dbg !44

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !46, metadata !DIExpression()), !dbg !47
  store i32 0, i32* %count, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata i32* %i, metadata !48, metadata !DIExpression()), !dbg !50
  store i32 1, i32* %i, align 4, !dbg !50
  br label %for.cond, !dbg !51

for.cond:                                         ; preds = %originalBBpart2, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !52
  %2 = load i32, i32* %argc.addr, align 4, !dbg !54
  %cmp1 = icmp slt i32 %1, %2, !dbg !55
  br i1 %cmp1, label %for.body, label %for.end, !dbg !56

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !57, metadata !DIExpression()), !dbg !59
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !60
  %4 = load i32, i32* %i, align 4, !dbg !61
  %idxprom = sext i32 %4 to i64, !dbg !60
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !60
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !60
  %call = call i32 @atoi(i8* %5), !dbg !62
  store i32 %call, i32* %value, align 4, !dbg !59
  %6 = load i32, i32* %value, align 4, !dbg !63
  %call2 = call i32 @is_power_of_two(i32 %6), !dbg !65
  %tobool = icmp ne i32 %call2, 0, !dbg !65
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !66

if.then3:                                         ; preds = %for.body
  %7 = load i32, i32* %count, align 4, !dbg !67
  %inc = add nsw i32 %7, 1, !dbg !67
  store i32 %inc, i32* %count, align 4, !dbg !67
  br label %if.end4, !dbg !69

if.end4:                                          ; preds = %if.then3, %for.body
  br label %for.inc, !dbg !70

for.inc:                                          ; preds = %if.end4
  %8 = load i32, i32* @x.1
  %9 = load i32, i32* @y.2
  %10 = sub i32 %8, 1
  %11 = mul i32 %8, %10
  %12 = urem i32 %11, 2
  %13 = icmp eq i32 %12, 0
  %14 = icmp slt i32 %9, 10
  %15 = or i1 %13, %14
  br i1 %15, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.inc, %originalBBalteredBB
  %16 = load i32, i32* %i, align 4, !dbg !71
  %inc5 = add nsw i32 %16, 1, !dbg !71
  store i32 %inc5, i32* %i, align 4, !dbg !71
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
  br label %for.cond, !dbg !72, !llvm.loop !73

for.end:                                          ; preds = %for.cond
  %25 = load i32, i32* @x.1
  %26 = load i32, i32* @y.2
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %for.end, %originalBB7alteredBB
  %33 = load i32, i32* %count, align 4, !dbg !75
  store i32 %33, i32* @result, align 4, !dbg !76
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !77
  store i32 0, i32* %retval, align 4, !dbg !78
  %34 = load i32, i32* @x.1
  %35 = load i32, i32* @y.2
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart29, label %originalBB7alteredBB

originalBBpart29:                                 ; preds = %originalBB7
  br label %return, !dbg !78

return:                                           ; preds = %originalBBpart29, %if.then
  %42 = load i32, i32* @x.1
  %43 = load i32, i32* @y.2
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBB11, label %originalBB11alteredBB

originalBB11:                                     ; preds = %return, %originalBB11alteredBB
  %50 = load i32, i32* %retval, align 4, !dbg !79
  %51 = load i32, i32* @x.1
  %52 = load i32, i32* @y.2
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart213, label %originalBB11alteredBB

originalBBpart213:                                ; preds = %originalBB11
  ret i32 %50, !dbg !79

originalBBalteredBB:                              ; preds = %originalBB, %for.inc
  %59 = load i32, i32* %i, align 4, !dbg !71
  %_ = sub i32 0, %59
  %gen = add i32 %_, 1
  %inc5alteredBB = add nsw i32 %59, 1, !dbg !71
  store i32 %inc5alteredBB, i32* %i, align 4, !dbg !71
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %for.end
  %60 = load i32, i32* %count, align 4, !dbg !75
  store i32 %60, i32* @result, align 4, !dbg !76
  %call6alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !77
  store i32 0, i32* %retval, align 4, !dbg !78
  br label %originalBB7

originalBB11alteredBB:                            ; preds = %originalBB11, %return
  %61 = load i32, i32* %retval, align 4, !dbg !79
  br label %originalBB11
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/powers_of_two.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_power_of_two", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 25, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 23, column: 9, scope: !12)
!21 = !DILocation(line: 24, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 17)
!23 = !DILocation(line: 27, column: 13, scope: !12)
!24 = !DILocation(line: 27, column: 18, scope: !12)
!25 = !DILocation(line: 27, column: 20, scope: !12)
!26 = !DILocation(line: 27, column: 15, scope: !12)
!27 = !DILocation(line: 27, column: 26, scope: !12)
!28 = !DILocation(line: 27, column: 5, scope: !12)
!29 = !DILocation(line: 28, column: 1, scope: !12)
!30 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 30, type: !31, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!31 = !DISubroutineType(types: !32)
!32 = !{!7, !7, !33}
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!35 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!36 = !DILocalVariable(name: "argc", arg: 1, scope: !30, file: !6, line: 30, type: !7)
!37 = !DILocation(line: 30, column: 14, scope: !30)
!38 = !DILocalVariable(name: "argv", arg: 2, scope: !30, file: !6, line: 30, type: !33)
!39 = !DILocation(line: 30, column: 26, scope: !30)
!40 = !DILocation(line: 31, column: 9, scope: !41)
!41 = distinct !DILexicalBlock(scope: !30, file: !6, line: 31, column: 9)
!42 = !DILocation(line: 31, column: 14, scope: !41)
!43 = !DILocation(line: 31, column: 9, scope: !30)
!44 = !DILocation(line: 32, column: 9, scope: !45)
!45 = distinct !DILexicalBlock(scope: !41, file: !6, line: 31, column: 20)
!46 = !DILocalVariable(name: "count", scope: !30, file: !6, line: 35, type: !7)
!47 = !DILocation(line: 35, column: 9, scope: !30)
!48 = !DILocalVariable(name: "i", scope: !49, file: !6, line: 37, type: !7)
!49 = distinct !DILexicalBlock(scope: !30, file: !6, line: 37, column: 5)
!50 = !DILocation(line: 37, column: 14, scope: !49)
!51 = !DILocation(line: 37, column: 10, scope: !49)
!52 = !DILocation(line: 37, column: 21, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !6, line: 37, column: 5)
!54 = !DILocation(line: 37, column: 25, scope: !53)
!55 = !DILocation(line: 37, column: 23, scope: !53)
!56 = !DILocation(line: 37, column: 5, scope: !49)
!57 = !DILocalVariable(name: "value", scope: !58, file: !6, line: 38, type: !7)
!58 = distinct !DILexicalBlock(scope: !53, file: !6, line: 37, column: 36)
!59 = !DILocation(line: 38, column: 13, scope: !58)
!60 = !DILocation(line: 38, column: 26, scope: !58)
!61 = !DILocation(line: 38, column: 31, scope: !58)
!62 = !DILocation(line: 38, column: 21, scope: !58)
!63 = !DILocation(line: 39, column: 29, scope: !64)
!64 = distinct !DILexicalBlock(scope: !58, file: !6, line: 39, column: 13)
!65 = !DILocation(line: 39, column: 13, scope: !64)
!66 = !DILocation(line: 39, column: 13, scope: !58)
!67 = !DILocation(line: 40, column: 18, scope: !68)
!68 = distinct !DILexicalBlock(scope: !64, file: !6, line: 39, column: 37)
!69 = !DILocation(line: 41, column: 9, scope: !68)
!70 = !DILocation(line: 42, column: 5, scope: !58)
!71 = !DILocation(line: 37, column: 31, scope: !53)
!72 = !DILocation(line: 37, column: 5, scope: !53)
!73 = distinct !{!73, !56, !74}
!74 = !DILocation(line: 42, column: 5, scope: !49)
!75 = !DILocation(line: 45, column: 14, scope: !30)
!76 = !DILocation(line: 45, column: 12, scope: !30)
!77 = !DILocation(line: 47, column: 5, scope: !30)
!78 = !DILocation(line: 49, column: 5, scope: !30)
!79 = !DILocation(line: 50, column: 1, scope: !30)

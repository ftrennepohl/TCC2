; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/perfect_squares.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/perfect_squares.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_perfect_square(i32 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %x = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp slt i32 %0, 0, !dbg !19
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !21
  br label %return, !dbg !21

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %x, metadata !23, metadata !DIExpression()), !dbg !24
  store i32 0, i32* %x, align 4, !dbg !24
  br label %while.cond, !dbg !25

while.cond:                                       ; preds = %originalBBpart2, %if.end
  %1 = load i32, i32* %x, align 4, !dbg !26
  %2 = load i32, i32* %x, align 4, !dbg !27
  %mul = mul nsw i32 %1, %2, !dbg !28
  %3 = load i32, i32* %n.addr, align 4, !dbg !29
  %cmp1 = icmp slt i32 %mul, %3, !dbg !30
  br i1 %cmp1, label %while.body, label %while.end, !dbg !25

while.body:                                       ; preds = %while.cond
  %4 = load i32, i32* @x
  %5 = load i32, i32* @y
  %6 = sub i32 %4, 1
  %7 = mul i32 %4, %6
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %5, 10
  %11 = or i1 %9, %10
  br i1 %11, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %while.body, %originalBBalteredBB
  %12 = load i32, i32* %x, align 4, !dbg !31
  %inc = add nsw i32 %12, 1, !dbg !31
  store i32 %inc, i32* %x, align 4, !dbg !31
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
  br label %while.cond, !dbg !25, !llvm.loop !33

while.end:                                        ; preds = %while.cond
  %21 = load i32, i32* %x, align 4, !dbg !35
  %22 = load i32, i32* %x, align 4, !dbg !36
  %mul2 = mul nsw i32 %21, %22, !dbg !37
  %23 = load i32, i32* %n.addr, align 4, !dbg !38
  %cmp3 = icmp eq i32 %mul2, %23, !dbg !39
  %conv = zext i1 %cmp3 to i32, !dbg !39
  store i32 %conv, i32* %retval, align 4, !dbg !40
  br label %return, !dbg !40

return:                                           ; preds = %while.end, %if.then
  %24 = load i32, i32* @x
  %25 = load i32, i32* @y
  %26 = sub i32 %24, 1
  %27 = mul i32 %24, %26
  %28 = urem i32 %27, 2
  %29 = icmp eq i32 %28, 0
  %30 = icmp slt i32 %25, 10
  %31 = or i1 %29, %30
  br i1 %31, label %originalBB11, label %originalBB11alteredBB

originalBB11:                                     ; preds = %return, %originalBB11alteredBB
  %32 = load i32, i32* %retval, align 4, !dbg !41
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBBpart213, label %originalBB11alteredBB

originalBBpart213:                                ; preds = %originalBB11
  ret i32 %32, !dbg !41

originalBBalteredBB:                              ; preds = %originalBB, %while.body
  %41 = load i32, i32* %x, align 4, !dbg !31
  %_ = sub i32 0, %41
  %gen = add i32 %_, 1
  %_4 = shl i32 %41, 1
  %_5 = sub i32 %41, 1
  %gen6 = mul i32 %_5, 1
  %_7 = sub i32 %41, 1
  %gen8 = mul i32 %_7, 1
  %_9 = sub i32 %41, 1
  %gen10 = mul i32 %_9, 1
  %incalteredBB = add nsw i32 %41, 1, !dbg !31
  store i32 %incalteredBB, i32* %x, align 4, !dbg !31
  br label %originalBB

originalBB11alteredBB:                            ; preds = %originalBB11, %return
  %42 = load i32, i32* %retval, align 4, !dbg !41
  br label %originalBB11
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !42 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !48, metadata !DIExpression()), !dbg !49
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !50, metadata !DIExpression()), !dbg !51
  %0 = load i32, i32* %argc.addr, align 4, !dbg !52
  %cmp = icmp sle i32 %0, 1, !dbg !54
  br i1 %cmp, label %if.then, label %if.end, !dbg !55

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !56
  br label %return, !dbg !56

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !58, metadata !DIExpression()), !dbg !59
  store i32 0, i32* %count, align 4, !dbg !59
  call void @llvm.dbg.declare(metadata i32* %i, metadata !60, metadata !DIExpression()), !dbg !62
  store i32 1, i32* %i, align 4, !dbg !62
  br label %for.cond, !dbg !63

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !64
  %2 = load i32, i32* %argc.addr, align 4, !dbg !66
  %cmp1 = icmp slt i32 %1, %2, !dbg !67
  br i1 %cmp1, label %for.body, label %for.end, !dbg !68

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !69, metadata !DIExpression()), !dbg !71
  %3 = load i32, i32* @x.1
  %4 = load i32, i32* @y.2
  %5 = sub i32 %3, 1
  %6 = mul i32 %3, %5
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  %9 = icmp slt i32 %4, 10
  %10 = or i1 %8, %9
  br i1 %10, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.body, %originalBBalteredBB
  %11 = load i8**, i8*** %argv.addr, align 8, !dbg !72
  %12 = load i32, i32* %i, align 4, !dbg !73
  %idxprom = sext i32 %12 to i64, !dbg !72
  %arrayidx = getelementptr inbounds i8*, i8** %11, i64 %idxprom, !dbg !72
  %13 = load i8*, i8** %arrayidx, align 8, !dbg !72
  %call = call i32 @atoi(i8* %13), !dbg !74
  store i32 %call, i32* %value, align 4, !dbg !71
  %14 = load i32, i32* %value, align 4, !dbg !75
  %call2 = call i32 @is_perfect_square(i32 %14), !dbg !77
  %tobool = icmp ne i32 %call2, 0, !dbg !77
  %15 = load i32, i32* @x.1
  %16 = load i32, i32* @y.2
  %17 = sub i32 %15, 1
  %18 = mul i32 %15, %17
  %19 = urem i32 %18, 2
  %20 = icmp eq i32 %19, 0
  %21 = icmp slt i32 %16, 10
  %22 = or i1 %20, %21
  br i1 %22, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !78

if.then3:                                         ; preds = %originalBBpart2
  %23 = load i32, i32* %count, align 4, !dbg !79
  %inc = add nsw i32 %23, 1, !dbg !79
  store i32 %inc, i32* %count, align 4, !dbg !79
  br label %if.end4, !dbg !81

if.end4:                                          ; preds = %if.then3, %originalBBpart2
  br label %for.inc, !dbg !82

for.inc:                                          ; preds = %if.end4
  %24 = load i32, i32* %i, align 4, !dbg !83
  %inc5 = add nsw i32 %24, 1, !dbg !83
  store i32 %inc5, i32* %i, align 4, !dbg !83
  br label %for.cond, !dbg !84, !llvm.loop !85

for.end:                                          ; preds = %for.cond
  %25 = load i32, i32* %count, align 4, !dbg !87
  store i32 %25, i32* @result, align 4, !dbg !88
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !89
  store i32 0, i32* %retval, align 4, !dbg !90
  br label %return, !dbg !90

return:                                           ; preds = %for.end, %if.then
  %26 = load i32, i32* %retval, align 4, !dbg !91
  ret i32 %26, !dbg !91

originalBBalteredBB:                              ; preds = %originalBB, %for.body
  %27 = load i8**, i8*** %argv.addr, align 8, !dbg !72
  %28 = load i32, i32* %i, align 4, !dbg !73
  %idxpromalteredBB = sext i32 %28 to i64, !dbg !72
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %27, i64 %idxpromalteredBB, !dbg !72
  %29 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !72
  %callalteredBB = call i32 @atoi(i8* %29), !dbg !74
  store i32 %callalteredBB, i32* %value, align 4, !dbg !71
  %30 = load i32, i32* %value, align 4, !dbg !75
  %call2alteredBB = call i32 @is_perfect_square(i32 %30), !dbg !77
  %toboolalteredBB = icmp ne i32 %call2alteredBB, 0, !dbg !77
  br label %originalBB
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/perfect_squares.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/perfect_squares.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_perfect_square", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!16 = !DILocation(line: 22, column: 27, scope: !12)
!17 = !DILocation(line: 23, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!19 = !DILocation(line: 23, column: 11, scope: !18)
!20 = !DILocation(line: 23, column: 9, scope: !12)
!21 = !DILocation(line: 24, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 23, column: 16)
!23 = !DILocalVariable(name: "x", scope: !12, file: !6, line: 26, type: !7)
!24 = !DILocation(line: 26, column: 9, scope: !12)
!25 = !DILocation(line: 27, column: 5, scope: !12)
!26 = !DILocation(line: 27, column: 12, scope: !12)
!27 = !DILocation(line: 27, column: 16, scope: !12)
!28 = !DILocation(line: 27, column: 14, scope: !12)
!29 = !DILocation(line: 27, column: 20, scope: !12)
!30 = !DILocation(line: 27, column: 18, scope: !12)
!31 = !DILocation(line: 28, column: 10, scope: !32)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 23)
!33 = distinct !{!33, !25, !34}
!34 = !DILocation(line: 29, column: 5, scope: !12)
!35 = !DILocation(line: 30, column: 13, scope: !12)
!36 = !DILocation(line: 30, column: 17, scope: !12)
!37 = !DILocation(line: 30, column: 15, scope: !12)
!38 = !DILocation(line: 30, column: 22, scope: !12)
!39 = !DILocation(line: 30, column: 19, scope: !12)
!40 = !DILocation(line: 30, column: 5, scope: !12)
!41 = !DILocation(line: 31, column: 1, scope: !12)
!42 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 33, type: !43, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!43 = !DISubroutineType(types: !44)
!44 = !{!7, !7, !45}
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!47 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!48 = !DILocalVariable(name: "argc", arg: 1, scope: !42, file: !6, line: 33, type: !7)
!49 = !DILocation(line: 33, column: 14, scope: !42)
!50 = !DILocalVariable(name: "argv", arg: 2, scope: !42, file: !6, line: 33, type: !45)
!51 = !DILocation(line: 33, column: 26, scope: !42)
!52 = !DILocation(line: 34, column: 9, scope: !53)
!53 = distinct !DILexicalBlock(scope: !42, file: !6, line: 34, column: 9)
!54 = !DILocation(line: 34, column: 14, scope: !53)
!55 = !DILocation(line: 34, column: 9, scope: !42)
!56 = !DILocation(line: 35, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !53, file: !6, line: 34, column: 20)
!58 = !DILocalVariable(name: "count", scope: !42, file: !6, line: 38, type: !7)
!59 = !DILocation(line: 38, column: 9, scope: !42)
!60 = !DILocalVariable(name: "i", scope: !61, file: !6, line: 40, type: !7)
!61 = distinct !DILexicalBlock(scope: !42, file: !6, line: 40, column: 5)
!62 = !DILocation(line: 40, column: 14, scope: !61)
!63 = !DILocation(line: 40, column: 10, scope: !61)
!64 = !DILocation(line: 40, column: 21, scope: !65)
!65 = distinct !DILexicalBlock(scope: !61, file: !6, line: 40, column: 5)
!66 = !DILocation(line: 40, column: 25, scope: !65)
!67 = !DILocation(line: 40, column: 23, scope: !65)
!68 = !DILocation(line: 40, column: 5, scope: !61)
!69 = !DILocalVariable(name: "value", scope: !70, file: !6, line: 41, type: !7)
!70 = distinct !DILexicalBlock(scope: !65, file: !6, line: 40, column: 36)
!71 = !DILocation(line: 41, column: 13, scope: !70)
!72 = !DILocation(line: 41, column: 26, scope: !70)
!73 = !DILocation(line: 41, column: 31, scope: !70)
!74 = !DILocation(line: 41, column: 21, scope: !70)
!75 = !DILocation(line: 42, column: 31, scope: !76)
!76 = distinct !DILexicalBlock(scope: !70, file: !6, line: 42, column: 13)
!77 = !DILocation(line: 42, column: 13, scope: !76)
!78 = !DILocation(line: 42, column: 13, scope: !70)
!79 = !DILocation(line: 43, column: 18, scope: !80)
!80 = distinct !DILexicalBlock(scope: !76, file: !6, line: 42, column: 39)
!81 = !DILocation(line: 44, column: 9, scope: !80)
!82 = !DILocation(line: 45, column: 5, scope: !70)
!83 = !DILocation(line: 40, column: 31, scope: !65)
!84 = !DILocation(line: 40, column: 5, scope: !65)
!85 = distinct !{!85, !68, !86}
!86 = !DILocation(line: 45, column: 5, scope: !61)
!87 = !DILocation(line: 48, column: 14, scope: !42)
!88 = !DILocation(line: 48, column: 12, scope: !42)
!89 = !DILocation(line: 50, column: 5, scope: !42)
!90 = !DILocation(line: 52, column: 5, scope: !42)
!91 = !DILocation(line: 53, column: 1, scope: !42)

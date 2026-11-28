; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/odd_bits_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/odd_bits_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %odd_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %bits = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  %cmp = icmp sle i32 %0, 1, !dbg !24
  br i1 %cmp, label %if.then, label %if.end, !dbg !25

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %return, !dbg !26

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %odd_count, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 0, i32* %odd_count, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !30, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %originalBBpart217, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !34
  %2 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %1, %2, !dbg !37
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !39, metadata !DIExpression()), !dbg !41
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !42
  %4 = load i32, i32* %i, align 4, !dbg !43
  %idxprom = sext i32 %4 to i64, !dbg !42
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !42
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !42
  %call = call i32 @atoi(i8* %5), !dbg !44
  store i32 %call, i32* %value, align 4, !dbg !41
  call void @llvm.dbg.declare(metadata i32* %bits, metadata !45, metadata !DIExpression()), !dbg !46
  %6 = load i32, i32* %value, align 4, !dbg !47
  %call2 = call i32 @bitcount(i32 %6), !dbg !48
  store i32 %call2, i32* %bits, align 4, !dbg !46
  %7 = load i32, i32* %bits, align 4, !dbg !49
  %rem = srem i32 %7, 2, !dbg !51
  %cmp3 = icmp eq i32 %rem, 1, !dbg !52
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !53

if.then4:                                         ; preds = %for.body
  %8 = load i32, i32* @x
  %9 = load i32, i32* @y
  %10 = sub i32 %8, 1
  %11 = mul i32 %8, %10
  %12 = urem i32 %11, 2
  %13 = icmp eq i32 %12, 0
  %14 = icmp slt i32 %9, 10
  %15 = or i1 %13, %14
  br i1 %15, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then4, %originalBBalteredBB
  %16 = load i32, i32* %odd_count, align 4, !dbg !54
  %inc = add nsw i32 %16, 1, !dbg !54
  store i32 %inc, i32* %odd_count, align 4, !dbg !54
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %if.end5, !dbg !56

if.end5:                                          ; preds = %originalBBpart2, %for.body
  br label %for.inc, !dbg !57

for.inc:                                          ; preds = %if.end5
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %for.inc, %originalBB12alteredBB
  %33 = load i32, i32* %i, align 4, !dbg !58
  %inc6 = add nsw i32 %33, 1, !dbg !58
  store i32 %inc6, i32* %i, align 4, !dbg !58
  %34 = load i32, i32* @x
  %35 = load i32, i32* @y
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart217, label %originalBB12alteredBB

originalBBpart217:                                ; preds = %originalBB12
  br label %for.cond, !dbg !59, !llvm.loop !60

for.end:                                          ; preds = %for.cond
  %42 = load i32, i32* @x
  %43 = load i32, i32* @y
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBB19, label %originalBB19alteredBB

originalBB19:                                     ; preds = %for.end, %originalBB19alteredBB
  %50 = load i32, i32* %odd_count, align 4, !dbg !62
  store i32 %50, i32* @result, align 4, !dbg !63
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !64
  store i32 0, i32* %retval, align 4, !dbg !65
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart221, label %originalBB19alteredBB

originalBBpart221:                                ; preds = %originalBB19
  br label %return, !dbg !65

return:                                           ; preds = %originalBBpart221, %if.then
  %59 = load i32, i32* %retval, align 4, !dbg !66
  ret i32 %59, !dbg !66

originalBBalteredBB:                              ; preds = %originalBB, %if.then4
  %60 = load i32, i32* %odd_count, align 4, !dbg !54
  %_ = sub i32 0, %60
  %gen = add i32 %_, 1
  %_8 = sub i32 %60, 1
  %gen9 = mul i32 %_8, 1
  %_10 = sub i32 %60, 1
  %gen11 = mul i32 %_10, 1
  %incalteredBB = add nsw i32 %60, 1, !dbg !54
  store i32 %incalteredBB, i32* %odd_count, align 4, !dbg !54
  br label %originalBB

originalBB12alteredBB:                            ; preds = %originalBB12, %for.inc
  %61 = load i32, i32* %i, align 4, !dbg !58
  %_13 = shl i32 %61, 1
  %_14 = sub i32 0, %61
  %gen15 = add i32 %_14, 1
  %inc6alteredBB = add nsw i32 %61, 1, !dbg !58
  store i32 %inc6alteredBB, i32* %i, align 4, !dbg !58
  br label %originalBB12

originalBB19alteredBB:                            ; preds = %originalBB19, %for.end
  %62 = load i32, i32* %odd_count, align 4, !dbg !62
  store i32 %62, i32* @result, align 4, !dbg !63
  %call7alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !64
  store i32 0, i32* %retval, align 4, !dbg !65
  br label %originalBB19
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @bitcount(i32 %n) #0 !dbg !67 {
entry:
  %n.addr = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !70, metadata !DIExpression()), !dbg !71
  call void @llvm.dbg.declare(metadata i32* %count, metadata !72, metadata !DIExpression()), !dbg !73
  store i32 0, i32* %count, align 4, !dbg !73
  br label %while.cond, !dbg !74

while.cond:                                       ; preds = %while.body, %entry
  %0 = load i32, i32* %n.addr, align 4, !dbg !75
  %tobool = icmp ne i32 %0, 0, !dbg !74
  br i1 %tobool, label %while.body, label %while.end, !dbg !74

while.body:                                       ; preds = %while.cond
  %1 = load i32, i32* %n.addr, align 4, !dbg !76
  %and = and i32 %1, 1, !dbg !78
  %2 = load i32, i32* %count, align 4, !dbg !79
  %add = add nsw i32 %2, %and, !dbg !79
  store i32 %add, i32* %count, align 4, !dbg !79
  %3 = load i32, i32* %n.addr, align 4, !dbg !80
  %shr = ashr i32 %3, 1, !dbg !80
  store i32 %shr, i32* %n.addr, align 4, !dbg !80
  br label %while.cond, !dbg !74, !llvm.loop !81

while.end:                                        ; preds = %while.cond
  %4 = load i32, i32* %count, align 4, !dbg !83
  ret i32 %4, !dbg !84
}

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/odd_bits_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/odd_bits_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 31, type: !13, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 31, type: !7)
!19 = !DILocation(line: 31, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 31, type: !15)
!21 = !DILocation(line: 31, column: 26, scope: !12)
!22 = !DILocation(line: 32, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 32, column: 9)
!24 = !DILocation(line: 32, column: 14, scope: !23)
!25 = !DILocation(line: 32, column: 9, scope: !12)
!26 = !DILocation(line: 33, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 32, column: 20)
!28 = !DILocalVariable(name: "odd_count", scope: !12, file: !6, line: 36, type: !7)
!29 = !DILocation(line: 36, column: 9, scope: !12)
!30 = !DILocalVariable(name: "i", scope: !31, file: !6, line: 38, type: !7)
!31 = distinct !DILexicalBlock(scope: !12, file: !6, line: 38, column: 5)
!32 = !DILocation(line: 38, column: 14, scope: !31)
!33 = !DILocation(line: 38, column: 10, scope: !31)
!34 = !DILocation(line: 38, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !31, file: !6, line: 38, column: 5)
!36 = !DILocation(line: 38, column: 25, scope: !35)
!37 = !DILocation(line: 38, column: 23, scope: !35)
!38 = !DILocation(line: 38, column: 5, scope: !31)
!39 = !DILocalVariable(name: "value", scope: !40, file: !6, line: 39, type: !7)
!40 = distinct !DILexicalBlock(scope: !35, file: !6, line: 38, column: 36)
!41 = !DILocation(line: 39, column: 13, scope: !40)
!42 = !DILocation(line: 39, column: 26, scope: !40)
!43 = !DILocation(line: 39, column: 31, scope: !40)
!44 = !DILocation(line: 39, column: 21, scope: !40)
!45 = !DILocalVariable(name: "bits", scope: !40, file: !6, line: 40, type: !7)
!46 = !DILocation(line: 40, column: 13, scope: !40)
!47 = !DILocation(line: 40, column: 29, scope: !40)
!48 = !DILocation(line: 40, column: 20, scope: !40)
!49 = !DILocation(line: 41, column: 14, scope: !50)
!50 = distinct !DILexicalBlock(scope: !40, file: !6, line: 41, column: 13)
!51 = !DILocation(line: 41, column: 19, scope: !50)
!52 = !DILocation(line: 41, column: 24, scope: !50)
!53 = !DILocation(line: 41, column: 13, scope: !40)
!54 = !DILocation(line: 42, column: 22, scope: !55)
!55 = distinct !DILexicalBlock(scope: !50, file: !6, line: 41, column: 30)
!56 = !DILocation(line: 43, column: 9, scope: !55)
!57 = !DILocation(line: 44, column: 5, scope: !40)
!58 = !DILocation(line: 38, column: 31, scope: !35)
!59 = !DILocation(line: 38, column: 5, scope: !35)
!60 = distinct !{!60, !38, !61}
!61 = !DILocation(line: 44, column: 5, scope: !31)
!62 = !DILocation(line: 47, column: 14, scope: !12)
!63 = !DILocation(line: 47, column: 12, scope: !12)
!64 = !DILocation(line: 49, column: 5, scope: !12)
!65 = !DILocation(line: 51, column: 5, scope: !12)
!66 = !DILocation(line: 52, column: 1, scope: !12)
!67 = distinct !DISubprogram(name: "bitcount", scope: !6, file: !6, line: 22, type: !68, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!68 = !DISubroutineType(types: !69)
!69 = !{!7, !7}
!70 = !DILocalVariable(name: "n", arg: 1, scope: !67, file: !6, line: 22, type: !7)
!71 = !DILocation(line: 22, column: 25, scope: !67)
!72 = !DILocalVariable(name: "count", scope: !67, file: !6, line: 23, type: !7)
!73 = !DILocation(line: 23, column: 9, scope: !67)
!74 = !DILocation(line: 24, column: 5, scope: !67)
!75 = !DILocation(line: 24, column: 12, scope: !67)
!76 = !DILocation(line: 25, column: 19, scope: !77)
!77 = distinct !DILexicalBlock(scope: !67, file: !6, line: 24, column: 15)
!78 = !DILocation(line: 25, column: 21, scope: !77)
!79 = !DILocation(line: 25, column: 15, scope: !77)
!80 = !DILocation(line: 26, column: 11, scope: !77)
!81 = distinct !{!81, !74, !82}
!82 = !DILocation(line: 27, column: 5, scope: !67)
!83 = !DILocation(line: 28, column: 12, scope: !67)
!84 = !DILocation(line: 28, column: 5, scope: !67)

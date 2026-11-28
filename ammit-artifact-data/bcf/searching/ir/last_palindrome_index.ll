; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c"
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
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %last_index = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %8 = load i32, i32* %argc.addr, align 4, !dbg !22
  %cmp = icmp sle i32 %8, 1, !dbg !24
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !25

if.then:                                          ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %return, !dbg !26

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %last_index, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 -1, i32* %last_index, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !30, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %for.inc, %if.end
  %17 = load i32, i32* %i, align 4, !dbg !34
  %18 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %17, %18, !dbg !37
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !39, metadata !DIExpression()), !dbg !41
  %19 = load i8**, i8*** %argv.addr, align 8, !dbg !42
  %20 = load i32, i32* %i, align 4, !dbg !43
  %idxprom = sext i32 %20 to i64, !dbg !42
  %arrayidx = getelementptr inbounds i8*, i8** %19, i64 %idxprom, !dbg !42
  %21 = load i8*, i8** %arrayidx, align 8, !dbg !42
  %call = call i32 @atoi(i8* %21), !dbg !44
  store i32 %call, i32* %value, align 4, !dbg !41
  %22 = load i32, i32* %value, align 4, !dbg !45
  %call2 = call i32 @is_palindrome(i32 %22), !dbg !47
  %tobool = icmp ne i32 %call2, 0, !dbg !47
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !48

if.then3:                                         ; preds = %for.body
  %23 = load i32, i32* %i, align 4, !dbg !49
  %sub = sub nsw i32 %23, 1, !dbg !51
  store i32 %sub, i32* %last_index, align 4, !dbg !52
  br label %if.end4, !dbg !53

if.end4:                                          ; preds = %if.then3, %for.body
  br label %for.inc, !dbg !54

for.inc:                                          ; preds = %if.end4
  %24 = load i32, i32* %i, align 4, !dbg !55
  %inc = add nsw i32 %24, 1, !dbg !55
  store i32 %inc, i32* %i, align 4, !dbg !55
  br label %for.cond, !dbg !56, !llvm.loop !57

for.end:                                          ; preds = %for.cond
  %25 = load i32, i32* %last_index, align 4, !dbg !59
  store i32 %25, i32* @result, align 4, !dbg !60
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !61
  store i32 0, i32* %retval, align 4, !dbg !62
  br label %return, !dbg !62

return:                                           ; preds = %for.end, %if.then
  %26 = load i32, i32* %retval, align 4, !dbg !63
  ret i32 %26, !dbg !63

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %last_indexalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !64, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !70, metadata !DIExpression()), !dbg !21
  %27 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %27, 1, !dbg !24
  br label %originalBB
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @is_palindrome(i32 %n) #0 !dbg !71 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %original = alloca i32, align 4
  %reversed = alloca i32, align 4
  %digit = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !74, metadata !DIExpression()), !dbg !75
  %0 = load i32, i32* %n.addr, align 4, !dbg !76
  %cmp = icmp slt i32 %0, 0, !dbg !78
  br i1 %cmp, label %if.then, label %if.end, !dbg !79

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !80
  br label %return, !dbg !80

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %original, metadata !82, metadata !DIExpression()), !dbg !83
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
  %9 = load i32, i32* %n.addr, align 4, !dbg !84
  store i32 %9, i32* %original, align 4, !dbg !83
  call void @llvm.dbg.declare(metadata i32* %reversed, metadata !85, metadata !DIExpression()), !dbg !86
  store i32 0, i32* %reversed, align 4, !dbg !86
  %10 = load i32, i32* @x.1
  %11 = load i32, i32* @y.2
  %12 = sub i32 %10, 1
  %13 = mul i32 %10, %12
  %14 = urem i32 %13, 2
  %15 = icmp eq i32 %14, 0
  %16 = icmp slt i32 %11, 10
  %17 = or i1 %15, %16
  br i1 %17, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %while.cond, !dbg !87

while.cond:                                       ; preds = %while.body, %originalBBpart2
  %18 = load i32, i32* @x.1
  %19 = load i32, i32* @y.2
  %20 = sub i32 %18, 1
  %21 = mul i32 %18, %20
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %19, 10
  %25 = or i1 %23, %24
  br i1 %25, label %originalBB3, label %originalBB3alteredBB

originalBB3:                                      ; preds = %while.cond, %originalBB3alteredBB
  %26 = load i32, i32* %n.addr, align 4, !dbg !88
  %cmp1 = icmp sgt i32 %26, 0, !dbg !89
  %27 = load i32, i32* @x.1
  %28 = load i32, i32* @y.2
  %29 = sub i32 %27, 1
  %30 = mul i32 %27, %29
  %31 = urem i32 %30, 2
  %32 = icmp eq i32 %31, 0
  %33 = icmp slt i32 %28, 10
  %34 = or i1 %32, %33
  br i1 %34, label %originalBBpart25, label %originalBB3alteredBB

originalBBpart25:                                 ; preds = %originalBB3
  br i1 %cmp1, label %while.body, label %while.end, !dbg !87

while.body:                                       ; preds = %originalBBpart25
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !90, metadata !DIExpression()), !dbg !92
  %35 = load i32, i32* %n.addr, align 4, !dbg !93
  %rem = srem i32 %35, 10, !dbg !94
  store i32 %rem, i32* %digit, align 4, !dbg !92
  %36 = load i32, i32* %reversed, align 4, !dbg !95
  %mul = mul nsw i32 %36, 10, !dbg !96
  %37 = load i32, i32* %digit, align 4, !dbg !97
  %add = add nsw i32 %mul, %37, !dbg !98
  store i32 %add, i32* %reversed, align 4, !dbg !99
  %38 = load i32, i32* %n.addr, align 4, !dbg !100
  %div = sdiv i32 %38, 10, !dbg !100
  store i32 %div, i32* %n.addr, align 4, !dbg !100
  br label %while.cond, !dbg !87, !llvm.loop !101

while.end:                                        ; preds = %originalBBpart25
  %39 = load i32, i32* %original, align 4, !dbg !103
  %40 = load i32, i32* %reversed, align 4, !dbg !104
  %cmp2 = icmp eq i32 %39, %40, !dbg !105
  %conv = zext i1 %cmp2 to i32, !dbg !105
  store i32 %conv, i32* %retval, align 4, !dbg !106
  br label %return, !dbg !106

return:                                           ; preds = %while.end, %if.then
  %41 = load i32, i32* %retval, align 4, !dbg !107
  ret i32 %41, !dbg !107

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %42 = load i32, i32* %n.addr, align 4, !dbg !84
  store i32 %42, i32* %original, align 4, !dbg !83
  call void @llvm.dbg.declare(metadata !4, metadata !108, metadata !DIExpression()), !dbg !86
  store i32 0, i32* %reversed, align 4, !dbg !86
  br label %originalBB

originalBB3alteredBB:                             ; preds = %originalBB3, %while.cond
  %43 = load i32, i32* %n.addr, align 4, !dbg !88
  %cmp1alteredBB = icmp sgt i32 %43, 0, !dbg !89
  br label %originalBB3
}

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/last_palindrome_index.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/last_palindrome_index.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 43, type: !13, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 43, type: !7)
!19 = !DILocation(line: 43, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 43, type: !15)
!21 = !DILocation(line: 43, column: 26, scope: !12)
!22 = !DILocation(line: 44, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 44, column: 9)
!24 = !DILocation(line: 44, column: 14, scope: !23)
!25 = !DILocation(line: 44, column: 9, scope: !12)
!26 = !DILocation(line: 45, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 44, column: 20)
!28 = !DILocalVariable(name: "last_index", scope: !12, file: !6, line: 48, type: !7)
!29 = !DILocation(line: 48, column: 9, scope: !12)
!30 = !DILocalVariable(name: "i", scope: !31, file: !6, line: 50, type: !7)
!31 = distinct !DILexicalBlock(scope: !12, file: !6, line: 50, column: 5)
!32 = !DILocation(line: 50, column: 14, scope: !31)
!33 = !DILocation(line: 50, column: 10, scope: !31)
!34 = !DILocation(line: 50, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !31, file: !6, line: 50, column: 5)
!36 = !DILocation(line: 50, column: 25, scope: !35)
!37 = !DILocation(line: 50, column: 23, scope: !35)
!38 = !DILocation(line: 50, column: 5, scope: !31)
!39 = !DILocalVariable(name: "value", scope: !40, file: !6, line: 51, type: !7)
!40 = distinct !DILexicalBlock(scope: !35, file: !6, line: 50, column: 36)
!41 = !DILocation(line: 51, column: 13, scope: !40)
!42 = !DILocation(line: 51, column: 26, scope: !40)
!43 = !DILocation(line: 51, column: 31, scope: !40)
!44 = !DILocation(line: 51, column: 21, scope: !40)
!45 = !DILocation(line: 52, column: 27, scope: !46)
!46 = distinct !DILexicalBlock(scope: !40, file: !6, line: 52, column: 13)
!47 = !DILocation(line: 52, column: 13, scope: !46)
!48 = !DILocation(line: 52, column: 13, scope: !40)
!49 = !DILocation(line: 53, column: 26, scope: !50)
!50 = distinct !DILexicalBlock(scope: !46, file: !6, line: 52, column: 35)
!51 = !DILocation(line: 53, column: 28, scope: !50)
!52 = !DILocation(line: 53, column: 24, scope: !50)
!53 = !DILocation(line: 54, column: 9, scope: !50)
!54 = !DILocation(line: 55, column: 5, scope: !40)
!55 = !DILocation(line: 50, column: 31, scope: !35)
!56 = !DILocation(line: 50, column: 5, scope: !35)
!57 = distinct !{!57, !38, !58}
!58 = !DILocation(line: 55, column: 5, scope: !31)
!59 = !DILocation(line: 58, column: 14, scope: !12)
!60 = !DILocation(line: 58, column: 12, scope: !12)
!61 = !DILocation(line: 60, column: 5, scope: !12)
!62 = !DILocation(line: 62, column: 5, scope: !12)
!63 = !DILocation(line: 63, column: 1, scope: !12)
!64 = !DILocalVariable(name: "argc", arg: 1, scope: !65, file: !6, line: 43, type: !7)
!65 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 43, type: !13, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !66, retainedNodes: !4)
!66 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !67, splitDebugInlining: false, nameTableKind: None)
!67 = !{!68}
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(name: "result", scope: !66, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!70 = !DILocalVariable(name: "argv", arg: 2, scope: !65, file: !6, line: 43, type: !15)
!71 = distinct !DISubprogram(name: "is_palindrome", scope: !6, file: !6, line: 29, type: !72, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!72 = !DISubroutineType(types: !73)
!73 = !{!7, !7}
!74 = !DILocalVariable(name: "n", arg: 1, scope: !71, file: !6, line: 29, type: !7)
!75 = !DILocation(line: 29, column: 30, scope: !71)
!76 = !DILocation(line: 30, column: 9, scope: !77)
!77 = distinct !DILexicalBlock(scope: !71, file: !6, line: 30, column: 9)
!78 = !DILocation(line: 30, column: 11, scope: !77)
!79 = !DILocation(line: 30, column: 9, scope: !71)
!80 = !DILocation(line: 31, column: 9, scope: !81)
!81 = distinct !DILexicalBlock(scope: !77, file: !6, line: 30, column: 16)
!82 = !DILocalVariable(name: "original", scope: !71, file: !6, line: 33, type: !7)
!83 = !DILocation(line: 33, column: 9, scope: !71)
!84 = !DILocation(line: 33, column: 20, scope: !71)
!85 = !DILocalVariable(name: "reversed", scope: !71, file: !6, line: 34, type: !7)
!86 = !DILocation(line: 34, column: 9, scope: !71)
!87 = !DILocation(line: 35, column: 5, scope: !71)
!88 = !DILocation(line: 35, column: 12, scope: !71)
!89 = !DILocation(line: 35, column: 14, scope: !71)
!90 = !DILocalVariable(name: "digit", scope: !91, file: !6, line: 36, type: !7)
!91 = distinct !DILexicalBlock(scope: !71, file: !6, line: 35, column: 19)
!92 = !DILocation(line: 36, column: 13, scope: !91)
!93 = !DILocation(line: 36, column: 21, scope: !91)
!94 = !DILocation(line: 36, column: 23, scope: !91)
!95 = !DILocation(line: 37, column: 20, scope: !91)
!96 = !DILocation(line: 37, column: 29, scope: !91)
!97 = !DILocation(line: 37, column: 36, scope: !91)
!98 = !DILocation(line: 37, column: 34, scope: !91)
!99 = !DILocation(line: 37, column: 18, scope: !91)
!100 = !DILocation(line: 38, column: 11, scope: !91)
!101 = distinct !{!101, !87, !102}
!102 = !DILocation(line: 39, column: 5, scope: !71)
!103 = !DILocation(line: 40, column: 12, scope: !71)
!104 = !DILocation(line: 40, column: 24, scope: !71)
!105 = !DILocation(line: 40, column: 21, scope: !71)
!106 = !DILocation(line: 40, column: 5, scope: !71)
!107 = !DILocation(line: 41, column: 1, scope: !71)
!108 = !DILocalVariable(name: "reversed", scope: !109, file: !6, line: 34, type: !7)
!109 = distinct !DISubprogram(name: "is_palindrome", scope: !6, file: !6, line: 29, type: !72, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !110, retainedNodes: !4)
!110 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !111, splitDebugInlining: false, nameTableKind: None)
!111 = !{!112}
!112 = !DIGlobalVariableExpression(var: !113, expr: !DIExpression())
!113 = distinct !DIGlobalVariable(name: "result", scope: !110, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)

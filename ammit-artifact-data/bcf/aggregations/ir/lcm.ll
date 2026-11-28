; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/lcm.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/lcm.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0
@x.3 = common global i32 0
@y.4 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @gcd(i32 %a, i32 %b) #0 !dbg !12 {
entry:
  %a.addr = alloca i32, align 4
  %b.addr = alloca i32, align 4
  %t = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !15, metadata !DIExpression()), !dbg !16
  store i32 %b, i32* %b.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %b.addr, metadata !17, metadata !DIExpression()), !dbg !18
  br label %while.cond, !dbg !19

while.cond:                                       ; preds = %while.body, %entry
  %0 = load i32, i32* %b.addr, align 4, !dbg !20
  %cmp = icmp ne i32 %0, 0, !dbg !21
  br i1 %cmp, label %while.body, label %while.end, !dbg !19

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata i32* %t, metadata !22, metadata !DIExpression()), !dbg !24
  %1 = load i32, i32* %b.addr, align 4, !dbg !25
  store i32 %1, i32* %t, align 4, !dbg !24
  %2 = load i32, i32* %a.addr, align 4, !dbg !26
  %3 = load i32, i32* %b.addr, align 4, !dbg !27
  %rem = srem i32 %2, %3, !dbg !28
  store i32 %rem, i32* %b.addr, align 4, !dbg !29
  %4 = load i32, i32* %t, align 4, !dbg !30
  store i32 %4, i32* %a.addr, align 4, !dbg !31
  br label %while.cond, !dbg !19, !llvm.loop !32

while.end:                                        ; preds = %while.cond
  %5 = load i32, i32* %a.addr, align 4, !dbg !34
  ret i32 %5, !dbg !35
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @lcm(i32 %a, i32 %b) #0 !dbg !36 {
entry:
  %retval = alloca i32, align 4
  %a.addr = alloca i32, align 4
  %b.addr = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !37, metadata !DIExpression()), !dbg !38
  store i32 %b, i32* %b.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %b.addr, metadata !39, metadata !DIExpression()), !dbg !40
  %0 = load i32, i32* %a.addr, align 4, !dbg !41
  %cmp = icmp eq i32 %0, 0, !dbg !43
  br i1 %cmp, label %if.then, label %lor.lhs.false, !dbg !44

lor.lhs.false:                                    ; preds = %entry
  %1 = load i32, i32* %b.addr, align 4, !dbg !45
  %cmp1 = icmp eq i32 %1, 0, !dbg !46
  br i1 %cmp1, label %if.then, label %if.end, !dbg !47

if.then:                                          ; preds = %lor.lhs.false, %entry
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
  %4 = sub i32 %2, 1
  %5 = mul i32 %2, %4
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  %8 = icmp slt i32 %3, 10
  %9 = or i1 %7, %8
  br i1 %9, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then, %originalBBalteredBB
  store i32 0, i32* %retval, align 4, !dbg !48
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
  br label %return, !dbg !48

if.end:                                           ; preds = %lor.lhs.false
  %18 = load i32, i32* %a.addr, align 4, !dbg !50
  %19 = load i32, i32* %a.addr, align 4, !dbg !51
  %20 = load i32, i32* %b.addr, align 4, !dbg !52
  %call = call i32 @gcd(i32 %19, i32 %20), !dbg !53
  %div = sdiv i32 %18, %call, !dbg !54
  %21 = load i32, i32* %b.addr, align 4, !dbg !55
  %mul = mul nsw i32 %div, %21, !dbg !56
  store i32 %mul, i32* %retval, align 4, !dbg !57
  br label %return, !dbg !57

return:                                           ; preds = %if.end, %originalBBpart2
  %22 = load i32, i32* @x.1
  %23 = load i32, i32* @y.2
  %24 = sub i32 %22, 1
  %25 = mul i32 %22, %24
  %26 = urem i32 %25, 2
  %27 = icmp eq i32 %26, 0
  %28 = icmp slt i32 %23, 10
  %29 = or i1 %27, %28
  br i1 %29, label %originalBB2, label %originalBB2alteredBB

originalBB2:                                      ; preds = %return, %originalBB2alteredBB
  %30 = load i32, i32* %retval, align 4, !dbg !58
  %31 = load i32, i32* @x.1
  %32 = load i32, i32* @y.2
  %33 = sub i32 %31, 1
  %34 = mul i32 %31, %33
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %32, 10
  %38 = or i1 %36, %37
  br i1 %38, label %originalBBpart24, label %originalBB2alteredBB

originalBBpart24:                                 ; preds = %originalBB2
  ret i32 %30, !dbg !58

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 0, i32* %retval, align 4, !dbg !48
  br label %originalBB

originalBB2alteredBB:                             ; preds = %originalBB2, %return
  %39 = load i32, i32* %retval, align 4, !dbg !58
  br label %originalBB2
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !59 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %l = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !65, metadata !DIExpression()), !dbg !66
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !67, metadata !DIExpression()), !dbg !68
  %0 = load i32, i32* %argc.addr, align 4, !dbg !69
  %cmp = icmp sle i32 %0, 1, !dbg !71
  br i1 %cmp, label %if.then, label %if.end, !dbg !72

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !73
  br label %return, !dbg !73

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %l, metadata !75, metadata !DIExpression()), !dbg !76
  %1 = load i8**, i8*** %argv.addr, align 8, !dbg !77
  %arrayidx = getelementptr inbounds i8*, i8** %1, i64 1, !dbg !77
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !77
  %call = call i32 @atoi(i8* %2), !dbg !78
  store i32 %call, i32* %l, align 4, !dbg !76
  call void @llvm.dbg.declare(metadata i32* %i, metadata !79, metadata !DIExpression()), !dbg !81
  store i32 2, i32* %i, align 4, !dbg !81
  br label %for.cond, !dbg !82

for.cond:                                         ; preds = %for.inc, %if.end
  %3 = load i32, i32* %i, align 4, !dbg !83
  %4 = load i32, i32* %argc.addr, align 4, !dbg !85
  %cmp1 = icmp slt i32 %3, %4, !dbg !86
  br i1 %cmp1, label %for.body, label %for.end, !dbg !87

for.body:                                         ; preds = %for.cond
  %5 = load i32, i32* %l, align 4, !dbg !88
  %6 = load i8**, i8*** %argv.addr, align 8, !dbg !90
  %7 = load i32, i32* %i, align 4, !dbg !91
  %idxprom = sext i32 %7 to i64, !dbg !90
  %arrayidx2 = getelementptr inbounds i8*, i8** %6, i64 %idxprom, !dbg !90
  %8 = load i8*, i8** %arrayidx2, align 8, !dbg !90
  %call3 = call i32 @atoi(i8* %8), !dbg !92
  %call4 = call i32 @lcm(i32 %5, i32 %call3), !dbg !93
  store i32 %call4, i32* %l, align 4, !dbg !94
  br label %for.inc, !dbg !95

for.inc:                                          ; preds = %for.body
  %9 = load i32, i32* %i, align 4, !dbg !96
  %inc = add nsw i32 %9, 1, !dbg !96
  store i32 %inc, i32* %i, align 4, !dbg !96
  br label %for.cond, !dbg !97, !llvm.loop !98

for.end:                                          ; preds = %for.cond
  %10 = load i32, i32* %l, align 4, !dbg !100
  store i32 %10, i32* @result, align 4, !dbg !101
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !102
  store i32 0, i32* %retval, align 4, !dbg !103
  br label %return, !dbg !103

return:                                           ; preds = %for.end, %if.then
  %11 = load i32, i32* @x.3
  %12 = load i32, i32* @y.4
  %13 = sub i32 %11, 1
  %14 = mul i32 %11, %13
  %15 = urem i32 %14, 2
  %16 = icmp eq i32 %15, 0
  %17 = icmp slt i32 %12, 10
  %18 = or i1 %16, %17
  br i1 %18, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %return, %originalBBalteredBB
  %19 = load i32, i32* %retval, align 4, !dbg !104
  %20 = load i32, i32* @x.3
  %21 = load i32, i32* @y.4
  %22 = sub i32 %20, 1
  %23 = mul i32 %20, %22
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %21, 10
  %27 = or i1 %25, %26
  br i1 %27, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  ret i32 %19, !dbg !104

originalBBalteredBB:                              ; preds = %originalBB, %return
  %28 = load i32, i32* %retval, align 4, !dbg !104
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/lcm.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/lcm.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "gcd", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !7}
!15 = !DILocalVariable(name: "a", arg: 1, scope: !12, file: !6, line: 25, type: !7)
!16 = !DILocation(line: 25, column: 13, scope: !12)
!17 = !DILocalVariable(name: "b", arg: 2, scope: !12, file: !6, line: 25, type: !7)
!18 = !DILocation(line: 25, column: 20, scope: !12)
!19 = !DILocation(line: 26, column: 5, scope: !12)
!20 = !DILocation(line: 26, column: 12, scope: !12)
!21 = !DILocation(line: 26, column: 14, scope: !12)
!22 = !DILocalVariable(name: "t", scope: !23, file: !6, line: 27, type: !7)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 20)
!24 = !DILocation(line: 27, column: 13, scope: !23)
!25 = !DILocation(line: 27, column: 17, scope: !23)
!26 = !DILocation(line: 28, column: 13, scope: !23)
!27 = !DILocation(line: 28, column: 17, scope: !23)
!28 = !DILocation(line: 28, column: 15, scope: !23)
!29 = !DILocation(line: 28, column: 11, scope: !23)
!30 = !DILocation(line: 29, column: 13, scope: !23)
!31 = !DILocation(line: 29, column: 11, scope: !23)
!32 = distinct !{!32, !19, !33}
!33 = !DILocation(line: 30, column: 5, scope: !12)
!34 = !DILocation(line: 31, column: 12, scope: !12)
!35 = !DILocation(line: 31, column: 5, scope: !12)
!36 = distinct !DISubprogram(name: "lcm", scope: !6, file: !6, line: 34, type: !13, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!37 = !DILocalVariable(name: "a", arg: 1, scope: !36, file: !6, line: 34, type: !7)
!38 = !DILocation(line: 34, column: 13, scope: !36)
!39 = !DILocalVariable(name: "b", arg: 2, scope: !36, file: !6, line: 34, type: !7)
!40 = !DILocation(line: 34, column: 20, scope: !36)
!41 = !DILocation(line: 35, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !36, file: !6, line: 35, column: 9)
!43 = !DILocation(line: 35, column: 11, scope: !42)
!44 = !DILocation(line: 35, column: 16, scope: !42)
!45 = !DILocation(line: 35, column: 19, scope: !42)
!46 = !DILocation(line: 35, column: 21, scope: !42)
!47 = !DILocation(line: 35, column: 9, scope: !36)
!48 = !DILocation(line: 36, column: 9, scope: !49)
!49 = distinct !DILexicalBlock(scope: !42, file: !6, line: 35, column: 27)
!50 = !DILocation(line: 38, column: 13, scope: !36)
!51 = !DILocation(line: 38, column: 21, scope: !36)
!52 = !DILocation(line: 38, column: 24, scope: !36)
!53 = !DILocation(line: 38, column: 17, scope: !36)
!54 = !DILocation(line: 38, column: 15, scope: !36)
!55 = !DILocation(line: 38, column: 30, scope: !36)
!56 = !DILocation(line: 38, column: 28, scope: !36)
!57 = !DILocation(line: 38, column: 5, scope: !36)
!58 = !DILocation(line: 39, column: 1, scope: !36)
!59 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !60, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!60 = !DISubroutineType(types: !61)
!61 = !{!7, !7, !62}
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!64 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!65 = !DILocalVariable(name: "argc", arg: 1, scope: !59, file: !6, line: 41, type: !7)
!66 = !DILocation(line: 41, column: 14, scope: !59)
!67 = !DILocalVariable(name: "argv", arg: 2, scope: !59, file: !6, line: 41, type: !62)
!68 = !DILocation(line: 41, column: 26, scope: !59)
!69 = !DILocation(line: 42, column: 9, scope: !70)
!70 = distinct !DILexicalBlock(scope: !59, file: !6, line: 42, column: 9)
!71 = !DILocation(line: 42, column: 14, scope: !70)
!72 = !DILocation(line: 42, column: 9, scope: !59)
!73 = !DILocation(line: 43, column: 9, scope: !74)
!74 = distinct !DILexicalBlock(scope: !70, file: !6, line: 42, column: 20)
!75 = !DILocalVariable(name: "l", scope: !59, file: !6, line: 46, type: !7)
!76 = !DILocation(line: 46, column: 9, scope: !59)
!77 = !DILocation(line: 46, column: 18, scope: !59)
!78 = !DILocation(line: 46, column: 13, scope: !59)
!79 = !DILocalVariable(name: "i", scope: !80, file: !6, line: 48, type: !7)
!80 = distinct !DILexicalBlock(scope: !59, file: !6, line: 48, column: 5)
!81 = !DILocation(line: 48, column: 14, scope: !80)
!82 = !DILocation(line: 48, column: 10, scope: !80)
!83 = !DILocation(line: 48, column: 21, scope: !84)
!84 = distinct !DILexicalBlock(scope: !80, file: !6, line: 48, column: 5)
!85 = !DILocation(line: 48, column: 25, scope: !84)
!86 = !DILocation(line: 48, column: 23, scope: !84)
!87 = !DILocation(line: 48, column: 5, scope: !80)
!88 = !DILocation(line: 49, column: 17, scope: !89)
!89 = distinct !DILexicalBlock(scope: !84, file: !6, line: 48, column: 36)
!90 = !DILocation(line: 49, column: 25, scope: !89)
!91 = !DILocation(line: 49, column: 30, scope: !89)
!92 = !DILocation(line: 49, column: 20, scope: !89)
!93 = !DILocation(line: 49, column: 13, scope: !89)
!94 = !DILocation(line: 49, column: 11, scope: !89)
!95 = !DILocation(line: 50, column: 5, scope: !89)
!96 = !DILocation(line: 48, column: 31, scope: !84)
!97 = !DILocation(line: 48, column: 5, scope: !84)
!98 = distinct !{!98, !87, !99}
!99 = !DILocation(line: 50, column: 5, scope: !80)
!100 = !DILocation(line: 52, column: 14, scope: !59)
!101 = !DILocation(line: 52, column: 12, scope: !59)
!102 = !DILocation(line: 54, column: 5, scope: !59)
!103 = !DILocation(line: 56, column: 5, scope: !59)
!104 = !DILocation(line: 57, column: 1, scope: !59)

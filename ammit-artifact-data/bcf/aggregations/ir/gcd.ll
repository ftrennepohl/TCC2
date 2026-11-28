; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/gcd.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/gcd.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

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
  %5 = load i32, i32* @x
  %6 = load i32, i32* @y
  %7 = sub i32 %5, 1
  %8 = mul i32 %5, %7
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %6, 10
  %12 = or i1 %10, %11
  br i1 %12, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %while.end, %originalBBalteredBB
  %13 = load i32, i32* %a.addr, align 4, !dbg !34
  %14 = load i32, i32* @x
  %15 = load i32, i32* @y
  %16 = sub i32 %14, 1
  %17 = mul i32 %14, %16
  %18 = urem i32 %17, 2
  %19 = icmp eq i32 %18, 0
  %20 = icmp slt i32 %15, 10
  %21 = or i1 %19, %20
  br i1 %21, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  ret i32 %13, !dbg !35

originalBBalteredBB:                              ; preds = %originalBB, %while.end
  %22 = load i32, i32* %a.addr, align 4, !dbg !34
  br label %originalBB
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !36 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %g = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !42, metadata !DIExpression()), !dbg !43
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !44, metadata !DIExpression()), !dbg !45
  %0 = load i32, i32* %argc.addr, align 4, !dbg !46
  %cmp = icmp sle i32 %0, 1, !dbg !48
  br i1 %cmp, label %if.then, label %if.end, !dbg !49

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !50
  br label %return, !dbg !50

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %g, metadata !52, metadata !DIExpression()), !dbg !53
  %1 = load i8**, i8*** %argv.addr, align 8, !dbg !54
  %arrayidx = getelementptr inbounds i8*, i8** %1, i64 1, !dbg !54
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !54
  %call = call i32 @atoi(i8* %2), !dbg !55
  store i32 %call, i32* %g, align 4, !dbg !53
  call void @llvm.dbg.declare(metadata i32* %i, metadata !56, metadata !DIExpression()), !dbg !58
  store i32 2, i32* %i, align 4, !dbg !58
  br label %for.cond, !dbg !59

for.cond:                                         ; preds = %for.inc, %if.end
  %3 = load i32, i32* %i, align 4, !dbg !60
  %4 = load i32, i32* %argc.addr, align 4, !dbg !62
  %cmp1 = icmp slt i32 %3, %4, !dbg !63
  br i1 %cmp1, label %for.body, label %for.end, !dbg !64

for.body:                                         ; preds = %for.cond
  %5 = load i32, i32* %g, align 4, !dbg !65
  %6 = load i8**, i8*** %argv.addr, align 8, !dbg !67
  %7 = load i32, i32* %i, align 4, !dbg !68
  %idxprom = sext i32 %7 to i64, !dbg !67
  %arrayidx2 = getelementptr inbounds i8*, i8** %6, i64 %idxprom, !dbg !67
  %8 = load i8*, i8** %arrayidx2, align 8, !dbg !67
  %call3 = call i32 @atoi(i8* %8), !dbg !69
  %call4 = call i32 @gcd(i32 %5, i32 %call3), !dbg !70
  store i32 %call4, i32* %g, align 4, !dbg !71
  br label %for.inc, !dbg !72

for.inc:                                          ; preds = %for.body
  %9 = load i32, i32* %i, align 4, !dbg !73
  %inc = add nsw i32 %9, 1, !dbg !73
  store i32 %inc, i32* %i, align 4, !dbg !73
  br label %for.cond, !dbg !74, !llvm.loop !75

for.end:                                          ; preds = %for.cond
  %10 = load i32, i32* @x.1
  %11 = load i32, i32* @y.2
  %12 = sub i32 %10, 1
  %13 = mul i32 %10, %12
  %14 = urem i32 %13, 2
  %15 = icmp eq i32 %14, 0
  %16 = icmp slt i32 %11, 10
  %17 = or i1 %15, %16
  br i1 %17, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.end, %originalBBalteredBB
  %18 = load i32, i32* %g, align 4, !dbg !77
  store i32 %18, i32* @result, align 4, !dbg !78
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !79
  store i32 0, i32* %retval, align 4, !dbg !80
  %19 = load i32, i32* @x.1
  %20 = load i32, i32* @y.2
  %21 = sub i32 %19, 1
  %22 = mul i32 %19, %21
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %20, 10
  %26 = or i1 %24, %25
  br i1 %26, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %return, !dbg !80

return:                                           ; preds = %originalBBpart2, %if.then
  %27 = load i32, i32* %retval, align 4, !dbg !81
  ret i32 %27, !dbg !81

originalBBalteredBB:                              ; preds = %originalBB, %for.end
  %28 = load i32, i32* %g, align 4, !dbg !77
  store i32 %28, i32* @result, align 4, !dbg !78
  %call5alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !79
  store i32 0, i32* %retval, align 4, !dbg !80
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/gcd.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/gcd.c", directory: "/CC-Artifact")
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
!36 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 34, type: !37, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!37 = !DISubroutineType(types: !38)
!38 = !{!7, !7, !39}
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!41 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!42 = !DILocalVariable(name: "argc", arg: 1, scope: !36, file: !6, line: 34, type: !7)
!43 = !DILocation(line: 34, column: 14, scope: !36)
!44 = !DILocalVariable(name: "argv", arg: 2, scope: !36, file: !6, line: 34, type: !39)
!45 = !DILocation(line: 34, column: 26, scope: !36)
!46 = !DILocation(line: 35, column: 9, scope: !47)
!47 = distinct !DILexicalBlock(scope: !36, file: !6, line: 35, column: 9)
!48 = !DILocation(line: 35, column: 14, scope: !47)
!49 = !DILocation(line: 35, column: 9, scope: !36)
!50 = !DILocation(line: 36, column: 9, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !6, line: 35, column: 20)
!52 = !DILocalVariable(name: "g", scope: !36, file: !6, line: 39, type: !7)
!53 = !DILocation(line: 39, column: 9, scope: !36)
!54 = !DILocation(line: 39, column: 18, scope: !36)
!55 = !DILocation(line: 39, column: 13, scope: !36)
!56 = !DILocalVariable(name: "i", scope: !57, file: !6, line: 41, type: !7)
!57 = distinct !DILexicalBlock(scope: !36, file: !6, line: 41, column: 5)
!58 = !DILocation(line: 41, column: 14, scope: !57)
!59 = !DILocation(line: 41, column: 10, scope: !57)
!60 = !DILocation(line: 41, column: 21, scope: !61)
!61 = distinct !DILexicalBlock(scope: !57, file: !6, line: 41, column: 5)
!62 = !DILocation(line: 41, column: 25, scope: !61)
!63 = !DILocation(line: 41, column: 23, scope: !61)
!64 = !DILocation(line: 41, column: 5, scope: !57)
!65 = !DILocation(line: 42, column: 17, scope: !66)
!66 = distinct !DILexicalBlock(scope: !61, file: !6, line: 41, column: 36)
!67 = !DILocation(line: 42, column: 25, scope: !66)
!68 = !DILocation(line: 42, column: 30, scope: !66)
!69 = !DILocation(line: 42, column: 20, scope: !66)
!70 = !DILocation(line: 42, column: 13, scope: !66)
!71 = !DILocation(line: 42, column: 11, scope: !66)
!72 = !DILocation(line: 43, column: 5, scope: !66)
!73 = !DILocation(line: 41, column: 31, scope: !61)
!74 = !DILocation(line: 41, column: 5, scope: !61)
!75 = distinct !{!75, !64, !76}
!76 = !DILocation(line: 43, column: 5, scope: !57)
!77 = !DILocation(line: 45, column: 14, scope: !36)
!78 = !DILocation(line: 45, column: 12, scope: !36)
!79 = !DILocation(line: 47, column: 5, scope: !36)
!80 = !DILocation(line: 49, column: 5, scope: !36)
!81 = !DILocation(line: 50, column: 1, scope: !36)

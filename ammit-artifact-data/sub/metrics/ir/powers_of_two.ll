; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/powers_of_two.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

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
  store i32 0, i32* %retval, align 4, !dbg !21
  br label %return, !dbg !21

if.end:                                           ; preds = %entry
  %1 = load i32, i32* %n.addr, align 4, !dbg !23
  %2 = load i32, i32* %n.addr, align 4, !dbg !24
  %3 = sub i32 %2, 1055067187
  %4 = sub i32 %3, 1
  %5 = add i32 %4, 1055067187
  %sub = sub nsw i32 %2, 1, !dbg !25
  %6 = xor i32 %5, -1
  %7 = xor i32 %1, %6
  %8 = and i32 %7, %1
  %and = and i32 %1, %5, !dbg !26
  %cmp1 = icmp eq i32 %8, 0, !dbg !27
  %conv = zext i1 %cmp1 to i32, !dbg !27
  store i32 %conv, i32* %retval, align 4, !dbg !28
  br label %return, !dbg !28

return:                                           ; preds = %if.end, %if.then
  %9 = load i32, i32* %retval, align 4, !dbg !29
  ret i32 %9, !dbg !29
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

for.cond:                                         ; preds = %for.inc, %if.end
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
  %8 = add i32 %7, -220762484
  %9 = add i32 %8, 1
  %10 = sub i32 %9, -220762484
  %inc = add nsw i32 %7, 1, !dbg !67
  store i32 %10, i32* %count, align 4, !dbg !67
  br label %if.end4, !dbg !69

if.end4:                                          ; preds = %if.then3, %for.body
  br label %for.inc, !dbg !70

for.inc:                                          ; preds = %if.end4
  %11 = load i32, i32* %i, align 4, !dbg !71
  %12 = sub i32 0, %11
  %13 = sub i32 0, 1
  %14 = add i32 %12, %13
  %15 = sub i32 0, %14
  %inc5 = add nsw i32 %11, 1, !dbg !71
  store i32 %15, i32* %i, align 4, !dbg !71
  br label %for.cond, !dbg !72, !llvm.loop !73

for.end:                                          ; preds = %for.cond
  %16 = load i32, i32* %count, align 4, !dbg !75
  store i32 %16, i32* @result, align 4, !dbg !76
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !77
  store i32 0, i32* %retval, align 4, !dbg !78
  br label %return, !dbg !78

return:                                           ; preds = %for.end, %if.then
  %17 = load i32, i32* %retval, align 4, !dbg !79
  ret i32 %17, !dbg !79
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

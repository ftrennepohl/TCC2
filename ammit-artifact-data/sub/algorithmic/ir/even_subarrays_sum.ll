; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %even_count = alloca i32, align 4
  %odd_count = alloca i32, align 4
  %prefix_sum = alloca i32, align 4
  %total = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %even_count, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 1, i32* %even_count, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %odd_count, metadata !30, metadata !DIExpression()), !dbg !31
  store i32 0, i32* %odd_count, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32* %prefix_sum, metadata !32, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %prefix_sum, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %total, metadata !34, metadata !DIExpression()), !dbg !35
  store i32 0, i32* %total, align 4, !dbg !35
  call void @llvm.dbg.declare(metadata i32* %i, metadata !36, metadata !DIExpression()), !dbg !38
  store i32 1, i32* %i, align 4, !dbg !38
  br label %for.cond, !dbg !39

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !40
  %2 = load i32, i32* %argc.addr, align 4, !dbg !42
  %cmp1 = icmp slt i32 %1, %2, !dbg !43
  br i1 %cmp1, label %for.body, label %for.end, !dbg !44

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !45, metadata !DIExpression()), !dbg !47
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !48
  %4 = load i32, i32* %i, align 4, !dbg !49
  %idxprom = sext i32 %4 to i64, !dbg !48
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !48
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !48
  %call = call i32 @atoi(i8* %5), !dbg !50
  store i32 %call, i32* %value, align 4, !dbg !47
  %6 = load i32, i32* %value, align 4, !dbg !51
  %7 = load i32, i32* %prefix_sum, align 4, !dbg !52
  %8 = sub i32 %7, 1183562122
  %9 = add i32 %8, %6
  %10 = add i32 %9, 1183562122
  %add = add nsw i32 %7, %6, !dbg !52
  store i32 %10, i32* %prefix_sum, align 4, !dbg !52
  %11 = load i32, i32* %prefix_sum, align 4, !dbg !53
  %12 = xor i32 1, -1
  %13 = xor i32 %11, %12
  %14 = and i32 %13, %11
  %and = and i32 %11, 1, !dbg !55
  %cmp2 = icmp eq i32 %14, 0, !dbg !56
  br i1 %cmp2, label %if.then3, label %if.else, !dbg !57

if.then3:                                         ; preds = %for.body
  %15 = load i32, i32* %even_count, align 4, !dbg !58
  %16 = load i32, i32* %total, align 4, !dbg !60
  %17 = sub i32 0, %16
  %18 = sub i32 0, %15
  %19 = add i32 %17, %18
  %20 = sub i32 0, %19
  %add4 = add nsw i32 %16, %15, !dbg !60
  store i32 %20, i32* %total, align 4, !dbg !60
  %21 = load i32, i32* %even_count, align 4, !dbg !61
  %22 = sub i32 %21, 351699073
  %23 = add i32 %22, 1
  %24 = add i32 %23, 351699073
  %inc = add nsw i32 %21, 1, !dbg !61
  store i32 %24, i32* %even_count, align 4, !dbg !61
  br label %if.end7, !dbg !62

if.else:                                          ; preds = %for.body
  %25 = load i32, i32* %odd_count, align 4, !dbg !63
  %26 = load i32, i32* %total, align 4, !dbg !65
  %27 = sub i32 %26, -277509053
  %28 = add i32 %27, %25
  %29 = add i32 %28, -277509053
  %add5 = add nsw i32 %26, %25, !dbg !65
  store i32 %29, i32* %total, align 4, !dbg !65
  %30 = load i32, i32* %odd_count, align 4, !dbg !66
  %31 = add i32 %30, -1880280915
  %32 = add i32 %31, 1
  %33 = sub i32 %32, -1880280915
  %inc6 = add nsw i32 %30, 1, !dbg !66
  store i32 %33, i32* %odd_count, align 4, !dbg !66
  br label %if.end7

if.end7:                                          ; preds = %if.else, %if.then3
  br label %for.inc, !dbg !67

for.inc:                                          ; preds = %if.end7
  %34 = load i32, i32* %i, align 4, !dbg !68
  %35 = sub i32 %34, 149234485
  %36 = add i32 %35, 1
  %37 = add i32 %36, 149234485
  %inc8 = add nsw i32 %34, 1, !dbg !68
  store i32 %37, i32* %i, align 4, !dbg !68
  br label %for.cond, !dbg !69, !llvm.loop !70

for.end:                                          ; preds = %for.cond
  %38 = load i32, i32* %total, align 4, !dbg !72
  store i32 %38, i32* @result, align 4, !dbg !73
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !74
  store i32 0, i32* %retval, align 4, !dbg !75
  br label %return, !dbg !75

return:                                           ; preds = %for.end, %if.then
  %39 = load i32, i32* %retval, align 4, !dbg !76
  ret i32 %39, !dbg !76
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 25, type: !7)
!19 = !DILocation(line: 25, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 25, type: !15)
!21 = !DILocation(line: 25, column: 26, scope: !12)
!22 = !DILocation(line: 26, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!24 = !DILocation(line: 26, column: 14, scope: !23)
!25 = !DILocation(line: 26, column: 9, scope: !12)
!26 = !DILocation(line: 27, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 26, column: 20)
!28 = !DILocalVariable(name: "even_count", scope: !12, file: !6, line: 31, type: !7)
!29 = !DILocation(line: 31, column: 9, scope: !12)
!30 = !DILocalVariable(name: "odd_count", scope: !12, file: !6, line: 32, type: !7)
!31 = !DILocation(line: 32, column: 9, scope: !12)
!32 = !DILocalVariable(name: "prefix_sum", scope: !12, file: !6, line: 33, type: !7)
!33 = !DILocation(line: 33, column: 9, scope: !12)
!34 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 34, type: !7)
!35 = !DILocation(line: 34, column: 9, scope: !12)
!36 = !DILocalVariable(name: "i", scope: !37, file: !6, line: 36, type: !7)
!37 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 5)
!38 = !DILocation(line: 36, column: 14, scope: !37)
!39 = !DILocation(line: 36, column: 10, scope: !37)
!40 = !DILocation(line: 36, column: 21, scope: !41)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 36, column: 5)
!42 = !DILocation(line: 36, column: 25, scope: !41)
!43 = !DILocation(line: 36, column: 23, scope: !41)
!44 = !DILocation(line: 36, column: 5, scope: !37)
!45 = !DILocalVariable(name: "value", scope: !46, file: !6, line: 37, type: !7)
!46 = distinct !DILexicalBlock(scope: !41, file: !6, line: 36, column: 36)
!47 = !DILocation(line: 37, column: 13, scope: !46)
!48 = !DILocation(line: 37, column: 26, scope: !46)
!49 = !DILocation(line: 37, column: 31, scope: !46)
!50 = !DILocation(line: 37, column: 21, scope: !46)
!51 = !DILocation(line: 38, column: 23, scope: !46)
!52 = !DILocation(line: 38, column: 20, scope: !46)
!53 = !DILocation(line: 40, column: 14, scope: !54)
!54 = distinct !DILexicalBlock(scope: !46, file: !6, line: 40, column: 13)
!55 = !DILocation(line: 40, column: 25, scope: !54)
!56 = !DILocation(line: 40, column: 30, scope: !54)
!57 = !DILocation(line: 40, column: 13, scope: !46)
!58 = !DILocation(line: 42, column: 22, scope: !59)
!59 = distinct !DILexicalBlock(scope: !54, file: !6, line: 40, column: 36)
!60 = !DILocation(line: 42, column: 19, scope: !59)
!61 = !DILocation(line: 43, column: 23, scope: !59)
!62 = !DILocation(line: 44, column: 9, scope: !59)
!63 = !DILocation(line: 46, column: 22, scope: !64)
!64 = distinct !DILexicalBlock(scope: !54, file: !6, line: 44, column: 16)
!65 = !DILocation(line: 46, column: 19, scope: !64)
!66 = !DILocation(line: 47, column: 22, scope: !64)
!67 = !DILocation(line: 49, column: 5, scope: !46)
!68 = !DILocation(line: 36, column: 31, scope: !41)
!69 = !DILocation(line: 36, column: 5, scope: !41)
!70 = distinct !{!70, !44, !71}
!71 = !DILocation(line: 49, column: 5, scope: !37)
!72 = !DILocation(line: 51, column: 14, scope: !12)
!73 = !DILocation(line: 51, column: 12, scope: !12)
!74 = !DILocation(line: 53, column: 5, scope: !12)
!75 = !DILocation(line: 55, column: 5, scope: !12)
!76 = !DILocation(line: 56, column: 1, scope: !12)

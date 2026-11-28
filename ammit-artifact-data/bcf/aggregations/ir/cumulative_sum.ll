; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/cumulative_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/cumulative_sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %running_sum = alloca i32, align 4
  %cumulative_sum = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  %cmp = icmp sle i32 %0, 1, !dbg !24
  br i1 %cmp, label %if.then, label %if.end, !dbg !25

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
  store i32 1, i32* %retval, align 4, !dbg !26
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
  br label %return, !dbg !26

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %running_sum, metadata !28, metadata !DIExpression()), !dbg !29
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB4, label %originalBB4alteredBB

originalBB4:                                      ; preds = %if.end, %originalBB4alteredBB
  store i32 0, i32* %running_sum, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %cumulative_sum, metadata !30, metadata !DIExpression()), !dbg !31
  store i32 0, i32* %cumulative_sum, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32* %i, metadata !32, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %i, align 4, !dbg !34
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart26, label %originalBB4alteredBB

originalBBpart26:                                 ; preds = %originalBB4
  br label %for.cond, !dbg !35

for.cond:                                         ; preds = %for.inc, %originalBBpart26
  %33 = load i32, i32* %i, align 4, !dbg !36
  %34 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp1 = icmp slt i32 %33, %34, !dbg !39
  br i1 %cmp1, label %for.body, label %for.end, !dbg !40

for.body:                                         ; preds = %for.cond
  %35 = load i8**, i8*** %argv.addr, align 8, !dbg !41
  %36 = load i32, i32* %i, align 4, !dbg !43
  %idxprom = sext i32 %36 to i64, !dbg !41
  %arrayidx = getelementptr inbounds i8*, i8** %35, i64 %idxprom, !dbg !41
  %37 = load i8*, i8** %arrayidx, align 8, !dbg !41
  %call = call i32 @atoi(i8* %37), !dbg !44
  %38 = load i32, i32* %running_sum, align 4, !dbg !45
  %add = add nsw i32 %38, %call, !dbg !45
  store i32 %add, i32* %running_sum, align 4, !dbg !45
  %39 = load i32, i32* %running_sum, align 4, !dbg !46
  %40 = load i32, i32* %cumulative_sum, align 4, !dbg !47
  %add2 = add nsw i32 %40, %39, !dbg !47
  store i32 %add2, i32* %cumulative_sum, align 4, !dbg !47
  br label %for.inc, !dbg !48

for.inc:                                          ; preds = %for.body
  %41 = load i32, i32* %i, align 4, !dbg !49
  %inc = add nsw i32 %41, 1, !dbg !49
  store i32 %inc, i32* %i, align 4, !dbg !49
  br label %for.cond, !dbg !50, !llvm.loop !51

for.end:                                          ; preds = %for.cond
  %42 = load i32, i32* @x
  %43 = load i32, i32* @y
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBB8, label %originalBB8alteredBB

originalBB8:                                      ; preds = %for.end, %originalBB8alteredBB
  %50 = load i32, i32* %cumulative_sum, align 4, !dbg !53
  store i32 %50, i32* @result, align 4, !dbg !54
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !55
  store i32 0, i32* %retval, align 4, !dbg !56
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart210, label %originalBB8alteredBB

originalBBpart210:                                ; preds = %originalBB8
  br label %return, !dbg !56

return:                                           ; preds = %originalBBpart210, %originalBBpart2
  %59 = load i32, i32* %retval, align 4, !dbg !57
  ret i32 %59, !dbg !57

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %originalBB

originalBB4alteredBB:                             ; preds = %originalBB4, %if.end
  store i32 0, i32* %running_sum, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !58, metadata !DIExpression()), !dbg !31
  store i32 0, i32* %cumulative_sum, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !64, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %i, align 4, !dbg !34
  br label %originalBB4

originalBB8alteredBB:                             ; preds = %originalBB8, %for.end
  %60 = load i32, i32* %cumulative_sum, align 4, !dbg !53
  store i32 %60, i32* @result, align 4, !dbg !54
  %call3alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !55
  store i32 0, i32* %retval, align 4, !dbg !56
  br label %originalBB8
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/cumulative_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/cumulative_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!19 = !DILocation(line: 26, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 26, type: !15)
!21 = !DILocation(line: 26, column: 26, scope: !12)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 14, scope: !23)
!25 = !DILocation(line: 27, column: 9, scope: !12)
!26 = !DILocation(line: 28, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 20)
!28 = !DILocalVariable(name: "running_sum", scope: !12, file: !6, line: 31, type: !7)
!29 = !DILocation(line: 31, column: 9, scope: !12)
!30 = !DILocalVariable(name: "cumulative_sum", scope: !12, file: !6, line: 32, type: !7)
!31 = !DILocation(line: 32, column: 9, scope: !12)
!32 = !DILocalVariable(name: "i", scope: !33, file: !6, line: 34, type: !7)
!33 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!34 = !DILocation(line: 34, column: 14, scope: !33)
!35 = !DILocation(line: 34, column: 10, scope: !33)
!36 = !DILocation(line: 34, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 34, column: 5)
!38 = !DILocation(line: 34, column: 25, scope: !37)
!39 = !DILocation(line: 34, column: 23, scope: !37)
!40 = !DILocation(line: 34, column: 5, scope: !33)
!41 = !DILocation(line: 35, column: 29, scope: !42)
!42 = distinct !DILexicalBlock(scope: !37, file: !6, line: 34, column: 36)
!43 = !DILocation(line: 35, column: 34, scope: !42)
!44 = !DILocation(line: 35, column: 24, scope: !42)
!45 = !DILocation(line: 35, column: 21, scope: !42)
!46 = !DILocation(line: 36, column: 27, scope: !42)
!47 = !DILocation(line: 36, column: 24, scope: !42)
!48 = !DILocation(line: 37, column: 5, scope: !42)
!49 = !DILocation(line: 34, column: 31, scope: !37)
!50 = !DILocation(line: 34, column: 5, scope: !37)
!51 = distinct !{!51, !40, !52}
!52 = !DILocation(line: 37, column: 5, scope: !33)
!53 = !DILocation(line: 39, column: 14, scope: !12)
!54 = !DILocation(line: 39, column: 12, scope: !12)
!55 = !DILocation(line: 41, column: 5, scope: !12)
!56 = !DILocation(line: 43, column: 5, scope: !12)
!57 = !DILocation(line: 44, column: 1, scope: !12)
!58 = !DILocalVariable(name: "cumulative_sum", scope: !59, file: !6, line: 32, type: !7)
!59 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !60, retainedNodes: !4)
!60 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !61, splitDebugInlining: false, nameTableKind: None)
!61 = !{!62}
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "result", scope: !60, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!64 = !DILocalVariable(name: "i", scope: !65, file: !6, line: 34, type: !7)
!65 = distinct !DILexicalBlock(scope: !59, file: !6, line: 34, column: 5)

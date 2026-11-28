; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/cumulative_product.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/cumulative_product.c"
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
  %running_product = alloca i32, align 4
  %cumulative_product = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %running_product, metadata !28, metadata !DIExpression()), !dbg !29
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
  store i32 1, i32* %running_product, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %cumulative_product, metadata !30, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %cumulative_product, align 4, !dbg !31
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

for.cond:                                         ; preds = %originalBBpart213, %originalBBpart26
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
  %38 = load i32, i32* %running_product, align 4, !dbg !45
  %mul = mul nsw i32 %38, %call, !dbg !45
  store i32 %mul, i32* %running_product, align 4, !dbg !45
  %39 = load i32, i32* %running_product, align 4, !dbg !46
  %40 = load i32, i32* %cumulative_product, align 4, !dbg !47
  %mul2 = mul nsw i32 %40, %39, !dbg !47
  store i32 %mul2, i32* %cumulative_product, align 4, !dbg !47
  br label %for.inc, !dbg !48

for.inc:                                          ; preds = %for.body
  %41 = load i32, i32* @x
  %42 = load i32, i32* @y
  %43 = sub i32 %41, 1
  %44 = mul i32 %41, %43
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %42, 10
  %48 = or i1 %46, %47
  br i1 %48, label %originalBB8, label %originalBB8alteredBB

originalBB8:                                      ; preds = %for.inc, %originalBB8alteredBB
  %49 = load i32, i32* %i, align 4, !dbg !49
  %inc = add nsw i32 %49, 1, !dbg !49
  store i32 %inc, i32* %i, align 4, !dbg !49
  %50 = load i32, i32* @x
  %51 = load i32, i32* @y
  %52 = sub i32 %50, 1
  %53 = mul i32 %50, %52
  %54 = urem i32 %53, 2
  %55 = icmp eq i32 %54, 0
  %56 = icmp slt i32 %51, 10
  %57 = or i1 %55, %56
  br i1 %57, label %originalBBpart213, label %originalBB8alteredBB

originalBBpart213:                                ; preds = %originalBB8
  br label %for.cond, !dbg !50, !llvm.loop !51

for.end:                                          ; preds = %for.cond
  %58 = load i32, i32* %cumulative_product, align 4, !dbg !53
  store i32 %58, i32* @result, align 4, !dbg !54
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !55
  store i32 0, i32* %retval, align 4, !dbg !56
  br label %return, !dbg !56

return:                                           ; preds = %for.end, %originalBBpart2
  %59 = load i32, i32* %retval, align 4, !dbg !57
  ret i32 %59, !dbg !57

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %originalBB

originalBB4alteredBB:                             ; preds = %originalBB4, %if.end
  store i32 1, i32* %running_product, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !58, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %cumulative_product, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !64, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %i, align 4, !dbg !34
  br label %originalBB4

originalBB8alteredBB:                             ; preds = %originalBB8, %for.inc
  %60 = load i32, i32* %i, align 4, !dbg !49
  %_ = shl i32 %60, 1
  %_9 = shl i32 %60, 1
  %_10 = shl i32 %60, 1
  %_11 = shl i32 %60, 1
  %incalteredBB = add nsw i32 %60, 1, !dbg !49
  store i32 %incalteredBB, i32* %i, align 4, !dbg !49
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/cumulative_product.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/cumulative_product.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "running_product", scope: !12, file: !6, line: 31, type: !7)
!29 = !DILocation(line: 31, column: 9, scope: !12)
!30 = !DILocalVariable(name: "cumulative_product", scope: !12, file: !6, line: 32, type: !7)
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
!41 = !DILocation(line: 35, column: 33, scope: !42)
!42 = distinct !DILexicalBlock(scope: !37, file: !6, line: 34, column: 36)
!43 = !DILocation(line: 35, column: 38, scope: !42)
!44 = !DILocation(line: 35, column: 28, scope: !42)
!45 = !DILocation(line: 35, column: 25, scope: !42)
!46 = !DILocation(line: 36, column: 31, scope: !42)
!47 = !DILocation(line: 36, column: 28, scope: !42)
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
!58 = !DILocalVariable(name: "cumulative_product", scope: !59, file: !6, line: 32, type: !7)
!59 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !60, retainedNodes: !4)
!60 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !61, splitDebugInlining: false, nameTableKind: None)
!61 = !{!62}
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "result", scope: !60, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!64 = !DILocalVariable(name: "i", scope: !65, file: !6, line: 34, type: !7)
!65 = distinct !DILexicalBlock(scope: !59, file: !6, line: 34, column: 5)

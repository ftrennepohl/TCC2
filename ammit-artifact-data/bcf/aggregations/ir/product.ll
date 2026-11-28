; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/product.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/product.c"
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
  %product = alloca i32, align 4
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
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %return, !dbg !26

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %product, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 1, i32* %product, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !30, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %originalBBpart28, %if.end
  %1 = load i32, i32* @x
  %2 = load i32, i32* @y
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.cond, %originalBBalteredBB
  %9 = load i32, i32* %i, align 4, !dbg !34
  %10 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %9, %10, !dbg !37
  %11 = load i32, i32* @x
  %12 = load i32, i32* @y
  %13 = sub i32 %11, 1
  %14 = mul i32 %11, %13
  %15 = urem i32 %14, 2
  %16 = icmp eq i32 %15, 0
  %17 = icmp slt i32 %12, 10
  %18 = or i1 %16, %17
  br i1 %18, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %originalBBpart2
  %19 = load i8**, i8*** %argv.addr, align 8, !dbg !39
  %20 = load i32, i32* %i, align 4, !dbg !41
  %idxprom = sext i32 %20 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %19, i64 %idxprom, !dbg !39
  %21 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %21), !dbg !42
  %22 = load i32, i32* %product, align 4, !dbg !43
  %mul = mul nsw i32 %22, %call, !dbg !43
  store i32 %mul, i32* %product, align 4, !dbg !43
  br label %for.inc, !dbg !44

for.inc:                                          ; preds = %for.body
  %23 = load i32, i32* @x
  %24 = load i32, i32* @y
  %25 = sub i32 %23, 1
  %26 = mul i32 %23, %25
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %24, 10
  %30 = or i1 %28, %29
  br i1 %30, label %originalBB3, label %originalBB3alteredBB

originalBB3:                                      ; preds = %for.inc, %originalBB3alteredBB
  %31 = load i32, i32* %i, align 4, !dbg !45
  %inc = add nsw i32 %31, 1, !dbg !45
  store i32 %inc, i32* %i, align 4, !dbg !45
  %32 = load i32, i32* @x
  %33 = load i32, i32* @y
  %34 = sub i32 %32, 1
  %35 = mul i32 %32, %34
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %33, 10
  %39 = or i1 %37, %38
  br i1 %39, label %originalBBpart28, label %originalBB3alteredBB

originalBBpart28:                                 ; preds = %originalBB3
  br label %for.cond, !dbg !46, !llvm.loop !47

for.end:                                          ; preds = %originalBBpart2
  %40 = load i32, i32* %product, align 4, !dbg !49
  store i32 %40, i32* @result, align 4, !dbg !50
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !51
  store i32 0, i32* %retval, align 4, !dbg !52
  br label %return, !dbg !52

return:                                           ; preds = %for.end, %if.then
  %41 = load i32, i32* %retval, align 4, !dbg !53
  ret i32 %41, !dbg !53

originalBBalteredBB:                              ; preds = %originalBB, %for.cond
  %42 = load i32, i32* %i, align 4, !dbg !34
  %43 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1alteredBB = icmp slt i32 %42, %43, !dbg !37
  br label %originalBB

originalBB3alteredBB:                             ; preds = %originalBB3, %for.inc
  %44 = load i32, i32* %i, align 4, !dbg !45
  %_ = shl i32 %44, 1
  %_4 = sub i32 %44, 1
  %gen = mul i32 %_4, 1
  %_5 = sub i32 0, %44
  %gen6 = add i32 %_5, 1
  %incalteredBB = add nsw i32 %44, 1, !dbg !45
  store i32 %incalteredBB, i32* %i, align 4, !dbg !45
  br label %originalBB3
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/product.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/product.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 21, type: !7)
!19 = !DILocation(line: 21, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 21, type: !15)
!21 = !DILocation(line: 21, column: 26, scope: !12)
!22 = !DILocation(line: 22, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 22, column: 9)
!24 = !DILocation(line: 22, column: 14, scope: !23)
!25 = !DILocation(line: 22, column: 9, scope: !12)
!26 = !DILocation(line: 23, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 22, column: 20)
!28 = !DILocalVariable(name: "product", scope: !12, file: !6, line: 26, type: !7)
!29 = !DILocation(line: 26, column: 9, scope: !12)
!30 = !DILocalVariable(name: "i", scope: !31, file: !6, line: 28, type: !7)
!31 = distinct !DILexicalBlock(scope: !12, file: !6, line: 28, column: 5)
!32 = !DILocation(line: 28, column: 14, scope: !31)
!33 = !DILocation(line: 28, column: 10, scope: !31)
!34 = !DILocation(line: 28, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !31, file: !6, line: 28, column: 5)
!36 = !DILocation(line: 28, column: 25, scope: !35)
!37 = !DILocation(line: 28, column: 23, scope: !35)
!38 = !DILocation(line: 28, column: 5, scope: !31)
!39 = !DILocation(line: 29, column: 25, scope: !40)
!40 = distinct !DILexicalBlock(scope: !35, file: !6, line: 28, column: 36)
!41 = !DILocation(line: 29, column: 30, scope: !40)
!42 = !DILocation(line: 29, column: 20, scope: !40)
!43 = !DILocation(line: 29, column: 17, scope: !40)
!44 = !DILocation(line: 30, column: 5, scope: !40)
!45 = !DILocation(line: 28, column: 31, scope: !35)
!46 = !DILocation(line: 28, column: 5, scope: !35)
!47 = distinct !{!47, !38, !48}
!48 = !DILocation(line: 30, column: 5, scope: !31)
!49 = !DILocation(line: 32, column: 14, scope: !12)
!50 = !DILocation(line: 32, column: 12, scope: !12)
!51 = !DILocation(line: 34, column: 5, scope: !12)
!52 = !DILocation(line: 36, column: 5, scope: !12)
!53 = !DILocation(line: 37, column: 1, scope: !12)

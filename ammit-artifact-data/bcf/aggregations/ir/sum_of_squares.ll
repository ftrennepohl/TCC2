; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/sum_of_squares.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/sum_of_squares.c"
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
  %sum_sq = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %sum_sq, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 0, i32* %sum_sq, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !30, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %for.inc, %if.end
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
  call void @llvm.dbg.declare(metadata i32* %value, metadata !39, metadata !DIExpression()), !dbg !41
  %19 = load i8**, i8*** %argv.addr, align 8, !dbg !42
  %20 = load i32, i32* %i, align 4, !dbg !43
  %idxprom = sext i32 %20 to i64, !dbg !42
  %arrayidx = getelementptr inbounds i8*, i8** %19, i64 %idxprom, !dbg !42
  %21 = load i8*, i8** %arrayidx, align 8, !dbg !42
  %call = call i32 @atoi(i8* %21), !dbg !44
  store i32 %call, i32* %value, align 4, !dbg !41
  %22 = load i32, i32* %value, align 4, !dbg !45
  %23 = load i32, i32* %value, align 4, !dbg !46
  %mul = mul nsw i32 %22, %23, !dbg !47
  %24 = load i32, i32* %sum_sq, align 4, !dbg !48
  %add = add nsw i32 %24, %mul, !dbg !48
  store i32 %add, i32* %sum_sq, align 4, !dbg !48
  br label %for.inc, !dbg !49

for.inc:                                          ; preds = %for.body
  %25 = load i32, i32* %i, align 4, !dbg !50
  %inc = add nsw i32 %25, 1, !dbg !50
  store i32 %inc, i32* %i, align 4, !dbg !50
  br label %for.cond, !dbg !51, !llvm.loop !52

for.end:                                          ; preds = %originalBBpart2
  %26 = load i32, i32* @x
  %27 = load i32, i32* @y
  %28 = sub i32 %26, 1
  %29 = mul i32 %26, %28
  %30 = urem i32 %29, 2
  %31 = icmp eq i32 %30, 0
  %32 = icmp slt i32 %27, 10
  %33 = or i1 %31, %32
  br i1 %33, label %originalBB3, label %originalBB3alteredBB

originalBB3:                                      ; preds = %for.end, %originalBB3alteredBB
  %34 = load i32, i32* %sum_sq, align 4, !dbg !54
  store i32 %34, i32* @result, align 4, !dbg !55
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !56
  store i32 0, i32* %retval, align 4, !dbg !57
  %35 = load i32, i32* @x
  %36 = load i32, i32* @y
  %37 = sub i32 %35, 1
  %38 = mul i32 %35, %37
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %36, 10
  %42 = or i1 %40, %41
  br i1 %42, label %originalBBpart25, label %originalBB3alteredBB

originalBBpart25:                                 ; preds = %originalBB3
  br label %return, !dbg !57

return:                                           ; preds = %originalBBpart25, %if.then
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %return, %originalBB7alteredBB
  %51 = load i32, i32* %retval, align 4, !dbg !58
  %52 = load i32, i32* @x
  %53 = load i32, i32* @y
  %54 = sub i32 %52, 1
  %55 = mul i32 %52, %54
  %56 = urem i32 %55, 2
  %57 = icmp eq i32 %56, 0
  %58 = icmp slt i32 %53, 10
  %59 = or i1 %57, %58
  br i1 %59, label %originalBBpart29, label %originalBB7alteredBB

originalBBpart29:                                 ; preds = %originalBB7
  ret i32 %51, !dbg !58

originalBBalteredBB:                              ; preds = %originalBB, %for.cond
  %60 = load i32, i32* %i, align 4, !dbg !34
  %61 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1alteredBB = icmp slt i32 %60, %61, !dbg !37
  br label %originalBB

originalBB3alteredBB:                             ; preds = %originalBB3, %for.end
  %62 = load i32, i32* %sum_sq, align 4, !dbg !54
  store i32 %62, i32* @result, align 4, !dbg !55
  %call2alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !56
  store i32 0, i32* %retval, align 4, !dbg !57
  br label %originalBB3

originalBB7alteredBB:                             ; preds = %originalBB7, %return
  %63 = load i32, i32* %retval, align 4, !dbg !58
  br label %originalBB7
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/sum_of_squares.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/sum_of_squares.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 24, type: !13, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 24, type: !7)
!19 = !DILocation(line: 24, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 24, type: !15)
!21 = !DILocation(line: 24, column: 26, scope: !12)
!22 = !DILocation(line: 25, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 25, column: 9)
!24 = !DILocation(line: 25, column: 14, scope: !23)
!25 = !DILocation(line: 25, column: 9, scope: !12)
!26 = !DILocation(line: 26, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 25, column: 20)
!28 = !DILocalVariable(name: "sum_sq", scope: !12, file: !6, line: 29, type: !7)
!29 = !DILocation(line: 29, column: 9, scope: !12)
!30 = !DILocalVariable(name: "i", scope: !31, file: !6, line: 31, type: !7)
!31 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 5)
!32 = !DILocation(line: 31, column: 14, scope: !31)
!33 = !DILocation(line: 31, column: 10, scope: !31)
!34 = !DILocation(line: 31, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !31, file: !6, line: 31, column: 5)
!36 = !DILocation(line: 31, column: 25, scope: !35)
!37 = !DILocation(line: 31, column: 23, scope: !35)
!38 = !DILocation(line: 31, column: 5, scope: !31)
!39 = !DILocalVariable(name: "value", scope: !40, file: !6, line: 32, type: !7)
!40 = distinct !DILexicalBlock(scope: !35, file: !6, line: 31, column: 36)
!41 = !DILocation(line: 32, column: 13, scope: !40)
!42 = !DILocation(line: 32, column: 26, scope: !40)
!43 = !DILocation(line: 32, column: 31, scope: !40)
!44 = !DILocation(line: 32, column: 21, scope: !40)
!45 = !DILocation(line: 33, column: 19, scope: !40)
!46 = !DILocation(line: 33, column: 27, scope: !40)
!47 = !DILocation(line: 33, column: 25, scope: !40)
!48 = !DILocation(line: 33, column: 16, scope: !40)
!49 = !DILocation(line: 34, column: 5, scope: !40)
!50 = !DILocation(line: 31, column: 31, scope: !35)
!51 = !DILocation(line: 31, column: 5, scope: !35)
!52 = distinct !{!52, !38, !53}
!53 = !DILocation(line: 34, column: 5, scope: !31)
!54 = !DILocation(line: 36, column: 14, scope: !12)
!55 = !DILocation(line: 36, column: 12, scope: !12)
!56 = !DILocation(line: 38, column: 5, scope: !12)
!57 = !DILocation(line: 40, column: 5, scope: !12)
!58 = !DILocation(line: 41, column: 1, scope: !12)

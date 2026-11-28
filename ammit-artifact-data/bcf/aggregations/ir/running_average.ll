; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/running_average.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/running_average.c"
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
  %sum = alloca i32, align 4
  %total_running_average = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !28, metadata !DIExpression()), !dbg !29
  %1 = load i32, i32* @x
  %2 = load i32, i32* @y
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end, %originalBBalteredBB
  store i32 0, i32* %sum, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %total_running_average, metadata !30, metadata !DIExpression()), !dbg !31
  store i32 0, i32* %total_running_average, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32* %i, metadata !32, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %i, align 4, !dbg !34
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
  br label %for.cond, !dbg !35

for.cond:                                         ; preds = %for.inc, %originalBBpart2
  %17 = load i32, i32* %i, align 4, !dbg !36
  %18 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp1 = icmp slt i32 %17, %18, !dbg !39
  br i1 %cmp1, label %for.body, label %for.end, !dbg !40

for.body:                                         ; preds = %for.cond
  %19 = load i32, i32* @x
  %20 = load i32, i32* @y
  %21 = sub i32 %19, 1
  %22 = mul i32 %19, %21
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %20, 10
  %26 = or i1 %24, %25
  br i1 %26, label %originalBB4, label %originalBB4alteredBB

originalBB4:                                      ; preds = %for.body, %originalBB4alteredBB
  %27 = load i8**, i8*** %argv.addr, align 8, !dbg !41
  %28 = load i32, i32* %i, align 4, !dbg !43
  %idxprom = sext i32 %28 to i64, !dbg !41
  %arrayidx = getelementptr inbounds i8*, i8** %27, i64 %idxprom, !dbg !41
  %29 = load i8*, i8** %arrayidx, align 8, !dbg !41
  %call = call i32 @atoi(i8* %29), !dbg !44
  %30 = load i32, i32* %sum, align 4, !dbg !45
  %add = add nsw i32 %30, %call, !dbg !45
  store i32 %add, i32* %sum, align 4, !dbg !45
  %31 = load i32, i32* %sum, align 4, !dbg !46
  %32 = load i32, i32* %i, align 4, !dbg !47
  %div = sdiv i32 %31, %32, !dbg !48
  %33 = load i32, i32* %total_running_average, align 4, !dbg !49
  %add2 = add nsw i32 %33, %div, !dbg !49
  store i32 %add2, i32* %total_running_average, align 4, !dbg !49
  %34 = load i32, i32* @x
  %35 = load i32, i32* @y
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart221, label %originalBB4alteredBB

originalBBpart221:                                ; preds = %originalBB4
  br label %for.inc, !dbg !50

for.inc:                                          ; preds = %originalBBpart221
  %42 = load i32, i32* %i, align 4, !dbg !51
  %inc = add nsw i32 %42, 1, !dbg !51
  store i32 %inc, i32* %i, align 4, !dbg !51
  br label %for.cond, !dbg !52, !llvm.loop !53

for.end:                                          ; preds = %for.cond
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBB23, label %originalBB23alteredBB

originalBB23:                                     ; preds = %for.end, %originalBB23alteredBB
  %51 = load i32, i32* %total_running_average, align 4, !dbg !55
  store i32 %51, i32* @result, align 4, !dbg !56
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !57
  store i32 0, i32* %retval, align 4, !dbg !58
  %52 = load i32, i32* @x
  %53 = load i32, i32* @y
  %54 = sub i32 %52, 1
  %55 = mul i32 %52, %54
  %56 = urem i32 %55, 2
  %57 = icmp eq i32 %56, 0
  %58 = icmp slt i32 %53, 10
  %59 = or i1 %57, %58
  br i1 %59, label %originalBBpart225, label %originalBB23alteredBB

originalBBpart225:                                ; preds = %originalBB23
  br label %return, !dbg !58

return:                                           ; preds = %originalBBpart225, %if.then
  %60 = load i32, i32* %retval, align 4, !dbg !59
  ret i32 %60, !dbg !59

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  store i32 0, i32* %sum, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !60, metadata !DIExpression()), !dbg !31
  store i32 0, i32* %total_running_average, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !66, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %i, align 4, !dbg !34
  br label %originalBB

originalBB4alteredBB:                             ; preds = %originalBB4, %for.body
  %61 = load i8**, i8*** %argv.addr, align 8, !dbg !41
  %62 = load i32, i32* %i, align 4, !dbg !43
  %idxpromalteredBB = sext i32 %62 to i64, !dbg !41
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %61, i64 %idxpromalteredBB, !dbg !41
  %63 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !41
  %callalteredBB = call i32 @atoi(i8* %63), !dbg !44
  %64 = load i32, i32* %sum, align 4, !dbg !45
  %_ = sub i32 0, %64
  %gen = add i32 %_, %callalteredBB
  %_5 = shl i32 %64, %callalteredBB
  %addalteredBB = add nsw i32 %64, %callalteredBB, !dbg !45
  store i32 %addalteredBB, i32* %sum, align 4, !dbg !45
  %65 = load i32, i32* %sum, align 4, !dbg !46
  %66 = load i32, i32* %i, align 4, !dbg !47
  %_6 = shl i32 %65, %66
  %divalteredBB = sdiv i32 %65, %66, !dbg !48
  %67 = load i32, i32* %total_running_average, align 4, !dbg !49
  %_7 = sub i32 %67, %divalteredBB
  %gen8 = mul i32 %_7, %divalteredBB
  %_9 = sub i32 %67, %divalteredBB
  %gen10 = mul i32 %_9, %divalteredBB
  %_11 = sub i32 %67, %divalteredBB
  %gen12 = mul i32 %_11, %divalteredBB
  %_13 = sub i32 %67, %divalteredBB
  %gen14 = mul i32 %_13, %divalteredBB
  %_15 = sub i32 0, %67
  %gen16 = add i32 %_15, %divalteredBB
  %_17 = shl i32 %67, %divalteredBB
  %_18 = sub i32 %67, %divalteredBB
  %gen19 = mul i32 %_18, %divalteredBB
  %add2alteredBB = add nsw i32 %67, %divalteredBB, !dbg !49
  store i32 %add2alteredBB, i32* %total_running_average, align 4, !dbg !49
  br label %originalBB4

originalBB23alteredBB:                            ; preds = %originalBB23, %for.end
  %68 = load i32, i32* %total_running_average, align 4, !dbg !55
  store i32 %68, i32* @result, align 4, !dbg !56
  %call3alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !57
  store i32 0, i32* %retval, align 4, !dbg !58
  br label %originalBB23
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/running_average.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/running_average.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 31, type: !7)
!29 = !DILocation(line: 31, column: 9, scope: !12)
!30 = !DILocalVariable(name: "total_running_average", scope: !12, file: !6, line: 32, type: !7)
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
!41 = !DILocation(line: 35, column: 21, scope: !42)
!42 = distinct !DILexicalBlock(scope: !37, file: !6, line: 34, column: 36)
!43 = !DILocation(line: 35, column: 26, scope: !42)
!44 = !DILocation(line: 35, column: 16, scope: !42)
!45 = !DILocation(line: 35, column: 13, scope: !42)
!46 = !DILocation(line: 36, column: 34, scope: !42)
!47 = !DILocation(line: 36, column: 40, scope: !42)
!48 = !DILocation(line: 36, column: 38, scope: !42)
!49 = !DILocation(line: 36, column: 31, scope: !42)
!50 = !DILocation(line: 37, column: 5, scope: !42)
!51 = !DILocation(line: 34, column: 31, scope: !37)
!52 = !DILocation(line: 34, column: 5, scope: !37)
!53 = distinct !{!53, !40, !54}
!54 = !DILocation(line: 37, column: 5, scope: !33)
!55 = !DILocation(line: 39, column: 14, scope: !12)
!56 = !DILocation(line: 39, column: 12, scope: !12)
!57 = !DILocation(line: 41, column: 5, scope: !12)
!58 = !DILocation(line: 43, column: 5, scope: !12)
!59 = !DILocation(line: 44, column: 1, scope: !12)
!60 = !DILocalVariable(name: "total_running_average", scope: !61, file: !6, line: 32, type: !7)
!61 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !62, retainedNodes: !4)
!62 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !63, splitDebugInlining: false, nameTableKind: None)
!63 = !{!64}
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(name: "result", scope: !62, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!66 = !DILocalVariable(name: "i", scope: !67, file: !6, line: 34, type: !7)
!67 = distinct !DILexicalBlock(scope: !61, file: !6, line: 34, column: 5)

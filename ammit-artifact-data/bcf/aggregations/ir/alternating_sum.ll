; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/alternating_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/alternating_sum.c"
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
  %alt_sum = alloca i32, align 4
  %sign = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %alt_sum, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 0, i32* %alt_sum, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %sign, metadata !30, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %sign, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32* %i, metadata !32, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %i, align 4, !dbg !34
  br label %for.cond, !dbg !35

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
  %9 = load i32, i32* %i, align 4, !dbg !36
  %10 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp1 = icmp slt i32 %9, %10, !dbg !39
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
  br i1 %cmp1, label %for.body, label %for.end, !dbg !40

for.body:                                         ; preds = %originalBBpart2
  %19 = load i32, i32* @x
  %20 = load i32, i32* @y
  %21 = sub i32 %19, 1
  %22 = mul i32 %19, %21
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %20, 10
  %26 = or i1 %24, %25
  br i1 %26, label %originalBB3, label %originalBB3alteredBB

originalBB3:                                      ; preds = %for.body, %originalBB3alteredBB
  %27 = load i32, i32* %sign, align 4, !dbg !41
  %28 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %29 = load i32, i32* %i, align 4, !dbg !44
  %idxprom = sext i32 %29 to i64, !dbg !43
  %arrayidx = getelementptr inbounds i8*, i8** %28, i64 %idxprom, !dbg !43
  %30 = load i8*, i8** %arrayidx, align 8, !dbg !43
  %call = call i32 @atoi(i8* %30), !dbg !45
  %mul = mul nsw i32 %27, %call, !dbg !46
  %31 = load i32, i32* %alt_sum, align 4, !dbg !47
  %add = add nsw i32 %31, %mul, !dbg !47
  store i32 %add, i32* %alt_sum, align 4, !dbg !47
  %32 = load i32, i32* %sign, align 4, !dbg !48
  %sub = sub nsw i32 0, %32, !dbg !49
  store i32 %sub, i32* %sign, align 4, !dbg !50
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBBpart226, label %originalBB3alteredBB

originalBBpart226:                                ; preds = %originalBB3
  br label %for.inc, !dbg !51

for.inc:                                          ; preds = %originalBBpart226
  %41 = load i32, i32* %i, align 4, !dbg !52
  %inc = add nsw i32 %41, 1, !dbg !52
  store i32 %inc, i32* %i, align 4, !dbg !52
  br label %for.cond, !dbg !53, !llvm.loop !54

for.end:                                          ; preds = %originalBBpart2
  %42 = load i32, i32* @x
  %43 = load i32, i32* @y
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBB28, label %originalBB28alteredBB

originalBB28:                                     ; preds = %for.end, %originalBB28alteredBB
  %50 = load i32, i32* %alt_sum, align 4, !dbg !56
  store i32 %50, i32* @result, align 4, !dbg !57
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !58
  store i32 0, i32* %retval, align 4, !dbg !59
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart230, label %originalBB28alteredBB

originalBBpart230:                                ; preds = %originalBB28
  br label %return, !dbg !59

return:                                           ; preds = %originalBBpart230, %if.then
  %59 = load i32, i32* @x
  %60 = load i32, i32* @y
  %61 = sub i32 %59, 1
  %62 = mul i32 %59, %61
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %60, 10
  %66 = or i1 %64, %65
  br i1 %66, label %originalBB32, label %originalBB32alteredBB

originalBB32:                                     ; preds = %return, %originalBB32alteredBB
  %67 = load i32, i32* %retval, align 4, !dbg !60
  %68 = load i32, i32* @x
  %69 = load i32, i32* @y
  %70 = sub i32 %68, 1
  %71 = mul i32 %68, %70
  %72 = urem i32 %71, 2
  %73 = icmp eq i32 %72, 0
  %74 = icmp slt i32 %69, 10
  %75 = or i1 %73, %74
  br i1 %75, label %originalBBpart234, label %originalBB32alteredBB

originalBBpart234:                                ; preds = %originalBB32
  ret i32 %67, !dbg !60

originalBBalteredBB:                              ; preds = %originalBB, %for.cond
  %76 = load i32, i32* %i, align 4, !dbg !36
  %77 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp1alteredBB = icmp slt i32 %76, %77, !dbg !39
  br label %originalBB

originalBB3alteredBB:                             ; preds = %originalBB3, %for.body
  %78 = load i32, i32* %sign, align 4, !dbg !41
  %79 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %80 = load i32, i32* %i, align 4, !dbg !44
  %idxpromalteredBB = sext i32 %80 to i64, !dbg !43
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %79, i64 %idxpromalteredBB, !dbg !43
  %81 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !43
  %callalteredBB = call i32 @atoi(i8* %81), !dbg !45
  %_ = sub i32 %78, %callalteredBB
  %gen = mul i32 %_, %callalteredBB
  %_4 = shl i32 %78, %callalteredBB
  %_5 = sub i32 0, %78
  %gen6 = add i32 %_5, %callalteredBB
  %_7 = sub i32 %78, %callalteredBB
  %gen8 = mul i32 %_7, %callalteredBB
  %_9 = sub i32 %78, %callalteredBB
  %gen10 = mul i32 %_9, %callalteredBB
  %_11 = sub i32 0, %78
  %gen12 = add i32 %_11, %callalteredBB
  %mulalteredBB = mul nsw i32 %78, %callalteredBB, !dbg !46
  %82 = load i32, i32* %alt_sum, align 4, !dbg !47
  %_13 = shl i32 %82, %mulalteredBB
  %_14 = sub i32 0, %82
  %gen15 = add i32 %_14, %mulalteredBB
  %_16 = sub i32 %82, %mulalteredBB
  %gen17 = mul i32 %_16, %mulalteredBB
  %_18 = sub i32 %82, %mulalteredBB
  %gen19 = mul i32 %_18, %mulalteredBB
  %_20 = sub i32 0, %82
  %gen21 = add i32 %_20, %mulalteredBB
  %_22 = shl i32 %82, %mulalteredBB
  %addalteredBB = add nsw i32 %82, %mulalteredBB, !dbg !47
  store i32 %addalteredBB, i32* %alt_sum, align 4, !dbg !47
  %83 = load i32, i32* %sign, align 4, !dbg !48
  %_23 = shl i32 0, %83
  %_24 = shl i32 0, %83
  %subalteredBB = sub nsw i32 0, %83, !dbg !49
  store i32 %subalteredBB, i32* %sign, align 4, !dbg !50
  br label %originalBB3

originalBB28alteredBB:                            ; preds = %originalBB28, %for.end
  %84 = load i32, i32* %alt_sum, align 4, !dbg !56
  store i32 %84, i32* @result, align 4, !dbg !57
  %call2alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !58
  store i32 0, i32* %retval, align 4, !dbg !59
  br label %originalBB28

originalBB32alteredBB:                            ; preds = %originalBB32, %return
  %85 = load i32, i32* %retval, align 4, !dbg !60
  br label %originalBB32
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/alternating_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/alternating_sum.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "alt_sum", scope: !12, file: !6, line: 30, type: !7)
!29 = !DILocation(line: 30, column: 9, scope: !12)
!30 = !DILocalVariable(name: "sign", scope: !12, file: !6, line: 31, type: !7)
!31 = !DILocation(line: 31, column: 9, scope: !12)
!32 = !DILocalVariable(name: "i", scope: !33, file: !6, line: 33, type: !7)
!33 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!34 = !DILocation(line: 33, column: 14, scope: !33)
!35 = !DILocation(line: 33, column: 10, scope: !33)
!36 = !DILocation(line: 33, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 33, column: 5)
!38 = !DILocation(line: 33, column: 25, scope: !37)
!39 = !DILocation(line: 33, column: 23, scope: !37)
!40 = !DILocation(line: 33, column: 5, scope: !33)
!41 = !DILocation(line: 34, column: 20, scope: !42)
!42 = distinct !DILexicalBlock(scope: !37, file: !6, line: 33, column: 36)
!43 = !DILocation(line: 34, column: 32, scope: !42)
!44 = !DILocation(line: 34, column: 37, scope: !42)
!45 = !DILocation(line: 34, column: 27, scope: !42)
!46 = !DILocation(line: 34, column: 25, scope: !42)
!47 = !DILocation(line: 34, column: 17, scope: !42)
!48 = !DILocation(line: 35, column: 17, scope: !42)
!49 = !DILocation(line: 35, column: 16, scope: !42)
!50 = !DILocation(line: 35, column: 14, scope: !42)
!51 = !DILocation(line: 36, column: 5, scope: !42)
!52 = !DILocation(line: 33, column: 31, scope: !37)
!53 = !DILocation(line: 33, column: 5, scope: !37)
!54 = distinct !{!54, !40, !55}
!55 = !DILocation(line: 36, column: 5, scope: !33)
!56 = !DILocation(line: 38, column: 14, scope: !12)
!57 = !DILocation(line: 38, column: 12, scope: !12)
!58 = !DILocation(line: 40, column: 5, scope: !12)
!59 = !DILocation(line: 42, column: 5, scope: !12)
!60 = !DILocation(line: 43, column: 1, scope: !12)

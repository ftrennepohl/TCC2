; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/bitwise_and.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/bitwise_and.c"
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
  %and_result = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %and_result, metadata !28, metadata !DIExpression()), !dbg !29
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
  store i32 -1, i32* %and_result, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !30, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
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
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %originalBBpart217, %originalBBpart2
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB3, label %originalBB3alteredBB

originalBB3:                                      ; preds = %for.cond, %originalBB3alteredBB
  %25 = load i32, i32* %i, align 4, !dbg !34
  %26 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %25, %26, !dbg !37
  %27 = load i32, i32* @x
  %28 = load i32, i32* @y
  %29 = sub i32 %27, 1
  %30 = mul i32 %27, %29
  %31 = urem i32 %30, 2
  %32 = icmp eq i32 %31, 0
  %33 = icmp slt i32 %28, 10
  %34 = or i1 %32, %33
  br i1 %34, label %originalBBpart25, label %originalBB3alteredBB

originalBBpart25:                                 ; preds = %originalBB3
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %originalBBpart25
  call void @llvm.dbg.declare(metadata i32* %value, metadata !39, metadata !DIExpression()), !dbg !41
  %35 = load i32, i32* @x
  %36 = load i32, i32* @y
  %37 = sub i32 %35, 1
  %38 = mul i32 %35, %37
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %36, 10
  %42 = or i1 %40, %41
  br i1 %42, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %for.body, %originalBB7alteredBB
  %43 = load i8**, i8*** %argv.addr, align 8, !dbg !42
  %44 = load i32, i32* %i, align 4, !dbg !43
  %idxprom = sext i32 %44 to i64, !dbg !42
  %arrayidx = getelementptr inbounds i8*, i8** %43, i64 %idxprom, !dbg !42
  %45 = load i8*, i8** %arrayidx, align 8, !dbg !42
  %call = call i32 @atoi(i8* %45), !dbg !44
  store i32 %call, i32* %value, align 4, !dbg !41
  %46 = load i32, i32* %value, align 4, !dbg !45
  %47 = load i32, i32* %and_result, align 4, !dbg !46
  %and = and i32 %47, %46, !dbg !46
  store i32 %and, i32* %and_result, align 4, !dbg !46
  %48 = load i32, i32* @x
  %49 = load i32, i32* @y
  %50 = sub i32 %48, 1
  %51 = mul i32 %48, %50
  %52 = urem i32 %51, 2
  %53 = icmp eq i32 %52, 0
  %54 = icmp slt i32 %49, 10
  %55 = or i1 %53, %54
  br i1 %55, label %originalBBpart213, label %originalBB7alteredBB

originalBBpart213:                                ; preds = %originalBB7
  br label %for.inc, !dbg !47

for.inc:                                          ; preds = %originalBBpart213
  %56 = load i32, i32* @x
  %57 = load i32, i32* @y
  %58 = sub i32 %56, 1
  %59 = mul i32 %56, %58
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %57, 10
  %63 = or i1 %61, %62
  br i1 %63, label %originalBB15, label %originalBB15alteredBB

originalBB15:                                     ; preds = %for.inc, %originalBB15alteredBB
  %64 = load i32, i32* %i, align 4, !dbg !48
  %inc = add nsw i32 %64, 1, !dbg !48
  store i32 %inc, i32* %i, align 4, !dbg !48
  %65 = load i32, i32* @x
  %66 = load i32, i32* @y
  %67 = sub i32 %65, 1
  %68 = mul i32 %65, %67
  %69 = urem i32 %68, 2
  %70 = icmp eq i32 %69, 0
  %71 = icmp slt i32 %66, 10
  %72 = or i1 %70, %71
  br i1 %72, label %originalBBpart217, label %originalBB15alteredBB

originalBBpart217:                                ; preds = %originalBB15
  br label %for.cond, !dbg !49, !llvm.loop !50

for.end:                                          ; preds = %originalBBpart25
  %73 = load i32, i32* @x
  %74 = load i32, i32* @y
  %75 = sub i32 %73, 1
  %76 = mul i32 %73, %75
  %77 = urem i32 %76, 2
  %78 = icmp eq i32 %77, 0
  %79 = icmp slt i32 %74, 10
  %80 = or i1 %78, %79
  br i1 %80, label %originalBB19, label %originalBB19alteredBB

originalBB19:                                     ; preds = %for.end, %originalBB19alteredBB
  %81 = load i32, i32* %and_result, align 4, !dbg !52
  store i32 %81, i32* @result, align 4, !dbg !53
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !54
  store i32 0, i32* %retval, align 4, !dbg !55
  %82 = load i32, i32* @x
  %83 = load i32, i32* @y
  %84 = sub i32 %82, 1
  %85 = mul i32 %82, %84
  %86 = urem i32 %85, 2
  %87 = icmp eq i32 %86, 0
  %88 = icmp slt i32 %83, 10
  %89 = or i1 %87, %88
  br i1 %89, label %originalBBpart221, label %originalBB19alteredBB

originalBBpart221:                                ; preds = %originalBB19
  br label %return, !dbg !55

return:                                           ; preds = %originalBBpart221, %if.then
  %90 = load i32, i32* %retval, align 4, !dbg !56
  ret i32 %90, !dbg !56

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  store i32 -1, i32* %and_result, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !57, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
  br label %originalBB

originalBB3alteredBB:                             ; preds = %originalBB3, %for.cond
  %91 = load i32, i32* %i, align 4, !dbg !34
  %92 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1alteredBB = icmp slt i32 %91, %92, !dbg !37
  br label %originalBB3

originalBB7alteredBB:                             ; preds = %originalBB7, %for.body
  %93 = load i8**, i8*** %argv.addr, align 8, !dbg !42
  %94 = load i32, i32* %i, align 4, !dbg !43
  %idxpromalteredBB = sext i32 %94 to i64, !dbg !42
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %93, i64 %idxpromalteredBB, !dbg !42
  %95 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !42
  %callalteredBB = call i32 @atoi(i8* %95), !dbg !44
  store i32 %callalteredBB, i32* %value, align 4, !dbg !41
  %96 = load i32, i32* %value, align 4, !dbg !45
  %97 = load i32, i32* %and_result, align 4, !dbg !46
  %_ = sub i32 0, %97
  %gen = add i32 %_, %96
  %_8 = shl i32 %97, %96
  %_9 = sub i32 %97, %96
  %gen10 = mul i32 %_9, %96
  %_11 = shl i32 %97, %96
  %andalteredBB = and i32 %97, %96, !dbg !46
  store i32 %andalteredBB, i32* %and_result, align 4, !dbg !46
  br label %originalBB7

originalBB15alteredBB:                            ; preds = %originalBB15, %for.inc
  %98 = load i32, i32* %i, align 4, !dbg !48
  %incalteredBB = add nsw i32 %98, 1, !dbg !48
  store i32 %incalteredBB, i32* %i, align 4, !dbg !48
  br label %originalBB15

originalBB19alteredBB:                            ; preds = %originalBB19, %for.end
  %99 = load i32, i32* %and_result, align 4, !dbg !52
  store i32 %99, i32* @result, align 4, !dbg !53
  %call2alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !54
  store i32 0, i32* %retval, align 4, !dbg !55
  br label %originalBB19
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/bitwise_and.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/bitwise_and.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!19 = !DILocation(line: 22, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 22, type: !15)
!21 = !DILocation(line: 22, column: 26, scope: !12)
!22 = !DILocation(line: 23, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!24 = !DILocation(line: 23, column: 14, scope: !23)
!25 = !DILocation(line: 23, column: 9, scope: !12)
!26 = !DILocation(line: 24, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 23, column: 20)
!28 = !DILocalVariable(name: "and_result", scope: !12, file: !6, line: 27, type: !7)
!29 = !DILocation(line: 27, column: 9, scope: !12)
!30 = !DILocalVariable(name: "i", scope: !31, file: !6, line: 29, type: !7)
!31 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 5)
!32 = !DILocation(line: 29, column: 14, scope: !31)
!33 = !DILocation(line: 29, column: 10, scope: !31)
!34 = !DILocation(line: 29, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !31, file: !6, line: 29, column: 5)
!36 = !DILocation(line: 29, column: 25, scope: !35)
!37 = !DILocation(line: 29, column: 23, scope: !35)
!38 = !DILocation(line: 29, column: 5, scope: !31)
!39 = !DILocalVariable(name: "value", scope: !40, file: !6, line: 30, type: !7)
!40 = distinct !DILexicalBlock(scope: !35, file: !6, line: 29, column: 36)
!41 = !DILocation(line: 30, column: 13, scope: !40)
!42 = !DILocation(line: 30, column: 26, scope: !40)
!43 = !DILocation(line: 30, column: 31, scope: !40)
!44 = !DILocation(line: 30, column: 21, scope: !40)
!45 = !DILocation(line: 31, column: 23, scope: !40)
!46 = !DILocation(line: 31, column: 20, scope: !40)
!47 = !DILocation(line: 32, column: 5, scope: !40)
!48 = !DILocation(line: 29, column: 31, scope: !35)
!49 = !DILocation(line: 29, column: 5, scope: !35)
!50 = distinct !{!50, !38, !51}
!51 = !DILocation(line: 32, column: 5, scope: !31)
!52 = !DILocation(line: 35, column: 14, scope: !12)
!53 = !DILocation(line: 35, column: 12, scope: !12)
!54 = !DILocation(line: 37, column: 5, scope: !12)
!55 = !DILocation(line: 39, column: 5, scope: !12)
!56 = !DILocation(line: 40, column: 1, scope: !12)
!57 = !DILocalVariable(name: "i", scope: !58, file: !6, line: 29, type: !7)
!58 = distinct !DILexicalBlock(scope: !59, file: !6, line: 29, column: 5)
!59 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !60, retainedNodes: !4)
!60 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !61, splitDebugInlining: false, nameTableKind: None)
!61 = !{!62}
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "result", scope: !60, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)

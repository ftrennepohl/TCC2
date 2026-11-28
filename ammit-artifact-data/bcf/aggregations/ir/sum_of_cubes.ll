; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/sum_of_cubes.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/sum_of_cubes.c"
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
  %sum_cb = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %sum_cb, metadata !28, metadata !DIExpression()), !dbg !29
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
  store i32 0, i32* %sum_cb, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !30, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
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
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %for.inc, %originalBBpart26
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBB8, label %originalBB8alteredBB

originalBB8:                                      ; preds = %for.cond, %originalBB8alteredBB
  %41 = load i32, i32* %i, align 4, !dbg !34
  %42 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %41, %42, !dbg !37
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBBpart210, label %originalBB8alteredBB

originalBBpart210:                                ; preds = %originalBB8
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %originalBBpart210
  call void @llvm.dbg.declare(metadata i32* %value, metadata !39, metadata !DIExpression()), !dbg !41
  %51 = load i8**, i8*** %argv.addr, align 8, !dbg !42
  %52 = load i32, i32* %i, align 4, !dbg !43
  %idxprom = sext i32 %52 to i64, !dbg !42
  %arrayidx = getelementptr inbounds i8*, i8** %51, i64 %idxprom, !dbg !42
  %53 = load i8*, i8** %arrayidx, align 8, !dbg !42
  %call = call i32 @atoi(i8* %53), !dbg !44
  store i32 %call, i32* %value, align 4, !dbg !41
  %54 = load i32, i32* %value, align 4, !dbg !45
  %55 = load i32, i32* %value, align 4, !dbg !46
  %mul = mul nsw i32 %54, %55, !dbg !47
  %56 = load i32, i32* %value, align 4, !dbg !48
  %mul2 = mul nsw i32 %mul, %56, !dbg !49
  %57 = load i32, i32* %sum_cb, align 4, !dbg !50
  %add = add nsw i32 %57, %mul2, !dbg !50
  store i32 %add, i32* %sum_cb, align 4, !dbg !50
  br label %for.inc, !dbg !51

for.inc:                                          ; preds = %for.body
  %58 = load i32, i32* %i, align 4, !dbg !52
  %inc = add nsw i32 %58, 1, !dbg !52
  store i32 %inc, i32* %i, align 4, !dbg !52
  br label %for.cond, !dbg !53, !llvm.loop !54

for.end:                                          ; preds = %originalBBpart210
  %59 = load i32, i32* %sum_cb, align 4, !dbg !56
  store i32 %59, i32* @result, align 4, !dbg !57
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !58
  store i32 0, i32* %retval, align 4, !dbg !59
  br label %return, !dbg !59

return:                                           ; preds = %for.end, %originalBBpart2
  %60 = load i32, i32* %retval, align 4, !dbg !60
  ret i32 %60, !dbg !60

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %originalBB

originalBB4alteredBB:                             ; preds = %originalBB4, %if.end
  store i32 0, i32* %sum_cb, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !61, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
  br label %originalBB4

originalBB8alteredBB:                             ; preds = %originalBB8, %for.cond
  %61 = load i32, i32* %i, align 4, !dbg !34
  %62 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1alteredBB = icmp slt i32 %61, %62, !dbg !37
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/sum_of_cubes.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/sum_of_cubes.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "sum_cb", scope: !12, file: !6, line: 29, type: !7)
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
!48 = !DILocation(line: 33, column: 35, scope: !40)
!49 = !DILocation(line: 33, column: 33, scope: !40)
!50 = !DILocation(line: 33, column: 16, scope: !40)
!51 = !DILocation(line: 34, column: 5, scope: !40)
!52 = !DILocation(line: 31, column: 31, scope: !35)
!53 = !DILocation(line: 31, column: 5, scope: !35)
!54 = distinct !{!54, !38, !55}
!55 = !DILocation(line: 34, column: 5, scope: !31)
!56 = !DILocation(line: 36, column: 14, scope: !12)
!57 = !DILocation(line: 36, column: 12, scope: !12)
!58 = !DILocation(line: 38, column: 5, scope: !12)
!59 = !DILocation(line: 40, column: 5, scope: !12)
!60 = !DILocation(line: 41, column: 1, scope: !12)
!61 = !DILocalVariable(name: "i", scope: !62, file: !6, line: 31, type: !7)
!62 = distinct !DILexicalBlock(scope: !63, file: !6, line: 31, column: 5)
!63 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 24, type: !13, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !64, retainedNodes: !4)
!64 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !65, splitDebugInlining: false, nameTableKind: None)
!65 = !{!66}
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "result", scope: !64, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)

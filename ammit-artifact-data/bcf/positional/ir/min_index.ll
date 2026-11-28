; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/min_index.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_index.c"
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
  %min_value = alloca i32, align 4
  %min_index = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %min_value, metadata !28, metadata !DIExpression()), !dbg !29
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
  %9 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidx = getelementptr inbounds i8*, i8** %9, i64 1, !dbg !30
  %10 = load i8*, i8** %arrayidx, align 8, !dbg !30
  %call = call i32 @atoi(i8* %10), !dbg !31
  store i32 %call, i32* %min_value, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %min_index, metadata !32, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %min_index, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %i, metadata !34, metadata !DIExpression()), !dbg !36
  store i32 2, i32* %i, align 4, !dbg !36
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
  br label %for.cond, !dbg !37

for.cond:                                         ; preds = %originalBBpart218, %originalBBpart2
  %19 = load i32, i32* %i, align 4, !dbg !38
  %20 = load i32, i32* %argc.addr, align 4, !dbg !40
  %cmp1 = icmp slt i32 %19, %20, !dbg !41
  br i1 %cmp1, label %for.body, label %for.end, !dbg !42

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !43, metadata !DIExpression()), !dbg !45
  %21 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %22 = load i32, i32* %i, align 4, !dbg !47
  %idxprom = sext i32 %22 to i64, !dbg !46
  %arrayidx2 = getelementptr inbounds i8*, i8** %21, i64 %idxprom, !dbg !46
  %23 = load i8*, i8** %arrayidx2, align 8, !dbg !46
  %call3 = call i32 @atoi(i8* %23), !dbg !48
  store i32 %call3, i32* %value, align 4, !dbg !45
  %24 = load i32, i32* %value, align 4, !dbg !49
  %25 = load i32, i32* %min_value, align 4, !dbg !51
  %cmp4 = icmp slt i32 %24, %25, !dbg !52
  br i1 %cmp4, label %if.then5, label %if.end6, !dbg !53

if.then5:                                         ; preds = %for.body
  %26 = load i32, i32* %value, align 4, !dbg !54
  store i32 %26, i32* %min_value, align 4, !dbg !56
  %27 = load i32, i32* %i, align 4, !dbg !57
  %sub = sub nsw i32 %27, 1, !dbg !58
  store i32 %sub, i32* %min_index, align 4, !dbg !59
  br label %if.end6, !dbg !60

if.end6:                                          ; preds = %if.then5, %for.body
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 %28, 1
  %31 = mul i32 %28, %30
  %32 = urem i32 %31, 2
  %33 = icmp eq i32 %32, 0
  %34 = icmp slt i32 %29, 10
  %35 = or i1 %33, %34
  br i1 %35, label %originalBB8, label %originalBB8alteredBB

originalBB8:                                      ; preds = %if.end6, %originalBB8alteredBB
  %36 = load i32, i32* @x
  %37 = load i32, i32* @y
  %38 = sub i32 %36, 1
  %39 = mul i32 %36, %38
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %37, 10
  %43 = or i1 %41, %42
  br i1 %43, label %originalBBpart210, label %originalBB8alteredBB

originalBBpart210:                                ; preds = %originalBB8
  br label %for.inc, !dbg !61

for.inc:                                          ; preds = %originalBBpart210
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = sub i32 %44, 1
  %47 = mul i32 %44, %46
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %45, 10
  %51 = or i1 %49, %50
  br i1 %51, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %for.inc, %originalBB12alteredBB
  %52 = load i32, i32* %i, align 4, !dbg !62
  %inc = add nsw i32 %52, 1, !dbg !62
  store i32 %inc, i32* %i, align 4, !dbg !62
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = sub i32 %53, 1
  %56 = mul i32 %53, %55
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %54, 10
  %60 = or i1 %58, %59
  br i1 %60, label %originalBBpart218, label %originalBB12alteredBB

originalBBpart218:                                ; preds = %originalBB12
  br label %for.cond, !dbg !63, !llvm.loop !64

for.end:                                          ; preds = %for.cond
  %61 = load i32, i32* %min_index, align 4, !dbg !66
  store i32 %61, i32* @result, align 4, !dbg !67
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !68
  store i32 0, i32* %retval, align 4, !dbg !69
  br label %return, !dbg !69

return:                                           ; preds = %for.end, %if.then
  %62 = load i32, i32* @x
  %63 = load i32, i32* @y
  %64 = sub i32 %62, 1
  %65 = mul i32 %62, %64
  %66 = urem i32 %65, 2
  %67 = icmp eq i32 %66, 0
  %68 = icmp slt i32 %63, 10
  %69 = or i1 %67, %68
  br i1 %69, label %originalBB20, label %originalBB20alteredBB

originalBB20:                                     ; preds = %return, %originalBB20alteredBB
  %70 = load i32, i32* %retval, align 4, !dbg !70
  %71 = load i32, i32* @x
  %72 = load i32, i32* @y
  %73 = sub i32 %71, 1
  %74 = mul i32 %71, %73
  %75 = urem i32 %74, 2
  %76 = icmp eq i32 %75, 0
  %77 = icmp slt i32 %72, 10
  %78 = or i1 %76, %77
  br i1 %78, label %originalBBpart222, label %originalBB20alteredBB

originalBBpart222:                                ; preds = %originalBB20
  ret i32 %70, !dbg !70

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %79 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %79, i64 1, !dbg !30
  %80 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !30
  %callalteredBB = call i32 @atoi(i8* %80), !dbg !31
  store i32 %callalteredBB, i32* %min_value, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !71, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %min_index, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata !4, metadata !77, metadata !DIExpression()), !dbg !36
  store i32 2, i32* %i, align 4, !dbg !36
  br label %originalBB

originalBB8alteredBB:                             ; preds = %originalBB8, %if.end6
  br label %originalBB8

originalBB12alteredBB:                            ; preds = %originalBB12, %for.inc
  %81 = load i32, i32* %i, align 4, !dbg !62
  %_ = sub i32 %81, 1
  %gen = mul i32 %_, 1
  %_13 = shl i32 %81, 1
  %_14 = sub i32 0, %81
  %gen15 = add i32 %_14, 1
  %_16 = shl i32 %81, 1
  %incalteredBB = add nsw i32 %81, 1, !dbg !62
  store i32 %incalteredBB, i32* %i, align 4, !dbg !62
  br label %originalBB12

originalBB20alteredBB:                            ; preds = %originalBB20, %return
  %82 = load i32, i32* %retval, align 4, !dbg !70
  br label %originalBB20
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_index.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/min_index.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "min_value", scope: !12, file: !6, line: 26, type: !7)
!29 = !DILocation(line: 26, column: 9, scope: !12)
!30 = !DILocation(line: 26, column: 26, scope: !12)
!31 = !DILocation(line: 26, column: 21, scope: !12)
!32 = !DILocalVariable(name: "min_index", scope: !12, file: !6, line: 27, type: !7)
!33 = !DILocation(line: 27, column: 9, scope: !12)
!34 = !DILocalVariable(name: "i", scope: !35, file: !6, line: 29, type: !7)
!35 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 5)
!36 = !DILocation(line: 29, column: 14, scope: !35)
!37 = !DILocation(line: 29, column: 10, scope: !35)
!38 = !DILocation(line: 29, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 29, column: 5)
!40 = !DILocation(line: 29, column: 25, scope: !39)
!41 = !DILocation(line: 29, column: 23, scope: !39)
!42 = !DILocation(line: 29, column: 5, scope: !35)
!43 = !DILocalVariable(name: "value", scope: !44, file: !6, line: 30, type: !7)
!44 = distinct !DILexicalBlock(scope: !39, file: !6, line: 29, column: 36)
!45 = !DILocation(line: 30, column: 13, scope: !44)
!46 = !DILocation(line: 30, column: 26, scope: !44)
!47 = !DILocation(line: 30, column: 31, scope: !44)
!48 = !DILocation(line: 30, column: 21, scope: !44)
!49 = !DILocation(line: 31, column: 13, scope: !50)
!50 = distinct !DILexicalBlock(scope: !44, file: !6, line: 31, column: 13)
!51 = !DILocation(line: 31, column: 21, scope: !50)
!52 = !DILocation(line: 31, column: 19, scope: !50)
!53 = !DILocation(line: 31, column: 13, scope: !44)
!54 = !DILocation(line: 32, column: 25, scope: !55)
!55 = distinct !DILexicalBlock(scope: !50, file: !6, line: 31, column: 32)
!56 = !DILocation(line: 32, column: 23, scope: !55)
!57 = !DILocation(line: 33, column: 25, scope: !55)
!58 = !DILocation(line: 33, column: 27, scope: !55)
!59 = !DILocation(line: 33, column: 23, scope: !55)
!60 = !DILocation(line: 34, column: 9, scope: !55)
!61 = !DILocation(line: 35, column: 5, scope: !44)
!62 = !DILocation(line: 29, column: 31, scope: !39)
!63 = !DILocation(line: 29, column: 5, scope: !39)
!64 = distinct !{!64, !42, !65}
!65 = !DILocation(line: 35, column: 5, scope: !35)
!66 = !DILocation(line: 37, column: 14, scope: !12)
!67 = !DILocation(line: 37, column: 12, scope: !12)
!68 = !DILocation(line: 39, column: 5, scope: !12)
!69 = !DILocation(line: 40, column: 5, scope: !12)
!70 = !DILocation(line: 41, column: 1, scope: !12)
!71 = !DILocalVariable(name: "min_index", scope: !72, file: !6, line: 27, type: !7)
!72 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !73, retainedNodes: !4)
!73 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !74, splitDebugInlining: false, nameTableKind: None)
!74 = !{!75}
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(name: "result", scope: !73, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!77 = !DILocalVariable(name: "i", scope: !78, file: !6, line: 29, type: !7)
!78 = distinct !DILexicalBlock(scope: !72, file: !6, line: 29, column: 5)

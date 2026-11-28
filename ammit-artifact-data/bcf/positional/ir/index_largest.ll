; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/index_largest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/index_largest.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, 1
  %3 = mul i32 %0, %2
  %4 = urem i32 %3, 2
  %5 = icmp eq i32 %4, 0
  %6 = icmp slt i32 %1, 10
  %7 = or i1 %5, %6
  br i1 %7, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %entry, %originalBBalteredBB
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %max = alloca i32, align 4
  %index = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %8 = load i32, i32* %argc.addr, align 4, !dbg !22
  %cmp = icmp sle i32 %8, 1, !dbg !24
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !25

if.then:                                          ; preds = %originalBBpart2
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB8, label %originalBB8alteredBB

originalBB8:                                      ; preds = %if.then, %originalBB8alteredBB
  store i32 1, i32* %retval, align 4, !dbg !26
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart210, label %originalBB8alteredBB

originalBBpart210:                                ; preds = %originalBB8
  br label %return, !dbg !26

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %max, metadata !28, metadata !DIExpression()), !dbg !29
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %if.end, %originalBB12alteredBB
  %41 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidx = getelementptr inbounds i8*, i8** %41, i64 1, !dbg !30
  %42 = load i8*, i8** %arrayidx, align 8, !dbg !30
  %call = call i32 @atoi(i8* %42), !dbg !31
  store i32 %call, i32* %max, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %index, metadata !32, metadata !DIExpression()), !dbg !33
  store i32 1, i32* %index, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %i, metadata !34, metadata !DIExpression()), !dbg !36
  store i32 2, i32* %i, align 4, !dbg !36
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBBpart214, label %originalBB12alteredBB

originalBBpart214:                                ; preds = %originalBB12
  br label %for.cond, !dbg !37

for.cond:                                         ; preds = %for.inc, %originalBBpart214
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBB16, label %originalBB16alteredBB

originalBB16:                                     ; preds = %for.cond, %originalBB16alteredBB
  %59 = load i32, i32* %i, align 4, !dbg !38
  %60 = load i32, i32* %argc.addr, align 4, !dbg !40
  %cmp1 = icmp slt i32 %59, %60, !dbg !41
  %61 = load i32, i32* @x
  %62 = load i32, i32* @y
  %63 = sub i32 %61, 1
  %64 = mul i32 %61, %63
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %62, 10
  %68 = or i1 %66, %67
  br i1 %68, label %originalBBpart218, label %originalBB16alteredBB

originalBBpart218:                                ; preds = %originalBB16
  br i1 %cmp1, label %for.body, label %for.end, !dbg !42

for.body:                                         ; preds = %originalBBpart218
  call void @llvm.dbg.declare(metadata i32* %value, metadata !43, metadata !DIExpression()), !dbg !45
  %69 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %70 = load i32, i32* %i, align 4, !dbg !47
  %idxprom = sext i32 %70 to i64, !dbg !46
  %arrayidx2 = getelementptr inbounds i8*, i8** %69, i64 %idxprom, !dbg !46
  %71 = load i8*, i8** %arrayidx2, align 8, !dbg !46
  %call3 = call i32 @atoi(i8* %71), !dbg !48
  store i32 %call3, i32* %value, align 4, !dbg !45
  %72 = load i32, i32* %value, align 4, !dbg !49
  %73 = load i32, i32* %max, align 4, !dbg !51
  %cmp4 = icmp sgt i32 %72, %73, !dbg !52
  br i1 %cmp4, label %if.then5, label %if.end6, !dbg !53

if.then5:                                         ; preds = %for.body
  %74 = load i32, i32* %value, align 4, !dbg !54
  store i32 %74, i32* %max, align 4, !dbg !56
  %75 = load i32, i32* %i, align 4, !dbg !57
  store i32 %75, i32* %index, align 4, !dbg !58
  br label %if.end6, !dbg !59

if.end6:                                          ; preds = %if.then5, %for.body
  br label %for.inc, !dbg !60

for.inc:                                          ; preds = %if.end6
  %76 = load i32, i32* %i, align 4, !dbg !61
  %inc = add nsw i32 %76, 1, !dbg !61
  store i32 %inc, i32* %i, align 4, !dbg !61
  br label %for.cond, !dbg !62, !llvm.loop !63

for.end:                                          ; preds = %originalBBpart218
  %77 = load i32, i32* %index, align 4, !dbg !65
  store i32 %77, i32* @result, align 4, !dbg !66
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !67
  store i32 0, i32* %retval, align 4, !dbg !68
  br label %return, !dbg !68

return:                                           ; preds = %for.end, %originalBBpart210
  %78 = load i32, i32* %retval, align 4, !dbg !69
  ret i32 %78, !dbg !69

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %maxalteredBB = alloca i32, align 4
  %indexalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !70, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !76, metadata !DIExpression()), !dbg !21
  %79 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %79, 1, !dbg !24
  br label %originalBB

originalBB8alteredBB:                             ; preds = %originalBB8, %if.then
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %originalBB8

originalBB12alteredBB:                            ; preds = %originalBB12, %if.end
  %80 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %80, i64 1, !dbg !30
  %81 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !30
  %callalteredBB = call i32 @atoi(i8* %81), !dbg !31
  store i32 %callalteredBB, i32* %max, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !77, metadata !DIExpression()), !dbg !33
  store i32 1, i32* %index, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata !4, metadata !83, metadata !DIExpression()), !dbg !36
  store i32 2, i32* %i, align 4, !dbg !36
  br label %originalBB12

originalBB16alteredBB:                            ; preds = %originalBB16, %for.cond
  %82 = load i32, i32* %i, align 4, !dbg !38
  %83 = load i32, i32* %argc.addr, align 4, !dbg !40
  %cmp1alteredBB = icmp slt i32 %82, %83, !dbg !41
  br label %originalBB16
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/index_largest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/index_largest.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "max", scope: !12, file: !6, line: 27, type: !7)
!29 = !DILocation(line: 27, column: 9, scope: !12)
!30 = !DILocation(line: 27, column: 20, scope: !12)
!31 = !DILocation(line: 27, column: 15, scope: !12)
!32 = !DILocalVariable(name: "index", scope: !12, file: !6, line: 28, type: !7)
!33 = !DILocation(line: 28, column: 9, scope: !12)
!34 = !DILocalVariable(name: "i", scope: !35, file: !6, line: 30, type: !7)
!35 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 5)
!36 = !DILocation(line: 30, column: 14, scope: !35)
!37 = !DILocation(line: 30, column: 10, scope: !35)
!38 = !DILocation(line: 30, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 30, column: 5)
!40 = !DILocation(line: 30, column: 25, scope: !39)
!41 = !DILocation(line: 30, column: 23, scope: !39)
!42 = !DILocation(line: 30, column: 5, scope: !35)
!43 = !DILocalVariable(name: "value", scope: !44, file: !6, line: 31, type: !7)
!44 = distinct !DILexicalBlock(scope: !39, file: !6, line: 30, column: 36)
!45 = !DILocation(line: 31, column: 13, scope: !44)
!46 = !DILocation(line: 31, column: 26, scope: !44)
!47 = !DILocation(line: 31, column: 31, scope: !44)
!48 = !DILocation(line: 31, column: 21, scope: !44)
!49 = !DILocation(line: 32, column: 13, scope: !50)
!50 = distinct !DILexicalBlock(scope: !44, file: !6, line: 32, column: 13)
!51 = !DILocation(line: 32, column: 21, scope: !50)
!52 = !DILocation(line: 32, column: 19, scope: !50)
!53 = !DILocation(line: 32, column: 13, scope: !44)
!54 = !DILocation(line: 33, column: 19, scope: !55)
!55 = distinct !DILexicalBlock(scope: !50, file: !6, line: 32, column: 26)
!56 = !DILocation(line: 33, column: 17, scope: !55)
!57 = !DILocation(line: 34, column: 21, scope: !55)
!58 = !DILocation(line: 34, column: 19, scope: !55)
!59 = !DILocation(line: 35, column: 9, scope: !55)
!60 = !DILocation(line: 36, column: 5, scope: !44)
!61 = !DILocation(line: 30, column: 31, scope: !39)
!62 = !DILocation(line: 30, column: 5, scope: !39)
!63 = distinct !{!63, !42, !64}
!64 = !DILocation(line: 36, column: 5, scope: !35)
!65 = !DILocation(line: 39, column: 14, scope: !12)
!66 = !DILocation(line: 39, column: 12, scope: !12)
!67 = !DILocation(line: 41, column: 5, scope: !12)
!68 = !DILocation(line: 43, column: 5, scope: !12)
!69 = !DILocation(line: 44, column: 1, scope: !12)
!70 = !DILocalVariable(name: "argc", arg: 1, scope: !71, file: !6, line: 22, type: !7)
!71 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !72, retainedNodes: !4)
!72 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !73, splitDebugInlining: false, nameTableKind: None)
!73 = !{!74}
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "result", scope: !72, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!76 = !DILocalVariable(name: "argv", arg: 2, scope: !71, file: !6, line: 22, type: !15)
!77 = !DILocalVariable(name: "index", scope: !78, file: !6, line: 28, type: !7)
!78 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !79, retainedNodes: !4)
!79 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !80, splitDebugInlining: false, nameTableKind: None)
!80 = !{!81}
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(name: "result", scope: !79, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!83 = !DILocalVariable(name: "i", scope: !84, file: !6, line: 30, type: !7)
!84 = distinct !DILexicalBlock(scope: !78, file: !6, line: 30, column: 5)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/odd_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/odd_count.c"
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
  %odd_count = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %odd_count, metadata !28, metadata !DIExpression()), !dbg !29
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %if.end, %originalBB7alteredBB
  store i32 0, i32* %odd_count, align 4, !dbg !29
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
  br i1 %32, label %originalBBpart29, label %originalBB7alteredBB

originalBBpart29:                                 ; preds = %originalBB7
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %for.inc, %originalBBpart29
  %33 = load i32, i32* %i, align 4, !dbg !34
  %34 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %33, %34, !dbg !37
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !39, metadata !DIExpression()), !dbg !41
  %35 = load i32, i32* @x
  %36 = load i32, i32* @y
  %37 = sub i32 %35, 1
  %38 = mul i32 %35, %37
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %36, 10
  %42 = or i1 %40, %41
  br i1 %42, label %originalBB11, label %originalBB11alteredBB

originalBB11:                                     ; preds = %for.body, %originalBB11alteredBB
  %43 = load i8**, i8*** %argv.addr, align 8, !dbg !42
  %44 = load i32, i32* %i, align 4, !dbg !43
  %idxprom = sext i32 %44 to i64, !dbg !42
  %arrayidx = getelementptr inbounds i8*, i8** %43, i64 %idxprom, !dbg !42
  %45 = load i8*, i8** %arrayidx, align 8, !dbg !42
  %call = call i32 @atoi(i8* %45), !dbg !44
  store i32 %call, i32* %value, align 4, !dbg !41
  %46 = load i32, i32* %value, align 4, !dbg !45
  %rem = srem i32 %46, 2, !dbg !47
  %cmp2 = icmp ne i32 %rem, 0, !dbg !48
  %47 = load i32, i32* @x
  %48 = load i32, i32* @y
  %49 = sub i32 %47, 1
  %50 = mul i32 %47, %49
  %51 = urem i32 %50, 2
  %52 = icmp eq i32 %51, 0
  %53 = icmp slt i32 %48, 10
  %54 = or i1 %52, %53
  br i1 %54, label %originalBBpart218, label %originalBB11alteredBB

originalBBpart218:                                ; preds = %originalBB11
  br i1 %cmp2, label %if.then3, label %if.end4, !dbg !49

if.then3:                                         ; preds = %originalBBpart218
  %55 = load i32, i32* %odd_count, align 4, !dbg !50
  %inc = add nsw i32 %55, 1, !dbg !50
  store i32 %inc, i32* %odd_count, align 4, !dbg !50
  br label %if.end4, !dbg !52

if.end4:                                          ; preds = %if.then3, %originalBBpart218
  %56 = load i32, i32* @x
  %57 = load i32, i32* @y
  %58 = sub i32 %56, 1
  %59 = mul i32 %56, %58
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %57, 10
  %63 = or i1 %61, %62
  br i1 %63, label %originalBB20, label %originalBB20alteredBB

originalBB20:                                     ; preds = %if.end4, %originalBB20alteredBB
  %64 = load i32, i32* @x
  %65 = load i32, i32* @y
  %66 = sub i32 %64, 1
  %67 = mul i32 %64, %66
  %68 = urem i32 %67, 2
  %69 = icmp eq i32 %68, 0
  %70 = icmp slt i32 %65, 10
  %71 = or i1 %69, %70
  br i1 %71, label %originalBBpart222, label %originalBB20alteredBB

originalBBpart222:                                ; preds = %originalBB20
  br label %for.inc, !dbg !53

for.inc:                                          ; preds = %originalBBpart222
  %72 = load i32, i32* %i, align 4, !dbg !54
  %inc5 = add nsw i32 %72, 1, !dbg !54
  store i32 %inc5, i32* %i, align 4, !dbg !54
  br label %for.cond, !dbg !55, !llvm.loop !56

for.end:                                          ; preds = %for.cond
  %73 = load i32, i32* %odd_count, align 4, !dbg !58
  store i32 %73, i32* @result, align 4, !dbg !59
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !60
  store i32 0, i32* %retval, align 4, !dbg !61
  br label %return, !dbg !61

return:                                           ; preds = %for.end, %originalBBpart2
  %74 = load i32, i32* @x
  %75 = load i32, i32* @y
  %76 = sub i32 %74, 1
  %77 = mul i32 %74, %76
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %75, 10
  %81 = or i1 %79, %80
  br i1 %81, label %originalBB24, label %originalBB24alteredBB

originalBB24:                                     ; preds = %return, %originalBB24alteredBB
  %82 = load i32, i32* %retval, align 4, !dbg !62
  %83 = load i32, i32* @x
  %84 = load i32, i32* @y
  %85 = sub i32 %83, 1
  %86 = mul i32 %83, %85
  %87 = urem i32 %86, 2
  %88 = icmp eq i32 %87, 0
  %89 = icmp slt i32 %84, 10
  %90 = or i1 %88, %89
  br i1 %90, label %originalBBpart226, label %originalBB24alteredBB

originalBBpart226:                                ; preds = %originalBB24
  ret i32 %82, !dbg !62

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %if.end
  store i32 0, i32* %odd_count, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !63, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
  br label %originalBB7

originalBB11alteredBB:                            ; preds = %originalBB11, %for.body
  %91 = load i8**, i8*** %argv.addr, align 8, !dbg !42
  %92 = load i32, i32* %i, align 4, !dbg !43
  %idxpromalteredBB = sext i32 %92 to i64, !dbg !42
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %91, i64 %idxpromalteredBB, !dbg !42
  %93 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !42
  %callalteredBB = call i32 @atoi(i8* %93), !dbg !44
  store i32 %callalteredBB, i32* %value, align 4, !dbg !41
  %94 = load i32, i32* %value, align 4, !dbg !45
  %_ = sub i32 %94, 2
  %gen = mul i32 %_, 2
  %_12 = shl i32 %94, 2
  %_13 = sub i32 0, %94
  %gen14 = add i32 %_13, 2
  %_15 = sub i32 %94, 2
  %gen16 = mul i32 %_15, 2
  %remalteredBB = srem i32 %94, 2, !dbg !47
  %cmp2alteredBB = icmp ne i32 %remalteredBB, 0, !dbg !48
  br label %originalBB11

originalBB20alteredBB:                            ; preds = %originalBB20, %if.end4
  br label %originalBB20

originalBB24alteredBB:                            ; preds = %originalBB24, %return
  %95 = load i32, i32* %retval, align 4, !dbg !62
  br label %originalBB24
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/odd_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/odd_count.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "odd_count", scope: !12, file: !6, line: 27, type: !7)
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
!45 = !DILocation(line: 31, column: 13, scope: !46)
!46 = distinct !DILexicalBlock(scope: !40, file: !6, line: 31, column: 13)
!47 = !DILocation(line: 31, column: 19, scope: !46)
!48 = !DILocation(line: 31, column: 23, scope: !46)
!49 = !DILocation(line: 31, column: 13, scope: !40)
!50 = !DILocation(line: 32, column: 22, scope: !51)
!51 = distinct !DILexicalBlock(scope: !46, file: !6, line: 31, column: 29)
!52 = !DILocation(line: 33, column: 9, scope: !51)
!53 = !DILocation(line: 34, column: 5, scope: !40)
!54 = !DILocation(line: 29, column: 31, scope: !35)
!55 = !DILocation(line: 29, column: 5, scope: !35)
!56 = distinct !{!56, !38, !57}
!57 = !DILocation(line: 34, column: 5, scope: !31)
!58 = !DILocation(line: 37, column: 14, scope: !12)
!59 = !DILocation(line: 37, column: 12, scope: !12)
!60 = !DILocation(line: 39, column: 5, scope: !12)
!61 = !DILocation(line: 41, column: 5, scope: !12)
!62 = !DILocation(line: 42, column: 1, scope: !12)
!63 = !DILocalVariable(name: "i", scope: !64, file: !6, line: 29, type: !7)
!64 = distinct !DILexicalBlock(scope: !65, file: !6, line: 29, column: 5)
!65 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !66, retainedNodes: !4)
!66 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !67, splitDebugInlining: false, nameTableKind: None)
!67 = !{!68}
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(name: "result", scope: !66, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)

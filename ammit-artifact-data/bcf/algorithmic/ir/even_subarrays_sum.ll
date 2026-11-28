; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c"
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
  %even_count = alloca i32, align 4
  %odd_count = alloca i32, align 4
  %prefix_sum = alloca i32, align 4
  %total = alloca i32, align 4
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
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %return, !dbg !26

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %even_count, metadata !28, metadata !DIExpression()), !dbg !29
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB10, label %originalBB10alteredBB

originalBB10:                                     ; preds = %if.end, %originalBB10alteredBB
  store i32 1, i32* %even_count, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %odd_count, metadata !30, metadata !DIExpression()), !dbg !31
  store i32 0, i32* %odd_count, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32* %prefix_sum, metadata !32, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %prefix_sum, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %total, metadata !34, metadata !DIExpression()), !dbg !35
  store i32 0, i32* %total, align 4, !dbg !35
  call void @llvm.dbg.declare(metadata i32* %i, metadata !36, metadata !DIExpression()), !dbg !38
  store i32 1, i32* %i, align 4, !dbg !38
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart212, label %originalBB10alteredBB

originalBBpart212:                                ; preds = %originalBB10
  br label %for.cond, !dbg !39

for.cond:                                         ; preds = %for.inc, %originalBBpart212
  %33 = load i32, i32* %i, align 4, !dbg !40
  %34 = load i32, i32* %argc.addr, align 4, !dbg !42
  %cmp1 = icmp slt i32 %33, %34, !dbg !43
  br i1 %cmp1, label %for.body, label %for.end, !dbg !44

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !45, metadata !DIExpression()), !dbg !47
  %35 = load i8**, i8*** %argv.addr, align 8, !dbg !48
  %36 = load i32, i32* %i, align 4, !dbg !49
  %idxprom = sext i32 %36 to i64, !dbg !48
  %arrayidx = getelementptr inbounds i8*, i8** %35, i64 %idxprom, !dbg !48
  %37 = load i8*, i8** %arrayidx, align 8, !dbg !48
  %call = call i32 @atoi(i8* %37), !dbg !50
  store i32 %call, i32* %value, align 4, !dbg !47
  %38 = load i32, i32* %value, align 4, !dbg !51
  %39 = load i32, i32* %prefix_sum, align 4, !dbg !52
  %add = add nsw i32 %39, %38, !dbg !52
  store i32 %add, i32* %prefix_sum, align 4, !dbg !52
  %40 = load i32, i32* %prefix_sum, align 4, !dbg !53
  %and = and i32 %40, 1, !dbg !55
  %cmp2 = icmp eq i32 %and, 0, !dbg !56
  br i1 %cmp2, label %if.then3, label %if.else, !dbg !57

if.then3:                                         ; preds = %for.body
  %41 = load i32, i32* %even_count, align 4, !dbg !58
  %42 = load i32, i32* %total, align 4, !dbg !60
  %add4 = add nsw i32 %42, %41, !dbg !60
  store i32 %add4, i32* %total, align 4, !dbg !60
  %43 = load i32, i32* %even_count, align 4, !dbg !61
  %inc = add nsw i32 %43, 1, !dbg !61
  store i32 %inc, i32* %even_count, align 4, !dbg !61
  br label %if.end7, !dbg !62

if.else:                                          ; preds = %for.body
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = sub i32 %44, 1
  %47 = mul i32 %44, %46
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %45, 10
  %51 = or i1 %49, %50
  br i1 %51, label %originalBB14, label %originalBB14alteredBB

originalBB14:                                     ; preds = %if.else, %originalBB14alteredBB
  %52 = load i32, i32* %odd_count, align 4, !dbg !63
  %53 = load i32, i32* %total, align 4, !dbg !65
  %add5 = add nsw i32 %53, %52, !dbg !65
  store i32 %add5, i32* %total, align 4, !dbg !65
  %54 = load i32, i32* %odd_count, align 4, !dbg !66
  %inc6 = add nsw i32 %54, 1, !dbg !66
  store i32 %inc6, i32* %odd_count, align 4, !dbg !66
  %55 = load i32, i32* @x
  %56 = load i32, i32* @y
  %57 = sub i32 %55, 1
  %58 = mul i32 %55, %57
  %59 = urem i32 %58, 2
  %60 = icmp eq i32 %59, 0
  %61 = icmp slt i32 %56, 10
  %62 = or i1 %60, %61
  br i1 %62, label %originalBBpart238, label %originalBB14alteredBB

originalBBpart238:                                ; preds = %originalBB14
  br label %if.end7

if.end7:                                          ; preds = %originalBBpart238, %if.then3
  br label %for.inc, !dbg !67

for.inc:                                          ; preds = %if.end7
  %63 = load i32, i32* %i, align 4, !dbg !68
  %inc8 = add nsw i32 %63, 1, !dbg !68
  store i32 %inc8, i32* %i, align 4, !dbg !68
  br label %for.cond, !dbg !69, !llvm.loop !70

for.end:                                          ; preds = %for.cond
  %64 = load i32, i32* @x
  %65 = load i32, i32* @y
  %66 = sub i32 %64, 1
  %67 = mul i32 %64, %66
  %68 = urem i32 %67, 2
  %69 = icmp eq i32 %68, 0
  %70 = icmp slt i32 %65, 10
  %71 = or i1 %69, %70
  br i1 %71, label %originalBB40, label %originalBB40alteredBB

originalBB40:                                     ; preds = %for.end, %originalBB40alteredBB
  %72 = load i32, i32* %total, align 4, !dbg !72
  store i32 %72, i32* @result, align 4, !dbg !73
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !74
  store i32 0, i32* %retval, align 4, !dbg !75
  %73 = load i32, i32* @x
  %74 = load i32, i32* @y
  %75 = sub i32 %73, 1
  %76 = mul i32 %73, %75
  %77 = urem i32 %76, 2
  %78 = icmp eq i32 %77, 0
  %79 = icmp slt i32 %74, 10
  %80 = or i1 %78, %79
  br i1 %80, label %originalBBpart242, label %originalBB40alteredBB

originalBBpart242:                                ; preds = %originalBB40
  br label %return, !dbg !75

return:                                           ; preds = %originalBBpart242, %if.then
  %81 = load i32, i32* %retval, align 4, !dbg !76
  ret i32 %81, !dbg !76

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %even_countalteredBB = alloca i32, align 4
  %odd_countalteredBB = alloca i32, align 4
  %prefix_sumalteredBB = alloca i32, align 4
  %totalalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !77, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !83, metadata !DIExpression()), !dbg !21
  %82 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %82, 1, !dbg !24
  br label %originalBB

originalBB10alteredBB:                            ; preds = %originalBB10, %if.end
  store i32 1, i32* %even_count, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !84, metadata !DIExpression()), !dbg !31
  store i32 0, i32* %odd_count, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !90, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %prefix_sum, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata !4, metadata !91, metadata !DIExpression()), !dbg !35
  store i32 0, i32* %total, align 4, !dbg !35
  call void @llvm.dbg.declare(metadata !4, metadata !92, metadata !DIExpression()), !dbg !38
  store i32 1, i32* %i, align 4, !dbg !38
  br label %originalBB10

originalBB14alteredBB:                            ; preds = %originalBB14, %if.else
  %83 = load i32, i32* %odd_count, align 4, !dbg !63
  %84 = load i32, i32* %total, align 4, !dbg !65
  %_ = sub i32 0, %84
  %gen = add i32 %_, %83
  %_15 = shl i32 %84, %83
  %_16 = sub i32 %84, %83
  %gen17 = mul i32 %_16, %83
  %_18 = sub i32 %84, %83
  %gen19 = mul i32 %_18, %83
  %_20 = shl i32 %84, %83
  %_21 = sub i32 %84, %83
  %gen22 = mul i32 %_21, %83
  %_23 = sub i32 %84, %83
  %gen24 = mul i32 %_23, %83
  %add5alteredBB = add nsw i32 %84, %83, !dbg !65
  store i32 %add5alteredBB, i32* %total, align 4, !dbg !65
  %85 = load i32, i32* %odd_count, align 4, !dbg !66
  %_25 = sub i32 0, %85
  %gen26 = add i32 %_25, 1
  %_27 = sub i32 0, %85
  %gen28 = add i32 %_27, 1
  %_29 = shl i32 %85, 1
  %_30 = sub i32 %85, 1
  %gen31 = mul i32 %_30, 1
  %_32 = shl i32 %85, 1
  %_33 = sub i32 0, %85
  %gen34 = add i32 %_33, 1
  %_35 = sub i32 %85, 1
  %gen36 = mul i32 %_35, 1
  %inc6alteredBB = add nsw i32 %85, 1, !dbg !66
  store i32 %inc6alteredBB, i32* %odd_count, align 4, !dbg !66
  br label %originalBB14

originalBB40alteredBB:                            ; preds = %originalBB40, %for.end
  %86 = load i32, i32* %total, align 4, !dbg !72
  store i32 %86, i32* @result, align 4, !dbg !73
  %call9alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !74
  store i32 0, i32* %retval, align 4, !dbg !75
  br label %originalBB40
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/even_subarrays_sum.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "even_count", scope: !12, file: !6, line: 31, type: !7)
!29 = !DILocation(line: 31, column: 9, scope: !12)
!30 = !DILocalVariable(name: "odd_count", scope: !12, file: !6, line: 32, type: !7)
!31 = !DILocation(line: 32, column: 9, scope: !12)
!32 = !DILocalVariable(name: "prefix_sum", scope: !12, file: !6, line: 33, type: !7)
!33 = !DILocation(line: 33, column: 9, scope: !12)
!34 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 34, type: !7)
!35 = !DILocation(line: 34, column: 9, scope: !12)
!36 = !DILocalVariable(name: "i", scope: !37, file: !6, line: 36, type: !7)
!37 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 5)
!38 = !DILocation(line: 36, column: 14, scope: !37)
!39 = !DILocation(line: 36, column: 10, scope: !37)
!40 = !DILocation(line: 36, column: 21, scope: !41)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 36, column: 5)
!42 = !DILocation(line: 36, column: 25, scope: !41)
!43 = !DILocation(line: 36, column: 23, scope: !41)
!44 = !DILocation(line: 36, column: 5, scope: !37)
!45 = !DILocalVariable(name: "value", scope: !46, file: !6, line: 37, type: !7)
!46 = distinct !DILexicalBlock(scope: !41, file: !6, line: 36, column: 36)
!47 = !DILocation(line: 37, column: 13, scope: !46)
!48 = !DILocation(line: 37, column: 26, scope: !46)
!49 = !DILocation(line: 37, column: 31, scope: !46)
!50 = !DILocation(line: 37, column: 21, scope: !46)
!51 = !DILocation(line: 38, column: 23, scope: !46)
!52 = !DILocation(line: 38, column: 20, scope: !46)
!53 = !DILocation(line: 40, column: 14, scope: !54)
!54 = distinct !DILexicalBlock(scope: !46, file: !6, line: 40, column: 13)
!55 = !DILocation(line: 40, column: 25, scope: !54)
!56 = !DILocation(line: 40, column: 30, scope: !54)
!57 = !DILocation(line: 40, column: 13, scope: !46)
!58 = !DILocation(line: 42, column: 22, scope: !59)
!59 = distinct !DILexicalBlock(scope: !54, file: !6, line: 40, column: 36)
!60 = !DILocation(line: 42, column: 19, scope: !59)
!61 = !DILocation(line: 43, column: 23, scope: !59)
!62 = !DILocation(line: 44, column: 9, scope: !59)
!63 = !DILocation(line: 46, column: 22, scope: !64)
!64 = distinct !DILexicalBlock(scope: !54, file: !6, line: 44, column: 16)
!65 = !DILocation(line: 46, column: 19, scope: !64)
!66 = !DILocation(line: 47, column: 22, scope: !64)
!67 = !DILocation(line: 49, column: 5, scope: !46)
!68 = !DILocation(line: 36, column: 31, scope: !41)
!69 = !DILocation(line: 36, column: 5, scope: !41)
!70 = distinct !{!70, !44, !71}
!71 = !DILocation(line: 49, column: 5, scope: !37)
!72 = !DILocation(line: 51, column: 14, scope: !12)
!73 = !DILocation(line: 51, column: 12, scope: !12)
!74 = !DILocation(line: 53, column: 5, scope: !12)
!75 = !DILocation(line: 55, column: 5, scope: !12)
!76 = !DILocation(line: 56, column: 1, scope: !12)
!77 = !DILocalVariable(name: "argc", arg: 1, scope: !78, file: !6, line: 25, type: !7)
!78 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !79, retainedNodes: !4)
!79 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !80, splitDebugInlining: false, nameTableKind: None)
!80 = !{!81}
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(name: "result", scope: !79, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!83 = !DILocalVariable(name: "argv", arg: 2, scope: !78, file: !6, line: 25, type: !15)
!84 = !DILocalVariable(name: "odd_count", scope: !85, file: !6, line: 32, type: !7)
!85 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !86, retainedNodes: !4)
!86 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !87, splitDebugInlining: false, nameTableKind: None)
!87 = !{!88}
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(name: "result", scope: !86, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!90 = !DILocalVariable(name: "prefix_sum", scope: !85, file: !6, line: 33, type: !7)
!91 = !DILocalVariable(name: "total", scope: !85, file: !6, line: 34, type: !7)
!92 = !DILocalVariable(name: "i", scope: !93, file: !6, line: 36, type: !7)
!93 = distinct !DILexicalBlock(scope: !85, file: !6, line: 36, column: 5)

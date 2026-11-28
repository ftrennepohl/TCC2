; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays.c"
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
  %n = alloca i32, align 4
  %total = alloca i32, align 4
  %length = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %n, metadata !28, metadata !DIExpression()), !dbg !29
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
  %25 = load i32, i32* %argc.addr, align 4, !dbg !30
  %sub = sub nsw i32 %25, 1, !dbg !31
  store i32 %sub, i32* %n, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %total, metadata !32, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %total, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %length, metadata !34, metadata !DIExpression()), !dbg !35
  store i32 0, i32* %length, align 4, !dbg !35
  call void @llvm.dbg.declare(metadata i32* %i, metadata !36, metadata !DIExpression()), !dbg !38
  store i32 1, i32* %i, align 4, !dbg !38
  %26 = load i32, i32* @x
  %27 = load i32, i32* @y
  %28 = sub i32 %26, 1
  %29 = mul i32 %26, %28
  %30 = urem i32 %29, 2
  %31 = icmp eq i32 %30, 0
  %32 = icmp slt i32 %27, 10
  %33 = or i1 %31, %32
  br i1 %33, label %originalBBpart211, label %originalBB7alteredBB

originalBBpart211:                                ; preds = %originalBB7
  br label %for.cond, !dbg !39

for.cond:                                         ; preds = %for.inc, %originalBBpart211
  %34 = load i32, i32* %i, align 4, !dbg !40
  %35 = load i32, i32* %n, align 4, !dbg !42
  %cmp1 = icmp sle i32 %34, %35, !dbg !43
  br i1 %cmp1, label %for.body, label %for.end, !dbg !44

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !45, metadata !DIExpression()), !dbg !47
  %36 = load i8**, i8*** %argv.addr, align 8, !dbg !48
  %37 = load i32, i32* %i, align 4, !dbg !49
  %idxprom = sext i32 %37 to i64, !dbg !48
  %arrayidx = getelementptr inbounds i8*, i8** %36, i64 %idxprom, !dbg !48
  %38 = load i8*, i8** %arrayidx, align 8, !dbg !48
  %call = call i32 @atoi(i8* %38), !dbg !50
  store i32 %call, i32* %value, align 4, !dbg !47
  %39 = load i32, i32* %value, align 4, !dbg !51
  %and = and i32 %39, 1, !dbg !53
  %cmp2 = icmp eq i32 %and, 0, !dbg !54
  br i1 %cmp2, label %if.then3, label %if.else, !dbg !55

if.then3:                                         ; preds = %for.body
  %40 = load i32, i32* @x
  %41 = load i32, i32* @y
  %42 = sub i32 %40, 1
  %43 = mul i32 %40, %42
  %44 = urem i32 %43, 2
  %45 = icmp eq i32 %44, 0
  %46 = icmp slt i32 %41, 10
  %47 = or i1 %45, %46
  br i1 %47, label %originalBB13, label %originalBB13alteredBB

originalBB13:                                     ; preds = %if.then3, %originalBB13alteredBB
  %48 = load i32, i32* %length, align 4, !dbg !56
  %inc = add nsw i32 %48, 1, !dbg !56
  store i32 %inc, i32* %length, align 4, !dbg !56
  %49 = load i32, i32* %length, align 4, !dbg !58
  %50 = load i32, i32* %total, align 4, !dbg !59
  %add = add nsw i32 %50, %49, !dbg !59
  store i32 %add, i32* %total, align 4, !dbg !59
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart245, label %originalBB13alteredBB

originalBBpart245:                                ; preds = %originalBB13
  br label %if.end4, !dbg !60

if.else:                                          ; preds = %for.body
  store i32 0, i32* %length, align 4, !dbg !61
  br label %if.end4

if.end4:                                          ; preds = %if.else, %originalBBpart245
  %59 = load i32, i32* @x
  %60 = load i32, i32* @y
  %61 = sub i32 %59, 1
  %62 = mul i32 %59, %61
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %60, 10
  %66 = or i1 %64, %65
  br i1 %66, label %originalBB47, label %originalBB47alteredBB

originalBB47:                                     ; preds = %if.end4, %originalBB47alteredBB
  %67 = load i32, i32* @x
  %68 = load i32, i32* @y
  %69 = sub i32 %67, 1
  %70 = mul i32 %67, %69
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %68, 10
  %74 = or i1 %72, %73
  br i1 %74, label %originalBBpart249, label %originalBB47alteredBB

originalBBpart249:                                ; preds = %originalBB47
  br label %for.inc, !dbg !63

for.inc:                                          ; preds = %originalBBpart249
  %75 = load i32, i32* %i, align 4, !dbg !64
  %inc5 = add nsw i32 %75, 1, !dbg !64
  store i32 %inc5, i32* %i, align 4, !dbg !64
  br label %for.cond, !dbg !65, !llvm.loop !66

for.end:                                          ; preds = %for.cond
  %76 = load i32, i32* @x
  %77 = load i32, i32* @y
  %78 = sub i32 %76, 1
  %79 = mul i32 %76, %78
  %80 = urem i32 %79, 2
  %81 = icmp eq i32 %80, 0
  %82 = icmp slt i32 %77, 10
  %83 = or i1 %81, %82
  br i1 %83, label %originalBB51, label %originalBB51alteredBB

originalBB51:                                     ; preds = %for.end, %originalBB51alteredBB
  %84 = load i32, i32* %total, align 4, !dbg !68
  store i32 %84, i32* @result, align 4, !dbg !69
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !70
  store i32 0, i32* %retval, align 4, !dbg !71
  %85 = load i32, i32* @x
  %86 = load i32, i32* @y
  %87 = sub i32 %85, 1
  %88 = mul i32 %85, %87
  %89 = urem i32 %88, 2
  %90 = icmp eq i32 %89, 0
  %91 = icmp slt i32 %86, 10
  %92 = or i1 %90, %91
  br i1 %92, label %originalBBpart253, label %originalBB51alteredBB

originalBBpart253:                                ; preds = %originalBB51
  br label %return, !dbg !71

return:                                           ; preds = %originalBBpart253, %originalBBpart2
  %93 = load i32, i32* %retval, align 4, !dbg !72
  ret i32 %93, !dbg !72

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %if.end
  %94 = load i32, i32* %argc.addr, align 4, !dbg !30
  %_ = sub i32 %94, 1
  %gen = mul i32 %_, 1
  %_8 = sub i32 %94, 1
  %gen9 = mul i32 %_8, 1
  %subalteredBB = sub nsw i32 %94, 1, !dbg !31
  store i32 %subalteredBB, i32* %n, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !73, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %total, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata !4, metadata !79, metadata !DIExpression()), !dbg !35
  store i32 0, i32* %length, align 4, !dbg !35
  call void @llvm.dbg.declare(metadata !4, metadata !80, metadata !DIExpression()), !dbg !38
  store i32 1, i32* %i, align 4, !dbg !38
  br label %originalBB7

originalBB13alteredBB:                            ; preds = %originalBB13, %if.then3
  %95 = load i32, i32* %length, align 4, !dbg !56
  %_14 = sub i32 0, %95
  %gen15 = add i32 %_14, 1
  %_16 = sub i32 %95, 1
  %gen17 = mul i32 %_16, 1
  %_18 = sub i32 %95, 1
  %gen19 = mul i32 %_18, 1
  %_20 = sub i32 0, %95
  %gen21 = add i32 %_20, 1
  %_22 = sub i32 0, %95
  %gen23 = add i32 %_22, 1
  %_24 = shl i32 %95, 1
  %_25 = sub i32 0, %95
  %gen26 = add i32 %_25, 1
  %incalteredBB = add nsw i32 %95, 1, !dbg !56
  store i32 %incalteredBB, i32* %length, align 4, !dbg !56
  %96 = load i32, i32* %length, align 4, !dbg !58
  %97 = load i32, i32* %total, align 4, !dbg !59
  %_27 = sub i32 0, %97
  %gen28 = add i32 %_27, %96
  %_29 = sub i32 0, %97
  %gen30 = add i32 %_29, %96
  %_31 = shl i32 %97, %96
  %_32 = sub i32 %97, %96
  %gen33 = mul i32 %_32, %96
  %_34 = sub i32 0, %97
  %gen35 = add i32 %_34, %96
  %_36 = sub i32 %97, %96
  %gen37 = mul i32 %_36, %96
  %_38 = sub i32 %97, %96
  %gen39 = mul i32 %_38, %96
  %_40 = sub i32 %97, %96
  %gen41 = mul i32 %_40, %96
  %_42 = sub i32 %97, %96
  %gen43 = mul i32 %_42, %96
  %addalteredBB = add nsw i32 %97, %96, !dbg !59
  store i32 %addalteredBB, i32* %total, align 4, !dbg !59
  br label %originalBB13

originalBB47alteredBB:                            ; preds = %originalBB47, %if.end4
  br label %originalBB47

originalBB51alteredBB:                            ; preds = %originalBB51, %for.end
  %98 = load i32, i32* %total, align 4, !dbg !68
  store i32 %98, i32* @result, align 4, !dbg !69
  %call6alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !70
  store i32 0, i32* %retval, align 4, !dbg !71
  br label %originalBB51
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/even_subarrays.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "n", scope: !12, file: !6, line: 31, type: !7)
!29 = !DILocation(line: 31, column: 9, scope: !12)
!30 = !DILocation(line: 31, column: 13, scope: !12)
!31 = !DILocation(line: 31, column: 18, scope: !12)
!32 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 32, type: !7)
!33 = !DILocation(line: 32, column: 9, scope: !12)
!34 = !DILocalVariable(name: "length", scope: !12, file: !6, line: 33, type: !7)
!35 = !DILocation(line: 33, column: 9, scope: !12)
!36 = !DILocalVariable(name: "i", scope: !37, file: !6, line: 35, type: !7)
!37 = distinct !DILexicalBlock(scope: !12, file: !6, line: 35, column: 5)
!38 = !DILocation(line: 35, column: 14, scope: !37)
!39 = !DILocation(line: 35, column: 10, scope: !37)
!40 = !DILocation(line: 35, column: 21, scope: !41)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 35, column: 5)
!42 = !DILocation(line: 35, column: 26, scope: !41)
!43 = !DILocation(line: 35, column: 23, scope: !41)
!44 = !DILocation(line: 35, column: 5, scope: !37)
!45 = !DILocalVariable(name: "value", scope: !46, file: !6, line: 36, type: !7)
!46 = distinct !DILexicalBlock(scope: !41, file: !6, line: 35, column: 34)
!47 = !DILocation(line: 36, column: 13, scope: !46)
!48 = !DILocation(line: 36, column: 26, scope: !46)
!49 = !DILocation(line: 36, column: 31, scope: !46)
!50 = !DILocation(line: 36, column: 21, scope: !46)
!51 = !DILocation(line: 37, column: 14, scope: !52)
!52 = distinct !DILexicalBlock(scope: !46, file: !6, line: 37, column: 13)
!53 = !DILocation(line: 37, column: 20, scope: !52)
!54 = !DILocation(line: 37, column: 25, scope: !52)
!55 = !DILocation(line: 37, column: 13, scope: !46)
!56 = !DILocation(line: 39, column: 19, scope: !57)
!57 = distinct !DILexicalBlock(scope: !52, file: !6, line: 37, column: 31)
!58 = !DILocation(line: 40, column: 22, scope: !57)
!59 = !DILocation(line: 40, column: 19, scope: !57)
!60 = !DILocation(line: 41, column: 9, scope: !57)
!61 = !DILocation(line: 43, column: 20, scope: !62)
!62 = distinct !DILexicalBlock(scope: !52, file: !6, line: 41, column: 16)
!63 = !DILocation(line: 45, column: 5, scope: !46)
!64 = !DILocation(line: 35, column: 30, scope: !41)
!65 = !DILocation(line: 35, column: 5, scope: !41)
!66 = distinct !{!66, !44, !67}
!67 = !DILocation(line: 45, column: 5, scope: !37)
!68 = !DILocation(line: 48, column: 14, scope: !12)
!69 = !DILocation(line: 48, column: 12, scope: !12)
!70 = !DILocation(line: 50, column: 5, scope: !12)
!71 = !DILocation(line: 52, column: 5, scope: !12)
!72 = !DILocation(line: 53, column: 1, scope: !12)
!73 = !DILocalVariable(name: "total", scope: !74, file: !6, line: 32, type: !7)
!74 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !75, retainedNodes: !4)
!75 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !76, splitDebugInlining: false, nameTableKind: None)
!76 = !{!77}
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(name: "result", scope: !75, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!79 = !DILocalVariable(name: "length", scope: !74, file: !6, line: 33, type: !7)
!80 = !DILocalVariable(name: "i", scope: !81, file: !6, line: 35, type: !7)
!81 = distinct !DILexicalBlock(scope: !74, file: !6, line: 35, column: 5)

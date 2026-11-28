; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c"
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
  %max_len = alloca i32, align 4
  %current_len = alloca i32, align 4
  %prev1 = alloca i32, align 4
  %prev2 = alloca i32, align 4
  %diff = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %new_diff = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  %cmp = icmp sle i32 %0, 2, !dbg !24
  br i1 %cmp, label %if.then, label %if.end, !dbg !25

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %return, !dbg !26

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %max_len, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 2, i32* %max_len, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %current_len, metadata !30, metadata !DIExpression()), !dbg !31
  store i32 2, i32* %current_len, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32* %prev1, metadata !32, metadata !DIExpression()), !dbg !33
  %1 = load i8**, i8*** %argv.addr, align 8, !dbg !34
  %arrayidx = getelementptr inbounds i8*, i8** %1, i64 1, !dbg !34
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !34
  %call = call i32 @atoi(i8* %2), !dbg !35
  store i32 %call, i32* %prev1, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %prev2, metadata !36, metadata !DIExpression()), !dbg !37
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !38
  %arrayidx1 = getelementptr inbounds i8*, i8** %3, i64 2, !dbg !38
  %4 = load i8*, i8** %arrayidx1, align 8, !dbg !38
  %call2 = call i32 @atoi(i8* %4), !dbg !39
  store i32 %call2, i32* %prev2, align 4, !dbg !37
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !40, metadata !DIExpression()), !dbg !41
  %5 = load i32, i32* %prev2, align 4, !dbg !42
  %6 = load i32, i32* %prev1, align 4, !dbg !43
  %sub = sub nsw i32 %5, %6, !dbg !44
  store i32 %sub, i32* %diff, align 4, !dbg !41
  call void @llvm.dbg.declare(metadata i32* %i, metadata !45, metadata !DIExpression()), !dbg !47
  store i32 3, i32* %i, align 4, !dbg !47
  br label %for.cond, !dbg !48

for.cond:                                         ; preds = %originalBBpart236, %if.end
  %7 = load i32, i32* @x
  %8 = load i32, i32* @y
  %9 = sub i32 %7, 1
  %10 = mul i32 %7, %9
  %11 = urem i32 %10, 2
  %12 = icmp eq i32 %11, 0
  %13 = icmp slt i32 %8, 10
  %14 = or i1 %12, %13
  br i1 %14, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.cond, %originalBBalteredBB
  %15 = load i32, i32* %i, align 4, !dbg !49
  %16 = load i32, i32* %argc.addr, align 4, !dbg !51
  %cmp3 = icmp slt i32 %15, %16, !dbg !52
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp3, label %for.body, label %for.end, !dbg !53

for.body:                                         ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %value, metadata !54, metadata !DIExpression()), !dbg !56
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBB18, label %originalBB18alteredBB

originalBB18:                                     ; preds = %for.body, %originalBB18alteredBB
  %33 = load i8**, i8*** %argv.addr, align 8, !dbg !57
  %34 = load i32, i32* %i, align 4, !dbg !58
  %idxprom = sext i32 %34 to i64, !dbg !57
  %arrayidx4 = getelementptr inbounds i8*, i8** %33, i64 %idxprom, !dbg !57
  %35 = load i8*, i8** %arrayidx4, align 8, !dbg !57
  %call5 = call i32 @atoi(i8* %35), !dbg !59
  store i32 %call5, i32* %value, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata i32* %new_diff, metadata !60, metadata !DIExpression()), !dbg !61
  %36 = load i32, i32* %value, align 4, !dbg !62
  %37 = load i32, i32* %prev2, align 4, !dbg !63
  %sub6 = sub nsw i32 %36, %37, !dbg !64
  store i32 %sub6, i32* %new_diff, align 4, !dbg !61
  %38 = load i32, i32* %new_diff, align 4, !dbg !65
  %39 = load i32, i32* %diff, align 4, !dbg !67
  %cmp7 = icmp eq i32 %38, %39, !dbg !68
  %40 = load i32, i32* @x
  %41 = load i32, i32* @y
  %42 = sub i32 %40, 1
  %43 = mul i32 %40, %42
  %44 = urem i32 %43, 2
  %45 = icmp eq i32 %44, 0
  %46 = icmp slt i32 %41, 10
  %47 = or i1 %45, %46
  br i1 %47, label %originalBBpart223, label %originalBB18alteredBB

originalBBpart223:                                ; preds = %originalBB18
  br i1 %cmp7, label %if.then8, label %if.else, !dbg !69

if.then8:                                         ; preds = %originalBBpart223
  %48 = load i32, i32* %current_len, align 4, !dbg !70
  %inc = add nsw i32 %48, 1, !dbg !70
  store i32 %inc, i32* %current_len, align 4, !dbg !70
  br label %if.end12, !dbg !72

if.else:                                          ; preds = %originalBBpart223
  %49 = load i32, i32* %current_len, align 4, !dbg !73
  %50 = load i32, i32* %max_len, align 4, !dbg !76
  %cmp9 = icmp sgt i32 %49, %50, !dbg !77
  br i1 %cmp9, label %if.then10, label %if.end11, !dbg !78

if.then10:                                        ; preds = %if.else
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBB25, label %originalBB25alteredBB

originalBB25:                                     ; preds = %if.then10, %originalBB25alteredBB
  %59 = load i32, i32* %current_len, align 4, !dbg !79
  store i32 %59, i32* %max_len, align 4, !dbg !81
  %60 = load i32, i32* @x
  %61 = load i32, i32* @y
  %62 = sub i32 %60, 1
  %63 = mul i32 %60, %62
  %64 = urem i32 %63, 2
  %65 = icmp eq i32 %64, 0
  %66 = icmp slt i32 %61, 10
  %67 = or i1 %65, %66
  br i1 %67, label %originalBBpart227, label %originalBB25alteredBB

originalBBpart227:                                ; preds = %originalBB25
  br label %if.end11, !dbg !82

if.end11:                                         ; preds = %originalBBpart227, %if.else
  store i32 2, i32* %current_len, align 4, !dbg !83
  %68 = load i32, i32* %new_diff, align 4, !dbg !84
  store i32 %68, i32* %diff, align 4, !dbg !85
  br label %if.end12

if.end12:                                         ; preds = %if.end11, %if.then8
  %69 = load i32, i32* %prev2, align 4, !dbg !86
  store i32 %69, i32* %prev1, align 4, !dbg !87
  %70 = load i32, i32* %value, align 4, !dbg !88
  store i32 %70, i32* %prev2, align 4, !dbg !89
  br label %for.inc, !dbg !90

for.inc:                                          ; preds = %if.end12
  %71 = load i32, i32* @x
  %72 = load i32, i32* @y
  %73 = sub i32 %71, 1
  %74 = mul i32 %71, %73
  %75 = urem i32 %74, 2
  %76 = icmp eq i32 %75, 0
  %77 = icmp slt i32 %72, 10
  %78 = or i1 %76, %77
  br i1 %78, label %originalBB29, label %originalBB29alteredBB

originalBB29:                                     ; preds = %for.inc, %originalBB29alteredBB
  %79 = load i32, i32* %i, align 4, !dbg !91
  %inc13 = add nsw i32 %79, 1, !dbg !91
  store i32 %inc13, i32* %i, align 4, !dbg !91
  %80 = load i32, i32* @x
  %81 = load i32, i32* @y
  %82 = sub i32 %80, 1
  %83 = mul i32 %80, %82
  %84 = urem i32 %83, 2
  %85 = icmp eq i32 %84, 0
  %86 = icmp slt i32 %81, 10
  %87 = or i1 %85, %86
  br i1 %87, label %originalBBpart236, label %originalBB29alteredBB

originalBBpart236:                                ; preds = %originalBB29
  br label %for.cond, !dbg !92, !llvm.loop !93

for.end:                                          ; preds = %originalBBpart2
  %88 = load i32, i32* %current_len, align 4, !dbg !95
  %89 = load i32, i32* %max_len, align 4, !dbg !97
  %cmp14 = icmp sgt i32 %88, %89, !dbg !98
  br i1 %cmp14, label %if.then15, label %if.end16, !dbg !99

if.then15:                                        ; preds = %for.end
  %90 = load i32, i32* %current_len, align 4, !dbg !100
  store i32 %90, i32* %max_len, align 4, !dbg !102
  br label %if.end16, !dbg !103

if.end16:                                         ; preds = %if.then15, %for.end
  %91 = load i32, i32* %max_len, align 4, !dbg !104
  store i32 %91, i32* @result, align 4, !dbg !105
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !106
  store i32 0, i32* %retval, align 4, !dbg !107
  br label %return, !dbg !107

return:                                           ; preds = %if.end16, %if.then
  %92 = load i32, i32* %retval, align 4, !dbg !108
  ret i32 %92, !dbg !108

originalBBalteredBB:                              ; preds = %originalBB, %for.cond
  %93 = load i32, i32* %i, align 4, !dbg !49
  %94 = load i32, i32* %argc.addr, align 4, !dbg !51
  %cmp3alteredBB = icmp slt i32 %93, %94, !dbg !52
  br label %originalBB

originalBB18alteredBB:                            ; preds = %originalBB18, %for.body
  %95 = load i8**, i8*** %argv.addr, align 8, !dbg !57
  %96 = load i32, i32* %i, align 4, !dbg !58
  %idxpromalteredBB = sext i32 %96 to i64, !dbg !57
  %arrayidx4alteredBB = getelementptr inbounds i8*, i8** %95, i64 %idxpromalteredBB, !dbg !57
  %97 = load i8*, i8** %arrayidx4alteredBB, align 8, !dbg !57
  %call5alteredBB = call i32 @atoi(i8* %97), !dbg !59
  store i32 %call5alteredBB, i32* %value, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata !4, metadata !109, metadata !DIExpression()), !dbg !61
  %98 = load i32, i32* %value, align 4, !dbg !62
  %99 = load i32, i32* %prev2, align 4, !dbg !63
  %_ = shl i32 %98, %99
  %_19 = sub i32 %98, %99
  %gen = mul i32 %_19, %99
  %_20 = sub i32 %98, %99
  %gen21 = mul i32 %_20, %99
  %sub6alteredBB = sub nsw i32 %98, %99, !dbg !64
  store i32 %sub6alteredBB, i32* %new_diff, align 4, !dbg !61
  %100 = load i32, i32* %new_diff, align 4, !dbg !65
  %101 = load i32, i32* %diff, align 4, !dbg !67
  %cmp7alteredBB = icmp eq i32 %100, %101, !dbg !68
  br label %originalBB18

originalBB25alteredBB:                            ; preds = %originalBB25, %if.then10
  %102 = load i32, i32* %current_len, align 4, !dbg !79
  store i32 %102, i32* %max_len, align 4, !dbg !81
  br label %originalBB25

originalBB29alteredBB:                            ; preds = %originalBB29, %for.inc
  %103 = load i32, i32* %i, align 4, !dbg !91
  %_30 = shl i32 %103, 1
  %_31 = sub i32 0, %103
  %gen32 = add i32 %_31, 1
  %_33 = sub i32 %103, 1
  %gen34 = mul i32 %_33, 1
  %inc13alteredBB = add nsw i32 %103, 1, !dbg !91
  store i32 %inc13alteredBB, i32* %i, align 4, !dbg !91
  br label %originalBB29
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "max_len", scope: !12, file: !6, line: 29, type: !7)
!29 = !DILocation(line: 29, column: 9, scope: !12)
!30 = !DILocalVariable(name: "current_len", scope: !12, file: !6, line: 30, type: !7)
!31 = !DILocation(line: 30, column: 9, scope: !12)
!32 = !DILocalVariable(name: "prev1", scope: !12, file: !6, line: 32, type: !7)
!33 = !DILocation(line: 32, column: 9, scope: !12)
!34 = !DILocation(line: 32, column: 22, scope: !12)
!35 = !DILocation(line: 32, column: 17, scope: !12)
!36 = !DILocalVariable(name: "prev2", scope: !12, file: !6, line: 33, type: !7)
!37 = !DILocation(line: 33, column: 9, scope: !12)
!38 = !DILocation(line: 33, column: 22, scope: !12)
!39 = !DILocation(line: 33, column: 17, scope: !12)
!40 = !DILocalVariable(name: "diff", scope: !12, file: !6, line: 34, type: !7)
!41 = !DILocation(line: 34, column: 9, scope: !12)
!42 = !DILocation(line: 34, column: 16, scope: !12)
!43 = !DILocation(line: 34, column: 24, scope: !12)
!44 = !DILocation(line: 34, column: 22, scope: !12)
!45 = !DILocalVariable(name: "i", scope: !46, file: !6, line: 36, type: !7)
!46 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 5)
!47 = !DILocation(line: 36, column: 14, scope: !46)
!48 = !DILocation(line: 36, column: 10, scope: !46)
!49 = !DILocation(line: 36, column: 21, scope: !50)
!50 = distinct !DILexicalBlock(scope: !46, file: !6, line: 36, column: 5)
!51 = !DILocation(line: 36, column: 25, scope: !50)
!52 = !DILocation(line: 36, column: 23, scope: !50)
!53 = !DILocation(line: 36, column: 5, scope: !46)
!54 = !DILocalVariable(name: "value", scope: !55, file: !6, line: 37, type: !7)
!55 = distinct !DILexicalBlock(scope: !50, file: !6, line: 36, column: 36)
!56 = !DILocation(line: 37, column: 13, scope: !55)
!57 = !DILocation(line: 37, column: 26, scope: !55)
!58 = !DILocation(line: 37, column: 31, scope: !55)
!59 = !DILocation(line: 37, column: 21, scope: !55)
!60 = !DILocalVariable(name: "new_diff", scope: !55, file: !6, line: 38, type: !7)
!61 = !DILocation(line: 38, column: 13, scope: !55)
!62 = !DILocation(line: 38, column: 24, scope: !55)
!63 = !DILocation(line: 38, column: 32, scope: !55)
!64 = !DILocation(line: 38, column: 30, scope: !55)
!65 = !DILocation(line: 40, column: 13, scope: !66)
!66 = distinct !DILexicalBlock(scope: !55, file: !6, line: 40, column: 13)
!67 = !DILocation(line: 40, column: 25, scope: !66)
!68 = !DILocation(line: 40, column: 22, scope: !66)
!69 = !DILocation(line: 40, column: 13, scope: !55)
!70 = !DILocation(line: 41, column: 24, scope: !71)
!71 = distinct !DILexicalBlock(scope: !66, file: !6, line: 40, column: 31)
!72 = !DILocation(line: 42, column: 9, scope: !71)
!73 = !DILocation(line: 43, column: 17, scope: !74)
!74 = distinct !DILexicalBlock(scope: !75, file: !6, line: 43, column: 17)
!75 = distinct !DILexicalBlock(scope: !66, file: !6, line: 42, column: 16)
!76 = !DILocation(line: 43, column: 31, scope: !74)
!77 = !DILocation(line: 43, column: 29, scope: !74)
!78 = !DILocation(line: 43, column: 17, scope: !75)
!79 = !DILocation(line: 44, column: 27, scope: !80)
!80 = distinct !DILexicalBlock(scope: !74, file: !6, line: 43, column: 40)
!81 = !DILocation(line: 44, column: 25, scope: !80)
!82 = !DILocation(line: 45, column: 13, scope: !80)
!83 = !DILocation(line: 46, column: 25, scope: !75)
!84 = !DILocation(line: 47, column: 20, scope: !75)
!85 = !DILocation(line: 47, column: 18, scope: !75)
!86 = !DILocation(line: 50, column: 17, scope: !55)
!87 = !DILocation(line: 50, column: 15, scope: !55)
!88 = !DILocation(line: 51, column: 17, scope: !55)
!89 = !DILocation(line: 51, column: 15, scope: !55)
!90 = !DILocation(line: 52, column: 5, scope: !55)
!91 = !DILocation(line: 36, column: 31, scope: !50)
!92 = !DILocation(line: 36, column: 5, scope: !50)
!93 = distinct !{!93, !53, !94}
!94 = !DILocation(line: 52, column: 5, scope: !46)
!95 = !DILocation(line: 54, column: 9, scope: !96)
!96 = distinct !DILexicalBlock(scope: !12, file: !6, line: 54, column: 9)
!97 = !DILocation(line: 54, column: 23, scope: !96)
!98 = !DILocation(line: 54, column: 21, scope: !96)
!99 = !DILocation(line: 54, column: 9, scope: !12)
!100 = !DILocation(line: 55, column: 19, scope: !101)
!101 = distinct !DILexicalBlock(scope: !96, file: !6, line: 54, column: 32)
!102 = !DILocation(line: 55, column: 17, scope: !101)
!103 = !DILocation(line: 56, column: 5, scope: !101)
!104 = !DILocation(line: 58, column: 14, scope: !12)
!105 = !DILocation(line: 58, column: 12, scope: !12)
!106 = !DILocation(line: 60, column: 5, scope: !12)
!107 = !DILocation(line: 62, column: 5, scope: !12)
!108 = !DILocation(line: 63, column: 1, scope: !12)
!109 = !DILocalVariable(name: "new_diff", scope: !110, file: !6, line: 38, type: !7)
!110 = distinct !DILexicalBlock(scope: !111, file: !6, line: 36, column: 36)
!111 = distinct !DILexicalBlock(scope: !112, file: !6, line: 36, column: 5)
!112 = distinct !DILexicalBlock(scope: !113, file: !6, line: 36, column: 5)
!113 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 24, type: !13, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !114, retainedNodes: !4)
!114 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !115, splitDebugInlining: false, nameTableKind: None)
!115 = !{!116}
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(name: "result", scope: !114, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/largest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/largest.c"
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
  %max = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %max, metadata !28, metadata !DIExpression()), !dbg !29
  %17 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidx = getelementptr inbounds i8*, i8** %17, i64 1, !dbg !30
  %18 = load i8*, i8** %arrayidx, align 8, !dbg !30
  %call = call i32 @atoi(i8* %18), !dbg !31
  store i32 %call, i32* %max, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !32, metadata !DIExpression()), !dbg !34
  store i32 2, i32* %i, align 4, !dbg !34
  br label %for.cond, !dbg !35

for.cond:                                         ; preds = %for.inc, %if.end
  %19 = load i32, i32* @x
  %20 = load i32, i32* @y
  %21 = sub i32 %19, 1
  %22 = mul i32 %19, %21
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %20, 10
  %26 = or i1 %24, %25
  br i1 %26, label %originalBB8, label %originalBB8alteredBB

originalBB8:                                      ; preds = %for.cond, %originalBB8alteredBB
  %27 = load i32, i32* %i, align 4, !dbg !36
  %28 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp1 = icmp slt i32 %27, %28, !dbg !39
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 %29, 1
  %32 = mul i32 %29, %31
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %30, 10
  %36 = or i1 %34, %35
  br i1 %36, label %originalBBpart210, label %originalBB8alteredBB

originalBBpart210:                                ; preds = %originalBB8
  br i1 %cmp1, label %for.body, label %for.end, !dbg !40

for.body:                                         ; preds = %originalBBpart210
  call void @llvm.dbg.declare(metadata i32* %value, metadata !41, metadata !DIExpression()), !dbg !43
  %37 = load i32, i32* @x
  %38 = load i32, i32* @y
  %39 = sub i32 %37, 1
  %40 = mul i32 %37, %39
  %41 = urem i32 %40, 2
  %42 = icmp eq i32 %41, 0
  %43 = icmp slt i32 %38, 10
  %44 = or i1 %42, %43
  br i1 %44, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %for.body, %originalBB12alteredBB
  %45 = load i8**, i8*** %argv.addr, align 8, !dbg !44
  %46 = load i32, i32* %i, align 4, !dbg !45
  %idxprom = sext i32 %46 to i64, !dbg !44
  %arrayidx2 = getelementptr inbounds i8*, i8** %45, i64 %idxprom, !dbg !44
  %47 = load i8*, i8** %arrayidx2, align 8, !dbg !44
  %call3 = call i32 @atoi(i8* %47), !dbg !46
  store i32 %call3, i32* %value, align 4, !dbg !43
  %48 = load i32, i32* %value, align 4, !dbg !47
  %49 = load i32, i32* %max, align 4, !dbg !49
  %cmp4 = icmp sgt i32 %48, %49, !dbg !50
  %50 = load i32, i32* @x
  %51 = load i32, i32* @y
  %52 = sub i32 %50, 1
  %53 = mul i32 %50, %52
  %54 = urem i32 %53, 2
  %55 = icmp eq i32 %54, 0
  %56 = icmp slt i32 %51, 10
  %57 = or i1 %55, %56
  br i1 %57, label %originalBBpart214, label %originalBB12alteredBB

originalBBpart214:                                ; preds = %originalBB12
  br i1 %cmp4, label %if.then5, label %if.end6, !dbg !51

if.then5:                                         ; preds = %originalBBpart214
  %58 = load i32, i32* %value, align 4, !dbg !52
  store i32 %58, i32* %max, align 4, !dbg !54
  br label %if.end6, !dbg !55

if.end6:                                          ; preds = %if.then5, %originalBBpart214
  br label %for.inc, !dbg !56

for.inc:                                          ; preds = %if.end6
  %59 = load i32, i32* %i, align 4, !dbg !57
  %inc = add nsw i32 %59, 1, !dbg !57
  store i32 %inc, i32* %i, align 4, !dbg !57
  br label %for.cond, !dbg !58, !llvm.loop !59

for.end:                                          ; preds = %originalBBpart210
  %60 = load i32, i32* @x
  %61 = load i32, i32* @y
  %62 = sub i32 %60, 1
  %63 = mul i32 %60, %62
  %64 = urem i32 %63, 2
  %65 = icmp eq i32 %64, 0
  %66 = icmp slt i32 %61, 10
  %67 = or i1 %65, %66
  br i1 %67, label %originalBB16, label %originalBB16alteredBB

originalBB16:                                     ; preds = %for.end, %originalBB16alteredBB
  %68 = load i32, i32* %max, align 4, !dbg !61
  store i32 %68, i32* @result, align 4, !dbg !62
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !63
  store i32 0, i32* %retval, align 4, !dbg !64
  %69 = load i32, i32* @x
  %70 = load i32, i32* @y
  %71 = sub i32 %69, 1
  %72 = mul i32 %69, %71
  %73 = urem i32 %72, 2
  %74 = icmp eq i32 %73, 0
  %75 = icmp slt i32 %70, 10
  %76 = or i1 %74, %75
  br i1 %76, label %originalBBpart218, label %originalBB16alteredBB

originalBBpart218:                                ; preds = %originalBB16
  br label %return, !dbg !64

return:                                           ; preds = %originalBBpart218, %originalBBpart2
  %77 = load i32, i32* @x
  %78 = load i32, i32* @y
  %79 = sub i32 %77, 1
  %80 = mul i32 %77, %79
  %81 = urem i32 %80, 2
  %82 = icmp eq i32 %81, 0
  %83 = icmp slt i32 %78, 10
  %84 = or i1 %82, %83
  br i1 %84, label %originalBB20, label %originalBB20alteredBB

originalBB20:                                     ; preds = %return, %originalBB20alteredBB
  %85 = load i32, i32* %retval, align 4, !dbg !65
  %86 = load i32, i32* @x
  %87 = load i32, i32* @y
  %88 = sub i32 %86, 1
  %89 = mul i32 %86, %88
  %90 = urem i32 %89, 2
  %91 = icmp eq i32 %90, 0
  %92 = icmp slt i32 %87, 10
  %93 = or i1 %91, %92
  br i1 %93, label %originalBBpart222, label %originalBB20alteredBB

originalBBpart222:                                ; preds = %originalBB20
  ret i32 %85, !dbg !65

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %originalBB

originalBB8alteredBB:                             ; preds = %originalBB8, %for.cond
  %94 = load i32, i32* %i, align 4, !dbg !36
  %95 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp1alteredBB = icmp slt i32 %94, %95, !dbg !39
  br label %originalBB8

originalBB12alteredBB:                            ; preds = %originalBB12, %for.body
  %96 = load i8**, i8*** %argv.addr, align 8, !dbg !44
  %97 = load i32, i32* %i, align 4, !dbg !45
  %idxpromalteredBB = sext i32 %97 to i64, !dbg !44
  %arrayidx2alteredBB = getelementptr inbounds i8*, i8** %96, i64 %idxpromalteredBB, !dbg !44
  %98 = load i8*, i8** %arrayidx2alteredBB, align 8, !dbg !44
  %call3alteredBB = call i32 @atoi(i8* %98), !dbg !46
  store i32 %call3alteredBB, i32* %value, align 4, !dbg !43
  %99 = load i32, i32* %value, align 4, !dbg !47
  %100 = load i32, i32* %max, align 4, !dbg !49
  %cmp4alteredBB = icmp sgt i32 %99, %100, !dbg !50
  br label %originalBB12

originalBB16alteredBB:                            ; preds = %originalBB16, %for.end
  %101 = load i32, i32* %max, align 4, !dbg !61
  store i32 %101, i32* @result, align 4, !dbg !62
  %call7alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !63
  store i32 0, i32* %retval, align 4, !dbg !64
  br label %originalBB16

originalBB20alteredBB:                            ; preds = %originalBB20, %return
  %102 = load i32, i32* %retval, align 4, !dbg !65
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/largest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/largest.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "max", scope: !12, file: !6, line: 26, type: !7)
!29 = !DILocation(line: 26, column: 9, scope: !12)
!30 = !DILocation(line: 26, column: 20, scope: !12)
!31 = !DILocation(line: 26, column: 15, scope: !12)
!32 = !DILocalVariable(name: "i", scope: !33, file: !6, line: 28, type: !7)
!33 = distinct !DILexicalBlock(scope: !12, file: !6, line: 28, column: 5)
!34 = !DILocation(line: 28, column: 14, scope: !33)
!35 = !DILocation(line: 28, column: 10, scope: !33)
!36 = !DILocation(line: 28, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 28, column: 5)
!38 = !DILocation(line: 28, column: 25, scope: !37)
!39 = !DILocation(line: 28, column: 23, scope: !37)
!40 = !DILocation(line: 28, column: 5, scope: !33)
!41 = !DILocalVariable(name: "value", scope: !42, file: !6, line: 29, type: !7)
!42 = distinct !DILexicalBlock(scope: !37, file: !6, line: 28, column: 36)
!43 = !DILocation(line: 29, column: 13, scope: !42)
!44 = !DILocation(line: 29, column: 26, scope: !42)
!45 = !DILocation(line: 29, column: 31, scope: !42)
!46 = !DILocation(line: 29, column: 21, scope: !42)
!47 = !DILocation(line: 30, column: 13, scope: !48)
!48 = distinct !DILexicalBlock(scope: !42, file: !6, line: 30, column: 13)
!49 = !DILocation(line: 30, column: 21, scope: !48)
!50 = !DILocation(line: 30, column: 19, scope: !48)
!51 = !DILocation(line: 30, column: 13, scope: !42)
!52 = !DILocation(line: 31, column: 19, scope: !53)
!53 = distinct !DILexicalBlock(scope: !48, file: !6, line: 30, column: 26)
!54 = !DILocation(line: 31, column: 17, scope: !53)
!55 = !DILocation(line: 32, column: 9, scope: !53)
!56 = !DILocation(line: 33, column: 5, scope: !42)
!57 = !DILocation(line: 28, column: 31, scope: !37)
!58 = !DILocation(line: 28, column: 5, scope: !37)
!59 = distinct !{!59, !40, !60}
!60 = !DILocation(line: 33, column: 5, scope: !33)
!61 = !DILocation(line: 36, column: 14, scope: !12)
!62 = !DILocation(line: 36, column: 12, scope: !12)
!63 = !DILocation(line: 38, column: 5, scope: !12)
!64 = !DILocation(line: 40, column: 5, scope: !12)
!65 = !DILocation(line: 41, column: 1, scope: !12)

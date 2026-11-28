; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/palindromic_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/palindromic_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_palindromic(i32 %n) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %original = alloca i32, align 4
  %reversed = alloca i32, align 4
  %digit = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  %cmp = icmp slt i32 %0, 0, !dbg !19
  br i1 %cmp, label %if.then, label %if.end, !dbg !20

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !21
  br label %return, !dbg !21

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %original, metadata !23, metadata !DIExpression()), !dbg !24
  %1 = load i32, i32* %n.addr, align 4, !dbg !25
  store i32 %1, i32* %original, align 4, !dbg !24
  call void @llvm.dbg.declare(metadata i32* %reversed, metadata !26, metadata !DIExpression()), !dbg !27
  store i32 0, i32* %reversed, align 4, !dbg !27
  br label %while.cond, !dbg !28

while.cond:                                       ; preds = %while.body, %if.end
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, 1
  %5 = mul i32 %2, %4
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  %8 = icmp slt i32 %3, 10
  %9 = or i1 %7, %8
  br i1 %9, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %while.cond, %originalBBalteredBB
  %10 = load i32, i32* %n.addr, align 4, !dbg !29
  %cmp1 = icmp sgt i32 %10, 0, !dbg !30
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
  br i1 %cmp1, label %while.body, label %while.end, !dbg !28

while.body:                                       ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %digit, metadata !31, metadata !DIExpression()), !dbg !33
  %19 = load i32, i32* %n.addr, align 4, !dbg !34
  %rem = srem i32 %19, 10, !dbg !35
  store i32 %rem, i32* %digit, align 4, !dbg !33
  %20 = load i32, i32* %reversed, align 4, !dbg !36
  %mul = mul nsw i32 %20, 10, !dbg !37
  %21 = load i32, i32* %digit, align 4, !dbg !38
  %add = add nsw i32 %mul, %21, !dbg !39
  store i32 %add, i32* %reversed, align 4, !dbg !40
  %22 = load i32, i32* %n.addr, align 4, !dbg !41
  %div = sdiv i32 %22, 10, !dbg !42
  store i32 %div, i32* %n.addr, align 4, !dbg !43
  br label %while.cond, !dbg !28, !llvm.loop !44

while.end:                                        ; preds = %originalBBpart2
  %23 = load i32, i32* %original, align 4, !dbg !46
  %24 = load i32, i32* %reversed, align 4, !dbg !47
  %cmp2 = icmp eq i32 %23, %24, !dbg !48
  %conv = zext i1 %cmp2 to i32, !dbg !48
  store i32 %conv, i32* %retval, align 4, !dbg !49
  br label %return, !dbg !49

return:                                           ; preds = %while.end, %if.then
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBB3, label %originalBB3alteredBB

originalBB3:                                      ; preds = %return, %originalBB3alteredBB
  %33 = load i32, i32* %retval, align 4, !dbg !50
  %34 = load i32, i32* @x
  %35 = load i32, i32* @y
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart25, label %originalBB3alteredBB

originalBBpart25:                                 ; preds = %originalBB3
  ret i32 %33, !dbg !50

originalBBalteredBB:                              ; preds = %originalBB, %while.cond
  %42 = load i32, i32* %n.addr, align 4, !dbg !29
  %cmp1alteredBB = icmp sgt i32 %42, 0, !dbg !30
  br label %originalBB

originalBB3alteredBB:                             ; preds = %originalBB3, %return
  %43 = load i32, i32* %retval, align 4, !dbg !50
  br label %originalBB3
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !51 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %palindromic_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !57, metadata !DIExpression()), !dbg !58
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !59, metadata !DIExpression()), !dbg !60
  %0 = load i32, i32* %argc.addr, align 4, !dbg !61
  %cmp = icmp sle i32 %0, 1, !dbg !63
  br i1 %cmp, label %if.then, label %if.end, !dbg !64

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @x.1
  %2 = load i32, i32* @y.2
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then, %originalBBalteredBB
  store i32 1, i32* %retval, align 4, !dbg !65
  %9 = load i32, i32* @x.1
  %10 = load i32, i32* @y.2
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %return, !dbg !65

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %palindromic_count, metadata !67, metadata !DIExpression()), !dbg !68
  store i32 0, i32* %palindromic_count, align 4, !dbg !68
  call void @llvm.dbg.declare(metadata i32* %i, metadata !69, metadata !DIExpression()), !dbg !71
  store i32 1, i32* %i, align 4, !dbg !71
  br label %for.cond, !dbg !72

for.cond:                                         ; preds = %originalBBpart221, %if.end
  %17 = load i32, i32* %i, align 4, !dbg !73
  %18 = load i32, i32* %argc.addr, align 4, !dbg !75
  %cmp1 = icmp slt i32 %17, %18, !dbg !76
  br i1 %cmp1, label %for.body, label %for.end, !dbg !77

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !78, metadata !DIExpression()), !dbg !80
  %19 = load i8**, i8*** %argv.addr, align 8, !dbg !81
  %20 = load i32, i32* %i, align 4, !dbg !82
  %idxprom = sext i32 %20 to i64, !dbg !81
  %arrayidx = getelementptr inbounds i8*, i8** %19, i64 %idxprom, !dbg !81
  %21 = load i8*, i8** %arrayidx, align 8, !dbg !81
  %call = call i32 @atoi(i8* %21), !dbg !83
  store i32 %call, i32* %value, align 4, !dbg !80
  %22 = load i32, i32* %value, align 4, !dbg !84
  %call2 = call i32 @is_palindromic(i32 %22), !dbg !86
  %tobool = icmp ne i32 %call2, 0, !dbg !86
  br i1 %tobool, label %if.then3, label %if.end4, !dbg !87

if.then3:                                         ; preds = %for.body
  %23 = load i32, i32* @x.1
  %24 = load i32, i32* @y.2
  %25 = sub i32 %23, 1
  %26 = mul i32 %23, %25
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %24, 10
  %30 = or i1 %28, %29
  br i1 %30, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %if.then3, %originalBB7alteredBB
  %31 = load i32, i32* %palindromic_count, align 4, !dbg !88
  %inc = add nsw i32 %31, 1, !dbg !88
  store i32 %inc, i32* %palindromic_count, align 4, !dbg !88
  %32 = load i32, i32* @x.1
  %33 = load i32, i32* @y.2
  %34 = sub i32 %32, 1
  %35 = mul i32 %32, %34
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %33, 10
  %39 = or i1 %37, %38
  br i1 %39, label %originalBBpart215, label %originalBB7alteredBB

originalBBpart215:                                ; preds = %originalBB7
  br label %if.end4, !dbg !90

if.end4:                                          ; preds = %originalBBpart215, %for.body
  br label %for.inc, !dbg !91

for.inc:                                          ; preds = %if.end4
  %40 = load i32, i32* @x.1
  %41 = load i32, i32* @y.2
  %42 = sub i32 %40, 1
  %43 = mul i32 %40, %42
  %44 = urem i32 %43, 2
  %45 = icmp eq i32 %44, 0
  %46 = icmp slt i32 %41, 10
  %47 = or i1 %45, %46
  br i1 %47, label %originalBB17, label %originalBB17alteredBB

originalBB17:                                     ; preds = %for.inc, %originalBB17alteredBB
  %48 = load i32, i32* %i, align 4, !dbg !92
  %inc5 = add nsw i32 %48, 1, !dbg !92
  store i32 %inc5, i32* %i, align 4, !dbg !92
  %49 = load i32, i32* @x.1
  %50 = load i32, i32* @y.2
  %51 = sub i32 %49, 1
  %52 = mul i32 %49, %51
  %53 = urem i32 %52, 2
  %54 = icmp eq i32 %53, 0
  %55 = icmp slt i32 %50, 10
  %56 = or i1 %54, %55
  br i1 %56, label %originalBBpart221, label %originalBB17alteredBB

originalBBpart221:                                ; preds = %originalBB17
  br label %for.cond, !dbg !93, !llvm.loop !94

for.end:                                          ; preds = %for.cond
  %57 = load i32, i32* %palindromic_count, align 4, !dbg !96
  store i32 %57, i32* @result, align 4, !dbg !97
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !98
  store i32 0, i32* %retval, align 4, !dbg !99
  br label %return, !dbg !99

return:                                           ; preds = %for.end, %originalBBpart2
  %58 = load i32, i32* @x.1
  %59 = load i32, i32* @y.2
  %60 = sub i32 %58, 1
  %61 = mul i32 %58, %60
  %62 = urem i32 %61, 2
  %63 = icmp eq i32 %62, 0
  %64 = icmp slt i32 %59, 10
  %65 = or i1 %63, %64
  br i1 %65, label %originalBB23, label %originalBB23alteredBB

originalBB23:                                     ; preds = %return, %originalBB23alteredBB
  %66 = load i32, i32* %retval, align 4, !dbg !100
  %67 = load i32, i32* @x.1
  %68 = load i32, i32* @y.2
  %69 = sub i32 %67, 1
  %70 = mul i32 %67, %69
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %68, 10
  %74 = or i1 %72, %73
  br i1 %74, label %originalBBpart225, label %originalBB23alteredBB

originalBBpart225:                                ; preds = %originalBB23
  ret i32 %66, !dbg !100

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !65
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %if.then3
  %75 = load i32, i32* %palindromic_count, align 4, !dbg !88
  %_ = sub i32 %75, 1
  %gen = mul i32 %_, 1
  %_8 = shl i32 %75, 1
  %_9 = sub i32 0, %75
  %gen10 = add i32 %_9, 1
  %_11 = shl i32 %75, 1
  %_12 = sub i32 0, %75
  %gen13 = add i32 %_12, 1
  %incalteredBB = add nsw i32 %75, 1, !dbg !88
  store i32 %incalteredBB, i32* %palindromic_count, align 4, !dbg !88
  br label %originalBB7

originalBB17alteredBB:                            ; preds = %originalBB17, %for.inc
  %76 = load i32, i32* %i, align 4, !dbg !92
  %_18 = shl i32 %76, 1
  %_19 = shl i32 %76, 1
  %inc5alteredBB = add nsw i32 %76, 1, !dbg !92
  store i32 %inc5alteredBB, i32* %i, align 4, !dbg !92
  br label %originalBB17

originalBB23alteredBB:                            ; preds = %originalBB23, %return
  %77 = load i32, i32* %retval, align 4, !dbg !100
  br label %originalBB23
}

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/palindromic_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/palindromic_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_palindromic", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!16 = !DILocation(line: 26, column: 24, scope: !12)
!17 = !DILocation(line: 27, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!19 = !DILocation(line: 27, column: 11, scope: !18)
!20 = !DILocation(line: 27, column: 9, scope: !12)
!21 = !DILocation(line: 28, column: 9, scope: !22)
!22 = distinct !DILexicalBlock(scope: !18, file: !6, line: 27, column: 16)
!23 = !DILocalVariable(name: "original", scope: !12, file: !6, line: 30, type: !7)
!24 = !DILocation(line: 30, column: 9, scope: !12)
!25 = !DILocation(line: 30, column: 20, scope: !12)
!26 = !DILocalVariable(name: "reversed", scope: !12, file: !6, line: 31, type: !7)
!27 = !DILocation(line: 31, column: 9, scope: !12)
!28 = !DILocation(line: 33, column: 5, scope: !12)
!29 = !DILocation(line: 33, column: 12, scope: !12)
!30 = !DILocation(line: 33, column: 14, scope: !12)
!31 = !DILocalVariable(name: "digit", scope: !32, file: !6, line: 34, type: !7)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 19)
!33 = !DILocation(line: 34, column: 13, scope: !32)
!34 = !DILocation(line: 34, column: 21, scope: !32)
!35 = !DILocation(line: 34, column: 23, scope: !32)
!36 = !DILocation(line: 35, column: 20, scope: !32)
!37 = !DILocation(line: 35, column: 29, scope: !32)
!38 = !DILocation(line: 35, column: 36, scope: !32)
!39 = !DILocation(line: 35, column: 34, scope: !32)
!40 = !DILocation(line: 35, column: 18, scope: !32)
!41 = !DILocation(line: 36, column: 13, scope: !32)
!42 = !DILocation(line: 36, column: 15, scope: !32)
!43 = !DILocation(line: 36, column: 11, scope: !32)
!44 = distinct !{!44, !28, !45}
!45 = !DILocation(line: 37, column: 5, scope: !12)
!46 = !DILocation(line: 39, column: 12, scope: !12)
!47 = !DILocation(line: 39, column: 24, scope: !12)
!48 = !DILocation(line: 39, column: 21, scope: !12)
!49 = !DILocation(line: 39, column: 5, scope: !12)
!50 = !DILocation(line: 40, column: 1, scope: !12)
!51 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !52, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!52 = !DISubroutineType(types: !53)
!53 = !{!7, !7, !54}
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 64)
!56 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!57 = !DILocalVariable(name: "argc", arg: 1, scope: !51, file: !6, line: 42, type: !7)
!58 = !DILocation(line: 42, column: 14, scope: !51)
!59 = !DILocalVariable(name: "argv", arg: 2, scope: !51, file: !6, line: 42, type: !54)
!60 = !DILocation(line: 42, column: 26, scope: !51)
!61 = !DILocation(line: 43, column: 9, scope: !62)
!62 = distinct !DILexicalBlock(scope: !51, file: !6, line: 43, column: 9)
!63 = !DILocation(line: 43, column: 14, scope: !62)
!64 = !DILocation(line: 43, column: 9, scope: !51)
!65 = !DILocation(line: 44, column: 9, scope: !66)
!66 = distinct !DILexicalBlock(scope: !62, file: !6, line: 43, column: 20)
!67 = !DILocalVariable(name: "palindromic_count", scope: !51, file: !6, line: 47, type: !7)
!68 = !DILocation(line: 47, column: 9, scope: !51)
!69 = !DILocalVariable(name: "i", scope: !70, file: !6, line: 49, type: !7)
!70 = distinct !DILexicalBlock(scope: !51, file: !6, line: 49, column: 5)
!71 = !DILocation(line: 49, column: 14, scope: !70)
!72 = !DILocation(line: 49, column: 10, scope: !70)
!73 = !DILocation(line: 49, column: 21, scope: !74)
!74 = distinct !DILexicalBlock(scope: !70, file: !6, line: 49, column: 5)
!75 = !DILocation(line: 49, column: 25, scope: !74)
!76 = !DILocation(line: 49, column: 23, scope: !74)
!77 = !DILocation(line: 49, column: 5, scope: !70)
!78 = !DILocalVariable(name: "value", scope: !79, file: !6, line: 50, type: !7)
!79 = distinct !DILexicalBlock(scope: !74, file: !6, line: 49, column: 36)
!80 = !DILocation(line: 50, column: 13, scope: !79)
!81 = !DILocation(line: 50, column: 26, scope: !79)
!82 = !DILocation(line: 50, column: 31, scope: !79)
!83 = !DILocation(line: 50, column: 21, scope: !79)
!84 = !DILocation(line: 51, column: 28, scope: !85)
!85 = distinct !DILexicalBlock(scope: !79, file: !6, line: 51, column: 13)
!86 = !DILocation(line: 51, column: 13, scope: !85)
!87 = !DILocation(line: 51, column: 13, scope: !79)
!88 = !DILocation(line: 52, column: 30, scope: !89)
!89 = distinct !DILexicalBlock(scope: !85, file: !6, line: 51, column: 36)
!90 = !DILocation(line: 53, column: 9, scope: !89)
!91 = !DILocation(line: 54, column: 5, scope: !79)
!92 = !DILocation(line: 49, column: 31, scope: !74)
!93 = !DILocation(line: 49, column: 5, scope: !74)
!94 = distinct !{!94, !77, !95}
!95 = !DILocation(line: 54, column: 5, scope: !70)
!96 = !DILocation(line: 56, column: 14, scope: !51)
!97 = !DILocation(line: 56, column: 12, scope: !51)
!98 = !DILocation(line: 58, column: 5, scope: !51)
!99 = !DILocation(line: 60, column: 5, scope: !51)
!100 = !DILocation(line: 61, column: 1, scope: !51)

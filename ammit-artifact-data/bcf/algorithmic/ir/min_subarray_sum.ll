; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/min_subarray_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/min_subarray_sum.c"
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
  %current_min = alloca i32, align 4
  %global_min = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %current_min, metadata !28, metadata !DIExpression()), !dbg !29
  %1 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidx = getelementptr inbounds i8*, i8** %1, i64 1, !dbg !30
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !30
  %call = call i32 @atoi(i8* %2), !dbg !31
  store i32 %call, i32* %current_min, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %global_min, metadata !32, metadata !DIExpression()), !dbg !33
  %3 = load i32, i32* %current_min, align 4, !dbg !34
  store i32 %3, i32* %global_min, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  store i32 2, i32* %i, align 4, !dbg !37
  br label %for.cond, !dbg !38

for.cond:                                         ; preds = %for.inc, %if.end
  %4 = load i32, i32* %i, align 4, !dbg !39
  %5 = load i32, i32* %argc.addr, align 4, !dbg !41
  %cmp1 = icmp slt i32 %4, %5, !dbg !42
  br i1 %cmp1, label %for.body, label %for.end, !dbg !43

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !44, metadata !DIExpression()), !dbg !46
  %6 = load i8**, i8*** %argv.addr, align 8, !dbg !47
  %7 = load i32, i32* %i, align 4, !dbg !48
  %idxprom = sext i32 %7 to i64, !dbg !47
  %arrayidx2 = getelementptr inbounds i8*, i8** %6, i64 %idxprom, !dbg !47
  %8 = load i8*, i8** %arrayidx2, align 8, !dbg !47
  %call3 = call i32 @atoi(i8* %8), !dbg !49
  store i32 %call3, i32* %value, align 4, !dbg !46
  %9 = load i32, i32* %current_min, align 4, !dbg !50
  %10 = load i32, i32* %value, align 4, !dbg !52
  %add = add nsw i32 %9, %10, !dbg !53
  %11 = load i32, i32* %value, align 4, !dbg !54
  %cmp4 = icmp slt i32 %add, %11, !dbg !55
  br i1 %cmp4, label %if.then5, label %if.else, !dbg !56

if.then5:                                         ; preds = %for.body
  %12 = load i32, i32* %current_min, align 4, !dbg !57
  %13 = load i32, i32* %value, align 4, !dbg !59
  %add6 = add nsw i32 %12, %13, !dbg !60
  store i32 %add6, i32* %current_min, align 4, !dbg !61
  br label %if.end7, !dbg !62

if.else:                                          ; preds = %for.body
  %14 = load i32, i32* %value, align 4, !dbg !63
  store i32 %14, i32* %current_min, align 4, !dbg !65
  br label %if.end7

if.end7:                                          ; preds = %if.else, %if.then5
  %15 = load i32, i32* @x
  %16 = load i32, i32* @y
  %17 = sub i32 %15, 1
  %18 = mul i32 %15, %17
  %19 = urem i32 %18, 2
  %20 = icmp eq i32 %19, 0
  %21 = icmp slt i32 %16, 10
  %22 = or i1 %20, %21
  br i1 %22, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end7, %originalBBalteredBB
  %23 = load i32, i32* %current_min, align 4, !dbg !66
  %24 = load i32, i32* %global_min, align 4, !dbg !68
  %cmp8 = icmp slt i32 %23, %24, !dbg !69
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp8, label %if.then9, label %if.end10, !dbg !70

if.then9:                                         ; preds = %originalBBpart2
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %if.then9, %originalBB12alteredBB
  %41 = load i32, i32* %current_min, align 4, !dbg !71
  store i32 %41, i32* %global_min, align 4, !dbg !73
  %42 = load i32, i32* @x
  %43 = load i32, i32* @y
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBBpart214, label %originalBB12alteredBB

originalBBpart214:                                ; preds = %originalBB12
  br label %if.end10, !dbg !74

if.end10:                                         ; preds = %originalBBpart214, %originalBBpart2
  br label %for.inc, !dbg !75

for.inc:                                          ; preds = %if.end10
  %50 = load i32, i32* %i, align 4, !dbg !76
  %inc = add nsw i32 %50, 1, !dbg !76
  store i32 %inc, i32* %i, align 4, !dbg !76
  br label %for.cond, !dbg !77, !llvm.loop !78

for.end:                                          ; preds = %for.cond
  %51 = load i32, i32* %global_min, align 4, !dbg !80
  store i32 %51, i32* @result, align 4, !dbg !81
  %call11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !82
  store i32 0, i32* %retval, align 4, !dbg !83
  br label %return, !dbg !83

return:                                           ; preds = %for.end, %if.then
  %52 = load i32, i32* %retval, align 4, !dbg !84
  ret i32 %52, !dbg !84

originalBBalteredBB:                              ; preds = %originalBB, %if.end7
  %53 = load i32, i32* %current_min, align 4, !dbg !66
  %54 = load i32, i32* %global_min, align 4, !dbg !68
  %cmp8alteredBB = icmp slt i32 %53, %54, !dbg !69
  br label %originalBB

originalBB12alteredBB:                            ; preds = %originalBB12, %if.then9
  %55 = load i32, i32* %current_min, align 4, !dbg !71
  store i32 %55, i32* %global_min, align 4, !dbg !73
  br label %originalBB12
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/min_subarray_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/min_subarray_sum.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "current_min", scope: !12, file: !6, line: 30, type: !7)
!29 = !DILocation(line: 30, column: 9, scope: !12)
!30 = !DILocation(line: 30, column: 28, scope: !12)
!31 = !DILocation(line: 30, column: 23, scope: !12)
!32 = !DILocalVariable(name: "global_min", scope: !12, file: !6, line: 31, type: !7)
!33 = !DILocation(line: 31, column: 9, scope: !12)
!34 = !DILocation(line: 31, column: 22, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 33, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!37 = !DILocation(line: 33, column: 14, scope: !36)
!38 = !DILocation(line: 33, column: 10, scope: !36)
!39 = !DILocation(line: 33, column: 21, scope: !40)
!40 = distinct !DILexicalBlock(scope: !36, file: !6, line: 33, column: 5)
!41 = !DILocation(line: 33, column: 25, scope: !40)
!42 = !DILocation(line: 33, column: 23, scope: !40)
!43 = !DILocation(line: 33, column: 5, scope: !36)
!44 = !DILocalVariable(name: "value", scope: !45, file: !6, line: 34, type: !7)
!45 = distinct !DILexicalBlock(scope: !40, file: !6, line: 33, column: 36)
!46 = !DILocation(line: 34, column: 13, scope: !45)
!47 = !DILocation(line: 34, column: 26, scope: !45)
!48 = !DILocation(line: 34, column: 31, scope: !45)
!49 = !DILocation(line: 34, column: 21, scope: !45)
!50 = !DILocation(line: 35, column: 13, scope: !51)
!51 = distinct !DILexicalBlock(scope: !45, file: !6, line: 35, column: 13)
!52 = !DILocation(line: 35, column: 27, scope: !51)
!53 = !DILocation(line: 35, column: 25, scope: !51)
!54 = !DILocation(line: 35, column: 35, scope: !51)
!55 = !DILocation(line: 35, column: 33, scope: !51)
!56 = !DILocation(line: 35, column: 13, scope: !45)
!57 = !DILocation(line: 36, column: 27, scope: !58)
!58 = distinct !DILexicalBlock(scope: !51, file: !6, line: 35, column: 42)
!59 = !DILocation(line: 36, column: 41, scope: !58)
!60 = !DILocation(line: 36, column: 39, scope: !58)
!61 = !DILocation(line: 36, column: 25, scope: !58)
!62 = !DILocation(line: 37, column: 9, scope: !58)
!63 = !DILocation(line: 38, column: 27, scope: !64)
!64 = distinct !DILexicalBlock(scope: !51, file: !6, line: 37, column: 16)
!65 = !DILocation(line: 38, column: 25, scope: !64)
!66 = !DILocation(line: 40, column: 13, scope: !67)
!67 = distinct !DILexicalBlock(scope: !45, file: !6, line: 40, column: 13)
!68 = !DILocation(line: 40, column: 27, scope: !67)
!69 = !DILocation(line: 40, column: 25, scope: !67)
!70 = !DILocation(line: 40, column: 13, scope: !45)
!71 = !DILocation(line: 41, column: 26, scope: !72)
!72 = distinct !DILexicalBlock(scope: !67, file: !6, line: 40, column: 39)
!73 = !DILocation(line: 41, column: 24, scope: !72)
!74 = !DILocation(line: 42, column: 9, scope: !72)
!75 = !DILocation(line: 43, column: 5, scope: !45)
!76 = !DILocation(line: 33, column: 31, scope: !40)
!77 = !DILocation(line: 33, column: 5, scope: !40)
!78 = distinct !{!78, !43, !79}
!79 = !DILocation(line: 43, column: 5, scope: !36)
!80 = !DILocation(line: 46, column: 14, scope: !12)
!81 = !DILocation(line: 46, column: 12, scope: !12)
!82 = !DILocation(line: 48, column: 5, scope: !12)
!83 = !DILocation(line: 50, column: 5, scope: !12)
!84 = !DILocation(line: 51, column: 1, scope: !12)

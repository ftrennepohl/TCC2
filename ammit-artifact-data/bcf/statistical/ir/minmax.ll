; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/minmax.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/minmax.c"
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
  %min = alloca i32, align 4
  %max = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %min, metadata !28, metadata !DIExpression()), !dbg !29
  %17 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidx = getelementptr inbounds i8*, i8** %17, i64 1, !dbg !30
  %18 = load i8*, i8** %arrayidx, align 8, !dbg !30
  %call = call i32 @atoi(i8* %18), !dbg !31
  store i32 %call, i32* %min, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %max, metadata !32, metadata !DIExpression()), !dbg !33
  %19 = load i32, i32* %min, align 4, !dbg !34
  store i32 %19, i32* %max, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  store i32 2, i32* %i, align 4, !dbg !37
  br label %for.cond, !dbg !38

for.cond:                                         ; preds = %for.inc, %if.end
  %20 = load i32, i32* %i, align 4, !dbg !39
  %21 = load i32, i32* %argc.addr, align 4, !dbg !41
  %cmp1 = icmp slt i32 %20, %21, !dbg !42
  br i1 %cmp1, label %for.body, label %for.end, !dbg !43

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !44, metadata !DIExpression()), !dbg !46
  %22 = load i8**, i8*** %argv.addr, align 8, !dbg !47
  %23 = load i32, i32* %i, align 4, !dbg !48
  %idxprom = sext i32 %23 to i64, !dbg !47
  %arrayidx2 = getelementptr inbounds i8*, i8** %22, i64 %idxprom, !dbg !47
  %24 = load i8*, i8** %arrayidx2, align 8, !dbg !47
  %call3 = call i32 @atoi(i8* %24), !dbg !49
  store i32 %call3, i32* %value, align 4, !dbg !46
  %25 = load i32, i32* %value, align 4, !dbg !50
  %26 = load i32, i32* %min, align 4, !dbg !52
  %cmp4 = icmp slt i32 %25, %26, !dbg !53
  br i1 %cmp4, label %if.then5, label %if.else, !dbg !54

if.then5:                                         ; preds = %for.body
  %27 = load i32, i32* @x
  %28 = load i32, i32* @y
  %29 = sub i32 %27, 1
  %30 = mul i32 %27, %29
  %31 = urem i32 %30, 2
  %32 = icmp eq i32 %31, 0
  %33 = icmp slt i32 %28, 10
  %34 = or i1 %32, %33
  br i1 %34, label %originalBB11, label %originalBB11alteredBB

originalBB11:                                     ; preds = %if.then5, %originalBB11alteredBB
  %35 = load i32, i32* %value, align 4, !dbg !55
  store i32 %35, i32* %min, align 4, !dbg !57
  %36 = load i32, i32* @x
  %37 = load i32, i32* @y
  %38 = sub i32 %36, 1
  %39 = mul i32 %36, %38
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %37, 10
  %43 = or i1 %41, %42
  br i1 %43, label %originalBBpart213, label %originalBB11alteredBB

originalBBpart213:                                ; preds = %originalBB11
  br label %if.end9, !dbg !58

if.else:                                          ; preds = %for.body
  %44 = load i32, i32* %value, align 4, !dbg !59
  %45 = load i32, i32* %max, align 4, !dbg !61
  %cmp6 = icmp sgt i32 %44, %45, !dbg !62
  br i1 %cmp6, label %if.then7, label %if.end8, !dbg !63

if.then7:                                         ; preds = %if.else
  %46 = load i32, i32* %value, align 4, !dbg !64
  store i32 %46, i32* %max, align 4, !dbg !66
  br label %if.end8, !dbg !67

if.end8:                                          ; preds = %if.then7, %if.else
  br label %if.end9

if.end9:                                          ; preds = %if.end8, %originalBBpart213
  %47 = load i32, i32* @x
  %48 = load i32, i32* @y
  %49 = sub i32 %47, 1
  %50 = mul i32 %47, %49
  %51 = urem i32 %50, 2
  %52 = icmp eq i32 %51, 0
  %53 = icmp slt i32 %48, 10
  %54 = or i1 %52, %53
  br i1 %54, label %originalBB15, label %originalBB15alteredBB

originalBB15:                                     ; preds = %if.end9, %originalBB15alteredBB
  %55 = load i32, i32* @x
  %56 = load i32, i32* @y
  %57 = sub i32 %55, 1
  %58 = mul i32 %55, %57
  %59 = urem i32 %58, 2
  %60 = icmp eq i32 %59, 0
  %61 = icmp slt i32 %56, 10
  %62 = or i1 %60, %61
  br i1 %62, label %originalBBpart217, label %originalBB15alteredBB

originalBBpart217:                                ; preds = %originalBB15
  br label %for.inc, !dbg !68

for.inc:                                          ; preds = %originalBBpart217
  %63 = load i32, i32* %i, align 4, !dbg !69
  %inc = add nsw i32 %63, 1, !dbg !69
  store i32 %inc, i32* %i, align 4, !dbg !69
  br label %for.cond, !dbg !70, !llvm.loop !71

for.end:                                          ; preds = %for.cond
  %64 = load i32, i32* %max, align 4, !dbg !73
  %shl = shl i32 %64, 16, !dbg !74
  %65 = load i32, i32* %min, align 4, !dbg !75
  %and = and i32 %65, 65535, !dbg !76
  %or = or i32 %shl, %and, !dbg !77
  store i32 %or, i32* @result, align 4, !dbg !78
  %call10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !79
  store i32 0, i32* %retval, align 4, !dbg !80
  br label %return, !dbg !80

return:                                           ; preds = %for.end, %if.then
  %66 = load i32, i32* %retval, align 4, !dbg !81
  ret i32 %66, !dbg !81

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %minalteredBB = alloca i32, align 4
  %maxalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !82, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !88, metadata !DIExpression()), !dbg !21
  %67 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %67, 1, !dbg !24
  br label %originalBB

originalBB11alteredBB:                            ; preds = %originalBB11, %if.then5
  %68 = load i32, i32* %value, align 4, !dbg !55
  store i32 %68, i32* %min, align 4, !dbg !57
  br label %originalBB11

originalBB15alteredBB:                            ; preds = %originalBB15, %if.end9
  br label %originalBB15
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/minmax.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/minmax.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 23, type: !7)
!19 = !DILocation(line: 23, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 23, type: !15)
!21 = !DILocation(line: 23, column: 26, scope: !12)
!22 = !DILocation(line: 24, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 24, column: 9)
!24 = !DILocation(line: 24, column: 14, scope: !23)
!25 = !DILocation(line: 24, column: 9, scope: !12)
!26 = !DILocation(line: 25, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 24, column: 20)
!28 = !DILocalVariable(name: "min", scope: !12, file: !6, line: 28, type: !7)
!29 = !DILocation(line: 28, column: 9, scope: !12)
!30 = !DILocation(line: 28, column: 20, scope: !12)
!31 = !DILocation(line: 28, column: 15, scope: !12)
!32 = !DILocalVariable(name: "max", scope: !12, file: !6, line: 29, type: !7)
!33 = !DILocation(line: 29, column: 9, scope: !12)
!34 = !DILocation(line: 29, column: 15, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 31, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 5)
!37 = !DILocation(line: 31, column: 14, scope: !36)
!38 = !DILocation(line: 31, column: 10, scope: !36)
!39 = !DILocation(line: 31, column: 21, scope: !40)
!40 = distinct !DILexicalBlock(scope: !36, file: !6, line: 31, column: 5)
!41 = !DILocation(line: 31, column: 25, scope: !40)
!42 = !DILocation(line: 31, column: 23, scope: !40)
!43 = !DILocation(line: 31, column: 5, scope: !36)
!44 = !DILocalVariable(name: "value", scope: !45, file: !6, line: 32, type: !7)
!45 = distinct !DILexicalBlock(scope: !40, file: !6, line: 31, column: 36)
!46 = !DILocation(line: 32, column: 13, scope: !45)
!47 = !DILocation(line: 32, column: 26, scope: !45)
!48 = !DILocation(line: 32, column: 31, scope: !45)
!49 = !DILocation(line: 32, column: 21, scope: !45)
!50 = !DILocation(line: 33, column: 13, scope: !51)
!51 = distinct !DILexicalBlock(scope: !45, file: !6, line: 33, column: 13)
!52 = !DILocation(line: 33, column: 21, scope: !51)
!53 = !DILocation(line: 33, column: 19, scope: !51)
!54 = !DILocation(line: 33, column: 13, scope: !45)
!55 = !DILocation(line: 34, column: 19, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !6, line: 33, column: 26)
!57 = !DILocation(line: 34, column: 17, scope: !56)
!58 = !DILocation(line: 35, column: 9, scope: !56)
!59 = !DILocation(line: 35, column: 20, scope: !60)
!60 = distinct !DILexicalBlock(scope: !51, file: !6, line: 35, column: 20)
!61 = !DILocation(line: 35, column: 28, scope: !60)
!62 = !DILocation(line: 35, column: 26, scope: !60)
!63 = !DILocation(line: 35, column: 20, scope: !51)
!64 = !DILocation(line: 36, column: 19, scope: !65)
!65 = distinct !DILexicalBlock(scope: !60, file: !6, line: 35, column: 33)
!66 = !DILocation(line: 36, column: 17, scope: !65)
!67 = !DILocation(line: 37, column: 9, scope: !65)
!68 = !DILocation(line: 38, column: 5, scope: !45)
!69 = !DILocation(line: 31, column: 31, scope: !40)
!70 = !DILocation(line: 31, column: 5, scope: !40)
!71 = distinct !{!71, !43, !72}
!72 = !DILocation(line: 38, column: 5, scope: !36)
!73 = !DILocation(line: 41, column: 15, scope: !12)
!74 = !DILocation(line: 41, column: 19, scope: !12)
!75 = !DILocation(line: 41, column: 29, scope: !12)
!76 = !DILocation(line: 41, column: 33, scope: !12)
!77 = !DILocation(line: 41, column: 26, scope: !12)
!78 = !DILocation(line: 41, column: 12, scope: !12)
!79 = !DILocation(line: 43, column: 5, scope: !12)
!80 = !DILocation(line: 45, column: 5, scope: !12)
!81 = !DILocation(line: 46, column: 1, scope: !12)
!82 = !DILocalVariable(name: "argc", arg: 1, scope: !83, file: !6, line: 23, type: !7)
!83 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !84, retainedNodes: !4)
!84 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !85, splitDebugInlining: false, nameTableKind: None)
!85 = !{!86}
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(name: "result", scope: !84, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!88 = !DILocalVariable(name: "argv", arg: 2, scope: !83, file: !6, line: 23, type: !15)

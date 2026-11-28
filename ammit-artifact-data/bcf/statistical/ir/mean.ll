; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/mean.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/mean.c"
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
  %sum = alloca i32, align 4
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %arg = alloca i8*, align 8
  %value = alloca i32, align 4
  %mean = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !28, metadata !DIExpression()), !dbg !29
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
  store i32 0, i32* %sum, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %count, metadata !30, metadata !DIExpression()), !dbg !31
  store i32 0, i32* %count, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32* %i, metadata !32, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %i, align 4, !dbg !34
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
  br label %for.cond, !dbg !35

for.cond:                                         ; preds = %for.inc, %originalBBpart2
  %17 = load i32, i32* %i, align 4, !dbg !36
  %18 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp1 = icmp slt i32 %17, %18, !dbg !39
  br i1 %cmp1, label %for.body, label %for.end, !dbg !40

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i8** %arg, metadata !41, metadata !DIExpression()), !dbg !45
  %19 = load i32, i32* @x
  %20 = load i32, i32* @y
  %21 = sub i32 %19, 1
  %22 = mul i32 %19, %21
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %20, 10
  %26 = or i1 %24, %25
  br i1 %26, label %originalBB7, label %originalBB7alteredBB

originalBB7:                                      ; preds = %for.body, %originalBB7alteredBB
  %27 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %28 = load i32, i32* %i, align 4, !dbg !47
  %idxprom = sext i32 %28 to i64, !dbg !46
  %arrayidx = getelementptr inbounds i8*, i8** %27, i64 %idxprom, !dbg !46
  %29 = load i8*, i8** %arrayidx, align 8, !dbg !46
  store i8* %29, i8** %arg, align 8, !dbg !45
  call void @llvm.dbg.declare(metadata i32* %value, metadata !48, metadata !DIExpression()), !dbg !49
  %30 = load i8*, i8** %arg, align 8, !dbg !50
  %call = call i32 @atoi(i8* %30), !dbg !51
  store i32 %call, i32* %value, align 4, !dbg !49
  %31 = load i32, i32* %value, align 4, !dbg !52
  %32 = load i32, i32* %sum, align 4, !dbg !53
  %add = add nsw i32 %32, %31, !dbg !53
  store i32 %add, i32* %sum, align 4, !dbg !53
  %33 = load i32, i32* %count, align 4, !dbg !54
  %inc = add nsw i32 %33, 1, !dbg !54
  store i32 %inc, i32* %count, align 4, !dbg !54
  %34 = load i32, i32* @x
  %35 = load i32, i32* @y
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart216, label %originalBB7alteredBB

originalBBpart216:                                ; preds = %originalBB7
  br label %for.inc, !dbg !55

for.inc:                                          ; preds = %originalBBpart216
  %42 = load i32, i32* %i, align 4, !dbg !56
  %inc2 = add nsw i32 %42, 1, !dbg !56
  store i32 %inc2, i32* %i, align 4, !dbg !56
  br label %for.cond, !dbg !57, !llvm.loop !58

for.end:                                          ; preds = %for.cond
  %43 = load i32, i32* %count, align 4, !dbg !60
  %cmp3 = icmp eq i32 %43, 0, !dbg !62
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !63

if.then4:                                         ; preds = %for.end
  store i32 1, i32* %retval, align 4, !dbg !64
  br label %return, !dbg !64

if.end5:                                          ; preds = %for.end
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !66, metadata !DIExpression()), !dbg !67
  %44 = load i32, i32* %sum, align 4, !dbg !68
  %45 = load i32, i32* %count, align 4, !dbg !69
  %div = sdiv i32 %44, %45, !dbg !70
  store i32 %div, i32* %mean, align 4, !dbg !67
  %46 = load i32, i32* %mean, align 4, !dbg !71
  store i32 %46, i32* @result, align 4, !dbg !72
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !73
  store i32 0, i32* %retval, align 4, !dbg !74
  br label %return, !dbg !74

return:                                           ; preds = %if.end5, %if.then4, %if.then
  %47 = load i32, i32* %retval, align 4, !dbg !75
  ret i32 %47, !dbg !75

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  store i32 0, i32* %sum, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !76, metadata !DIExpression()), !dbg !31
  store i32 0, i32* %count, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !82, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %i, align 4, !dbg !34
  br label %originalBB

originalBB7alteredBB:                             ; preds = %originalBB7, %for.body
  %48 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %49 = load i32, i32* %i, align 4, !dbg !47
  %idxpromalteredBB = sext i32 %49 to i64, !dbg !46
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %48, i64 %idxpromalteredBB, !dbg !46
  %50 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !46
  store i8* %50, i8** %arg, align 8, !dbg !45
  call void @llvm.dbg.declare(metadata !4, metadata !84, metadata !DIExpression()), !dbg !49
  %51 = load i8*, i8** %arg, align 8, !dbg !50
  %callalteredBB = call i32 @atoi(i8* %51), !dbg !51
  store i32 %callalteredBB, i32* %value, align 4, !dbg !49
  %52 = load i32, i32* %value, align 4, !dbg !52
  %53 = load i32, i32* %sum, align 4, !dbg !53
  %_ = sub i32 %53, %52
  %gen = mul i32 %_, %52
  %addalteredBB = add nsw i32 %53, %52, !dbg !53
  store i32 %addalteredBB, i32* %sum, align 4, !dbg !53
  %54 = load i32, i32* %count, align 4, !dbg !54
  %_8 = sub i32 %54, 1
  %gen9 = mul i32 %_8, 1
  %_10 = shl i32 %54, 1
  %_11 = sub i32 0, %54
  %gen12 = add i32 %_11, 1
  %_13 = sub i32 %54, 1
  %gen14 = mul i32 %_13, 1
  %incalteredBB = add nsw i32 %54, 1, !dbg !54
  store i32 %incalteredBB, i32* %count, align 4, !dbg !54
  br label %originalBB7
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/mean.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/mean.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 26, type: !7)
!29 = !DILocation(line: 26, column: 9, scope: !12)
!30 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 27, type: !7)
!31 = !DILocation(line: 27, column: 9, scope: !12)
!32 = !DILocalVariable(name: "i", scope: !33, file: !6, line: 29, type: !7)
!33 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 5)
!34 = !DILocation(line: 29, column: 14, scope: !33)
!35 = !DILocation(line: 29, column: 10, scope: !33)
!36 = !DILocation(line: 29, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 29, column: 5)
!38 = !DILocation(line: 29, column: 25, scope: !37)
!39 = !DILocation(line: 29, column: 23, scope: !37)
!40 = !DILocation(line: 29, column: 5, scope: !33)
!41 = !DILocalVariable(name: "arg", scope: !42, file: !6, line: 30, type: !43)
!42 = distinct !DILexicalBlock(scope: !37, file: !6, line: 29, column: 36)
!43 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!44 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!45 = !DILocation(line: 30, column: 21, scope: !42)
!46 = !DILocation(line: 30, column: 27, scope: !42)
!47 = !DILocation(line: 30, column: 32, scope: !42)
!48 = !DILocalVariable(name: "value", scope: !42, file: !6, line: 31, type: !7)
!49 = !DILocation(line: 31, column: 13, scope: !42)
!50 = !DILocation(line: 31, column: 26, scope: !42)
!51 = !DILocation(line: 31, column: 21, scope: !42)
!52 = !DILocation(line: 32, column: 16, scope: !42)
!53 = !DILocation(line: 32, column: 13, scope: !42)
!54 = !DILocation(line: 33, column: 14, scope: !42)
!55 = !DILocation(line: 34, column: 5, scope: !42)
!56 = !DILocation(line: 29, column: 31, scope: !37)
!57 = !DILocation(line: 29, column: 5, scope: !37)
!58 = distinct !{!58, !40, !59}
!59 = !DILocation(line: 34, column: 5, scope: !33)
!60 = !DILocation(line: 36, column: 9, scope: !61)
!61 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 9)
!62 = !DILocation(line: 36, column: 15, scope: !61)
!63 = !DILocation(line: 36, column: 9, scope: !12)
!64 = !DILocation(line: 37, column: 9, scope: !65)
!65 = distinct !DILexicalBlock(scope: !61, file: !6, line: 36, column: 21)
!66 = !DILocalVariable(name: "mean", scope: !12, file: !6, line: 40, type: !7)
!67 = !DILocation(line: 40, column: 9, scope: !12)
!68 = !DILocation(line: 40, column: 16, scope: !12)
!69 = !DILocation(line: 40, column: 22, scope: !12)
!70 = !DILocation(line: 40, column: 20, scope: !12)
!71 = !DILocation(line: 43, column: 14, scope: !12)
!72 = !DILocation(line: 43, column: 12, scope: !12)
!73 = !DILocation(line: 45, column: 5, scope: !12)
!74 = !DILocation(line: 47, column: 5, scope: !12)
!75 = !DILocation(line: 48, column: 1, scope: !12)
!76 = !DILocalVariable(name: "count", scope: !77, file: !6, line: 27, type: !7)
!77 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !78, retainedNodes: !4)
!78 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !79, splitDebugInlining: false, nameTableKind: None)
!79 = !{!80}
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(name: "result", scope: !78, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!82 = !DILocalVariable(name: "i", scope: !83, file: !6, line: 29, type: !7)
!83 = distinct !DILexicalBlock(scope: !77, file: !6, line: 29, column: 5)
!84 = !DILocalVariable(name: "value", scope: !85, file: !6, line: 31, type: !7)
!85 = distinct !DILexicalBlock(scope: !86, file: !6, line: 29, column: 36)
!86 = distinct !DILexicalBlock(scope: !87, file: !6, line: 29, column: 5)
!87 = distinct !DILexicalBlock(scope: !88, file: !6, line: 29, column: 5)
!88 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !89, retainedNodes: !4)
!89 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !90, splitDebugInlining: false, nameTableKind: None)
!90 = !{!91}
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(name: "result", scope: !89, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)

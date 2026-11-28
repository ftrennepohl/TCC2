; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %count = alloca i64, align 8
  %i8 = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  %cmp = icmp sle i32 %0, 1, !dbg !26
  br i1 %cmp, label %if.then, label %if.end, !dbg !27

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !28
  br label %return, !dbg !28

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %1 = load i32, i32* %argc.addr, align 4, !dbg !32
  %2 = sub i32 %1, -1348236699
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -1348236699
  %sub = sub nsw i32 %1, 1, !dbg !33
  store i32 %4, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !34, metadata !DIExpression()), !dbg !35
  %5 = load i32, i32* %n, align 4, !dbg !36
  %conv = sext i32 %5 to i64, !dbg !36
  %mul = mul i64 %conv, 4, !dbg !37
  %call = call i8* @malloc(i64 %mul), !dbg !38
  %6 = bitcast i8* %call to i32*, !dbg !39
  store i32* %6, i32** %arr, align 8, !dbg !35
  %7 = load i32*, i32** %arr, align 8, !dbg !40
  %tobool = icmp ne i32* %7, null, !dbg !40
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !42

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !43
  br label %return, !dbg !43

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !45, metadata !DIExpression()), !dbg !47
  store i32 0, i32* %i, align 4, !dbg !47
  br label %for.cond, !dbg !48

for.cond:                                         ; preds = %for.inc, %if.end2
  %8 = load i32, i32* %i, align 4, !dbg !49
  %9 = load i32, i32* %n, align 4, !dbg !51
  %cmp3 = icmp slt i32 %8, %9, !dbg !52
  br i1 %cmp3, label %for.body, label %for.end, !dbg !53

for.body:                                         ; preds = %for.cond
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !54
  %11 = load i32, i32* %i, align 4, !dbg !56
  %12 = sub i32 0, 1
  %13 = sub i32 %11, %12
  %add = add nsw i32 %11, 1, !dbg !57
  %idxprom = sext i32 %13 to i64, !dbg !54
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !54
  %14 = load i8*, i8** %arrayidx, align 8, !dbg !54
  %call5 = call i32 @atoi(i8* %14), !dbg !58
  %15 = load i32*, i32** %arr, align 8, !dbg !59
  %16 = load i32, i32* %i, align 4, !dbg !60
  %idxprom6 = sext i32 %16 to i64, !dbg !59
  %arrayidx7 = getelementptr inbounds i32, i32* %15, i64 %idxprom6, !dbg !59
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !61
  br label %for.inc, !dbg !62

for.inc:                                          ; preds = %for.body
  %17 = load i32, i32* %i, align 4, !dbg !63
  %18 = sub i32 %17, 223765432
  %19 = add i32 %18, 1
  %20 = add i32 %19, 223765432
  %inc = add nsw i32 %17, 1, !dbg !63
  store i32 %20, i32* %i, align 4, !dbg !63
  br label %for.cond, !dbg !64, !llvm.loop !65

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i64* %count, metadata !67, metadata !DIExpression()), !dbg !69
  store i64 0, i64* %count, align 8, !dbg !69
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !70, metadata !DIExpression()), !dbg !72
  store i32 0, i32* %i8, align 4, !dbg !72
  br label %for.cond9, !dbg !73

for.cond9:                                        ; preds = %for.inc30, %for.end
  %21 = load i32, i32* %i8, align 4, !dbg !74
  %22 = load i32, i32* %n, align 4, !dbg !76
  %cmp10 = icmp slt i32 %21, %22, !dbg !77
  br i1 %cmp10, label %for.body12, label %for.end32, !dbg !78

for.body12:                                       ; preds = %for.cond9
  call void @llvm.dbg.declare(metadata i32* %j, metadata !79, metadata !DIExpression()), !dbg !82
  %23 = load i32, i32* %i8, align 4, !dbg !83
  %24 = sub i32 %23, 1549484986
  %25 = add i32 %24, 1
  %26 = add i32 %25, 1549484986
  %add13 = add nsw i32 %23, 1, !dbg !84
  store i32 %26, i32* %j, align 4, !dbg !82
  br label %for.cond14, !dbg !85

for.cond14:                                       ; preds = %for.inc27, %for.body12
  %27 = load i32, i32* %j, align 4, !dbg !86
  %28 = load i32, i32* %n, align 4, !dbg !88
  %cmp15 = icmp slt i32 %27, %28, !dbg !89
  br i1 %cmp15, label %for.body17, label %for.end29, !dbg !90

for.body17:                                       ; preds = %for.cond14
  %29 = load i32*, i32** %arr, align 8, !dbg !91
  %30 = load i32, i32* %i8, align 4, !dbg !94
  %idxprom18 = sext i32 %30 to i64, !dbg !91
  %arrayidx19 = getelementptr inbounds i32, i32* %29, i64 %idxprom18, !dbg !91
  %31 = load i32, i32* %arrayidx19, align 4, !dbg !91
  %32 = load i32*, i32** %arr, align 8, !dbg !95
  %33 = load i32, i32* %j, align 4, !dbg !96
  %idxprom20 = sext i32 %33 to i64, !dbg !95
  %arrayidx21 = getelementptr inbounds i32, i32* %32, i64 %idxprom20, !dbg !95
  %34 = load i32, i32* %arrayidx21, align 4, !dbg !95
  %cmp22 = icmp sgt i32 %31, %34, !dbg !97
  br i1 %cmp22, label %if.then24, label %if.end26, !dbg !98

if.then24:                                        ; preds = %for.body17
  %35 = load i64, i64* %count, align 8, !dbg !99
  %36 = sub i64 0, 1
  %37 = sub i64 %35, %36
  %inc25 = add nsw i64 %35, 1, !dbg !99
  store i64 %37, i64* %count, align 8, !dbg !99
  br label %if.end26, !dbg !101

if.end26:                                         ; preds = %if.then24, %for.body17
  br label %for.inc27, !dbg !102

for.inc27:                                        ; preds = %if.end26
  %38 = load i32, i32* %j, align 4, !dbg !103
  %39 = sub i32 %38, -590413121
  %40 = add i32 %39, 1
  %41 = add i32 %40, -590413121
  %inc28 = add nsw i32 %38, 1, !dbg !103
  store i32 %41, i32* %j, align 4, !dbg !103
  br label %for.cond14, !dbg !104, !llvm.loop !105

for.end29:                                        ; preds = %for.cond14
  br label %for.inc30, !dbg !107

for.inc30:                                        ; preds = %for.end29
  %42 = load i32, i32* %i8, align 4, !dbg !108
  %43 = sub i32 %42, 635056560
  %44 = add i32 %43, 1
  %45 = add i32 %44, 635056560
  %inc31 = add nsw i32 %42, 1, !dbg !108
  store i32 %45, i32* %i8, align 4, !dbg !108
  br label %for.cond9, !dbg !109, !llvm.loop !110

for.end32:                                        ; preds = %for.cond9
  %46 = load i64, i64* %count, align 8, !dbg !112
  %conv33 = trunc i64 %46 to i32, !dbg !113
  store i32 %conv33, i32* @result, align 4, !dbg !114
  %47 = load i32*, i32** %arr, align 8, !dbg !115
  %48 = bitcast i32* %47 to i8*, !dbg !115
  call void @free(i8* %48), !dbg !116
  %call34 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !117
  store i32 0, i32* %retval, align 4, !dbg !118
  br label %return, !dbg !118

return:                                           ; preds = %for.end32, %if.then1, %if.then
  %49 = load i32, i32* %retval, align 4, !dbg !119
  ret i32 %49, !dbg !119
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 27, type: !7)
!21 = !DILocation(line: 27, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 27, type: !17)
!23 = !DILocation(line: 27, column: 26, scope: !14)
!24 = !DILocation(line: 28, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 28, column: 9)
!26 = !DILocation(line: 28, column: 14, scope: !25)
!27 = !DILocation(line: 28, column: 9, scope: !14)
!28 = !DILocation(line: 29, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !25, file: !9, line: 28, column: 20)
!30 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 32, type: !7)
!31 = !DILocation(line: 32, column: 9, scope: !14)
!32 = !DILocation(line: 32, column: 13, scope: !14)
!33 = !DILocation(line: 32, column: 18, scope: !14)
!34 = !DILocalVariable(name: "arr", scope: !14, file: !9, line: 33, type: !6)
!35 = !DILocation(line: 33, column: 10, scope: !14)
!36 = !DILocation(line: 33, column: 30, scope: !14)
!37 = !DILocation(line: 33, column: 32, scope: !14)
!38 = !DILocation(line: 33, column: 23, scope: !14)
!39 = !DILocation(line: 33, column: 16, scope: !14)
!40 = !DILocation(line: 34, column: 10, scope: !41)
!41 = distinct !DILexicalBlock(scope: !14, file: !9, line: 34, column: 9)
!42 = !DILocation(line: 34, column: 9, scope: !14)
!43 = !DILocation(line: 35, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !41, file: !9, line: 34, column: 15)
!45 = !DILocalVariable(name: "i", scope: !46, file: !9, line: 38, type: !7)
!46 = distinct !DILexicalBlock(scope: !14, file: !9, line: 38, column: 5)
!47 = !DILocation(line: 38, column: 14, scope: !46)
!48 = !DILocation(line: 38, column: 10, scope: !46)
!49 = !DILocation(line: 38, column: 21, scope: !50)
!50 = distinct !DILexicalBlock(scope: !46, file: !9, line: 38, column: 5)
!51 = !DILocation(line: 38, column: 25, scope: !50)
!52 = !DILocation(line: 38, column: 23, scope: !50)
!53 = !DILocation(line: 38, column: 5, scope: !46)
!54 = !DILocation(line: 39, column: 23, scope: !55)
!55 = distinct !DILexicalBlock(scope: !50, file: !9, line: 38, column: 33)
!56 = !DILocation(line: 39, column: 28, scope: !55)
!57 = !DILocation(line: 39, column: 30, scope: !55)
!58 = !DILocation(line: 39, column: 18, scope: !55)
!59 = !DILocation(line: 39, column: 9, scope: !55)
!60 = !DILocation(line: 39, column: 13, scope: !55)
!61 = !DILocation(line: 39, column: 16, scope: !55)
!62 = !DILocation(line: 40, column: 5, scope: !55)
!63 = !DILocation(line: 38, column: 28, scope: !50)
!64 = !DILocation(line: 38, column: 5, scope: !50)
!65 = distinct !{!65, !53, !66}
!66 = !DILocation(line: 40, column: 5, scope: !46)
!67 = !DILocalVariable(name: "count", scope: !14, file: !9, line: 42, type: !68)
!68 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!69 = !DILocation(line: 42, column: 10, scope: !14)
!70 = !DILocalVariable(name: "i", scope: !71, file: !9, line: 43, type: !7)
!71 = distinct !DILexicalBlock(scope: !14, file: !9, line: 43, column: 5)
!72 = !DILocation(line: 43, column: 14, scope: !71)
!73 = !DILocation(line: 43, column: 10, scope: !71)
!74 = !DILocation(line: 43, column: 21, scope: !75)
!75 = distinct !DILexicalBlock(scope: !71, file: !9, line: 43, column: 5)
!76 = !DILocation(line: 43, column: 25, scope: !75)
!77 = !DILocation(line: 43, column: 23, scope: !75)
!78 = !DILocation(line: 43, column: 5, scope: !71)
!79 = !DILocalVariable(name: "j", scope: !80, file: !9, line: 44, type: !7)
!80 = distinct !DILexicalBlock(scope: !81, file: !9, line: 44, column: 9)
!81 = distinct !DILexicalBlock(scope: !75, file: !9, line: 43, column: 33)
!82 = !DILocation(line: 44, column: 18, scope: !80)
!83 = !DILocation(line: 44, column: 22, scope: !80)
!84 = !DILocation(line: 44, column: 24, scope: !80)
!85 = !DILocation(line: 44, column: 14, scope: !80)
!86 = !DILocation(line: 44, column: 29, scope: !87)
!87 = distinct !DILexicalBlock(scope: !80, file: !9, line: 44, column: 9)
!88 = !DILocation(line: 44, column: 33, scope: !87)
!89 = !DILocation(line: 44, column: 31, scope: !87)
!90 = !DILocation(line: 44, column: 9, scope: !80)
!91 = !DILocation(line: 45, column: 17, scope: !92)
!92 = distinct !DILexicalBlock(scope: !93, file: !9, line: 45, column: 17)
!93 = distinct !DILexicalBlock(scope: !87, file: !9, line: 44, column: 41)
!94 = !DILocation(line: 45, column: 21, scope: !92)
!95 = !DILocation(line: 45, column: 26, scope: !92)
!96 = !DILocation(line: 45, column: 30, scope: !92)
!97 = !DILocation(line: 45, column: 24, scope: !92)
!98 = !DILocation(line: 45, column: 17, scope: !93)
!99 = !DILocation(line: 46, column: 22, scope: !100)
!100 = distinct !DILexicalBlock(scope: !92, file: !9, line: 45, column: 34)
!101 = !DILocation(line: 47, column: 13, scope: !100)
!102 = !DILocation(line: 48, column: 9, scope: !93)
!103 = !DILocation(line: 44, column: 36, scope: !87)
!104 = !DILocation(line: 44, column: 9, scope: !87)
!105 = distinct !{!105, !90, !106}
!106 = !DILocation(line: 48, column: 9, scope: !80)
!107 = !DILocation(line: 49, column: 5, scope: !81)
!108 = !DILocation(line: 43, column: 28, scope: !75)
!109 = !DILocation(line: 43, column: 5, scope: !75)
!110 = distinct !{!110, !78, !111}
!111 = !DILocation(line: 49, column: 5, scope: !71)
!112 = !DILocation(line: 51, column: 19, scope: !14)
!113 = !DILocation(line: 51, column: 14, scope: !14)
!114 = !DILocation(line: 51, column: 12, scope: !14)
!115 = !DILocation(line: 53, column: 10, scope: !14)
!116 = !DILocation(line: 53, column: 5, scope: !14)
!117 = !DILocation(line: 55, column: 5, scope: !14)
!118 = !DILocation(line: 56, column: 5, scope: !14)
!119 = !DILocation(line: 57, column: 1, scope: !14)

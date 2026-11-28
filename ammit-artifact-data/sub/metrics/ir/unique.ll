; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique.c"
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
  %count = alloca i32, align 4
  %values = alloca i32*, align 8
  %i = alloca i32, align 4
  %unique_count = alloca i32, align 4
  %i8 = alloca i32, align 4
  %is_unique = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %count, metadata !30, metadata !DIExpression()), !dbg !31
  %1 = load i32, i32* %argc.addr, align 4, !dbg !32
  %2 = add i32 %1, -1763038236
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -1763038236
  %sub = sub nsw i32 %1, 1, !dbg !33
  store i32 %4, i32* %count, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %values, metadata !34, metadata !DIExpression()), !dbg !35
  %5 = load i32, i32* %count, align 4, !dbg !36
  %conv = sext i32 %5 to i64, !dbg !36
  %mul = mul i64 %conv, 4, !dbg !37
  %call = call i8* @malloc(i64 %mul), !dbg !38
  %6 = bitcast i8* %call to i32*, !dbg !39
  store i32* %6, i32** %values, align 8, !dbg !35
  %7 = load i32*, i32** %values, align 8, !dbg !40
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
  %9 = load i32, i32* %count, align 4, !dbg !51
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
  %15 = load i32*, i32** %values, align 8, !dbg !59
  %16 = load i32, i32* %i, align 4, !dbg !60
  %idxprom6 = sext i32 %16 to i64, !dbg !59
  %arrayidx7 = getelementptr inbounds i32, i32* %15, i64 %idxprom6, !dbg !59
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !61
  br label %for.inc, !dbg !62

for.inc:                                          ; preds = %for.body
  %17 = load i32, i32* %i, align 4, !dbg !63
  %18 = sub i32 0, 1
  %19 = sub i32 %17, %18
  %inc = add nsw i32 %17, 1, !dbg !63
  store i32 %19, i32* %i, align 4, !dbg !63
  br label %for.cond, !dbg !64, !llvm.loop !65

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %unique_count, metadata !67, metadata !DIExpression()), !dbg !68
  store i32 0, i32* %unique_count, align 4, !dbg !68
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !69, metadata !DIExpression()), !dbg !71
  store i32 0, i32* %i8, align 4, !dbg !71
  br label %for.cond9, !dbg !72

for.cond9:                                        ; preds = %for.inc32, %for.end
  %20 = load i32, i32* %i8, align 4, !dbg !73
  %21 = load i32, i32* %count, align 4, !dbg !75
  %cmp10 = icmp slt i32 %20, %21, !dbg !76
  br i1 %cmp10, label %for.body12, label %for.end34, !dbg !77

for.body12:                                       ; preds = %for.cond9
  call void @llvm.dbg.declare(metadata i32* %is_unique, metadata !78, metadata !DIExpression()), !dbg !80
  store i32 1, i32* %is_unique, align 4, !dbg !80
  call void @llvm.dbg.declare(metadata i32* %j, metadata !81, metadata !DIExpression()), !dbg !83
  store i32 0, i32* %j, align 4, !dbg !83
  br label %for.cond13, !dbg !84

for.cond13:                                       ; preds = %for.inc25, %for.body12
  %22 = load i32, i32* %j, align 4, !dbg !85
  %23 = load i32, i32* %i8, align 4, !dbg !87
  %cmp14 = icmp slt i32 %22, %23, !dbg !88
  br i1 %cmp14, label %for.body16, label %for.end27, !dbg !89

for.body16:                                       ; preds = %for.cond13
  %24 = load i32*, i32** %values, align 8, !dbg !90
  %25 = load i32, i32* %i8, align 4, !dbg !93
  %idxprom17 = sext i32 %25 to i64, !dbg !90
  %arrayidx18 = getelementptr inbounds i32, i32* %24, i64 %idxprom17, !dbg !90
  %26 = load i32, i32* %arrayidx18, align 4, !dbg !90
  %27 = load i32*, i32** %values, align 8, !dbg !94
  %28 = load i32, i32* %j, align 4, !dbg !95
  %idxprom19 = sext i32 %28 to i64, !dbg !94
  %arrayidx20 = getelementptr inbounds i32, i32* %27, i64 %idxprom19, !dbg !94
  %29 = load i32, i32* %arrayidx20, align 4, !dbg !94
  %cmp21 = icmp eq i32 %26, %29, !dbg !96
  br i1 %cmp21, label %if.then23, label %if.end24, !dbg !97

if.then23:                                        ; preds = %for.body16
  store i32 0, i32* %is_unique, align 4, !dbg !98
  br label %for.end27, !dbg !100

if.end24:                                         ; preds = %for.body16
  br label %for.inc25, !dbg !101

for.inc25:                                        ; preds = %if.end24
  %30 = load i32, i32* %j, align 4, !dbg !102
  %31 = sub i32 %30, -632873930
  %32 = add i32 %31, 1
  %33 = add i32 %32, -632873930
  %inc26 = add nsw i32 %30, 1, !dbg !102
  store i32 %33, i32* %j, align 4, !dbg !102
  br label %for.cond13, !dbg !103, !llvm.loop !104

for.end27:                                        ; preds = %if.then23, %for.cond13
  %34 = load i32, i32* %is_unique, align 4, !dbg !106
  %tobool28 = icmp ne i32 %34, 0, !dbg !106
  br i1 %tobool28, label %if.then29, label %if.end31, !dbg !108

if.then29:                                        ; preds = %for.end27
  %35 = load i32, i32* %unique_count, align 4, !dbg !109
  %36 = sub i32 0, %35
  %37 = sub i32 0, 1
  %38 = add i32 %36, %37
  %39 = sub i32 0, %38
  %inc30 = add nsw i32 %35, 1, !dbg !109
  store i32 %39, i32* %unique_count, align 4, !dbg !109
  br label %if.end31, !dbg !111

if.end31:                                         ; preds = %if.then29, %for.end27
  br label %for.inc32, !dbg !112

for.inc32:                                        ; preds = %if.end31
  %40 = load i32, i32* %i8, align 4, !dbg !113
  %41 = add i32 %40, 537786657
  %42 = add i32 %41, 1
  %43 = sub i32 %42, 537786657
  %inc33 = add nsw i32 %40, 1, !dbg !113
  store i32 %43, i32* %i8, align 4, !dbg !113
  br label %for.cond9, !dbg !114, !llvm.loop !115

for.end34:                                        ; preds = %for.cond9
  %44 = load i32, i32* %unique_count, align 4, !dbg !117
  store i32 %44, i32* @result, align 4, !dbg !118
  %45 = load i32*, i32** %values, align 8, !dbg !119
  %46 = bitcast i32* %45 to i8*, !dbg !119
  call void @free(i8* %46), !dbg !120
  %call35 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !121
  store i32 0, i32* %retval, align 4, !dbg !122
  br label %return, !dbg !122

return:                                           ; preds = %for.end34, %if.then1, %if.then
  %47 = load i32, i32* %retval, align 4, !dbg !123
  ret i32 %47, !dbg !123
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/unique.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/unique.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 24, type: !7)
!21 = !DILocation(line: 24, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 24, type: !17)
!23 = !DILocation(line: 24, column: 26, scope: !14)
!24 = !DILocation(line: 25, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 25, column: 9)
!26 = !DILocation(line: 25, column: 14, scope: !25)
!27 = !DILocation(line: 25, column: 9, scope: !14)
!28 = !DILocation(line: 26, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !25, file: !9, line: 25, column: 20)
!30 = !DILocalVariable(name: "count", scope: !14, file: !9, line: 29, type: !7)
!31 = !DILocation(line: 29, column: 9, scope: !14)
!32 = !DILocation(line: 29, column: 17, scope: !14)
!33 = !DILocation(line: 29, column: 22, scope: !14)
!34 = !DILocalVariable(name: "values", scope: !14, file: !9, line: 30, type: !6)
!35 = !DILocation(line: 30, column: 10, scope: !14)
!36 = !DILocation(line: 30, column: 33, scope: !14)
!37 = !DILocation(line: 30, column: 39, scope: !14)
!38 = !DILocation(line: 30, column: 26, scope: !14)
!39 = !DILocation(line: 30, column: 19, scope: !14)
!40 = !DILocation(line: 31, column: 10, scope: !41)
!41 = distinct !DILexicalBlock(scope: !14, file: !9, line: 31, column: 9)
!42 = !DILocation(line: 31, column: 9, scope: !14)
!43 = !DILocation(line: 32, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !41, file: !9, line: 31, column: 18)
!45 = !DILocalVariable(name: "i", scope: !46, file: !9, line: 36, type: !7)
!46 = distinct !DILexicalBlock(scope: !14, file: !9, line: 36, column: 5)
!47 = !DILocation(line: 36, column: 14, scope: !46)
!48 = !DILocation(line: 36, column: 10, scope: !46)
!49 = !DILocation(line: 36, column: 21, scope: !50)
!50 = distinct !DILexicalBlock(scope: !46, file: !9, line: 36, column: 5)
!51 = !DILocation(line: 36, column: 25, scope: !50)
!52 = !DILocation(line: 36, column: 23, scope: !50)
!53 = !DILocation(line: 36, column: 5, scope: !46)
!54 = !DILocation(line: 37, column: 26, scope: !55)
!55 = distinct !DILexicalBlock(scope: !50, file: !9, line: 36, column: 37)
!56 = !DILocation(line: 37, column: 31, scope: !55)
!57 = !DILocation(line: 37, column: 33, scope: !55)
!58 = !DILocation(line: 37, column: 21, scope: !55)
!59 = !DILocation(line: 37, column: 9, scope: !55)
!60 = !DILocation(line: 37, column: 16, scope: !55)
!61 = !DILocation(line: 37, column: 19, scope: !55)
!62 = !DILocation(line: 38, column: 5, scope: !55)
!63 = !DILocation(line: 36, column: 32, scope: !50)
!64 = !DILocation(line: 36, column: 5, scope: !50)
!65 = distinct !{!65, !53, !66}
!66 = !DILocation(line: 38, column: 5, scope: !46)
!67 = !DILocalVariable(name: "unique_count", scope: !14, file: !9, line: 40, type: !7)
!68 = !DILocation(line: 40, column: 9, scope: !14)
!69 = !DILocalVariable(name: "i", scope: !70, file: !9, line: 43, type: !7)
!70 = distinct !DILexicalBlock(scope: !14, file: !9, line: 43, column: 5)
!71 = !DILocation(line: 43, column: 14, scope: !70)
!72 = !DILocation(line: 43, column: 10, scope: !70)
!73 = !DILocation(line: 43, column: 21, scope: !74)
!74 = distinct !DILexicalBlock(scope: !70, file: !9, line: 43, column: 5)
!75 = !DILocation(line: 43, column: 25, scope: !74)
!76 = !DILocation(line: 43, column: 23, scope: !74)
!77 = !DILocation(line: 43, column: 5, scope: !70)
!78 = !DILocalVariable(name: "is_unique", scope: !79, file: !9, line: 44, type: !7)
!79 = distinct !DILexicalBlock(scope: !74, file: !9, line: 43, column: 37)
!80 = !DILocation(line: 44, column: 13, scope: !79)
!81 = !DILocalVariable(name: "j", scope: !82, file: !9, line: 45, type: !7)
!82 = distinct !DILexicalBlock(scope: !79, file: !9, line: 45, column: 9)
!83 = !DILocation(line: 45, column: 18, scope: !82)
!84 = !DILocation(line: 45, column: 14, scope: !82)
!85 = !DILocation(line: 45, column: 25, scope: !86)
!86 = distinct !DILexicalBlock(scope: !82, file: !9, line: 45, column: 9)
!87 = !DILocation(line: 45, column: 29, scope: !86)
!88 = !DILocation(line: 45, column: 27, scope: !86)
!89 = !DILocation(line: 45, column: 9, scope: !82)
!90 = !DILocation(line: 46, column: 17, scope: !91)
!91 = distinct !DILexicalBlock(scope: !92, file: !9, line: 46, column: 17)
!92 = distinct !DILexicalBlock(scope: !86, file: !9, line: 45, column: 37)
!93 = !DILocation(line: 46, column: 24, scope: !91)
!94 = !DILocation(line: 46, column: 30, scope: !91)
!95 = !DILocation(line: 46, column: 37, scope: !91)
!96 = !DILocation(line: 46, column: 27, scope: !91)
!97 = !DILocation(line: 46, column: 17, scope: !92)
!98 = !DILocation(line: 47, column: 27, scope: !99)
!99 = distinct !DILexicalBlock(scope: !91, file: !9, line: 46, column: 41)
!100 = !DILocation(line: 48, column: 17, scope: !99)
!101 = !DILocation(line: 50, column: 9, scope: !92)
!102 = !DILocation(line: 45, column: 32, scope: !86)
!103 = !DILocation(line: 45, column: 9, scope: !86)
!104 = distinct !{!104, !89, !105}
!105 = !DILocation(line: 50, column: 9, scope: !82)
!106 = !DILocation(line: 51, column: 13, scope: !107)
!107 = distinct !DILexicalBlock(scope: !79, file: !9, line: 51, column: 13)
!108 = !DILocation(line: 51, column: 13, scope: !79)
!109 = !DILocation(line: 52, column: 25, scope: !110)
!110 = distinct !DILexicalBlock(scope: !107, file: !9, line: 51, column: 24)
!111 = !DILocation(line: 53, column: 9, scope: !110)
!112 = !DILocation(line: 54, column: 5, scope: !79)
!113 = !DILocation(line: 43, column: 32, scope: !74)
!114 = !DILocation(line: 43, column: 5, scope: !74)
!115 = distinct !{!115, !77, !116}
!116 = !DILocation(line: 54, column: 5, scope: !70)
!117 = !DILocation(line: 56, column: 14, scope: !14)
!118 = !DILocation(line: 56, column: 12, scope: !14)
!119 = !DILocation(line: 58, column: 10, scope: !14)
!120 = !DILocation(line: 58, column: 5, scope: !14)
!121 = !DILocation(line: 60, column: 5, scope: !14)
!122 = !DILocation(line: 62, column: 5, scope: !14)
!123 = !DILocation(line: 63, column: 1, scope: !14)

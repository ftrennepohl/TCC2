; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/insertion_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/insertion_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  %i8 = alloca i32, align 4
  %key = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  %cmp = icmp sle i32 %0, 1, !dbg !27
  br i1 %cmp, label %if.then, label %if.end, !dbg !28

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !29
  br label %return, !dbg !29

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !31, metadata !DIExpression()), !dbg !32
  %1 = load i32, i32* %argc.addr, align 4, !dbg !33
  %2 = add i32 %1, -1059821437
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -1059821437
  %sub = sub nsw i32 %1, 1, !dbg !34
  store i32 %4, i32* %n, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32** %data, metadata !35, metadata !DIExpression()), !dbg !36
  %5 = load i32, i32* %n, align 4, !dbg !37
  %conv = sext i32 %5 to i64, !dbg !38
  %mul = mul i64 %conv, 4, !dbg !39
  %call = call i8* @malloc(i64 %mul), !dbg !40
  %6 = bitcast i8* %call to i32*, !dbg !41
  store i32* %6, i32** %data, align 8, !dbg !36
  %7 = load i32*, i32** %data, align 8, !dbg !42
  %tobool = icmp ne i32* %7, null, !dbg !42
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !44

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !45
  br label %return, !dbg !45

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !46, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %i, align 4, !dbg !48
  br label %for.cond, !dbg !49

for.cond:                                         ; preds = %for.inc, %if.end2
  %8 = load i32, i32* %i, align 4, !dbg !50
  %9 = load i32, i32* %n, align 4, !dbg !52
  %cmp3 = icmp slt i32 %8, %9, !dbg !53
  br i1 %cmp3, label %for.body, label %for.end, !dbg !54

for.body:                                         ; preds = %for.cond
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %11 = load i32, i32* %i, align 4, !dbg !57
  %12 = sub i32 0, %11
  %13 = sub i32 0, 1
  %14 = add i32 %12, %13
  %15 = sub i32 0, %14
  %add = add nsw i32 %11, 1, !dbg !58
  %idxprom = sext i32 %15 to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !55
  %16 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %16), !dbg !59
  %17 = load i32*, i32** %data, align 8, !dbg !60
  %18 = load i32, i32* %i, align 4, !dbg !61
  %idxprom6 = sext i32 %18 to i64, !dbg !60
  %arrayidx7 = getelementptr inbounds i32, i32* %17, i64 %idxprom6, !dbg !60
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !62
  br label %for.inc, !dbg !63

for.inc:                                          ; preds = %for.body
  %19 = load i32, i32* %i, align 4, !dbg !64
  %20 = add i32 %19, -758983727
  %21 = add i32 %20, 1
  %22 = sub i32 %21, -758983727
  %inc = add nsw i32 %19, 1, !dbg !64
  store i32 %22, i32* %i, align 4, !dbg !64
  br label %for.cond, !dbg !65, !llvm.loop !66

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !68, metadata !DIExpression()), !dbg !70
  store i32 1, i32* %i8, align 4, !dbg !70
  br label %for.cond9, !dbg !71

for.cond9:                                        ; preds = %for.inc30, %for.end
  %23 = load i32, i32* %i8, align 4, !dbg !72
  %24 = load i32, i32* %n, align 4, !dbg !74
  %cmp10 = icmp slt i32 %23, %24, !dbg !75
  br i1 %cmp10, label %for.body12, label %for.end32, !dbg !76

for.body12:                                       ; preds = %for.cond9
  call void @llvm.dbg.declare(metadata i32* %key, metadata !77, metadata !DIExpression()), !dbg !79
  %25 = load i32*, i32** %data, align 8, !dbg !80
  %26 = load i32, i32* %i8, align 4, !dbg !81
  %idxprom13 = sext i32 %26 to i64, !dbg !80
  %arrayidx14 = getelementptr inbounds i32, i32* %25, i64 %idxprom13, !dbg !80
  %27 = load i32, i32* %arrayidx14, align 4, !dbg !80
  store i32 %27, i32* %key, align 4, !dbg !79
  call void @llvm.dbg.declare(metadata i32* %j, metadata !82, metadata !DIExpression()), !dbg !83
  %28 = load i32, i32* %i8, align 4, !dbg !84
  %29 = sub i32 0, 1
  %30 = add i32 %28, %29
  %sub15 = sub nsw i32 %28, 1, !dbg !85
  store i32 %30, i32* %j, align 4, !dbg !83
  br label %while.cond, !dbg !86

while.cond:                                       ; preds = %while.body, %for.body12
  %31 = load i32, i32* %j, align 4, !dbg !87
  %cmp16 = icmp sge i32 %31, 0, !dbg !88
  br i1 %cmp16, label %land.rhs, label %land.end, !dbg !89

land.rhs:                                         ; preds = %while.cond
  %32 = load i32*, i32** %data, align 8, !dbg !90
  %33 = load i32, i32* %j, align 4, !dbg !91
  %idxprom18 = sext i32 %33 to i64, !dbg !90
  %arrayidx19 = getelementptr inbounds i32, i32* %32, i64 %idxprom18, !dbg !90
  %34 = load i32, i32* %arrayidx19, align 4, !dbg !90
  %35 = load i32, i32* %key, align 4, !dbg !92
  %cmp20 = icmp sgt i32 %34, %35, !dbg !93
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %36 = phi i1 [ false, %while.cond ], [ %cmp20, %land.rhs ], !dbg !94
  br i1 %36, label %while.body, label %while.end, !dbg !86

while.body:                                       ; preds = %land.end
  %37 = load i32*, i32** %data, align 8, !dbg !95
  %38 = load i32, i32* %j, align 4, !dbg !97
  %idxprom22 = sext i32 %38 to i64, !dbg !95
  %arrayidx23 = getelementptr inbounds i32, i32* %37, i64 %idxprom22, !dbg !95
  %39 = load i32, i32* %arrayidx23, align 4, !dbg !95
  %40 = load i32*, i32** %data, align 8, !dbg !98
  %41 = load i32, i32* %j, align 4, !dbg !99
  %42 = sub i32 %41, -311325949
  %43 = add i32 %42, 1
  %44 = add i32 %43, -311325949
  %add24 = add nsw i32 %41, 1, !dbg !100
  %idxprom25 = sext i32 %44 to i64, !dbg !98
  %arrayidx26 = getelementptr inbounds i32, i32* %40, i64 %idxprom25, !dbg !98
  store i32 %39, i32* %arrayidx26, align 4, !dbg !101
  %45 = load i32, i32* %j, align 4, !dbg !102
  %46 = sub i32 0, %45
  %47 = sub i32 0, -1
  %48 = add i32 %46, %47
  %49 = sub i32 0, %48
  %dec = add nsw i32 %45, -1, !dbg !102
  store i32 %49, i32* %j, align 4, !dbg !102
  br label %while.cond, !dbg !86, !llvm.loop !103

while.end:                                        ; preds = %land.end
  %50 = load i32, i32* %key, align 4, !dbg !105
  %51 = load i32*, i32** %data, align 8, !dbg !106
  %52 = load i32, i32* %j, align 4, !dbg !107
  %53 = sub i32 %52, -1090865385
  %54 = add i32 %53, 1
  %55 = add i32 %54, -1090865385
  %add27 = add nsw i32 %52, 1, !dbg !108
  %idxprom28 = sext i32 %55 to i64, !dbg !106
  %arrayidx29 = getelementptr inbounds i32, i32* %51, i64 %idxprom28, !dbg !106
  store i32 %50, i32* %arrayidx29, align 4, !dbg !109
  br label %for.inc30, !dbg !110

for.inc30:                                        ; preds = %while.end
  %56 = load i32, i32* %i8, align 4, !dbg !111
  %57 = add i32 %56, 2009021967
  %58 = add i32 %57, 1
  %59 = sub i32 %58, 2009021967
  %inc31 = add nsw i32 %56, 1, !dbg !111
  store i32 %59, i32* %i8, align 4, !dbg !111
  br label %for.cond9, !dbg !112, !llvm.loop !113

for.end32:                                        ; preds = %for.cond9
  %60 = load i32*, i32** %data, align 8, !dbg !115
  %arrayidx33 = getelementptr inbounds i32, i32* %60, i64 0, !dbg !115
  %61 = load i32, i32* %arrayidx33, align 4, !dbg !115
  store i32 %61, i32* @result, align 4, !dbg !116
  %62 = load i32*, i32** %data, align 8, !dbg !117
  %63 = bitcast i32* %62 to i8*, !dbg !117
  call void @free(i8* %63), !dbg !118
  %call34 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !119
  store i32 0, i32* %retval, align 4, !dbg !120
  br label %return, !dbg !120

return:                                           ; preds = %for.end32, %if.then1, %if.then
  %64 = load i32, i32* %retval, align 4, !dbg !121
  ret i32 %64, !dbg !121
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
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/insertion_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/insertion_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 21, type: !7)
!22 = !DILocation(line: 21, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 21, type: !18)
!24 = !DILocation(line: 21, column: 26, scope: !15)
!25 = !DILocation(line: 23, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 23, column: 9)
!27 = !DILocation(line: 23, column: 14, scope: !26)
!28 = !DILocation(line: 23, column: 9, scope: !15)
!29 = !DILocation(line: 24, column: 9, scope: !30)
!30 = distinct !DILexicalBlock(scope: !26, file: !10, line: 23, column: 20)
!31 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 27, type: !7)
!32 = !DILocation(line: 27, column: 9, scope: !15)
!33 = !DILocation(line: 27, column: 13, scope: !15)
!34 = !DILocation(line: 27, column: 18, scope: !15)
!35 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 30, type: !6)
!36 = !DILocation(line: 30, column: 10, scope: !15)
!37 = !DILocation(line: 30, column: 46, scope: !15)
!38 = !DILocation(line: 30, column: 31, scope: !15)
!39 = !DILocation(line: 30, column: 48, scope: !15)
!40 = !DILocation(line: 30, column: 24, scope: !15)
!41 = !DILocation(line: 30, column: 17, scope: !15)
!42 = !DILocation(line: 31, column: 10, scope: !43)
!43 = distinct !DILexicalBlock(scope: !15, file: !10, line: 31, column: 9)
!44 = !DILocation(line: 31, column: 9, scope: !15)
!45 = !DILocation(line: 31, column: 16, scope: !43)
!46 = !DILocalVariable(name: "i", scope: !47, file: !10, line: 34, type: !7)
!47 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 5)
!48 = !DILocation(line: 34, column: 14, scope: !47)
!49 = !DILocation(line: 34, column: 10, scope: !47)
!50 = !DILocation(line: 34, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !10, line: 34, column: 5)
!52 = !DILocation(line: 34, column: 25, scope: !51)
!53 = !DILocation(line: 34, column: 23, scope: !51)
!54 = !DILocation(line: 34, column: 5, scope: !47)
!55 = !DILocation(line: 35, column: 24, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !10, line: 34, column: 33)
!57 = !DILocation(line: 35, column: 29, scope: !56)
!58 = !DILocation(line: 35, column: 31, scope: !56)
!59 = !DILocation(line: 35, column: 19, scope: !56)
!60 = !DILocation(line: 35, column: 9, scope: !56)
!61 = !DILocation(line: 35, column: 14, scope: !56)
!62 = !DILocation(line: 35, column: 17, scope: !56)
!63 = !DILocation(line: 36, column: 5, scope: !56)
!64 = !DILocation(line: 34, column: 28, scope: !51)
!65 = !DILocation(line: 34, column: 5, scope: !51)
!66 = distinct !{!66, !54, !67}
!67 = !DILocation(line: 36, column: 5, scope: !47)
!68 = !DILocalVariable(name: "i", scope: !69, file: !10, line: 39, type: !7)
!69 = distinct !DILexicalBlock(scope: !15, file: !10, line: 39, column: 5)
!70 = !DILocation(line: 39, column: 14, scope: !69)
!71 = !DILocation(line: 39, column: 10, scope: !69)
!72 = !DILocation(line: 39, column: 21, scope: !73)
!73 = distinct !DILexicalBlock(scope: !69, file: !10, line: 39, column: 5)
!74 = !DILocation(line: 39, column: 25, scope: !73)
!75 = !DILocation(line: 39, column: 23, scope: !73)
!76 = !DILocation(line: 39, column: 5, scope: !69)
!77 = !DILocalVariable(name: "key", scope: !78, file: !10, line: 40, type: !7)
!78 = distinct !DILexicalBlock(scope: !73, file: !10, line: 39, column: 33)
!79 = !DILocation(line: 40, column: 13, scope: !78)
!80 = !DILocation(line: 40, column: 19, scope: !78)
!81 = !DILocation(line: 40, column: 24, scope: !78)
!82 = !DILocalVariable(name: "j", scope: !78, file: !10, line: 41, type: !7)
!83 = !DILocation(line: 41, column: 13, scope: !78)
!84 = !DILocation(line: 41, column: 19, scope: !78)
!85 = !DILocation(line: 41, column: 21, scope: !78)
!86 = !DILocation(line: 43, column: 9, scope: !78)
!87 = !DILocation(line: 43, column: 16, scope: !78)
!88 = !DILocation(line: 43, column: 18, scope: !78)
!89 = !DILocation(line: 43, column: 23, scope: !78)
!90 = !DILocation(line: 43, column: 26, scope: !78)
!91 = !DILocation(line: 43, column: 31, scope: !78)
!92 = !DILocation(line: 43, column: 36, scope: !78)
!93 = !DILocation(line: 43, column: 34, scope: !78)
!94 = !DILocation(line: 0, scope: !78)
!95 = !DILocation(line: 44, column: 27, scope: !96)
!96 = distinct !DILexicalBlock(scope: !78, file: !10, line: 43, column: 41)
!97 = !DILocation(line: 44, column: 32, scope: !96)
!98 = !DILocation(line: 44, column: 13, scope: !96)
!99 = !DILocation(line: 44, column: 18, scope: !96)
!100 = !DILocation(line: 44, column: 20, scope: !96)
!101 = !DILocation(line: 44, column: 25, scope: !96)
!102 = !DILocation(line: 45, column: 13, scope: !96)
!103 = distinct !{!103, !86, !104}
!104 = !DILocation(line: 46, column: 9, scope: !78)
!105 = !DILocation(line: 47, column: 23, scope: !78)
!106 = !DILocation(line: 47, column: 9, scope: !78)
!107 = !DILocation(line: 47, column: 14, scope: !78)
!108 = !DILocation(line: 47, column: 16, scope: !78)
!109 = !DILocation(line: 47, column: 21, scope: !78)
!110 = !DILocation(line: 48, column: 5, scope: !78)
!111 = !DILocation(line: 39, column: 28, scope: !73)
!112 = !DILocation(line: 39, column: 5, scope: !73)
!113 = distinct !{!113, !76, !114}
!114 = !DILocation(line: 48, column: 5, scope: !69)
!115 = !DILocation(line: 51, column: 14, scope: !15)
!116 = !DILocation(line: 51, column: 12, scope: !15)
!117 = !DILocation(line: 53, column: 10, scope: !15)
!118 = !DILocation(line: 53, column: 5, scope: !15)
!119 = !DILocation(line: 55, column: 5, scope: !15)
!120 = !DILocation(line: 56, column: 5, scope: !15)
!121 = !DILocation(line: 57, column: 1, scope: !15)

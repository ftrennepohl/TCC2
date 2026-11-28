; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c"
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
  %swapped = alloca i32, align 4
  %i8 = alloca i32, align 4
  %tmp = alloca i32, align 4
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
  %sub = sub nsw i32 %1, 1, !dbg !34
  store i32 %sub, i32* %n, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32** %data, metadata !35, metadata !DIExpression()), !dbg !36
  %2 = load i32, i32* %n, align 4, !dbg !37
  %conv = sext i32 %2 to i64, !dbg !38
  %mul = mul i64 %conv, 4, !dbg !39
  %call = call i8* @malloc(i64 %mul), !dbg !40
  %3 = bitcast i8* %call to i32*, !dbg !41
  store i32* %3, i32** %data, align 8, !dbg !36
  %4 = load i32*, i32** %data, align 8, !dbg !42
  %tobool = icmp ne i32* %4, null, !dbg !42
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !44

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !45
  br label %return, !dbg !45

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !46, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %i, align 4, !dbg !48
  br label %for.cond, !dbg !49

for.cond:                                         ; preds = %for.inc, %if.end2
  %5 = load i32, i32* %i, align 4, !dbg !50
  %6 = load i32, i32* %n, align 4, !dbg !52
  %cmp3 = icmp slt i32 %5, %6, !dbg !53
  br i1 %cmp3, label %for.body, label %for.end, !dbg !54

for.body:                                         ; preds = %for.cond
  %7 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %8 = load i32, i32* %i, align 4, !dbg !57
  %add = add nsw i32 %8, 1, !dbg !58
  %idxprom = sext i32 %add to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %7, i64 %idxprom, !dbg !55
  %9 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %9), !dbg !59
  %10 = load i32*, i32** %data, align 8, !dbg !60
  %11 = load i32, i32* %i, align 4, !dbg !61
  %idxprom6 = sext i32 %11 to i64, !dbg !60
  %arrayidx7 = getelementptr inbounds i32, i32* %10, i64 %idxprom6, !dbg !60
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !62
  br label %for.inc, !dbg !63

for.inc:                                          ; preds = %for.body
  %12 = load i32, i32* %i, align 4, !dbg !64
  %inc = add nsw i32 %12, 1, !dbg !64
  store i32 %inc, i32* %i, align 4, !dbg !64
  br label %for.cond, !dbg !65, !llvm.loop !66

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %swapped, metadata !68, metadata !DIExpression()), !dbg !69
  br label %do.body, !dbg !70

do.body:                                          ; preds = %land.end, %for.end
  store i32 0, i32* %swapped, align 4, !dbg !71
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !73, metadata !DIExpression()), !dbg !75
  store i32 0, i32* %i8, align 4, !dbg !75
  br label %for.cond9, !dbg !76

for.cond9:                                        ; preds = %for.inc33, %do.body
  %13 = load i32, i32* %i8, align 4, !dbg !77
  %14 = load i32, i32* %n, align 4, !dbg !79
  %sub10 = sub nsw i32 %14, 1, !dbg !80
  %cmp11 = icmp slt i32 %13, %sub10, !dbg !81
  br i1 %cmp11, label %for.body13, label %for.end35, !dbg !82

for.body13:                                       ; preds = %for.cond9
  %15 = load i32*, i32** %data, align 8, !dbg !83
  %16 = load i32, i32* %i8, align 4, !dbg !86
  %idxprom14 = sext i32 %16 to i64, !dbg !83
  %arrayidx15 = getelementptr inbounds i32, i32* %15, i64 %idxprom14, !dbg !83
  %17 = load i32, i32* %arrayidx15, align 4, !dbg !83
  %18 = load i32*, i32** %data, align 8, !dbg !87
  %19 = load i32, i32* %i8, align 4, !dbg !88
  %add16 = add nsw i32 %19, 1, !dbg !89
  %idxprom17 = sext i32 %add16 to i64, !dbg !87
  %arrayidx18 = getelementptr inbounds i32, i32* %18, i64 %idxprom17, !dbg !87
  %20 = load i32, i32* %arrayidx18, align 4, !dbg !87
  %cmp19 = icmp sgt i32 %17, %20, !dbg !90
  br i1 %cmp19, label %if.then21, label %if.end32, !dbg !91

if.then21:                                        ; preds = %for.body13
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !92, metadata !DIExpression()), !dbg !94
  %21 = load i32*, i32** %data, align 8, !dbg !95
  %22 = load i32, i32* %i8, align 4, !dbg !96
  %idxprom22 = sext i32 %22 to i64, !dbg !95
  %arrayidx23 = getelementptr inbounds i32, i32* %21, i64 %idxprom22, !dbg !95
  %23 = load i32, i32* %arrayidx23, align 4, !dbg !95
  store i32 %23, i32* %tmp, align 4, !dbg !94
  %24 = load i32*, i32** %data, align 8, !dbg !97
  %25 = load i32, i32* %i8, align 4, !dbg !98
  %add24 = add nsw i32 %25, 1, !dbg !99
  %idxprom25 = sext i32 %add24 to i64, !dbg !97
  %arrayidx26 = getelementptr inbounds i32, i32* %24, i64 %idxprom25, !dbg !97
  %26 = load i32, i32* %arrayidx26, align 4, !dbg !97
  %27 = load i32*, i32** %data, align 8, !dbg !100
  %28 = load i32, i32* %i8, align 4, !dbg !101
  %idxprom27 = sext i32 %28 to i64, !dbg !100
  %arrayidx28 = getelementptr inbounds i32, i32* %27, i64 %idxprom27, !dbg !100
  store i32 %26, i32* %arrayidx28, align 4, !dbg !102
  %29 = load i32, i32* %tmp, align 4, !dbg !103
  %30 = load i32*, i32** %data, align 8, !dbg !104
  %31 = load i32, i32* %i8, align 4, !dbg !105
  %add29 = add nsw i32 %31, 1, !dbg !106
  %idxprom30 = sext i32 %add29 to i64, !dbg !104
  %arrayidx31 = getelementptr inbounds i32, i32* %30, i64 %idxprom30, !dbg !104
  store i32 %29, i32* %arrayidx31, align 4, !dbg !107
  store i32 1, i32* %swapped, align 4, !dbg !108
  br label %if.end32, !dbg !109

if.end32:                                         ; preds = %if.then21, %for.body13
  br label %for.inc33, !dbg !110

for.inc33:                                        ; preds = %if.end32
  %32 = load i32, i32* %i8, align 4, !dbg !111
  %inc34 = add nsw i32 %32, 1, !dbg !111
  store i32 %inc34, i32* %i8, align 4, !dbg !111
  br label %for.cond9, !dbg !112, !llvm.loop !113

for.end35:                                        ; preds = %for.cond9
  %33 = load i32, i32* %n, align 4, !dbg !115
  %dec = add nsw i32 %33, -1, !dbg !115
  store i32 %dec, i32* %n, align 4, !dbg !115
  br label %do.cond, !dbg !116

do.cond:                                          ; preds = %for.end35
  %34 = load i32, i32* %swapped, align 4, !dbg !117
  %tobool36 = icmp ne i32 %34, 0, !dbg !117
  br i1 %tobool36, label %land.rhs, label %land.end, !dbg !118

land.rhs:                                         ; preds = %do.cond
  %35 = load i32, i32* %n, align 4, !dbg !119
  %cmp37 = icmp sgt i32 %35, 1, !dbg !120
  br label %land.end

land.end:                                         ; preds = %land.rhs, %do.cond
  %36 = phi i1 [ false, %do.cond ], [ %cmp37, %land.rhs ], !dbg !121
  br i1 %36, label %do.body, label %do.end, !dbg !116, !llvm.loop !122

do.end:                                           ; preds = %land.end
  %37 = load i32*, i32** %data, align 8, !dbg !124
  %arrayidx39 = getelementptr inbounds i32, i32* %37, i64 0, !dbg !124
  %38 = load i32, i32* %arrayidx39, align 4, !dbg !124
  store i32 %38, i32* @result, align 4, !dbg !125
  %39 = load i32*, i32** %data, align 8, !dbg !126
  %40 = bitcast i32* %39 to i8*, !dbg !126
  call void @free(i8* %40), !dbg !127
  %call40 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !128
  store i32 0, i32* %retval, align 4, !dbg !129
  br label %return, !dbg !129

return:                                           ; preds = %do.end, %if.then1, %if.then
  %41 = load i32, i32* %retval, align 4, !dbg !130
  ret i32 %41, !dbg !130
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bubble_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bubble_sort.c", directory: "/CC-Artifact")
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
!68 = !DILocalVariable(name: "swapped", scope: !15, file: !10, line: 39, type: !7)
!69 = !DILocation(line: 39, column: 9, scope: !15)
!70 = !DILocation(line: 40, column: 5, scope: !15)
!71 = !DILocation(line: 41, column: 17, scope: !72)
!72 = distinct !DILexicalBlock(scope: !15, file: !10, line: 40, column: 8)
!73 = !DILocalVariable(name: "i", scope: !74, file: !10, line: 42, type: !7)
!74 = distinct !DILexicalBlock(scope: !72, file: !10, line: 42, column: 9)
!75 = !DILocation(line: 42, column: 18, scope: !74)
!76 = !DILocation(line: 42, column: 14, scope: !74)
!77 = !DILocation(line: 42, column: 25, scope: !78)
!78 = distinct !DILexicalBlock(scope: !74, file: !10, line: 42, column: 9)
!79 = !DILocation(line: 42, column: 29, scope: !78)
!80 = !DILocation(line: 42, column: 31, scope: !78)
!81 = !DILocation(line: 42, column: 27, scope: !78)
!82 = !DILocation(line: 42, column: 9, scope: !74)
!83 = !DILocation(line: 43, column: 17, scope: !84)
!84 = distinct !DILexicalBlock(scope: !85, file: !10, line: 43, column: 17)
!85 = distinct !DILexicalBlock(scope: !78, file: !10, line: 42, column: 41)
!86 = !DILocation(line: 43, column: 22, scope: !84)
!87 = !DILocation(line: 43, column: 27, scope: !84)
!88 = !DILocation(line: 43, column: 32, scope: !84)
!89 = !DILocation(line: 43, column: 34, scope: !84)
!90 = !DILocation(line: 43, column: 25, scope: !84)
!91 = !DILocation(line: 43, column: 17, scope: !85)
!92 = !DILocalVariable(name: "tmp", scope: !93, file: !10, line: 44, type: !7)
!93 = distinct !DILexicalBlock(scope: !84, file: !10, line: 43, column: 40)
!94 = !DILocation(line: 44, column: 21, scope: !93)
!95 = !DILocation(line: 44, column: 31, scope: !93)
!96 = !DILocation(line: 44, column: 36, scope: !93)
!97 = !DILocation(line: 45, column: 31, scope: !93)
!98 = !DILocation(line: 45, column: 36, scope: !93)
!99 = !DILocation(line: 45, column: 38, scope: !93)
!100 = !DILocation(line: 45, column: 17, scope: !93)
!101 = !DILocation(line: 45, column: 22, scope: !93)
!102 = !DILocation(line: 45, column: 29, scope: !93)
!103 = !DILocation(line: 46, column: 31, scope: !93)
!104 = !DILocation(line: 46, column: 17, scope: !93)
!105 = !DILocation(line: 46, column: 22, scope: !93)
!106 = !DILocation(line: 46, column: 24, scope: !93)
!107 = !DILocation(line: 46, column: 29, scope: !93)
!108 = !DILocation(line: 47, column: 25, scope: !93)
!109 = !DILocation(line: 48, column: 13, scope: !93)
!110 = !DILocation(line: 49, column: 9, scope: !85)
!111 = !DILocation(line: 42, column: 36, scope: !78)
!112 = !DILocation(line: 42, column: 9, scope: !78)
!113 = distinct !{!113, !82, !114}
!114 = !DILocation(line: 49, column: 9, scope: !74)
!115 = !DILocation(line: 52, column: 9, scope: !72)
!116 = !DILocation(line: 53, column: 5, scope: !72)
!117 = !DILocation(line: 53, column: 14, scope: !15)
!118 = !DILocation(line: 53, column: 22, scope: !15)
!119 = !DILocation(line: 53, column: 25, scope: !15)
!120 = !DILocation(line: 53, column: 27, scope: !15)
!121 = !DILocation(line: 0, scope: !15)
!122 = distinct !{!122, !70, !123}
!123 = !DILocation(line: 53, column: 30, scope: !15)
!124 = !DILocation(line: 56, column: 14, scope: !15)
!125 = !DILocation(line: 56, column: 12, scope: !15)
!126 = !DILocation(line: 58, column: 10, scope: !15)
!127 = !DILocation(line: 58, column: 5, scope: !15)
!128 = !DILocation(line: 60, column: 5, scope: !15)
!129 = !DILocation(line: 61, column: 5, scope: !15)
!130 = !DILocation(line: 62, column: 1, scope: !15)

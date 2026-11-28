; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/shell_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/shell_sort.c"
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
  %gap = alloca i32, align 4
  %i12 = alloca i32, align 4
  %temp = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %gap, metadata !68, metadata !DIExpression()), !dbg !70
  %13 = load i32, i32* %n, align 4, !dbg !71
  %div = sdiv i32 %13, 2, !dbg !72
  store i32 %div, i32* %gap, align 4, !dbg !70
  br label %for.cond8, !dbg !73

for.cond8:                                        ; preds = %for.inc37, %for.end
  %14 = load i32, i32* %gap, align 4, !dbg !74
  %cmp9 = icmp sgt i32 %14, 0, !dbg !76
  br i1 %cmp9, label %for.body11, label %for.end39, !dbg !77

for.body11:                                       ; preds = %for.cond8
  call void @llvm.dbg.declare(metadata i32* %i12, metadata !78, metadata !DIExpression()), !dbg !81
  %15 = load i32, i32* %gap, align 4, !dbg !82
  store i32 %15, i32* %i12, align 4, !dbg !81
  br label %for.cond13, !dbg !83

for.cond13:                                       ; preds = %for.inc34, %for.body11
  %16 = load i32, i32* %i12, align 4, !dbg !84
  %17 = load i32, i32* %n, align 4, !dbg !86
  %cmp14 = icmp slt i32 %16, %17, !dbg !87
  br i1 %cmp14, label %for.body16, label %for.end36, !dbg !88

for.body16:                                       ; preds = %for.cond13
  call void @llvm.dbg.declare(metadata i32* %temp, metadata !89, metadata !DIExpression()), !dbg !91
  %18 = load i32*, i32** %data, align 8, !dbg !92
  %19 = load i32, i32* %i12, align 4, !dbg !93
  %idxprom17 = sext i32 %19 to i64, !dbg !92
  %arrayidx18 = getelementptr inbounds i32, i32* %18, i64 %idxprom17, !dbg !92
  %20 = load i32, i32* %arrayidx18, align 4, !dbg !92
  store i32 %20, i32* %temp, align 4, !dbg !91
  call void @llvm.dbg.declare(metadata i32* %j, metadata !94, metadata !DIExpression()), !dbg !95
  %21 = load i32, i32* %i12, align 4, !dbg !96
  store i32 %21, i32* %j, align 4, !dbg !95
  br label %while.cond, !dbg !97

while.cond:                                       ; preds = %while.body, %for.body16
  %22 = load i32, i32* %j, align 4, !dbg !98
  %23 = load i32, i32* %gap, align 4, !dbg !99
  %cmp19 = icmp sge i32 %22, %23, !dbg !100
  br i1 %cmp19, label %land.rhs, label %land.end, !dbg !101

land.rhs:                                         ; preds = %while.cond
  %24 = load i32*, i32** %data, align 8, !dbg !102
  %25 = load i32, i32* %j, align 4, !dbg !103
  %26 = load i32, i32* %gap, align 4, !dbg !104
  %sub21 = sub nsw i32 %25, %26, !dbg !105
  %idxprom22 = sext i32 %sub21 to i64, !dbg !102
  %arrayidx23 = getelementptr inbounds i32, i32* %24, i64 %idxprom22, !dbg !102
  %27 = load i32, i32* %arrayidx23, align 4, !dbg !102
  %28 = load i32, i32* %temp, align 4, !dbg !106
  %cmp24 = icmp sgt i32 %27, %28, !dbg !107
  br label %land.end

land.end:                                         ; preds = %land.rhs, %while.cond
  %29 = phi i1 [ false, %while.cond ], [ %cmp24, %land.rhs ], !dbg !108
  br i1 %29, label %while.body, label %while.end, !dbg !97

while.body:                                       ; preds = %land.end
  %30 = load i32*, i32** %data, align 8, !dbg !109
  %31 = load i32, i32* %j, align 4, !dbg !111
  %32 = load i32, i32* %gap, align 4, !dbg !112
  %sub26 = sub nsw i32 %31, %32, !dbg !113
  %idxprom27 = sext i32 %sub26 to i64, !dbg !109
  %arrayidx28 = getelementptr inbounds i32, i32* %30, i64 %idxprom27, !dbg !109
  %33 = load i32, i32* %arrayidx28, align 4, !dbg !109
  %34 = load i32*, i32** %data, align 8, !dbg !114
  %35 = load i32, i32* %j, align 4, !dbg !115
  %idxprom29 = sext i32 %35 to i64, !dbg !114
  %arrayidx30 = getelementptr inbounds i32, i32* %34, i64 %idxprom29, !dbg !114
  store i32 %33, i32* %arrayidx30, align 4, !dbg !116
  %36 = load i32, i32* %gap, align 4, !dbg !117
  %37 = load i32, i32* %j, align 4, !dbg !118
  %sub31 = sub nsw i32 %37, %36, !dbg !118
  store i32 %sub31, i32* %j, align 4, !dbg !118
  br label %while.cond, !dbg !97, !llvm.loop !119

while.end:                                        ; preds = %land.end
  %38 = load i32, i32* %temp, align 4, !dbg !121
  %39 = load i32*, i32** %data, align 8, !dbg !122
  %40 = load i32, i32* %j, align 4, !dbg !123
  %idxprom32 = sext i32 %40 to i64, !dbg !122
  %arrayidx33 = getelementptr inbounds i32, i32* %39, i64 %idxprom32, !dbg !122
  store i32 %38, i32* %arrayidx33, align 4, !dbg !124
  br label %for.inc34, !dbg !125

for.inc34:                                        ; preds = %while.end
  %41 = load i32, i32* %i12, align 4, !dbg !126
  %inc35 = add nsw i32 %41, 1, !dbg !126
  store i32 %inc35, i32* %i12, align 4, !dbg !126
  br label %for.cond13, !dbg !127, !llvm.loop !128

for.end36:                                        ; preds = %for.cond13
  br label %for.inc37, !dbg !130

for.inc37:                                        ; preds = %for.end36
  %42 = load i32, i32* %gap, align 4, !dbg !131
  %div38 = sdiv i32 %42, 2, !dbg !131
  store i32 %div38, i32* %gap, align 4, !dbg !131
  br label %for.cond8, !dbg !132, !llvm.loop !133

for.end39:                                        ; preds = %for.cond8
  %43 = load i32*, i32** %data, align 8, !dbg !135
  %arrayidx40 = getelementptr inbounds i32, i32* %43, i64 0, !dbg !135
  %44 = load i32, i32* %arrayidx40, align 4, !dbg !135
  store i32 %44, i32* @result, align 4, !dbg !136
  %45 = load i32*, i32** %data, align 8, !dbg !137
  %46 = bitcast i32* %45 to i8*, !dbg !137
  call void @free(i8* %46), !dbg !138
  %call41 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !139
  store i32 0, i32* %retval, align 4, !dbg !140
  br label %return, !dbg !140

return:                                           ; preds = %for.end39, %if.then1, %if.then
  %47 = load i32, i32* %retval, align 4, !dbg !141
  ret i32 %47, !dbg !141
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/shell_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/shell_sort.c", directory: "/CC-Artifact")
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
!68 = !DILocalVariable(name: "gap", scope: !69, file: !10, line: 39, type: !7)
!69 = distinct !DILexicalBlock(scope: !15, file: !10, line: 39, column: 5)
!70 = !DILocation(line: 39, column: 14, scope: !69)
!71 = !DILocation(line: 39, column: 20, scope: !69)
!72 = !DILocation(line: 39, column: 22, scope: !69)
!73 = !DILocation(line: 39, column: 10, scope: !69)
!74 = !DILocation(line: 39, column: 27, scope: !75)
!75 = distinct !DILexicalBlock(scope: !69, file: !10, line: 39, column: 5)
!76 = !DILocation(line: 39, column: 31, scope: !75)
!77 = !DILocation(line: 39, column: 5, scope: !69)
!78 = !DILocalVariable(name: "i", scope: !79, file: !10, line: 40, type: !7)
!79 = distinct !DILexicalBlock(scope: !80, file: !10, line: 40, column: 9)
!80 = distinct !DILexicalBlock(scope: !75, file: !10, line: 39, column: 46)
!81 = !DILocation(line: 40, column: 18, scope: !79)
!82 = !DILocation(line: 40, column: 22, scope: !79)
!83 = !DILocation(line: 40, column: 14, scope: !79)
!84 = !DILocation(line: 40, column: 27, scope: !85)
!85 = distinct !DILexicalBlock(scope: !79, file: !10, line: 40, column: 9)
!86 = !DILocation(line: 40, column: 31, scope: !85)
!87 = !DILocation(line: 40, column: 29, scope: !85)
!88 = !DILocation(line: 40, column: 9, scope: !79)
!89 = !DILocalVariable(name: "temp", scope: !90, file: !10, line: 41, type: !7)
!90 = distinct !DILexicalBlock(scope: !85, file: !10, line: 40, column: 39)
!91 = !DILocation(line: 41, column: 17, scope: !90)
!92 = !DILocation(line: 41, column: 24, scope: !90)
!93 = !DILocation(line: 41, column: 29, scope: !90)
!94 = !DILocalVariable(name: "j", scope: !90, file: !10, line: 42, type: !7)
!95 = !DILocation(line: 42, column: 17, scope: !90)
!96 = !DILocation(line: 42, column: 21, scope: !90)
!97 = !DILocation(line: 43, column: 13, scope: !90)
!98 = !DILocation(line: 43, column: 20, scope: !90)
!99 = !DILocation(line: 43, column: 25, scope: !90)
!100 = !DILocation(line: 43, column: 22, scope: !90)
!101 = !DILocation(line: 43, column: 29, scope: !90)
!102 = !DILocation(line: 43, column: 32, scope: !90)
!103 = !DILocation(line: 43, column: 37, scope: !90)
!104 = !DILocation(line: 43, column: 41, scope: !90)
!105 = !DILocation(line: 43, column: 39, scope: !90)
!106 = !DILocation(line: 43, column: 48, scope: !90)
!107 = !DILocation(line: 43, column: 46, scope: !90)
!108 = !DILocation(line: 0, scope: !90)
!109 = !DILocation(line: 44, column: 27, scope: !110)
!110 = distinct !DILexicalBlock(scope: !90, file: !10, line: 43, column: 54)
!111 = !DILocation(line: 44, column: 32, scope: !110)
!112 = !DILocation(line: 44, column: 36, scope: !110)
!113 = !DILocation(line: 44, column: 34, scope: !110)
!114 = !DILocation(line: 44, column: 17, scope: !110)
!115 = !DILocation(line: 44, column: 22, scope: !110)
!116 = !DILocation(line: 44, column: 25, scope: !110)
!117 = !DILocation(line: 45, column: 22, scope: !110)
!118 = !DILocation(line: 45, column: 19, scope: !110)
!119 = distinct !{!119, !97, !120}
!120 = !DILocation(line: 46, column: 13, scope: !90)
!121 = !DILocation(line: 47, column: 23, scope: !90)
!122 = !DILocation(line: 47, column: 13, scope: !90)
!123 = !DILocation(line: 47, column: 18, scope: !90)
!124 = !DILocation(line: 47, column: 21, scope: !90)
!125 = !DILocation(line: 48, column: 9, scope: !90)
!126 = !DILocation(line: 40, column: 34, scope: !85)
!127 = !DILocation(line: 40, column: 9, scope: !85)
!128 = distinct !{!128, !88, !129}
!129 = !DILocation(line: 48, column: 9, scope: !79)
!130 = !DILocation(line: 49, column: 5, scope: !80)
!131 = !DILocation(line: 39, column: 40, scope: !75)
!132 = !DILocation(line: 39, column: 5, scope: !75)
!133 = distinct !{!133, !77, !134}
!134 = !DILocation(line: 49, column: 5, scope: !69)
!135 = !DILocation(line: 52, column: 14, scope: !15)
!136 = !DILocation(line: 52, column: 12, scope: !15)
!137 = !DILocation(line: 54, column: 10, scope: !15)
!138 = !DILocation(line: 54, column: 5, scope: !15)
!139 = !DILocation(line: 56, column: 5, scope: !15)
!140 = !DILocation(line: 57, column: 5, scope: !15)
!141 = !DILocation(line: 58, column: 1, scope: !15)

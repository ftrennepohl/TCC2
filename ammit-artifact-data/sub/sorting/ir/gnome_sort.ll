; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/gnome_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/gnome_sort.c"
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
  %index = alloca i32, align 4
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
  %2 = sub i32 %1, -579856488
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -579856488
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
  %12 = add i32 %11, -905137766
  %13 = add i32 %12, 1
  %14 = sub i32 %13, -905137766
  %add = add nsw i32 %11, 1, !dbg !58
  %idxprom = sext i32 %14 to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !55
  %15 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %15), !dbg !59
  %16 = load i32*, i32** %data, align 8, !dbg !60
  %17 = load i32, i32* %i, align 4, !dbg !61
  %idxprom6 = sext i32 %17 to i64, !dbg !60
  %arrayidx7 = getelementptr inbounds i32, i32* %16, i64 %idxprom6, !dbg !60
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !62
  br label %for.inc, !dbg !63

for.inc:                                          ; preds = %for.body
  %18 = load i32, i32* %i, align 4, !dbg !64
  %19 = add i32 %18, 677578350
  %20 = add i32 %19, 1
  %21 = sub i32 %20, 677578350
  %inc = add nsw i32 %18, 1, !dbg !64
  store i32 %21, i32* %i, align 4, !dbg !64
  br label %for.cond, !dbg !65, !llvm.loop !66

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %index, metadata !68, metadata !DIExpression()), !dbg !69
  store i32 0, i32* %index, align 4, !dbg !69
  br label %while.cond, !dbg !70

while.cond:                                       ; preds = %if.end26, %for.end
  %22 = load i32, i32* %index, align 4, !dbg !71
  %23 = load i32, i32* %n, align 4, !dbg !72
  %cmp8 = icmp slt i32 %22, %23, !dbg !73
  br i1 %cmp8, label %while.body, label %while.end, !dbg !70

while.body:                                       ; preds = %while.cond
  %24 = load i32, i32* %index, align 4, !dbg !74
  %cmp10 = icmp eq i32 %24, 0, !dbg !77
  br i1 %cmp10, label %if.then19, label %lor.lhs.false, !dbg !78

lor.lhs.false:                                    ; preds = %while.body
  %25 = load i32*, i32** %data, align 8, !dbg !79
  %26 = load i32, i32* %index, align 4, !dbg !80
  %idxprom12 = sext i32 %26 to i64, !dbg !79
  %arrayidx13 = getelementptr inbounds i32, i32* %25, i64 %idxprom12, !dbg !79
  %27 = load i32, i32* %arrayidx13, align 4, !dbg !79
  %28 = load i32*, i32** %data, align 8, !dbg !81
  %29 = load i32, i32* %index, align 4, !dbg !82
  %30 = add i32 %29, 90654357
  %31 = sub i32 %30, 1
  %32 = sub i32 %31, 90654357
  %sub14 = sub nsw i32 %29, 1, !dbg !83
  %idxprom15 = sext i32 %32 to i64, !dbg !81
  %arrayidx16 = getelementptr inbounds i32, i32* %28, i64 %idxprom15, !dbg !81
  %33 = load i32, i32* %arrayidx16, align 4, !dbg !81
  %cmp17 = icmp sge i32 %27, %33, !dbg !84
  br i1 %cmp17, label %if.then19, label %if.else, !dbg !85

if.then19:                                        ; preds = %lor.lhs.false, %while.body
  %34 = load i32, i32* %index, align 4, !dbg !86
  %35 = sub i32 %34, 1118526587
  %36 = add i32 %35, 1
  %37 = add i32 %36, 1118526587
  %inc20 = add nsw i32 %34, 1, !dbg !86
  store i32 %37, i32* %index, align 4, !dbg !86
  br label %if.end26, !dbg !88

if.else:                                          ; preds = %lor.lhs.false
  %38 = load i32*, i32** %data, align 8, !dbg !89
  %39 = load i32, i32* %index, align 4, !dbg !91
  %idxprom21 = sext i32 %39 to i64, !dbg !89
  %arrayidx22 = getelementptr inbounds i32, i32* %38, i64 %idxprom21, !dbg !89
  %40 = load i32*, i32** %data, align 8, !dbg !92
  %41 = load i32, i32* %index, align 4, !dbg !93
  %42 = sub i32 %41, -613506693
  %43 = sub i32 %42, 1
  %44 = add i32 %43, -613506693
  %sub23 = sub nsw i32 %41, 1, !dbg !94
  %idxprom24 = sext i32 %44 to i64, !dbg !92
  %arrayidx25 = getelementptr inbounds i32, i32* %40, i64 %idxprom24, !dbg !92
  call void @swap(i32* %arrayidx22, i32* %arrayidx25), !dbg !95
  %45 = load i32, i32* %index, align 4, !dbg !96
  %46 = sub i32 0, %45
  %47 = sub i32 0, -1
  %48 = add i32 %46, %47
  %49 = sub i32 0, %48
  %dec = add nsw i32 %45, -1, !dbg !96
  store i32 %49, i32* %index, align 4, !dbg !96
  br label %if.end26

if.end26:                                         ; preds = %if.else, %if.then19
  br label %while.cond, !dbg !70, !llvm.loop !97

while.end:                                        ; preds = %while.cond
  %50 = load i32*, i32** %data, align 8, !dbg !99
  %arrayidx27 = getelementptr inbounds i32, i32* %50, i64 0, !dbg !99
  %51 = load i32, i32* %arrayidx27, align 4, !dbg !99
  store i32 %51, i32* @result, align 4, !dbg !100
  %52 = load i32*, i32** %data, align 8, !dbg !101
  %53 = bitcast i32* %52 to i8*, !dbg !101
  call void @free(i8* %53), !dbg !102
  %call28 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !103
  store i32 0, i32* %retval, align 4, !dbg !104
  br label %return, !dbg !104

return:                                           ; preds = %while.end, %if.then1, %if.then
  %54 = load i32, i32* %retval, align 4, !dbg !105
  ret i32 %54, !dbg !105
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal void @swap(i32* %a, i32* %b) #0 !dbg !106 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !109, metadata !DIExpression()), !dbg !110
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !111, metadata !DIExpression()), !dbg !112
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !113, metadata !DIExpression()), !dbg !114
  %0 = load i32*, i32** %a.addr, align 8, !dbg !115
  %1 = load i32, i32* %0, align 4, !dbg !116
  store i32 %1, i32* %tmp, align 4, !dbg !114
  %2 = load i32*, i32** %b.addr, align 8, !dbg !117
  %3 = load i32, i32* %2, align 4, !dbg !118
  %4 = load i32*, i32** %a.addr, align 8, !dbg !119
  store i32 %3, i32* %4, align 4, !dbg !120
  %5 = load i32, i32* %tmp, align 4, !dbg !121
  %6 = load i32*, i32** %b.addr, align 8, !dbg !122
  store i32 %5, i32* %6, align 4, !dbg !123
  ret void, !dbg !124
}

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/gnome_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/gnome_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 28, type: !16, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 28, type: !7)
!22 = !DILocation(line: 28, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 28, type: !18)
!24 = !DILocation(line: 28, column: 26, scope: !15)
!25 = !DILocation(line: 30, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 30, column: 9)
!27 = !DILocation(line: 30, column: 14, scope: !26)
!28 = !DILocation(line: 30, column: 9, scope: !15)
!29 = !DILocation(line: 31, column: 9, scope: !30)
!30 = distinct !DILexicalBlock(scope: !26, file: !10, line: 30, column: 20)
!31 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 34, type: !7)
!32 = !DILocation(line: 34, column: 9, scope: !15)
!33 = !DILocation(line: 34, column: 13, scope: !15)
!34 = !DILocation(line: 34, column: 18, scope: !15)
!35 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 37, type: !6)
!36 = !DILocation(line: 37, column: 10, scope: !15)
!37 = !DILocation(line: 37, column: 46, scope: !15)
!38 = !DILocation(line: 37, column: 31, scope: !15)
!39 = !DILocation(line: 37, column: 48, scope: !15)
!40 = !DILocation(line: 37, column: 24, scope: !15)
!41 = !DILocation(line: 37, column: 17, scope: !15)
!42 = !DILocation(line: 38, column: 10, scope: !43)
!43 = distinct !DILexicalBlock(scope: !15, file: !10, line: 38, column: 9)
!44 = !DILocation(line: 38, column: 9, scope: !15)
!45 = !DILocation(line: 38, column: 16, scope: !43)
!46 = !DILocalVariable(name: "i", scope: !47, file: !10, line: 41, type: !7)
!47 = distinct !DILexicalBlock(scope: !15, file: !10, line: 41, column: 5)
!48 = !DILocation(line: 41, column: 14, scope: !47)
!49 = !DILocation(line: 41, column: 10, scope: !47)
!50 = !DILocation(line: 41, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !10, line: 41, column: 5)
!52 = !DILocation(line: 41, column: 25, scope: !51)
!53 = !DILocation(line: 41, column: 23, scope: !51)
!54 = !DILocation(line: 41, column: 5, scope: !47)
!55 = !DILocation(line: 42, column: 24, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !10, line: 41, column: 33)
!57 = !DILocation(line: 42, column: 29, scope: !56)
!58 = !DILocation(line: 42, column: 31, scope: !56)
!59 = !DILocation(line: 42, column: 19, scope: !56)
!60 = !DILocation(line: 42, column: 9, scope: !56)
!61 = !DILocation(line: 42, column: 14, scope: !56)
!62 = !DILocation(line: 42, column: 17, scope: !56)
!63 = !DILocation(line: 43, column: 5, scope: !56)
!64 = !DILocation(line: 41, column: 28, scope: !51)
!65 = !DILocation(line: 41, column: 5, scope: !51)
!66 = distinct !{!66, !54, !67}
!67 = !DILocation(line: 43, column: 5, scope: !47)
!68 = !DILocalVariable(name: "index", scope: !15, file: !10, line: 46, type: !7)
!69 = !DILocation(line: 46, column: 9, scope: !15)
!70 = !DILocation(line: 47, column: 5, scope: !15)
!71 = !DILocation(line: 47, column: 12, scope: !15)
!72 = !DILocation(line: 47, column: 20, scope: !15)
!73 = !DILocation(line: 47, column: 18, scope: !15)
!74 = !DILocation(line: 48, column: 13, scope: !75)
!75 = distinct !DILexicalBlock(scope: !76, file: !10, line: 48, column: 13)
!76 = distinct !DILexicalBlock(scope: !15, file: !10, line: 47, column: 23)
!77 = !DILocation(line: 48, column: 19, scope: !75)
!78 = !DILocation(line: 48, column: 24, scope: !75)
!79 = !DILocation(line: 48, column: 27, scope: !75)
!80 = !DILocation(line: 48, column: 32, scope: !75)
!81 = !DILocation(line: 48, column: 42, scope: !75)
!82 = !DILocation(line: 48, column: 47, scope: !75)
!83 = !DILocation(line: 48, column: 53, scope: !75)
!84 = !DILocation(line: 48, column: 39, scope: !75)
!85 = !DILocation(line: 48, column: 13, scope: !76)
!86 = !DILocation(line: 49, column: 13, scope: !87)
!87 = distinct !DILexicalBlock(scope: !75, file: !10, line: 48, column: 59)
!88 = !DILocation(line: 50, column: 9, scope: !87)
!89 = !DILocation(line: 51, column: 19, scope: !90)
!90 = distinct !DILexicalBlock(scope: !75, file: !10, line: 50, column: 16)
!91 = !DILocation(line: 51, column: 24, scope: !90)
!92 = !DILocation(line: 51, column: 33, scope: !90)
!93 = !DILocation(line: 51, column: 38, scope: !90)
!94 = !DILocation(line: 51, column: 44, scope: !90)
!95 = !DILocation(line: 51, column: 13, scope: !90)
!96 = !DILocation(line: 52, column: 13, scope: !90)
!97 = distinct !{!97, !70, !98}
!98 = !DILocation(line: 54, column: 5, scope: !15)
!99 = !DILocation(line: 57, column: 14, scope: !15)
!100 = !DILocation(line: 57, column: 12, scope: !15)
!101 = !DILocation(line: 59, column: 10, scope: !15)
!102 = !DILocation(line: 59, column: 5, scope: !15)
!103 = !DILocation(line: 61, column: 5, scope: !15)
!104 = !DILocation(line: 62, column: 5, scope: !15)
!105 = !DILocation(line: 63, column: 1, scope: !15)
!106 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 21, type: !107, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!107 = !DISubroutineType(types: !108)
!108 = !{null, !6, !6}
!109 = !DILocalVariable(name: "a", arg: 1, scope: !106, file: !10, line: 21, type: !6)
!110 = !DILocation(line: 21, column: 30, scope: !106)
!111 = !DILocalVariable(name: "b", arg: 2, scope: !106, file: !10, line: 21, type: !6)
!112 = !DILocation(line: 21, column: 38, scope: !106)
!113 = !DILocalVariable(name: "tmp", scope: !106, file: !10, line: 23, type: !7)
!114 = !DILocation(line: 23, column: 9, scope: !106)
!115 = !DILocation(line: 23, column: 16, scope: !106)
!116 = !DILocation(line: 23, column: 15, scope: !106)
!117 = !DILocation(line: 24, column: 11, scope: !106)
!118 = !DILocation(line: 24, column: 10, scope: !106)
!119 = !DILocation(line: 24, column: 6, scope: !106)
!120 = !DILocation(line: 24, column: 8, scope: !106)
!121 = !DILocation(line: 25, column: 10, scope: !106)
!122 = !DILocation(line: 25, column: 6, scope: !106)
!123 = !DILocation(line: 25, column: 8, scope: !106)
!124 = !DILocation(line: 26, column: 1, scope: !106)

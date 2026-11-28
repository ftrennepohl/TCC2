; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/linear_search_42.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/linear_search_42.c"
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
  %count = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %target = alloca i32, align 4
  %found_index = alloca i32, align 4
  %i8 = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %count, metadata !31, metadata !DIExpression()), !dbg !32
  %1 = load i32, i32* %argc.addr, align 4, !dbg !33
  %2 = add i32 %1, 333688209
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, 333688209
  %sub = sub nsw i32 %1, 1, !dbg !34
  store i32 %4, i32* %count, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !35, metadata !DIExpression()), !dbg !36
  %5 = load i32, i32* %count, align 4, !dbg !37
  %conv = sext i32 %5 to i64, !dbg !37
  %mul = mul i64 %conv, 4, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %6 = bitcast i8* %call to i32*, !dbg !40
  store i32* %6, i32** %arr, align 8, !dbg !36
  %7 = load i32*, i32** %arr, align 8, !dbg !41
  %tobool = icmp ne i32* %7, null, !dbg !41
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !43

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !44
  br label %return, !dbg !44

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !46, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %i, align 4, !dbg !48
  br label %for.cond, !dbg !49

for.cond:                                         ; preds = %for.inc, %if.end2
  %8 = load i32, i32* %i, align 4, !dbg !50
  %9 = load i32, i32* %count, align 4, !dbg !52
  %cmp3 = icmp slt i32 %8, %9, !dbg !53
  br i1 %cmp3, label %for.body, label %for.end, !dbg !54

for.body:                                         ; preds = %for.cond
  %10 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %11 = load i32, i32* %i, align 4, !dbg !57
  %12 = sub i32 0, 1
  %13 = sub i32 %11, %12
  %add = add nsw i32 %11, 1, !dbg !58
  %idxprom = sext i32 %13 to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %10, i64 %idxprom, !dbg !55
  %14 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %14), !dbg !59
  %15 = load i32*, i32** %arr, align 8, !dbg !60
  %16 = load i32, i32* %i, align 4, !dbg !61
  %idxprom6 = sext i32 %16 to i64, !dbg !60
  %arrayidx7 = getelementptr inbounds i32, i32* %15, i64 %idxprom6, !dbg !60
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !62
  br label %for.inc, !dbg !63

for.inc:                                          ; preds = %for.body
  %17 = load i32, i32* %i, align 4, !dbg !64
  %18 = sub i32 0, %17
  %19 = sub i32 0, 1
  %20 = add i32 %18, %19
  %21 = sub i32 0, %20
  %inc = add nsw i32 %17, 1, !dbg !64
  store i32 %21, i32* %i, align 4, !dbg !64
  br label %for.cond, !dbg !65, !llvm.loop !66

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %target, metadata !68, metadata !DIExpression()), !dbg !69
  store i32 42, i32* %target, align 4, !dbg !69
  call void @llvm.dbg.declare(metadata i32* %found_index, metadata !70, metadata !DIExpression()), !dbg !71
  store i32 -1, i32* %found_index, align 4, !dbg !71
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !72, metadata !DIExpression()), !dbg !74
  store i32 0, i32* %i8, align 4, !dbg !74
  br label %for.cond9, !dbg !75

for.cond9:                                        ; preds = %for.inc19, %for.end
  %22 = load i32, i32* %i8, align 4, !dbg !76
  %23 = load i32, i32* %count, align 4, !dbg !78
  %cmp10 = icmp slt i32 %22, %23, !dbg !79
  br i1 %cmp10, label %for.body12, label %for.end21, !dbg !80

for.body12:                                       ; preds = %for.cond9
  %24 = load i32*, i32** %arr, align 8, !dbg !81
  %25 = load i32, i32* %i8, align 4, !dbg !84
  %idxprom13 = sext i32 %25 to i64, !dbg !81
  %arrayidx14 = getelementptr inbounds i32, i32* %24, i64 %idxprom13, !dbg !81
  %26 = load i32, i32* %arrayidx14, align 4, !dbg !81
  %27 = load i32, i32* %target, align 4, !dbg !85
  %cmp15 = icmp eq i32 %26, %27, !dbg !86
  br i1 %cmp15, label %if.then17, label %if.end18, !dbg !87

if.then17:                                        ; preds = %for.body12
  %28 = load i32, i32* %i8, align 4, !dbg !88
  store i32 %28, i32* %found_index, align 4, !dbg !90
  br label %for.end21, !dbg !91

if.end18:                                         ; preds = %for.body12
  br label %for.inc19, !dbg !92

for.inc19:                                        ; preds = %if.end18
  %29 = load i32, i32* %i8, align 4, !dbg !93
  %30 = sub i32 0, 1
  %31 = sub i32 %29, %30
  %inc20 = add nsw i32 %29, 1, !dbg !93
  store i32 %31, i32* %i8, align 4, !dbg !93
  br label %for.cond9, !dbg !94, !llvm.loop !95

for.end21:                                        ; preds = %if.then17, %for.cond9
  %32 = load i32, i32* %found_index, align 4, !dbg !97
  store i32 %32, i32* @result, align 4, !dbg !98
  %33 = load i32*, i32** %arr, align 8, !dbg !99
  %34 = bitcast i32* %33 to i8*, !dbg !99
  call void @free(i8* %34), !dbg !100
  %call22 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !101
  store i32 0, i32* %retval, align 4, !dbg !102
  br label %return, !dbg !102

return:                                           ; preds = %for.end21, %if.then1, %if.then
  %35 = load i32, i32* %retval, align 4, !dbg !103
  ret i32 %35, !dbg !103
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/linear_search_42.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/linear_search_42.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 29, type: !16, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 29, type: !7)
!22 = !DILocation(line: 29, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 29, type: !18)
!24 = !DILocation(line: 29, column: 26, scope: !15)
!25 = !DILocation(line: 30, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 30, column: 9)
!27 = !DILocation(line: 30, column: 14, scope: !26)
!28 = !DILocation(line: 30, column: 9, scope: !15)
!29 = !DILocation(line: 31, column: 9, scope: !30)
!30 = distinct !DILexicalBlock(scope: !26, file: !10, line: 30, column: 20)
!31 = !DILocalVariable(name: "count", scope: !15, file: !10, line: 34, type: !7)
!32 = !DILocation(line: 34, column: 9, scope: !15)
!33 = !DILocation(line: 34, column: 17, scope: !15)
!34 = !DILocation(line: 34, column: 22, scope: !15)
!35 = !DILocalVariable(name: "arr", scope: !15, file: !10, line: 36, type: !6)
!36 = !DILocation(line: 36, column: 10, scope: !15)
!37 = !DILocation(line: 36, column: 48, scope: !15)
!38 = !DILocation(line: 36, column: 54, scope: !15)
!39 = !DILocation(line: 36, column: 24, scope: !15)
!40 = !DILocation(line: 36, column: 16, scope: !15)
!41 = !DILocation(line: 37, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !15, file: !10, line: 37, column: 9)
!43 = !DILocation(line: 37, column: 9, scope: !15)
!44 = !DILocation(line: 38, column: 9, scope: !45)
!45 = distinct !DILexicalBlock(scope: !42, file: !10, line: 37, column: 15)
!46 = !DILocalVariable(name: "i", scope: !47, file: !10, line: 42, type: !7)
!47 = distinct !DILexicalBlock(scope: !15, file: !10, line: 42, column: 5)
!48 = !DILocation(line: 42, column: 14, scope: !47)
!49 = !DILocation(line: 42, column: 10, scope: !47)
!50 = !DILocation(line: 42, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !10, line: 42, column: 5)
!52 = !DILocation(line: 42, column: 25, scope: !51)
!53 = !DILocation(line: 42, column: 23, scope: !51)
!54 = !DILocation(line: 42, column: 5, scope: !47)
!55 = !DILocation(line: 43, column: 23, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !10, line: 42, column: 37)
!57 = !DILocation(line: 43, column: 28, scope: !56)
!58 = !DILocation(line: 43, column: 30, scope: !56)
!59 = !DILocation(line: 43, column: 18, scope: !56)
!60 = !DILocation(line: 43, column: 9, scope: !56)
!61 = !DILocation(line: 43, column: 13, scope: !56)
!62 = !DILocation(line: 43, column: 16, scope: !56)
!63 = !DILocation(line: 44, column: 5, scope: !56)
!64 = !DILocation(line: 42, column: 32, scope: !51)
!65 = !DILocation(line: 42, column: 5, scope: !51)
!66 = distinct !{!66, !54, !67}
!67 = !DILocation(line: 44, column: 5, scope: !47)
!68 = !DILocalVariable(name: "target", scope: !15, file: !10, line: 47, type: !7)
!69 = !DILocation(line: 47, column: 9, scope: !15)
!70 = !DILocalVariable(name: "found_index", scope: !15, file: !10, line: 48, type: !7)
!71 = !DILocation(line: 48, column: 9, scope: !15)
!72 = !DILocalVariable(name: "i", scope: !73, file: !10, line: 49, type: !7)
!73 = distinct !DILexicalBlock(scope: !15, file: !10, line: 49, column: 5)
!74 = !DILocation(line: 49, column: 14, scope: !73)
!75 = !DILocation(line: 49, column: 10, scope: !73)
!76 = !DILocation(line: 49, column: 21, scope: !77)
!77 = distinct !DILexicalBlock(scope: !73, file: !10, line: 49, column: 5)
!78 = !DILocation(line: 49, column: 25, scope: !77)
!79 = !DILocation(line: 49, column: 23, scope: !77)
!80 = !DILocation(line: 49, column: 5, scope: !73)
!81 = !DILocation(line: 50, column: 13, scope: !82)
!82 = distinct !DILexicalBlock(scope: !83, file: !10, line: 50, column: 13)
!83 = distinct !DILexicalBlock(scope: !77, file: !10, line: 49, column: 37)
!84 = !DILocation(line: 50, column: 17, scope: !82)
!85 = !DILocation(line: 50, column: 23, scope: !82)
!86 = !DILocation(line: 50, column: 20, scope: !82)
!87 = !DILocation(line: 50, column: 13, scope: !83)
!88 = !DILocation(line: 51, column: 27, scope: !89)
!89 = distinct !DILexicalBlock(scope: !82, file: !10, line: 50, column: 31)
!90 = !DILocation(line: 51, column: 25, scope: !89)
!91 = !DILocation(line: 52, column: 13, scope: !89)
!92 = !DILocation(line: 54, column: 5, scope: !83)
!93 = !DILocation(line: 49, column: 32, scope: !77)
!94 = !DILocation(line: 49, column: 5, scope: !77)
!95 = distinct !{!95, !80, !96}
!96 = !DILocation(line: 54, column: 5, scope: !73)
!97 = !DILocation(line: 57, column: 14, scope: !15)
!98 = !DILocation(line: 57, column: 12, scope: !15)
!99 = !DILocation(line: 59, column: 10, scope: !15)
!100 = !DILocation(line: 59, column: 5, scope: !15)
!101 = !DILocation(line: 61, column: 5, scope: !15)
!102 = !DILocation(line: 63, column: 5, scope: !15)
!103 = !DILocation(line: 64, column: 1, scope: !15)

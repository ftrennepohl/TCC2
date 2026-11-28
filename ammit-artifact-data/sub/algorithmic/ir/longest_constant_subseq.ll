; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_constant_subseq.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_constant_subseq.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %max_len = alloca i32, align 4
  %current_len = alloca i32, align 4
  %prev = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %max_len, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 1, i32* %max_len, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %current_len, metadata !30, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %current_len, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32* %prev, metadata !32, metadata !DIExpression()), !dbg !33
  %1 = load i8**, i8*** %argv.addr, align 8, !dbg !34
  %arrayidx = getelementptr inbounds i8*, i8** %1, i64 1, !dbg !34
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !34
  %call = call i32 @atoi(i8* %2), !dbg !35
  store i32 %call, i32* %prev, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %i, metadata !36, metadata !DIExpression()), !dbg !38
  store i32 2, i32* %i, align 4, !dbg !38
  br label %for.cond, !dbg !39

for.cond:                                         ; preds = %for.inc, %if.end
  %3 = load i32, i32* %i, align 4, !dbg !40
  %4 = load i32, i32* %argc.addr, align 4, !dbg !42
  %cmp1 = icmp slt i32 %3, %4, !dbg !43
  br i1 %cmp1, label %for.body, label %for.end, !dbg !44

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !45, metadata !DIExpression()), !dbg !47
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !48
  %6 = load i32, i32* %i, align 4, !dbg !49
  %idxprom = sext i32 %6 to i64, !dbg !48
  %arrayidx2 = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !48
  %7 = load i8*, i8** %arrayidx2, align 8, !dbg !48
  %call3 = call i32 @atoi(i8* %7), !dbg !50
  store i32 %call3, i32* %value, align 4, !dbg !47
  %8 = load i32, i32* %value, align 4, !dbg !51
  %9 = load i32, i32* %prev, align 4, !dbg !53
  %cmp4 = icmp eq i32 %8, %9, !dbg !54
  br i1 %cmp4, label %if.then5, label %if.else, !dbg !55

if.then5:                                         ; preds = %for.body
  %10 = load i32, i32* %current_len, align 4, !dbg !56
  %11 = sub i32 %10, -600043740
  %12 = add i32 %11, 1
  %13 = add i32 %12, -600043740
  %inc = add nsw i32 %10, 1, !dbg !56
  store i32 %13, i32* %current_len, align 4, !dbg !56
  br label %if.end9, !dbg !58

if.else:                                          ; preds = %for.body
  %14 = load i32, i32* %current_len, align 4, !dbg !59
  %15 = load i32, i32* %max_len, align 4, !dbg !62
  %cmp6 = icmp sgt i32 %14, %15, !dbg !63
  br i1 %cmp6, label %if.then7, label %if.end8, !dbg !64

if.then7:                                         ; preds = %if.else
  %16 = load i32, i32* %current_len, align 4, !dbg !65
  store i32 %16, i32* %max_len, align 4, !dbg !67
  br label %if.end8, !dbg !68

if.end8:                                          ; preds = %if.then7, %if.else
  store i32 1, i32* %current_len, align 4, !dbg !69
  %17 = load i32, i32* %value, align 4, !dbg !70
  store i32 %17, i32* %prev, align 4, !dbg !71
  br label %if.end9

if.end9:                                          ; preds = %if.end8, %if.then5
  br label %for.inc, !dbg !72

for.inc:                                          ; preds = %if.end9
  %18 = load i32, i32* %i, align 4, !dbg !73
  %19 = sub i32 0, 1
  %20 = sub i32 %18, %19
  %inc10 = add nsw i32 %18, 1, !dbg !73
  store i32 %20, i32* %i, align 4, !dbg !73
  br label %for.cond, !dbg !74, !llvm.loop !75

for.end:                                          ; preds = %for.cond
  %21 = load i32, i32* %current_len, align 4, !dbg !77
  %22 = load i32, i32* %max_len, align 4, !dbg !79
  %cmp11 = icmp sgt i32 %21, %22, !dbg !80
  br i1 %cmp11, label %if.then12, label %if.end13, !dbg !81

if.then12:                                        ; preds = %for.end
  %23 = load i32, i32* %current_len, align 4, !dbg !82
  store i32 %23, i32* %max_len, align 4, !dbg !84
  br label %if.end13, !dbg !85

if.end13:                                         ; preds = %if.then12, %for.end
  %24 = load i32, i32* %max_len, align 4, !dbg !86
  store i32 %24, i32* @result, align 4, !dbg !87
  %call14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !88
  store i32 0, i32* %retval, align 4, !dbg !89
  br label %return, !dbg !89

return:                                           ; preds = %if.end13, %if.then
  %25 = load i32, i32* %retval, align 4, !dbg !90
  ret i32 %25, !dbg !90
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_constant_subseq.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/longest_constant_subseq.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 24, type: !13, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 24, type: !7)
!19 = !DILocation(line: 24, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 24, type: !15)
!21 = !DILocation(line: 24, column: 26, scope: !12)
!22 = !DILocation(line: 25, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 25, column: 9)
!24 = !DILocation(line: 25, column: 14, scope: !23)
!25 = !DILocation(line: 25, column: 9, scope: !12)
!26 = !DILocation(line: 26, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 25, column: 20)
!28 = !DILocalVariable(name: "max_len", scope: !12, file: !6, line: 29, type: !7)
!29 = !DILocation(line: 29, column: 9, scope: !12)
!30 = !DILocalVariable(name: "current_len", scope: !12, file: !6, line: 30, type: !7)
!31 = !DILocation(line: 30, column: 9, scope: !12)
!32 = !DILocalVariable(name: "prev", scope: !12, file: !6, line: 32, type: !7)
!33 = !DILocation(line: 32, column: 9, scope: !12)
!34 = !DILocation(line: 32, column: 21, scope: !12)
!35 = !DILocation(line: 32, column: 16, scope: !12)
!36 = !DILocalVariable(name: "i", scope: !37, file: !6, line: 34, type: !7)
!37 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!38 = !DILocation(line: 34, column: 14, scope: !37)
!39 = !DILocation(line: 34, column: 10, scope: !37)
!40 = !DILocation(line: 34, column: 21, scope: !41)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 34, column: 5)
!42 = !DILocation(line: 34, column: 25, scope: !41)
!43 = !DILocation(line: 34, column: 23, scope: !41)
!44 = !DILocation(line: 34, column: 5, scope: !37)
!45 = !DILocalVariable(name: "value", scope: !46, file: !6, line: 35, type: !7)
!46 = distinct !DILexicalBlock(scope: !41, file: !6, line: 34, column: 36)
!47 = !DILocation(line: 35, column: 13, scope: !46)
!48 = !DILocation(line: 35, column: 26, scope: !46)
!49 = !DILocation(line: 35, column: 31, scope: !46)
!50 = !DILocation(line: 35, column: 21, scope: !46)
!51 = !DILocation(line: 36, column: 13, scope: !52)
!52 = distinct !DILexicalBlock(scope: !46, file: !6, line: 36, column: 13)
!53 = !DILocation(line: 36, column: 22, scope: !52)
!54 = !DILocation(line: 36, column: 19, scope: !52)
!55 = !DILocation(line: 36, column: 13, scope: !46)
!56 = !DILocation(line: 37, column: 24, scope: !57)
!57 = distinct !DILexicalBlock(scope: !52, file: !6, line: 36, column: 28)
!58 = !DILocation(line: 38, column: 9, scope: !57)
!59 = !DILocation(line: 39, column: 17, scope: !60)
!60 = distinct !DILexicalBlock(scope: !61, file: !6, line: 39, column: 17)
!61 = distinct !DILexicalBlock(scope: !52, file: !6, line: 38, column: 16)
!62 = !DILocation(line: 39, column: 31, scope: !60)
!63 = !DILocation(line: 39, column: 29, scope: !60)
!64 = !DILocation(line: 39, column: 17, scope: !61)
!65 = !DILocation(line: 40, column: 27, scope: !66)
!66 = distinct !DILexicalBlock(scope: !60, file: !6, line: 39, column: 40)
!67 = !DILocation(line: 40, column: 25, scope: !66)
!68 = !DILocation(line: 41, column: 13, scope: !66)
!69 = !DILocation(line: 42, column: 25, scope: !61)
!70 = !DILocation(line: 43, column: 20, scope: !61)
!71 = !DILocation(line: 43, column: 18, scope: !61)
!72 = !DILocation(line: 45, column: 5, scope: !46)
!73 = !DILocation(line: 34, column: 31, scope: !41)
!74 = !DILocation(line: 34, column: 5, scope: !41)
!75 = distinct !{!75, !44, !76}
!76 = !DILocation(line: 45, column: 5, scope: !37)
!77 = !DILocation(line: 47, column: 9, scope: !78)
!78 = distinct !DILexicalBlock(scope: !12, file: !6, line: 47, column: 9)
!79 = !DILocation(line: 47, column: 23, scope: !78)
!80 = !DILocation(line: 47, column: 21, scope: !78)
!81 = !DILocation(line: 47, column: 9, scope: !12)
!82 = !DILocation(line: 48, column: 19, scope: !83)
!83 = distinct !DILexicalBlock(scope: !78, file: !6, line: 47, column: 32)
!84 = !DILocation(line: 48, column: 17, scope: !83)
!85 = !DILocation(line: 49, column: 5, scope: !83)
!86 = !DILocation(line: 51, column: 14, scope: !12)
!87 = !DILocation(line: 51, column: 12, scope: !12)
!88 = !DILocation(line: 53, column: 5, scope: !12)
!89 = !DILocation(line: 55, column: 5, scope: !12)
!90 = !DILocation(line: 56, column: 1, scope: !12)

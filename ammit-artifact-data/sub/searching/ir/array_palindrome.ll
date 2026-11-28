; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/array_palindrome.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_palindrome.c"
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
  %left = alloca i32, align 4
  %right = alloca i32, align 4
  %is_palindrome = alloca i32, align 4
  %lval = alloca i32, align 4
  %rval = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %left, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 1, i32* %left, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %right, metadata !30, metadata !DIExpression()), !dbg !31
  %1 = load i32, i32* %argc.addr, align 4, !dbg !32
  %2 = sub i32 0, 1
  %3 = add i32 %1, %2
  %sub = sub nsw i32 %1, 1, !dbg !33
  store i32 %3, i32* %right, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32* %is_palindrome, metadata !34, metadata !DIExpression()), !dbg !35
  store i32 1, i32* %is_palindrome, align 4, !dbg !35
  br label %while.cond, !dbg !36

while.cond:                                       ; preds = %if.end7, %if.end
  %4 = load i32, i32* %left, align 4, !dbg !37
  %5 = load i32, i32* %right, align 4, !dbg !38
  %cmp1 = icmp slt i32 %4, %5, !dbg !39
  br i1 %cmp1, label %while.body, label %while.end, !dbg !36

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata i32* %lval, metadata !40, metadata !DIExpression()), !dbg !42
  %6 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %7 = load i32, i32* %left, align 4, !dbg !44
  %idxprom = sext i32 %7 to i64, !dbg !43
  %arrayidx = getelementptr inbounds i8*, i8** %6, i64 %idxprom, !dbg !43
  %8 = load i8*, i8** %arrayidx, align 8, !dbg !43
  %call = call i32 @atoi(i8* %8), !dbg !45
  store i32 %call, i32* %lval, align 4, !dbg !42
  call void @llvm.dbg.declare(metadata i32* %rval, metadata !46, metadata !DIExpression()), !dbg !47
  %9 = load i8**, i8*** %argv.addr, align 8, !dbg !48
  %10 = load i32, i32* %right, align 4, !dbg !49
  %idxprom2 = sext i32 %10 to i64, !dbg !48
  %arrayidx3 = getelementptr inbounds i8*, i8** %9, i64 %idxprom2, !dbg !48
  %11 = load i8*, i8** %arrayidx3, align 8, !dbg !48
  %call4 = call i32 @atoi(i8* %11), !dbg !50
  store i32 %call4, i32* %rval, align 4, !dbg !47
  %12 = load i32, i32* %lval, align 4, !dbg !51
  %13 = load i32, i32* %rval, align 4, !dbg !53
  %cmp5 = icmp ne i32 %12, %13, !dbg !54
  br i1 %cmp5, label %if.then6, label %if.end7, !dbg !55

if.then6:                                         ; preds = %while.body
  store i32 0, i32* %is_palindrome, align 4, !dbg !56
  br label %while.end, !dbg !58

if.end7:                                          ; preds = %while.body
  %14 = load i32, i32* %left, align 4, !dbg !59
  %15 = sub i32 0, 1
  %16 = sub i32 %14, %15
  %inc = add nsw i32 %14, 1, !dbg !59
  store i32 %16, i32* %left, align 4, !dbg !59
  %17 = load i32, i32* %right, align 4, !dbg !60
  %18 = sub i32 0, -1
  %19 = sub i32 %17, %18
  %dec = add nsw i32 %17, -1, !dbg !60
  store i32 %19, i32* %right, align 4, !dbg !60
  br label %while.cond, !dbg !36, !llvm.loop !61

while.end:                                        ; preds = %if.then6, %while.cond
  %20 = load i32, i32* %is_palindrome, align 4, !dbg !63
  store i32 %20, i32* @result, align 4, !dbg !64
  %call8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !65
  store i32 0, i32* %retval, align 4, !dbg !66
  br label %return, !dbg !66

return:                                           ; preds = %while.end, %if.then
  %21 = load i32, i32* %retval, align 4, !dbg !67
  ret i32 %21, !dbg !67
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_palindrome.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/array_palindrome.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 29, type: !13, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 29, type: !7)
!19 = !DILocation(line: 29, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 29, type: !15)
!21 = !DILocation(line: 29, column: 26, scope: !12)
!22 = !DILocation(line: 30, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 9)
!24 = !DILocation(line: 30, column: 14, scope: !23)
!25 = !DILocation(line: 30, column: 9, scope: !12)
!26 = !DILocation(line: 31, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 30, column: 20)
!28 = !DILocalVariable(name: "left", scope: !12, file: !6, line: 34, type: !7)
!29 = !DILocation(line: 34, column: 9, scope: !12)
!30 = !DILocalVariable(name: "right", scope: !12, file: !6, line: 35, type: !7)
!31 = !DILocation(line: 35, column: 9, scope: !12)
!32 = !DILocation(line: 35, column: 17, scope: !12)
!33 = !DILocation(line: 35, column: 22, scope: !12)
!34 = !DILocalVariable(name: "is_palindrome", scope: !12, file: !6, line: 36, type: !7)
!35 = !DILocation(line: 36, column: 9, scope: !12)
!36 = !DILocation(line: 38, column: 5, scope: !12)
!37 = !DILocation(line: 38, column: 12, scope: !12)
!38 = !DILocation(line: 38, column: 19, scope: !12)
!39 = !DILocation(line: 38, column: 17, scope: !12)
!40 = !DILocalVariable(name: "lval", scope: !41, file: !6, line: 39, type: !7)
!41 = distinct !DILexicalBlock(scope: !12, file: !6, line: 38, column: 26)
!42 = !DILocation(line: 39, column: 13, scope: !41)
!43 = !DILocation(line: 39, column: 25, scope: !41)
!44 = !DILocation(line: 39, column: 30, scope: !41)
!45 = !DILocation(line: 39, column: 20, scope: !41)
!46 = !DILocalVariable(name: "rval", scope: !41, file: !6, line: 40, type: !7)
!47 = !DILocation(line: 40, column: 13, scope: !41)
!48 = !DILocation(line: 40, column: 25, scope: !41)
!49 = !DILocation(line: 40, column: 30, scope: !41)
!50 = !DILocation(line: 40, column: 20, scope: !41)
!51 = !DILocation(line: 41, column: 13, scope: !52)
!52 = distinct !DILexicalBlock(scope: !41, file: !6, line: 41, column: 13)
!53 = !DILocation(line: 41, column: 21, scope: !52)
!54 = !DILocation(line: 41, column: 18, scope: !52)
!55 = !DILocation(line: 41, column: 13, scope: !41)
!56 = !DILocation(line: 42, column: 27, scope: !57)
!57 = distinct !DILexicalBlock(scope: !52, file: !6, line: 41, column: 27)
!58 = !DILocation(line: 43, column: 13, scope: !57)
!59 = !DILocation(line: 45, column: 13, scope: !41)
!60 = !DILocation(line: 46, column: 14, scope: !41)
!61 = distinct !{!61, !36, !62}
!62 = !DILocation(line: 47, column: 5, scope: !12)
!63 = !DILocation(line: 50, column: 14, scope: !12)
!64 = !DILocation(line: 50, column: 12, scope: !12)
!65 = !DILocation(line: 52, column: 5, scope: !12)
!66 = !DILocation(line: 54, column: 5, scope: !12)
!67 = !DILocation(line: 55, column: 1, scope: !12)

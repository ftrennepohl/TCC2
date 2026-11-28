; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/min_index.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_index.c"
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
  %min_value = alloca i32, align 4
  %min_index = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %min_value, metadata !28, metadata !DIExpression()), !dbg !29
  %1 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidx = getelementptr inbounds i8*, i8** %1, i64 1, !dbg !30
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !30
  %call = call i32 @atoi(i8* %2), !dbg !31
  store i32 %call, i32* %min_value, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %min_index, metadata !32, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %min_index, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %i, metadata !34, metadata !DIExpression()), !dbg !36
  store i32 2, i32* %i, align 4, !dbg !36
  br label %for.cond, !dbg !37

for.cond:                                         ; preds = %for.inc, %if.end
  %3 = load i32, i32* %i, align 4, !dbg !38
  %4 = load i32, i32* %argc.addr, align 4, !dbg !40
  %cmp1 = icmp slt i32 %3, %4, !dbg !41
  br i1 %cmp1, label %for.body, label %for.end, !dbg !42

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !43, metadata !DIExpression()), !dbg !45
  %5 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %6 = load i32, i32* %i, align 4, !dbg !47
  %idxprom = sext i32 %6 to i64, !dbg !46
  %arrayidx2 = getelementptr inbounds i8*, i8** %5, i64 %idxprom, !dbg !46
  %7 = load i8*, i8** %arrayidx2, align 8, !dbg !46
  %call3 = call i32 @atoi(i8* %7), !dbg !48
  store i32 %call3, i32* %value, align 4, !dbg !45
  %8 = load i32, i32* %value, align 4, !dbg !49
  %9 = load i32, i32* %min_value, align 4, !dbg !51
  %cmp4 = icmp slt i32 %8, %9, !dbg !52
  br i1 %cmp4, label %if.then5, label %if.end6, !dbg !53

if.then5:                                         ; preds = %for.body
  %10 = load i32, i32* %value, align 4, !dbg !54
  store i32 %10, i32* %min_value, align 4, !dbg !56
  %11 = load i32, i32* %i, align 4, !dbg !57
  %12 = sub i32 %11, -462400972
  %13 = sub i32 %12, 1
  %14 = add i32 %13, -462400972
  %sub = sub nsw i32 %11, 1, !dbg !58
  store i32 %14, i32* %min_index, align 4, !dbg !59
  br label %if.end6, !dbg !60

if.end6:                                          ; preds = %if.then5, %for.body
  br label %for.inc, !dbg !61

for.inc:                                          ; preds = %if.end6
  %15 = load i32, i32* %i, align 4, !dbg !62
  %16 = sub i32 0, 1
  %17 = sub i32 %15, %16
  %inc = add nsw i32 %15, 1, !dbg !62
  store i32 %17, i32* %i, align 4, !dbg !62
  br label %for.cond, !dbg !63, !llvm.loop !64

for.end:                                          ; preds = %for.cond
  %18 = load i32, i32* %min_index, align 4, !dbg !66
  store i32 %18, i32* @result, align 4, !dbg !67
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !68
  store i32 0, i32* %retval, align 4, !dbg !69
  br label %return, !dbg !69

return:                                           ; preds = %for.end, %if.then
  %19 = load i32, i32* %retval, align 4, !dbg !70
  ret i32 %19, !dbg !70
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_index.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/min_index.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "min_value", scope: !12, file: !6, line: 26, type: !7)
!29 = !DILocation(line: 26, column: 9, scope: !12)
!30 = !DILocation(line: 26, column: 26, scope: !12)
!31 = !DILocation(line: 26, column: 21, scope: !12)
!32 = !DILocalVariable(name: "min_index", scope: !12, file: !6, line: 27, type: !7)
!33 = !DILocation(line: 27, column: 9, scope: !12)
!34 = !DILocalVariable(name: "i", scope: !35, file: !6, line: 29, type: !7)
!35 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 5)
!36 = !DILocation(line: 29, column: 14, scope: !35)
!37 = !DILocation(line: 29, column: 10, scope: !35)
!38 = !DILocation(line: 29, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 29, column: 5)
!40 = !DILocation(line: 29, column: 25, scope: !39)
!41 = !DILocation(line: 29, column: 23, scope: !39)
!42 = !DILocation(line: 29, column: 5, scope: !35)
!43 = !DILocalVariable(name: "value", scope: !44, file: !6, line: 30, type: !7)
!44 = distinct !DILexicalBlock(scope: !39, file: !6, line: 29, column: 36)
!45 = !DILocation(line: 30, column: 13, scope: !44)
!46 = !DILocation(line: 30, column: 26, scope: !44)
!47 = !DILocation(line: 30, column: 31, scope: !44)
!48 = !DILocation(line: 30, column: 21, scope: !44)
!49 = !DILocation(line: 31, column: 13, scope: !50)
!50 = distinct !DILexicalBlock(scope: !44, file: !6, line: 31, column: 13)
!51 = !DILocation(line: 31, column: 21, scope: !50)
!52 = !DILocation(line: 31, column: 19, scope: !50)
!53 = !DILocation(line: 31, column: 13, scope: !44)
!54 = !DILocation(line: 32, column: 25, scope: !55)
!55 = distinct !DILexicalBlock(scope: !50, file: !6, line: 31, column: 32)
!56 = !DILocation(line: 32, column: 23, scope: !55)
!57 = !DILocation(line: 33, column: 25, scope: !55)
!58 = !DILocation(line: 33, column: 27, scope: !55)
!59 = !DILocation(line: 33, column: 23, scope: !55)
!60 = !DILocation(line: 34, column: 9, scope: !55)
!61 = !DILocation(line: 35, column: 5, scope: !44)
!62 = !DILocation(line: 29, column: 31, scope: !39)
!63 = !DILocation(line: 29, column: 5, scope: !39)
!64 = distinct !{!64, !42, !65}
!65 = !DILocation(line: 35, column: 5, scope: !35)
!66 = !DILocation(line: 37, column: 14, scope: !12)
!67 = !DILocation(line: 37, column: 12, scope: !12)
!68 = !DILocation(line: 39, column: 5, scope: !12)
!69 = !DILocation(line: 40, column: 5, scope: !12)
!70 = !DILocation(line: 41, column: 1, scope: !12)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/midrange.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/midrange.c"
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
  %min = alloca i32, align 4
  %max = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %midrange = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %min, metadata !28, metadata !DIExpression()), !dbg !29
  %1 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidx = getelementptr inbounds i8*, i8** %1, i64 1, !dbg !30
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !30
  %call = call i32 @atoi(i8* %2), !dbg !31
  store i32 %call, i32* %min, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %max, metadata !32, metadata !DIExpression()), !dbg !33
  %3 = load i32, i32* %min, align 4, !dbg !34
  store i32 %3, i32* %max, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  store i32 2, i32* %i, align 4, !dbg !37
  br label %for.cond, !dbg !38

for.cond:                                         ; preds = %for.inc, %if.end
  %4 = load i32, i32* %i, align 4, !dbg !39
  %5 = load i32, i32* %argc.addr, align 4, !dbg !41
  %cmp1 = icmp slt i32 %4, %5, !dbg !42
  br i1 %cmp1, label %for.body, label %for.end, !dbg !43

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !44, metadata !DIExpression()), !dbg !46
  %6 = load i8**, i8*** %argv.addr, align 8, !dbg !47
  %7 = load i32, i32* %i, align 4, !dbg !48
  %idxprom = sext i32 %7 to i64, !dbg !47
  %arrayidx2 = getelementptr inbounds i8*, i8** %6, i64 %idxprom, !dbg !47
  %8 = load i8*, i8** %arrayidx2, align 8, !dbg !47
  %call3 = call i32 @atoi(i8* %8), !dbg !49
  store i32 %call3, i32* %value, align 4, !dbg !46
  %9 = load i32, i32* %value, align 4, !dbg !50
  %10 = load i32, i32* %min, align 4, !dbg !52
  %cmp4 = icmp slt i32 %9, %10, !dbg !53
  br i1 %cmp4, label %if.then5, label %if.else, !dbg !54

if.then5:                                         ; preds = %for.body
  %11 = load i32, i32* %value, align 4, !dbg !55
  store i32 %11, i32* %min, align 4, !dbg !57
  br label %if.end9, !dbg !58

if.else:                                          ; preds = %for.body
  %12 = load i32, i32* %value, align 4, !dbg !59
  %13 = load i32, i32* %max, align 4, !dbg !61
  %cmp6 = icmp sgt i32 %12, %13, !dbg !62
  br i1 %cmp6, label %if.then7, label %if.end8, !dbg !63

if.then7:                                         ; preds = %if.else
  %14 = load i32, i32* %value, align 4, !dbg !64
  store i32 %14, i32* %max, align 4, !dbg !66
  br label %if.end8, !dbg !67

if.end8:                                          ; preds = %if.then7, %if.else
  br label %if.end9

if.end9:                                          ; preds = %if.end8, %if.then5
  br label %for.inc, !dbg !68

for.inc:                                          ; preds = %if.end9
  %15 = load i32, i32* %i, align 4, !dbg !69
  %16 = sub i32 %15, -1557519007
  %17 = add i32 %16, 1
  %18 = add i32 %17, -1557519007
  %inc = add nsw i32 %15, 1, !dbg !69
  store i32 %18, i32* %i, align 4, !dbg !69
  br label %for.cond, !dbg !70, !llvm.loop !71

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %midrange, metadata !73, metadata !DIExpression()), !dbg !74
  %19 = load i32, i32* %min, align 4, !dbg !75
  %20 = load i32, i32* %max, align 4, !dbg !76
  %21 = add i32 %19, 1736314476
  %22 = add i32 %21, %20
  %23 = sub i32 %22, 1736314476
  %add = add nsw i32 %19, %20, !dbg !77
  %div = sdiv i32 %23, 2, !dbg !78
  store i32 %div, i32* %midrange, align 4, !dbg !74
  %24 = load i32, i32* %midrange, align 4, !dbg !79
  store i32 %24, i32* @result, align 4, !dbg !80
  %call10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !81
  store i32 0, i32* %retval, align 4, !dbg !82
  br label %return, !dbg !82

return:                                           ; preds = %for.end, %if.then
  %25 = load i32, i32* %retval, align 4, !dbg !83
  ret i32 %25, !dbg !83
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/midrange.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/midrange.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!19 = !DILocation(line: 22, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 22, type: !15)
!21 = !DILocation(line: 22, column: 26, scope: !12)
!22 = !DILocation(line: 23, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!24 = !DILocation(line: 23, column: 14, scope: !23)
!25 = !DILocation(line: 23, column: 9, scope: !12)
!26 = !DILocation(line: 24, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 23, column: 20)
!28 = !DILocalVariable(name: "min", scope: !12, file: !6, line: 27, type: !7)
!29 = !DILocation(line: 27, column: 9, scope: !12)
!30 = !DILocation(line: 27, column: 20, scope: !12)
!31 = !DILocation(line: 27, column: 15, scope: !12)
!32 = !DILocalVariable(name: "max", scope: !12, file: !6, line: 28, type: !7)
!33 = !DILocation(line: 28, column: 9, scope: !12)
!34 = !DILocation(line: 28, column: 15, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 30, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 5)
!37 = !DILocation(line: 30, column: 14, scope: !36)
!38 = !DILocation(line: 30, column: 10, scope: !36)
!39 = !DILocation(line: 30, column: 21, scope: !40)
!40 = distinct !DILexicalBlock(scope: !36, file: !6, line: 30, column: 5)
!41 = !DILocation(line: 30, column: 25, scope: !40)
!42 = !DILocation(line: 30, column: 23, scope: !40)
!43 = !DILocation(line: 30, column: 5, scope: !36)
!44 = !DILocalVariable(name: "value", scope: !45, file: !6, line: 31, type: !7)
!45 = distinct !DILexicalBlock(scope: !40, file: !6, line: 30, column: 36)
!46 = !DILocation(line: 31, column: 13, scope: !45)
!47 = !DILocation(line: 31, column: 26, scope: !45)
!48 = !DILocation(line: 31, column: 31, scope: !45)
!49 = !DILocation(line: 31, column: 21, scope: !45)
!50 = !DILocation(line: 32, column: 13, scope: !51)
!51 = distinct !DILexicalBlock(scope: !45, file: !6, line: 32, column: 13)
!52 = !DILocation(line: 32, column: 21, scope: !51)
!53 = !DILocation(line: 32, column: 19, scope: !51)
!54 = !DILocation(line: 32, column: 13, scope: !45)
!55 = !DILocation(line: 33, column: 19, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !6, line: 32, column: 26)
!57 = !DILocation(line: 33, column: 17, scope: !56)
!58 = !DILocation(line: 34, column: 9, scope: !56)
!59 = !DILocation(line: 34, column: 20, scope: !60)
!60 = distinct !DILexicalBlock(scope: !51, file: !6, line: 34, column: 20)
!61 = !DILocation(line: 34, column: 28, scope: !60)
!62 = !DILocation(line: 34, column: 26, scope: !60)
!63 = !DILocation(line: 34, column: 20, scope: !51)
!64 = !DILocation(line: 35, column: 19, scope: !65)
!65 = distinct !DILexicalBlock(scope: !60, file: !6, line: 34, column: 33)
!66 = !DILocation(line: 35, column: 17, scope: !65)
!67 = !DILocation(line: 36, column: 9, scope: !65)
!68 = !DILocation(line: 37, column: 5, scope: !45)
!69 = !DILocation(line: 30, column: 31, scope: !40)
!70 = !DILocation(line: 30, column: 5, scope: !40)
!71 = distinct !{!71, !43, !72}
!72 = !DILocation(line: 37, column: 5, scope: !36)
!73 = !DILocalVariable(name: "midrange", scope: !12, file: !6, line: 39, type: !7)
!74 = !DILocation(line: 39, column: 9, scope: !12)
!75 = !DILocation(line: 39, column: 21, scope: !12)
!76 = !DILocation(line: 39, column: 27, scope: !12)
!77 = !DILocation(line: 39, column: 25, scope: !12)
!78 = !DILocation(line: 39, column: 32, scope: !12)
!79 = !DILocation(line: 42, column: 14, scope: !12)
!80 = !DILocation(line: 42, column: 12, scope: !12)
!81 = !DILocation(line: 44, column: 5, scope: !12)
!82 = !DILocation(line: 46, column: 5, scope: !12)
!83 = !DILocation(line: 47, column: 1, scope: !12)

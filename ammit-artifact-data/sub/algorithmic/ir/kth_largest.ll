; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_largest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_largest.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !14 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !21, metadata !DIExpression()), !dbg !22
  %0 = load i32*, i32** %a.addr, align 8, !dbg !23
  %1 = load i32, i32* %0, align 4, !dbg !24
  store i32 %1, i32* %tmp, align 4, !dbg !22
  %2 = load i32*, i32** %b.addr, align 8, !dbg !25
  %3 = load i32, i32* %2, align 4, !dbg !26
  %4 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %3, i32* %4, align 4, !dbg !28
  %5 = load i32, i32* %tmp, align 4, !dbg !29
  %6 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %5, i32* %6, align 4, !dbg !31
  ret void, !dbg !32
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @bubble_sort_desc(i32* %arr, i32 %n) #0 !dbg !33 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !36, metadata !DIExpression()), !dbg !37
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !38, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.declare(metadata i32* %i, metadata !40, metadata !DIExpression()), !dbg !42
  store i32 0, i32* %i, align 4, !dbg !42
  br label %for.cond, !dbg !43

for.cond:                                         ; preds = %for.inc14, %entry
  %0 = load i32, i32* %i, align 4, !dbg !44
  %1 = load i32, i32* %n.addr, align 4, !dbg !46
  %2 = sub i32 %1, -404091434
  %3 = sub i32 %2, 1
  %4 = add i32 %3, -404091434
  %sub = sub nsw i32 %1, 1, !dbg !47
  %cmp = icmp slt i32 %0, %4, !dbg !48
  br i1 %cmp, label %for.body, label %for.end16, !dbg !49

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %j, metadata !50, metadata !DIExpression()), !dbg !53
  store i32 0, i32* %j, align 4, !dbg !53
  br label %for.cond1, !dbg !54

for.cond1:                                        ; preds = %for.inc, %for.body
  %5 = load i32, i32* %j, align 4, !dbg !55
  %6 = load i32, i32* %n.addr, align 4, !dbg !57
  %7 = load i32, i32* %i, align 4, !dbg !58
  %8 = add i32 %6, -1670794807
  %9 = sub i32 %8, %7
  %10 = sub i32 %9, -1670794807
  %sub2 = sub nsw i32 %6, %7, !dbg !59
  %11 = sub i32 0, 1
  %12 = add i32 %10, %11
  %sub3 = sub nsw i32 %10, 1, !dbg !60
  %cmp4 = icmp slt i32 %5, %12, !dbg !61
  br i1 %cmp4, label %for.body5, label %for.end, !dbg !62

for.body5:                                        ; preds = %for.cond1
  %13 = load i32*, i32** %arr.addr, align 8, !dbg !63
  %14 = load i32, i32* %j, align 4, !dbg !66
  %idxprom = sext i32 %14 to i64, !dbg !63
  %arrayidx = getelementptr inbounds i32, i32* %13, i64 %idxprom, !dbg !63
  %15 = load i32, i32* %arrayidx, align 4, !dbg !63
  %16 = load i32*, i32** %arr.addr, align 8, !dbg !67
  %17 = load i32, i32* %j, align 4, !dbg !68
  %18 = sub i32 %17, -693504002
  %19 = add i32 %18, 1
  %20 = add i32 %19, -693504002
  %add = add nsw i32 %17, 1, !dbg !69
  %idxprom6 = sext i32 %20 to i64, !dbg !67
  %arrayidx7 = getelementptr inbounds i32, i32* %16, i64 %idxprom6, !dbg !67
  %21 = load i32, i32* %arrayidx7, align 4, !dbg !67
  %cmp8 = icmp slt i32 %15, %21, !dbg !70
  br i1 %cmp8, label %if.then, label %if.end, !dbg !71

if.then:                                          ; preds = %for.body5
  %22 = load i32*, i32** %arr.addr, align 8, !dbg !72
  %23 = load i32, i32* %j, align 4, !dbg !74
  %idxprom9 = sext i32 %23 to i64, !dbg !72
  %arrayidx10 = getelementptr inbounds i32, i32* %22, i64 %idxprom9, !dbg !72
  %24 = load i32*, i32** %arr.addr, align 8, !dbg !75
  %25 = load i32, i32* %j, align 4, !dbg !76
  %26 = sub i32 %25, 1292061337
  %27 = add i32 %26, 1
  %28 = add i32 %27, 1292061337
  %add11 = add nsw i32 %25, 1, !dbg !77
  %idxprom12 = sext i32 %28 to i64, !dbg !75
  %arrayidx13 = getelementptr inbounds i32, i32* %24, i64 %idxprom12, !dbg !75
  call void @swap(i32* %arrayidx10, i32* %arrayidx13), !dbg !78
  br label %if.end, !dbg !79

if.end:                                           ; preds = %if.then, %for.body5
  br label %for.inc, !dbg !80

for.inc:                                          ; preds = %if.end
  %29 = load i32, i32* %j, align 4, !dbg !81
  %30 = add i32 %29, 193181516
  %31 = add i32 %30, 1
  %32 = sub i32 %31, 193181516
  %inc = add nsw i32 %29, 1, !dbg !81
  store i32 %32, i32* %j, align 4, !dbg !81
  br label %for.cond1, !dbg !82, !llvm.loop !83

for.end:                                          ; preds = %for.cond1
  br label %for.inc14, !dbg !85

for.inc14:                                        ; preds = %for.end
  %33 = load i32, i32* %i, align 4, !dbg !86
  %34 = add i32 %33, -1600136713
  %35 = add i32 %34, 1
  %36 = sub i32 %35, -1600136713
  %inc15 = add nsw i32 %33, 1, !dbg !86
  store i32 %36, i32* %i, align 4, !dbg !86
  br label %for.cond, !dbg !87, !llvm.loop !88

for.end16:                                        ; preds = %for.cond
  ret void, !dbg !90
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !91 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %k = alloca i32, align 4
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %kth = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !97, metadata !DIExpression()), !dbg !98
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !99, metadata !DIExpression()), !dbg !100
  %0 = load i32, i32* %argc.addr, align 4, !dbg !101
  %cmp = icmp sle i32 %0, 2, !dbg !103
  br i1 %cmp, label %if.then, label %if.end, !dbg !104

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !105
  br label %return, !dbg !105

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %k, metadata !107, metadata !DIExpression()), !dbg !108
  %1 = load i8**, i8*** %argv.addr, align 8, !dbg !109
  %arrayidx = getelementptr inbounds i8*, i8** %1, i64 1, !dbg !109
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !109
  %call = call i32 @atoi(i8* %2), !dbg !110
  store i32 %call, i32* %k, align 4, !dbg !108
  call void @llvm.dbg.declare(metadata i32* %n, metadata !111, metadata !DIExpression()), !dbg !112
  %3 = load i32, i32* %argc.addr, align 4, !dbg !113
  %4 = sub i32 0, 2
  %5 = add i32 %3, %4
  %sub = sub nsw i32 %3, 2, !dbg !114
  store i32 %5, i32* %n, align 4, !dbg !112
  %6 = load i32, i32* %k, align 4, !dbg !115
  %cmp1 = icmp slt i32 %6, 1, !dbg !117
  br i1 %cmp1, label %if.then3, label %lor.lhs.false, !dbg !118

lor.lhs.false:                                    ; preds = %if.end
  %7 = load i32, i32* %k, align 4, !dbg !119
  %8 = load i32, i32* %n, align 4, !dbg !120
  %cmp2 = icmp sgt i32 %7, %8, !dbg !121
  br i1 %cmp2, label %if.then3, label %if.end4, !dbg !122

if.then3:                                         ; preds = %lor.lhs.false, %if.end
  store i32 1, i32* %retval, align 4, !dbg !123
  br label %return, !dbg !123

if.end4:                                          ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !125, metadata !DIExpression()), !dbg !126
  %9 = load i32, i32* %n, align 4, !dbg !127
  %conv = sext i32 %9 to i64, !dbg !127
  %mul = mul i64 %conv, 4, !dbg !128
  %call5 = call i8* @malloc(i64 %mul), !dbg !129
  %10 = bitcast i8* %call5 to i32*, !dbg !130
  store i32* %10, i32** %arr, align 8, !dbg !126
  %11 = load i32*, i32** %arr, align 8, !dbg !131
  %tobool = icmp ne i32* %11, null, !dbg !131
  br i1 %tobool, label %if.end7, label %if.then6, !dbg !133

if.then6:                                         ; preds = %if.end4
  store i32 1, i32* %retval, align 4, !dbg !134
  br label %return, !dbg !134

if.end7:                                          ; preds = %if.end4
  call void @llvm.dbg.declare(metadata i32* %i, metadata !136, metadata !DIExpression()), !dbg !138
  store i32 0, i32* %i, align 4, !dbg !138
  br label %for.cond, !dbg !139

for.cond:                                         ; preds = %for.inc, %if.end7
  %12 = load i32, i32* %i, align 4, !dbg !140
  %13 = load i32, i32* %n, align 4, !dbg !142
  %cmp8 = icmp slt i32 %12, %13, !dbg !143
  br i1 %cmp8, label %for.body, label %for.end, !dbg !144

for.body:                                         ; preds = %for.cond
  %14 = load i8**, i8*** %argv.addr, align 8, !dbg !145
  %15 = load i32, i32* %i, align 4, !dbg !147
  %16 = sub i32 0, %15
  %17 = sub i32 0, 2
  %18 = add i32 %16, %17
  %19 = sub i32 0, %18
  %add = add nsw i32 %15, 2, !dbg !148
  %idxprom = sext i32 %19 to i64, !dbg !145
  %arrayidx10 = getelementptr inbounds i8*, i8** %14, i64 %idxprom, !dbg !145
  %20 = load i8*, i8** %arrayidx10, align 8, !dbg !145
  %call11 = call i32 @atoi(i8* %20), !dbg !149
  %21 = load i32*, i32** %arr, align 8, !dbg !150
  %22 = load i32, i32* %i, align 4, !dbg !151
  %idxprom12 = sext i32 %22 to i64, !dbg !150
  %arrayidx13 = getelementptr inbounds i32, i32* %21, i64 %idxprom12, !dbg !150
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !152
  br label %for.inc, !dbg !153

for.inc:                                          ; preds = %for.body
  %23 = load i32, i32* %i, align 4, !dbg !154
  %24 = sub i32 0, 1
  %25 = sub i32 %23, %24
  %inc = add nsw i32 %23, 1, !dbg !154
  store i32 %25, i32* %i, align 4, !dbg !154
  br label %for.cond, !dbg !155, !llvm.loop !156

for.end:                                          ; preds = %for.cond
  %26 = load i32*, i32** %arr, align 8, !dbg !158
  %27 = load i32, i32* %n, align 4, !dbg !159
  call void @bubble_sort_desc(i32* %26, i32 %27), !dbg !160
  call void @llvm.dbg.declare(metadata i32* %kth, metadata !161, metadata !DIExpression()), !dbg !162
  %28 = load i32*, i32** %arr, align 8, !dbg !163
  %29 = load i32, i32* %k, align 4, !dbg !164
  %30 = add i32 %29, -1700578620
  %31 = sub i32 %30, 1
  %32 = sub i32 %31, -1700578620
  %sub14 = sub nsw i32 %29, 1, !dbg !165
  %idxprom15 = sext i32 %32 to i64, !dbg !163
  %arrayidx16 = getelementptr inbounds i32, i32* %28, i64 %idxprom15, !dbg !163
  %33 = load i32, i32* %arrayidx16, align 4, !dbg !163
  store i32 %33, i32* %kth, align 4, !dbg !162
  %34 = load i32, i32* %kth, align 4, !dbg !166
  store i32 %34, i32* @result, align 4, !dbg !167
  %35 = load i32*, i32** %arr, align 8, !dbg !168
  %36 = bitcast i32* %35 to i8*, !dbg !168
  call void @free(i8* %36), !dbg !169
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !170
  store i32 0, i32* %retval, align 4, !dbg !171
  br label %return, !dbg !171

return:                                           ; preds = %for.end, %if.then6, %if.then3, %if.then
  %37 = load i32, i32* %retval, align 4, !dbg !172
  ret i32 %37, !dbg !172
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i8* @malloc(i64) #2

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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_largest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/kth_largest.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !6, !6}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 24, type: !6)
!18 = !DILocation(line: 24, column: 16, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 24, type: !6)
!20 = !DILocation(line: 24, column: 24, scope: !14)
!21 = !DILocalVariable(name: "tmp", scope: !14, file: !9, line: 25, type: !7)
!22 = !DILocation(line: 25, column: 9, scope: !14)
!23 = !DILocation(line: 25, column: 16, scope: !14)
!24 = !DILocation(line: 25, column: 15, scope: !14)
!25 = !DILocation(line: 26, column: 11, scope: !14)
!26 = !DILocation(line: 26, column: 10, scope: !14)
!27 = !DILocation(line: 26, column: 6, scope: !14)
!28 = !DILocation(line: 26, column: 8, scope: !14)
!29 = !DILocation(line: 27, column: 10, scope: !14)
!30 = !DILocation(line: 27, column: 6, scope: !14)
!31 = !DILocation(line: 27, column: 8, scope: !14)
!32 = !DILocation(line: 28, column: 1, scope: !14)
!33 = distinct !DISubprogram(name: "bubble_sort_desc", scope: !9, file: !9, line: 30, type: !34, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!34 = !DISubroutineType(types: !35)
!35 = !{null, !6, !7}
!36 = !DILocalVariable(name: "arr", arg: 1, scope: !33, file: !9, line: 30, type: !6)
!37 = !DILocation(line: 30, column: 27, scope: !33)
!38 = !DILocalVariable(name: "n", arg: 2, scope: !33, file: !9, line: 30, type: !7)
!39 = !DILocation(line: 30, column: 38, scope: !33)
!40 = !DILocalVariable(name: "i", scope: !41, file: !9, line: 31, type: !7)
!41 = distinct !DILexicalBlock(scope: !33, file: !9, line: 31, column: 5)
!42 = !DILocation(line: 31, column: 14, scope: !41)
!43 = !DILocation(line: 31, column: 10, scope: !41)
!44 = !DILocation(line: 31, column: 21, scope: !45)
!45 = distinct !DILexicalBlock(scope: !41, file: !9, line: 31, column: 5)
!46 = !DILocation(line: 31, column: 25, scope: !45)
!47 = !DILocation(line: 31, column: 27, scope: !45)
!48 = !DILocation(line: 31, column: 23, scope: !45)
!49 = !DILocation(line: 31, column: 5, scope: !41)
!50 = !DILocalVariable(name: "j", scope: !51, file: !9, line: 32, type: !7)
!51 = distinct !DILexicalBlock(scope: !52, file: !9, line: 32, column: 9)
!52 = distinct !DILexicalBlock(scope: !45, file: !9, line: 31, column: 37)
!53 = !DILocation(line: 32, column: 18, scope: !51)
!54 = !DILocation(line: 32, column: 14, scope: !51)
!55 = !DILocation(line: 32, column: 25, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !9, line: 32, column: 9)
!57 = !DILocation(line: 32, column: 29, scope: !56)
!58 = !DILocation(line: 32, column: 33, scope: !56)
!59 = !DILocation(line: 32, column: 31, scope: !56)
!60 = !DILocation(line: 32, column: 35, scope: !56)
!61 = !DILocation(line: 32, column: 27, scope: !56)
!62 = !DILocation(line: 32, column: 9, scope: !51)
!63 = !DILocation(line: 33, column: 17, scope: !64)
!64 = distinct !DILexicalBlock(scope: !65, file: !9, line: 33, column: 17)
!65 = distinct !DILexicalBlock(scope: !56, file: !9, line: 32, column: 45)
!66 = !DILocation(line: 33, column: 21, scope: !64)
!67 = !DILocation(line: 33, column: 26, scope: !64)
!68 = !DILocation(line: 33, column: 30, scope: !64)
!69 = !DILocation(line: 33, column: 32, scope: !64)
!70 = !DILocation(line: 33, column: 24, scope: !64)
!71 = !DILocation(line: 33, column: 17, scope: !65)
!72 = !DILocation(line: 34, column: 23, scope: !73)
!73 = distinct !DILexicalBlock(scope: !64, file: !9, line: 33, column: 38)
!74 = !DILocation(line: 34, column: 27, scope: !73)
!75 = !DILocation(line: 34, column: 32, scope: !73)
!76 = !DILocation(line: 34, column: 36, scope: !73)
!77 = !DILocation(line: 34, column: 38, scope: !73)
!78 = !DILocation(line: 34, column: 17, scope: !73)
!79 = !DILocation(line: 35, column: 13, scope: !73)
!80 = !DILocation(line: 36, column: 9, scope: !65)
!81 = !DILocation(line: 32, column: 40, scope: !56)
!82 = !DILocation(line: 32, column: 9, scope: !56)
!83 = distinct !{!83, !62, !84}
!84 = !DILocation(line: 36, column: 9, scope: !51)
!85 = !DILocation(line: 37, column: 5, scope: !52)
!86 = !DILocation(line: 31, column: 32, scope: !45)
!87 = !DILocation(line: 31, column: 5, scope: !45)
!88 = distinct !{!88, !49, !89}
!89 = !DILocation(line: 37, column: 5, scope: !41)
!90 = !DILocation(line: 38, column: 1, scope: !33)
!91 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 40, type: !92, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!92 = !DISubroutineType(types: !93)
!93 = !{!7, !7, !94}
!94 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !95, size: 64)
!95 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 64)
!96 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!97 = !DILocalVariable(name: "argc", arg: 1, scope: !91, file: !9, line: 40, type: !7)
!98 = !DILocation(line: 40, column: 14, scope: !91)
!99 = !DILocalVariable(name: "argv", arg: 2, scope: !91, file: !9, line: 40, type: !94)
!100 = !DILocation(line: 40, column: 26, scope: !91)
!101 = !DILocation(line: 41, column: 9, scope: !102)
!102 = distinct !DILexicalBlock(scope: !91, file: !9, line: 41, column: 9)
!103 = !DILocation(line: 41, column: 14, scope: !102)
!104 = !DILocation(line: 41, column: 9, scope: !91)
!105 = !DILocation(line: 42, column: 9, scope: !106)
!106 = distinct !DILexicalBlock(scope: !102, file: !9, line: 41, column: 20)
!107 = !DILocalVariable(name: "k", scope: !91, file: !9, line: 45, type: !7)
!108 = !DILocation(line: 45, column: 9, scope: !91)
!109 = !DILocation(line: 45, column: 18, scope: !91)
!110 = !DILocation(line: 45, column: 13, scope: !91)
!111 = !DILocalVariable(name: "n", scope: !91, file: !9, line: 46, type: !7)
!112 = !DILocation(line: 46, column: 9, scope: !91)
!113 = !DILocation(line: 46, column: 13, scope: !91)
!114 = !DILocation(line: 46, column: 18, scope: !91)
!115 = !DILocation(line: 48, column: 9, scope: !116)
!116 = distinct !DILexicalBlock(scope: !91, file: !9, line: 48, column: 9)
!117 = !DILocation(line: 48, column: 11, scope: !116)
!118 = !DILocation(line: 48, column: 15, scope: !116)
!119 = !DILocation(line: 48, column: 18, scope: !116)
!120 = !DILocation(line: 48, column: 22, scope: !116)
!121 = !DILocation(line: 48, column: 20, scope: !116)
!122 = !DILocation(line: 48, column: 9, scope: !91)
!123 = !DILocation(line: 49, column: 9, scope: !124)
!124 = distinct !DILexicalBlock(scope: !116, file: !9, line: 48, column: 25)
!125 = !DILocalVariable(name: "arr", scope: !91, file: !9, line: 52, type: !6)
!126 = !DILocation(line: 52, column: 10, scope: !91)
!127 = !DILocation(line: 52, column: 30, scope: !91)
!128 = !DILocation(line: 52, column: 32, scope: !91)
!129 = !DILocation(line: 52, column: 23, scope: !91)
!130 = !DILocation(line: 52, column: 16, scope: !91)
!131 = !DILocation(line: 53, column: 10, scope: !132)
!132 = distinct !DILexicalBlock(scope: !91, file: !9, line: 53, column: 9)
!133 = !DILocation(line: 53, column: 9, scope: !91)
!134 = !DILocation(line: 54, column: 9, scope: !135)
!135 = distinct !DILexicalBlock(scope: !132, file: !9, line: 53, column: 15)
!136 = !DILocalVariable(name: "i", scope: !137, file: !9, line: 57, type: !7)
!137 = distinct !DILexicalBlock(scope: !91, file: !9, line: 57, column: 5)
!138 = !DILocation(line: 57, column: 14, scope: !137)
!139 = !DILocation(line: 57, column: 10, scope: !137)
!140 = !DILocation(line: 57, column: 21, scope: !141)
!141 = distinct !DILexicalBlock(scope: !137, file: !9, line: 57, column: 5)
!142 = !DILocation(line: 57, column: 25, scope: !141)
!143 = !DILocation(line: 57, column: 23, scope: !141)
!144 = !DILocation(line: 57, column: 5, scope: !137)
!145 = !DILocation(line: 58, column: 23, scope: !146)
!146 = distinct !DILexicalBlock(scope: !141, file: !9, line: 57, column: 33)
!147 = !DILocation(line: 58, column: 28, scope: !146)
!148 = !DILocation(line: 58, column: 30, scope: !146)
!149 = !DILocation(line: 58, column: 18, scope: !146)
!150 = !DILocation(line: 58, column: 9, scope: !146)
!151 = !DILocation(line: 58, column: 13, scope: !146)
!152 = !DILocation(line: 58, column: 16, scope: !146)
!153 = !DILocation(line: 59, column: 5, scope: !146)
!154 = !DILocation(line: 57, column: 28, scope: !141)
!155 = !DILocation(line: 57, column: 5, scope: !141)
!156 = distinct !{!156, !144, !157}
!157 = !DILocation(line: 59, column: 5, scope: !137)
!158 = !DILocation(line: 61, column: 22, scope: !91)
!159 = !DILocation(line: 61, column: 27, scope: !91)
!160 = !DILocation(line: 61, column: 5, scope: !91)
!161 = !DILocalVariable(name: "kth", scope: !91, file: !9, line: 63, type: !7)
!162 = !DILocation(line: 63, column: 9, scope: !91)
!163 = !DILocation(line: 63, column: 15, scope: !91)
!164 = !DILocation(line: 63, column: 19, scope: !91)
!165 = !DILocation(line: 63, column: 21, scope: !91)
!166 = !DILocation(line: 65, column: 14, scope: !91)
!167 = !DILocation(line: 65, column: 12, scope: !91)
!168 = !DILocation(line: 67, column: 10, scope: !91)
!169 = !DILocation(line: 67, column: 5, scope: !91)
!170 = !DILocation(line: 69, column: 5, scope: !91)
!171 = !DILocation(line: 70, column: 5, scope: !91)
!172 = !DILocation(line: 71, column: 1, scope: !91)

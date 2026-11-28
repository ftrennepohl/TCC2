; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c"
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
  %2 = sub i32 %1, 252610982
  %3 = sub i32 %2, 1
  %4 = add i32 %3, 252610982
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
  %12 = add i32 %11, -1765187076
  %13 = add i32 %12, 1
  %14 = sub i32 %13, -1765187076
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
  %19 = sub i32 0, 1
  %20 = sub i32 %18, %19
  %inc = add nsw i32 %18, 1, !dbg !64
  store i32 %20, i32* %i, align 4, !dbg !64
  br label %for.cond, !dbg !65, !llvm.loop !66

for.end:                                          ; preds = %for.cond
  %21 = load i32*, i32** %data, align 8, !dbg !68
  %22 = load i32, i32* %n, align 4, !dbg !69
  call void @pancake_sort(i32* %21, i32 %22), !dbg !70
  %23 = load i32*, i32** %data, align 8, !dbg !71
  %arrayidx8 = getelementptr inbounds i32, i32* %23, i64 0, !dbg !71
  %24 = load i32, i32* %arrayidx8, align 4, !dbg !71
  store i32 %24, i32* @result, align 4, !dbg !72
  %25 = load i32*, i32** %data, align 8, !dbg !73
  %26 = bitcast i32* %25 to i8*, !dbg !73
  call void @free(i8* %26), !dbg !74
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !75
  store i32 0, i32* %retval, align 4, !dbg !76
  br label %return, !dbg !76

return:                                           ; preds = %for.end, %if.then1, %if.then
  %27 = load i32, i32* %retval, align 4, !dbg !77
  ret i32 %27, !dbg !77
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal void @pancake_sort(i32* %arr, i32 %n) #0 !dbg !78 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %curr_size = alloca i32, align 4
  %max_idx = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !81, metadata !DIExpression()), !dbg !82
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !83, metadata !DIExpression()), !dbg !84
  call void @llvm.dbg.declare(metadata i32* %curr_size, metadata !85, metadata !DIExpression()), !dbg !87
  %0 = load i32, i32* %n.addr, align 4, !dbg !88
  store i32 %0, i32* %curr_size, align 4, !dbg !87
  br label %for.cond, !dbg !89

for.cond:                                         ; preds = %for.inc, %entry
  %1 = load i32, i32* %curr_size, align 4, !dbg !90
  %cmp = icmp sgt i32 %1, 1, !dbg !92
  br i1 %cmp, label %for.body, label %for.end, !dbg !93

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %max_idx, metadata !94, metadata !DIExpression()), !dbg !96
  %2 = load i32*, i32** %arr.addr, align 8, !dbg !97
  %3 = load i32, i32* %curr_size, align 4, !dbg !98
  %call = call i32 @max_index(i32* %2, i32 %3), !dbg !99
  store i32 %call, i32* %max_idx, align 4, !dbg !96
  %4 = load i32, i32* %max_idx, align 4, !dbg !100
  %5 = load i32, i32* %curr_size, align 4, !dbg !102
  %6 = sub i32 %5, -616678075
  %7 = sub i32 %6, 1
  %8 = add i32 %7, -616678075
  %sub = sub nsw i32 %5, 1, !dbg !103
  %cmp1 = icmp eq i32 %4, %8, !dbg !104
  br i1 %cmp1, label %if.then, label %if.end, !dbg !105

if.then:                                          ; preds = %for.body
  br label %for.inc, !dbg !106

if.end:                                           ; preds = %for.body
  %9 = load i32, i32* %max_idx, align 4, !dbg !107
  %cmp2 = icmp sgt i32 %9, 0, !dbg !109
  br i1 %cmp2, label %if.then3, label %if.end4, !dbg !110

if.then3:                                         ; preds = %if.end
  %10 = load i32*, i32** %arr.addr, align 8, !dbg !111
  %11 = load i32, i32* %max_idx, align 4, !dbg !113
  call void @flip(i32* %10, i32 %11), !dbg !114
  br label %if.end4, !dbg !115

if.end4:                                          ; preds = %if.then3, %if.end
  %12 = load i32*, i32** %arr.addr, align 8, !dbg !116
  %13 = load i32, i32* %curr_size, align 4, !dbg !117
  %14 = sub i32 %13, -1626482245
  %15 = sub i32 %14, 1
  %16 = add i32 %15, -1626482245
  %sub5 = sub nsw i32 %13, 1, !dbg !118
  call void @flip(i32* %12, i32 %16), !dbg !119
  br label %for.inc, !dbg !120

for.inc:                                          ; preds = %if.end4, %if.then
  %17 = load i32, i32* %curr_size, align 4, !dbg !121
  %18 = sub i32 0, %17
  %19 = sub i32 0, -1
  %20 = add i32 %18, %19
  %21 = sub i32 0, %20
  %dec = add nsw i32 %17, -1, !dbg !121
  store i32 %21, i32* %curr_size, align 4, !dbg !121
  br label %for.cond, !dbg !122, !llvm.loop !123

for.end:                                          ; preds = %for.cond
  ret void, !dbg !125
}

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noinline nounwind uwtable
define internal i32 @max_index(i32* %arr, i32 %n) #0 !dbg !126 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %idx = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !129, metadata !DIExpression()), !dbg !130
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !131, metadata !DIExpression()), !dbg !132
  call void @llvm.dbg.declare(metadata i32* %idx, metadata !133, metadata !DIExpression()), !dbg !134
  store i32 0, i32* %idx, align 4, !dbg !134
  call void @llvm.dbg.declare(metadata i32* %i, metadata !135, metadata !DIExpression()), !dbg !137
  store i32 1, i32* %i, align 4, !dbg !137
  br label %for.cond, !dbg !138

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i32, i32* %i, align 4, !dbg !139
  %1 = load i32, i32* %n.addr, align 4, !dbg !141
  %cmp = icmp slt i32 %0, %1, !dbg !142
  br i1 %cmp, label %for.body, label %for.end, !dbg !143

for.body:                                         ; preds = %for.cond
  %2 = load i32*, i32** %arr.addr, align 8, !dbg !144
  %3 = load i32, i32* %i, align 4, !dbg !147
  %idxprom = sext i32 %3 to i64, !dbg !144
  %arrayidx = getelementptr inbounds i32, i32* %2, i64 %idxprom, !dbg !144
  %4 = load i32, i32* %arrayidx, align 4, !dbg !144
  %5 = load i32*, i32** %arr.addr, align 8, !dbg !148
  %6 = load i32, i32* %idx, align 4, !dbg !149
  %idxprom1 = sext i32 %6 to i64, !dbg !148
  %arrayidx2 = getelementptr inbounds i32, i32* %5, i64 %idxprom1, !dbg !148
  %7 = load i32, i32* %arrayidx2, align 4, !dbg !148
  %cmp3 = icmp sgt i32 %4, %7, !dbg !150
  br i1 %cmp3, label %if.then, label %if.end, !dbg !151

if.then:                                          ; preds = %for.body
  %8 = load i32, i32* %i, align 4, !dbg !152
  store i32 %8, i32* %idx, align 4, !dbg !153
  br label %if.end, !dbg !154

if.end:                                           ; preds = %if.then, %for.body
  br label %for.inc, !dbg !155

for.inc:                                          ; preds = %if.end
  %9 = load i32, i32* %i, align 4, !dbg !156
  %10 = sub i32 %9, 1126726694
  %11 = add i32 %10, 1
  %12 = add i32 %11, 1126726694
  %inc = add nsw i32 %9, 1, !dbg !156
  store i32 %12, i32* %i, align 4, !dbg !156
  br label %for.cond, !dbg !157, !llvm.loop !158

for.end:                                          ; preds = %for.cond
  %13 = load i32, i32* %idx, align 4, !dbg !160
  ret i32 %13, !dbg !161
}

; Function Attrs: noinline nounwind uwtable
define internal void @flip(i32* %arr, i32 %k) #0 !dbg !162 {
entry:
  %arr.addr = alloca i32*, align 8
  %k.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %tmp = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !163, metadata !DIExpression()), !dbg !164
  store i32 %k, i32* %k.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %k.addr, metadata !165, metadata !DIExpression()), !dbg !166
  call void @llvm.dbg.declare(metadata i32* %i, metadata !167, metadata !DIExpression()), !dbg !168
  store i32 0, i32* %i, align 4, !dbg !168
  br label %while.cond, !dbg !169

while.cond:                                       ; preds = %while.body, %entry
  %0 = load i32, i32* %i, align 4, !dbg !170
  %1 = load i32, i32* %k.addr, align 4, !dbg !171
  %cmp = icmp slt i32 %0, %1, !dbg !172
  br i1 %cmp, label %while.body, label %while.end, !dbg !169

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !173, metadata !DIExpression()), !dbg !175
  %2 = load i32*, i32** %arr.addr, align 8, !dbg !176
  %3 = load i32, i32* %i, align 4, !dbg !177
  %idxprom = sext i32 %3 to i64, !dbg !176
  %arrayidx = getelementptr inbounds i32, i32* %2, i64 %idxprom, !dbg !176
  %4 = load i32, i32* %arrayidx, align 4, !dbg !176
  store i32 %4, i32* %tmp, align 4, !dbg !175
  %5 = load i32*, i32** %arr.addr, align 8, !dbg !178
  %6 = load i32, i32* %k.addr, align 4, !dbg !179
  %idxprom1 = sext i32 %6 to i64, !dbg !178
  %arrayidx2 = getelementptr inbounds i32, i32* %5, i64 %idxprom1, !dbg !178
  %7 = load i32, i32* %arrayidx2, align 4, !dbg !178
  %8 = load i32*, i32** %arr.addr, align 8, !dbg !180
  %9 = load i32, i32* %i, align 4, !dbg !181
  %idxprom3 = sext i32 %9 to i64, !dbg !180
  %arrayidx4 = getelementptr inbounds i32, i32* %8, i64 %idxprom3, !dbg !180
  store i32 %7, i32* %arrayidx4, align 4, !dbg !182
  %10 = load i32, i32* %tmp, align 4, !dbg !183
  %11 = load i32*, i32** %arr.addr, align 8, !dbg !184
  %12 = load i32, i32* %k.addr, align 4, !dbg !185
  %idxprom5 = sext i32 %12 to i64, !dbg !184
  %arrayidx6 = getelementptr inbounds i32, i32* %11, i64 %idxprom5, !dbg !184
  store i32 %10, i32* %arrayidx6, align 4, !dbg !186
  %13 = load i32, i32* %i, align 4, !dbg !187
  %14 = sub i32 %13, -1596608296
  %15 = add i32 %14, 1
  %16 = add i32 %15, -1596608296
  %inc = add nsw i32 %13, 1, !dbg !187
  store i32 %16, i32* %i, align 4, !dbg !187
  %17 = load i32, i32* %k.addr, align 4, !dbg !188
  %18 = sub i32 0, %17
  %19 = sub i32 0, -1
  %20 = add i32 %18, %19
  %21 = sub i32 0, %20
  %dec = add nsw i32 %17, -1, !dbg !188
  store i32 %21, i32* %k.addr, align 4, !dbg !188
  br label %while.cond, !dbg !169, !llvm.loop !189

while.end:                                        ; preds = %while.cond
  ret void, !dbg !191
}

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/pancake_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/pancake_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 59, type: !16, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 59, type: !7)
!22 = !DILocation(line: 59, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 59, type: !18)
!24 = !DILocation(line: 59, column: 26, scope: !15)
!25 = !DILocation(line: 61, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 61, column: 9)
!27 = !DILocation(line: 61, column: 14, scope: !26)
!28 = !DILocation(line: 61, column: 9, scope: !15)
!29 = !DILocation(line: 62, column: 9, scope: !30)
!30 = distinct !DILexicalBlock(scope: !26, file: !10, line: 61, column: 20)
!31 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 65, type: !7)
!32 = !DILocation(line: 65, column: 9, scope: !15)
!33 = !DILocation(line: 65, column: 13, scope: !15)
!34 = !DILocation(line: 65, column: 18, scope: !15)
!35 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 68, type: !6)
!36 = !DILocation(line: 68, column: 10, scope: !15)
!37 = !DILocation(line: 68, column: 46, scope: !15)
!38 = !DILocation(line: 68, column: 31, scope: !15)
!39 = !DILocation(line: 68, column: 48, scope: !15)
!40 = !DILocation(line: 68, column: 24, scope: !15)
!41 = !DILocation(line: 68, column: 17, scope: !15)
!42 = !DILocation(line: 69, column: 10, scope: !43)
!43 = distinct !DILexicalBlock(scope: !15, file: !10, line: 69, column: 9)
!44 = !DILocation(line: 69, column: 9, scope: !15)
!45 = !DILocation(line: 69, column: 16, scope: !43)
!46 = !DILocalVariable(name: "i", scope: !47, file: !10, line: 72, type: !7)
!47 = distinct !DILexicalBlock(scope: !15, file: !10, line: 72, column: 5)
!48 = !DILocation(line: 72, column: 14, scope: !47)
!49 = !DILocation(line: 72, column: 10, scope: !47)
!50 = !DILocation(line: 72, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !10, line: 72, column: 5)
!52 = !DILocation(line: 72, column: 25, scope: !51)
!53 = !DILocation(line: 72, column: 23, scope: !51)
!54 = !DILocation(line: 72, column: 5, scope: !47)
!55 = !DILocation(line: 73, column: 24, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !10, line: 72, column: 33)
!57 = !DILocation(line: 73, column: 29, scope: !56)
!58 = !DILocation(line: 73, column: 31, scope: !56)
!59 = !DILocation(line: 73, column: 19, scope: !56)
!60 = !DILocation(line: 73, column: 9, scope: !56)
!61 = !DILocation(line: 73, column: 14, scope: !56)
!62 = !DILocation(line: 73, column: 17, scope: !56)
!63 = !DILocation(line: 74, column: 5, scope: !56)
!64 = !DILocation(line: 72, column: 28, scope: !51)
!65 = !DILocation(line: 72, column: 5, scope: !51)
!66 = distinct !{!66, !54, !67}
!67 = !DILocation(line: 74, column: 5, scope: !47)
!68 = !DILocation(line: 77, column: 18, scope: !15)
!69 = !DILocation(line: 77, column: 24, scope: !15)
!70 = !DILocation(line: 77, column: 5, scope: !15)
!71 = !DILocation(line: 80, column: 14, scope: !15)
!72 = !DILocation(line: 80, column: 12, scope: !15)
!73 = !DILocation(line: 82, column: 10, scope: !15)
!74 = !DILocation(line: 82, column: 5, scope: !15)
!75 = !DILocation(line: 84, column: 5, scope: !15)
!76 = !DILocation(line: 85, column: 5, scope: !15)
!77 = !DILocation(line: 86, column: 1, scope: !15)
!78 = distinct !DISubprogram(name: "pancake_sort", scope: !10, file: !10, line: 45, type: !79, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!79 = !DISubroutineType(types: !80)
!80 = !{null, !6, !7}
!81 = !DILocalVariable(name: "arr", arg: 1, scope: !78, file: !10, line: 45, type: !6)
!82 = !DILocation(line: 45, column: 31, scope: !78)
!83 = !DILocalVariable(name: "n", arg: 2, scope: !78, file: !10, line: 45, type: !7)
!84 = !DILocation(line: 45, column: 40, scope: !78)
!85 = !DILocalVariable(name: "curr_size", scope: !86, file: !10, line: 47, type: !7)
!86 = distinct !DILexicalBlock(scope: !78, file: !10, line: 47, column: 5)
!87 = !DILocation(line: 47, column: 14, scope: !86)
!88 = !DILocation(line: 47, column: 26, scope: !86)
!89 = !DILocation(line: 47, column: 10, scope: !86)
!90 = !DILocation(line: 47, column: 29, scope: !91)
!91 = distinct !DILexicalBlock(scope: !86, file: !10, line: 47, column: 5)
!92 = !DILocation(line: 47, column: 39, scope: !91)
!93 = !DILocation(line: 47, column: 5, scope: !86)
!94 = !DILocalVariable(name: "max_idx", scope: !95, file: !10, line: 48, type: !7)
!95 = distinct !DILexicalBlock(scope: !91, file: !10, line: 47, column: 57)
!96 = !DILocation(line: 48, column: 13, scope: !95)
!97 = !DILocation(line: 48, column: 33, scope: !95)
!98 = !DILocation(line: 48, column: 38, scope: !95)
!99 = !DILocation(line: 48, column: 23, scope: !95)
!100 = !DILocation(line: 50, column: 13, scope: !101)
!101 = distinct !DILexicalBlock(scope: !95, file: !10, line: 50, column: 13)
!102 = !DILocation(line: 50, column: 24, scope: !101)
!103 = !DILocation(line: 50, column: 34, scope: !101)
!104 = !DILocation(line: 50, column: 21, scope: !101)
!105 = !DILocation(line: 50, column: 13, scope: !95)
!106 = !DILocation(line: 50, column: 39, scope: !101)
!107 = !DILocation(line: 52, column: 13, scope: !108)
!108 = distinct !DILexicalBlock(scope: !95, file: !10, line: 52, column: 13)
!109 = !DILocation(line: 52, column: 21, scope: !108)
!110 = !DILocation(line: 52, column: 13, scope: !95)
!111 = !DILocation(line: 53, column: 18, scope: !112)
!112 = distinct !DILexicalBlock(scope: !108, file: !10, line: 52, column: 26)
!113 = !DILocation(line: 53, column: 23, scope: !112)
!114 = !DILocation(line: 53, column: 13, scope: !112)
!115 = !DILocation(line: 54, column: 9, scope: !112)
!116 = !DILocation(line: 55, column: 14, scope: !95)
!117 = !DILocation(line: 55, column: 19, scope: !95)
!118 = !DILocation(line: 55, column: 29, scope: !95)
!119 = !DILocation(line: 55, column: 9, scope: !95)
!120 = !DILocation(line: 56, column: 5, scope: !95)
!121 = !DILocation(line: 47, column: 44, scope: !91)
!122 = !DILocation(line: 47, column: 5, scope: !91)
!123 = distinct !{!123, !93, !124}
!124 = !DILocation(line: 56, column: 5, scope: !86)
!125 = !DILocation(line: 57, column: 1, scope: !78)
!126 = distinct !DISubprogram(name: "max_index", scope: !10, file: !10, line: 35, type: !127, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!127 = !DISubroutineType(types: !128)
!128 = !{!7, !6, !7}
!129 = !DILocalVariable(name: "arr", arg: 1, scope: !126, file: !10, line: 35, type: !6)
!130 = !DILocation(line: 35, column: 27, scope: !126)
!131 = !DILocalVariable(name: "n", arg: 2, scope: !126, file: !10, line: 35, type: !7)
!132 = !DILocation(line: 35, column: 36, scope: !126)
!133 = !DILocalVariable(name: "idx", scope: !126, file: !10, line: 37, type: !7)
!134 = !DILocation(line: 37, column: 9, scope: !126)
!135 = !DILocalVariable(name: "i", scope: !136, file: !10, line: 38, type: !7)
!136 = distinct !DILexicalBlock(scope: !126, file: !10, line: 38, column: 5)
!137 = !DILocation(line: 38, column: 14, scope: !136)
!138 = !DILocation(line: 38, column: 10, scope: !136)
!139 = !DILocation(line: 38, column: 21, scope: !140)
!140 = distinct !DILexicalBlock(scope: !136, file: !10, line: 38, column: 5)
!141 = !DILocation(line: 38, column: 25, scope: !140)
!142 = !DILocation(line: 38, column: 23, scope: !140)
!143 = !DILocation(line: 38, column: 5, scope: !136)
!144 = !DILocation(line: 39, column: 13, scope: !145)
!145 = distinct !DILexicalBlock(scope: !146, file: !10, line: 39, column: 13)
!146 = distinct !DILexicalBlock(scope: !140, file: !10, line: 38, column: 33)
!147 = !DILocation(line: 39, column: 17, scope: !145)
!148 = !DILocation(line: 39, column: 22, scope: !145)
!149 = !DILocation(line: 39, column: 26, scope: !145)
!150 = !DILocation(line: 39, column: 20, scope: !145)
!151 = !DILocation(line: 39, column: 13, scope: !146)
!152 = !DILocation(line: 39, column: 38, scope: !145)
!153 = !DILocation(line: 39, column: 36, scope: !145)
!154 = !DILocation(line: 39, column: 32, scope: !145)
!155 = !DILocation(line: 40, column: 5, scope: !146)
!156 = !DILocation(line: 38, column: 28, scope: !140)
!157 = !DILocation(line: 38, column: 5, scope: !140)
!158 = distinct !{!158, !143, !159}
!159 = !DILocation(line: 40, column: 5, scope: !136)
!160 = !DILocation(line: 41, column: 12, scope: !126)
!161 = !DILocation(line: 41, column: 5, scope: !126)
!162 = distinct !DISubprogram(name: "flip", scope: !10, file: !10, line: 22, type: !79, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!163 = !DILocalVariable(name: "arr", arg: 1, scope: !162, file: !10, line: 22, type: !6)
!164 = !DILocation(line: 22, column: 23, scope: !162)
!165 = !DILocalVariable(name: "k", arg: 2, scope: !162, file: !10, line: 22, type: !7)
!166 = !DILocation(line: 22, column: 32, scope: !162)
!167 = !DILocalVariable(name: "i", scope: !162, file: !10, line: 24, type: !7)
!168 = !DILocation(line: 24, column: 9, scope: !162)
!169 = !DILocation(line: 25, column: 5, scope: !162)
!170 = !DILocation(line: 25, column: 12, scope: !162)
!171 = !DILocation(line: 25, column: 16, scope: !162)
!172 = !DILocation(line: 25, column: 14, scope: !162)
!173 = !DILocalVariable(name: "tmp", scope: !174, file: !10, line: 26, type: !7)
!174 = distinct !DILexicalBlock(scope: !162, file: !10, line: 25, column: 19)
!175 = !DILocation(line: 26, column: 13, scope: !174)
!176 = !DILocation(line: 26, column: 23, scope: !174)
!177 = !DILocation(line: 26, column: 27, scope: !174)
!178 = !DILocation(line: 27, column: 23, scope: !174)
!179 = !DILocation(line: 27, column: 27, scope: !174)
!180 = !DILocation(line: 27, column: 9, scope: !174)
!181 = !DILocation(line: 27, column: 13, scope: !174)
!182 = !DILocation(line: 27, column: 21, scope: !174)
!183 = !DILocation(line: 28, column: 23, scope: !174)
!184 = !DILocation(line: 28, column: 9, scope: !174)
!185 = !DILocation(line: 28, column: 13, scope: !174)
!186 = !DILocation(line: 28, column: 21, scope: !174)
!187 = !DILocation(line: 29, column: 9, scope: !174)
!188 = !DILocation(line: 30, column: 9, scope: !174)
!189 = distinct !{!189, !169, !190}
!190 = !DILocation(line: 31, column: 5, scope: !162)
!191 = !DILocation(line: 32, column: 1, scope: !162)

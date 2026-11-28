; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32 }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_prime(i32 %n) #0 !dbg !18 {
entry:
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !21, metadata !DIExpression()), !dbg !22
  %0 = load i32, i32* %n.addr, align 4, !dbg !23
  %cmp = icmp slt i32 %0, 2, !dbg !25
  br i1 %cmp, label %if.then, label %if.end, !dbg !26

if.then:                                          ; preds = %entry
  store i32 0, i32* %retval, align 4, !dbg !27
  br label %return, !dbg !27

if.end:                                           ; preds = %entry
  %1 = load i32, i32* %n.addr, align 4, !dbg !28
  %cmp1 = icmp eq i32 %1, 2, !dbg !30
  br i1 %cmp1, label %if.then3, label %lor.lhs.false, !dbg !31

lor.lhs.false:                                    ; preds = %if.end
  %2 = load i32, i32* %n.addr, align 4, !dbg !32
  %cmp2 = icmp eq i32 %2, 3, !dbg !33
  br i1 %cmp2, label %if.then3, label %if.end4, !dbg !34

if.then3:                                         ; preds = %lor.lhs.false, %if.end
  store i32 1, i32* %retval, align 4, !dbg !35
  br label %return, !dbg !35

if.end4:                                          ; preds = %lor.lhs.false
  %3 = load i32, i32* %n.addr, align 4, !dbg !36
  %rem = srem i32 %3, 2, !dbg !38
  %cmp5 = icmp eq i32 %rem, 0, !dbg !39
  br i1 %cmp5, label %if.then6, label %if.end7, !dbg !40

if.then6:                                         ; preds = %if.end4
  store i32 0, i32* %retval, align 4, !dbg !41
  br label %return, !dbg !41

if.end7:                                          ; preds = %if.end4
  call void @llvm.dbg.declare(metadata i32* %i, metadata !42, metadata !DIExpression()), !dbg !44
  store i32 3, i32* %i, align 4, !dbg !44
  br label %for.cond, !dbg !45

for.cond:                                         ; preds = %for.inc, %if.end7
  %4 = load i32, i32* %i, align 4, !dbg !46
  %5 = load i32, i32* %i, align 4, !dbg !48
  %mul = mul nsw i32 %4, %5, !dbg !49
  %6 = load i32, i32* %n.addr, align 4, !dbg !50
  %cmp8 = icmp sle i32 %mul, %6, !dbg !51
  br i1 %cmp8, label %for.body, label %for.end, !dbg !52

for.body:                                         ; preds = %for.cond
  %7 = load i32, i32* %n.addr, align 4, !dbg !53
  %8 = load i32, i32* %i, align 4, !dbg !56
  %rem9 = srem i32 %7, %8, !dbg !57
  %cmp10 = icmp eq i32 %rem9, 0, !dbg !58
  br i1 %cmp10, label %if.then11, label %if.end12, !dbg !59

if.then11:                                        ; preds = %for.body
  store i32 0, i32* %retval, align 4, !dbg !60
  br label %return, !dbg !60

if.end12:                                         ; preds = %for.body
  br label %for.inc, !dbg !61

for.inc:                                          ; preds = %if.end12
  %9 = load i32, i32* %i, align 4, !dbg !62
  %10 = sub i32 0, %9
  %11 = sub i32 0, 2
  %12 = add i32 %10, %11
  %13 = sub i32 0, %12
  %add = add nsw i32 %9, 2, !dbg !62
  store i32 %13, i32* %i, align 4, !dbg !62
  br label %for.cond, !dbg !63, !llvm.loop !64

for.end:                                          ; preds = %for.cond
  store i32 1, i32* %retval, align 4, !dbg !66
  br label %return, !dbg !66

return:                                           ; preds = %for.end, %if.then11, %if.then6, %if.then3, %if.then
  %14 = load i32, i32* %retval, align 4, !dbg !67
  ret i32 %14, !dbg !67
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !68 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %hist = alloca %struct.Pair*, align 8
  %hist_size = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %found = alloca i32, align 4
  %j = alloca i32, align 4
  %prime_freq_count = alloca i32, align 4
  %i33 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !74, metadata !DIExpression()), !dbg !75
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !76, metadata !DIExpression()), !dbg !77
  %0 = load i32, i32* %argc.addr, align 4, !dbg !78
  %cmp = icmp sle i32 %0, 1, !dbg !80
  br i1 %cmp, label %if.then, label %if.end, !dbg !81

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !82
  br label %return, !dbg !82

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata %struct.Pair** %hist, metadata !84, metadata !DIExpression()), !dbg !85
  %1 = load i32, i32* %argc.addr, align 4, !dbg !86
  %2 = sub i32 0, 1
  %3 = add i32 %1, %2
  %sub = sub nsw i32 %1, 1, !dbg !87
  %conv = sext i32 %3 to i64, !dbg !88
  %mul = mul i64 %conv, 8, !dbg !89
  %call = call i8* @malloc(i64 %mul), !dbg !90
  %4 = bitcast i8* %call to %struct.Pair*, !dbg !91
  store %struct.Pair* %4, %struct.Pair** %hist, align 8, !dbg !85
  %5 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !92
  %tobool = icmp ne %struct.Pair* %5, null, !dbg !92
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !94

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !95
  br label %return, !dbg !95

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %hist_size, metadata !97, metadata !DIExpression()), !dbg !98
  store i32 0, i32* %hist_size, align 4, !dbg !98
  call void @llvm.dbg.declare(metadata i32* %i, metadata !99, metadata !DIExpression()), !dbg !101
  store i32 1, i32* %i, align 4, !dbg !101
  br label %for.cond, !dbg !102

for.cond:                                         ; preds = %for.inc30, %if.end2
  %6 = load i32, i32* %i, align 4, !dbg !103
  %7 = load i32, i32* %argc.addr, align 4, !dbg !105
  %cmp3 = icmp slt i32 %6, %7, !dbg !106
  br i1 %cmp3, label %for.body, label %for.end32, !dbg !107

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !108, metadata !DIExpression()), !dbg !110
  %8 = load i8**, i8*** %argv.addr, align 8, !dbg !111
  %9 = load i32, i32* %i, align 4, !dbg !112
  %idxprom = sext i32 %9 to i64, !dbg !111
  %arrayidx = getelementptr inbounds i8*, i8** %8, i64 %idxprom, !dbg !111
  %10 = load i8*, i8** %arrayidx, align 8, !dbg !111
  %call5 = call i32 @atoi(i8* %10), !dbg !113
  store i32 %call5, i32* %value, align 4, !dbg !110
  call void @llvm.dbg.declare(metadata i32* %found, metadata !114, metadata !DIExpression()), !dbg !115
  store i32 0, i32* %found, align 4, !dbg !115
  call void @llvm.dbg.declare(metadata i32* %j, metadata !116, metadata !DIExpression()), !dbg !118
  store i32 0, i32* %j, align 4, !dbg !118
  br label %for.cond6, !dbg !119

for.cond6:                                        ; preds = %for.inc, %for.body
  %11 = load i32, i32* %j, align 4, !dbg !120
  %12 = load i32, i32* %hist_size, align 4, !dbg !122
  %cmp7 = icmp slt i32 %11, %12, !dbg !123
  br i1 %cmp7, label %for.body9, label %for.end, !dbg !124

for.body9:                                        ; preds = %for.cond6
  %13 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !125
  %14 = load i32, i32* %j, align 4, !dbg !128
  %idxprom10 = sext i32 %14 to i64, !dbg !125
  %arrayidx11 = getelementptr inbounds %struct.Pair, %struct.Pair* %13, i64 %idxprom10, !dbg !125
  %value12 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11, i32 0, i32 0, !dbg !129
  %15 = load i32, i32* %value12, align 4, !dbg !129
  %16 = load i32, i32* %value, align 4, !dbg !130
  %cmp13 = icmp eq i32 %15, %16, !dbg !131
  br i1 %cmp13, label %if.then15, label %if.end18, !dbg !132

if.then15:                                        ; preds = %for.body9
  %17 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !133
  %18 = load i32, i32* %j, align 4, !dbg !135
  %idxprom16 = sext i32 %18 to i64, !dbg !133
  %arrayidx17 = getelementptr inbounds %struct.Pair, %struct.Pair* %17, i64 %idxprom16, !dbg !133
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17, i32 0, i32 1, !dbg !136
  %19 = load i32, i32* %count, align 4, !dbg !137
  %20 = sub i32 0, %19
  %21 = sub i32 0, 1
  %22 = add i32 %20, %21
  %23 = sub i32 0, %22
  %inc = add nsw i32 %19, 1, !dbg !137
  store i32 %23, i32* %count, align 4, !dbg !137
  store i32 1, i32* %found, align 4, !dbg !138
  br label %for.end, !dbg !139

if.end18:                                         ; preds = %for.body9
  br label %for.inc, !dbg !140

for.inc:                                          ; preds = %if.end18
  %24 = load i32, i32* %j, align 4, !dbg !141
  %25 = sub i32 0, %24
  %26 = sub i32 0, 1
  %27 = add i32 %25, %26
  %28 = sub i32 0, %27
  %inc19 = add nsw i32 %24, 1, !dbg !141
  store i32 %28, i32* %j, align 4, !dbg !141
  br label %for.cond6, !dbg !142, !llvm.loop !143

for.end:                                          ; preds = %if.then15, %for.cond6
  %29 = load i32, i32* %found, align 4, !dbg !145
  %tobool20 = icmp ne i32 %29, 0, !dbg !145
  br i1 %tobool20, label %if.end29, label %if.then21, !dbg !147

if.then21:                                        ; preds = %for.end
  %30 = load i32, i32* %value, align 4, !dbg !148
  %31 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !150
  %32 = load i32, i32* %hist_size, align 4, !dbg !151
  %idxprom22 = sext i32 %32 to i64, !dbg !150
  %arrayidx23 = getelementptr inbounds %struct.Pair, %struct.Pair* %31, i64 %idxprom22, !dbg !150
  %value24 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23, i32 0, i32 0, !dbg !152
  store i32 %30, i32* %value24, align 4, !dbg !153
  %33 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !154
  %34 = load i32, i32* %hist_size, align 4, !dbg !155
  %idxprom25 = sext i32 %34 to i64, !dbg !154
  %arrayidx26 = getelementptr inbounds %struct.Pair, %struct.Pair* %33, i64 %idxprom25, !dbg !154
  %count27 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26, i32 0, i32 1, !dbg !156
  store i32 1, i32* %count27, align 4, !dbg !157
  %35 = load i32, i32* %hist_size, align 4, !dbg !158
  %36 = sub i32 0, %35
  %37 = sub i32 0, 1
  %38 = add i32 %36, %37
  %39 = sub i32 0, %38
  %inc28 = add nsw i32 %35, 1, !dbg !158
  store i32 %39, i32* %hist_size, align 4, !dbg !158
  br label %if.end29, !dbg !159

if.end29:                                         ; preds = %if.then21, %for.end
  br label %for.inc30, !dbg !160

for.inc30:                                        ; preds = %if.end29
  %40 = load i32, i32* %i, align 4, !dbg !161
  %41 = sub i32 %40, -1434343982
  %42 = add i32 %41, 1
  %43 = add i32 %42, -1434343982
  %inc31 = add nsw i32 %40, 1, !dbg !161
  store i32 %43, i32* %i, align 4, !dbg !161
  br label %for.cond, !dbg !162, !llvm.loop !163

for.end32:                                        ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %prime_freq_count, metadata !165, metadata !DIExpression()), !dbg !166
  store i32 0, i32* %prime_freq_count, align 4, !dbg !166
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !167, metadata !DIExpression()), !dbg !169
  store i32 0, i32* %i33, align 4, !dbg !169
  br label %for.cond34, !dbg !170

for.cond34:                                       ; preds = %for.inc46, %for.end32
  %44 = load i32, i32* %i33, align 4, !dbg !171
  %45 = load i32, i32* %hist_size, align 4, !dbg !173
  %cmp35 = icmp slt i32 %44, %45, !dbg !174
  br i1 %cmp35, label %for.body37, label %for.end48, !dbg !175

for.body37:                                       ; preds = %for.cond34
  %46 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !176
  %47 = load i32, i32* %i33, align 4, !dbg !179
  %idxprom38 = sext i32 %47 to i64, !dbg !176
  %arrayidx39 = getelementptr inbounds %struct.Pair, %struct.Pair* %46, i64 %idxprom38, !dbg !176
  %count40 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx39, i32 0, i32 1, !dbg !180
  %48 = load i32, i32* %count40, align 4, !dbg !180
  %call41 = call i32 @is_prime(i32 %48), !dbg !181
  %tobool42 = icmp ne i32 %call41, 0, !dbg !181
  br i1 %tobool42, label %if.then43, label %if.end45, !dbg !182

if.then43:                                        ; preds = %for.body37
  %49 = load i32, i32* %prime_freq_count, align 4, !dbg !183
  %50 = sub i32 %49, -244754054
  %51 = add i32 %50, 1
  %52 = add i32 %51, -244754054
  %inc44 = add nsw i32 %49, 1, !dbg !183
  store i32 %52, i32* %prime_freq_count, align 4, !dbg !183
  br label %if.end45, !dbg !185

if.end45:                                         ; preds = %if.then43, %for.body37
  br label %for.inc46, !dbg !186

for.inc46:                                        ; preds = %if.end45
  %53 = load i32, i32* %i33, align 4, !dbg !187
  %54 = add i32 %53, 1927496492
  %55 = add i32 %54, 1
  %56 = sub i32 %55, 1927496492
  %inc47 = add nsw i32 %53, 1, !dbg !187
  store i32 %56, i32* %i33, align 4, !dbg !187
  br label %for.cond34, !dbg !188, !llvm.loop !189

for.end48:                                        ; preds = %for.cond34
  %57 = load i32, i32* %prime_freq_count, align 4, !dbg !191
  store i32 %57, i32* @result, align 4, !dbg !192
  %58 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !193
  %59 = bitcast %struct.Pair* %58 to i8*, !dbg !193
  call void @free(i8* %59), !dbg !194
  %call49 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !195
  store i32 0, i32* %retval, align 4, !dbg !196
  br label %return, !dbg !196

return:                                           ; preds = %for.end48, %if.then1, %if.then
  %60 = load i32, i32* %retval, align 4, !dbg !197
  ret i32 %60, !dbg !197
}

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!14, !15, !16}
!llvm.ident = !{!17}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/count_prime_frequencies.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !{!0}
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "is_prime", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!11, !11}
!21 = !DILocalVariable(name: "n", arg: 1, scope: !18, file: !8, line: 32, type: !11)
!22 = !DILocation(line: 32, column: 18, scope: !18)
!23 = !DILocation(line: 33, column: 9, scope: !24)
!24 = distinct !DILexicalBlock(scope: !18, file: !8, line: 33, column: 9)
!25 = !DILocation(line: 33, column: 11, scope: !24)
!26 = !DILocation(line: 33, column: 9, scope: !18)
!27 = !DILocation(line: 33, column: 16, scope: !24)
!28 = !DILocation(line: 34, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !18, file: !8, line: 34, column: 9)
!30 = !DILocation(line: 34, column: 11, scope: !29)
!31 = !DILocation(line: 34, column: 16, scope: !29)
!32 = !DILocation(line: 34, column: 19, scope: !29)
!33 = !DILocation(line: 34, column: 21, scope: !29)
!34 = !DILocation(line: 34, column: 9, scope: !18)
!35 = !DILocation(line: 34, column: 27, scope: !29)
!36 = !DILocation(line: 35, column: 9, scope: !37)
!37 = distinct !DILexicalBlock(scope: !18, file: !8, line: 35, column: 9)
!38 = !DILocation(line: 35, column: 11, scope: !37)
!39 = !DILocation(line: 35, column: 15, scope: !37)
!40 = !DILocation(line: 35, column: 9, scope: !18)
!41 = !DILocation(line: 35, column: 21, scope: !37)
!42 = !DILocalVariable(name: "i", scope: !43, file: !8, line: 36, type: !11)
!43 = distinct !DILexicalBlock(scope: !18, file: !8, line: 36, column: 5)
!44 = !DILocation(line: 36, column: 14, scope: !43)
!45 = !DILocation(line: 36, column: 10, scope: !43)
!46 = !DILocation(line: 36, column: 21, scope: !47)
!47 = distinct !DILexicalBlock(scope: !43, file: !8, line: 36, column: 5)
!48 = !DILocation(line: 36, column: 25, scope: !47)
!49 = !DILocation(line: 36, column: 23, scope: !47)
!50 = !DILocation(line: 36, column: 30, scope: !47)
!51 = !DILocation(line: 36, column: 27, scope: !47)
!52 = !DILocation(line: 36, column: 5, scope: !43)
!53 = !DILocation(line: 37, column: 13, scope: !54)
!54 = distinct !DILexicalBlock(scope: !55, file: !8, line: 37, column: 13)
!55 = distinct !DILexicalBlock(scope: !47, file: !8, line: 36, column: 41)
!56 = !DILocation(line: 37, column: 17, scope: !54)
!57 = !DILocation(line: 37, column: 15, scope: !54)
!58 = !DILocation(line: 37, column: 19, scope: !54)
!59 = !DILocation(line: 37, column: 13, scope: !55)
!60 = !DILocation(line: 37, column: 25, scope: !54)
!61 = !DILocation(line: 38, column: 5, scope: !55)
!62 = !DILocation(line: 36, column: 35, scope: !47)
!63 = !DILocation(line: 36, column: 5, scope: !47)
!64 = distinct !{!64, !52, !65}
!65 = !DILocation(line: 38, column: 5, scope: !43)
!66 = !DILocation(line: 39, column: 5, scope: !18)
!67 = !DILocation(line: 40, column: 1, scope: !18)
!68 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 42, type: !69, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!69 = !DISubroutineType(types: !70)
!70 = !{!11, !11, !71}
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 64)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 64)
!73 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!74 = !DILocalVariable(name: "argc", arg: 1, scope: !68, file: !8, line: 42, type: !11)
!75 = !DILocation(line: 42, column: 14, scope: !68)
!76 = !DILocalVariable(name: "argv", arg: 2, scope: !68, file: !8, line: 42, type: !71)
!77 = !DILocation(line: 42, column: 26, scope: !68)
!78 = !DILocation(line: 43, column: 9, scope: !79)
!79 = distinct !DILexicalBlock(scope: !68, file: !8, line: 43, column: 9)
!80 = !DILocation(line: 43, column: 14, scope: !79)
!81 = !DILocation(line: 43, column: 9, scope: !68)
!82 = !DILocation(line: 44, column: 9, scope: !83)
!83 = distinct !DILexicalBlock(scope: !79, file: !8, line: 43, column: 20)
!84 = !DILocalVariable(name: "hist", scope: !68, file: !8, line: 48, type: !6)
!85 = !DILocation(line: 48, column: 18, scope: !68)
!86 = !DILocation(line: 48, column: 48, scope: !68)
!87 = !DILocation(line: 48, column: 53, scope: !68)
!88 = !DILocation(line: 48, column: 47, scope: !68)
!89 = !DILocation(line: 48, column: 58, scope: !68)
!90 = !DILocation(line: 48, column: 40, scope: !68)
!91 = !DILocation(line: 48, column: 25, scope: !68)
!92 = !DILocation(line: 49, column: 10, scope: !93)
!93 = distinct !DILexicalBlock(scope: !68, file: !8, line: 49, column: 9)
!94 = !DILocation(line: 49, column: 9, scope: !68)
!95 = !DILocation(line: 50, column: 9, scope: !96)
!96 = distinct !DILexicalBlock(scope: !93, file: !8, line: 49, column: 16)
!97 = !DILocalVariable(name: "hist_size", scope: !68, file: !8, line: 53, type: !11)
!98 = !DILocation(line: 53, column: 9, scope: !68)
!99 = !DILocalVariable(name: "i", scope: !100, file: !8, line: 55, type: !11)
!100 = distinct !DILexicalBlock(scope: !68, file: !8, line: 55, column: 5)
!101 = !DILocation(line: 55, column: 14, scope: !100)
!102 = !DILocation(line: 55, column: 10, scope: !100)
!103 = !DILocation(line: 55, column: 21, scope: !104)
!104 = distinct !DILexicalBlock(scope: !100, file: !8, line: 55, column: 5)
!105 = !DILocation(line: 55, column: 25, scope: !104)
!106 = !DILocation(line: 55, column: 23, scope: !104)
!107 = !DILocation(line: 55, column: 5, scope: !100)
!108 = !DILocalVariable(name: "value", scope: !109, file: !8, line: 56, type: !11)
!109 = distinct !DILexicalBlock(scope: !104, file: !8, line: 55, column: 36)
!110 = !DILocation(line: 56, column: 13, scope: !109)
!111 = !DILocation(line: 56, column: 26, scope: !109)
!112 = !DILocation(line: 56, column: 31, scope: !109)
!113 = !DILocation(line: 56, column: 21, scope: !109)
!114 = !DILocalVariable(name: "found", scope: !109, file: !8, line: 57, type: !11)
!115 = !DILocation(line: 57, column: 13, scope: !109)
!116 = !DILocalVariable(name: "j", scope: !117, file: !8, line: 58, type: !11)
!117 = distinct !DILexicalBlock(scope: !109, file: !8, line: 58, column: 9)
!118 = !DILocation(line: 58, column: 18, scope: !117)
!119 = !DILocation(line: 58, column: 14, scope: !117)
!120 = !DILocation(line: 58, column: 25, scope: !121)
!121 = distinct !DILexicalBlock(scope: !117, file: !8, line: 58, column: 9)
!122 = !DILocation(line: 58, column: 29, scope: !121)
!123 = !DILocation(line: 58, column: 27, scope: !121)
!124 = !DILocation(line: 58, column: 9, scope: !117)
!125 = !DILocation(line: 59, column: 17, scope: !126)
!126 = distinct !DILexicalBlock(scope: !127, file: !8, line: 59, column: 17)
!127 = distinct !DILexicalBlock(scope: !121, file: !8, line: 58, column: 45)
!128 = !DILocation(line: 59, column: 22, scope: !126)
!129 = !DILocation(line: 59, column: 25, scope: !126)
!130 = !DILocation(line: 59, column: 34, scope: !126)
!131 = !DILocation(line: 59, column: 31, scope: !126)
!132 = !DILocation(line: 59, column: 17, scope: !127)
!133 = !DILocation(line: 60, column: 17, scope: !134)
!134 = distinct !DILexicalBlock(scope: !126, file: !8, line: 59, column: 41)
!135 = !DILocation(line: 60, column: 22, scope: !134)
!136 = !DILocation(line: 60, column: 25, scope: !134)
!137 = !DILocation(line: 60, column: 30, scope: !134)
!138 = !DILocation(line: 61, column: 23, scope: !134)
!139 = !DILocation(line: 62, column: 17, scope: !134)
!140 = !DILocation(line: 64, column: 9, scope: !127)
!141 = !DILocation(line: 58, column: 40, scope: !121)
!142 = !DILocation(line: 58, column: 9, scope: !121)
!143 = distinct !{!143, !124, !144}
!144 = !DILocation(line: 64, column: 9, scope: !117)
!145 = !DILocation(line: 65, column: 14, scope: !146)
!146 = distinct !DILexicalBlock(scope: !109, file: !8, line: 65, column: 13)
!147 = !DILocation(line: 65, column: 13, scope: !109)
!148 = !DILocation(line: 66, column: 37, scope: !149)
!149 = distinct !DILexicalBlock(scope: !146, file: !8, line: 65, column: 21)
!150 = !DILocation(line: 66, column: 13, scope: !149)
!151 = !DILocation(line: 66, column: 18, scope: !149)
!152 = !DILocation(line: 66, column: 29, scope: !149)
!153 = !DILocation(line: 66, column: 35, scope: !149)
!154 = !DILocation(line: 67, column: 13, scope: !149)
!155 = !DILocation(line: 67, column: 18, scope: !149)
!156 = !DILocation(line: 67, column: 29, scope: !149)
!157 = !DILocation(line: 67, column: 35, scope: !149)
!158 = !DILocation(line: 68, column: 22, scope: !149)
!159 = !DILocation(line: 69, column: 9, scope: !149)
!160 = !DILocation(line: 70, column: 5, scope: !109)
!161 = !DILocation(line: 55, column: 31, scope: !104)
!162 = !DILocation(line: 55, column: 5, scope: !104)
!163 = distinct !{!163, !107, !164}
!164 = !DILocation(line: 70, column: 5, scope: !100)
!165 = !DILocalVariable(name: "prime_freq_count", scope: !68, file: !8, line: 73, type: !11)
!166 = !DILocation(line: 73, column: 9, scope: !68)
!167 = !DILocalVariable(name: "i", scope: !168, file: !8, line: 74, type: !11)
!168 = distinct !DILexicalBlock(scope: !68, file: !8, line: 74, column: 5)
!169 = !DILocation(line: 74, column: 14, scope: !168)
!170 = !DILocation(line: 74, column: 10, scope: !168)
!171 = !DILocation(line: 74, column: 21, scope: !172)
!172 = distinct !DILexicalBlock(scope: !168, file: !8, line: 74, column: 5)
!173 = !DILocation(line: 74, column: 25, scope: !172)
!174 = !DILocation(line: 74, column: 23, scope: !172)
!175 = !DILocation(line: 74, column: 5, scope: !168)
!176 = !DILocation(line: 75, column: 22, scope: !177)
!177 = distinct !DILexicalBlock(scope: !178, file: !8, line: 75, column: 13)
!178 = distinct !DILexicalBlock(scope: !172, file: !8, line: 74, column: 41)
!179 = !DILocation(line: 75, column: 27, scope: !177)
!180 = !DILocation(line: 75, column: 30, scope: !177)
!181 = !DILocation(line: 75, column: 13, scope: !177)
!182 = !DILocation(line: 75, column: 13, scope: !178)
!183 = !DILocation(line: 76, column: 29, scope: !184)
!184 = distinct !DILexicalBlock(scope: !177, file: !8, line: 75, column: 38)
!185 = !DILocation(line: 77, column: 9, scope: !184)
!186 = !DILocation(line: 78, column: 5, scope: !178)
!187 = !DILocation(line: 74, column: 36, scope: !172)
!188 = !DILocation(line: 74, column: 5, scope: !172)
!189 = distinct !{!189, !175, !190}
!190 = !DILocation(line: 78, column: 5, scope: !168)
!191 = !DILocation(line: 80, column: 14, scope: !68)
!192 = !DILocation(line: 80, column: 12, scope: !68)
!193 = !DILocation(line: 82, column: 10, scope: !68)
!194 = !DILocation(line: 82, column: 5, scope: !68)
!195 = !DILocation(line: 84, column: 5, scope: !68)
!196 = !DILocation(line: 86, column: 5, scope: !68)
!197 = !DILocation(line: 87, column: 1, scope: !68)

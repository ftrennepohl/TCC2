; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/bogo_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bogo_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@rand_seed = dso_local global i32 123456789, align 4, !dbg !11
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @simple_rand() #0 !dbg !18 {
entry:
  %0 = load i32, i32* @rand_seed, align 4, !dbg !21
  %mul = mul i32 %0, 1103515245, !dbg !22
  %1 = sub i32 0, 12345
  %2 = sub i32 %mul, %1
  %add = add i32 %mul, 12345, !dbg !23
  store i32 %2, i32* @rand_seed, align 4, !dbg !24
  %3 = load i32, i32* @rand_seed, align 4, !dbg !25
  %shr = lshr i32 %3, 16, !dbg !26
  %4 = xor i32 %shr, -1
  %5 = xor i32 32767, -1
  %6 = xor i32 -1668257297, -1
  %7 = or i32 %4, %5
  %8 = or i32 -1668257297, %6
  %9 = xor i32 %7, -1
  %10 = and i32 %9, %8
  %and = and i32 %shr, 32767, !dbg !27
  ret i32 %10, !dbg !28
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @simple_srand(i32 %seed) #0 !dbg !29 {
entry:
  %seed.addr = alloca i32, align 4
  store i32 %seed, i32* %seed.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %seed.addr, metadata !32, metadata !DIExpression()), !dbg !33
  %0 = load i32, i32* %seed.addr, align 4, !dbg !34
  store i32 %0, i32* @rand_seed, align 4, !dbg !35
  ret void, !dbg !36
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !37 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %t = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !40, metadata !DIExpression()), !dbg !41
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !42, metadata !DIExpression()), !dbg !43
  call void @llvm.dbg.declare(metadata i32* %t, metadata !44, metadata !DIExpression()), !dbg !45
  %0 = load i32*, i32** %a.addr, align 8, !dbg !46
  %1 = load i32, i32* %0, align 4, !dbg !47
  store i32 %1, i32* %t, align 4, !dbg !45
  %2 = load i32*, i32** %b.addr, align 8, !dbg !48
  %3 = load i32, i32* %2, align 4, !dbg !49
  %4 = load i32*, i32** %a.addr, align 8, !dbg !50
  store i32 %3, i32* %4, align 4, !dbg !51
  %5 = load i32, i32* %t, align 4, !dbg !52
  %6 = load i32*, i32** %b.addr, align 8, !dbg !53
  store i32 %5, i32* %6, align 4, !dbg !54
  ret void, !dbg !55
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_sorted(i32* %arr, i32 %n) #0 !dbg !56 {
entry:
  %retval = alloca i32, align 4
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !59, metadata !DIExpression()), !dbg !60
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !61, metadata !DIExpression()), !dbg !62
  call void @llvm.dbg.declare(metadata i32* %i, metadata !63, metadata !DIExpression()), !dbg !65
  store i32 1, i32* %i, align 4, !dbg !65
  br label %for.cond, !dbg !66

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i32, i32* %i, align 4, !dbg !67
  %1 = load i32, i32* %n.addr, align 4, !dbg !69
  %cmp = icmp slt i32 %0, %1, !dbg !70
  br i1 %cmp, label %for.body, label %for.end, !dbg !71

for.body:                                         ; preds = %for.cond
  %2 = load i32*, i32** %arr.addr, align 8, !dbg !72
  %3 = load i32, i32* %i, align 4, !dbg !75
  %4 = sub i32 %3, -928394149
  %5 = sub i32 %4, 1
  %6 = add i32 %5, -928394149
  %sub = sub nsw i32 %3, 1, !dbg !76
  %idxprom = sext i32 %6 to i64, !dbg !72
  %arrayidx = getelementptr inbounds i32, i32* %2, i64 %idxprom, !dbg !72
  %7 = load i32, i32* %arrayidx, align 4, !dbg !72
  %8 = load i32*, i32** %arr.addr, align 8, !dbg !77
  %9 = load i32, i32* %i, align 4, !dbg !78
  %idxprom1 = sext i32 %9 to i64, !dbg !77
  %arrayidx2 = getelementptr inbounds i32, i32* %8, i64 %idxprom1, !dbg !77
  %10 = load i32, i32* %arrayidx2, align 4, !dbg !77
  %cmp3 = icmp sgt i32 %7, %10, !dbg !79
  br i1 %cmp3, label %if.then, label %if.end, !dbg !80

if.then:                                          ; preds = %for.body
  store i32 0, i32* %retval, align 4, !dbg !81
  br label %return, !dbg !81

if.end:                                           ; preds = %for.body
  br label %for.inc, !dbg !82

for.inc:                                          ; preds = %if.end
  %11 = load i32, i32* %i, align 4, !dbg !83
  %12 = sub i32 0, 1
  %13 = sub i32 %11, %12
  %inc = add nsw i32 %11, 1, !dbg !83
  store i32 %13, i32* %i, align 4, !dbg !83
  br label %for.cond, !dbg !84, !llvm.loop !85

for.end:                                          ; preds = %for.cond
  store i32 1, i32* %retval, align 4, !dbg !87
  br label %return, !dbg !87

return:                                           ; preds = %for.end, %if.then
  %14 = load i32, i32* %retval, align 4, !dbg !88
  ret i32 %14, !dbg !88
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @shuffle(i32* %arr, i32 %n) #0 !dbg !89 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !92, metadata !DIExpression()), !dbg !93
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !94, metadata !DIExpression()), !dbg !95
  call void @llvm.dbg.declare(metadata i32* %i, metadata !96, metadata !DIExpression()), !dbg !98
  %0 = load i32, i32* %n.addr, align 4, !dbg !99
  %1 = add i32 %0, -1875473581
  %2 = sub i32 %1, 1
  %3 = sub i32 %2, -1875473581
  %sub = sub nsw i32 %0, 1, !dbg !100
  store i32 %3, i32* %i, align 4, !dbg !98
  br label %for.cond, !dbg !101

for.cond:                                         ; preds = %for.inc, %entry
  %4 = load i32, i32* %i, align 4, !dbg !102
  %cmp = icmp sgt i32 %4, 0, !dbg !104
  br i1 %cmp, label %for.body, label %for.end, !dbg !105

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %j, metadata !106, metadata !DIExpression()), !dbg !108
  %call = call i32 @simple_rand(), !dbg !109
  %5 = load i32, i32* %i, align 4, !dbg !110
  %6 = sub i32 %5, -314479984
  %7 = add i32 %6, 1
  %8 = add i32 %7, -314479984
  %add = add nsw i32 %5, 1, !dbg !111
  %rem = srem i32 %call, %8, !dbg !112
  store i32 %rem, i32* %j, align 4, !dbg !108
  %9 = load i32*, i32** %arr.addr, align 8, !dbg !113
  %10 = load i32, i32* %i, align 4, !dbg !114
  %idxprom = sext i32 %10 to i64, !dbg !113
  %arrayidx = getelementptr inbounds i32, i32* %9, i64 %idxprom, !dbg !113
  %11 = load i32*, i32** %arr.addr, align 8, !dbg !115
  %12 = load i32, i32* %j, align 4, !dbg !116
  %idxprom1 = sext i32 %12 to i64, !dbg !115
  %arrayidx2 = getelementptr inbounds i32, i32* %11, i64 %idxprom1, !dbg !115
  call void @swap(i32* %arrayidx, i32* %arrayidx2), !dbg !117
  br label %for.inc, !dbg !118

for.inc:                                          ; preds = %for.body
  %13 = load i32, i32* %i, align 4, !dbg !119
  %14 = sub i32 0, %13
  %15 = sub i32 0, -1
  %16 = add i32 %14, %15
  %17 = sub i32 0, %16
  %dec = add nsw i32 %13, -1, !dbg !119
  store i32 %17, i32* %i, align 4, !dbg !119
  br label %for.cond, !dbg !120, !llvm.loop !121

for.end:                                          ; preds = %for.cond
  ret void, !dbg !123
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @bogo_sort(i32* %arr, i32 %n) #0 !dbg !124 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !125, metadata !DIExpression()), !dbg !126
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !127, metadata !DIExpression()), !dbg !128
  br label %while.cond, !dbg !129

while.cond:                                       ; preds = %while.body, %entry
  %0 = load i32*, i32** %arr.addr, align 8, !dbg !130
  %1 = load i32, i32* %n.addr, align 4, !dbg !131
  %call = call i32 @is_sorted(i32* %0, i32 %1), !dbg !132
  %tobool = icmp ne i32 %call, 0, !dbg !133
  %2 = xor i1 %tobool, true
  %3 = and i1 true, %2
  %4 = xor i1 true, true
  %5 = and i1 %tobool, %4
  %6 = xor i1 true, true
  %7 = and i1 %6, true
  %8 = and i1 true, %4
  %9 = or i1 %3, %5
  %10 = or i1 %7, %8
  %11 = xor i1 %9, %10
  %lnot = xor i1 %tobool, true, !dbg !133
  br i1 %11, label %while.body, label %while.end, !dbg !129

while.body:                                       ; preds = %while.cond
  %12 = load i32*, i32** %arr.addr, align 8, !dbg !134
  %13 = load i32, i32* %n.addr, align 4, !dbg !136
  call void @shuffle(i32* %12, i32 %13), !dbg !137
  br label %while.cond, !dbg !129, !llvm.loop !138

while.end:                                        ; preds = %while.cond
  ret void, !dbg !140
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !141 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !147, metadata !DIExpression()), !dbg !148
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !149, metadata !DIExpression()), !dbg !150
  %0 = load i32, i32* %argc.addr, align 4, !dbg !151
  %cmp = icmp sle i32 %0, 1, !dbg !153
  br i1 %cmp, label %if.then, label %if.end, !dbg !154

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !155
  br label %return, !dbg !155

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !157, metadata !DIExpression()), !dbg !158
  %1 = load i32, i32* %argc.addr, align 4, !dbg !159
  %2 = sub i32 0, 1
  %3 = add i32 %1, %2
  %sub = sub nsw i32 %1, 1, !dbg !160
  store i32 %3, i32* %n, align 4, !dbg !158
  call void @llvm.dbg.declare(metadata i32** %data, metadata !161, metadata !DIExpression()), !dbg !162
  %4 = load i32, i32* %n, align 4, !dbg !163
  %conv = sext i32 %4 to i64, !dbg !164
  %mul = mul i64 %conv, 4, !dbg !165
  %call = call i8* @malloc(i64 %mul), !dbg !166
  %5 = bitcast i8* %call to i32*, !dbg !167
  store i32* %5, i32** %data, align 8, !dbg !162
  %6 = load i32*, i32** %data, align 8, !dbg !168
  %tobool = icmp ne i32* %6, null, !dbg !168
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !170

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !171
  br label %return, !dbg !171

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !172, metadata !DIExpression()), !dbg !174
  store i32 0, i32* %i, align 4, !dbg !174
  br label %for.cond, !dbg !175

for.cond:                                         ; preds = %for.inc, %if.end2
  %7 = load i32, i32* %i, align 4, !dbg !176
  %8 = load i32, i32* %n, align 4, !dbg !178
  %cmp3 = icmp slt i32 %7, %8, !dbg !179
  br i1 %cmp3, label %for.body, label %for.end, !dbg !180

for.body:                                         ; preds = %for.cond
  %9 = load i8**, i8*** %argv.addr, align 8, !dbg !181
  %10 = load i32, i32* %i, align 4, !dbg !183
  %11 = sub i32 %10, 1764725164
  %12 = add i32 %11, 1
  %13 = add i32 %12, 1764725164
  %add = add nsw i32 %10, 1, !dbg !184
  %idxprom = sext i32 %13 to i64, !dbg !181
  %arrayidx = getelementptr inbounds i8*, i8** %9, i64 %idxprom, !dbg !181
  %14 = load i8*, i8** %arrayidx, align 8, !dbg !181
  %call5 = call i32 @atoi(i8* %14), !dbg !185
  %15 = load i32*, i32** %data, align 8, !dbg !186
  %16 = load i32, i32* %i, align 4, !dbg !187
  %idxprom6 = sext i32 %16 to i64, !dbg !186
  %arrayidx7 = getelementptr inbounds i32, i32* %15, i64 %idxprom6, !dbg !186
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !188
  br label %for.inc, !dbg !189

for.inc:                                          ; preds = %for.body
  %17 = load i32, i32* %i, align 4, !dbg !190
  %18 = sub i32 0, 1
  %19 = sub i32 %17, %18
  %inc = add nsw i32 %17, 1, !dbg !190
  store i32 %19, i32* %i, align 4, !dbg !190
  br label %for.cond, !dbg !191, !llvm.loop !192

for.end:                                          ; preds = %for.cond
  %20 = load i32, i32* %n, align 4, !dbg !194
  call void @simple_srand(i32 %20), !dbg !195
  %21 = load i32*, i32** %data, align 8, !dbg !196
  %22 = load i32, i32* %n, align 4, !dbg !197
  call void @bogo_sort(i32* %21, i32 %22), !dbg !198
  %23 = load i32*, i32** %data, align 8, !dbg !199
  %arrayidx8 = getelementptr inbounds i32, i32* %23, i64 0, !dbg !199
  %24 = load i32, i32* %arrayidx8, align 4, !dbg !199
  store i32 %24, i32* @result, align 4, !dbg !200
  %25 = load i32*, i32** %data, align 8, !dbg !201
  %26 = bitcast i32* %25 to i8*, !dbg !201
  call void @free(i8* %26), !dbg !202
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !203
  store i32 0, i32* %retval, align 4, !dbg !204
  br label %return, !dbg !204

return:                                           ; preds = %for.end, %if.then1, %if.then
  %27 = load i32, i32* %retval, align 4, !dbg !205
  ret i32 %27, !dbg !205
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !13, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !10, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/bogo_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!10 = !{!0, !11}
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "rand_seed", scope: !2, file: !13, line: 25, type: !9, isLocal: false, isDefinition: true)
!13 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/bogo_sort.c", directory: "/CC-Artifact")
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "simple_rand", scope: !13, file: !13, line: 27, type: !19, scopeLine: 27, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!7}
!21 = !DILocation(line: 28, column: 17, scope: !18)
!22 = !DILocation(line: 28, column: 27, scope: !18)
!23 = !DILocation(line: 28, column: 40, scope: !18)
!24 = !DILocation(line: 28, column: 15, scope: !18)
!25 = !DILocation(line: 29, column: 13, scope: !18)
!26 = !DILocation(line: 29, column: 23, scope: !18)
!27 = !DILocation(line: 29, column: 30, scope: !18)
!28 = !DILocation(line: 29, column: 5, scope: !18)
!29 = distinct !DISubprogram(name: "simple_srand", scope: !13, file: !13, line: 32, type: !30, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!30 = !DISubroutineType(types: !31)
!31 = !{null, !9}
!32 = !DILocalVariable(name: "seed", arg: 1, scope: !29, file: !13, line: 32, type: !9)
!33 = !DILocation(line: 32, column: 32, scope: !29)
!34 = !DILocation(line: 33, column: 17, scope: !29)
!35 = !DILocation(line: 33, column: 15, scope: !29)
!36 = !DILocation(line: 34, column: 1, scope: !29)
!37 = distinct !DISubprogram(name: "swap", scope: !13, file: !13, line: 36, type: !38, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!38 = !DISubroutineType(types: !39)
!39 = !{null, !6, !6}
!40 = !DILocalVariable(name: "a", arg: 1, scope: !37, file: !13, line: 36, type: !6)
!41 = !DILocation(line: 36, column: 16, scope: !37)
!42 = !DILocalVariable(name: "b", arg: 2, scope: !37, file: !13, line: 36, type: !6)
!43 = !DILocation(line: 36, column: 24, scope: !37)
!44 = !DILocalVariable(name: "t", scope: !37, file: !13, line: 37, type: !7)
!45 = !DILocation(line: 37, column: 9, scope: !37)
!46 = !DILocation(line: 37, column: 14, scope: !37)
!47 = !DILocation(line: 37, column: 13, scope: !37)
!48 = !DILocation(line: 38, column: 11, scope: !37)
!49 = !DILocation(line: 38, column: 10, scope: !37)
!50 = !DILocation(line: 38, column: 6, scope: !37)
!51 = !DILocation(line: 38, column: 8, scope: !37)
!52 = !DILocation(line: 39, column: 10, scope: !37)
!53 = !DILocation(line: 39, column: 6, scope: !37)
!54 = !DILocation(line: 39, column: 8, scope: !37)
!55 = !DILocation(line: 40, column: 1, scope: !37)
!56 = distinct !DISubprogram(name: "is_sorted", scope: !13, file: !13, line: 42, type: !57, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!57 = !DISubroutineType(types: !58)
!58 = !{!7, !6, !7}
!59 = !DILocalVariable(name: "arr", arg: 1, scope: !56, file: !13, line: 42, type: !6)
!60 = !DILocation(line: 42, column: 20, scope: !56)
!61 = !DILocalVariable(name: "n", arg: 2, scope: !56, file: !13, line: 42, type: !7)
!62 = !DILocation(line: 42, column: 29, scope: !56)
!63 = !DILocalVariable(name: "i", scope: !64, file: !13, line: 43, type: !7)
!64 = distinct !DILexicalBlock(scope: !56, file: !13, line: 43, column: 5)
!65 = !DILocation(line: 43, column: 14, scope: !64)
!66 = !DILocation(line: 43, column: 10, scope: !64)
!67 = !DILocation(line: 43, column: 21, scope: !68)
!68 = distinct !DILexicalBlock(scope: !64, file: !13, line: 43, column: 5)
!69 = !DILocation(line: 43, column: 25, scope: !68)
!70 = !DILocation(line: 43, column: 23, scope: !68)
!71 = !DILocation(line: 43, column: 5, scope: !64)
!72 = !DILocation(line: 44, column: 13, scope: !73)
!73 = distinct !DILexicalBlock(scope: !74, file: !13, line: 44, column: 13)
!74 = distinct !DILexicalBlock(scope: !68, file: !13, line: 43, column: 33)
!75 = !DILocation(line: 44, column: 17, scope: !73)
!76 = !DILocation(line: 44, column: 19, scope: !73)
!77 = !DILocation(line: 44, column: 26, scope: !73)
!78 = !DILocation(line: 44, column: 30, scope: !73)
!79 = !DILocation(line: 44, column: 24, scope: !73)
!80 = !DILocation(line: 44, column: 13, scope: !74)
!81 = !DILocation(line: 44, column: 34, scope: !73)
!82 = !DILocation(line: 45, column: 5, scope: !74)
!83 = !DILocation(line: 43, column: 28, scope: !68)
!84 = !DILocation(line: 43, column: 5, scope: !68)
!85 = distinct !{!85, !71, !86}
!86 = !DILocation(line: 45, column: 5, scope: !64)
!87 = !DILocation(line: 46, column: 5, scope: !56)
!88 = !DILocation(line: 47, column: 1, scope: !56)
!89 = distinct !DISubprogram(name: "shuffle", scope: !13, file: !13, line: 49, type: !90, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!90 = !DISubroutineType(types: !91)
!91 = !{null, !6, !7}
!92 = !DILocalVariable(name: "arr", arg: 1, scope: !89, file: !13, line: 49, type: !6)
!93 = !DILocation(line: 49, column: 19, scope: !89)
!94 = !DILocalVariable(name: "n", arg: 2, scope: !89, file: !13, line: 49, type: !7)
!95 = !DILocation(line: 49, column: 28, scope: !89)
!96 = !DILocalVariable(name: "i", scope: !97, file: !13, line: 50, type: !7)
!97 = distinct !DILexicalBlock(scope: !89, file: !13, line: 50, column: 5)
!98 = !DILocation(line: 50, column: 14, scope: !97)
!99 = !DILocation(line: 50, column: 18, scope: !97)
!100 = !DILocation(line: 50, column: 20, scope: !97)
!101 = !DILocation(line: 50, column: 10, scope: !97)
!102 = !DILocation(line: 50, column: 25, scope: !103)
!103 = distinct !DILexicalBlock(scope: !97, file: !13, line: 50, column: 5)
!104 = !DILocation(line: 50, column: 27, scope: !103)
!105 = !DILocation(line: 50, column: 5, scope: !97)
!106 = !DILocalVariable(name: "j", scope: !107, file: !13, line: 51, type: !7)
!107 = distinct !DILexicalBlock(scope: !103, file: !13, line: 50, column: 37)
!108 = !DILocation(line: 51, column: 13, scope: !107)
!109 = !DILocation(line: 51, column: 17, scope: !107)
!110 = !DILocation(line: 51, column: 34, scope: !107)
!111 = !DILocation(line: 51, column: 36, scope: !107)
!112 = !DILocation(line: 51, column: 31, scope: !107)
!113 = !DILocation(line: 52, column: 15, scope: !107)
!114 = !DILocation(line: 52, column: 19, scope: !107)
!115 = !DILocation(line: 52, column: 24, scope: !107)
!116 = !DILocation(line: 52, column: 28, scope: !107)
!117 = !DILocation(line: 52, column: 9, scope: !107)
!118 = !DILocation(line: 53, column: 5, scope: !107)
!119 = !DILocation(line: 50, column: 32, scope: !103)
!120 = !DILocation(line: 50, column: 5, scope: !103)
!121 = distinct !{!121, !105, !122}
!122 = !DILocation(line: 53, column: 5, scope: !97)
!123 = !DILocation(line: 54, column: 1, scope: !89)
!124 = distinct !DISubprogram(name: "bogo_sort", scope: !13, file: !13, line: 56, type: !90, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!125 = !DILocalVariable(name: "arr", arg: 1, scope: !124, file: !13, line: 56, type: !6)
!126 = !DILocation(line: 56, column: 21, scope: !124)
!127 = !DILocalVariable(name: "n", arg: 2, scope: !124, file: !13, line: 56, type: !7)
!128 = !DILocation(line: 56, column: 30, scope: !124)
!129 = !DILocation(line: 57, column: 5, scope: !124)
!130 = !DILocation(line: 57, column: 23, scope: !124)
!131 = !DILocation(line: 57, column: 28, scope: !124)
!132 = !DILocation(line: 57, column: 13, scope: !124)
!133 = !DILocation(line: 57, column: 12, scope: !124)
!134 = !DILocation(line: 58, column: 17, scope: !135)
!135 = distinct !DILexicalBlock(scope: !124, file: !13, line: 57, column: 32)
!136 = !DILocation(line: 58, column: 22, scope: !135)
!137 = !DILocation(line: 58, column: 9, scope: !135)
!138 = distinct !{!138, !129, !139}
!139 = !DILocation(line: 59, column: 5, scope: !124)
!140 = !DILocation(line: 60, column: 1, scope: !124)
!141 = distinct !DISubprogram(name: "main", scope: !13, file: !13, line: 62, type: !142, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!142 = !DISubroutineType(types: !143)
!143 = !{!7, !7, !144}
!144 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !145, size: 64)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !146, size: 64)
!146 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!147 = !DILocalVariable(name: "argc", arg: 1, scope: !141, file: !13, line: 62, type: !7)
!148 = !DILocation(line: 62, column: 14, scope: !141)
!149 = !DILocalVariable(name: "argv", arg: 2, scope: !141, file: !13, line: 62, type: !144)
!150 = !DILocation(line: 62, column: 26, scope: !141)
!151 = !DILocation(line: 63, column: 9, scope: !152)
!152 = distinct !DILexicalBlock(scope: !141, file: !13, line: 63, column: 9)
!153 = !DILocation(line: 63, column: 14, scope: !152)
!154 = !DILocation(line: 63, column: 9, scope: !141)
!155 = !DILocation(line: 64, column: 9, scope: !156)
!156 = distinct !DILexicalBlock(scope: !152, file: !13, line: 63, column: 20)
!157 = !DILocalVariable(name: "n", scope: !141, file: !13, line: 67, type: !7)
!158 = !DILocation(line: 67, column: 9, scope: !141)
!159 = !DILocation(line: 67, column: 13, scope: !141)
!160 = !DILocation(line: 67, column: 18, scope: !141)
!161 = !DILocalVariable(name: "data", scope: !141, file: !13, line: 68, type: !6)
!162 = !DILocation(line: 68, column: 10, scope: !141)
!163 = !DILocation(line: 68, column: 46, scope: !141)
!164 = !DILocation(line: 68, column: 31, scope: !141)
!165 = !DILocation(line: 68, column: 48, scope: !141)
!166 = !DILocation(line: 68, column: 24, scope: !141)
!167 = !DILocation(line: 68, column: 17, scope: !141)
!168 = !DILocation(line: 69, column: 10, scope: !169)
!169 = distinct !DILexicalBlock(scope: !141, file: !13, line: 69, column: 9)
!170 = !DILocation(line: 69, column: 9, scope: !141)
!171 = !DILocation(line: 69, column: 16, scope: !169)
!172 = !DILocalVariable(name: "i", scope: !173, file: !13, line: 71, type: !7)
!173 = distinct !DILexicalBlock(scope: !141, file: !13, line: 71, column: 5)
!174 = !DILocation(line: 71, column: 14, scope: !173)
!175 = !DILocation(line: 71, column: 10, scope: !173)
!176 = !DILocation(line: 71, column: 21, scope: !177)
!177 = distinct !DILexicalBlock(scope: !173, file: !13, line: 71, column: 5)
!178 = !DILocation(line: 71, column: 25, scope: !177)
!179 = !DILocation(line: 71, column: 23, scope: !177)
!180 = !DILocation(line: 71, column: 5, scope: !173)
!181 = !DILocation(line: 72, column: 24, scope: !182)
!182 = distinct !DILexicalBlock(scope: !177, file: !13, line: 71, column: 33)
!183 = !DILocation(line: 72, column: 29, scope: !182)
!184 = !DILocation(line: 72, column: 31, scope: !182)
!185 = !DILocation(line: 72, column: 19, scope: !182)
!186 = !DILocation(line: 72, column: 9, scope: !182)
!187 = !DILocation(line: 72, column: 14, scope: !182)
!188 = !DILocation(line: 72, column: 17, scope: !182)
!189 = !DILocation(line: 73, column: 5, scope: !182)
!190 = !DILocation(line: 71, column: 28, scope: !177)
!191 = !DILocation(line: 71, column: 5, scope: !177)
!192 = distinct !{!192, !180, !193}
!193 = !DILocation(line: 73, column: 5, scope: !173)
!194 = !DILocation(line: 75, column: 32, scope: !141)
!195 = !DILocation(line: 75, column: 5, scope: !141)
!196 = !DILocation(line: 77, column: 15, scope: !141)
!197 = !DILocation(line: 77, column: 21, scope: !141)
!198 = !DILocation(line: 77, column: 5, scope: !141)
!199 = !DILocation(line: 79, column: 14, scope: !141)
!200 = !DILocation(line: 79, column: 12, scope: !141)
!201 = !DILocation(line: 81, column: 10, scope: !141)
!202 = !DILocation(line: 81, column: 5, scope: !141)
!203 = !DILocation(line: 83, column: 5, scope: !141)
!204 = !DILocation(line: 84, column: 5, scope: !141)
!205 = !DILocation(line: 85, column: 1, scope: !141)

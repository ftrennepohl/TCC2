; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/alternating_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/alternating_sum.c"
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
  %alt_sum = alloca i32, align 4
  %sign = alloca i32, align 4
  %i = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %alt_sum, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 0, i32* %alt_sum, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %sign, metadata !30, metadata !DIExpression()), !dbg !31
  store i32 1, i32* %sign, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32* %i, metadata !32, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %i, align 4, !dbg !34
  br label %for.cond, !dbg !35

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !36
  %2 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp1 = icmp slt i32 %1, %2, !dbg !39
  br i1 %cmp1, label %for.body, label %for.end, !dbg !40

for.body:                                         ; preds = %for.cond
  %3 = load i32, i32* %sign, align 4, !dbg !41
  %4 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %5 = load i32, i32* %i, align 4, !dbg !44
  %idxprom = sext i32 %5 to i64, !dbg !43
  %arrayidx = getelementptr inbounds i8*, i8** %4, i64 %idxprom, !dbg !43
  %6 = load i8*, i8** %arrayidx, align 8, !dbg !43
  %call = call i32 @atoi(i8* %6), !dbg !45
  %mul = mul nsw i32 %3, %call, !dbg !46
  %7 = load i32, i32* %alt_sum, align 4, !dbg !47
  %8 = add i32 %7, -1015999885
  %9 = add i32 %8, %mul
  %10 = sub i32 %9, -1015999885
  %add = add nsw i32 %7, %mul, !dbg !47
  store i32 %10, i32* %alt_sum, align 4, !dbg !47
  %11 = load i32, i32* %sign, align 4, !dbg !48
  %12 = sub i32 0, -991227213
  %13 = sub i32 %12, %11
  %14 = add i32 %13, -991227213
  %sub = sub nsw i32 0, %11, !dbg !49
  store i32 %14, i32* %sign, align 4, !dbg !50
  br label %for.inc, !dbg !51

for.inc:                                          ; preds = %for.body
  %15 = load i32, i32* %i, align 4, !dbg !52
  %16 = add i32 %15, -283915164
  %17 = add i32 %16, 1
  %18 = sub i32 %17, -283915164
  %inc = add nsw i32 %15, 1, !dbg !52
  store i32 %18, i32* %i, align 4, !dbg !52
  br label %for.cond, !dbg !53, !llvm.loop !54

for.end:                                          ; preds = %for.cond
  %19 = load i32, i32* %alt_sum, align 4, !dbg !56
  store i32 %19, i32* @result, align 4, !dbg !57
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !58
  store i32 0, i32* %retval, align 4, !dbg !59
  br label %return, !dbg !59

return:                                           ; preds = %for.end, %if.then
  %20 = load i32, i32* %retval, align 4, !dbg !60
  ret i32 %20, !dbg !60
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/alternating_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/alternating_sum.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 25, type: !13, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 25, type: !7)
!19 = !DILocation(line: 25, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 25, type: !15)
!21 = !DILocation(line: 25, column: 26, scope: !12)
!22 = !DILocation(line: 26, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 26, column: 9)
!24 = !DILocation(line: 26, column: 14, scope: !23)
!25 = !DILocation(line: 26, column: 9, scope: !12)
!26 = !DILocation(line: 27, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 26, column: 20)
!28 = !DILocalVariable(name: "alt_sum", scope: !12, file: !6, line: 30, type: !7)
!29 = !DILocation(line: 30, column: 9, scope: !12)
!30 = !DILocalVariable(name: "sign", scope: !12, file: !6, line: 31, type: !7)
!31 = !DILocation(line: 31, column: 9, scope: !12)
!32 = !DILocalVariable(name: "i", scope: !33, file: !6, line: 33, type: !7)
!33 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!34 = !DILocation(line: 33, column: 14, scope: !33)
!35 = !DILocation(line: 33, column: 10, scope: !33)
!36 = !DILocation(line: 33, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 33, column: 5)
!38 = !DILocation(line: 33, column: 25, scope: !37)
!39 = !DILocation(line: 33, column: 23, scope: !37)
!40 = !DILocation(line: 33, column: 5, scope: !33)
!41 = !DILocation(line: 34, column: 20, scope: !42)
!42 = distinct !DILexicalBlock(scope: !37, file: !6, line: 33, column: 36)
!43 = !DILocation(line: 34, column: 32, scope: !42)
!44 = !DILocation(line: 34, column: 37, scope: !42)
!45 = !DILocation(line: 34, column: 27, scope: !42)
!46 = !DILocation(line: 34, column: 25, scope: !42)
!47 = !DILocation(line: 34, column: 17, scope: !42)
!48 = !DILocation(line: 35, column: 17, scope: !42)
!49 = !DILocation(line: 35, column: 16, scope: !42)
!50 = !DILocation(line: 35, column: 14, scope: !42)
!51 = !DILocation(line: 36, column: 5, scope: !42)
!52 = !DILocation(line: 33, column: 31, scope: !37)
!53 = !DILocation(line: 33, column: 5, scope: !37)
!54 = distinct !{!54, !40, !55}
!55 = !DILocation(line: 36, column: 5, scope: !33)
!56 = !DILocation(line: 38, column: 14, scope: !12)
!57 = !DILocation(line: 38, column: 12, scope: !12)
!58 = !DILocation(line: 40, column: 5, scope: !12)
!59 = !DILocation(line: 42, column: 5, scope: !12)
!60 = !DILocation(line: 43, column: 1, scope: !12)

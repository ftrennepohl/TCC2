; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/sum.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %sum = alloca i32, align 4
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
  %1 = load i32, i32* @x
  %2 = load i32, i32* @y
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then, %originalBBalteredBB
  store i32 1, i32* %retval, align 4, !dbg !26
  %9 = load i32, i32* @x
  %10 = load i32, i32* @y
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %return, !dbg !26

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 0, i32* %sum, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !30, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %originalBBpart211, %if.end
  %17 = load i32, i32* %i, align 4, !dbg !34
  %18 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %17, %18, !dbg !37
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %for.cond
  %19 = load i8**, i8*** %argv.addr, align 8, !dbg !39
  %20 = load i32, i32* %i, align 4, !dbg !41
  %idxprom = sext i32 %20 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %19, i64 %idxprom, !dbg !39
  %21 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %21), !dbg !42
  %22 = load i32, i32* %sum, align 4, !dbg !43
  %add = add nsw i32 %22, %call, !dbg !43
  store i32 %add, i32* %sum, align 4, !dbg !43
  br label %for.inc, !dbg !44

for.inc:                                          ; preds = %for.body
  %23 = load i32, i32* @x
  %24 = load i32, i32* @y
  %25 = sub i32 %23, 1
  %26 = mul i32 %23, %25
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %24, 10
  %30 = or i1 %28, %29
  br i1 %30, label %originalBB3, label %originalBB3alteredBB

originalBB3:                                      ; preds = %for.inc, %originalBB3alteredBB
  %31 = load i32, i32* %i, align 4, !dbg !45
  %inc = add nsw i32 %31, 1, !dbg !45
  store i32 %inc, i32* %i, align 4, !dbg !45
  %32 = load i32, i32* @x
  %33 = load i32, i32* @y
  %34 = sub i32 %32, 1
  %35 = mul i32 %32, %34
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %33, 10
  %39 = or i1 %37, %38
  br i1 %39, label %originalBBpart211, label %originalBB3alteredBB

originalBBpart211:                                ; preds = %originalBB3
  br label %for.cond, !dbg !46, !llvm.loop !47

for.end:                                          ; preds = %for.cond
  %40 = load i32, i32* %sum, align 4, !dbg !49
  store i32 %40, i32* @result, align 4, !dbg !50
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !51
  store i32 0, i32* %retval, align 4, !dbg !52
  br label %return, !dbg !52

return:                                           ; preds = %for.end, %originalBBpart2
  %41 = load i32, i32* @x
  %42 = load i32, i32* @y
  %43 = sub i32 %41, 1
  %44 = mul i32 %41, %43
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %42, 10
  %48 = or i1 %46, %47
  br i1 %48, label %originalBB13, label %originalBB13alteredBB

originalBB13:                                     ; preds = %return, %originalBB13alteredBB
  %49 = load i32, i32* %retval, align 4, !dbg !53
  %50 = load i32, i32* @x
  %51 = load i32, i32* @y
  %52 = sub i32 %50, 1
  %53 = mul i32 %50, %52
  %54 = urem i32 %53, 2
  %55 = icmp eq i32 %54, 0
  %56 = icmp slt i32 %51, 10
  %57 = or i1 %55, %56
  br i1 %57, label %originalBBpart215, label %originalBB13alteredBB

originalBBpart215:                                ; preds = %originalBB13
  ret i32 %49, !dbg !53

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %originalBB

originalBB3alteredBB:                             ; preds = %originalBB3, %for.inc
  %58 = load i32, i32* %i, align 4, !dbg !45
  %_ = sub i32 0, %58
  %gen = add i32 %_, 1
  %_4 = sub i32 0, %58
  %gen5 = add i32 %_4, 1
  %_6 = sub i32 0, %58
  %gen7 = add i32 %_6, 1
  %_8 = sub i32 0, %58
  %gen9 = add i32 %_8, 1
  %incalteredBB = add nsw i32 %58, 1, !dbg !45
  store i32 %incalteredBB, i32* %i, align 4, !dbg !45
  br label %originalBB3

originalBB13alteredBB:                            ; preds = %originalBB13, %return
  %59 = load i32, i32* %retval, align 4, !dbg !53
  br label %originalBB13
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/sum.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 26, type: !7)
!29 = !DILocation(line: 26, column: 9, scope: !12)
!30 = !DILocalVariable(name: "i", scope: !31, file: !6, line: 28, type: !7)
!31 = distinct !DILexicalBlock(scope: !12, file: !6, line: 28, column: 5)
!32 = !DILocation(line: 28, column: 14, scope: !31)
!33 = !DILocation(line: 28, column: 10, scope: !31)
!34 = !DILocation(line: 28, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !31, file: !6, line: 28, column: 5)
!36 = !DILocation(line: 28, column: 25, scope: !35)
!37 = !DILocation(line: 28, column: 23, scope: !35)
!38 = !DILocation(line: 28, column: 5, scope: !31)
!39 = !DILocation(line: 29, column: 21, scope: !40)
!40 = distinct !DILexicalBlock(scope: !35, file: !6, line: 28, column: 36)
!41 = !DILocation(line: 29, column: 26, scope: !40)
!42 = !DILocation(line: 29, column: 16, scope: !40)
!43 = !DILocation(line: 29, column: 13, scope: !40)
!44 = !DILocation(line: 30, column: 5, scope: !40)
!45 = !DILocation(line: 28, column: 31, scope: !35)
!46 = !DILocation(line: 28, column: 5, scope: !35)
!47 = distinct !{!47, !38, !48}
!48 = !DILocation(line: 30, column: 5, scope: !31)
!49 = !DILocation(line: 32, column: 14, scope: !12)
!50 = !DILocation(line: 32, column: 12, scope: !12)
!51 = !DILocation(line: 34, column: 5, scope: !12)
!52 = !DILocation(line: 36, column: 5, scope: !12)
!53 = !DILocation(line: 37, column: 1, scope: !12)

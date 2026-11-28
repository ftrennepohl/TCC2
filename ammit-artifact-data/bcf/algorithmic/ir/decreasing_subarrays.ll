; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_subarrays.c"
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
  %n = alloca i32, align 4
  %total = alloca i32, align 4
  %length = alloca i32, align 4
  %i = alloca i32, align 4
  %prev = alloca i32, align 4
  %curr = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %n, metadata !28, metadata !DIExpression()), !dbg !29
  %1 = load i32, i32* %argc.addr, align 4, !dbg !30
  %sub = sub nsw i32 %1, 1, !dbg !31
  store i32 %sub, i32* %n, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %total, metadata !32, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %total, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %length, metadata !34, metadata !DIExpression()), !dbg !35
  store i32 1, i32* %length, align 4, !dbg !35
  call void @llvm.dbg.declare(metadata i32* %i, metadata !36, metadata !DIExpression()), !dbg !38
  store i32 2, i32* %i, align 4, !dbg !38
  br label %for.cond, !dbg !39

for.cond:                                         ; preds = %for.inc, %if.end
  %2 = load i32, i32* %i, align 4, !dbg !40
  %3 = load i32, i32* %n, align 4, !dbg !42
  %cmp1 = icmp sle i32 %2, %3, !dbg !43
  br i1 %cmp1, label %for.body, label %for.end, !dbg !44

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %prev, metadata !45, metadata !DIExpression()), !dbg !47
  %4 = load i8**, i8*** %argv.addr, align 8, !dbg !48
  %5 = load i32, i32* %i, align 4, !dbg !49
  %sub2 = sub nsw i32 %5, 1, !dbg !50
  %idxprom = sext i32 %sub2 to i64, !dbg !48
  %arrayidx = getelementptr inbounds i8*, i8** %4, i64 %idxprom, !dbg !48
  %6 = load i8*, i8** %arrayidx, align 8, !dbg !48
  %call = call i32 @atoi(i8* %6), !dbg !51
  store i32 %call, i32* %prev, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata i32* %curr, metadata !52, metadata !DIExpression()), !dbg !53
  %7 = load i8**, i8*** %argv.addr, align 8, !dbg !54
  %8 = load i32, i32* %i, align 4, !dbg !55
  %idxprom3 = sext i32 %8 to i64, !dbg !54
  %arrayidx4 = getelementptr inbounds i8*, i8** %7, i64 %idxprom3, !dbg !54
  %9 = load i8*, i8** %arrayidx4, align 8, !dbg !54
  %call5 = call i32 @atoi(i8* %9), !dbg !56
  store i32 %call5, i32* %curr, align 4, !dbg !53
  %10 = load i32, i32* %curr, align 4, !dbg !57
  %11 = load i32, i32* %prev, align 4, !dbg !59
  %cmp6 = icmp slt i32 %10, %11, !dbg !60
  br i1 %cmp6, label %if.then7, label %if.else, !dbg !61

if.then7:                                         ; preds = %for.body
  %12 = load i32, i32* @x
  %13 = load i32, i32* @y
  %14 = sub i32 %12, 1
  %15 = mul i32 %12, %14
  %16 = urem i32 %15, 2
  %17 = icmp eq i32 %16, 0
  %18 = icmp slt i32 %13, 10
  %19 = or i1 %17, %18
  br i1 %19, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then7, %originalBBalteredBB
  %20 = load i32, i32* %length, align 4, !dbg !62
  %inc = add nsw i32 %20, 1, !dbg !62
  store i32 %inc, i32* %length, align 4, !dbg !62
  %21 = load i32, i32* @x
  %22 = load i32, i32* @y
  %23 = sub i32 %21, 1
  %24 = mul i32 %21, %23
  %25 = urem i32 %24, 2
  %26 = icmp eq i32 %25, 0
  %27 = icmp slt i32 %22, 10
  %28 = or i1 %26, %27
  br i1 %28, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %if.end8, !dbg !64

if.else:                                          ; preds = %for.body
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 %29, 1
  %32 = mul i32 %29, %31
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %30, 10
  %36 = or i1 %34, %35
  br i1 %36, label %originalBB22, label %originalBB22alteredBB

originalBB22:                                     ; preds = %if.else, %originalBB22alteredBB
  store i32 1, i32* %length, align 4, !dbg !65
  %37 = load i32, i32* @x
  %38 = load i32, i32* @y
  %39 = sub i32 %37, 1
  %40 = mul i32 %37, %39
  %41 = urem i32 %40, 2
  %42 = icmp eq i32 %41, 0
  %43 = icmp slt i32 %38, 10
  %44 = or i1 %42, %43
  br i1 %44, label %originalBBpart224, label %originalBB22alteredBB

originalBBpart224:                                ; preds = %originalBB22
  br label %if.end8

if.end8:                                          ; preds = %originalBBpart224, %originalBBpart2
  %45 = load i32, i32* %length, align 4, !dbg !67
  %46 = load i32, i32* %total, align 4, !dbg !68
  %add = add nsw i32 %46, %45, !dbg !68
  store i32 %add, i32* %total, align 4, !dbg !68
  br label %for.inc, !dbg !69

for.inc:                                          ; preds = %if.end8
  %47 = load i32, i32* %i, align 4, !dbg !70
  %inc9 = add nsw i32 %47, 1, !dbg !70
  store i32 %inc9, i32* %i, align 4, !dbg !70
  br label %for.cond, !dbg !71, !llvm.loop !72

for.end:                                          ; preds = %for.cond
  %48 = load i32, i32* %total, align 4, !dbg !74
  %add10 = add nsw i32 %48, 1, !dbg !74
  store i32 %add10, i32* %total, align 4, !dbg !74
  %49 = load i32, i32* %total, align 4, !dbg !75
  store i32 %49, i32* @result, align 4, !dbg !76
  %call11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !77
  store i32 0, i32* %retval, align 4, !dbg !78
  br label %return, !dbg !78

return:                                           ; preds = %for.end, %if.then
  %50 = load i32, i32* %retval, align 4, !dbg !79
  ret i32 %50, !dbg !79

originalBBalteredBB:                              ; preds = %originalBB, %if.then7
  %51 = load i32, i32* %length, align 4, !dbg !62
  %_ = sub i32 0, %51
  %gen = add i32 %_, 1
  %_12 = sub i32 %51, 1
  %gen13 = mul i32 %_12, 1
  %_14 = shl i32 %51, 1
  %_15 = sub i32 %51, 1
  %gen16 = mul i32 %_15, 1
  %_17 = shl i32 %51, 1
  %_18 = sub i32 0, %51
  %gen19 = add i32 %_18, 1
  %_20 = sub i32 %51, 1
  %gen21 = mul i32 %_20, 1
  %incalteredBB = add nsw i32 %51, 1, !dbg !62
  store i32 %incalteredBB, i32* %length, align 4, !dbg !62
  br label %originalBB

originalBB22alteredBB:                            ; preds = %originalBB22, %if.else
  store i32 1, i32* %length, align 4, !dbg !65
  br label %originalBB22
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 23, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/decreasing_subarrays.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 28, type: !13, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 28, type: !7)
!19 = !DILocation(line: 28, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 28, type: !15)
!21 = !DILocation(line: 28, column: 26, scope: !12)
!22 = !DILocation(line: 29, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 9)
!24 = !DILocation(line: 29, column: 14, scope: !23)
!25 = !DILocation(line: 29, column: 9, scope: !12)
!26 = !DILocation(line: 30, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 29, column: 20)
!28 = !DILocalVariable(name: "n", scope: !12, file: !6, line: 33, type: !7)
!29 = !DILocation(line: 33, column: 9, scope: !12)
!30 = !DILocation(line: 33, column: 13, scope: !12)
!31 = !DILocation(line: 33, column: 18, scope: !12)
!32 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 34, type: !7)
!33 = !DILocation(line: 34, column: 9, scope: !12)
!34 = !DILocalVariable(name: "length", scope: !12, file: !6, line: 35, type: !7)
!35 = !DILocation(line: 35, column: 9, scope: !12)
!36 = !DILocalVariable(name: "i", scope: !37, file: !6, line: 37, type: !7)
!37 = distinct !DILexicalBlock(scope: !12, file: !6, line: 37, column: 5)
!38 = !DILocation(line: 37, column: 14, scope: !37)
!39 = !DILocation(line: 37, column: 10, scope: !37)
!40 = !DILocation(line: 37, column: 21, scope: !41)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 37, column: 5)
!42 = !DILocation(line: 37, column: 26, scope: !41)
!43 = !DILocation(line: 37, column: 23, scope: !41)
!44 = !DILocation(line: 37, column: 5, scope: !37)
!45 = !DILocalVariable(name: "prev", scope: !46, file: !6, line: 38, type: !7)
!46 = distinct !DILexicalBlock(scope: !41, file: !6, line: 37, column: 34)
!47 = !DILocation(line: 38, column: 13, scope: !46)
!48 = !DILocation(line: 38, column: 25, scope: !46)
!49 = !DILocation(line: 38, column: 30, scope: !46)
!50 = !DILocation(line: 38, column: 32, scope: !46)
!51 = !DILocation(line: 38, column: 20, scope: !46)
!52 = !DILocalVariable(name: "curr", scope: !46, file: !6, line: 39, type: !7)
!53 = !DILocation(line: 39, column: 13, scope: !46)
!54 = !DILocation(line: 39, column: 25, scope: !46)
!55 = !DILocation(line: 39, column: 30, scope: !46)
!56 = !DILocation(line: 39, column: 20, scope: !46)
!57 = !DILocation(line: 40, column: 13, scope: !58)
!58 = distinct !DILexicalBlock(scope: !46, file: !6, line: 40, column: 13)
!59 = !DILocation(line: 40, column: 20, scope: !58)
!60 = !DILocation(line: 40, column: 18, scope: !58)
!61 = !DILocation(line: 40, column: 13, scope: !46)
!62 = !DILocation(line: 41, column: 19, scope: !63)
!63 = distinct !DILexicalBlock(scope: !58, file: !6, line: 40, column: 26)
!64 = !DILocation(line: 42, column: 9, scope: !63)
!65 = !DILocation(line: 43, column: 20, scope: !66)
!66 = distinct !DILexicalBlock(scope: !58, file: !6, line: 42, column: 16)
!67 = !DILocation(line: 45, column: 18, scope: !46)
!68 = !DILocation(line: 45, column: 15, scope: !46)
!69 = !DILocation(line: 46, column: 5, scope: !46)
!70 = !DILocation(line: 37, column: 30, scope: !41)
!71 = !DILocation(line: 37, column: 5, scope: !41)
!72 = distinct !{!72, !44, !73}
!73 = !DILocation(line: 46, column: 5, scope: !37)
!74 = !DILocation(line: 49, column: 11, scope: !12)
!75 = !DILocation(line: 52, column: 14, scope: !12)
!76 = !DILocation(line: 52, column: 12, scope: !12)
!77 = !DILocation(line: 54, column: 5, scope: !12)
!78 = !DILocation(line: 56, column: 5, scope: !12)
!79 = !DILocation(line: 57, column: 1, scope: !12)

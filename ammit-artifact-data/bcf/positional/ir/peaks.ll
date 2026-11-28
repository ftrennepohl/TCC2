; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/peaks.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/peaks.c"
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
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %left = alloca i32, align 4
  %current = alloca i32, align 4
  %right = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  %cmp = icmp sle i32 %0, 3, !dbg !24
  br i1 %cmp, label %if.then, label %if.end, !dbg !25

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %return, !dbg !26

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 0, i32* %count, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !30, metadata !DIExpression()), !dbg !32
  store i32 2, i32* %i, align 4, !dbg !32
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %originalBBpart231, %if.end
  %1 = load i32, i32* @x
  %2 = load i32, i32* @y
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.cond, %originalBBalteredBB
  %9 = load i32, i32* %i, align 4, !dbg !34
  %10 = load i32, i32* %argc.addr, align 4, !dbg !36
  %sub = sub nsw i32 %10, 1, !dbg !37
  %cmp1 = icmp slt i32 %9, %sub, !dbg !38
  %11 = load i32, i32* @x
  %12 = load i32, i32* @y
  %13 = sub i32 %11, 1
  %14 = mul i32 %11, %13
  %15 = urem i32 %14, 2
  %16 = icmp eq i32 %15, 0
  %17 = icmp slt i32 %12, 10
  %18 = or i1 %16, %17
  br i1 %18, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp1, label %for.body, label %for.end, !dbg !39

for.body:                                         ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %left, metadata !40, metadata !DIExpression()), !dbg !42
  %19 = load i8**, i8*** %argv.addr, align 8, !dbg !43
  %20 = load i32, i32* %i, align 4, !dbg !44
  %sub2 = sub nsw i32 %20, 1, !dbg !45
  %idxprom = sext i32 %sub2 to i64, !dbg !43
  %arrayidx = getelementptr inbounds i8*, i8** %19, i64 %idxprom, !dbg !43
  %21 = load i8*, i8** %arrayidx, align 8, !dbg !43
  %call = call i32 @atoi(i8* %21), !dbg !46
  store i32 %call, i32* %left, align 4, !dbg !42
  call void @llvm.dbg.declare(metadata i32* %current, metadata !47, metadata !DIExpression()), !dbg !48
  %22 = load i8**, i8*** %argv.addr, align 8, !dbg !49
  %23 = load i32, i32* %i, align 4, !dbg !50
  %idxprom3 = sext i32 %23 to i64, !dbg !49
  %arrayidx4 = getelementptr inbounds i8*, i8** %22, i64 %idxprom3, !dbg !49
  %24 = load i8*, i8** %arrayidx4, align 8, !dbg !49
  %call5 = call i32 @atoi(i8* %24), !dbg !51
  store i32 %call5, i32* %current, align 4, !dbg !48
  call void @llvm.dbg.declare(metadata i32* %right, metadata !52, metadata !DIExpression()), !dbg !53
  %25 = load i8**, i8*** %argv.addr, align 8, !dbg !54
  %26 = load i32, i32* %i, align 4, !dbg !55
  %add = add nsw i32 %26, 1, !dbg !56
  %idxprom6 = sext i32 %add to i64, !dbg !54
  %arrayidx7 = getelementptr inbounds i8*, i8** %25, i64 %idxprom6, !dbg !54
  %27 = load i8*, i8** %arrayidx7, align 8, !dbg !54
  %call8 = call i32 @atoi(i8* %27), !dbg !57
  store i32 %call8, i32* %right, align 4, !dbg !53
  %28 = load i32, i32* %current, align 4, !dbg !58
  %29 = load i32, i32* %left, align 4, !dbg !60
  %cmp9 = icmp sgt i32 %28, %29, !dbg !61
  br i1 %cmp9, label %land.lhs.true, label %if.end12, !dbg !62

land.lhs.true:                                    ; preds = %for.body
  %30 = load i32, i32* %current, align 4, !dbg !63
  %31 = load i32, i32* %right, align 4, !dbg !64
  %cmp10 = icmp sgt i32 %30, %31, !dbg !65
  br i1 %cmp10, label %if.then11, label %if.end12, !dbg !66

if.then11:                                        ; preds = %land.lhs.true
  %32 = load i32, i32* %count, align 4, !dbg !67
  %inc = add nsw i32 %32, 1, !dbg !67
  store i32 %inc, i32* %count, align 4, !dbg !67
  br label %if.end12, !dbg !69

if.end12:                                         ; preds = %if.then11, %land.lhs.true, %for.body
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBB15, label %originalBB15alteredBB

originalBB15:                                     ; preds = %if.end12, %originalBB15alteredBB
  %41 = load i32, i32* @x
  %42 = load i32, i32* @y
  %43 = sub i32 %41, 1
  %44 = mul i32 %41, %43
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %42, 10
  %48 = or i1 %46, %47
  br i1 %48, label %originalBBpart217, label %originalBB15alteredBB

originalBBpart217:                                ; preds = %originalBB15
  br label %for.inc, !dbg !70

for.inc:                                          ; preds = %originalBBpart217
  %49 = load i32, i32* @x
  %50 = load i32, i32* @y
  %51 = sub i32 %49, 1
  %52 = mul i32 %49, %51
  %53 = urem i32 %52, 2
  %54 = icmp eq i32 %53, 0
  %55 = icmp slt i32 %50, 10
  %56 = or i1 %54, %55
  br i1 %56, label %originalBB19, label %originalBB19alteredBB

originalBB19:                                     ; preds = %for.inc, %originalBB19alteredBB
  %57 = load i32, i32* %i, align 4, !dbg !71
  %inc13 = add nsw i32 %57, 1, !dbg !71
  store i32 %inc13, i32* %i, align 4, !dbg !71
  %58 = load i32, i32* @x
  %59 = load i32, i32* @y
  %60 = sub i32 %58, 1
  %61 = mul i32 %58, %60
  %62 = urem i32 %61, 2
  %63 = icmp eq i32 %62, 0
  %64 = icmp slt i32 %59, 10
  %65 = or i1 %63, %64
  br i1 %65, label %originalBBpart231, label %originalBB19alteredBB

originalBBpart231:                                ; preds = %originalBB19
  br label %for.cond, !dbg !72, !llvm.loop !73

for.end:                                          ; preds = %originalBBpart2
  %66 = load i32, i32* %count, align 4, !dbg !75
  store i32 %66, i32* @result, align 4, !dbg !76
  %call14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !77
  store i32 0, i32* %retval, align 4, !dbg !78
  br label %return, !dbg !78

return:                                           ; preds = %for.end, %if.then
  %67 = load i32, i32* %retval, align 4, !dbg !79
  ret i32 %67, !dbg !79

originalBBalteredBB:                              ; preds = %originalBB, %for.cond
  %68 = load i32, i32* %i, align 4, !dbg !34
  %69 = load i32, i32* %argc.addr, align 4, !dbg !36
  %_ = sub i32 %69, 1
  %gen = mul i32 %_, 1
  %subalteredBB = sub nsw i32 %69, 1, !dbg !37
  %cmp1alteredBB = icmp slt i32 %68, %subalteredBB, !dbg !38
  br label %originalBB

originalBB15alteredBB:                            ; preds = %originalBB15, %if.end12
  br label %originalBB15

originalBB19alteredBB:                            ; preds = %originalBB19, %for.inc
  %70 = load i32, i32* %i, align 4, !dbg !71
  %_20 = shl i32 %70, 1
  %_21 = sub i32 %70, 1
  %gen22 = mul i32 %_21, 1
  %_23 = sub i32 %70, 1
  %gen24 = mul i32 %_23, 1
  %_25 = sub i32 %70, 1
  %gen26 = mul i32 %_25, 1
  %_27 = sub i32 %70, 1
  %gen28 = mul i32 %_27, 1
  %_29 = shl i32 %70, 1
  %inc13alteredBB = add nsw i32 %70, 1, !dbg !71
  store i32 %inc13alteredBB, i32* %i, align 4, !dbg !71
  br label %originalBB19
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/peaks.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/peaks.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!19 = !DILocation(line: 26, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 26, type: !15)
!21 = !DILocation(line: 26, column: 26, scope: !12)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 14, scope: !23)
!25 = !DILocation(line: 27, column: 9, scope: !12)
!26 = !DILocation(line: 28, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 20)
!28 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 31, type: !7)
!29 = !DILocation(line: 31, column: 9, scope: !12)
!30 = !DILocalVariable(name: "i", scope: !31, file: !6, line: 33, type: !7)
!31 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!32 = !DILocation(line: 33, column: 14, scope: !31)
!33 = !DILocation(line: 33, column: 10, scope: !31)
!34 = !DILocation(line: 33, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !31, file: !6, line: 33, column: 5)
!36 = !DILocation(line: 33, column: 25, scope: !35)
!37 = !DILocation(line: 33, column: 30, scope: !35)
!38 = !DILocation(line: 33, column: 23, scope: !35)
!39 = !DILocation(line: 33, column: 5, scope: !31)
!40 = !DILocalVariable(name: "left", scope: !41, file: !6, line: 34, type: !7)
!41 = distinct !DILexicalBlock(scope: !35, file: !6, line: 33, column: 40)
!42 = !DILocation(line: 34, column: 13, scope: !41)
!43 = !DILocation(line: 34, column: 25, scope: !41)
!44 = !DILocation(line: 34, column: 30, scope: !41)
!45 = !DILocation(line: 34, column: 32, scope: !41)
!46 = !DILocation(line: 34, column: 20, scope: !41)
!47 = !DILocalVariable(name: "current", scope: !41, file: !6, line: 35, type: !7)
!48 = !DILocation(line: 35, column: 13, scope: !41)
!49 = !DILocation(line: 35, column: 28, scope: !41)
!50 = !DILocation(line: 35, column: 33, scope: !41)
!51 = !DILocation(line: 35, column: 23, scope: !41)
!52 = !DILocalVariable(name: "right", scope: !41, file: !6, line: 36, type: !7)
!53 = !DILocation(line: 36, column: 13, scope: !41)
!54 = !DILocation(line: 36, column: 26, scope: !41)
!55 = !DILocation(line: 36, column: 31, scope: !41)
!56 = !DILocation(line: 36, column: 33, scope: !41)
!57 = !DILocation(line: 36, column: 21, scope: !41)
!58 = !DILocation(line: 38, column: 13, scope: !59)
!59 = distinct !DILexicalBlock(scope: !41, file: !6, line: 38, column: 13)
!60 = !DILocation(line: 38, column: 23, scope: !59)
!61 = !DILocation(line: 38, column: 21, scope: !59)
!62 = !DILocation(line: 38, column: 28, scope: !59)
!63 = !DILocation(line: 38, column: 31, scope: !59)
!64 = !DILocation(line: 38, column: 41, scope: !59)
!65 = !DILocation(line: 38, column: 39, scope: !59)
!66 = !DILocation(line: 38, column: 13, scope: !41)
!67 = !DILocation(line: 39, column: 18, scope: !68)
!68 = distinct !DILexicalBlock(scope: !59, file: !6, line: 38, column: 48)
!69 = !DILocation(line: 40, column: 9, scope: !68)
!70 = !DILocation(line: 41, column: 5, scope: !41)
!71 = !DILocation(line: 33, column: 35, scope: !35)
!72 = !DILocation(line: 33, column: 5, scope: !35)
!73 = distinct !{!73, !39, !74}
!74 = !DILocation(line: 41, column: 5, scope: !31)
!75 = !DILocation(line: 43, column: 14, scope: !12)
!76 = !DILocation(line: 43, column: 12, scope: !12)
!77 = !DILocation(line: 45, column: 5, scope: !12)
!78 = !DILocation(line: 47, column: 5, scope: !12)
!79 = !DILocation(line: 48, column: 1, scope: !12)

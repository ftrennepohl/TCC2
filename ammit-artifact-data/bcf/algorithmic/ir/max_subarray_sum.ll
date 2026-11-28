; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/max_subarray_sum.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/max_subarray_sum.c"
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
  %current_max = alloca i32, align 4
  %global_max = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %current_max, metadata !28, metadata !DIExpression()), !dbg !29
  %1 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidx = getelementptr inbounds i8*, i8** %1, i64 1, !dbg !30
  %2 = load i8*, i8** %arrayidx, align 8, !dbg !30
  %call = call i32 @atoi(i8* %2), !dbg !31
  store i32 %call, i32* %current_max, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %global_max, metadata !32, metadata !DIExpression()), !dbg !33
  %3 = load i32, i32* %current_max, align 4, !dbg !34
  store i32 %3, i32* %global_max, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  store i32 2, i32* %i, align 4, !dbg !37
  br label %for.cond, !dbg !38

for.cond:                                         ; preds = %for.inc, %if.end
  %4 = load i32, i32* @x
  %5 = load i32, i32* @y
  %6 = sub i32 %4, 1
  %7 = mul i32 %4, %6
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %5, 10
  %11 = or i1 %9, %10
  br i1 %11, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.cond, %originalBBalteredBB
  %12 = load i32, i32* %i, align 4, !dbg !39
  %13 = load i32, i32* %argc.addr, align 4, !dbg !41
  %cmp1 = icmp slt i32 %12, %13, !dbg !42
  %14 = load i32, i32* @x
  %15 = load i32, i32* @y
  %16 = sub i32 %14, 1
  %17 = mul i32 %14, %16
  %18 = urem i32 %17, 2
  %19 = icmp eq i32 %18, 0
  %20 = icmp slt i32 %15, 10
  %21 = or i1 %19, %20
  br i1 %21, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp1, label %for.body, label %for.end, !dbg !43

for.body:                                         ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %value, metadata !44, metadata !DIExpression()), !dbg !46
  %22 = load i8**, i8*** %argv.addr, align 8, !dbg !47
  %23 = load i32, i32* %i, align 4, !dbg !48
  %idxprom = sext i32 %23 to i64, !dbg !47
  %arrayidx2 = getelementptr inbounds i8*, i8** %22, i64 %idxprom, !dbg !47
  %24 = load i8*, i8** %arrayidx2, align 8, !dbg !47
  %call3 = call i32 @atoi(i8* %24), !dbg !49
  store i32 %call3, i32* %value, align 4, !dbg !46
  %25 = load i32, i32* %current_max, align 4, !dbg !50
  %26 = load i32, i32* %value, align 4, !dbg !52
  %add = add nsw i32 %25, %26, !dbg !53
  %27 = load i32, i32* %value, align 4, !dbg !54
  %cmp4 = icmp sgt i32 %add, %27, !dbg !55
  br i1 %cmp4, label %if.then5, label %if.else, !dbg !56

if.then5:                                         ; preds = %for.body
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 %28, 1
  %31 = mul i32 %28, %30
  %32 = urem i32 %31, 2
  %33 = icmp eq i32 %32, 0
  %34 = icmp slt i32 %29, 10
  %35 = or i1 %33, %34
  br i1 %35, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %if.then5, %originalBB12alteredBB
  %36 = load i32, i32* %current_max, align 4, !dbg !57
  %37 = load i32, i32* %value, align 4, !dbg !59
  %add6 = add nsw i32 %36, %37, !dbg !60
  store i32 %add6, i32* %current_max, align 4, !dbg !61
  %38 = load i32, i32* @x
  %39 = load i32, i32* @y
  %40 = sub i32 %38, 1
  %41 = mul i32 %38, %40
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %39, 10
  %45 = or i1 %43, %44
  br i1 %45, label %originalBBpart215, label %originalBB12alteredBB

originalBBpart215:                                ; preds = %originalBB12
  br label %if.end7, !dbg !62

if.else:                                          ; preds = %for.body
  %46 = load i32, i32* @x
  %47 = load i32, i32* @y
  %48 = sub i32 %46, 1
  %49 = mul i32 %46, %48
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %47, 10
  %53 = or i1 %51, %52
  br i1 %53, label %originalBB17, label %originalBB17alteredBB

originalBB17:                                     ; preds = %if.else, %originalBB17alteredBB
  %54 = load i32, i32* %value, align 4, !dbg !63
  store i32 %54, i32* %current_max, align 4, !dbg !65
  %55 = load i32, i32* @x
  %56 = load i32, i32* @y
  %57 = sub i32 %55, 1
  %58 = mul i32 %55, %57
  %59 = urem i32 %58, 2
  %60 = icmp eq i32 %59, 0
  %61 = icmp slt i32 %56, 10
  %62 = or i1 %60, %61
  br i1 %62, label %originalBBpart219, label %originalBB17alteredBB

originalBBpart219:                                ; preds = %originalBB17
  br label %if.end7

if.end7:                                          ; preds = %originalBBpart219, %originalBBpart215
  %63 = load i32, i32* %current_max, align 4, !dbg !66
  %64 = load i32, i32* %global_max, align 4, !dbg !68
  %cmp8 = icmp sgt i32 %63, %64, !dbg !69
  br i1 %cmp8, label %if.then9, label %if.end10, !dbg !70

if.then9:                                         ; preds = %if.end7
  %65 = load i32, i32* %current_max, align 4, !dbg !71
  store i32 %65, i32* %global_max, align 4, !dbg !73
  br label %if.end10, !dbg !74

if.end10:                                         ; preds = %if.then9, %if.end7
  %66 = load i32, i32* @x
  %67 = load i32, i32* @y
  %68 = sub i32 %66, 1
  %69 = mul i32 %66, %68
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %67, 10
  %73 = or i1 %71, %72
  br i1 %73, label %originalBB21, label %originalBB21alteredBB

originalBB21:                                     ; preds = %if.end10, %originalBB21alteredBB
  %74 = load i32, i32* @x
  %75 = load i32, i32* @y
  %76 = sub i32 %74, 1
  %77 = mul i32 %74, %76
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %75, 10
  %81 = or i1 %79, %80
  br i1 %81, label %originalBBpart223, label %originalBB21alteredBB

originalBBpart223:                                ; preds = %originalBB21
  br label %for.inc, !dbg !75

for.inc:                                          ; preds = %originalBBpart223
  %82 = load i32, i32* %i, align 4, !dbg !76
  %inc = add nsw i32 %82, 1, !dbg !76
  store i32 %inc, i32* %i, align 4, !dbg !76
  br label %for.cond, !dbg !77, !llvm.loop !78

for.end:                                          ; preds = %originalBBpart2
  %83 = load i32, i32* %global_max, align 4, !dbg !80
  store i32 %83, i32* @result, align 4, !dbg !81
  %call11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !82
  store i32 0, i32* %retval, align 4, !dbg !83
  br label %return, !dbg !83

return:                                           ; preds = %for.end, %if.then
  %84 = load i32, i32* %retval, align 4, !dbg !84
  ret i32 %84, !dbg !84

originalBBalteredBB:                              ; preds = %originalBB, %for.cond
  %85 = load i32, i32* %i, align 4, !dbg !39
  %86 = load i32, i32* %argc.addr, align 4, !dbg !41
  %cmp1alteredBB = icmp slt i32 %85, %86, !dbg !42
  br label %originalBB

originalBB12alteredBB:                            ; preds = %originalBB12, %if.then5
  %87 = load i32, i32* %current_max, align 4, !dbg !57
  %88 = load i32, i32* %value, align 4, !dbg !59
  %_ = shl i32 %87, %88
  %_13 = sub i32 %87, %88
  %gen = mul i32 %_13, %88
  %add6alteredBB = add nsw i32 %87, %88, !dbg !60
  store i32 %add6alteredBB, i32* %current_max, align 4, !dbg !61
  br label %originalBB12

originalBB17alteredBB:                            ; preds = %originalBB17, %if.else
  %89 = load i32, i32* %value, align 4, !dbg !63
  store i32 %89, i32* %current_max, align 4, !dbg !65
  br label %originalBB17

originalBB21alteredBB:                            ; preds = %originalBB21, %if.end10
  br label %originalBB21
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/max_subarray_sum.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/max_subarray_sum.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "current_max", scope: !12, file: !6, line: 30, type: !7)
!29 = !DILocation(line: 30, column: 9, scope: !12)
!30 = !DILocation(line: 30, column: 28, scope: !12)
!31 = !DILocation(line: 30, column: 23, scope: !12)
!32 = !DILocalVariable(name: "global_max", scope: !12, file: !6, line: 31, type: !7)
!33 = !DILocation(line: 31, column: 9, scope: !12)
!34 = !DILocation(line: 31, column: 22, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 33, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!37 = !DILocation(line: 33, column: 14, scope: !36)
!38 = !DILocation(line: 33, column: 10, scope: !36)
!39 = !DILocation(line: 33, column: 21, scope: !40)
!40 = distinct !DILexicalBlock(scope: !36, file: !6, line: 33, column: 5)
!41 = !DILocation(line: 33, column: 25, scope: !40)
!42 = !DILocation(line: 33, column: 23, scope: !40)
!43 = !DILocation(line: 33, column: 5, scope: !36)
!44 = !DILocalVariable(name: "value", scope: !45, file: !6, line: 34, type: !7)
!45 = distinct !DILexicalBlock(scope: !40, file: !6, line: 33, column: 36)
!46 = !DILocation(line: 34, column: 13, scope: !45)
!47 = !DILocation(line: 34, column: 26, scope: !45)
!48 = !DILocation(line: 34, column: 31, scope: !45)
!49 = !DILocation(line: 34, column: 21, scope: !45)
!50 = !DILocation(line: 35, column: 13, scope: !51)
!51 = distinct !DILexicalBlock(scope: !45, file: !6, line: 35, column: 13)
!52 = !DILocation(line: 35, column: 27, scope: !51)
!53 = !DILocation(line: 35, column: 25, scope: !51)
!54 = !DILocation(line: 35, column: 35, scope: !51)
!55 = !DILocation(line: 35, column: 33, scope: !51)
!56 = !DILocation(line: 35, column: 13, scope: !45)
!57 = !DILocation(line: 36, column: 27, scope: !58)
!58 = distinct !DILexicalBlock(scope: !51, file: !6, line: 35, column: 42)
!59 = !DILocation(line: 36, column: 41, scope: !58)
!60 = !DILocation(line: 36, column: 39, scope: !58)
!61 = !DILocation(line: 36, column: 25, scope: !58)
!62 = !DILocation(line: 37, column: 9, scope: !58)
!63 = !DILocation(line: 38, column: 27, scope: !64)
!64 = distinct !DILexicalBlock(scope: !51, file: !6, line: 37, column: 16)
!65 = !DILocation(line: 38, column: 25, scope: !64)
!66 = !DILocation(line: 40, column: 13, scope: !67)
!67 = distinct !DILexicalBlock(scope: !45, file: !6, line: 40, column: 13)
!68 = !DILocation(line: 40, column: 27, scope: !67)
!69 = !DILocation(line: 40, column: 25, scope: !67)
!70 = !DILocation(line: 40, column: 13, scope: !45)
!71 = !DILocation(line: 41, column: 26, scope: !72)
!72 = distinct !DILexicalBlock(scope: !67, file: !6, line: 40, column: 39)
!73 = !DILocation(line: 41, column: 24, scope: !72)
!74 = !DILocation(line: 42, column: 9, scope: !72)
!75 = !DILocation(line: 43, column: 5, scope: !45)
!76 = !DILocation(line: 33, column: 31, scope: !40)
!77 = !DILocation(line: 33, column: 5, scope: !40)
!78 = distinct !{!78, !43, !79}
!79 = !DILocation(line: 43, column: 5, scope: !36)
!80 = !DILocation(line: 46, column: 14, scope: !12)
!81 = !DILocation(line: 46, column: 12, scope: !12)
!82 = !DILocation(line: 48, column: 5, scope: !12)
!83 = !DILocation(line: 50, column: 5, scope: !12)
!84 = !DILocation(line: 51, column: 1, scope: !12)

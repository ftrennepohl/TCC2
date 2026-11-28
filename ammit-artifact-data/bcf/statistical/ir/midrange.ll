; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/midrange.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/midrange.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, 1
  %3 = mul i32 %0, %2
  %4 = urem i32 %3, 2
  %5 = icmp eq i32 %4, 0
  %6 = icmp slt i32 %1, 10
  %7 = or i1 %5, %6
  br i1 %7, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %entry, %originalBBalteredBB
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
  %8 = load i32, i32* %argc.addr, align 4, !dbg !22
  %cmp = icmp sle i32 %8, 1, !dbg !24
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !25

if.then:                                          ; preds = %originalBBpart2
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB11, label %originalBB11alteredBB

originalBB11:                                     ; preds = %if.then, %originalBB11alteredBB
  store i32 1, i32* %retval, align 4, !dbg !26
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart213, label %originalBB11alteredBB

originalBBpart213:                                ; preds = %originalBB11
  br label %return, !dbg !26

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %min, metadata !28, metadata !DIExpression()), !dbg !29
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBB15, label %originalBB15alteredBB

originalBB15:                                     ; preds = %if.end, %originalBB15alteredBB
  %41 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidx = getelementptr inbounds i8*, i8** %41, i64 1, !dbg !30
  %42 = load i8*, i8** %arrayidx, align 8, !dbg !30
  %call = call i32 @atoi(i8* %42), !dbg !31
  store i32 %call, i32* %min, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %max, metadata !32, metadata !DIExpression()), !dbg !33
  %43 = load i32, i32* %min, align 4, !dbg !34
  store i32 %43, i32* %max, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  store i32 2, i32* %i, align 4, !dbg !37
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = sub i32 %44, 1
  %47 = mul i32 %44, %46
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %45, 10
  %51 = or i1 %49, %50
  br i1 %51, label %originalBBpart217, label %originalBB15alteredBB

originalBBpart217:                                ; preds = %originalBB15
  br label %for.cond, !dbg !38

for.cond:                                         ; preds = %for.inc, %originalBBpart217
  %52 = load i32, i32* %i, align 4, !dbg !39
  %53 = load i32, i32* %argc.addr, align 4, !dbg !41
  %cmp1 = icmp slt i32 %52, %53, !dbg !42
  br i1 %cmp1, label %for.body, label %for.end, !dbg !43

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !44, metadata !DIExpression()), !dbg !46
  %54 = load i8**, i8*** %argv.addr, align 8, !dbg !47
  %55 = load i32, i32* %i, align 4, !dbg !48
  %idxprom = sext i32 %55 to i64, !dbg !47
  %arrayidx2 = getelementptr inbounds i8*, i8** %54, i64 %idxprom, !dbg !47
  %56 = load i8*, i8** %arrayidx2, align 8, !dbg !47
  %call3 = call i32 @atoi(i8* %56), !dbg !49
  store i32 %call3, i32* %value, align 4, !dbg !46
  %57 = load i32, i32* %value, align 4, !dbg !50
  %58 = load i32, i32* %min, align 4, !dbg !52
  %cmp4 = icmp slt i32 %57, %58, !dbg !53
  br i1 %cmp4, label %if.then5, label %if.else, !dbg !54

if.then5:                                         ; preds = %for.body
  %59 = load i32, i32* %value, align 4, !dbg !55
  store i32 %59, i32* %min, align 4, !dbg !57
  br label %if.end9, !dbg !58

if.else:                                          ; preds = %for.body
  %60 = load i32, i32* @x
  %61 = load i32, i32* @y
  %62 = sub i32 %60, 1
  %63 = mul i32 %60, %62
  %64 = urem i32 %63, 2
  %65 = icmp eq i32 %64, 0
  %66 = icmp slt i32 %61, 10
  %67 = or i1 %65, %66
  br i1 %67, label %originalBB19, label %originalBB19alteredBB

originalBB19:                                     ; preds = %if.else, %originalBB19alteredBB
  %68 = load i32, i32* %value, align 4, !dbg !59
  %69 = load i32, i32* %max, align 4, !dbg !61
  %cmp6 = icmp sgt i32 %68, %69, !dbg !62
  %70 = load i32, i32* @x
  %71 = load i32, i32* @y
  %72 = sub i32 %70, 1
  %73 = mul i32 %70, %72
  %74 = urem i32 %73, 2
  %75 = icmp eq i32 %74, 0
  %76 = icmp slt i32 %71, 10
  %77 = or i1 %75, %76
  br i1 %77, label %originalBBpart221, label %originalBB19alteredBB

originalBBpart221:                                ; preds = %originalBB19
  br i1 %cmp6, label %if.then7, label %if.end8, !dbg !63

if.then7:                                         ; preds = %originalBBpart221
  %78 = load i32, i32* %value, align 4, !dbg !64
  store i32 %78, i32* %max, align 4, !dbg !66
  br label %if.end8, !dbg !67

if.end8:                                          ; preds = %if.then7, %originalBBpart221
  %79 = load i32, i32* @x
  %80 = load i32, i32* @y
  %81 = sub i32 %79, 1
  %82 = mul i32 %79, %81
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %80, 10
  %86 = or i1 %84, %85
  br i1 %86, label %originalBB23, label %originalBB23alteredBB

originalBB23:                                     ; preds = %if.end8, %originalBB23alteredBB
  %87 = load i32, i32* @x
  %88 = load i32, i32* @y
  %89 = sub i32 %87, 1
  %90 = mul i32 %87, %89
  %91 = urem i32 %90, 2
  %92 = icmp eq i32 %91, 0
  %93 = icmp slt i32 %88, 10
  %94 = or i1 %92, %93
  br i1 %94, label %originalBBpart225, label %originalBB23alteredBB

originalBBpart225:                                ; preds = %originalBB23
  br label %if.end9

if.end9:                                          ; preds = %originalBBpart225, %if.then5
  %95 = load i32, i32* @x
  %96 = load i32, i32* @y
  %97 = sub i32 %95, 1
  %98 = mul i32 %95, %97
  %99 = urem i32 %98, 2
  %100 = icmp eq i32 %99, 0
  %101 = icmp slt i32 %96, 10
  %102 = or i1 %100, %101
  br i1 %102, label %originalBB27, label %originalBB27alteredBB

originalBB27:                                     ; preds = %if.end9, %originalBB27alteredBB
  %103 = load i32, i32* @x
  %104 = load i32, i32* @y
  %105 = sub i32 %103, 1
  %106 = mul i32 %103, %105
  %107 = urem i32 %106, 2
  %108 = icmp eq i32 %107, 0
  %109 = icmp slt i32 %104, 10
  %110 = or i1 %108, %109
  br i1 %110, label %originalBBpart229, label %originalBB27alteredBB

originalBBpart229:                                ; preds = %originalBB27
  br label %for.inc, !dbg !68

for.inc:                                          ; preds = %originalBBpart229
  %111 = load i32, i32* %i, align 4, !dbg !69
  %inc = add nsw i32 %111, 1, !dbg !69
  store i32 %inc, i32* %i, align 4, !dbg !69
  br label %for.cond, !dbg !70, !llvm.loop !71

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %midrange, metadata !73, metadata !DIExpression()), !dbg !74
  %112 = load i32, i32* %min, align 4, !dbg !75
  %113 = load i32, i32* %max, align 4, !dbg !76
  %add = add nsw i32 %112, %113, !dbg !77
  %div = sdiv i32 %add, 2, !dbg !78
  store i32 %div, i32* %midrange, align 4, !dbg !74
  %114 = load i32, i32* %midrange, align 4, !dbg !79
  store i32 %114, i32* @result, align 4, !dbg !80
  %call10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !81
  store i32 0, i32* %retval, align 4, !dbg !82
  br label %return, !dbg !82

return:                                           ; preds = %for.end, %originalBBpart213
  %115 = load i32, i32* %retval, align 4, !dbg !83
  ret i32 %115, !dbg !83

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %minalteredBB = alloca i32, align 4
  %maxalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  %midrangealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !84, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !90, metadata !DIExpression()), !dbg !21
  %116 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %116, 1, !dbg !24
  br label %originalBB

originalBB11alteredBB:                            ; preds = %originalBB11, %if.then
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %originalBB11

originalBB15alteredBB:                            ; preds = %originalBB15, %if.end
  %117 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %117, i64 1, !dbg !30
  %118 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !30
  %callalteredBB = call i32 @atoi(i8* %118), !dbg !31
  store i32 %callalteredBB, i32* %min, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !91, metadata !DIExpression()), !dbg !33
  %119 = load i32, i32* %min, align 4, !dbg !34
  store i32 %119, i32* %max, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata !4, metadata !97, metadata !DIExpression()), !dbg !37
  store i32 2, i32* %i, align 4, !dbg !37
  br label %originalBB15

originalBB19alteredBB:                            ; preds = %originalBB19, %if.else
  %120 = load i32, i32* %value, align 4, !dbg !59
  %121 = load i32, i32* %max, align 4, !dbg !61
  %cmp6alteredBB = icmp sgt i32 %120, %121, !dbg !62
  br label %originalBB19

originalBB23alteredBB:                            ; preds = %originalBB23, %if.end8
  br label %originalBB23

originalBB27alteredBB:                            ; preds = %originalBB27, %if.end9
  br label %originalBB27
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
!84 = !DILocalVariable(name: "argc", arg: 1, scope: !85, file: !6, line: 22, type: !7)
!85 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !86, retainedNodes: !4)
!86 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !87, splitDebugInlining: false, nameTableKind: None)
!87 = !{!88}
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(name: "result", scope: !86, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!90 = !DILocalVariable(name: "argv", arg: 2, scope: !85, file: !6, line: 22, type: !15)
!91 = !DILocalVariable(name: "max", scope: !92, file: !6, line: 28, type: !7)
!92 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !93, retainedNodes: !4)
!93 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !94, splitDebugInlining: false, nameTableKind: None)
!94 = !{!95}
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(name: "result", scope: !93, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!97 = !DILocalVariable(name: "i", scope: !98, file: !6, line: 30, type: !7)
!98 = distinct !DILexicalBlock(scope: !92, file: !6, line: 30, column: 5)

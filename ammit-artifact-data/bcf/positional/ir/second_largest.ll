; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/second_largest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/second_largest.c"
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
  %first = alloca i32, align 4
  %second = alloca i32, align 4
  %temp = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %8 = load i32, i32* %argc.addr, align 4, !dbg !22
  %cmp = icmp sle i32 %8, 2, !dbg !24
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
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %return, !dbg !26

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %first, metadata !28, metadata !DIExpression()), !dbg !29
  %17 = load i8**, i8*** %argv.addr, align 8, !dbg !30
  %arrayidx = getelementptr inbounds i8*, i8** %17, i64 1, !dbg !30
  %18 = load i8*, i8** %arrayidx, align 8, !dbg !30
  %call = call i32 @atoi(i8* %18), !dbg !31
  store i32 %call, i32* %first, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %second, metadata !32, metadata !DIExpression()), !dbg !33
  %19 = load i8**, i8*** %argv.addr, align 8, !dbg !34
  %arrayidx1 = getelementptr inbounds i8*, i8** %19, i64 2, !dbg !34
  %20 = load i8*, i8** %arrayidx1, align 8, !dbg !34
  %call2 = call i32 @atoi(i8* %20), !dbg !35
  store i32 %call2, i32* %second, align 4, !dbg !33
  %21 = load i32, i32* %second, align 4, !dbg !36
  %22 = load i32, i32* %first, align 4, !dbg !38
  %cmp3 = icmp sgt i32 %21, %22, !dbg !39
  br i1 %cmp3, label %if.then4, label %if.end5, !dbg !40

if.then4:                                         ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %temp, metadata !41, metadata !DIExpression()), !dbg !43
  %23 = load i32, i32* %first, align 4, !dbg !44
  store i32 %23, i32* %temp, align 4, !dbg !43
  %24 = load i32, i32* %second, align 4, !dbg !45
  store i32 %24, i32* %first, align 4, !dbg !46
  %25 = load i32, i32* %temp, align 4, !dbg !47
  store i32 %25, i32* %second, align 4, !dbg !48
  br label %if.end5, !dbg !49

if.end5:                                          ; preds = %if.then4, %if.end
  call void @llvm.dbg.declare(metadata i32* %i, metadata !50, metadata !DIExpression()), !dbg !52
  %26 = load i32, i32* @x
  %27 = load i32, i32* @y
  %28 = sub i32 %26, 1
  %29 = mul i32 %26, %28
  %30 = urem i32 %29, 2
  %31 = icmp eq i32 %30, 0
  %32 = icmp slt i32 %27, 10
  %33 = or i1 %31, %32
  br i1 %33, label %originalBB17, label %originalBB17alteredBB

originalBB17:                                     ; preds = %if.end5, %originalBB17alteredBB
  store i32 3, i32* %i, align 4, !dbg !52
  %34 = load i32, i32* @x
  %35 = load i32, i32* @y
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart219, label %originalBB17alteredBB

originalBBpart219:                                ; preds = %originalBB17
  br label %for.cond, !dbg !53

for.cond:                                         ; preds = %for.inc, %originalBBpart219
  %42 = load i32, i32* %i, align 4, !dbg !54
  %43 = load i32, i32* %argc.addr, align 4, !dbg !56
  %cmp6 = icmp slt i32 %42, %43, !dbg !57
  br i1 %cmp6, label %for.body, label %for.end, !dbg !58

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !59, metadata !DIExpression()), !dbg !61
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = sub i32 %44, 1
  %47 = mul i32 %44, %46
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %45, 10
  %51 = or i1 %49, %50
  br i1 %51, label %originalBB21, label %originalBB21alteredBB

originalBB21:                                     ; preds = %for.body, %originalBB21alteredBB
  %52 = load i8**, i8*** %argv.addr, align 8, !dbg !62
  %53 = load i32, i32* %i, align 4, !dbg !63
  %idxprom = sext i32 %53 to i64, !dbg !62
  %arrayidx7 = getelementptr inbounds i8*, i8** %52, i64 %idxprom, !dbg !62
  %54 = load i8*, i8** %arrayidx7, align 8, !dbg !62
  %call8 = call i32 @atoi(i8* %54), !dbg !64
  store i32 %call8, i32* %value, align 4, !dbg !61
  %55 = load i32, i32* %value, align 4, !dbg !65
  %56 = load i32, i32* %first, align 4, !dbg !67
  %cmp9 = icmp sgt i32 %55, %56, !dbg !68
  %57 = load i32, i32* @x
  %58 = load i32, i32* @y
  %59 = sub i32 %57, 1
  %60 = mul i32 %57, %59
  %61 = urem i32 %60, 2
  %62 = icmp eq i32 %61, 0
  %63 = icmp slt i32 %58, 10
  %64 = or i1 %62, %63
  br i1 %64, label %originalBBpart223, label %originalBB21alteredBB

originalBBpart223:                                ; preds = %originalBB21
  br i1 %cmp9, label %if.then10, label %if.else, !dbg !69

if.then10:                                        ; preds = %originalBBpart223
  %65 = load i32, i32* %first, align 4, !dbg !70
  store i32 %65, i32* %second, align 4, !dbg !72
  %66 = load i32, i32* %value, align 4, !dbg !73
  store i32 %66, i32* %first, align 4, !dbg !74
  br label %if.end15, !dbg !75

if.else:                                          ; preds = %originalBBpart223
  %67 = load i32, i32* @x
  %68 = load i32, i32* @y
  %69 = sub i32 %67, 1
  %70 = mul i32 %67, %69
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %68, 10
  %74 = or i1 %72, %73
  br i1 %74, label %originalBB25, label %originalBB25alteredBB

originalBB25:                                     ; preds = %if.else, %originalBB25alteredBB
  %75 = load i32, i32* %value, align 4, !dbg !76
  %76 = load i32, i32* %second, align 4, !dbg !78
  %cmp11 = icmp sgt i32 %75, %76, !dbg !79
  %77 = load i32, i32* @x
  %78 = load i32, i32* @y
  %79 = sub i32 %77, 1
  %80 = mul i32 %77, %79
  %81 = urem i32 %80, 2
  %82 = icmp eq i32 %81, 0
  %83 = icmp slt i32 %78, 10
  %84 = or i1 %82, %83
  br i1 %84, label %originalBBpart227, label %originalBB25alteredBB

originalBBpart227:                                ; preds = %originalBB25
  br i1 %cmp11, label %land.lhs.true, label %if.end14, !dbg !80

land.lhs.true:                                    ; preds = %originalBBpart227
  %85 = load i32, i32* @x
  %86 = load i32, i32* @y
  %87 = sub i32 %85, 1
  %88 = mul i32 %85, %87
  %89 = urem i32 %88, 2
  %90 = icmp eq i32 %89, 0
  %91 = icmp slt i32 %86, 10
  %92 = or i1 %90, %91
  br i1 %92, label %originalBB29, label %originalBB29alteredBB

originalBB29:                                     ; preds = %land.lhs.true, %originalBB29alteredBB
  %93 = load i32, i32* %value, align 4, !dbg !81
  %94 = load i32, i32* %first, align 4, !dbg !82
  %cmp12 = icmp ne i32 %93, %94, !dbg !83
  %95 = load i32, i32* @x
  %96 = load i32, i32* @y
  %97 = sub i32 %95, 1
  %98 = mul i32 %95, %97
  %99 = urem i32 %98, 2
  %100 = icmp eq i32 %99, 0
  %101 = icmp slt i32 %96, 10
  %102 = or i1 %100, %101
  br i1 %102, label %originalBBpart231, label %originalBB29alteredBB

originalBBpart231:                                ; preds = %originalBB29
  br i1 %cmp12, label %if.then13, label %if.end14, !dbg !84

if.then13:                                        ; preds = %originalBBpart231
  %103 = load i32, i32* %value, align 4, !dbg !85
  store i32 %103, i32* %second, align 4, !dbg !87
  br label %if.end14, !dbg !88

if.end14:                                         ; preds = %if.then13, %originalBBpart231, %originalBBpart227
  br label %if.end15

if.end15:                                         ; preds = %if.end14, %if.then10
  br label %for.inc, !dbg !89

for.inc:                                          ; preds = %if.end15
  %104 = load i32, i32* %i, align 4, !dbg !90
  %inc = add nsw i32 %104, 1, !dbg !90
  store i32 %inc, i32* %i, align 4, !dbg !90
  br label %for.cond, !dbg !91, !llvm.loop !92

for.end:                                          ; preds = %for.cond
  %105 = load i32, i32* %second, align 4, !dbg !94
  store i32 %105, i32* @result, align 4, !dbg !95
  %call16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !96
  store i32 0, i32* %retval, align 4, !dbg !97
  br label %return, !dbg !97

return:                                           ; preds = %for.end, %if.then
  %106 = load i32, i32* %retval, align 4, !dbg !98
  ret i32 %106, !dbg !98

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %firstalteredBB = alloca i32, align 4
  %secondalteredBB = alloca i32, align 4
  %tempalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !99, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !105, metadata !DIExpression()), !dbg !21
  %107 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %107, 2, !dbg !24
  br label %originalBB

originalBB17alteredBB:                            ; preds = %originalBB17, %if.end5
  store i32 3, i32* %i, align 4, !dbg !52
  br label %originalBB17

originalBB21alteredBB:                            ; preds = %originalBB21, %for.body
  %108 = load i8**, i8*** %argv.addr, align 8, !dbg !62
  %109 = load i32, i32* %i, align 4, !dbg !63
  %idxpromalteredBB = sext i32 %109 to i64, !dbg !62
  %arrayidx7alteredBB = getelementptr inbounds i8*, i8** %108, i64 %idxpromalteredBB, !dbg !62
  %110 = load i8*, i8** %arrayidx7alteredBB, align 8, !dbg !62
  %call8alteredBB = call i32 @atoi(i8* %110), !dbg !64
  store i32 %call8alteredBB, i32* %value, align 4, !dbg !61
  %111 = load i32, i32* %value, align 4, !dbg !65
  %112 = load i32, i32* %first, align 4, !dbg !67
  %cmp9alteredBB = icmp sgt i32 %111, %112, !dbg !68
  br label %originalBB21

originalBB25alteredBB:                            ; preds = %originalBB25, %if.else
  %113 = load i32, i32* %value, align 4, !dbg !76
  %114 = load i32, i32* %second, align 4, !dbg !78
  %cmp11alteredBB = icmp sgt i32 %113, %114, !dbg !79
  br label %originalBB25

originalBB29alteredBB:                            ; preds = %originalBB29, %land.lhs.true
  %115 = load i32, i32* %value, align 4, !dbg !81
  %116 = load i32, i32* %first, align 4, !dbg !82
  %cmp12alteredBB = icmp ne i32 %115, %116, !dbg !83
  br label %originalBB29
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/second_largest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/second_largest.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "first", scope: !12, file: !6, line: 26, type: !7)
!29 = !DILocation(line: 26, column: 9, scope: !12)
!30 = !DILocation(line: 26, column: 22, scope: !12)
!31 = !DILocation(line: 26, column: 17, scope: !12)
!32 = !DILocalVariable(name: "second", scope: !12, file: !6, line: 27, type: !7)
!33 = !DILocation(line: 27, column: 9, scope: !12)
!34 = !DILocation(line: 27, column: 23, scope: !12)
!35 = !DILocation(line: 27, column: 18, scope: !12)
!36 = !DILocation(line: 29, column: 9, scope: !37)
!37 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 9)
!38 = !DILocation(line: 29, column: 18, scope: !37)
!39 = !DILocation(line: 29, column: 16, scope: !37)
!40 = !DILocation(line: 29, column: 9, scope: !12)
!41 = !DILocalVariable(name: "temp", scope: !42, file: !6, line: 30, type: !7)
!42 = distinct !DILexicalBlock(scope: !37, file: !6, line: 29, column: 25)
!43 = !DILocation(line: 30, column: 13, scope: !42)
!44 = !DILocation(line: 30, column: 20, scope: !42)
!45 = !DILocation(line: 31, column: 17, scope: !42)
!46 = !DILocation(line: 31, column: 15, scope: !42)
!47 = !DILocation(line: 32, column: 18, scope: !42)
!48 = !DILocation(line: 32, column: 16, scope: !42)
!49 = !DILocation(line: 33, column: 5, scope: !42)
!50 = !DILocalVariable(name: "i", scope: !51, file: !6, line: 35, type: !7)
!51 = distinct !DILexicalBlock(scope: !12, file: !6, line: 35, column: 5)
!52 = !DILocation(line: 35, column: 14, scope: !51)
!53 = !DILocation(line: 35, column: 10, scope: !51)
!54 = !DILocation(line: 35, column: 21, scope: !55)
!55 = distinct !DILexicalBlock(scope: !51, file: !6, line: 35, column: 5)
!56 = !DILocation(line: 35, column: 25, scope: !55)
!57 = !DILocation(line: 35, column: 23, scope: !55)
!58 = !DILocation(line: 35, column: 5, scope: !51)
!59 = !DILocalVariable(name: "value", scope: !60, file: !6, line: 36, type: !7)
!60 = distinct !DILexicalBlock(scope: !55, file: !6, line: 35, column: 36)
!61 = !DILocation(line: 36, column: 13, scope: !60)
!62 = !DILocation(line: 36, column: 26, scope: !60)
!63 = !DILocation(line: 36, column: 31, scope: !60)
!64 = !DILocation(line: 36, column: 21, scope: !60)
!65 = !DILocation(line: 37, column: 13, scope: !66)
!66 = distinct !DILexicalBlock(scope: !60, file: !6, line: 37, column: 13)
!67 = !DILocation(line: 37, column: 21, scope: !66)
!68 = !DILocation(line: 37, column: 19, scope: !66)
!69 = !DILocation(line: 37, column: 13, scope: !60)
!70 = !DILocation(line: 38, column: 22, scope: !71)
!71 = distinct !DILexicalBlock(scope: !66, file: !6, line: 37, column: 28)
!72 = !DILocation(line: 38, column: 20, scope: !71)
!73 = !DILocation(line: 39, column: 21, scope: !71)
!74 = !DILocation(line: 39, column: 19, scope: !71)
!75 = !DILocation(line: 40, column: 9, scope: !71)
!76 = !DILocation(line: 40, column: 20, scope: !77)
!77 = distinct !DILexicalBlock(scope: !66, file: !6, line: 40, column: 20)
!78 = !DILocation(line: 40, column: 28, scope: !77)
!79 = !DILocation(line: 40, column: 26, scope: !77)
!80 = !DILocation(line: 40, column: 35, scope: !77)
!81 = !DILocation(line: 40, column: 38, scope: !77)
!82 = !DILocation(line: 40, column: 47, scope: !77)
!83 = !DILocation(line: 40, column: 44, scope: !77)
!84 = !DILocation(line: 40, column: 20, scope: !66)
!85 = !DILocation(line: 41, column: 22, scope: !86)
!86 = distinct !DILexicalBlock(scope: !77, file: !6, line: 40, column: 54)
!87 = !DILocation(line: 41, column: 20, scope: !86)
!88 = !DILocation(line: 42, column: 9, scope: !86)
!89 = !DILocation(line: 43, column: 5, scope: !60)
!90 = !DILocation(line: 35, column: 31, scope: !55)
!91 = !DILocation(line: 35, column: 5, scope: !55)
!92 = distinct !{!92, !58, !93}
!93 = !DILocation(line: 43, column: 5, scope: !51)
!94 = !DILocation(line: 46, column: 14, scope: !12)
!95 = !DILocation(line: 46, column: 12, scope: !12)
!96 = !DILocation(line: 48, column: 5, scope: !12)
!97 = !DILocation(line: 50, column: 5, scope: !12)
!98 = !DILocation(line: 51, column: 1, scope: !12)
!99 = !DILocalVariable(name: "argc", arg: 1, scope: !100, file: !6, line: 21, type: !7)
!100 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !101, retainedNodes: !4)
!101 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !102, splitDebugInlining: false, nameTableKind: None)
!102 = !{!103}
!103 = !DIGlobalVariableExpression(var: !104, expr: !DIExpression())
!104 = distinct !DIGlobalVariable(name: "result", scope: !101, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!105 = !DILocalVariable(name: "argv", arg: 2, scope: !100, file: !6, line: 21, type: !15)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %min = alloca i32, align 4
  %max = alloca i32, align 4
  %i10 = alloca i32, align 4
  %range = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  %cmp = icmp sle i32 %0, 1, !dbg !26
  br i1 %cmp, label %if.then, label %if.end, !dbg !27

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !28
  br label %return, !dbg !28

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %1 = load i32, i32* @x
  %2 = load i32, i32* @y
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end, %originalBBalteredBB
  %9 = load i32, i32* %argc.addr, align 4, !dbg !32
  %sub = sub nsw i32 %9, 1, !dbg !33
  store i32 %sub, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !34, metadata !DIExpression()), !dbg !35
  %10 = load i32, i32* %n, align 4, !dbg !36
  %conv = sext i32 %10 to i64, !dbg !36
  %mul = mul i64 %conv, 4, !dbg !37
  %call = call i8* @malloc(i64 %mul), !dbg !38
  %11 = bitcast i8* %call to i32*, !dbg !39
  store i32* %11, i32** %arr, align 8, !dbg !35
  %12 = load i32*, i32** %arr, align 8, !dbg !40
  %tobool = icmp ne i32* %12, null, !dbg !40
  %13 = load i32, i32* @x
  %14 = load i32, i32* @y
  %15 = sub i32 %13, 1
  %16 = mul i32 %13, %15
  %17 = urem i32 %16, 2
  %18 = icmp eq i32 %17, 0
  %19 = icmp slt i32 %14, 10
  %20 = or i1 %18, %19
  br i1 %20, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !42

if.then1:                                         ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !43
  br label %return, !dbg !43

if.end2:                                          ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %i, metadata !45, metadata !DIExpression()), !dbg !47
  store i32 0, i32* %i, align 4, !dbg !47
  br label %for.cond, !dbg !48

for.cond:                                         ; preds = %for.inc, %if.end2
  %21 = load i32, i32* %i, align 4, !dbg !49
  %22 = load i32, i32* %n, align 4, !dbg !51
  %cmp3 = icmp slt i32 %21, %22, !dbg !52
  br i1 %cmp3, label %for.body, label %for.end, !dbg !53

for.body:                                         ; preds = %for.cond
  %23 = load i8**, i8*** %argv.addr, align 8, !dbg !54
  %24 = load i32, i32* %i, align 4, !dbg !56
  %add = add nsw i32 %24, 1, !dbg !57
  %idxprom = sext i32 %add to i64, !dbg !54
  %arrayidx = getelementptr inbounds i8*, i8** %23, i64 %idxprom, !dbg !54
  %25 = load i8*, i8** %arrayidx, align 8, !dbg !54
  %call5 = call i32 @atoi(i8* %25), !dbg !58
  %26 = load i32*, i32** %arr, align 8, !dbg !59
  %27 = load i32, i32* %i, align 4, !dbg !60
  %idxprom6 = sext i32 %27 to i64, !dbg !59
  %arrayidx7 = getelementptr inbounds i32, i32* %26, i64 %idxprom6, !dbg !59
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !61
  br label %for.inc, !dbg !62

for.inc:                                          ; preds = %for.body
  %28 = load i32, i32* %i, align 4, !dbg !63
  %inc = add nsw i32 %28, 1, !dbg !63
  store i32 %inc, i32* %i, align 4, !dbg !63
  br label %for.cond, !dbg !64, !llvm.loop !65

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %min, metadata !67, metadata !DIExpression()), !dbg !68
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 %29, 1
  %32 = mul i32 %29, %31
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %30, 10
  %36 = or i1 %34, %35
  br i1 %36, label %originalBB49, label %originalBB49alteredBB

originalBB49:                                     ; preds = %for.end, %originalBB49alteredBB
  %37 = load i32*, i32** %arr, align 8, !dbg !69
  %arrayidx8 = getelementptr inbounds i32, i32* %37, i64 0, !dbg !69
  %38 = load i32, i32* %arrayidx8, align 4, !dbg !69
  store i32 %38, i32* %min, align 4, !dbg !68
  call void @llvm.dbg.declare(metadata i32* %max, metadata !70, metadata !DIExpression()), !dbg !71
  %39 = load i32*, i32** %arr, align 8, !dbg !72
  %arrayidx9 = getelementptr inbounds i32, i32* %39, i64 0, !dbg !72
  %40 = load i32, i32* %arrayidx9, align 4, !dbg !72
  store i32 %40, i32* %max, align 4, !dbg !71
  call void @llvm.dbg.declare(metadata i32* %i10, metadata !73, metadata !DIExpression()), !dbg !75
  store i32 1, i32* %i10, align 4, !dbg !75
  %41 = load i32, i32* @x
  %42 = load i32, i32* @y
  %43 = sub i32 %41, 1
  %44 = mul i32 %41, %43
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %42, 10
  %48 = or i1 %46, %47
  br i1 %48, label %originalBBpart251, label %originalBB49alteredBB

originalBBpart251:                                ; preds = %originalBB49
  br label %for.cond11, !dbg !76

for.cond11:                                       ; preds = %for.inc31, %originalBBpart251
  %49 = load i32, i32* %i10, align 4, !dbg !77
  %50 = load i32, i32* %n, align 4, !dbg !79
  %cmp12 = icmp slt i32 %49, %50, !dbg !80
  br i1 %cmp12, label %for.body14, label %for.end33, !dbg !81

for.body14:                                       ; preds = %for.cond11
  %51 = load i32*, i32** %arr, align 8, !dbg !82
  %52 = load i32, i32* %i10, align 4, !dbg !85
  %idxprom15 = sext i32 %52 to i64, !dbg !82
  %arrayidx16 = getelementptr inbounds i32, i32* %51, i64 %idxprom15, !dbg !82
  %53 = load i32, i32* %arrayidx16, align 4, !dbg !82
  %54 = load i32, i32* %min, align 4, !dbg !86
  %cmp17 = icmp slt i32 %53, %54, !dbg !87
  br i1 %cmp17, label %if.then19, label %if.end22, !dbg !88

if.then19:                                        ; preds = %for.body14
  %55 = load i32*, i32** %arr, align 8, !dbg !89
  %56 = load i32, i32* %i10, align 4, !dbg !91
  %idxprom20 = sext i32 %56 to i64, !dbg !89
  %arrayidx21 = getelementptr inbounds i32, i32* %55, i64 %idxprom20, !dbg !89
  %57 = load i32, i32* %arrayidx21, align 4, !dbg !89
  store i32 %57, i32* %min, align 4, !dbg !92
  br label %if.end22, !dbg !93

if.end22:                                         ; preds = %if.then19, %for.body14
  %58 = load i32*, i32** %arr, align 8, !dbg !94
  %59 = load i32, i32* %i10, align 4, !dbg !96
  %idxprom23 = sext i32 %59 to i64, !dbg !94
  %arrayidx24 = getelementptr inbounds i32, i32* %58, i64 %idxprom23, !dbg !94
  %60 = load i32, i32* %arrayidx24, align 4, !dbg !94
  %61 = load i32, i32* %max, align 4, !dbg !97
  %cmp25 = icmp sgt i32 %60, %61, !dbg !98
  br i1 %cmp25, label %if.then27, label %if.end30, !dbg !99

if.then27:                                        ; preds = %if.end22
  %62 = load i32, i32* @x
  %63 = load i32, i32* @y
  %64 = sub i32 %62, 1
  %65 = mul i32 %62, %64
  %66 = urem i32 %65, 2
  %67 = icmp eq i32 %66, 0
  %68 = icmp slt i32 %63, 10
  %69 = or i1 %67, %68
  br i1 %69, label %originalBB53, label %originalBB53alteredBB

originalBB53:                                     ; preds = %if.then27, %originalBB53alteredBB
  %70 = load i32*, i32** %arr, align 8, !dbg !100
  %71 = load i32, i32* %i10, align 4, !dbg !102
  %idxprom28 = sext i32 %71 to i64, !dbg !100
  %arrayidx29 = getelementptr inbounds i32, i32* %70, i64 %idxprom28, !dbg !100
  %72 = load i32, i32* %arrayidx29, align 4, !dbg !100
  store i32 %72, i32* %max, align 4, !dbg !103
  %73 = load i32, i32* @x
  %74 = load i32, i32* @y
  %75 = sub i32 %73, 1
  %76 = mul i32 %73, %75
  %77 = urem i32 %76, 2
  %78 = icmp eq i32 %77, 0
  %79 = icmp slt i32 %74, 10
  %80 = or i1 %78, %79
  br i1 %80, label %originalBBpart255, label %originalBB53alteredBB

originalBBpart255:                                ; preds = %originalBB53
  br label %if.end30, !dbg !104

if.end30:                                         ; preds = %originalBBpart255, %if.end22
  br label %for.inc31, !dbg !105

for.inc31:                                        ; preds = %if.end30
  %81 = load i32, i32* %i10, align 4, !dbg !106
  %inc32 = add nsw i32 %81, 1, !dbg !106
  store i32 %inc32, i32* %i10, align 4, !dbg !106
  br label %for.cond11, !dbg !107, !llvm.loop !108

for.end33:                                        ; preds = %for.cond11
  call void @llvm.dbg.declare(metadata i32* %range, metadata !110, metadata !DIExpression()), !dbg !111
  %82 = load i32, i32* @x
  %83 = load i32, i32* @y
  %84 = sub i32 %82, 1
  %85 = mul i32 %82, %84
  %86 = urem i32 %85, 2
  %87 = icmp eq i32 %86, 0
  %88 = icmp slt i32 %83, 10
  %89 = or i1 %87, %88
  br i1 %89, label %originalBB57, label %originalBB57alteredBB

originalBB57:                                     ; preds = %for.end33, %originalBB57alteredBB
  %90 = load i32, i32* %max, align 4, !dbg !112
  %91 = load i32, i32* %min, align 4, !dbg !113
  %sub34 = sub nsw i32 %90, %91, !dbg !114
  store i32 %sub34, i32* %range, align 4, !dbg !111
  %92 = load i32, i32* %range, align 4, !dbg !115
  store i32 %92, i32* @result, align 4, !dbg !116
  %93 = load i32*, i32** %arr, align 8, !dbg !117
  %94 = bitcast i32* %93 to i8*, !dbg !117
  call void @free(i8* %94), !dbg !118
  %call35 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !119
  store i32 0, i32* %retval, align 4, !dbg !120
  %95 = load i32, i32* @x
  %96 = load i32, i32* @y
  %97 = sub i32 %95, 1
  %98 = mul i32 %95, %97
  %99 = urem i32 %98, 2
  %100 = icmp eq i32 %99, 0
  %101 = icmp slt i32 %96, 10
  %102 = or i1 %100, %101
  br i1 %102, label %originalBBpart265, label %originalBB57alteredBB

originalBBpart265:                                ; preds = %originalBB57
  br label %return, !dbg !120

return:                                           ; preds = %originalBBpart265, %if.then1, %if.then
  %103 = load i32, i32* %retval, align 4, !dbg !121
  ret i32 %103, !dbg !121

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %104 = load i32, i32* %argc.addr, align 4, !dbg !32
  %_ = sub i32 %104, 1
  %gen = mul i32 %_, 1
  %subalteredBB = sub nsw i32 %104, 1, !dbg !33
  store i32 %subalteredBB, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !122, metadata !DIExpression()), !dbg !35
  %105 = load i32, i32* %n, align 4, !dbg !36
  %convalteredBB = sext i32 %105 to i64, !dbg !36
  %_36 = shl i64 %convalteredBB, 4
  %_37 = sub i64 %convalteredBB, 4
  %gen38 = mul i64 %_37, 4
  %_39 = sub i64 %convalteredBB, 4
  %gen40 = mul i64 %_39, 4
  %_41 = shl i64 %convalteredBB, 4
  %_42 = sub i64 %convalteredBB, 4
  %gen43 = mul i64 %_42, 4
  %_44 = sub i64 0, %convalteredBB
  %gen45 = add i64 %_44, 4
  %_46 = sub i64 %convalteredBB, 4
  %gen47 = mul i64 %_46, 4
  %_48 = shl i64 %convalteredBB, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !37
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !38
  %106 = bitcast i8* %callalteredBB to i32*, !dbg !39
  store i32* %106, i32** %arr, align 8, !dbg !35
  %107 = load i32*, i32** %arr, align 8, !dbg !40
  %toboolalteredBB = icmp ne i32* %107, null, !dbg !40
  br label %originalBB

originalBB49alteredBB:                            ; preds = %originalBB49, %for.end
  %108 = load i32*, i32** %arr, align 8, !dbg !69
  %arrayidx8alteredBB = getelementptr inbounds i32, i32* %108, i64 0, !dbg !69
  %109 = load i32, i32* %arrayidx8alteredBB, align 4, !dbg !69
  store i32 %109, i32* %min, align 4, !dbg !68
  call void @llvm.dbg.declare(metadata !4, metadata !128, metadata !DIExpression()), !dbg !71
  %110 = load i32*, i32** %arr, align 8, !dbg !72
  %arrayidx9alteredBB = getelementptr inbounds i32, i32* %110, i64 0, !dbg !72
  %111 = load i32, i32* %arrayidx9alteredBB, align 4, !dbg !72
  store i32 %111, i32* %max, align 4, !dbg !71
  call void @llvm.dbg.declare(metadata !4, metadata !134, metadata !DIExpression()), !dbg !75
  store i32 1, i32* %i10, align 4, !dbg !75
  br label %originalBB49

originalBB53alteredBB:                            ; preds = %originalBB53, %if.then27
  %112 = load i32*, i32** %arr, align 8, !dbg !100
  %113 = load i32, i32* %i10, align 4, !dbg !102
  %idxprom28alteredBB = sext i32 %113 to i64, !dbg !100
  %arrayidx29alteredBB = getelementptr inbounds i32, i32* %112, i64 %idxprom28alteredBB, !dbg !100
  %114 = load i32, i32* %arrayidx29alteredBB, align 4, !dbg !100
  store i32 %114, i32* %max, align 4, !dbg !103
  br label %originalBB53

originalBB57alteredBB:                            ; preds = %originalBB57, %for.end33
  %115 = load i32, i32* %max, align 4, !dbg !112
  %116 = load i32, i32* %min, align 4, !dbg !113
  %_58 = sub i32 0, %115
  %gen59 = add i32 %_58, %116
  %_60 = sub i32 0, %115
  %gen61 = add i32 %_60, %116
  %_62 = sub i32 %115, %116
  %gen63 = mul i32 %_62, %116
  %sub34alteredBB = sub nsw i32 %115, %116, !dbg !114
  store i32 %sub34alteredBB, i32* %range, align 4, !dbg !111
  %117 = load i32, i32* %range, align 4, !dbg !115
  store i32 %117, i32* @result, align 4, !dbg !116
  %118 = load i32*, i32** %arr, align 8, !dbg !117
  %119 = bitcast i32* %118 to i8*, !dbg !117
  call void @free(i8* %119), !dbg !118
  %call35alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !119
  store i32 0, i32* %retval, align 4, !dbg !120
  br label %originalBB57
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/range.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/range.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 24, type: !7)
!21 = !DILocation(line: 24, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 24, type: !17)
!23 = !DILocation(line: 24, column: 26, scope: !14)
!24 = !DILocation(line: 25, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 25, column: 9)
!26 = !DILocation(line: 25, column: 14, scope: !25)
!27 = !DILocation(line: 25, column: 9, scope: !14)
!28 = !DILocation(line: 26, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !25, file: !9, line: 25, column: 20)
!30 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 29, type: !7)
!31 = !DILocation(line: 29, column: 9, scope: !14)
!32 = !DILocation(line: 29, column: 13, scope: !14)
!33 = !DILocation(line: 29, column: 18, scope: !14)
!34 = !DILocalVariable(name: "arr", scope: !14, file: !9, line: 30, type: !6)
!35 = !DILocation(line: 30, column: 10, scope: !14)
!36 = !DILocation(line: 30, column: 30, scope: !14)
!37 = !DILocation(line: 30, column: 32, scope: !14)
!38 = !DILocation(line: 30, column: 23, scope: !14)
!39 = !DILocation(line: 30, column: 16, scope: !14)
!40 = !DILocation(line: 31, column: 10, scope: !41)
!41 = distinct !DILexicalBlock(scope: !14, file: !9, line: 31, column: 9)
!42 = !DILocation(line: 31, column: 9, scope: !14)
!43 = !DILocation(line: 32, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !41, file: !9, line: 31, column: 15)
!45 = !DILocalVariable(name: "i", scope: !46, file: !9, line: 35, type: !7)
!46 = distinct !DILexicalBlock(scope: !14, file: !9, line: 35, column: 5)
!47 = !DILocation(line: 35, column: 14, scope: !46)
!48 = !DILocation(line: 35, column: 10, scope: !46)
!49 = !DILocation(line: 35, column: 21, scope: !50)
!50 = distinct !DILexicalBlock(scope: !46, file: !9, line: 35, column: 5)
!51 = !DILocation(line: 35, column: 25, scope: !50)
!52 = !DILocation(line: 35, column: 23, scope: !50)
!53 = !DILocation(line: 35, column: 5, scope: !46)
!54 = !DILocation(line: 36, column: 23, scope: !55)
!55 = distinct !DILexicalBlock(scope: !50, file: !9, line: 35, column: 33)
!56 = !DILocation(line: 36, column: 28, scope: !55)
!57 = !DILocation(line: 36, column: 30, scope: !55)
!58 = !DILocation(line: 36, column: 18, scope: !55)
!59 = !DILocation(line: 36, column: 9, scope: !55)
!60 = !DILocation(line: 36, column: 13, scope: !55)
!61 = !DILocation(line: 36, column: 16, scope: !55)
!62 = !DILocation(line: 37, column: 5, scope: !55)
!63 = !DILocation(line: 35, column: 28, scope: !50)
!64 = !DILocation(line: 35, column: 5, scope: !50)
!65 = distinct !{!65, !53, !66}
!66 = !DILocation(line: 37, column: 5, scope: !46)
!67 = !DILocalVariable(name: "min", scope: !14, file: !9, line: 39, type: !7)
!68 = !DILocation(line: 39, column: 9, scope: !14)
!69 = !DILocation(line: 39, column: 15, scope: !14)
!70 = !DILocalVariable(name: "max", scope: !14, file: !9, line: 40, type: !7)
!71 = !DILocation(line: 40, column: 9, scope: !14)
!72 = !DILocation(line: 40, column: 15, scope: !14)
!73 = !DILocalVariable(name: "i", scope: !74, file: !9, line: 42, type: !7)
!74 = distinct !DILexicalBlock(scope: !14, file: !9, line: 42, column: 5)
!75 = !DILocation(line: 42, column: 14, scope: !74)
!76 = !DILocation(line: 42, column: 10, scope: !74)
!77 = !DILocation(line: 42, column: 21, scope: !78)
!78 = distinct !DILexicalBlock(scope: !74, file: !9, line: 42, column: 5)
!79 = !DILocation(line: 42, column: 25, scope: !78)
!80 = !DILocation(line: 42, column: 23, scope: !78)
!81 = !DILocation(line: 42, column: 5, scope: !74)
!82 = !DILocation(line: 43, column: 13, scope: !83)
!83 = distinct !DILexicalBlock(scope: !84, file: !9, line: 43, column: 13)
!84 = distinct !DILexicalBlock(scope: !78, file: !9, line: 42, column: 33)
!85 = !DILocation(line: 43, column: 17, scope: !83)
!86 = !DILocation(line: 43, column: 22, scope: !83)
!87 = !DILocation(line: 43, column: 20, scope: !83)
!88 = !DILocation(line: 43, column: 13, scope: !84)
!89 = !DILocation(line: 44, column: 19, scope: !90)
!90 = distinct !DILexicalBlock(scope: !83, file: !9, line: 43, column: 27)
!91 = !DILocation(line: 44, column: 23, scope: !90)
!92 = !DILocation(line: 44, column: 17, scope: !90)
!93 = !DILocation(line: 45, column: 9, scope: !90)
!94 = !DILocation(line: 46, column: 13, scope: !95)
!95 = distinct !DILexicalBlock(scope: !84, file: !9, line: 46, column: 13)
!96 = !DILocation(line: 46, column: 17, scope: !95)
!97 = !DILocation(line: 46, column: 22, scope: !95)
!98 = !DILocation(line: 46, column: 20, scope: !95)
!99 = !DILocation(line: 46, column: 13, scope: !84)
!100 = !DILocation(line: 47, column: 19, scope: !101)
!101 = distinct !DILexicalBlock(scope: !95, file: !9, line: 46, column: 27)
!102 = !DILocation(line: 47, column: 23, scope: !101)
!103 = !DILocation(line: 47, column: 17, scope: !101)
!104 = !DILocation(line: 48, column: 9, scope: !101)
!105 = !DILocation(line: 49, column: 5, scope: !84)
!106 = !DILocation(line: 42, column: 28, scope: !78)
!107 = !DILocation(line: 42, column: 5, scope: !78)
!108 = distinct !{!108, !81, !109}
!109 = !DILocation(line: 49, column: 5, scope: !74)
!110 = !DILocalVariable(name: "range", scope: !14, file: !9, line: 51, type: !7)
!111 = !DILocation(line: 51, column: 9, scope: !14)
!112 = !DILocation(line: 51, column: 17, scope: !14)
!113 = !DILocation(line: 51, column: 23, scope: !14)
!114 = !DILocation(line: 51, column: 21, scope: !14)
!115 = !DILocation(line: 52, column: 14, scope: !14)
!116 = !DILocation(line: 52, column: 12, scope: !14)
!117 = !DILocation(line: 54, column: 10, scope: !14)
!118 = !DILocation(line: 54, column: 5, scope: !14)
!119 = !DILocation(line: 56, column: 5, scope: !14)
!120 = !DILocation(line: 58, column: 5, scope: !14)
!121 = !DILocation(line: 59, column: 1, scope: !14)
!122 = !DILocalVariable(name: "arr", scope: !123, file: !9, line: 30, type: !6)
!123 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !124, retainedNodes: !4)
!124 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !125, splitDebugInlining: false, nameTableKind: None)
!125 = !{!126}
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(name: "result", scope: !124, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!128 = !DILocalVariable(name: "max", scope: !129, file: !9, line: 40, type: !7)
!129 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !130, retainedNodes: !4)
!130 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !131, splitDebugInlining: false, nameTableKind: None)
!131 = !{!132}
!132 = !DIGlobalVariableExpression(var: !133, expr: !DIExpression())
!133 = distinct !DIGlobalVariable(name: "result", scope: !130, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!134 = !DILocalVariable(name: "i", scope: !135, file: !9, line: 42, type: !7)
!135 = distinct !DILexicalBlock(scope: !129, file: !9, line: 42, column: 5)

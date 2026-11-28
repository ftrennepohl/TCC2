; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c"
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
  %count = alloca i64, align 8
  %i8 = alloca i32, align 4
  %j = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i64* %count, metadata !67, metadata !DIExpression()), !dbg !69
  store i64 0, i64* %count, align 8, !dbg !69
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !70, metadata !DIExpression()), !dbg !72
  store i32 0, i32* %i8, align 4, !dbg !72
  br label %for.cond9, !dbg !73

for.cond9:                                        ; preds = %originalBBpart280, %for.end
  %29 = load i32, i32* %i8, align 4, !dbg !74
  %30 = load i32, i32* %n, align 4, !dbg !76
  %cmp10 = icmp slt i32 %29, %30, !dbg !77
  br i1 %cmp10, label %for.body12, label %for.end32, !dbg !78

for.body12:                                       ; preds = %for.cond9
  call void @llvm.dbg.declare(metadata i32* %j, metadata !79, metadata !DIExpression()), !dbg !82
  %31 = load i32, i32* %i8, align 4, !dbg !83
  %add13 = add nsw i32 %31, 1, !dbg !84
  store i32 %add13, i32* %j, align 4, !dbg !82
  br label %for.cond14, !dbg !85

for.cond14:                                       ; preds = %originalBBpart258, %for.body12
  %32 = load i32, i32* %j, align 4, !dbg !86
  %33 = load i32, i32* %n, align 4, !dbg !88
  %cmp15 = icmp slt i32 %32, %33, !dbg !89
  br i1 %cmp15, label %for.body17, label %for.end29, !dbg !90

for.body17:                                       ; preds = %for.cond14
  %34 = load i32*, i32** %arr, align 8, !dbg !91
  %35 = load i32, i32* %i8, align 4, !dbg !94
  %idxprom18 = sext i32 %35 to i64, !dbg !91
  %arrayidx19 = getelementptr inbounds i32, i32* %34, i64 %idxprom18, !dbg !91
  %36 = load i32, i32* %arrayidx19, align 4, !dbg !91
  %37 = load i32*, i32** %arr, align 8, !dbg !95
  %38 = load i32, i32* %j, align 4, !dbg !96
  %idxprom20 = sext i32 %38 to i64, !dbg !95
  %arrayidx21 = getelementptr inbounds i32, i32* %37, i64 %idxprom20, !dbg !95
  %39 = load i32, i32* %arrayidx21, align 4, !dbg !95
  %cmp22 = icmp sgt i32 %36, %39, !dbg !97
  br i1 %cmp22, label %if.then24, label %if.end26, !dbg !98

if.then24:                                        ; preds = %for.body17
  %40 = load i64, i64* %count, align 8, !dbg !99
  %inc25 = add nsw i64 %40, 1, !dbg !99
  store i64 %inc25, i64* %count, align 8, !dbg !99
  br label %if.end26, !dbg !101

if.end26:                                         ; preds = %if.then24, %for.body17
  br label %for.inc27, !dbg !102

for.inc27:                                        ; preds = %if.end26
  %41 = load i32, i32* @x
  %42 = load i32, i32* @y
  %43 = sub i32 %41, 1
  %44 = mul i32 %41, %43
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %42, 10
  %48 = or i1 %46, %47
  br i1 %48, label %originalBB52, label %originalBB52alteredBB

originalBB52:                                     ; preds = %for.inc27, %originalBB52alteredBB
  %49 = load i32, i32* %j, align 4, !dbg !103
  %inc28 = add nsw i32 %49, 1, !dbg !103
  store i32 %inc28, i32* %j, align 4, !dbg !103
  %50 = load i32, i32* @x
  %51 = load i32, i32* @y
  %52 = sub i32 %50, 1
  %53 = mul i32 %50, %52
  %54 = urem i32 %53, 2
  %55 = icmp eq i32 %54, 0
  %56 = icmp slt i32 %51, 10
  %57 = or i1 %55, %56
  br i1 %57, label %originalBBpart258, label %originalBB52alteredBB

originalBBpart258:                                ; preds = %originalBB52
  br label %for.cond14, !dbg !104, !llvm.loop !105

for.end29:                                        ; preds = %for.cond14
  %58 = load i32, i32* @x
  %59 = load i32, i32* @y
  %60 = sub i32 %58, 1
  %61 = mul i32 %58, %60
  %62 = urem i32 %61, 2
  %63 = icmp eq i32 %62, 0
  %64 = icmp slt i32 %59, 10
  %65 = or i1 %63, %64
  br i1 %65, label %originalBB60, label %originalBB60alteredBB

originalBB60:                                     ; preds = %for.end29, %originalBB60alteredBB
  %66 = load i32, i32* @x
  %67 = load i32, i32* @y
  %68 = sub i32 %66, 1
  %69 = mul i32 %66, %68
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %67, 10
  %73 = or i1 %71, %72
  br i1 %73, label %originalBBpart262, label %originalBB60alteredBB

originalBBpart262:                                ; preds = %originalBB60
  br label %for.inc30, !dbg !107

for.inc30:                                        ; preds = %originalBBpart262
  %74 = load i32, i32* @x
  %75 = load i32, i32* @y
  %76 = sub i32 %74, 1
  %77 = mul i32 %74, %76
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %75, 10
  %81 = or i1 %79, %80
  br i1 %81, label %originalBB64, label %originalBB64alteredBB

originalBB64:                                     ; preds = %for.inc30, %originalBB64alteredBB
  %82 = load i32, i32* %i8, align 4, !dbg !108
  %inc31 = add nsw i32 %82, 1, !dbg !108
  store i32 %inc31, i32* %i8, align 4, !dbg !108
  %83 = load i32, i32* @x
  %84 = load i32, i32* @y
  %85 = sub i32 %83, 1
  %86 = mul i32 %83, %85
  %87 = urem i32 %86, 2
  %88 = icmp eq i32 %87, 0
  %89 = icmp slt i32 %84, 10
  %90 = or i1 %88, %89
  br i1 %90, label %originalBBpart280, label %originalBB64alteredBB

originalBBpart280:                                ; preds = %originalBB64
  br label %for.cond9, !dbg !109, !llvm.loop !110

for.end32:                                        ; preds = %for.cond9
  %91 = load i64, i64* %count, align 8, !dbg !112
  %conv33 = trunc i64 %91 to i32, !dbg !113
  store i32 %conv33, i32* @result, align 4, !dbg !114
  %92 = load i32*, i32** %arr, align 8, !dbg !115
  %93 = bitcast i32* %92 to i8*, !dbg !115
  call void @free(i8* %93), !dbg !116
  %call34 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !117
  store i32 0, i32* %retval, align 4, !dbg !118
  br label %return, !dbg !118

return:                                           ; preds = %for.end32, %if.then1, %if.then
  %94 = load i32, i32* %retval, align 4, !dbg !119
  ret i32 %94, !dbg !119

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %95 = load i32, i32* %argc.addr, align 4, !dbg !32
  %_ = shl i32 %95, 1
  %_35 = sub i32 %95, 1
  %gen = mul i32 %_35, 1
  %_36 = sub i32 0, %95
  %gen37 = add i32 %_36, 1
  %_38 = sub i32 %95, 1
  %gen39 = mul i32 %_38, 1
  %_40 = sub i32 %95, 1
  %gen41 = mul i32 %_40, 1
  %_42 = shl i32 %95, 1
  %_43 = sub i32 %95, 1
  %gen44 = mul i32 %_43, 1
  %subalteredBB = sub nsw i32 %95, 1, !dbg !33
  store i32 %subalteredBB, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !120, metadata !DIExpression()), !dbg !35
  %96 = load i32, i32* %n, align 4, !dbg !36
  %convalteredBB = sext i32 %96 to i64, !dbg !36
  %_45 = sub i64 0, %convalteredBB
  %gen46 = add i64 %_45, 4
  %_47 = sub i64 0, %convalteredBB
  %gen48 = add i64 %_47, 4
  %_49 = shl i64 %convalteredBB, 4
  %_50 = sub i64 %convalteredBB, 4
  %gen51 = mul i64 %_50, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !37
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !38
  %97 = bitcast i8* %callalteredBB to i32*, !dbg !39
  store i32* %97, i32** %arr, align 8, !dbg !35
  %98 = load i32*, i32** %arr, align 8, !dbg !40
  %toboolalteredBB = icmp ne i32* %98, null, !dbg !40
  br label %originalBB

originalBB52alteredBB:                            ; preds = %originalBB52, %for.inc27
  %99 = load i32, i32* %j, align 4, !dbg !103
  %_53 = sub i32 %99, 1
  %gen54 = mul i32 %_53, 1
  %_55 = sub i32 0, %99
  %gen56 = add i32 %_55, 1
  %inc28alteredBB = add nsw i32 %99, 1, !dbg !103
  store i32 %inc28alteredBB, i32* %j, align 4, !dbg !103
  br label %originalBB52

originalBB60alteredBB:                            ; preds = %originalBB60, %for.end29
  br label %originalBB60

originalBB64alteredBB:                            ; preds = %originalBB64, %for.inc30
  %100 = load i32, i32* %i8, align 4, !dbg !108
  %_65 = shl i32 %100, 1
  %_66 = sub i32 %100, 1
  %gen67 = mul i32 %_66, 1
  %_68 = sub i32 0, %100
  %gen69 = add i32 %_68, 1
  %_70 = sub i32 %100, 1
  %gen71 = mul i32 %_70, 1
  %_72 = shl i32 %100, 1
  %_73 = sub i32 0, %100
  %gen74 = add i32 %_73, 1
  %_75 = shl i32 %100, 1
  %_76 = sub i32 0, %100
  %gen77 = add i32 %_76, 1
  %_78 = shl i32 %100, 1
  %inc31alteredBB = add nsw i32 %100, 1, !dbg !108
  store i32 %inc31alteredBB, i32* %i8, align 4, !dbg !108
  br label %originalBB64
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !7}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/decreasing_pairs.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 27, type: !7)
!21 = !DILocation(line: 27, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 27, type: !17)
!23 = !DILocation(line: 27, column: 26, scope: !14)
!24 = !DILocation(line: 28, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 28, column: 9)
!26 = !DILocation(line: 28, column: 14, scope: !25)
!27 = !DILocation(line: 28, column: 9, scope: !14)
!28 = !DILocation(line: 29, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !25, file: !9, line: 28, column: 20)
!30 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 32, type: !7)
!31 = !DILocation(line: 32, column: 9, scope: !14)
!32 = !DILocation(line: 32, column: 13, scope: !14)
!33 = !DILocation(line: 32, column: 18, scope: !14)
!34 = !DILocalVariable(name: "arr", scope: !14, file: !9, line: 33, type: !6)
!35 = !DILocation(line: 33, column: 10, scope: !14)
!36 = !DILocation(line: 33, column: 30, scope: !14)
!37 = !DILocation(line: 33, column: 32, scope: !14)
!38 = !DILocation(line: 33, column: 23, scope: !14)
!39 = !DILocation(line: 33, column: 16, scope: !14)
!40 = !DILocation(line: 34, column: 10, scope: !41)
!41 = distinct !DILexicalBlock(scope: !14, file: !9, line: 34, column: 9)
!42 = !DILocation(line: 34, column: 9, scope: !14)
!43 = !DILocation(line: 35, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !41, file: !9, line: 34, column: 15)
!45 = !DILocalVariable(name: "i", scope: !46, file: !9, line: 38, type: !7)
!46 = distinct !DILexicalBlock(scope: !14, file: !9, line: 38, column: 5)
!47 = !DILocation(line: 38, column: 14, scope: !46)
!48 = !DILocation(line: 38, column: 10, scope: !46)
!49 = !DILocation(line: 38, column: 21, scope: !50)
!50 = distinct !DILexicalBlock(scope: !46, file: !9, line: 38, column: 5)
!51 = !DILocation(line: 38, column: 25, scope: !50)
!52 = !DILocation(line: 38, column: 23, scope: !50)
!53 = !DILocation(line: 38, column: 5, scope: !46)
!54 = !DILocation(line: 39, column: 23, scope: !55)
!55 = distinct !DILexicalBlock(scope: !50, file: !9, line: 38, column: 33)
!56 = !DILocation(line: 39, column: 28, scope: !55)
!57 = !DILocation(line: 39, column: 30, scope: !55)
!58 = !DILocation(line: 39, column: 18, scope: !55)
!59 = !DILocation(line: 39, column: 9, scope: !55)
!60 = !DILocation(line: 39, column: 13, scope: !55)
!61 = !DILocation(line: 39, column: 16, scope: !55)
!62 = !DILocation(line: 40, column: 5, scope: !55)
!63 = !DILocation(line: 38, column: 28, scope: !50)
!64 = !DILocation(line: 38, column: 5, scope: !50)
!65 = distinct !{!65, !53, !66}
!66 = !DILocation(line: 40, column: 5, scope: !46)
!67 = !DILocalVariable(name: "count", scope: !14, file: !9, line: 42, type: !68)
!68 = !DIBasicType(name: "long int", size: 64, encoding: DW_ATE_signed)
!69 = !DILocation(line: 42, column: 10, scope: !14)
!70 = !DILocalVariable(name: "i", scope: !71, file: !9, line: 43, type: !7)
!71 = distinct !DILexicalBlock(scope: !14, file: !9, line: 43, column: 5)
!72 = !DILocation(line: 43, column: 14, scope: !71)
!73 = !DILocation(line: 43, column: 10, scope: !71)
!74 = !DILocation(line: 43, column: 21, scope: !75)
!75 = distinct !DILexicalBlock(scope: !71, file: !9, line: 43, column: 5)
!76 = !DILocation(line: 43, column: 25, scope: !75)
!77 = !DILocation(line: 43, column: 23, scope: !75)
!78 = !DILocation(line: 43, column: 5, scope: !71)
!79 = !DILocalVariable(name: "j", scope: !80, file: !9, line: 44, type: !7)
!80 = distinct !DILexicalBlock(scope: !81, file: !9, line: 44, column: 9)
!81 = distinct !DILexicalBlock(scope: !75, file: !9, line: 43, column: 33)
!82 = !DILocation(line: 44, column: 18, scope: !80)
!83 = !DILocation(line: 44, column: 22, scope: !80)
!84 = !DILocation(line: 44, column: 24, scope: !80)
!85 = !DILocation(line: 44, column: 14, scope: !80)
!86 = !DILocation(line: 44, column: 29, scope: !87)
!87 = distinct !DILexicalBlock(scope: !80, file: !9, line: 44, column: 9)
!88 = !DILocation(line: 44, column: 33, scope: !87)
!89 = !DILocation(line: 44, column: 31, scope: !87)
!90 = !DILocation(line: 44, column: 9, scope: !80)
!91 = !DILocation(line: 45, column: 17, scope: !92)
!92 = distinct !DILexicalBlock(scope: !93, file: !9, line: 45, column: 17)
!93 = distinct !DILexicalBlock(scope: !87, file: !9, line: 44, column: 41)
!94 = !DILocation(line: 45, column: 21, scope: !92)
!95 = !DILocation(line: 45, column: 26, scope: !92)
!96 = !DILocation(line: 45, column: 30, scope: !92)
!97 = !DILocation(line: 45, column: 24, scope: !92)
!98 = !DILocation(line: 45, column: 17, scope: !93)
!99 = !DILocation(line: 46, column: 22, scope: !100)
!100 = distinct !DILexicalBlock(scope: !92, file: !9, line: 45, column: 34)
!101 = !DILocation(line: 47, column: 13, scope: !100)
!102 = !DILocation(line: 48, column: 9, scope: !93)
!103 = !DILocation(line: 44, column: 36, scope: !87)
!104 = !DILocation(line: 44, column: 9, scope: !87)
!105 = distinct !{!105, !90, !106}
!106 = !DILocation(line: 48, column: 9, scope: !80)
!107 = !DILocation(line: 49, column: 5, scope: !81)
!108 = !DILocation(line: 43, column: 28, scope: !75)
!109 = !DILocation(line: 43, column: 5, scope: !75)
!110 = distinct !{!110, !78, !111}
!111 = !DILocation(line: 49, column: 5, scope: !71)
!112 = !DILocation(line: 51, column: 19, scope: !14)
!113 = !DILocation(line: 51, column: 14, scope: !14)
!114 = !DILocation(line: 51, column: 12, scope: !14)
!115 = !DILocation(line: 53, column: 10, scope: !14)
!116 = !DILocation(line: 53, column: 5, scope: !14)
!117 = !DILocation(line: 55, column: 5, scope: !14)
!118 = !DILocation(line: 56, column: 5, scope: !14)
!119 = !DILocation(line: 57, column: 1, scope: !14)
!120 = !DILocalVariable(name: "arr", scope: !121, file: !9, line: 33, type: !6)
!121 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !122, retainedNodes: !4)
!122 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !123, splitDebugInlining: false, nameTableKind: None)
!123 = !{!124}
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(name: "result", scope: !122, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_subarrays.c"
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
  br i1 %24, label %originalBB12, label %originalBB12alteredBB

originalBB12:                                     ; preds = %if.then, %originalBB12alteredBB
  store i32 1, i32* %retval, align 4, !dbg !26
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart214, label %originalBB12alteredBB

originalBBpart214:                                ; preds = %originalBB12
  br label %return, !dbg !26

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %n, metadata !28, metadata !DIExpression()), !dbg !29
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBB16, label %originalBB16alteredBB

originalBB16:                                     ; preds = %if.end, %originalBB16alteredBB
  %41 = load i32, i32* %argc.addr, align 4, !dbg !30
  %sub = sub nsw i32 %41, 1, !dbg !31
  store i32 %sub, i32* %n, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %total, metadata !32, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %total, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %length, metadata !34, metadata !DIExpression()), !dbg !35
  store i32 1, i32* %length, align 4, !dbg !35
  call void @llvm.dbg.declare(metadata i32* %i, metadata !36, metadata !DIExpression()), !dbg !38
  store i32 2, i32* %i, align 4, !dbg !38
  %42 = load i32, i32* @x
  %43 = load i32, i32* @y
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBBpart223, label %originalBB16alteredBB

originalBBpart223:                                ; preds = %originalBB16
  br label %for.cond, !dbg !39

for.cond:                                         ; preds = %for.inc, %originalBBpart223
  %50 = load i32, i32* @x
  %51 = load i32, i32* @y
  %52 = sub i32 %50, 1
  %53 = mul i32 %50, %52
  %54 = urem i32 %53, 2
  %55 = icmp eq i32 %54, 0
  %56 = icmp slt i32 %51, 10
  %57 = or i1 %55, %56
  br i1 %57, label %originalBB25, label %originalBB25alteredBB

originalBB25:                                     ; preds = %for.cond, %originalBB25alteredBB
  %58 = load i32, i32* %i, align 4, !dbg !40
  %59 = load i32, i32* %n, align 4, !dbg !42
  %cmp1 = icmp sle i32 %58, %59, !dbg !43
  %60 = load i32, i32* @x
  %61 = load i32, i32* @y
  %62 = sub i32 %60, 1
  %63 = mul i32 %60, %62
  %64 = urem i32 %63, 2
  %65 = icmp eq i32 %64, 0
  %66 = icmp slt i32 %61, 10
  %67 = or i1 %65, %66
  br i1 %67, label %originalBBpart227, label %originalBB25alteredBB

originalBBpart227:                                ; preds = %originalBB25
  br i1 %cmp1, label %for.body, label %for.end, !dbg !44

for.body:                                         ; preds = %originalBBpart227
  call void @llvm.dbg.declare(metadata i32* %prev, metadata !45, metadata !DIExpression()), !dbg !47
  %68 = load i8**, i8*** %argv.addr, align 8, !dbg !48
  %69 = load i32, i32* %i, align 4, !dbg !49
  %sub2 = sub nsw i32 %69, 1, !dbg !50
  %idxprom = sext i32 %sub2 to i64, !dbg !48
  %arrayidx = getelementptr inbounds i8*, i8** %68, i64 %idxprom, !dbg !48
  %70 = load i8*, i8** %arrayidx, align 8, !dbg !48
  %call = call i32 @atoi(i8* %70), !dbg !51
  store i32 %call, i32* %prev, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata i32* %curr, metadata !52, metadata !DIExpression()), !dbg !53
  %71 = load i8**, i8*** %argv.addr, align 8, !dbg !54
  %72 = load i32, i32* %i, align 4, !dbg !55
  %idxprom3 = sext i32 %72 to i64, !dbg !54
  %arrayidx4 = getelementptr inbounds i8*, i8** %71, i64 %idxprom3, !dbg !54
  %73 = load i8*, i8** %arrayidx4, align 8, !dbg !54
  %call5 = call i32 @atoi(i8* %73), !dbg !56
  store i32 %call5, i32* %curr, align 4, !dbg !53
  %74 = load i32, i32* %curr, align 4, !dbg !57
  %75 = load i32, i32* %prev, align 4, !dbg !59
  %cmp6 = icmp sgt i32 %74, %75, !dbg !60
  br i1 %cmp6, label %if.then7, label %if.else, !dbg !61

if.then7:                                         ; preds = %for.body
  %76 = load i32, i32* @x
  %77 = load i32, i32* @y
  %78 = sub i32 %76, 1
  %79 = mul i32 %76, %78
  %80 = urem i32 %79, 2
  %81 = icmp eq i32 %80, 0
  %82 = icmp slt i32 %77, 10
  %83 = or i1 %81, %82
  br i1 %83, label %originalBB29, label %originalBB29alteredBB

originalBB29:                                     ; preds = %if.then7, %originalBB29alteredBB
  %84 = load i32, i32* %length, align 4, !dbg !62
  %inc = add nsw i32 %84, 1, !dbg !62
  store i32 %inc, i32* %length, align 4, !dbg !62
  %85 = load i32, i32* @x
  %86 = load i32, i32* @y
  %87 = sub i32 %85, 1
  %88 = mul i32 %85, %87
  %89 = urem i32 %88, 2
  %90 = icmp eq i32 %89, 0
  %91 = icmp slt i32 %86, 10
  %92 = or i1 %90, %91
  br i1 %92, label %originalBBpart243, label %originalBB29alteredBB

originalBBpart243:                                ; preds = %originalBB29
  br label %if.end8, !dbg !64

if.else:                                          ; preds = %for.body
  store i32 1, i32* %length, align 4, !dbg !65
  br label %if.end8

if.end8:                                          ; preds = %if.else, %originalBBpart243
  %93 = load i32, i32* %length, align 4, !dbg !67
  %94 = load i32, i32* %total, align 4, !dbg !68
  %add = add nsw i32 %94, %93, !dbg !68
  store i32 %add, i32* %total, align 4, !dbg !68
  br label %for.inc, !dbg !69

for.inc:                                          ; preds = %if.end8
  %95 = load i32, i32* %i, align 4, !dbg !70
  %inc9 = add nsw i32 %95, 1, !dbg !70
  store i32 %inc9, i32* %i, align 4, !dbg !70
  br label %for.cond, !dbg !71, !llvm.loop !72

for.end:                                          ; preds = %originalBBpart227
  %96 = load i32, i32* @x
  %97 = load i32, i32* @y
  %98 = sub i32 %96, 1
  %99 = mul i32 %96, %98
  %100 = urem i32 %99, 2
  %101 = icmp eq i32 %100, 0
  %102 = icmp slt i32 %97, 10
  %103 = or i1 %101, %102
  br i1 %103, label %originalBB45, label %originalBB45alteredBB

originalBB45:                                     ; preds = %for.end, %originalBB45alteredBB
  %104 = load i32, i32* %total, align 4, !dbg !74
  %add10 = add nsw i32 %104, 1, !dbg !74
  store i32 %add10, i32* %total, align 4, !dbg !74
  %105 = load i32, i32* %total, align 4, !dbg !75
  store i32 %105, i32* @result, align 4, !dbg !76
  %call11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !77
  store i32 0, i32* %retval, align 4, !dbg !78
  %106 = load i32, i32* @x
  %107 = load i32, i32* @y
  %108 = sub i32 %106, 1
  %109 = mul i32 %106, %108
  %110 = urem i32 %109, 2
  %111 = icmp eq i32 %110, 0
  %112 = icmp slt i32 %107, 10
  %113 = or i1 %111, %112
  br i1 %113, label %originalBBpart252, label %originalBB45alteredBB

originalBBpart252:                                ; preds = %originalBB45
  br label %return, !dbg !78

return:                                           ; preds = %originalBBpart252, %originalBBpart214
  %114 = load i32, i32* @x
  %115 = load i32, i32* @y
  %116 = sub i32 %114, 1
  %117 = mul i32 %114, %116
  %118 = urem i32 %117, 2
  %119 = icmp eq i32 %118, 0
  %120 = icmp slt i32 %115, 10
  %121 = or i1 %119, %120
  br i1 %121, label %originalBB54, label %originalBB54alteredBB

originalBB54:                                     ; preds = %return, %originalBB54alteredBB
  %122 = load i32, i32* %retval, align 4, !dbg !79
  %123 = load i32, i32* @x
  %124 = load i32, i32* @y
  %125 = sub i32 %123, 1
  %126 = mul i32 %123, %125
  %127 = urem i32 %126, 2
  %128 = icmp eq i32 %127, 0
  %129 = icmp slt i32 %124, 10
  %130 = or i1 %128, %129
  br i1 %130, label %originalBBpart256, label %originalBB54alteredBB

originalBBpart256:                                ; preds = %originalBB54
  ret i32 %122, !dbg !79

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %totalalteredBB = alloca i32, align 4
  %lengthalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %prevalteredBB = alloca i32, align 4
  %curralteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !80, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !86, metadata !DIExpression()), !dbg !21
  %131 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %131, 1, !dbg !24
  br label %originalBB

originalBB12alteredBB:                            ; preds = %originalBB12, %if.then
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %originalBB12

originalBB16alteredBB:                            ; preds = %originalBB16, %if.end
  %132 = load i32, i32* %argc.addr, align 4, !dbg !30
  %_ = shl i32 %132, 1
  %_17 = sub i32 0, %132
  %gen = add i32 %_17, 1
  %_18 = shl i32 %132, 1
  %_19 = shl i32 %132, 1
  %_20 = sub i32 0, %132
  %gen21 = add i32 %_20, 1
  %subalteredBB = sub nsw i32 %132, 1, !dbg !31
  store i32 %subalteredBB, i32* %n, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !87, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %total, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata !4, metadata !93, metadata !DIExpression()), !dbg !35
  store i32 1, i32* %length, align 4, !dbg !35
  call void @llvm.dbg.declare(metadata !4, metadata !94, metadata !DIExpression()), !dbg !38
  store i32 2, i32* %i, align 4, !dbg !38
  br label %originalBB16

originalBB25alteredBB:                            ; preds = %originalBB25, %for.cond
  %133 = load i32, i32* %i, align 4, !dbg !40
  %134 = load i32, i32* %n, align 4, !dbg !42
  %cmp1alteredBB = icmp sle i32 %133, %134, !dbg !43
  br label %originalBB25

originalBB29alteredBB:                            ; preds = %originalBB29, %if.then7
  %135 = load i32, i32* %length, align 4, !dbg !62
  %_30 = sub i32 0, %135
  %gen31 = add i32 %_30, 1
  %_32 = sub i32 %135, 1
  %gen33 = mul i32 %_32, 1
  %_34 = sub i32 %135, 1
  %gen35 = mul i32 %_34, 1
  %_36 = sub i32 0, %135
  %gen37 = add i32 %_36, 1
  %_38 = sub i32 %135, 1
  %gen39 = mul i32 %_38, 1
  %_40 = sub i32 %135, 1
  %gen41 = mul i32 %_40, 1
  %incalteredBB = add nsw i32 %135, 1, !dbg !62
  store i32 %incalteredBB, i32* %length, align 4, !dbg !62
  br label %originalBB29

originalBB45alteredBB:                            ; preds = %originalBB45, %for.end
  %136 = load i32, i32* %total, align 4, !dbg !74
  %_46 = sub i32 0, %136
  %gen47 = add i32 %_46, 1
  %_48 = shl i32 %136, 1
  %_49 = sub i32 %136, 1
  %gen50 = mul i32 %_49, 1
  %add10alteredBB = add nsw i32 %136, 1, !dbg !74
  store i32 %add10alteredBB, i32* %total, align 4, !dbg !74
  %137 = load i32, i32* %total, align 4, !dbg !75
  store i32 %137, i32* @result, align 4, !dbg !76
  %call11alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !77
  store i32 0, i32* %retval, align 4, !dbg !78
  br label %originalBB45

originalBB54alteredBB:                            ; preds = %originalBB54, %return
  %138 = load i32, i32* %retval, align 4, !dbg !79
  br label %originalBB54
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/increasing_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/increasing_subarrays.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 29, type: !13, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 29, type: !7)
!19 = !DILocation(line: 29, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 29, type: !15)
!21 = !DILocation(line: 29, column: 26, scope: !12)
!22 = !DILocation(line: 30, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 9)
!24 = !DILocation(line: 30, column: 14, scope: !23)
!25 = !DILocation(line: 30, column: 9, scope: !12)
!26 = !DILocation(line: 31, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 30, column: 20)
!28 = !DILocalVariable(name: "n", scope: !12, file: !6, line: 34, type: !7)
!29 = !DILocation(line: 34, column: 9, scope: !12)
!30 = !DILocation(line: 34, column: 13, scope: !12)
!31 = !DILocation(line: 34, column: 18, scope: !12)
!32 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 35, type: !7)
!33 = !DILocation(line: 35, column: 9, scope: !12)
!34 = !DILocalVariable(name: "length", scope: !12, file: !6, line: 36, type: !7)
!35 = !DILocation(line: 36, column: 9, scope: !12)
!36 = !DILocalVariable(name: "i", scope: !37, file: !6, line: 38, type: !7)
!37 = distinct !DILexicalBlock(scope: !12, file: !6, line: 38, column: 5)
!38 = !DILocation(line: 38, column: 14, scope: !37)
!39 = !DILocation(line: 38, column: 10, scope: !37)
!40 = !DILocation(line: 38, column: 21, scope: !41)
!41 = distinct !DILexicalBlock(scope: !37, file: !6, line: 38, column: 5)
!42 = !DILocation(line: 38, column: 26, scope: !41)
!43 = !DILocation(line: 38, column: 23, scope: !41)
!44 = !DILocation(line: 38, column: 5, scope: !37)
!45 = !DILocalVariable(name: "prev", scope: !46, file: !6, line: 39, type: !7)
!46 = distinct !DILexicalBlock(scope: !41, file: !6, line: 38, column: 34)
!47 = !DILocation(line: 39, column: 13, scope: !46)
!48 = !DILocation(line: 39, column: 25, scope: !46)
!49 = !DILocation(line: 39, column: 30, scope: !46)
!50 = !DILocation(line: 39, column: 32, scope: !46)
!51 = !DILocation(line: 39, column: 20, scope: !46)
!52 = !DILocalVariable(name: "curr", scope: !46, file: !6, line: 40, type: !7)
!53 = !DILocation(line: 40, column: 13, scope: !46)
!54 = !DILocation(line: 40, column: 25, scope: !46)
!55 = !DILocation(line: 40, column: 30, scope: !46)
!56 = !DILocation(line: 40, column: 20, scope: !46)
!57 = !DILocation(line: 41, column: 13, scope: !58)
!58 = distinct !DILexicalBlock(scope: !46, file: !6, line: 41, column: 13)
!59 = !DILocation(line: 41, column: 20, scope: !58)
!60 = !DILocation(line: 41, column: 18, scope: !58)
!61 = !DILocation(line: 41, column: 13, scope: !46)
!62 = !DILocation(line: 42, column: 19, scope: !63)
!63 = distinct !DILexicalBlock(scope: !58, file: !6, line: 41, column: 26)
!64 = !DILocation(line: 43, column: 9, scope: !63)
!65 = !DILocation(line: 44, column: 20, scope: !66)
!66 = distinct !DILexicalBlock(scope: !58, file: !6, line: 43, column: 16)
!67 = !DILocation(line: 46, column: 18, scope: !46)
!68 = !DILocation(line: 46, column: 15, scope: !46)
!69 = !DILocation(line: 47, column: 5, scope: !46)
!70 = !DILocation(line: 38, column: 30, scope: !41)
!71 = !DILocation(line: 38, column: 5, scope: !41)
!72 = distinct !{!72, !44, !73}
!73 = !DILocation(line: 47, column: 5, scope: !37)
!74 = !DILocation(line: 50, column: 11, scope: !12)
!75 = !DILocation(line: 53, column: 14, scope: !12)
!76 = !DILocation(line: 53, column: 12, scope: !12)
!77 = !DILocation(line: 55, column: 5, scope: !12)
!78 = !DILocation(line: 57, column: 5, scope: !12)
!79 = !DILocation(line: 58, column: 1, scope: !12)
!80 = !DILocalVariable(name: "argc", arg: 1, scope: !81, file: !6, line: 29, type: !7)
!81 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 29, type: !13, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !82, retainedNodes: !4)
!82 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !83, splitDebugInlining: false, nameTableKind: None)
!83 = !{!84}
!84 = !DIGlobalVariableExpression(var: !85, expr: !DIExpression())
!85 = distinct !DIGlobalVariable(name: "result", scope: !82, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!86 = !DILocalVariable(name: "argv", arg: 2, scope: !81, file: !6, line: 29, type: !15)
!87 = !DILocalVariable(name: "total", scope: !88, file: !6, line: 35, type: !7)
!88 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 29, type: !13, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !89, retainedNodes: !4)
!89 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !90, splitDebugInlining: false, nameTableKind: None)
!90 = !{!91}
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(name: "result", scope: !89, file: !6, line: 24, type: !7, isLocal: false, isDefinition: true)
!93 = !DILocalVariable(name: "length", scope: !88, file: !6, line: 36, type: !7)
!94 = !DILocalVariable(name: "i", scope: !95, file: !6, line: 38, type: !7)
!95 = distinct !DILexicalBlock(scope: !88, file: !6, line: 38, column: 5)

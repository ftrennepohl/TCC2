; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/binary/leading_bit_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/binary/leading_bit_count.c"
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
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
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
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %return, !dbg !26

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %count, metadata !28, metadata !DIExpression()), !dbg !29
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB6, label %originalBB6alteredBB

originalBB6:                                      ; preds = %if.end, %originalBB6alteredBB
  store i32 0, i32* %count, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !30, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart28, label %originalBB6alteredBB

originalBBpart28:                                 ; preds = %originalBB6
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %for.inc, %originalBBpart28
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBB10, label %originalBB10alteredBB

originalBB10:                                     ; preds = %for.cond, %originalBB10alteredBB
  %41 = load i32, i32* %i, align 4, !dbg !34
  %42 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %41, %42, !dbg !37
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBBpart212, label %originalBB10alteredBB

originalBBpart212:                                ; preds = %originalBB10
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %originalBBpart212
  call void @llvm.dbg.declare(metadata i32* %value, metadata !39, metadata !DIExpression()), !dbg !41
  %51 = load i8**, i8*** %argv.addr, align 8, !dbg !42
  %52 = load i32, i32* %i, align 4, !dbg !43
  %idxprom = sext i32 %52 to i64, !dbg !42
  %arrayidx = getelementptr inbounds i8*, i8** %51, i64 %idxprom, !dbg !42
  %53 = load i8*, i8** %arrayidx, align 8, !dbg !42
  %call = call i32 @atoi(i8* %53), !dbg !44
  store i32 %call, i32* %value, align 4, !dbg !41
  %54 = load i32, i32* %value, align 4, !dbg !45
  %and = and i32 %54, -2147483648, !dbg !47
  %tobool = icmp ne i32 %and, 0, !dbg !47
  br i1 %tobool, label %if.then2, label %if.end3, !dbg !48

if.then2:                                         ; preds = %for.body
  %55 = load i32, i32* %count, align 4, !dbg !49
  %inc = add nsw i32 %55, 1, !dbg !49
  store i32 %inc, i32* %count, align 4, !dbg !49
  br label %if.end3, !dbg !51

if.end3:                                          ; preds = %if.then2, %for.body
  br label %for.inc, !dbg !52

for.inc:                                          ; preds = %if.end3
  %56 = load i32, i32* %i, align 4, !dbg !53
  %inc4 = add nsw i32 %56, 1, !dbg !53
  store i32 %inc4, i32* %i, align 4, !dbg !53
  br label %for.cond, !dbg !54, !llvm.loop !55

for.end:                                          ; preds = %originalBBpart212
  %57 = load i32, i32* @x
  %58 = load i32, i32* @y
  %59 = sub i32 %57, 1
  %60 = mul i32 %57, %59
  %61 = urem i32 %60, 2
  %62 = icmp eq i32 %61, 0
  %63 = icmp slt i32 %58, 10
  %64 = or i1 %62, %63
  br i1 %64, label %originalBB14, label %originalBB14alteredBB

originalBB14:                                     ; preds = %for.end, %originalBB14alteredBB
  %65 = load i32, i32* %count, align 4, !dbg !57
  store i32 %65, i32* @result, align 4, !dbg !58
  %call5 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !59
  store i32 0, i32* %retval, align 4, !dbg !60
  %66 = load i32, i32* @x
  %67 = load i32, i32* @y
  %68 = sub i32 %66, 1
  %69 = mul i32 %66, %68
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %67, 10
  %73 = or i1 %71, %72
  br i1 %73, label %originalBBpart216, label %originalBB14alteredBB

originalBBpart216:                                ; preds = %originalBB14
  br label %return, !dbg !60

return:                                           ; preds = %originalBBpart216, %if.then
  %74 = load i32, i32* @x
  %75 = load i32, i32* @y
  %76 = sub i32 %74, 1
  %77 = mul i32 %74, %76
  %78 = urem i32 %77, 2
  %79 = icmp eq i32 %78, 0
  %80 = icmp slt i32 %75, 10
  %81 = or i1 %79, %80
  br i1 %81, label %originalBB18, label %originalBB18alteredBB

originalBB18:                                     ; preds = %return, %originalBB18alteredBB
  %82 = load i32, i32* %retval, align 4, !dbg !61
  %83 = load i32, i32* @x
  %84 = load i32, i32* @y
  %85 = sub i32 %83, 1
  %86 = mul i32 %83, %85
  %87 = urem i32 %86, 2
  %88 = icmp eq i32 %87, 0
  %89 = icmp slt i32 %84, 10
  %90 = or i1 %88, %89
  br i1 %90, label %originalBBpart220, label %originalBB18alteredBB

originalBBpart220:                                ; preds = %originalBB18
  ret i32 %82, !dbg !61

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !62, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !68, metadata !DIExpression()), !dbg !21
  %91 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %91, 1, !dbg !24
  br label %originalBB

originalBB6alteredBB:                             ; preds = %originalBB6, %if.end
  store i32 0, i32* %count, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata !4, metadata !69, metadata !DIExpression()), !dbg !32
  store i32 1, i32* %i, align 4, !dbg !32
  br label %originalBB6

originalBB10alteredBB:                            ; preds = %originalBB10, %for.cond
  %92 = load i32, i32* %i, align 4, !dbg !34
  %93 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1alteredBB = icmp slt i32 %92, %93, !dbg !37
  br label %originalBB10

originalBB14alteredBB:                            ; preds = %originalBB14, %for.end
  %94 = load i32, i32* %count, align 4, !dbg !57
  store i32 %94, i32* @result, align 4, !dbg !58
  %call5alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !59
  store i32 0, i32* %retval, align 4, !dbg !60
  br label %originalBB14

originalBB18alteredBB:                            ; preds = %originalBB18, %return
  %95 = load i32, i32* %retval, align 4, !dbg !61
  br label %originalBB18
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/binary/leading_bit_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/binary/leading_bit_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 23, type: !7)
!19 = !DILocation(line: 23, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 23, type: !15)
!21 = !DILocation(line: 23, column: 26, scope: !12)
!22 = !DILocation(line: 24, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 24, column: 9)
!24 = !DILocation(line: 24, column: 14, scope: !23)
!25 = !DILocation(line: 24, column: 9, scope: !12)
!26 = !DILocation(line: 25, column: 9, scope: !27)
!27 = distinct !DILexicalBlock(scope: !23, file: !6, line: 24, column: 20)
!28 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 28, type: !7)
!29 = !DILocation(line: 28, column: 9, scope: !12)
!30 = !DILocalVariable(name: "i", scope: !31, file: !6, line: 30, type: !7)
!31 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 5)
!32 = !DILocation(line: 30, column: 14, scope: !31)
!33 = !DILocation(line: 30, column: 10, scope: !31)
!34 = !DILocation(line: 30, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !31, file: !6, line: 30, column: 5)
!36 = !DILocation(line: 30, column: 25, scope: !35)
!37 = !DILocation(line: 30, column: 23, scope: !35)
!38 = !DILocation(line: 30, column: 5, scope: !31)
!39 = !DILocalVariable(name: "value", scope: !40, file: !6, line: 31, type: !7)
!40 = distinct !DILexicalBlock(scope: !35, file: !6, line: 30, column: 36)
!41 = !DILocation(line: 31, column: 13, scope: !40)
!42 = !DILocation(line: 31, column: 26, scope: !40)
!43 = !DILocation(line: 31, column: 31, scope: !40)
!44 = !DILocation(line: 31, column: 21, scope: !40)
!45 = !DILocation(line: 33, column: 13, scope: !46)
!46 = distinct !DILexicalBlock(scope: !40, file: !6, line: 33, column: 13)
!47 = !DILocation(line: 33, column: 19, scope: !46)
!48 = !DILocation(line: 33, column: 13, scope: !40)
!49 = !DILocation(line: 34, column: 18, scope: !50)
!50 = distinct !DILexicalBlock(scope: !46, file: !6, line: 33, column: 32)
!51 = !DILocation(line: 35, column: 9, scope: !50)
!52 = !DILocation(line: 36, column: 5, scope: !40)
!53 = !DILocation(line: 30, column: 31, scope: !35)
!54 = !DILocation(line: 30, column: 5, scope: !35)
!55 = distinct !{!55, !38, !56}
!56 = !DILocation(line: 36, column: 5, scope: !31)
!57 = !DILocation(line: 39, column: 14, scope: !12)
!58 = !DILocation(line: 39, column: 12, scope: !12)
!59 = !DILocation(line: 41, column: 5, scope: !12)
!60 = !DILocation(line: 43, column: 5, scope: !12)
!61 = !DILocation(line: 44, column: 1, scope: !12)
!62 = !DILocalVariable(name: "argc", arg: 1, scope: !63, file: !6, line: 23, type: !7)
!63 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !64, retainedNodes: !4)
!64 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !65, splitDebugInlining: false, nameTableKind: None)
!65 = !{!66}
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "result", scope: !64, file: !6, line: 18, type: !7, isLocal: false, isDefinition: true)
!68 = !DILocalVariable(name: "argv", arg: 2, scope: !63, file: !6, line: 23, type: !15)
!69 = !DILocalVariable(name: "i", scope: !70, file: !6, line: 30, type: !7)
!70 = distinct !DILexicalBlock(scope: !71, file: !6, line: 30, column: 5)
!71 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !72, retainedNodes: !4)
!72 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !73, splitDebugInlining: false, nameTableKind: None)
!73 = !{!74}
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "result", scope: !72, file: !6, line: 18, type: !7, isLocal: false, isDefinition: true)

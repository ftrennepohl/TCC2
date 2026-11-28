; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/array_sorted.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_sorted.c"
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
  %is_sorted = alloca i32, align 4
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
  br i1 %24, label %originalBB9, label %originalBB9alteredBB

originalBB9:                                      ; preds = %if.then, %originalBB9alteredBB
  store i32 1, i32* %retval, align 4, !dbg !26
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart211, label %originalBB9alteredBB

originalBBpart211:                                ; preds = %originalBB9
  br label %return, !dbg !26

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %is_sorted, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 1, i32* %is_sorted, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !30, metadata !DIExpression()), !dbg !32
  store i32 2, i32* %i, align 4, !dbg !32
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %originalBBpart227, %if.end
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBB13, label %originalBB13alteredBB

originalBB13:                                     ; preds = %for.cond, %originalBB13alteredBB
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
  br i1 %50, label %originalBBpart215, label %originalBB13alteredBB

originalBBpart215:                                ; preds = %originalBB13
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %originalBBpart215
  call void @llvm.dbg.declare(metadata i32* %prev, metadata !39, metadata !DIExpression()), !dbg !41
  %51 = load i8**, i8*** %argv.addr, align 8, !dbg !42
  %52 = load i32, i32* %i, align 4, !dbg !43
  %sub = sub nsw i32 %52, 1, !dbg !44
  %idxprom = sext i32 %sub to i64, !dbg !42
  %arrayidx = getelementptr inbounds i8*, i8** %51, i64 %idxprom, !dbg !42
  %53 = load i8*, i8** %arrayidx, align 8, !dbg !42
  %call = call i32 @atoi(i8* %53), !dbg !45
  store i32 %call, i32* %prev, align 4, !dbg !41
  call void @llvm.dbg.declare(metadata i32* %curr, metadata !46, metadata !DIExpression()), !dbg !47
  %54 = load i8**, i8*** %argv.addr, align 8, !dbg !48
  %55 = load i32, i32* %i, align 4, !dbg !49
  %idxprom2 = sext i32 %55 to i64, !dbg !48
  %arrayidx3 = getelementptr inbounds i8*, i8** %54, i64 %idxprom2, !dbg !48
  %56 = load i8*, i8** %arrayidx3, align 8, !dbg !48
  %call4 = call i32 @atoi(i8* %56), !dbg !50
  store i32 %call4, i32* %curr, align 4, !dbg !47
  %57 = load i32, i32* %curr, align 4, !dbg !51
  %58 = load i32, i32* %prev, align 4, !dbg !53
  %cmp5 = icmp slt i32 %57, %58, !dbg !54
  br i1 %cmp5, label %if.then6, label %if.end7, !dbg !55

if.then6:                                         ; preds = %for.body
  store i32 0, i32* %is_sorted, align 4, !dbg !56
  br label %for.end, !dbg !58

if.end7:                                          ; preds = %for.body
  %59 = load i32, i32* @x
  %60 = load i32, i32* @y
  %61 = sub i32 %59, 1
  %62 = mul i32 %59, %61
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %60, 10
  %66 = or i1 %64, %65
  br i1 %66, label %originalBB17, label %originalBB17alteredBB

originalBB17:                                     ; preds = %if.end7, %originalBB17alteredBB
  %67 = load i32, i32* @x
  %68 = load i32, i32* @y
  %69 = sub i32 %67, 1
  %70 = mul i32 %67, %69
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %68, 10
  %74 = or i1 %72, %73
  br i1 %74, label %originalBBpart219, label %originalBB17alteredBB

originalBBpart219:                                ; preds = %originalBB17
  br label %for.inc, !dbg !59

for.inc:                                          ; preds = %originalBBpart219
  %75 = load i32, i32* @x
  %76 = load i32, i32* @y
  %77 = sub i32 %75, 1
  %78 = mul i32 %75, %77
  %79 = urem i32 %78, 2
  %80 = icmp eq i32 %79, 0
  %81 = icmp slt i32 %76, 10
  %82 = or i1 %80, %81
  br i1 %82, label %originalBB21, label %originalBB21alteredBB

originalBB21:                                     ; preds = %for.inc, %originalBB21alteredBB
  %83 = load i32, i32* %i, align 4, !dbg !60
  %inc = add nsw i32 %83, 1, !dbg !60
  store i32 %inc, i32* %i, align 4, !dbg !60
  %84 = load i32, i32* @x
  %85 = load i32, i32* @y
  %86 = sub i32 %84, 1
  %87 = mul i32 %84, %86
  %88 = urem i32 %87, 2
  %89 = icmp eq i32 %88, 0
  %90 = icmp slt i32 %85, 10
  %91 = or i1 %89, %90
  br i1 %91, label %originalBBpart227, label %originalBB21alteredBB

originalBBpart227:                                ; preds = %originalBB21
  br label %for.cond, !dbg !61, !llvm.loop !62

for.end:                                          ; preds = %if.then6, %originalBBpart215
  %92 = load i32, i32* @x
  %93 = load i32, i32* @y
  %94 = sub i32 %92, 1
  %95 = mul i32 %92, %94
  %96 = urem i32 %95, 2
  %97 = icmp eq i32 %96, 0
  %98 = icmp slt i32 %93, 10
  %99 = or i1 %97, %98
  br i1 %99, label %originalBB29, label %originalBB29alteredBB

originalBB29:                                     ; preds = %for.end, %originalBB29alteredBB
  %100 = load i32, i32* %is_sorted, align 4, !dbg !64
  store i32 %100, i32* @result, align 4, !dbg !65
  %call8 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !66
  store i32 0, i32* %retval, align 4, !dbg !67
  %101 = load i32, i32* @x
  %102 = load i32, i32* @y
  %103 = sub i32 %101, 1
  %104 = mul i32 %101, %103
  %105 = urem i32 %104, 2
  %106 = icmp eq i32 %105, 0
  %107 = icmp slt i32 %102, 10
  %108 = or i1 %106, %107
  br i1 %108, label %originalBBpart231, label %originalBB29alteredBB

originalBBpart231:                                ; preds = %originalBB29
  br label %return, !dbg !67

return:                                           ; preds = %originalBBpart231, %originalBBpart211
  %109 = load i32, i32* @x
  %110 = load i32, i32* @y
  %111 = sub i32 %109, 1
  %112 = mul i32 %109, %111
  %113 = urem i32 %112, 2
  %114 = icmp eq i32 %113, 0
  %115 = icmp slt i32 %110, 10
  %116 = or i1 %114, %115
  br i1 %116, label %originalBB33, label %originalBB33alteredBB

originalBB33:                                     ; preds = %return, %originalBB33alteredBB
  %117 = load i32, i32* %retval, align 4, !dbg !68
  %118 = load i32, i32* @x
  %119 = load i32, i32* @y
  %120 = sub i32 %118, 1
  %121 = mul i32 %118, %120
  %122 = urem i32 %121, 2
  %123 = icmp eq i32 %122, 0
  %124 = icmp slt i32 %119, 10
  %125 = or i1 %123, %124
  br i1 %125, label %originalBBpart235, label %originalBB33alteredBB

originalBBpart235:                                ; preds = %originalBB33
  ret i32 %117, !dbg !68

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %is_sortedalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %prevalteredBB = alloca i32, align 4
  %curralteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !69, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !75, metadata !DIExpression()), !dbg !21
  %126 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %126, 1, !dbg !24
  br label %originalBB

originalBB9alteredBB:                             ; preds = %originalBB9, %if.then
  store i32 1, i32* %retval, align 4, !dbg !26
  br label %originalBB9

originalBB13alteredBB:                            ; preds = %originalBB13, %for.cond
  %127 = load i32, i32* %i, align 4, !dbg !34
  %128 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1alteredBB = icmp slt i32 %127, %128, !dbg !37
  br label %originalBB13

originalBB17alteredBB:                            ; preds = %originalBB17, %if.end7
  br label %originalBB17

originalBB21alteredBB:                            ; preds = %originalBB21, %for.inc
  %129 = load i32, i32* %i, align 4, !dbg !60
  %_ = shl i32 %129, 1
  %_22 = shl i32 %129, 1
  %_23 = shl i32 %129, 1
  %_24 = shl i32 %129, 1
  %_25 = shl i32 %129, 1
  %incalteredBB = add nsw i32 %129, 1, !dbg !60
  store i32 %incalteredBB, i32* %i, align 4, !dbg !60
  br label %originalBB21

originalBB29alteredBB:                            ; preds = %originalBB29, %for.end
  %130 = load i32, i32* %is_sorted, align 4, !dbg !64
  store i32 %130, i32* @result, align 4, !dbg !65
  %call8alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !66
  store i32 0, i32* %retval, align 4, !dbg !67
  br label %originalBB29

originalBB33alteredBB:                            ; preds = %originalBB33, %return
  %131 = load i32, i32* %retval, align 4, !dbg !68
  br label %originalBB33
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_sorted.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/array_sorted.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "is_sorted", scope: !12, file: !6, line: 31, type: !7)
!29 = !DILocation(line: 31, column: 9, scope: !12)
!30 = !DILocalVariable(name: "i", scope: !31, file: !6, line: 33, type: !7)
!31 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!32 = !DILocation(line: 33, column: 14, scope: !31)
!33 = !DILocation(line: 33, column: 10, scope: !31)
!34 = !DILocation(line: 33, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !31, file: !6, line: 33, column: 5)
!36 = !DILocation(line: 33, column: 25, scope: !35)
!37 = !DILocation(line: 33, column: 23, scope: !35)
!38 = !DILocation(line: 33, column: 5, scope: !31)
!39 = !DILocalVariable(name: "prev", scope: !40, file: !6, line: 34, type: !7)
!40 = distinct !DILexicalBlock(scope: !35, file: !6, line: 33, column: 36)
!41 = !DILocation(line: 34, column: 13, scope: !40)
!42 = !DILocation(line: 34, column: 25, scope: !40)
!43 = !DILocation(line: 34, column: 30, scope: !40)
!44 = !DILocation(line: 34, column: 32, scope: !40)
!45 = !DILocation(line: 34, column: 20, scope: !40)
!46 = !DILocalVariable(name: "curr", scope: !40, file: !6, line: 35, type: !7)
!47 = !DILocation(line: 35, column: 13, scope: !40)
!48 = !DILocation(line: 35, column: 25, scope: !40)
!49 = !DILocation(line: 35, column: 30, scope: !40)
!50 = !DILocation(line: 35, column: 20, scope: !40)
!51 = !DILocation(line: 36, column: 13, scope: !52)
!52 = distinct !DILexicalBlock(scope: !40, file: !6, line: 36, column: 13)
!53 = !DILocation(line: 36, column: 20, scope: !52)
!54 = !DILocation(line: 36, column: 18, scope: !52)
!55 = !DILocation(line: 36, column: 13, scope: !40)
!56 = !DILocation(line: 37, column: 23, scope: !57)
!57 = distinct !DILexicalBlock(scope: !52, file: !6, line: 36, column: 26)
!58 = !DILocation(line: 38, column: 13, scope: !57)
!59 = !DILocation(line: 40, column: 5, scope: !40)
!60 = !DILocation(line: 33, column: 31, scope: !35)
!61 = !DILocation(line: 33, column: 5, scope: !35)
!62 = distinct !{!62, !38, !63}
!63 = !DILocation(line: 40, column: 5, scope: !31)
!64 = !DILocation(line: 43, column: 14, scope: !12)
!65 = !DILocation(line: 43, column: 12, scope: !12)
!66 = !DILocation(line: 45, column: 5, scope: !12)
!67 = !DILocation(line: 47, column: 5, scope: !12)
!68 = !DILocation(line: 48, column: 1, scope: !12)
!69 = !DILocalVariable(name: "argc", arg: 1, scope: !70, file: !6, line: 26, type: !7)
!70 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !71, retainedNodes: !4)
!71 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !72, splitDebugInlining: false, nameTableKind: None)
!72 = !{!73}
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(name: "result", scope: !71, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!75 = !DILocalVariable(name: "argv", arg: 2, scope: !70, file: !6, line: 26, type: !15)

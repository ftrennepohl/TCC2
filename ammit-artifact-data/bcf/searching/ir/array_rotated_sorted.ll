; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/array_rotated_sorted.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_rotated_sorted.c"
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
  %count_breaks = alloca i32, align 4
  %i = alloca i32, align 4
  %prev = alloca i32, align 4
  %curr = alloca i32, align 4
  %first = alloca i32, align 4
  %last = alloca i32, align 4
  %is_rotated_sorted = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %count_breaks, metadata !28, metadata !DIExpression()), !dbg !29
  store i32 0, i32* %count_breaks, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %i, metadata !30, metadata !DIExpression()), !dbg !32
  store i32 2, i32* %i, align 4, !dbg !32
  br label %for.cond, !dbg !33

for.cond:                                         ; preds = %for.inc, %if.end
  %1 = load i32, i32* %i, align 4, !dbg !34
  %2 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %1, %2, !dbg !37
  br i1 %cmp1, label %for.body, label %for.end, !dbg !38

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %prev, metadata !39, metadata !DIExpression()), !dbg !41
  %3 = load i8**, i8*** %argv.addr, align 8, !dbg !42
  %4 = load i32, i32* %i, align 4, !dbg !43
  %sub = sub nsw i32 %4, 1, !dbg !44
  %idxprom = sext i32 %sub to i64, !dbg !42
  %arrayidx = getelementptr inbounds i8*, i8** %3, i64 %idxprom, !dbg !42
  %5 = load i8*, i8** %arrayidx, align 8, !dbg !42
  %call = call i32 @atoi(i8* %5), !dbg !45
  store i32 %call, i32* %prev, align 4, !dbg !41
  call void @llvm.dbg.declare(metadata i32* %curr, metadata !46, metadata !DIExpression()), !dbg !47
  %6 = load i8**, i8*** %argv.addr, align 8, !dbg !48
  %7 = load i32, i32* %i, align 4, !dbg !49
  %idxprom2 = sext i32 %7 to i64, !dbg !48
  %arrayidx3 = getelementptr inbounds i8*, i8** %6, i64 %idxprom2, !dbg !48
  %8 = load i8*, i8** %arrayidx3, align 8, !dbg !48
  %call4 = call i32 @atoi(i8* %8), !dbg !50
  store i32 %call4, i32* %curr, align 4, !dbg !47
  %9 = load i32, i32* %curr, align 4, !dbg !51
  %10 = load i32, i32* %prev, align 4, !dbg !53
  %cmp5 = icmp slt i32 %9, %10, !dbg !54
  br i1 %cmp5, label %if.then6, label %if.end7, !dbg !55

if.then6:                                         ; preds = %for.body
  %11 = load i32, i32* @x
  %12 = load i32, i32* @y
  %13 = sub i32 %11, 1
  %14 = mul i32 %11, %13
  %15 = urem i32 %14, 2
  %16 = icmp eq i32 %15, 0
  %17 = icmp slt i32 %12, 10
  %18 = or i1 %16, %17
  br i1 %18, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then6, %originalBBalteredBB
  %19 = load i32, i32* %count_breaks, align 4, !dbg !56
  %inc = add nsw i32 %19, 1, !dbg !56
  store i32 %inc, i32* %count_breaks, align 4, !dbg !56
  %20 = load i32, i32* @x
  %21 = load i32, i32* @y
  %22 = sub i32 %20, 1
  %23 = mul i32 %20, %22
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %21, 10
  %27 = or i1 %25, %26
  br i1 %27, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %if.end7, !dbg !58

if.end7:                                          ; preds = %originalBBpart2, %for.body
  br label %for.inc, !dbg !59

for.inc:                                          ; preds = %if.end7
  %28 = load i32, i32* %i, align 4, !dbg !60
  %inc8 = add nsw i32 %28, 1, !dbg !60
  store i32 %inc8, i32* %i, align 4, !dbg !60
  br label %for.cond, !dbg !61, !llvm.loop !62

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %first, metadata !64, metadata !DIExpression()), !dbg !65
  %29 = load i8**, i8*** %argv.addr, align 8, !dbg !66
  %arrayidx9 = getelementptr inbounds i8*, i8** %29, i64 1, !dbg !66
  %30 = load i8*, i8** %arrayidx9, align 8, !dbg !66
  %call10 = call i32 @atoi(i8* %30), !dbg !67
  store i32 %call10, i32* %first, align 4, !dbg !65
  call void @llvm.dbg.declare(metadata i32* %last, metadata !68, metadata !DIExpression()), !dbg !69
  %31 = load i8**, i8*** %argv.addr, align 8, !dbg !70
  %32 = load i32, i32* %argc.addr, align 4, !dbg !71
  %sub11 = sub nsw i32 %32, 1, !dbg !72
  %idxprom12 = sext i32 %sub11 to i64, !dbg !70
  %arrayidx13 = getelementptr inbounds i8*, i8** %31, i64 %idxprom12, !dbg !70
  %33 = load i8*, i8** %arrayidx13, align 8, !dbg !70
  %call14 = call i32 @atoi(i8* %33), !dbg !73
  store i32 %call14, i32* %last, align 4, !dbg !69
  %34 = load i32, i32* %first, align 4, !dbg !74
  %35 = load i32, i32* %last, align 4, !dbg !76
  %cmp15 = icmp slt i32 %34, %35, !dbg !77
  br i1 %cmp15, label %if.then16, label %if.end18, !dbg !78

if.then16:                                        ; preds = %for.end
  %36 = load i32, i32* @x
  %37 = load i32, i32* @y
  %38 = sub i32 %36, 1
  %39 = mul i32 %36, %38
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %37, 10
  %43 = or i1 %41, %42
  br i1 %43, label %originalBB24, label %originalBB24alteredBB

originalBB24:                                     ; preds = %if.then16, %originalBB24alteredBB
  %44 = load i32, i32* %count_breaks, align 4, !dbg !79
  %inc17 = add nsw i32 %44, 1, !dbg !79
  store i32 %inc17, i32* %count_breaks, align 4, !dbg !79
  %45 = load i32, i32* @x
  %46 = load i32, i32* @y
  %47 = sub i32 %45, 1
  %48 = mul i32 %45, %47
  %49 = urem i32 %48, 2
  %50 = icmp eq i32 %49, 0
  %51 = icmp slt i32 %46, 10
  %52 = or i1 %50, %51
  br i1 %52, label %originalBBpart238, label %originalBB24alteredBB

originalBBpart238:                                ; preds = %originalBB24
  br label %if.end18, !dbg !81

if.end18:                                         ; preds = %originalBBpart238, %for.end
  call void @llvm.dbg.declare(metadata i32* %is_rotated_sorted, metadata !82, metadata !DIExpression()), !dbg !83
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = sub i32 %53, 1
  %56 = mul i32 %53, %55
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %54, 10
  %60 = or i1 %58, %59
  br i1 %60, label %originalBB40, label %originalBB40alteredBB

originalBB40:                                     ; preds = %if.end18, %originalBB40alteredBB
  %61 = load i32, i32* %count_breaks, align 4, !dbg !84
  %cmp19 = icmp sle i32 %61, 1, !dbg !85
  %conv = zext i1 %cmp19 to i32, !dbg !85
  store i32 %conv, i32* %is_rotated_sorted, align 4, !dbg !83
  %62 = load i32, i32* %is_rotated_sorted, align 4, !dbg !86
  store i32 %62, i32* @result, align 4, !dbg !87
  %call20 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !88
  store i32 0, i32* %retval, align 4, !dbg !89
  %63 = load i32, i32* @x
  %64 = load i32, i32* @y
  %65 = sub i32 %63, 1
  %66 = mul i32 %63, %65
  %67 = urem i32 %66, 2
  %68 = icmp eq i32 %67, 0
  %69 = icmp slt i32 %64, 10
  %70 = or i1 %68, %69
  br i1 %70, label %originalBBpart242, label %originalBB40alteredBB

originalBBpart242:                                ; preds = %originalBB40
  br label %return, !dbg !89

return:                                           ; preds = %originalBBpart242, %if.then
  %71 = load i32, i32* %retval, align 4, !dbg !90
  ret i32 %71, !dbg !90

originalBBalteredBB:                              ; preds = %originalBB, %if.then6
  %72 = load i32, i32* %count_breaks, align 4, !dbg !56
  %_ = sub i32 0, %72
  %gen = add i32 %_, 1
  %_21 = shl i32 %72, 1
  %_22 = sub i32 0, %72
  %gen23 = add i32 %_22, 1
  %incalteredBB = add nsw i32 %72, 1, !dbg !56
  store i32 %incalteredBB, i32* %count_breaks, align 4, !dbg !56
  br label %originalBB

originalBB24alteredBB:                            ; preds = %originalBB24, %if.then16
  %73 = load i32, i32* %count_breaks, align 4, !dbg !79
  %_25 = sub i32 %73, 1
  %gen26 = mul i32 %_25, 1
  %_27 = sub i32 %73, 1
  %gen28 = mul i32 %_27, 1
  %_29 = sub i32 %73, 1
  %gen30 = mul i32 %_29, 1
  %_31 = shl i32 %73, 1
  %_32 = shl i32 %73, 1
  %_33 = sub i32 0, %73
  %gen34 = add i32 %_33, 1
  %_35 = sub i32 0, %73
  %gen36 = add i32 %_35, 1
  %inc17alteredBB = add nsw i32 %73, 1, !dbg !79
  store i32 %inc17alteredBB, i32* %count_breaks, align 4, !dbg !79
  br label %originalBB24

originalBB40alteredBB:                            ; preds = %originalBB40, %if.end18
  %74 = load i32, i32* %count_breaks, align 4, !dbg !84
  %cmp19alteredBB = icmp sle i32 %74, 1, !dbg !85
  %convalteredBB = zext i1 %cmp19alteredBB to i32, !dbg !85
  store i32 %convalteredBB, i32* %is_rotated_sorted, align 4, !dbg !83
  %75 = load i32, i32* %is_rotated_sorted, align 4, !dbg !86
  store i32 %75, i32* @result, align 4, !dbg !87
  %call20alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !88
  store i32 0, i32* %retval, align 4, !dbg !89
  br label %originalBB40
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/array_rotated_sorted.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/array_rotated_sorted.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "count_breaks", scope: !12, file: !6, line: 34, type: !7)
!29 = !DILocation(line: 34, column: 9, scope: !12)
!30 = !DILocalVariable(name: "i", scope: !31, file: !6, line: 36, type: !7)
!31 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 5)
!32 = !DILocation(line: 36, column: 14, scope: !31)
!33 = !DILocation(line: 36, column: 10, scope: !31)
!34 = !DILocation(line: 36, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !31, file: !6, line: 36, column: 5)
!36 = !DILocation(line: 36, column: 25, scope: !35)
!37 = !DILocation(line: 36, column: 23, scope: !35)
!38 = !DILocation(line: 36, column: 5, scope: !31)
!39 = !DILocalVariable(name: "prev", scope: !40, file: !6, line: 37, type: !7)
!40 = distinct !DILexicalBlock(scope: !35, file: !6, line: 36, column: 36)
!41 = !DILocation(line: 37, column: 13, scope: !40)
!42 = !DILocation(line: 37, column: 25, scope: !40)
!43 = !DILocation(line: 37, column: 30, scope: !40)
!44 = !DILocation(line: 37, column: 32, scope: !40)
!45 = !DILocation(line: 37, column: 20, scope: !40)
!46 = !DILocalVariable(name: "curr", scope: !40, file: !6, line: 38, type: !7)
!47 = !DILocation(line: 38, column: 13, scope: !40)
!48 = !DILocation(line: 38, column: 25, scope: !40)
!49 = !DILocation(line: 38, column: 30, scope: !40)
!50 = !DILocation(line: 38, column: 20, scope: !40)
!51 = !DILocation(line: 39, column: 13, scope: !52)
!52 = distinct !DILexicalBlock(scope: !40, file: !6, line: 39, column: 13)
!53 = !DILocation(line: 39, column: 20, scope: !52)
!54 = !DILocation(line: 39, column: 18, scope: !52)
!55 = !DILocation(line: 39, column: 13, scope: !40)
!56 = !DILocation(line: 40, column: 25, scope: !57)
!57 = distinct !DILexicalBlock(scope: !52, file: !6, line: 39, column: 26)
!58 = !DILocation(line: 41, column: 9, scope: !57)
!59 = !DILocation(line: 42, column: 5, scope: !40)
!60 = !DILocation(line: 36, column: 31, scope: !35)
!61 = !DILocation(line: 36, column: 5, scope: !35)
!62 = distinct !{!62, !38, !63}
!63 = !DILocation(line: 42, column: 5, scope: !31)
!64 = !DILocalVariable(name: "first", scope: !12, file: !6, line: 45, type: !7)
!65 = !DILocation(line: 45, column: 9, scope: !12)
!66 = !DILocation(line: 45, column: 22, scope: !12)
!67 = !DILocation(line: 45, column: 17, scope: !12)
!68 = !DILocalVariable(name: "last", scope: !12, file: !6, line: 46, type: !7)
!69 = !DILocation(line: 46, column: 9, scope: !12)
!70 = !DILocation(line: 46, column: 21, scope: !12)
!71 = !DILocation(line: 46, column: 26, scope: !12)
!72 = !DILocation(line: 46, column: 31, scope: !12)
!73 = !DILocation(line: 46, column: 16, scope: !12)
!74 = !DILocation(line: 47, column: 9, scope: !75)
!75 = distinct !DILexicalBlock(scope: !12, file: !6, line: 47, column: 9)
!76 = !DILocation(line: 47, column: 17, scope: !75)
!77 = !DILocation(line: 47, column: 15, scope: !75)
!78 = !DILocation(line: 47, column: 9, scope: !12)
!79 = !DILocation(line: 48, column: 21, scope: !80)
!80 = distinct !DILexicalBlock(scope: !75, file: !6, line: 47, column: 23)
!81 = !DILocation(line: 49, column: 5, scope: !80)
!82 = !DILocalVariable(name: "is_rotated_sorted", scope: !12, file: !6, line: 52, type: !7)
!83 = !DILocation(line: 52, column: 9, scope: !12)
!84 = !DILocation(line: 52, column: 30, scope: !12)
!85 = !DILocation(line: 52, column: 43, scope: !12)
!86 = !DILocation(line: 55, column: 14, scope: !12)
!87 = !DILocation(line: 55, column: 12, scope: !12)
!88 = !DILocation(line: 57, column: 5, scope: !12)
!89 = !DILocation(line: 59, column: 5, scope: !12)
!90 = !DILocation(line: 60, column: 1, scope: !12)

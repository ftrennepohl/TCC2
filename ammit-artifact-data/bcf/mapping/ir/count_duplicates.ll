; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_duplicates.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_duplicates.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32 }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !18 {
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
  %hist = alloca %struct.Pair*, align 8
  %hist_size = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %found = alloca i32, align 4
  %j = alloca i32, align 4
  %duplicates = alloca i32, align 4
  %i33 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !24, metadata !DIExpression()), !dbg !25
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !26, metadata !DIExpression()), !dbg !27
  %8 = load i32, i32* %argc.addr, align 4, !dbg !28
  %cmp = icmp sle i32 %8, 1, !dbg !30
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
  br i1 %cmp, label %if.then, label %if.end, !dbg !31

if.then:                                          ; preds = %originalBBpart2
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB50, label %originalBB50alteredBB

originalBB50:                                     ; preds = %if.then, %originalBB50alteredBB
  store i32 1, i32* %retval, align 4, !dbg !32
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = sub i32 %25, 1
  %28 = mul i32 %25, %27
  %29 = urem i32 %28, 2
  %30 = icmp eq i32 %29, 0
  %31 = icmp slt i32 %26, 10
  %32 = or i1 %30, %31
  br i1 %32, label %originalBBpart252, label %originalBB50alteredBB

originalBBpart252:                                ; preds = %originalBB50
  br label %return, !dbg !32

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata %struct.Pair** %hist, metadata !34, metadata !DIExpression()), !dbg !35
  %33 = load i32, i32* %argc.addr, align 4, !dbg !36
  %sub = sub nsw i32 %33, 1, !dbg !37
  %conv = sext i32 %sub to i64, !dbg !38
  %mul = mul i64 %conv, 8, !dbg !39
  %call = call i8* @malloc(i64 %mul), !dbg !40
  %34 = bitcast i8* %call to %struct.Pair*, !dbg !41
  store %struct.Pair* %34, %struct.Pair** %hist, align 8, !dbg !35
  %35 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !42
  %tobool = icmp ne %struct.Pair* %35, null, !dbg !42
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !44

if.then1:                                         ; preds = %if.end
  store i32 1, i32* %retval, align 4, !dbg !45
  br label %return, !dbg !45

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %hist_size, metadata !47, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %hist_size, align 4, !dbg !48
  call void @llvm.dbg.declare(metadata i32* %i, metadata !49, metadata !DIExpression()), !dbg !51
  store i32 1, i32* %i, align 4, !dbg !51
  br label %for.cond, !dbg !52

for.cond:                                         ; preds = %for.inc30, %if.end2
  %36 = load i32, i32* @x
  %37 = load i32, i32* @y
  %38 = sub i32 %36, 1
  %39 = mul i32 %36, %38
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %37, 10
  %43 = or i1 %41, %42
  br i1 %43, label %originalBB54, label %originalBB54alteredBB

originalBB54:                                     ; preds = %for.cond, %originalBB54alteredBB
  %44 = load i32, i32* %i, align 4, !dbg !53
  %45 = load i32, i32* %argc.addr, align 4, !dbg !55
  %cmp3 = icmp slt i32 %44, %45, !dbg !56
  %46 = load i32, i32* @x
  %47 = load i32, i32* @y
  %48 = sub i32 %46, 1
  %49 = mul i32 %46, %48
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %47, 10
  %53 = or i1 %51, %52
  br i1 %53, label %originalBBpart256, label %originalBB54alteredBB

originalBBpart256:                                ; preds = %originalBB54
  br i1 %cmp3, label %for.body, label %for.end32, !dbg !57

for.body:                                         ; preds = %originalBBpart256
  call void @llvm.dbg.declare(metadata i32* %value, metadata !58, metadata !DIExpression()), !dbg !60
  %54 = load i8**, i8*** %argv.addr, align 8, !dbg !61
  %55 = load i32, i32* %i, align 4, !dbg !62
  %idxprom = sext i32 %55 to i64, !dbg !61
  %arrayidx = getelementptr inbounds i8*, i8** %54, i64 %idxprom, !dbg !61
  %56 = load i8*, i8** %arrayidx, align 8, !dbg !61
  %call5 = call i32 @atoi(i8* %56), !dbg !63
  store i32 %call5, i32* %value, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata i32* %found, metadata !64, metadata !DIExpression()), !dbg !65
  store i32 0, i32* %found, align 4, !dbg !65
  call void @llvm.dbg.declare(metadata i32* %j, metadata !66, metadata !DIExpression()), !dbg !68
  store i32 0, i32* %j, align 4, !dbg !68
  br label %for.cond6, !dbg !69

for.cond6:                                        ; preds = %originalBBpart268, %for.body
  %57 = load i32, i32* @x
  %58 = load i32, i32* @y
  %59 = sub i32 %57, 1
  %60 = mul i32 %57, %59
  %61 = urem i32 %60, 2
  %62 = icmp eq i32 %61, 0
  %63 = icmp slt i32 %58, 10
  %64 = or i1 %62, %63
  br i1 %64, label %originalBB58, label %originalBB58alteredBB

originalBB58:                                     ; preds = %for.cond6, %originalBB58alteredBB
  %65 = load i32, i32* %j, align 4, !dbg !70
  %66 = load i32, i32* %hist_size, align 4, !dbg !72
  %cmp7 = icmp slt i32 %65, %66, !dbg !73
  %67 = load i32, i32* @x
  %68 = load i32, i32* @y
  %69 = sub i32 %67, 1
  %70 = mul i32 %67, %69
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %68, 10
  %74 = or i1 %72, %73
  br i1 %74, label %originalBBpart260, label %originalBB58alteredBB

originalBBpart260:                                ; preds = %originalBB58
  br i1 %cmp7, label %for.body9, label %for.end, !dbg !74

for.body9:                                        ; preds = %originalBBpart260
  %75 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !75
  %76 = load i32, i32* %j, align 4, !dbg !78
  %idxprom10 = sext i32 %76 to i64, !dbg !75
  %arrayidx11 = getelementptr inbounds %struct.Pair, %struct.Pair* %75, i64 %idxprom10, !dbg !75
  %value12 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11, i32 0, i32 0, !dbg !79
  %77 = load i32, i32* %value12, align 4, !dbg !79
  %78 = load i32, i32* %value, align 4, !dbg !80
  %cmp13 = icmp eq i32 %77, %78, !dbg !81
  br i1 %cmp13, label %if.then15, label %if.end18, !dbg !82

if.then15:                                        ; preds = %for.body9
  %79 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !83
  %80 = load i32, i32* %j, align 4, !dbg !85
  %idxprom16 = sext i32 %80 to i64, !dbg !83
  %arrayidx17 = getelementptr inbounds %struct.Pair, %struct.Pair* %79, i64 %idxprom16, !dbg !83
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17, i32 0, i32 1, !dbg !86
  %81 = load i32, i32* %count, align 4, !dbg !87
  %inc = add nsw i32 %81, 1, !dbg !87
  store i32 %inc, i32* %count, align 4, !dbg !87
  store i32 1, i32* %found, align 4, !dbg !88
  br label %for.end, !dbg !89

if.end18:                                         ; preds = %for.body9
  br label %for.inc, !dbg !90

for.inc:                                          ; preds = %if.end18
  %82 = load i32, i32* @x
  %83 = load i32, i32* @y
  %84 = sub i32 %82, 1
  %85 = mul i32 %82, %84
  %86 = urem i32 %85, 2
  %87 = icmp eq i32 %86, 0
  %88 = icmp slt i32 %83, 10
  %89 = or i1 %87, %88
  br i1 %89, label %originalBB62, label %originalBB62alteredBB

originalBB62:                                     ; preds = %for.inc, %originalBB62alteredBB
  %90 = load i32, i32* %j, align 4, !dbg !91
  %inc19 = add nsw i32 %90, 1, !dbg !91
  store i32 %inc19, i32* %j, align 4, !dbg !91
  %91 = load i32, i32* @x
  %92 = load i32, i32* @y
  %93 = sub i32 %91, 1
  %94 = mul i32 %91, %93
  %95 = urem i32 %94, 2
  %96 = icmp eq i32 %95, 0
  %97 = icmp slt i32 %92, 10
  %98 = or i1 %96, %97
  br i1 %98, label %originalBBpart268, label %originalBB62alteredBB

originalBBpart268:                                ; preds = %originalBB62
  br label %for.cond6, !dbg !92, !llvm.loop !93

for.end:                                          ; preds = %if.then15, %originalBBpart260
  %99 = load i32, i32* %found, align 4, !dbg !95
  %tobool20 = icmp ne i32 %99, 0, !dbg !95
  br i1 %tobool20, label %if.end29, label %if.then21, !dbg !97

if.then21:                                        ; preds = %for.end
  %100 = load i32, i32* %value, align 4, !dbg !98
  %101 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !100
  %102 = load i32, i32* %hist_size, align 4, !dbg !101
  %idxprom22 = sext i32 %102 to i64, !dbg !100
  %arrayidx23 = getelementptr inbounds %struct.Pair, %struct.Pair* %101, i64 %idxprom22, !dbg !100
  %value24 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23, i32 0, i32 0, !dbg !102
  store i32 %100, i32* %value24, align 4, !dbg !103
  %103 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !104
  %104 = load i32, i32* %hist_size, align 4, !dbg !105
  %idxprom25 = sext i32 %104 to i64, !dbg !104
  %arrayidx26 = getelementptr inbounds %struct.Pair, %struct.Pair* %103, i64 %idxprom25, !dbg !104
  %count27 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26, i32 0, i32 1, !dbg !106
  store i32 1, i32* %count27, align 4, !dbg !107
  %105 = load i32, i32* %hist_size, align 4, !dbg !108
  %inc28 = add nsw i32 %105, 1, !dbg !108
  store i32 %inc28, i32* %hist_size, align 4, !dbg !108
  br label %if.end29, !dbg !109

if.end29:                                         ; preds = %if.then21, %for.end
  br label %for.inc30, !dbg !110

for.inc30:                                        ; preds = %if.end29
  %106 = load i32, i32* %i, align 4, !dbg !111
  %inc31 = add nsw i32 %106, 1, !dbg !111
  store i32 %inc31, i32* %i, align 4, !dbg !111
  br label %for.cond, !dbg !112, !llvm.loop !113

for.end32:                                        ; preds = %originalBBpart256
  call void @llvm.dbg.declare(metadata i32* %duplicates, metadata !115, metadata !DIExpression()), !dbg !116
  store i32 0, i32* %duplicates, align 4, !dbg !116
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !117, metadata !DIExpression()), !dbg !119
  store i32 0, i32* %i33, align 4, !dbg !119
  br label %for.cond34, !dbg !120

for.cond34:                                       ; preds = %for.inc46, %for.end32
  %107 = load i32, i32* %i33, align 4, !dbg !121
  %108 = load i32, i32* %hist_size, align 4, !dbg !123
  %cmp35 = icmp slt i32 %107, %108, !dbg !124
  br i1 %cmp35, label %for.body37, label %for.end48, !dbg !125

for.body37:                                       ; preds = %for.cond34
  %109 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !126
  %110 = load i32, i32* %i33, align 4, !dbg !129
  %idxprom38 = sext i32 %110 to i64, !dbg !126
  %arrayidx39 = getelementptr inbounds %struct.Pair, %struct.Pair* %109, i64 %idxprom38, !dbg !126
  %count40 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx39, i32 0, i32 1, !dbg !130
  %111 = load i32, i32* %count40, align 4, !dbg !130
  %cmp41 = icmp sgt i32 %111, 1, !dbg !131
  br i1 %cmp41, label %if.then43, label %if.end45, !dbg !132

if.then43:                                        ; preds = %for.body37
  %112 = load i32, i32* %duplicates, align 4, !dbg !133
  %inc44 = add nsw i32 %112, 1, !dbg !133
  store i32 %inc44, i32* %duplicates, align 4, !dbg !133
  br label %if.end45, !dbg !135

if.end45:                                         ; preds = %if.then43, %for.body37
  br label %for.inc46, !dbg !136

for.inc46:                                        ; preds = %if.end45
  %113 = load i32, i32* %i33, align 4, !dbg !137
  %inc47 = add nsw i32 %113, 1, !dbg !137
  store i32 %inc47, i32* %i33, align 4, !dbg !137
  br label %for.cond34, !dbg !138, !llvm.loop !139

for.end48:                                        ; preds = %for.cond34
  %114 = load i32, i32* %duplicates, align 4, !dbg !141
  store i32 %114, i32* @result, align 4, !dbg !142
  %115 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !143
  %116 = bitcast %struct.Pair* %115 to i8*, !dbg !143
  call void @free(i8* %116), !dbg !144
  %call49 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !145
  store i32 0, i32* %retval, align 4, !dbg !146
  br label %return, !dbg !146

return:                                           ; preds = %for.end48, %if.then1, %originalBBpart252
  %117 = load i32, i32* %retval, align 4, !dbg !147
  ret i32 %117, !dbg !147

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %histalteredBB = alloca %struct.Pair*, align 8
  %hist_sizealteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  %foundalteredBB = alloca i32, align 4
  %jalteredBB = alloca i32, align 4
  %duplicatesalteredBB = alloca i32, align 4
  %i33alteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !148, metadata !DIExpression()), !dbg !25
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !160, metadata !DIExpression()), !dbg !27
  %118 = load i32, i32* %argc.addralteredBB, align 4, !dbg !28
  %cmpalteredBB = icmp sle i32 %118, 1, !dbg !30
  br label %originalBB

originalBB50alteredBB:                            ; preds = %originalBB50, %if.then
  store i32 1, i32* %retval, align 4, !dbg !32
  br label %originalBB50

originalBB54alteredBB:                            ; preds = %originalBB54, %for.cond
  %119 = load i32, i32* %i, align 4, !dbg !53
  %120 = load i32, i32* %argc.addr, align 4, !dbg !55
  %cmp3alteredBB = icmp slt i32 %119, %120, !dbg !56
  br label %originalBB54

originalBB58alteredBB:                            ; preds = %originalBB58, %for.cond6
  %121 = load i32, i32* %j, align 4, !dbg !70
  %122 = load i32, i32* %hist_size, align 4, !dbg !72
  %cmp7alteredBB = icmp slt i32 %121, %122, !dbg !73
  br label %originalBB58

originalBB62alteredBB:                            ; preds = %originalBB62, %for.inc
  %123 = load i32, i32* %j, align 4, !dbg !91
  %_ = sub i32 %123, 1
  %gen = mul i32 %_, 1
  %_63 = shl i32 %123, 1
  %_64 = sub i32 %123, 1
  %gen65 = mul i32 %_64, 1
  %_66 = shl i32 %123, 1
  %inc19alteredBB = add nsw i32 %123, 1, !dbg !91
  store i32 %inc19alteredBB, i32* %j, align 4, !dbg !91
  br label %originalBB62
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
!llvm.module.flags = !{!14, !15, !16}
!llvm.ident = !{!17}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_duplicates.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/count_duplicates.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !{!0}
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!11, !11, !21}
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!24 = !DILocalVariable(name: "argc", arg: 1, scope: !18, file: !8, line: 32, type: !11)
!25 = !DILocation(line: 32, column: 14, scope: !18)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !18, file: !8, line: 32, type: !21)
!27 = !DILocation(line: 32, column: 26, scope: !18)
!28 = !DILocation(line: 33, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !18, file: !8, line: 33, column: 9)
!30 = !DILocation(line: 33, column: 14, scope: !29)
!31 = !DILocation(line: 33, column: 9, scope: !18)
!32 = !DILocation(line: 34, column: 9, scope: !33)
!33 = distinct !DILexicalBlock(scope: !29, file: !8, line: 33, column: 20)
!34 = !DILocalVariable(name: "hist", scope: !18, file: !8, line: 38, type: !6)
!35 = !DILocation(line: 38, column: 18, scope: !18)
!36 = !DILocation(line: 38, column: 48, scope: !18)
!37 = !DILocation(line: 38, column: 53, scope: !18)
!38 = !DILocation(line: 38, column: 47, scope: !18)
!39 = !DILocation(line: 38, column: 58, scope: !18)
!40 = !DILocation(line: 38, column: 40, scope: !18)
!41 = !DILocation(line: 38, column: 25, scope: !18)
!42 = !DILocation(line: 39, column: 10, scope: !43)
!43 = distinct !DILexicalBlock(scope: !18, file: !8, line: 39, column: 9)
!44 = !DILocation(line: 39, column: 9, scope: !18)
!45 = !DILocation(line: 40, column: 9, scope: !46)
!46 = distinct !DILexicalBlock(scope: !43, file: !8, line: 39, column: 16)
!47 = !DILocalVariable(name: "hist_size", scope: !18, file: !8, line: 43, type: !11)
!48 = !DILocation(line: 43, column: 9, scope: !18)
!49 = !DILocalVariable(name: "i", scope: !50, file: !8, line: 45, type: !11)
!50 = distinct !DILexicalBlock(scope: !18, file: !8, line: 45, column: 5)
!51 = !DILocation(line: 45, column: 14, scope: !50)
!52 = !DILocation(line: 45, column: 10, scope: !50)
!53 = !DILocation(line: 45, column: 21, scope: !54)
!54 = distinct !DILexicalBlock(scope: !50, file: !8, line: 45, column: 5)
!55 = !DILocation(line: 45, column: 25, scope: !54)
!56 = !DILocation(line: 45, column: 23, scope: !54)
!57 = !DILocation(line: 45, column: 5, scope: !50)
!58 = !DILocalVariable(name: "value", scope: !59, file: !8, line: 46, type: !11)
!59 = distinct !DILexicalBlock(scope: !54, file: !8, line: 45, column: 36)
!60 = !DILocation(line: 46, column: 13, scope: !59)
!61 = !DILocation(line: 46, column: 26, scope: !59)
!62 = !DILocation(line: 46, column: 31, scope: !59)
!63 = !DILocation(line: 46, column: 21, scope: !59)
!64 = !DILocalVariable(name: "found", scope: !59, file: !8, line: 47, type: !11)
!65 = !DILocation(line: 47, column: 13, scope: !59)
!66 = !DILocalVariable(name: "j", scope: !67, file: !8, line: 48, type: !11)
!67 = distinct !DILexicalBlock(scope: !59, file: !8, line: 48, column: 9)
!68 = !DILocation(line: 48, column: 18, scope: !67)
!69 = !DILocation(line: 48, column: 14, scope: !67)
!70 = !DILocation(line: 48, column: 25, scope: !71)
!71 = distinct !DILexicalBlock(scope: !67, file: !8, line: 48, column: 9)
!72 = !DILocation(line: 48, column: 29, scope: !71)
!73 = !DILocation(line: 48, column: 27, scope: !71)
!74 = !DILocation(line: 48, column: 9, scope: !67)
!75 = !DILocation(line: 49, column: 17, scope: !76)
!76 = distinct !DILexicalBlock(scope: !77, file: !8, line: 49, column: 17)
!77 = distinct !DILexicalBlock(scope: !71, file: !8, line: 48, column: 45)
!78 = !DILocation(line: 49, column: 22, scope: !76)
!79 = !DILocation(line: 49, column: 25, scope: !76)
!80 = !DILocation(line: 49, column: 34, scope: !76)
!81 = !DILocation(line: 49, column: 31, scope: !76)
!82 = !DILocation(line: 49, column: 17, scope: !77)
!83 = !DILocation(line: 50, column: 17, scope: !84)
!84 = distinct !DILexicalBlock(scope: !76, file: !8, line: 49, column: 41)
!85 = !DILocation(line: 50, column: 22, scope: !84)
!86 = !DILocation(line: 50, column: 25, scope: !84)
!87 = !DILocation(line: 50, column: 30, scope: !84)
!88 = !DILocation(line: 51, column: 23, scope: !84)
!89 = !DILocation(line: 52, column: 17, scope: !84)
!90 = !DILocation(line: 54, column: 9, scope: !77)
!91 = !DILocation(line: 48, column: 40, scope: !71)
!92 = !DILocation(line: 48, column: 9, scope: !71)
!93 = distinct !{!93, !74, !94}
!94 = !DILocation(line: 54, column: 9, scope: !67)
!95 = !DILocation(line: 55, column: 14, scope: !96)
!96 = distinct !DILexicalBlock(scope: !59, file: !8, line: 55, column: 13)
!97 = !DILocation(line: 55, column: 13, scope: !59)
!98 = !DILocation(line: 56, column: 37, scope: !99)
!99 = distinct !DILexicalBlock(scope: !96, file: !8, line: 55, column: 21)
!100 = !DILocation(line: 56, column: 13, scope: !99)
!101 = !DILocation(line: 56, column: 18, scope: !99)
!102 = !DILocation(line: 56, column: 29, scope: !99)
!103 = !DILocation(line: 56, column: 35, scope: !99)
!104 = !DILocation(line: 57, column: 13, scope: !99)
!105 = !DILocation(line: 57, column: 18, scope: !99)
!106 = !DILocation(line: 57, column: 29, scope: !99)
!107 = !DILocation(line: 57, column: 35, scope: !99)
!108 = !DILocation(line: 58, column: 22, scope: !99)
!109 = !DILocation(line: 59, column: 9, scope: !99)
!110 = !DILocation(line: 60, column: 5, scope: !59)
!111 = !DILocation(line: 45, column: 31, scope: !54)
!112 = !DILocation(line: 45, column: 5, scope: !54)
!113 = distinct !{!113, !57, !114}
!114 = !DILocation(line: 60, column: 5, scope: !50)
!115 = !DILocalVariable(name: "duplicates", scope: !18, file: !8, line: 63, type: !11)
!116 = !DILocation(line: 63, column: 9, scope: !18)
!117 = !DILocalVariable(name: "i", scope: !118, file: !8, line: 64, type: !11)
!118 = distinct !DILexicalBlock(scope: !18, file: !8, line: 64, column: 5)
!119 = !DILocation(line: 64, column: 14, scope: !118)
!120 = !DILocation(line: 64, column: 10, scope: !118)
!121 = !DILocation(line: 64, column: 21, scope: !122)
!122 = distinct !DILexicalBlock(scope: !118, file: !8, line: 64, column: 5)
!123 = !DILocation(line: 64, column: 25, scope: !122)
!124 = !DILocation(line: 64, column: 23, scope: !122)
!125 = !DILocation(line: 64, column: 5, scope: !118)
!126 = !DILocation(line: 65, column: 13, scope: !127)
!127 = distinct !DILexicalBlock(scope: !128, file: !8, line: 65, column: 13)
!128 = distinct !DILexicalBlock(scope: !122, file: !8, line: 64, column: 41)
!129 = !DILocation(line: 65, column: 18, scope: !127)
!130 = !DILocation(line: 65, column: 21, scope: !127)
!131 = !DILocation(line: 65, column: 27, scope: !127)
!132 = !DILocation(line: 65, column: 13, scope: !128)
!133 = !DILocation(line: 66, column: 23, scope: !134)
!134 = distinct !DILexicalBlock(scope: !127, file: !8, line: 65, column: 32)
!135 = !DILocation(line: 67, column: 9, scope: !134)
!136 = !DILocation(line: 68, column: 5, scope: !128)
!137 = !DILocation(line: 64, column: 36, scope: !122)
!138 = !DILocation(line: 64, column: 5, scope: !122)
!139 = distinct !{!139, !125, !140}
!140 = !DILocation(line: 68, column: 5, scope: !118)
!141 = !DILocation(line: 70, column: 14, scope: !18)
!142 = !DILocation(line: 70, column: 12, scope: !18)
!143 = !DILocation(line: 72, column: 10, scope: !18)
!144 = !DILocation(line: 72, column: 5, scope: !18)
!145 = !DILocation(line: 74, column: 5, scope: !18)
!146 = !DILocation(line: 76, column: 5, scope: !18)
!147 = !DILocation(line: 77, column: 1, scope: !18)
!148 = !DILocalVariable(name: "argc", arg: 1, scope: !149, file: !8, line: 32, type: !11)
!149 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !150, retainedNodes: !4)
!150 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !151, globals: !157, splitDebugInlining: false, nameTableKind: None)
!151 = !{!152}
!152 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !153, size: 64)
!153 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !154)
!154 = !{!155, !156}
!155 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !153, file: !8, line: 28, baseType: !11, size: 32)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !153, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!157 = !{!158}
!158 = !DIGlobalVariableExpression(var: !159, expr: !DIExpression())
!159 = distinct !DIGlobalVariable(name: "result", scope: !150, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!160 = !DILocalVariable(name: "argv", arg: 2, scope: !149, file: !8, line: 32, type: !21)

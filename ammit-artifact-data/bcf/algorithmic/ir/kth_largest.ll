; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_largest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_largest.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0
@x.3 = common global i32 0
@y.4 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !14 {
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
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %tmp = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !21, metadata !DIExpression()), !dbg !22
  %8 = load i32*, i32** %a.addr, align 8, !dbg !23
  %9 = load i32, i32* %8, align 4, !dbg !24
  store i32 %9, i32* %tmp, align 4, !dbg !22
  %10 = load i32*, i32** %b.addr, align 8, !dbg !25
  %11 = load i32, i32* %10, align 4, !dbg !26
  %12 = load i32*, i32** %a.addr, align 8, !dbg !27
  store i32 %11, i32* %12, align 4, !dbg !28
  %13 = load i32, i32* %tmp, align 4, !dbg !29
  %14 = load i32*, i32** %b.addr, align 8, !dbg !30
  store i32 %13, i32* %14, align 4, !dbg !31
  %15 = load i32, i32* @x
  %16 = load i32, i32* @y
  %17 = sub i32 %15, 1
  %18 = mul i32 %15, %17
  %19 = urem i32 %18, 2
  %20 = icmp eq i32 %19, 0
  %21 = icmp slt i32 %16, 10
  %22 = or i1 %20, %21
  br i1 %22, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  ret void, !dbg !32

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %a.addralteredBB = alloca i32*, align 8
  %b.addralteredBB = alloca i32*, align 8
  %tmpalteredBB = alloca i32, align 4
  store i32* %a, i32** %a.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addralteredBB, metadata !33, metadata !DIExpression()), !dbg !18
  store i32* %b, i32** %b.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addralteredBB, metadata !39, metadata !DIExpression()), !dbg !20
  call void @llvm.dbg.declare(metadata i32* %tmpalteredBB, metadata !40, metadata !DIExpression()), !dbg !22
  %23 = load i32*, i32** %a.addralteredBB, align 8, !dbg !23
  %24 = load i32, i32* %23, align 4, !dbg !24
  store i32 %24, i32* %tmpalteredBB, align 4, !dbg !22
  %25 = load i32*, i32** %b.addralteredBB, align 8, !dbg !25
  %26 = load i32, i32* %25, align 4, !dbg !26
  %27 = load i32*, i32** %a.addralteredBB, align 8, !dbg !27
  store i32 %26, i32* %27, align 4, !dbg !28
  %28 = load i32, i32* %tmpalteredBB, align 4, !dbg !29
  %29 = load i32*, i32** %b.addralteredBB, align 8, !dbg !30
  store i32 %28, i32* %29, align 4, !dbg !31
  br label %originalBB
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @bubble_sort_desc(i32* %arr, i32 %n) #0 !dbg !41 {
entry:
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !44, metadata !DIExpression()), !dbg !45
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !46, metadata !DIExpression()), !dbg !47
  call void @llvm.dbg.declare(metadata i32* %i, metadata !48, metadata !DIExpression()), !dbg !50
  store i32 0, i32* %i, align 4, !dbg !50
  br label %for.cond, !dbg !51

for.cond:                                         ; preds = %for.inc14, %entry
  %0 = load i32, i32* %i, align 4, !dbg !52
  %1 = load i32, i32* %n.addr, align 4, !dbg !54
  %sub = sub nsw i32 %1, 1, !dbg !55
  %cmp = icmp slt i32 %0, %sub, !dbg !56
  br i1 %cmp, label %for.body, label %for.end16, !dbg !57

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %j, metadata !58, metadata !DIExpression()), !dbg !61
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
  %4 = sub i32 %2, 1
  %5 = mul i32 %2, %4
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  %8 = icmp slt i32 %3, 10
  %9 = or i1 %7, %8
  br i1 %9, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.body, %originalBBalteredBB
  store i32 0, i32* %j, align 4, !dbg !61
  %10 = load i32, i32* @x.1
  %11 = load i32, i32* @y.2
  %12 = sub i32 %10, 1
  %13 = mul i32 %10, %12
  %14 = urem i32 %13, 2
  %15 = icmp eq i32 %14, 0
  %16 = icmp slt i32 %11, 10
  %17 = or i1 %15, %16
  br i1 %17, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %for.cond1, !dbg !62

for.cond1:                                        ; preds = %for.inc, %originalBBpart2
  %18 = load i32, i32* %j, align 4, !dbg !63
  %19 = load i32, i32* %n.addr, align 4, !dbg !65
  %20 = load i32, i32* %i, align 4, !dbg !66
  %sub2 = sub nsw i32 %19, %20, !dbg !67
  %sub3 = sub nsw i32 %sub2, 1, !dbg !68
  %cmp4 = icmp slt i32 %18, %sub3, !dbg !69
  br i1 %cmp4, label %for.body5, label %for.end, !dbg !70

for.body5:                                        ; preds = %for.cond1
  %21 = load i32*, i32** %arr.addr, align 8, !dbg !71
  %22 = load i32, i32* %j, align 4, !dbg !74
  %idxprom = sext i32 %22 to i64, !dbg !71
  %arrayidx = getelementptr inbounds i32, i32* %21, i64 %idxprom, !dbg !71
  %23 = load i32, i32* %arrayidx, align 4, !dbg !71
  %24 = load i32*, i32** %arr.addr, align 8, !dbg !75
  %25 = load i32, i32* %j, align 4, !dbg !76
  %add = add nsw i32 %25, 1, !dbg !77
  %idxprom6 = sext i32 %add to i64, !dbg !75
  %arrayidx7 = getelementptr inbounds i32, i32* %24, i64 %idxprom6, !dbg !75
  %26 = load i32, i32* %arrayidx7, align 4, !dbg !75
  %cmp8 = icmp slt i32 %23, %26, !dbg !78
  br i1 %cmp8, label %if.then, label %if.end, !dbg !79

if.then:                                          ; preds = %for.body5
  %27 = load i32*, i32** %arr.addr, align 8, !dbg !80
  %28 = load i32, i32* %j, align 4, !dbg !82
  %idxprom9 = sext i32 %28 to i64, !dbg !80
  %arrayidx10 = getelementptr inbounds i32, i32* %27, i64 %idxprom9, !dbg !80
  %29 = load i32*, i32** %arr.addr, align 8, !dbg !83
  %30 = load i32, i32* %j, align 4, !dbg !84
  %add11 = add nsw i32 %30, 1, !dbg !85
  %idxprom12 = sext i32 %add11 to i64, !dbg !83
  %arrayidx13 = getelementptr inbounds i32, i32* %29, i64 %idxprom12, !dbg !83
  call void @swap(i32* %arrayidx10, i32* %arrayidx13), !dbg !86
  br label %if.end, !dbg !87

if.end:                                           ; preds = %if.then, %for.body5
  %31 = load i32, i32* @x.1
  %32 = load i32, i32* @y.2
  %33 = sub i32 %31, 1
  %34 = mul i32 %31, %33
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %32, 10
  %38 = or i1 %36, %37
  br i1 %38, label %originalBB17, label %originalBB17alteredBB

originalBB17:                                     ; preds = %if.end, %originalBB17alteredBB
  %39 = load i32, i32* @x.1
  %40 = load i32, i32* @y.2
  %41 = sub i32 %39, 1
  %42 = mul i32 %39, %41
  %43 = urem i32 %42, 2
  %44 = icmp eq i32 %43, 0
  %45 = icmp slt i32 %40, 10
  %46 = or i1 %44, %45
  br i1 %46, label %originalBBpart219, label %originalBB17alteredBB

originalBBpart219:                                ; preds = %originalBB17
  br label %for.inc, !dbg !88

for.inc:                                          ; preds = %originalBBpart219
  %47 = load i32, i32* %j, align 4, !dbg !89
  %inc = add nsw i32 %47, 1, !dbg !89
  store i32 %inc, i32* %j, align 4, !dbg !89
  br label %for.cond1, !dbg !90, !llvm.loop !91

for.end:                                          ; preds = %for.cond1
  br label %for.inc14, !dbg !93

for.inc14:                                        ; preds = %for.end
  %48 = load i32, i32* %i, align 4, !dbg !94
  %inc15 = add nsw i32 %48, 1, !dbg !94
  store i32 %inc15, i32* %i, align 4, !dbg !94
  br label %for.cond, !dbg !95, !llvm.loop !96

for.end16:                                        ; preds = %for.cond
  ret void, !dbg !98

originalBBalteredBB:                              ; preds = %originalBB, %for.body
  store i32 0, i32* %j, align 4, !dbg !61
  br label %originalBB

originalBB17alteredBB:                            ; preds = %originalBB17, %if.end
  br label %originalBB17
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !99 {
entry:
  %0 = load i32, i32* @x.3
  %1 = load i32, i32* @y.4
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
  %k = alloca i32, align 4
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %kth = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !105, metadata !DIExpression()), !dbg !106
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !107, metadata !DIExpression()), !dbg !108
  %8 = load i32, i32* %argc.addr, align 4, !dbg !109
  %cmp = icmp sle i32 %8, 2, !dbg !111
  %9 = load i32, i32* @x.3
  %10 = load i32, i32* @y.4
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp, label %if.then, label %if.end, !dbg !112

if.then:                                          ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !113
  br label %return, !dbg !113

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %k, metadata !115, metadata !DIExpression()), !dbg !116
  %17 = load i8**, i8*** %argv.addr, align 8, !dbg !117
  %arrayidx = getelementptr inbounds i8*, i8** %17, i64 1, !dbg !117
  %18 = load i8*, i8** %arrayidx, align 8, !dbg !117
  %call = call i32 @atoi(i8* %18), !dbg !118
  store i32 %call, i32* %k, align 4, !dbg !116
  call void @llvm.dbg.declare(metadata i32* %n, metadata !119, metadata !DIExpression()), !dbg !120
  %19 = load i32, i32* %argc.addr, align 4, !dbg !121
  %sub = sub nsw i32 %19, 2, !dbg !122
  store i32 %sub, i32* %n, align 4, !dbg !120
  %20 = load i32, i32* %k, align 4, !dbg !123
  %cmp1 = icmp slt i32 %20, 1, !dbg !125
  br i1 %cmp1, label %if.then3, label %lor.lhs.false, !dbg !126

lor.lhs.false:                                    ; preds = %if.end
  %21 = load i32, i32* %k, align 4, !dbg !127
  %22 = load i32, i32* %n, align 4, !dbg !128
  %cmp2 = icmp sgt i32 %21, %22, !dbg !129
  br i1 %cmp2, label %if.then3, label %if.end4, !dbg !130

if.then3:                                         ; preds = %lor.lhs.false, %if.end
  store i32 1, i32* %retval, align 4, !dbg !131
  br label %return, !dbg !131

if.end4:                                          ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !133, metadata !DIExpression()), !dbg !134
  %23 = load i32, i32* %n, align 4, !dbg !135
  %conv = sext i32 %23 to i64, !dbg !135
  %mul = mul i64 %conv, 4, !dbg !136
  %call5 = call i8* @malloc(i64 %mul), !dbg !137
  %24 = bitcast i8* %call5 to i32*, !dbg !138
  store i32* %24, i32** %arr, align 8, !dbg !134
  %25 = load i32*, i32** %arr, align 8, !dbg !139
  %tobool = icmp ne i32* %25, null, !dbg !139
  br i1 %tobool, label %if.end7, label %if.then6, !dbg !141

if.then6:                                         ; preds = %if.end4
  store i32 1, i32* %retval, align 4, !dbg !142
  br label %return, !dbg !142

if.end7:                                          ; preds = %if.end4
  call void @llvm.dbg.declare(metadata i32* %i, metadata !144, metadata !DIExpression()), !dbg !146
  store i32 0, i32* %i, align 4, !dbg !146
  br label %for.cond, !dbg !147

for.cond:                                         ; preds = %for.inc, %if.end7
  %26 = load i32, i32* %i, align 4, !dbg !148
  %27 = load i32, i32* %n, align 4, !dbg !150
  %cmp8 = icmp slt i32 %26, %27, !dbg !151
  br i1 %cmp8, label %for.body, label %for.end, !dbg !152

for.body:                                         ; preds = %for.cond
  %28 = load i8**, i8*** %argv.addr, align 8, !dbg !153
  %29 = load i32, i32* %i, align 4, !dbg !155
  %add = add nsw i32 %29, 2, !dbg !156
  %idxprom = sext i32 %add to i64, !dbg !153
  %arrayidx10 = getelementptr inbounds i8*, i8** %28, i64 %idxprom, !dbg !153
  %30 = load i8*, i8** %arrayidx10, align 8, !dbg !153
  %call11 = call i32 @atoi(i8* %30), !dbg !157
  %31 = load i32*, i32** %arr, align 8, !dbg !158
  %32 = load i32, i32* %i, align 4, !dbg !159
  %idxprom12 = sext i32 %32 to i64, !dbg !158
  %arrayidx13 = getelementptr inbounds i32, i32* %31, i64 %idxprom12, !dbg !158
  store i32 %call11, i32* %arrayidx13, align 4, !dbg !160
  br label %for.inc, !dbg !161

for.inc:                                          ; preds = %for.body
  %33 = load i32, i32* %i, align 4, !dbg !162
  %inc = add nsw i32 %33, 1, !dbg !162
  store i32 %inc, i32* %i, align 4, !dbg !162
  br label %for.cond, !dbg !163, !llvm.loop !164

for.end:                                          ; preds = %for.cond
  %34 = load i32*, i32** %arr, align 8, !dbg !166
  %35 = load i32, i32* %n, align 4, !dbg !167
  call void @bubble_sort_desc(i32* %34, i32 %35), !dbg !168
  call void @llvm.dbg.declare(metadata i32* %kth, metadata !169, metadata !DIExpression()), !dbg !170
  %36 = load i32*, i32** %arr, align 8, !dbg !171
  %37 = load i32, i32* %k, align 4, !dbg !172
  %sub14 = sub nsw i32 %37, 1, !dbg !173
  %idxprom15 = sext i32 %sub14 to i64, !dbg !171
  %arrayidx16 = getelementptr inbounds i32, i32* %36, i64 %idxprom15, !dbg !171
  %38 = load i32, i32* %arrayidx16, align 4, !dbg !171
  store i32 %38, i32* %kth, align 4, !dbg !170
  %39 = load i32, i32* %kth, align 4, !dbg !174
  store i32 %39, i32* @result, align 4, !dbg !175
  %40 = load i32*, i32** %arr, align 8, !dbg !176
  %41 = bitcast i32* %40 to i8*, !dbg !176
  call void @free(i8* %41), !dbg !177
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !178
  store i32 0, i32* %retval, align 4, !dbg !179
  br label %return, !dbg !179

return:                                           ; preds = %for.end, %if.then6, %if.then3, %if.then
  %42 = load i32, i32* %retval, align 4, !dbg !180
  ret i32 %42, !dbg !180

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %kalteredBB = alloca i32, align 4
  %nalteredBB = alloca i32, align 4
  %arralteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  %kthalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !181, metadata !DIExpression()), !dbg !106
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !187, metadata !DIExpression()), !dbg !108
  %43 = load i32, i32* %argc.addralteredBB, align 4, !dbg !109
  %cmpalteredBB = icmp sle i32 %43, 2, !dbg !111
  br label %originalBB
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i8* @malloc(i64) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/kth_largest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/kth_largest.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !6, !6}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 24, type: !6)
!18 = !DILocation(line: 24, column: 16, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 24, type: !6)
!20 = !DILocation(line: 24, column: 24, scope: !14)
!21 = !DILocalVariable(name: "tmp", scope: !14, file: !9, line: 25, type: !7)
!22 = !DILocation(line: 25, column: 9, scope: !14)
!23 = !DILocation(line: 25, column: 16, scope: !14)
!24 = !DILocation(line: 25, column: 15, scope: !14)
!25 = !DILocation(line: 26, column: 11, scope: !14)
!26 = !DILocation(line: 26, column: 10, scope: !14)
!27 = !DILocation(line: 26, column: 6, scope: !14)
!28 = !DILocation(line: 26, column: 8, scope: !14)
!29 = !DILocation(line: 27, column: 10, scope: !14)
!30 = !DILocation(line: 27, column: 6, scope: !14)
!31 = !DILocation(line: 27, column: 8, scope: !14)
!32 = !DILocation(line: 28, column: 1, scope: !14)
!33 = !DILocalVariable(name: "a", arg: 1, scope: !34, file: !9, line: 24, type: !6)
!34 = distinct !DISubprogram(name: "swap", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !35, retainedNodes: !4)
!35 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !36, splitDebugInlining: false, nameTableKind: None)
!36 = !{!37}
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "result", scope: !35, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!39 = !DILocalVariable(name: "b", arg: 2, scope: !34, file: !9, line: 24, type: !6)
!40 = !DILocalVariable(name: "tmp", scope: !34, file: !9, line: 25, type: !7)
!41 = distinct !DISubprogram(name: "bubble_sort_desc", scope: !9, file: !9, line: 30, type: !42, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!42 = !DISubroutineType(types: !43)
!43 = !{null, !6, !7}
!44 = !DILocalVariable(name: "arr", arg: 1, scope: !41, file: !9, line: 30, type: !6)
!45 = !DILocation(line: 30, column: 27, scope: !41)
!46 = !DILocalVariable(name: "n", arg: 2, scope: !41, file: !9, line: 30, type: !7)
!47 = !DILocation(line: 30, column: 38, scope: !41)
!48 = !DILocalVariable(name: "i", scope: !49, file: !9, line: 31, type: !7)
!49 = distinct !DILexicalBlock(scope: !41, file: !9, line: 31, column: 5)
!50 = !DILocation(line: 31, column: 14, scope: !49)
!51 = !DILocation(line: 31, column: 10, scope: !49)
!52 = !DILocation(line: 31, column: 21, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !9, line: 31, column: 5)
!54 = !DILocation(line: 31, column: 25, scope: !53)
!55 = !DILocation(line: 31, column: 27, scope: !53)
!56 = !DILocation(line: 31, column: 23, scope: !53)
!57 = !DILocation(line: 31, column: 5, scope: !49)
!58 = !DILocalVariable(name: "j", scope: !59, file: !9, line: 32, type: !7)
!59 = distinct !DILexicalBlock(scope: !60, file: !9, line: 32, column: 9)
!60 = distinct !DILexicalBlock(scope: !53, file: !9, line: 31, column: 37)
!61 = !DILocation(line: 32, column: 18, scope: !59)
!62 = !DILocation(line: 32, column: 14, scope: !59)
!63 = !DILocation(line: 32, column: 25, scope: !64)
!64 = distinct !DILexicalBlock(scope: !59, file: !9, line: 32, column: 9)
!65 = !DILocation(line: 32, column: 29, scope: !64)
!66 = !DILocation(line: 32, column: 33, scope: !64)
!67 = !DILocation(line: 32, column: 31, scope: !64)
!68 = !DILocation(line: 32, column: 35, scope: !64)
!69 = !DILocation(line: 32, column: 27, scope: !64)
!70 = !DILocation(line: 32, column: 9, scope: !59)
!71 = !DILocation(line: 33, column: 17, scope: !72)
!72 = distinct !DILexicalBlock(scope: !73, file: !9, line: 33, column: 17)
!73 = distinct !DILexicalBlock(scope: !64, file: !9, line: 32, column: 45)
!74 = !DILocation(line: 33, column: 21, scope: !72)
!75 = !DILocation(line: 33, column: 26, scope: !72)
!76 = !DILocation(line: 33, column: 30, scope: !72)
!77 = !DILocation(line: 33, column: 32, scope: !72)
!78 = !DILocation(line: 33, column: 24, scope: !72)
!79 = !DILocation(line: 33, column: 17, scope: !73)
!80 = !DILocation(line: 34, column: 23, scope: !81)
!81 = distinct !DILexicalBlock(scope: !72, file: !9, line: 33, column: 38)
!82 = !DILocation(line: 34, column: 27, scope: !81)
!83 = !DILocation(line: 34, column: 32, scope: !81)
!84 = !DILocation(line: 34, column: 36, scope: !81)
!85 = !DILocation(line: 34, column: 38, scope: !81)
!86 = !DILocation(line: 34, column: 17, scope: !81)
!87 = !DILocation(line: 35, column: 13, scope: !81)
!88 = !DILocation(line: 36, column: 9, scope: !73)
!89 = !DILocation(line: 32, column: 40, scope: !64)
!90 = !DILocation(line: 32, column: 9, scope: !64)
!91 = distinct !{!91, !70, !92}
!92 = !DILocation(line: 36, column: 9, scope: !59)
!93 = !DILocation(line: 37, column: 5, scope: !60)
!94 = !DILocation(line: 31, column: 32, scope: !53)
!95 = !DILocation(line: 31, column: 5, scope: !53)
!96 = distinct !{!96, !57, !97}
!97 = !DILocation(line: 37, column: 5, scope: !49)
!98 = !DILocation(line: 38, column: 1, scope: !41)
!99 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 40, type: !100, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!100 = !DISubroutineType(types: !101)
!101 = !{!7, !7, !102}
!102 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 64)
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 64)
!104 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!105 = !DILocalVariable(name: "argc", arg: 1, scope: !99, file: !9, line: 40, type: !7)
!106 = !DILocation(line: 40, column: 14, scope: !99)
!107 = !DILocalVariable(name: "argv", arg: 2, scope: !99, file: !9, line: 40, type: !102)
!108 = !DILocation(line: 40, column: 26, scope: !99)
!109 = !DILocation(line: 41, column: 9, scope: !110)
!110 = distinct !DILexicalBlock(scope: !99, file: !9, line: 41, column: 9)
!111 = !DILocation(line: 41, column: 14, scope: !110)
!112 = !DILocation(line: 41, column: 9, scope: !99)
!113 = !DILocation(line: 42, column: 9, scope: !114)
!114 = distinct !DILexicalBlock(scope: !110, file: !9, line: 41, column: 20)
!115 = !DILocalVariable(name: "k", scope: !99, file: !9, line: 45, type: !7)
!116 = !DILocation(line: 45, column: 9, scope: !99)
!117 = !DILocation(line: 45, column: 18, scope: !99)
!118 = !DILocation(line: 45, column: 13, scope: !99)
!119 = !DILocalVariable(name: "n", scope: !99, file: !9, line: 46, type: !7)
!120 = !DILocation(line: 46, column: 9, scope: !99)
!121 = !DILocation(line: 46, column: 13, scope: !99)
!122 = !DILocation(line: 46, column: 18, scope: !99)
!123 = !DILocation(line: 48, column: 9, scope: !124)
!124 = distinct !DILexicalBlock(scope: !99, file: !9, line: 48, column: 9)
!125 = !DILocation(line: 48, column: 11, scope: !124)
!126 = !DILocation(line: 48, column: 15, scope: !124)
!127 = !DILocation(line: 48, column: 18, scope: !124)
!128 = !DILocation(line: 48, column: 22, scope: !124)
!129 = !DILocation(line: 48, column: 20, scope: !124)
!130 = !DILocation(line: 48, column: 9, scope: !99)
!131 = !DILocation(line: 49, column: 9, scope: !132)
!132 = distinct !DILexicalBlock(scope: !124, file: !9, line: 48, column: 25)
!133 = !DILocalVariable(name: "arr", scope: !99, file: !9, line: 52, type: !6)
!134 = !DILocation(line: 52, column: 10, scope: !99)
!135 = !DILocation(line: 52, column: 30, scope: !99)
!136 = !DILocation(line: 52, column: 32, scope: !99)
!137 = !DILocation(line: 52, column: 23, scope: !99)
!138 = !DILocation(line: 52, column: 16, scope: !99)
!139 = !DILocation(line: 53, column: 10, scope: !140)
!140 = distinct !DILexicalBlock(scope: !99, file: !9, line: 53, column: 9)
!141 = !DILocation(line: 53, column: 9, scope: !99)
!142 = !DILocation(line: 54, column: 9, scope: !143)
!143 = distinct !DILexicalBlock(scope: !140, file: !9, line: 53, column: 15)
!144 = !DILocalVariable(name: "i", scope: !145, file: !9, line: 57, type: !7)
!145 = distinct !DILexicalBlock(scope: !99, file: !9, line: 57, column: 5)
!146 = !DILocation(line: 57, column: 14, scope: !145)
!147 = !DILocation(line: 57, column: 10, scope: !145)
!148 = !DILocation(line: 57, column: 21, scope: !149)
!149 = distinct !DILexicalBlock(scope: !145, file: !9, line: 57, column: 5)
!150 = !DILocation(line: 57, column: 25, scope: !149)
!151 = !DILocation(line: 57, column: 23, scope: !149)
!152 = !DILocation(line: 57, column: 5, scope: !145)
!153 = !DILocation(line: 58, column: 23, scope: !154)
!154 = distinct !DILexicalBlock(scope: !149, file: !9, line: 57, column: 33)
!155 = !DILocation(line: 58, column: 28, scope: !154)
!156 = !DILocation(line: 58, column: 30, scope: !154)
!157 = !DILocation(line: 58, column: 18, scope: !154)
!158 = !DILocation(line: 58, column: 9, scope: !154)
!159 = !DILocation(line: 58, column: 13, scope: !154)
!160 = !DILocation(line: 58, column: 16, scope: !154)
!161 = !DILocation(line: 59, column: 5, scope: !154)
!162 = !DILocation(line: 57, column: 28, scope: !149)
!163 = !DILocation(line: 57, column: 5, scope: !149)
!164 = distinct !{!164, !152, !165}
!165 = !DILocation(line: 59, column: 5, scope: !145)
!166 = !DILocation(line: 61, column: 22, scope: !99)
!167 = !DILocation(line: 61, column: 27, scope: !99)
!168 = !DILocation(line: 61, column: 5, scope: !99)
!169 = !DILocalVariable(name: "kth", scope: !99, file: !9, line: 63, type: !7)
!170 = !DILocation(line: 63, column: 9, scope: !99)
!171 = !DILocation(line: 63, column: 15, scope: !99)
!172 = !DILocation(line: 63, column: 19, scope: !99)
!173 = !DILocation(line: 63, column: 21, scope: !99)
!174 = !DILocation(line: 65, column: 14, scope: !99)
!175 = !DILocation(line: 65, column: 12, scope: !99)
!176 = !DILocation(line: 67, column: 10, scope: !99)
!177 = !DILocation(line: 67, column: 5, scope: !99)
!178 = !DILocation(line: 69, column: 5, scope: !99)
!179 = !DILocation(line: 70, column: 5, scope: !99)
!180 = !DILocation(line: 71, column: 1, scope: !99)
!181 = !DILocalVariable(name: "argc", arg: 1, scope: !182, file: !9, line: 40, type: !7)
!182 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 40, type: !100, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !183, retainedNodes: !4)
!183 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !184, splitDebugInlining: false, nameTableKind: None)
!184 = !{!185}
!185 = !DIGlobalVariableExpression(var: !186, expr: !DIExpression())
!186 = distinct !DIGlobalVariable(name: "result", scope: !183, file: !9, line: 17, type: !7, isLocal: false, isDefinition: true)
!187 = !DILocalVariable(name: "argv", arg: 2, scope: !182, file: !9, line: 40, type: !102)

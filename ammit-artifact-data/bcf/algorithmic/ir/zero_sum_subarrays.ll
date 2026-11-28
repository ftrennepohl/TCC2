; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32, %struct.Pair* }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0
@x.3 = common global i32 0
@y.4 = common global i32 0
@x.5 = common global i32 0
@y.6 = common global i32 0
@x.7 = common global i32 0
@y.8 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @hash(i32 %x, i32 %size) #0 !dbg !20 {
entry:
  %x.addr = alloca i32, align 4
  %size.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %x.addr, metadata !23, metadata !DIExpression()), !dbg !24
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !25, metadata !DIExpression()), !dbg !26
  %0 = load i32, i32* %x.addr, align 4, !dbg !27
  %cmp = icmp slt i32 %0, 0, !dbg !29
  br i1 %cmp, label %if.then, label %if.end, !dbg !30

if.then:                                          ; preds = %entry
  %1 = load i32, i32* %x.addr, align 4, !dbg !31
  %sub = sub nsw i32 0, %1, !dbg !32
  %mul = mul nsw i32 %sub, 31, !dbg !33
  store i32 %mul, i32* %x.addr, align 4, !dbg !34
  br label %if.end, !dbg !35

if.end:                                           ; preds = %if.then, %entry
  %2 = load i32, i32* %x.addr, align 4, !dbg !36
  %3 = load i32, i32* %size.addr, align 4, !dbg !37
  %rem = srem i32 %2, %3, !dbg !38
  ret i32 %rem, !dbg !39
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @insert(%struct.Pair** %table, i32 %size, i32 %sum) #0 !dbg !40 {
entry:
  %table.addr = alloca %struct.Pair**, align 8
  %size.addr = alloca i32, align 4
  %sum.addr = alloca i32, align 4
  %h = alloca i32, align 4
  %node = alloca %struct.Pair*, align 8
  %new_node = alloca %struct.Pair*, align 8
  store %struct.Pair** %table, %struct.Pair*** %table.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table.addr, metadata !43, metadata !DIExpression()), !dbg !44
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !45, metadata !DIExpression()), !dbg !46
  store i32 %sum, i32* %sum.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %sum.addr, metadata !47, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.declare(metadata i32* %h, metadata !49, metadata !DIExpression()), !dbg !50
  %0 = load i32, i32* %sum.addr, align 4, !dbg !51
  %1 = load i32, i32* %size.addr, align 4, !dbg !52
  %call = call i32 @hash(i32 %0, i32 %1), !dbg !53
  store i32 %call, i32* %h, align 4, !dbg !50
  call void @llvm.dbg.declare(metadata %struct.Pair** %node, metadata !54, metadata !DIExpression()), !dbg !55
  %2 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !56
  %3 = load i32, i32* %h, align 4, !dbg !57
  %idxprom = sext i32 %3 to i64, !dbg !56
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %2, i64 %idxprom, !dbg !56
  %4 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !56
  store %struct.Pair* %4, %struct.Pair** %node, align 8, !dbg !55
  br label %while.cond, !dbg !58

while.cond:                                       ; preds = %if.end, %entry
  %5 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !59
  %tobool = icmp ne %struct.Pair* %5, null, !dbg !58
  br i1 %tobool, label %while.body, label %while.end, !dbg !58

while.body:                                       ; preds = %while.cond
  %6 = load i32, i32* @x.1
  %7 = load i32, i32* @y.2
  %8 = sub i32 %6, 1
  %9 = mul i32 %6, %8
  %10 = urem i32 %9, 2
  %11 = icmp eq i32 %10, 0
  %12 = icmp slt i32 %7, 10
  %13 = or i1 %11, %12
  br i1 %13, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %while.body, %originalBBalteredBB
  %14 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !60
  %sum1 = getelementptr inbounds %struct.Pair, %struct.Pair* %14, i32 0, i32 0, !dbg !63
  %15 = load i32, i32* %sum1, align 8, !dbg !63
  %16 = load i32, i32* %sum.addr, align 4, !dbg !64
  %cmp = icmp eq i32 %15, %16, !dbg !65
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp, label %if.then, label %if.end, !dbg !66

if.then:                                          ; preds = %originalBBpart2
  %25 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !67
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %25, i32 0, i32 1, !dbg !69
  %26 = load i32, i32* %count, align 4, !dbg !70
  %inc = add nsw i32 %26, 1, !dbg !70
  store i32 %inc, i32* %count, align 4, !dbg !70
  br label %return, !dbg !71

if.end:                                           ; preds = %originalBBpart2
  %27 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !72
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %27, i32 0, i32 2, !dbg !73
  %28 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !73
  store %struct.Pair* %28, %struct.Pair** %node, align 8, !dbg !74
  br label %while.cond, !dbg !58, !llvm.loop !75

while.end:                                        ; preds = %while.cond
  call void @llvm.dbg.declare(metadata %struct.Pair** %new_node, metadata !77, metadata !DIExpression()), !dbg !78
  %call2 = call i8* @malloc(i64 16), !dbg !79
  %29 = bitcast i8* %call2 to %struct.Pair*, !dbg !80
  store %struct.Pair* %29, %struct.Pair** %new_node, align 8, !dbg !78
  %30 = load i32, i32* %sum.addr, align 4, !dbg !81
  %31 = load %struct.Pair*, %struct.Pair** %new_node, align 8, !dbg !82
  %sum3 = getelementptr inbounds %struct.Pair, %struct.Pair* %31, i32 0, i32 0, !dbg !83
  store i32 %30, i32* %sum3, align 8, !dbg !84
  %32 = load %struct.Pair*, %struct.Pair** %new_node, align 8, !dbg !85
  %count4 = getelementptr inbounds %struct.Pair, %struct.Pair* %32, i32 0, i32 1, !dbg !86
  store i32 1, i32* %count4, align 4, !dbg !87
  %33 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !88
  %34 = load i32, i32* %h, align 4, !dbg !89
  %idxprom5 = sext i32 %34 to i64, !dbg !88
  %arrayidx6 = getelementptr inbounds %struct.Pair*, %struct.Pair** %33, i64 %idxprom5, !dbg !88
  %35 = load %struct.Pair*, %struct.Pair** %arrayidx6, align 8, !dbg !88
  %36 = load %struct.Pair*, %struct.Pair** %new_node, align 8, !dbg !90
  %next7 = getelementptr inbounds %struct.Pair, %struct.Pair* %36, i32 0, i32 2, !dbg !91
  store %struct.Pair* %35, %struct.Pair** %next7, align 8, !dbg !92
  %37 = load %struct.Pair*, %struct.Pair** %new_node, align 8, !dbg !93
  %38 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !94
  %39 = load i32, i32* %h, align 4, !dbg !95
  %idxprom8 = sext i32 %39 to i64, !dbg !94
  %arrayidx9 = getelementptr inbounds %struct.Pair*, %struct.Pair** %38, i64 %idxprom8, !dbg !94
  store %struct.Pair* %37, %struct.Pair** %arrayidx9, align 8, !dbg !96
  br label %return, !dbg !97

return:                                           ; preds = %while.end, %if.then
  ret void, !dbg !97

originalBBalteredBB:                              ; preds = %originalBB, %while.body
  %40 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !60
  %sum1alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %40, i32 0, i32 0, !dbg !63
  %41 = load i32, i32* %sum1alteredBB, align 8, !dbg !63
  %42 = load i32, i32* %sum.addr, align 4, !dbg !64
  %cmpalteredBB = icmp eq i32 %41, %42, !dbg !65
  br label %originalBB
}

declare dso_local i8* @malloc(i64) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @get(%struct.Pair** %table, i32 %size, i32 %sum) #0 !dbg !98 {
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
  %table.addr = alloca %struct.Pair**, align 8
  %size.addr = alloca i32, align 4
  %sum.addr = alloca i32, align 4
  %h = alloca i32, align 4
  %node = alloca %struct.Pair*, align 8
  store %struct.Pair** %table, %struct.Pair*** %table.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table.addr, metadata !101, metadata !DIExpression()), !dbg !102
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !103, metadata !DIExpression()), !dbg !104
  store i32 %sum, i32* %sum.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %sum.addr, metadata !105, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.declare(metadata i32* %h, metadata !107, metadata !DIExpression()), !dbg !108
  %8 = load i32, i32* %sum.addr, align 4, !dbg !109
  %9 = load i32, i32* %size.addr, align 4, !dbg !110
  %call = call i32 @hash(i32 %8, i32 %9), !dbg !111
  store i32 %call, i32* %h, align 4, !dbg !108
  call void @llvm.dbg.declare(metadata %struct.Pair** %node, metadata !112, metadata !DIExpression()), !dbg !113
  %10 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !114
  %11 = load i32, i32* %h, align 4, !dbg !115
  %idxprom = sext i32 %11 to i64, !dbg !114
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %10, i64 %idxprom, !dbg !114
  %12 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !114
  store %struct.Pair* %12, %struct.Pair** %node, align 8, !dbg !113
  %13 = load i32, i32* @x.3
  %14 = load i32, i32* @y.4
  %15 = sub i32 %13, 1
  %16 = mul i32 %13, %15
  %17 = urem i32 %16, 2
  %18 = icmp eq i32 %17, 0
  %19 = icmp slt i32 %14, 10
  %20 = or i1 %18, %19
  br i1 %20, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %while.cond, !dbg !116

while.cond:                                       ; preds = %originalBBpart212, %originalBBpart2
  %21 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !117
  %tobool = icmp ne %struct.Pair* %21, null, !dbg !116
  br i1 %tobool, label %while.body, label %while.end, !dbg !116

while.body:                                       ; preds = %while.cond
  %22 = load i32, i32* @x.3
  %23 = load i32, i32* @y.4
  %24 = sub i32 %22, 1
  %25 = mul i32 %22, %24
  %26 = urem i32 %25, 2
  %27 = icmp eq i32 %26, 0
  %28 = icmp slt i32 %23, 10
  %29 = or i1 %27, %28
  br i1 %29, label %originalBB2, label %originalBB2alteredBB

originalBB2:                                      ; preds = %while.body, %originalBB2alteredBB
  %30 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !118
  %sum1 = getelementptr inbounds %struct.Pair, %struct.Pair* %30, i32 0, i32 0, !dbg !121
  %31 = load i32, i32* %sum1, align 8, !dbg !121
  %32 = load i32, i32* %sum.addr, align 4, !dbg !122
  %cmp = icmp eq i32 %31, %32, !dbg !123
  %33 = load i32, i32* @x.3
  %34 = load i32, i32* @y.4
  %35 = sub i32 %33, 1
  %36 = mul i32 %33, %35
  %37 = urem i32 %36, 2
  %38 = icmp eq i32 %37, 0
  %39 = icmp slt i32 %34, 10
  %40 = or i1 %38, %39
  br i1 %40, label %originalBBpart24, label %originalBB2alteredBB

originalBBpart24:                                 ; preds = %originalBB2
  br i1 %cmp, label %if.then, label %if.end, !dbg !124

if.then:                                          ; preds = %originalBBpart24
  %41 = load i32, i32* @x.3
  %42 = load i32, i32* @y.4
  %43 = sub i32 %41, 1
  %44 = mul i32 %41, %43
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %42, 10
  %48 = or i1 %46, %47
  br i1 %48, label %originalBB6, label %originalBB6alteredBB

originalBB6:                                      ; preds = %if.then, %originalBB6alteredBB
  %49 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !125
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %49, i32 0, i32 1, !dbg !127
  %50 = load i32, i32* %count, align 4, !dbg !127
  store i32 %50, i32* %retval, align 4, !dbg !128
  %51 = load i32, i32* @x.3
  %52 = load i32, i32* @y.4
  %53 = sub i32 %51, 1
  %54 = mul i32 %51, %53
  %55 = urem i32 %54, 2
  %56 = icmp eq i32 %55, 0
  %57 = icmp slt i32 %52, 10
  %58 = or i1 %56, %57
  br i1 %58, label %originalBBpart28, label %originalBB6alteredBB

originalBBpart28:                                 ; preds = %originalBB6
  br label %return, !dbg !128

if.end:                                           ; preds = %originalBBpart24
  %59 = load i32, i32* @x.3
  %60 = load i32, i32* @y.4
  %61 = sub i32 %59, 1
  %62 = mul i32 %59, %61
  %63 = urem i32 %62, 2
  %64 = icmp eq i32 %63, 0
  %65 = icmp slt i32 %60, 10
  %66 = or i1 %64, %65
  br i1 %66, label %originalBB10, label %originalBB10alteredBB

originalBB10:                                     ; preds = %if.end, %originalBB10alteredBB
  %67 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !129
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %67, i32 0, i32 2, !dbg !130
  %68 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !130
  store %struct.Pair* %68, %struct.Pair** %node, align 8, !dbg !131
  %69 = load i32, i32* @x.3
  %70 = load i32, i32* @y.4
  %71 = sub i32 %69, 1
  %72 = mul i32 %69, %71
  %73 = urem i32 %72, 2
  %74 = icmp eq i32 %73, 0
  %75 = icmp slt i32 %70, 10
  %76 = or i1 %74, %75
  br i1 %76, label %originalBBpart212, label %originalBB10alteredBB

originalBBpart212:                                ; preds = %originalBB10
  br label %while.cond, !dbg !116, !llvm.loop !132

while.end:                                        ; preds = %while.cond
  %77 = load i32, i32* @x.3
  %78 = load i32, i32* @y.4
  %79 = sub i32 %77, 1
  %80 = mul i32 %77, %79
  %81 = urem i32 %80, 2
  %82 = icmp eq i32 %81, 0
  %83 = icmp slt i32 %78, 10
  %84 = or i1 %82, %83
  br i1 %84, label %originalBB14, label %originalBB14alteredBB

originalBB14:                                     ; preds = %while.end, %originalBB14alteredBB
  store i32 0, i32* %retval, align 4, !dbg !134
  %85 = load i32, i32* @x.3
  %86 = load i32, i32* @y.4
  %87 = sub i32 %85, 1
  %88 = mul i32 %85, %87
  %89 = urem i32 %88, 2
  %90 = icmp eq i32 %89, 0
  %91 = icmp slt i32 %86, 10
  %92 = or i1 %90, %91
  br i1 %92, label %originalBBpart216, label %originalBB14alteredBB

originalBBpart216:                                ; preds = %originalBB14
  br label %return, !dbg !134

return:                                           ; preds = %originalBBpart216, %originalBBpart28
  %93 = load i32, i32* %retval, align 4, !dbg !135
  ret i32 %93, !dbg !135

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %table.addralteredBB = alloca %struct.Pair**, align 8
  %size.addralteredBB = alloca i32, align 4
  %sum.addralteredBB = alloca i32, align 4
  %halteredBB = alloca i32, align 4
  %nodealteredBB = alloca %struct.Pair*, align 8
  store %struct.Pair** %table, %struct.Pair*** %table.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table.addralteredBB, metadata !136, metadata !DIExpression()), !dbg !102
  store i32 %size, i32* %size.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addralteredBB, metadata !152, metadata !DIExpression()), !dbg !104
  store i32 %sum, i32* %sum.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %sum.addralteredBB, metadata !153, metadata !DIExpression()), !dbg !106
  call void @llvm.dbg.declare(metadata i32* %halteredBB, metadata !154, metadata !DIExpression()), !dbg !108
  %94 = load i32, i32* %sum.addralteredBB, align 4, !dbg !109
  %95 = load i32, i32* %size.addralteredBB, align 4, !dbg !110
  %callalteredBB = call i32 @hash(i32 %94, i32 %95), !dbg !111
  store i32 %callalteredBB, i32* %halteredBB, align 4, !dbg !108
  call void @llvm.dbg.declare(metadata %struct.Pair** %nodealteredBB, metadata !155, metadata !DIExpression()), !dbg !113
  %96 = load %struct.Pair**, %struct.Pair*** %table.addralteredBB, align 8, !dbg !114
  %97 = load i32, i32* %halteredBB, align 4, !dbg !115
  %idxpromalteredBB = sext i32 %97 to i64, !dbg !114
  %arrayidxalteredBB = getelementptr inbounds %struct.Pair*, %struct.Pair** %96, i64 %idxpromalteredBB, !dbg !114
  %98 = load %struct.Pair*, %struct.Pair** %arrayidxalteredBB, align 8, !dbg !114
  store %struct.Pair* %98, %struct.Pair** %nodealteredBB, align 8, !dbg !113
  br label %originalBB

originalBB2alteredBB:                             ; preds = %originalBB2, %while.body
  %99 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !118
  %sum1alteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %99, i32 0, i32 0, !dbg !121
  %100 = load i32, i32* %sum1alteredBB, align 8, !dbg !121
  %101 = load i32, i32* %sum.addr, align 4, !dbg !122
  %cmpalteredBB = icmp eq i32 %100, %101, !dbg !123
  br label %originalBB2

originalBB6alteredBB:                             ; preds = %originalBB6, %if.then
  %102 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !125
  %countalteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %102, i32 0, i32 1, !dbg !127
  %103 = load i32, i32* %countalteredBB, align 4, !dbg !127
  store i32 %103, i32* %retval, align 4, !dbg !128
  br label %originalBB6

originalBB10alteredBB:                            ; preds = %originalBB10, %if.end
  %104 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !129
  %nextalteredBB = getelementptr inbounds %struct.Pair, %struct.Pair* %104, i32 0, i32 2, !dbg !130
  %105 = load %struct.Pair*, %struct.Pair** %nextalteredBB, align 8, !dbg !130
  store %struct.Pair* %105, %struct.Pair** %node, align 8, !dbg !131
  br label %originalBB10

originalBB14alteredBB:                            ; preds = %originalBB14, %while.end
  store i32 0, i32* %retval, align 4, !dbg !134
  br label %originalBB14
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_table(%struct.Pair** %table, i32 %size) #0 !dbg !156 {
entry:
  %table.addr = alloca %struct.Pair**, align 8
  %size.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %node = alloca %struct.Pair*, align 8
  %tmp = alloca %struct.Pair*, align 8
  store %struct.Pair** %table, %struct.Pair*** %table.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table.addr, metadata !159, metadata !DIExpression()), !dbg !160
  store i32 %size, i32* %size.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %size.addr, metadata !161, metadata !DIExpression()), !dbg !162
  call void @llvm.dbg.declare(metadata i32* %i, metadata !163, metadata !DIExpression()), !dbg !165
  store i32 0, i32* %i, align 4, !dbg !165
  br label %for.cond, !dbg !166

for.cond:                                         ; preds = %for.inc, %entry
  %0 = load i32, i32* %i, align 4, !dbg !167
  %1 = load i32, i32* %size.addr, align 4, !dbg !169
  %cmp = icmp slt i32 %0, %1, !dbg !170
  br i1 %cmp, label %for.body, label %for.end, !dbg !171

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata %struct.Pair** %node, metadata !172, metadata !DIExpression()), !dbg !174
  %2 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !175
  %3 = load i32, i32* %i, align 4, !dbg !176
  %idxprom = sext i32 %3 to i64, !dbg !175
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %2, i64 %idxprom, !dbg !175
  %4 = load %struct.Pair*, %struct.Pair** %arrayidx, align 8, !dbg !175
  store %struct.Pair* %4, %struct.Pair** %node, align 8, !dbg !174
  br label %while.cond, !dbg !177

while.cond:                                       ; preds = %while.body, %for.body
  %5 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !178
  %tobool = icmp ne %struct.Pair* %5, null, !dbg !177
  br i1 %tobool, label %while.body, label %while.end, !dbg !177

while.body:                                       ; preds = %while.cond
  call void @llvm.dbg.declare(metadata %struct.Pair** %tmp, metadata !179, metadata !DIExpression()), !dbg !181
  %6 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !182
  store %struct.Pair* %6, %struct.Pair** %tmp, align 8, !dbg !181
  %7 = load %struct.Pair*, %struct.Pair** %node, align 8, !dbg !183
  %next = getelementptr inbounds %struct.Pair, %struct.Pair* %7, i32 0, i32 2, !dbg !184
  %8 = load %struct.Pair*, %struct.Pair** %next, align 8, !dbg !184
  store %struct.Pair* %8, %struct.Pair** %node, align 8, !dbg !185
  %9 = load %struct.Pair*, %struct.Pair** %tmp, align 8, !dbg !186
  %10 = bitcast %struct.Pair* %9 to i8*, !dbg !186
  call void @free(i8* %10), !dbg !187
  br label %while.cond, !dbg !177, !llvm.loop !188

while.end:                                        ; preds = %while.cond
  br label %for.inc, !dbg !190

for.inc:                                          ; preds = %while.end
  %11 = load i32, i32* %i, align 4, !dbg !191
  %inc = add nsw i32 %11, 1, !dbg !191
  store i32 %inc, i32* %i, align 4, !dbg !191
  br label %for.cond, !dbg !192, !llvm.loop !193

for.end:                                          ; preds = %for.cond
  %12 = load i32, i32* @x.5
  %13 = load i32, i32* @y.6
  %14 = sub i32 %12, 1
  %15 = mul i32 %12, %14
  %16 = urem i32 %15, 2
  %17 = icmp eq i32 %16, 0
  %18 = icmp slt i32 %13, 10
  %19 = or i1 %17, %18
  br i1 %19, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.end, %originalBBalteredBB
  %20 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !195
  %21 = bitcast %struct.Pair** %20 to i8*, !dbg !195
  call void @free(i8* %21), !dbg !196
  %22 = load i32, i32* @x.5
  %23 = load i32, i32* @y.6
  %24 = sub i32 %22, 1
  %25 = mul i32 %22, %24
  %26 = urem i32 %25, 2
  %27 = icmp eq i32 %26, 0
  %28 = icmp slt i32 %23, 10
  %29 = or i1 %27, %28
  br i1 %29, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  ret void, !dbg !197

originalBBalteredBB:                              ; preds = %originalBB, %for.end
  %30 = load %struct.Pair**, %struct.Pair*** %table.addr, align 8, !dbg !195
  %31 = bitcast %struct.Pair** %30 to i8*, !dbg !195
  call void @free(i8* %31), !dbg !196
  br label %originalBB
}

declare dso_local void @free(i8*) #2

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !198 {
entry:
  %0 = load i32, i32* @x.7
  %1 = load i32, i32* @y.8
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
  %prefix_sum = alloca i32, align 4
  %total = alloca i32, align 4
  %size = alloca i32, align 4
  %table = alloca %struct.Pair**, align 8
  %i = alloca i32, align 4
  %i4 = alloca i32, align 4
  %value = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !204, metadata !DIExpression()), !dbg !205
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !206, metadata !DIExpression()), !dbg !207
  %8 = load i32, i32* %argc.addr, align 4, !dbg !208
  %cmp = icmp sle i32 %8, 1, !dbg !210
  %9 = load i32, i32* @x.7
  %10 = load i32, i32* @y.8
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %cmp, label %if.then, label %if.end, !dbg !211

if.then:                                          ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !212
  br label %return, !dbg !212

if.end:                                           ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata i32* %n, metadata !214, metadata !DIExpression()), !dbg !215
  %17 = load i32, i32* %argc.addr, align 4, !dbg !216
  %sub = sub nsw i32 %17, 1, !dbg !217
  store i32 %sub, i32* %n, align 4, !dbg !215
  call void @llvm.dbg.declare(metadata i32* %prefix_sum, metadata !218, metadata !DIExpression()), !dbg !219
  store i32 0, i32* %prefix_sum, align 4, !dbg !219
  call void @llvm.dbg.declare(metadata i32* %total, metadata !220, metadata !DIExpression()), !dbg !221
  store i32 0, i32* %total, align 4, !dbg !221
  call void @llvm.dbg.declare(metadata i32* %size, metadata !222, metadata !DIExpression()), !dbg !223
  %18 = load i32, i32* %n, align 4, !dbg !224
  %mul = mul nsw i32 %18, 2, !dbg !225
  %add = add nsw i32 %mul, 1, !dbg !226
  store i32 %add, i32* %size, align 4, !dbg !223
  call void @llvm.dbg.declare(metadata %struct.Pair*** %table, metadata !227, metadata !DIExpression()), !dbg !228
  %19 = load i32, i32* %size, align 4, !dbg !229
  %conv = sext i32 %19 to i64, !dbg !229
  %mul1 = mul i64 %conv, 8, !dbg !230
  %call = call i8* @malloc(i64 %mul1), !dbg !231
  %20 = bitcast i8* %call to %struct.Pair**, !dbg !232
  store %struct.Pair** %20, %struct.Pair*** %table, align 8, !dbg !228
  call void @llvm.dbg.declare(metadata i32* %i, metadata !233, metadata !DIExpression()), !dbg !235
  store i32 0, i32* %i, align 4, !dbg !235
  br label %for.cond, !dbg !236

for.cond:                                         ; preds = %for.inc, %if.end
  %21 = load i32, i32* %i, align 4, !dbg !237
  %22 = load i32, i32* %size, align 4, !dbg !239
  %cmp2 = icmp slt i32 %21, %22, !dbg !240
  br i1 %cmp2, label %for.body, label %for.end, !dbg !241

for.body:                                         ; preds = %for.cond
  %23 = load %struct.Pair**, %struct.Pair*** %table, align 8, !dbg !242
  %24 = load i32, i32* %i, align 4, !dbg !244
  %idxprom = sext i32 %24 to i64, !dbg !242
  %arrayidx = getelementptr inbounds %struct.Pair*, %struct.Pair** %23, i64 %idxprom, !dbg !242
  store %struct.Pair* null, %struct.Pair** %arrayidx, align 8, !dbg !245
  br label %for.inc, !dbg !246

for.inc:                                          ; preds = %for.body
  %25 = load i32, i32* %i, align 4, !dbg !247
  %inc = add nsw i32 %25, 1, !dbg !247
  store i32 %inc, i32* %i, align 4, !dbg !247
  br label %for.cond, !dbg !248, !llvm.loop !249

for.end:                                          ; preds = %for.cond
  %26 = load %struct.Pair**, %struct.Pair*** %table, align 8, !dbg !251
  %27 = load i32, i32* %size, align 4, !dbg !252
  call void @insert(%struct.Pair** %26, i32 %27, i32 0), !dbg !253
  call void @llvm.dbg.declare(metadata i32* %i4, metadata !254, metadata !DIExpression()), !dbg !256
  store i32 1, i32* %i4, align 4, !dbg !256
  br label %for.cond5, !dbg !257

for.cond5:                                        ; preds = %originalBBpart254, %for.end
  %28 = load i32, i32* @x.7
  %29 = load i32, i32* @y.8
  %30 = sub i32 %28, 1
  %31 = mul i32 %28, %30
  %32 = urem i32 %31, 2
  %33 = icmp eq i32 %32, 0
  %34 = icmp slt i32 %29, 10
  %35 = or i1 %33, %34
  br i1 %35, label %originalBB19, label %originalBB19alteredBB

originalBB19:                                     ; preds = %for.cond5, %originalBB19alteredBB
  %36 = load i32, i32* %i4, align 4, !dbg !258
  %37 = load i32, i32* %n, align 4, !dbg !260
  %cmp6 = icmp sle i32 %36, %37, !dbg !261
  %38 = load i32, i32* @x.7
  %39 = load i32, i32* @y.8
  %40 = sub i32 %38, 1
  %41 = mul i32 %38, %40
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %39, 10
  %45 = or i1 %43, %44
  br i1 %45, label %originalBBpart221, label %originalBB19alteredBB

originalBBpart221:                                ; preds = %originalBB19
  br i1 %cmp6, label %for.body8, label %for.end17, !dbg !262

for.body8:                                        ; preds = %originalBBpart221
  call void @llvm.dbg.declare(metadata i32* %value, metadata !263, metadata !DIExpression()), !dbg !265
  %46 = load i32, i32* @x.7
  %47 = load i32, i32* @y.8
  %48 = sub i32 %46, 1
  %49 = mul i32 %46, %48
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %47, 10
  %53 = or i1 %51, %52
  br i1 %53, label %originalBB23, label %originalBB23alteredBB

originalBB23:                                     ; preds = %for.body8, %originalBB23alteredBB
  %54 = load i8**, i8*** %argv.addr, align 8, !dbg !266
  %55 = load i32, i32* %i4, align 4, !dbg !267
  %idxprom9 = sext i32 %55 to i64, !dbg !266
  %arrayidx10 = getelementptr inbounds i8*, i8** %54, i64 %idxprom9, !dbg !266
  %56 = load i8*, i8** %arrayidx10, align 8, !dbg !266
  %call11 = call i32 @atoi(i8* %56), !dbg !268
  store i32 %call11, i32* %value, align 4, !dbg !265
  %57 = load i32, i32* %value, align 4, !dbg !269
  %58 = load i32, i32* %prefix_sum, align 4, !dbg !270
  %add12 = add nsw i32 %58, %57, !dbg !270
  store i32 %add12, i32* %prefix_sum, align 4, !dbg !270
  call void @llvm.dbg.declare(metadata i32* %count, metadata !271, metadata !DIExpression()), !dbg !272
  %59 = load %struct.Pair**, %struct.Pair*** %table, align 8, !dbg !273
  %60 = load i32, i32* %size, align 4, !dbg !274
  %61 = load i32, i32* %prefix_sum, align 4, !dbg !275
  %call13 = call i32 @get(%struct.Pair** %59, i32 %60, i32 %61), !dbg !276
  store i32 %call13, i32* %count, align 4, !dbg !272
  %62 = load i32, i32* %count, align 4, !dbg !277
  %63 = load i32, i32* %total, align 4, !dbg !278
  %add14 = add nsw i32 %63, %62, !dbg !278
  store i32 %add14, i32* %total, align 4, !dbg !278
  %64 = load %struct.Pair**, %struct.Pair*** %table, align 8, !dbg !279
  %65 = load i32, i32* %size, align 4, !dbg !280
  %66 = load i32, i32* %prefix_sum, align 4, !dbg !281
  call void @insert(%struct.Pair** %64, i32 %65, i32 %66), !dbg !282
  %67 = load i32, i32* @x.7
  %68 = load i32, i32* @y.8
  %69 = sub i32 %67, 1
  %70 = mul i32 %67, %69
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %68, 10
  %74 = or i1 %72, %73
  br i1 %74, label %originalBBpart242, label %originalBB23alteredBB

originalBBpart242:                                ; preds = %originalBB23
  br label %for.inc15, !dbg !283

for.inc15:                                        ; preds = %originalBBpart242
  %75 = load i32, i32* @x.7
  %76 = load i32, i32* @y.8
  %77 = sub i32 %75, 1
  %78 = mul i32 %75, %77
  %79 = urem i32 %78, 2
  %80 = icmp eq i32 %79, 0
  %81 = icmp slt i32 %76, 10
  %82 = or i1 %80, %81
  br i1 %82, label %originalBB44, label %originalBB44alteredBB

originalBB44:                                     ; preds = %for.inc15, %originalBB44alteredBB
  %83 = load i32, i32* %i4, align 4, !dbg !284
  %inc16 = add nsw i32 %83, 1, !dbg !284
  store i32 %inc16, i32* %i4, align 4, !dbg !284
  %84 = load i32, i32* @x.7
  %85 = load i32, i32* @y.8
  %86 = sub i32 %84, 1
  %87 = mul i32 %84, %86
  %88 = urem i32 %87, 2
  %89 = icmp eq i32 %88, 0
  %90 = icmp slt i32 %85, 10
  %91 = or i1 %89, %90
  br i1 %91, label %originalBBpart254, label %originalBB44alteredBB

originalBBpart254:                                ; preds = %originalBB44
  br label %for.cond5, !dbg !285, !llvm.loop !286

for.end17:                                        ; preds = %originalBBpart221
  %92 = load i32, i32* %total, align 4, !dbg !288
  store i32 %92, i32* @result, align 4, !dbg !289
  %93 = load %struct.Pair**, %struct.Pair*** %table, align 8, !dbg !290
  %94 = load i32, i32* %size, align 4, !dbg !291
  call void @free_table(%struct.Pair** %93, i32 %94), !dbg !292
  %call18 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !293
  store i32 0, i32* %retval, align 4, !dbg !294
  br label %return, !dbg !294

return:                                           ; preds = %for.end17, %if.then
  %95 = load i32, i32* @x.7
  %96 = load i32, i32* @y.8
  %97 = sub i32 %95, 1
  %98 = mul i32 %95, %97
  %99 = urem i32 %98, 2
  %100 = icmp eq i32 %99, 0
  %101 = icmp slt i32 %96, 10
  %102 = or i1 %100, %101
  br i1 %102, label %originalBB56, label %originalBB56alteredBB

originalBB56:                                     ; preds = %return, %originalBB56alteredBB
  %103 = load i32, i32* %retval, align 4, !dbg !295
  %104 = load i32, i32* @x.7
  %105 = load i32, i32* @y.8
  %106 = sub i32 %104, 1
  %107 = mul i32 %104, %106
  %108 = urem i32 %107, 2
  %109 = icmp eq i32 %108, 0
  %110 = icmp slt i32 %105, 10
  %111 = or i1 %109, %110
  br i1 %111, label %originalBBpart258, label %originalBB56alteredBB

originalBBpart258:                                ; preds = %originalBB56
  ret i32 %103, !dbg !295

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %prefix_sumalteredBB = alloca i32, align 4
  %totalalteredBB = alloca i32, align 4
  %sizealteredBB = alloca i32, align 4
  %tablealteredBB = alloca %struct.Pair**, align 8
  %ialteredBB = alloca i32, align 4
  %i4alteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  %countalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !296, metadata !DIExpression()), !dbg !205
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !310, metadata !DIExpression()), !dbg !207
  %112 = load i32, i32* %argc.addralteredBB, align 4, !dbg !208
  %cmpalteredBB = icmp sle i32 %112, 1, !dbg !210
  br label %originalBB

originalBB19alteredBB:                            ; preds = %originalBB19, %for.cond5
  %113 = load i32, i32* %i4, align 4, !dbg !258
  %114 = load i32, i32* %n, align 4, !dbg !260
  %cmp6alteredBB = icmp sle i32 %113, %114, !dbg !261
  br label %originalBB19

originalBB23alteredBB:                            ; preds = %originalBB23, %for.body8
  %115 = load i8**, i8*** %argv.addr, align 8, !dbg !266
  %116 = load i32, i32* %i4, align 4, !dbg !267
  %idxprom9alteredBB = sext i32 %116 to i64, !dbg !266
  %arrayidx10alteredBB = getelementptr inbounds i8*, i8** %115, i64 %idxprom9alteredBB, !dbg !266
  %117 = load i8*, i8** %arrayidx10alteredBB, align 8, !dbg !266
  %call11alteredBB = call i32 @atoi(i8* %117), !dbg !268
  store i32 %call11alteredBB, i32* %value, align 4, !dbg !265
  %118 = load i32, i32* %value, align 4, !dbg !269
  %119 = load i32, i32* %prefix_sum, align 4, !dbg !270
  %_ = sub i32 %119, %118
  %gen = mul i32 %_, %118
  %_24 = shl i32 %119, %118
  %_25 = shl i32 %119, %118
  %_26 = shl i32 %119, %118
  %_27 = shl i32 %119, %118
  %_28 = sub i32 0, %119
  %gen29 = add i32 %_28, %118
  %add12alteredBB = add nsw i32 %119, %118, !dbg !270
  store i32 %add12alteredBB, i32* %prefix_sum, align 4, !dbg !270
  call void @llvm.dbg.declare(metadata !4, metadata !311, metadata !DIExpression()), !dbg !272
  %120 = load %struct.Pair**, %struct.Pair*** %table, align 8, !dbg !273
  %121 = load i32, i32* %size, align 4, !dbg !274
  %122 = load i32, i32* %prefix_sum, align 4, !dbg !275
  %call13alteredBB = call i32 @get(%struct.Pair** %120, i32 %121, i32 %122), !dbg !276
  store i32 %call13alteredBB, i32* %count, align 4, !dbg !272
  %123 = load i32, i32* %count, align 4, !dbg !277
  %124 = load i32, i32* %total, align 4, !dbg !278
  %_30 = sub i32 0, %124
  %gen31 = add i32 %_30, %123
  %_32 = shl i32 %124, %123
  %_33 = sub i32 %124, %123
  %gen34 = mul i32 %_33, %123
  %_35 = sub i32 %124, %123
  %gen36 = mul i32 %_35, %123
  %_37 = sub i32 0, %124
  %gen38 = add i32 %_37, %123
  %_39 = sub i32 0, %124
  %gen40 = add i32 %_39, %123
  %add14alteredBB = add nsw i32 %124, %123, !dbg !278
  store i32 %add14alteredBB, i32* %total, align 4, !dbg !278
  %125 = load %struct.Pair**, %struct.Pair*** %table, align 8, !dbg !279
  %126 = load i32, i32* %size, align 4, !dbg !280
  %127 = load i32, i32* %prefix_sum, align 4, !dbg !281
  call void @insert(%struct.Pair** %125, i32 %126, i32 %127), !dbg !282
  br label %originalBB23

originalBB44alteredBB:                            ; preds = %originalBB44, %for.inc15
  %128 = load i32, i32* %i4, align 4, !dbg !284
  %_45 = sub i32 0, %128
  %gen46 = add i32 %_45, 1
  %_47 = shl i32 %128, 1
  %_48 = sub i32 0, %128
  %gen49 = add i32 %_48, 1
  %_50 = sub i32 0, %128
  %gen51 = add i32 %_50, 1
  %_52 = shl i32 %128, 1
  %inc16alteredBB = add nsw i32 %128, 1, !dbg !284
  store i32 %inc16alteredBB, i32* %i4, align 4, !dbg !284
  br label %originalBB44

originalBB56alteredBB:                            ; preds = %originalBB56, %return
  %129 = load i32, i32* %retval, align 4, !dbg !295
  br label %originalBB56
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!16, !17, !18}
!llvm.ident = !{!19}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !15, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !14}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 128, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/zero_sum_subarrays.c", directory: "/CC-Artifact")
!9 = !{!10, !12, !13}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "sum", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !7, file: !8, line: 30, baseType: !6, size: 64, offset: 64)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!15 = !{!0}
!16 = !{i32 7, !"Dwarf Version", i32 4}
!17 = !{i32 2, !"Debug Info Version", i32 3}
!18 = !{i32 1, !"wchar_size", i32 4}
!19 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!20 = distinct !DISubprogram(name: "hash", scope: !8, file: !8, line: 34, type: !21, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!21 = !DISubroutineType(types: !22)
!22 = !{!11, !11, !11}
!23 = !DILocalVariable(name: "x", arg: 1, scope: !20, file: !8, line: 34, type: !11)
!24 = !DILocation(line: 34, column: 14, scope: !20)
!25 = !DILocalVariable(name: "size", arg: 2, scope: !20, file: !8, line: 34, type: !11)
!26 = !DILocation(line: 34, column: 21, scope: !20)
!27 = !DILocation(line: 35, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !20, file: !8, line: 35, column: 9)
!29 = !DILocation(line: 35, column: 11, scope: !28)
!30 = !DILocation(line: 35, column: 9, scope: !20)
!31 = !DILocation(line: 35, column: 21, scope: !28)
!32 = !DILocation(line: 35, column: 20, scope: !28)
!33 = !DILocation(line: 35, column: 23, scope: !28)
!34 = !DILocation(line: 35, column: 18, scope: !28)
!35 = !DILocation(line: 35, column: 16, scope: !28)
!36 = !DILocation(line: 36, column: 12, scope: !20)
!37 = !DILocation(line: 36, column: 16, scope: !20)
!38 = !DILocation(line: 36, column: 14, scope: !20)
!39 = !DILocation(line: 36, column: 5, scope: !20)
!40 = distinct !DISubprogram(name: "insert", scope: !8, file: !8, line: 40, type: !41, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!41 = !DISubroutineType(types: !42)
!42 = !{null, !14, !11, !11}
!43 = !DILocalVariable(name: "table", arg: 1, scope: !40, file: !8, line: 40, type: !14)
!44 = !DILocation(line: 40, column: 27, scope: !40)
!45 = !DILocalVariable(name: "size", arg: 2, scope: !40, file: !8, line: 40, type: !11)
!46 = !DILocation(line: 40, column: 38, scope: !40)
!47 = !DILocalVariable(name: "sum", arg: 3, scope: !40, file: !8, line: 40, type: !11)
!48 = !DILocation(line: 40, column: 48, scope: !40)
!49 = !DILocalVariable(name: "h", scope: !40, file: !8, line: 41, type: !11)
!50 = !DILocation(line: 41, column: 9, scope: !40)
!51 = !DILocation(line: 41, column: 18, scope: !40)
!52 = !DILocation(line: 41, column: 23, scope: !40)
!53 = !DILocation(line: 41, column: 13, scope: !40)
!54 = !DILocalVariable(name: "node", scope: !40, file: !8, line: 42, type: !6)
!55 = !DILocation(line: 42, column: 18, scope: !40)
!56 = !DILocation(line: 42, column: 25, scope: !40)
!57 = !DILocation(line: 42, column: 31, scope: !40)
!58 = !DILocation(line: 43, column: 5, scope: !40)
!59 = !DILocation(line: 43, column: 12, scope: !40)
!60 = !DILocation(line: 44, column: 13, scope: !61)
!61 = distinct !DILexicalBlock(scope: !62, file: !8, line: 44, column: 13)
!62 = distinct !DILexicalBlock(scope: !40, file: !8, line: 43, column: 18)
!63 = !DILocation(line: 44, column: 19, scope: !61)
!64 = !DILocation(line: 44, column: 26, scope: !61)
!65 = !DILocation(line: 44, column: 23, scope: !61)
!66 = !DILocation(line: 44, column: 13, scope: !62)
!67 = !DILocation(line: 45, column: 13, scope: !68)
!68 = distinct !DILexicalBlock(scope: !61, file: !8, line: 44, column: 31)
!69 = !DILocation(line: 45, column: 19, scope: !68)
!70 = !DILocation(line: 45, column: 24, scope: !68)
!71 = !DILocation(line: 46, column: 13, scope: !68)
!72 = !DILocation(line: 48, column: 16, scope: !62)
!73 = !DILocation(line: 48, column: 22, scope: !62)
!74 = !DILocation(line: 48, column: 14, scope: !62)
!75 = distinct !{!75, !58, !76}
!76 = !DILocation(line: 49, column: 5, scope: !40)
!77 = !DILocalVariable(name: "new_node", scope: !40, file: !8, line: 50, type: !6)
!78 = !DILocation(line: 50, column: 18, scope: !40)
!79 = !DILocation(line: 50, column: 44, scope: !40)
!80 = !DILocation(line: 50, column: 29, scope: !40)
!81 = !DILocation(line: 51, column: 21, scope: !40)
!82 = !DILocation(line: 51, column: 5, scope: !40)
!83 = !DILocation(line: 51, column: 15, scope: !40)
!84 = !DILocation(line: 51, column: 19, scope: !40)
!85 = !DILocation(line: 52, column: 5, scope: !40)
!86 = !DILocation(line: 52, column: 15, scope: !40)
!87 = !DILocation(line: 52, column: 21, scope: !40)
!88 = !DILocation(line: 53, column: 22, scope: !40)
!89 = !DILocation(line: 53, column: 28, scope: !40)
!90 = !DILocation(line: 53, column: 5, scope: !40)
!91 = !DILocation(line: 53, column: 15, scope: !40)
!92 = !DILocation(line: 53, column: 20, scope: !40)
!93 = !DILocation(line: 54, column: 16, scope: !40)
!94 = !DILocation(line: 54, column: 5, scope: !40)
!95 = !DILocation(line: 54, column: 11, scope: !40)
!96 = !DILocation(line: 54, column: 14, scope: !40)
!97 = !DILocation(line: 55, column: 1, scope: !40)
!98 = distinct !DISubprogram(name: "get", scope: !8, file: !8, line: 58, type: !99, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!99 = !DISubroutineType(types: !100)
!100 = !{!11, !14, !11, !11}
!101 = !DILocalVariable(name: "table", arg: 1, scope: !98, file: !8, line: 58, type: !14)
!102 = !DILocation(line: 58, column: 23, scope: !98)
!103 = !DILocalVariable(name: "size", arg: 2, scope: !98, file: !8, line: 58, type: !11)
!104 = !DILocation(line: 58, column: 34, scope: !98)
!105 = !DILocalVariable(name: "sum", arg: 3, scope: !98, file: !8, line: 58, type: !11)
!106 = !DILocation(line: 58, column: 44, scope: !98)
!107 = !DILocalVariable(name: "h", scope: !98, file: !8, line: 59, type: !11)
!108 = !DILocation(line: 59, column: 9, scope: !98)
!109 = !DILocation(line: 59, column: 18, scope: !98)
!110 = !DILocation(line: 59, column: 23, scope: !98)
!111 = !DILocation(line: 59, column: 13, scope: !98)
!112 = !DILocalVariable(name: "node", scope: !98, file: !8, line: 60, type: !6)
!113 = !DILocation(line: 60, column: 18, scope: !98)
!114 = !DILocation(line: 60, column: 25, scope: !98)
!115 = !DILocation(line: 60, column: 31, scope: !98)
!116 = !DILocation(line: 61, column: 5, scope: !98)
!117 = !DILocation(line: 61, column: 12, scope: !98)
!118 = !DILocation(line: 62, column: 13, scope: !119)
!119 = distinct !DILexicalBlock(scope: !120, file: !8, line: 62, column: 13)
!120 = distinct !DILexicalBlock(scope: !98, file: !8, line: 61, column: 18)
!121 = !DILocation(line: 62, column: 19, scope: !119)
!122 = !DILocation(line: 62, column: 26, scope: !119)
!123 = !DILocation(line: 62, column: 23, scope: !119)
!124 = !DILocation(line: 62, column: 13, scope: !120)
!125 = !DILocation(line: 63, column: 20, scope: !126)
!126 = distinct !DILexicalBlock(scope: !119, file: !8, line: 62, column: 31)
!127 = !DILocation(line: 63, column: 26, scope: !126)
!128 = !DILocation(line: 63, column: 13, scope: !126)
!129 = !DILocation(line: 65, column: 16, scope: !120)
!130 = !DILocation(line: 65, column: 22, scope: !120)
!131 = !DILocation(line: 65, column: 14, scope: !120)
!132 = distinct !{!132, !116, !133}
!133 = !DILocation(line: 66, column: 5, scope: !98)
!134 = !DILocation(line: 67, column: 5, scope: !98)
!135 = !DILocation(line: 68, column: 1, scope: !98)
!136 = !DILocalVariable(name: "table", arg: 1, scope: !137, file: !8, line: 58, type: !140)
!137 = distinct !DISubprogram(name: "get", scope: !8, file: !8, line: 58, type: !138, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !147, retainedNodes: !4)
!138 = !DISubroutineType(types: !139)
!139 = !{!11, !140, !11, !11}
!140 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 64)
!141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !142, size: 64)
!142 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 128, elements: !143)
!143 = !{!144, !145, !146}
!144 = !DIDerivedType(tag: DW_TAG_member, name: "sum", scope: !142, file: !8, line: 28, baseType: !11, size: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !142, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !142, file: !8, line: 30, baseType: !141, size: 64, offset: 64)
!147 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !148, globals: !149, splitDebugInlining: false, nameTableKind: None)
!148 = !{!141, !140}
!149 = !{!150}
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(name: "result", scope: !147, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!152 = !DILocalVariable(name: "size", arg: 2, scope: !137, file: !8, line: 58, type: !11)
!153 = !DILocalVariable(name: "sum", arg: 3, scope: !137, file: !8, line: 58, type: !11)
!154 = !DILocalVariable(name: "h", scope: !137, file: !8, line: 59, type: !11)
!155 = !DILocalVariable(name: "node", scope: !137, file: !8, line: 60, type: !141)
!156 = distinct !DISubprogram(name: "free_table", scope: !8, file: !8, line: 71, type: !157, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!157 = !DISubroutineType(types: !158)
!158 = !{null, !14, !11}
!159 = !DILocalVariable(name: "table", arg: 1, scope: !156, file: !8, line: 71, type: !14)
!160 = !DILocation(line: 71, column: 31, scope: !156)
!161 = !DILocalVariable(name: "size", arg: 2, scope: !156, file: !8, line: 71, type: !11)
!162 = !DILocation(line: 71, column: 42, scope: !156)
!163 = !DILocalVariable(name: "i", scope: !164, file: !8, line: 72, type: !11)
!164 = distinct !DILexicalBlock(scope: !156, file: !8, line: 72, column: 5)
!165 = !DILocation(line: 72, column: 14, scope: !164)
!166 = !DILocation(line: 72, column: 10, scope: !164)
!167 = !DILocation(line: 72, column: 21, scope: !168)
!168 = distinct !DILexicalBlock(scope: !164, file: !8, line: 72, column: 5)
!169 = !DILocation(line: 72, column: 25, scope: !168)
!170 = !DILocation(line: 72, column: 23, scope: !168)
!171 = !DILocation(line: 72, column: 5, scope: !164)
!172 = !DILocalVariable(name: "node", scope: !173, file: !8, line: 73, type: !6)
!173 = distinct !DILexicalBlock(scope: !168, file: !8, line: 72, column: 36)
!174 = !DILocation(line: 73, column: 22, scope: !173)
!175 = !DILocation(line: 73, column: 29, scope: !173)
!176 = !DILocation(line: 73, column: 35, scope: !173)
!177 = !DILocation(line: 74, column: 9, scope: !173)
!178 = !DILocation(line: 74, column: 16, scope: !173)
!179 = !DILocalVariable(name: "tmp", scope: !180, file: !8, line: 75, type: !6)
!180 = distinct !DILexicalBlock(scope: !173, file: !8, line: 74, column: 22)
!181 = !DILocation(line: 75, column: 26, scope: !180)
!182 = !DILocation(line: 75, column: 32, scope: !180)
!183 = !DILocation(line: 76, column: 20, scope: !180)
!184 = !DILocation(line: 76, column: 26, scope: !180)
!185 = !DILocation(line: 76, column: 18, scope: !180)
!186 = !DILocation(line: 77, column: 18, scope: !180)
!187 = !DILocation(line: 77, column: 13, scope: !180)
!188 = distinct !{!188, !177, !189}
!189 = !DILocation(line: 78, column: 9, scope: !173)
!190 = !DILocation(line: 79, column: 5, scope: !173)
!191 = !DILocation(line: 72, column: 32, scope: !168)
!192 = !DILocation(line: 72, column: 5, scope: !168)
!193 = distinct !{!193, !171, !194}
!194 = !DILocation(line: 79, column: 5, scope: !164)
!195 = !DILocation(line: 80, column: 10, scope: !156)
!196 = !DILocation(line: 80, column: 5, scope: !156)
!197 = !DILocation(line: 81, column: 1, scope: !156)
!198 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 83, type: !199, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!199 = !DISubroutineType(types: !200)
!200 = !{!11, !11, !201}
!201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !202, size: 64)
!202 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !203, size: 64)
!203 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!204 = !DILocalVariable(name: "argc", arg: 1, scope: !198, file: !8, line: 83, type: !11)
!205 = !DILocation(line: 83, column: 14, scope: !198)
!206 = !DILocalVariable(name: "argv", arg: 2, scope: !198, file: !8, line: 83, type: !201)
!207 = !DILocation(line: 83, column: 26, scope: !198)
!208 = !DILocation(line: 84, column: 9, scope: !209)
!209 = distinct !DILexicalBlock(scope: !198, file: !8, line: 84, column: 9)
!210 = !DILocation(line: 84, column: 14, scope: !209)
!211 = !DILocation(line: 84, column: 9, scope: !198)
!212 = !DILocation(line: 85, column: 9, scope: !213)
!213 = distinct !DILexicalBlock(scope: !209, file: !8, line: 84, column: 20)
!214 = !DILocalVariable(name: "n", scope: !198, file: !8, line: 88, type: !11)
!215 = !DILocation(line: 88, column: 9, scope: !198)
!216 = !DILocation(line: 88, column: 13, scope: !198)
!217 = !DILocation(line: 88, column: 18, scope: !198)
!218 = !DILocalVariable(name: "prefix_sum", scope: !198, file: !8, line: 89, type: !11)
!219 = !DILocation(line: 89, column: 9, scope: !198)
!220 = !DILocalVariable(name: "total", scope: !198, file: !8, line: 90, type: !11)
!221 = !DILocation(line: 90, column: 9, scope: !198)
!222 = !DILocalVariable(name: "size", scope: !198, file: !8, line: 93, type: !11)
!223 = !DILocation(line: 93, column: 9, scope: !198)
!224 = !DILocation(line: 93, column: 16, scope: !198)
!225 = !DILocation(line: 93, column: 18, scope: !198)
!226 = !DILocation(line: 93, column: 22, scope: !198)
!227 = !DILocalVariable(name: "table", scope: !198, file: !8, line: 94, type: !14)
!228 = !DILocation(line: 94, column: 19, scope: !198)
!229 = !DILocation(line: 94, column: 50, scope: !198)
!230 = !DILocation(line: 94, column: 55, scope: !198)
!231 = !DILocation(line: 94, column: 43, scope: !198)
!232 = !DILocation(line: 94, column: 27, scope: !198)
!233 = !DILocalVariable(name: "i", scope: !234, file: !8, line: 95, type: !11)
!234 = distinct !DILexicalBlock(scope: !198, file: !8, line: 95, column: 5)
!235 = !DILocation(line: 95, column: 14, scope: !234)
!236 = !DILocation(line: 95, column: 10, scope: !234)
!237 = !DILocation(line: 95, column: 21, scope: !238)
!238 = distinct !DILexicalBlock(scope: !234, file: !8, line: 95, column: 5)
!239 = !DILocation(line: 95, column: 25, scope: !238)
!240 = !DILocation(line: 95, column: 23, scope: !238)
!241 = !DILocation(line: 95, column: 5, scope: !234)
!242 = !DILocation(line: 96, column: 9, scope: !243)
!243 = distinct !DILexicalBlock(scope: !238, file: !8, line: 95, column: 36)
!244 = !DILocation(line: 96, column: 15, scope: !243)
!245 = !DILocation(line: 96, column: 18, scope: !243)
!246 = !DILocation(line: 97, column: 5, scope: !243)
!247 = !DILocation(line: 95, column: 32, scope: !238)
!248 = !DILocation(line: 95, column: 5, scope: !238)
!249 = distinct !{!249, !241, !250}
!250 = !DILocation(line: 97, column: 5, scope: !234)
!251 = !DILocation(line: 100, column: 12, scope: !198)
!252 = !DILocation(line: 100, column: 19, scope: !198)
!253 = !DILocation(line: 100, column: 5, scope: !198)
!254 = !DILocalVariable(name: "i", scope: !255, file: !8, line: 102, type: !11)
!255 = distinct !DILexicalBlock(scope: !198, file: !8, line: 102, column: 5)
!256 = !DILocation(line: 102, column: 14, scope: !255)
!257 = !DILocation(line: 102, column: 10, scope: !255)
!258 = !DILocation(line: 102, column: 21, scope: !259)
!259 = distinct !DILexicalBlock(scope: !255, file: !8, line: 102, column: 5)
!260 = !DILocation(line: 102, column: 26, scope: !259)
!261 = !DILocation(line: 102, column: 23, scope: !259)
!262 = !DILocation(line: 102, column: 5, scope: !255)
!263 = !DILocalVariable(name: "value", scope: !264, file: !8, line: 103, type: !11)
!264 = distinct !DILexicalBlock(scope: !259, file: !8, line: 102, column: 34)
!265 = !DILocation(line: 103, column: 13, scope: !264)
!266 = !DILocation(line: 103, column: 26, scope: !264)
!267 = !DILocation(line: 103, column: 31, scope: !264)
!268 = !DILocation(line: 103, column: 21, scope: !264)
!269 = !DILocation(line: 104, column: 23, scope: !264)
!270 = !DILocation(line: 104, column: 20, scope: !264)
!271 = !DILocalVariable(name: "count", scope: !264, file: !8, line: 106, type: !11)
!272 = !DILocation(line: 106, column: 13, scope: !264)
!273 = !DILocation(line: 106, column: 25, scope: !264)
!274 = !DILocation(line: 106, column: 32, scope: !264)
!275 = !DILocation(line: 106, column: 38, scope: !264)
!276 = !DILocation(line: 106, column: 21, scope: !264)
!277 = !DILocation(line: 107, column: 18, scope: !264)
!278 = !DILocation(line: 107, column: 15, scope: !264)
!279 = !DILocation(line: 108, column: 16, scope: !264)
!280 = !DILocation(line: 108, column: 23, scope: !264)
!281 = !DILocation(line: 108, column: 29, scope: !264)
!282 = !DILocation(line: 108, column: 9, scope: !264)
!283 = !DILocation(line: 109, column: 5, scope: !264)
!284 = !DILocation(line: 102, column: 30, scope: !259)
!285 = !DILocation(line: 102, column: 5, scope: !259)
!286 = distinct !{!286, !262, !287}
!287 = !DILocation(line: 109, column: 5, scope: !255)
!288 = !DILocation(line: 111, column: 14, scope: !198)
!289 = !DILocation(line: 111, column: 12, scope: !198)
!290 = !DILocation(line: 113, column: 16, scope: !198)
!291 = !DILocation(line: 113, column: 23, scope: !198)
!292 = !DILocation(line: 113, column: 5, scope: !198)
!293 = !DILocation(line: 115, column: 5, scope: !198)
!294 = !DILocation(line: 117, column: 5, scope: !198)
!295 = !DILocation(line: 118, column: 1, scope: !198)
!296 = !DILocalVariable(name: "argc", arg: 1, scope: !297, file: !8, line: 83, type: !11)
!297 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 83, type: !199, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !298, retainedNodes: !4)
!298 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !299, globals: !307, splitDebugInlining: false, nameTableKind: None)
!299 = !{!300, !306}
!300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !301, size: 64)
!301 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 128, elements: !302)
!302 = !{!303, !304, !305}
!303 = !DIDerivedType(tag: DW_TAG_member, name: "sum", scope: !301, file: !8, line: 28, baseType: !11, size: 32)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !301, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !301, file: !8, line: 30, baseType: !300, size: 64, offset: 64)
!306 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !300, size: 64)
!307 = !{!308}
!308 = !DIGlobalVariableExpression(var: !309, expr: !DIExpression())
!309 = distinct !DIGlobalVariable(name: "result", scope: !298, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!310 = !DILocalVariable(name: "argv", arg: 2, scope: !297, file: !8, line: 83, type: !201)
!311 = !DILocalVariable(name: "count", scope: !312, file: !8, line: 106, type: !11)
!312 = distinct !DILexicalBlock(scope: !313, file: !8, line: 102, column: 34)
!313 = distinct !DILexicalBlock(scope: !314, file: !8, line: 102, column: 5)
!314 = distinct !DILexicalBlock(scope: !315, file: !8, line: 102, column: 5)
!315 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 83, type: !199, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !316, retainedNodes: !4)
!316 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !317, globals: !325, splitDebugInlining: false, nameTableKind: None)
!317 = !{!318, !324}
!318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !319, size: 64)
!319 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 128, elements: !320)
!320 = !{!321, !322, !323}
!321 = !DIDerivedType(tag: DW_TAG_member, name: "sum", scope: !319, file: !8, line: 28, baseType: !11, size: 32)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !319, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !319, file: !8, line: 30, baseType: !318, size: 64, offset: 64)
!324 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !318, size: 64)
!325 = !{!326}
!326 = !DIGlobalVariableExpression(var: !327, expr: !DIExpression())
!327 = distinct !DIGlobalVariable(name: "result", scope: !316, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/tree_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/tree_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Node = type { i32, %struct.Node*, %struct.Node* }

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

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !21 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %root = alloca %struct.Node*, align 8
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %sorted = alloca i32*, align 8
  %idx = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !27, metadata !DIExpression()), !dbg !28
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !29, metadata !DIExpression()), !dbg !30
  %0 = load i32, i32* %argc.addr, align 4, !dbg !31
  %cmp = icmp sle i32 %0, 1, !dbg !33
  br i1 %cmp, label %if.then, label %if.end, !dbg !34

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !35
  br label %return, !dbg !35

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !37, metadata !DIExpression()), !dbg !38
  %1 = load i32, i32* %argc.addr, align 4, !dbg !39
  %sub = sub nsw i32 %1, 1, !dbg !40
  store i32 %sub, i32* %n, align 4, !dbg !38
  call void @llvm.dbg.declare(metadata %struct.Node** %root, metadata !41, metadata !DIExpression()), !dbg !42
  store %struct.Node* null, %struct.Node** %root, align 8, !dbg !42
  call void @llvm.dbg.declare(metadata i32* %i, metadata !43, metadata !DIExpression()), !dbg !45
  store i32 0, i32* %i, align 4, !dbg !45
  br label %for.cond, !dbg !46

for.cond:                                         ; preds = %for.inc, %if.end
  %2 = load i32, i32* %i, align 4, !dbg !47
  %3 = load i32, i32* %n, align 4, !dbg !49
  %cmp1 = icmp slt i32 %2, %3, !dbg !50
  br i1 %cmp1, label %for.body, label %for.end, !dbg !51

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !52, metadata !DIExpression()), !dbg !54
  %4 = load i32, i32* @x
  %5 = load i32, i32* @y
  %6 = sub i32 %4, 1
  %7 = mul i32 %4, %6
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %5, 10
  %11 = or i1 %9, %10
  br i1 %11, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %for.body, %originalBBalteredBB
  %12 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %13 = load i32, i32* %i, align 4, !dbg !56
  %add = add nsw i32 %13, 1, !dbg !57
  %idxprom = sext i32 %add to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %12, i64 %idxprom, !dbg !55
  %14 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call = call i32 @atoi(i8* %14), !dbg !58
  store i32 %call, i32* %value, align 4, !dbg !54
  %15 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !59
  %16 = load i32, i32* %value, align 4, !dbg !60
  %call2 = call %struct.Node* @bst_insert(%struct.Node* %15, i32 %16), !dbg !61
  store %struct.Node* %call2, %struct.Node** %root, align 8, !dbg !62
  %17 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !63
  %tobool = icmp ne %struct.Node* %17, null, !dbg !63
  %18 = load i32, i32* @x
  %19 = load i32, i32* @y
  %20 = sub i32 %18, 1
  %21 = mul i32 %18, %20
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %19, 10
  %25 = or i1 %23, %24
  br i1 %25, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %tobool, label %if.end4, label %if.then3, !dbg !65

if.then3:                                         ; preds = %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !66
  br label %return, !dbg !66

if.end4:                                          ; preds = %originalBBpart2
  %26 = load i32, i32* @x
  %27 = load i32, i32* @y
  %28 = sub i32 %26, 1
  %29 = mul i32 %26, %28
  %30 = urem i32 %29, 2
  %31 = icmp eq i32 %30, 0
  %32 = icmp slt i32 %27, 10
  %33 = or i1 %31, %32
  br i1 %33, label %originalBB21, label %originalBB21alteredBB

originalBB21:                                     ; preds = %if.end4, %originalBB21alteredBB
  %34 = load i32, i32* @x
  %35 = load i32, i32* @y
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBBpart223, label %originalBB21alteredBB

originalBBpart223:                                ; preds = %originalBB21
  br label %for.inc, !dbg !67

for.inc:                                          ; preds = %originalBBpart223
  %42 = load i32, i32* %i, align 4, !dbg !68
  %inc = add nsw i32 %42, 1, !dbg !68
  store i32 %inc, i32* %i, align 4, !dbg !68
  br label %for.cond, !dbg !69, !llvm.loop !70

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32** %sorted, metadata !72, metadata !DIExpression()), !dbg !73
  %43 = load i32, i32* %n, align 4, !dbg !74
  %conv = sext i32 %43 to i64, !dbg !75
  %mul = mul i64 %conv, 4, !dbg !76
  %call5 = call i8* @malloc(i64 %mul), !dbg !77
  %44 = bitcast i8* %call5 to i32*, !dbg !78
  store i32* %44, i32** %sorted, align 8, !dbg !73
  %45 = load i32*, i32** %sorted, align 8, !dbg !79
  %tobool6 = icmp ne i32* %45, null, !dbg !79
  br i1 %tobool6, label %if.end8, label %if.then7, !dbg !81

if.then7:                                         ; preds = %for.end
  %46 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !82
  call void @bst_free(%struct.Node* %46), !dbg !84
  store i32 1, i32* %retval, align 4, !dbg !85
  br label %return, !dbg !85

if.end8:                                          ; preds = %for.end
  call void @llvm.dbg.declare(metadata i32* %idx, metadata !86, metadata !DIExpression()), !dbg !87
  store i32 0, i32* %idx, align 4, !dbg !87
  %47 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !88
  %48 = load i32*, i32** %sorted, align 8, !dbg !89
  call void @bst_inorder(%struct.Node* %47, i32* %48, i32* %idx), !dbg !90
  %49 = load i32, i32* %n, align 4, !dbg !91
  %cmp9 = icmp sgt i32 %49, 0, !dbg !93
  br i1 %cmp9, label %if.then11, label %if.end13, !dbg !94

if.then11:                                        ; preds = %if.end8
  %50 = load i32, i32* @x
  %51 = load i32, i32* @y
  %52 = sub i32 %50, 1
  %53 = mul i32 %50, %52
  %54 = urem i32 %53, 2
  %55 = icmp eq i32 %54, 0
  %56 = icmp slt i32 %51, 10
  %57 = or i1 %55, %56
  br i1 %57, label %originalBB25, label %originalBB25alteredBB

originalBB25:                                     ; preds = %if.then11, %originalBB25alteredBB
  %58 = load i32*, i32** %sorted, align 8, !dbg !95
  %arrayidx12 = getelementptr inbounds i32, i32* %58, i64 0, !dbg !95
  %59 = load i32, i32* %arrayidx12, align 4, !dbg !95
  store i32 %59, i32* @result, align 4, !dbg !96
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
  br label %if.end13, !dbg !97

if.end13:                                         ; preds = %originalBBpart227, %if.end8
  %68 = load i32, i32* @x
  %69 = load i32, i32* @y
  %70 = sub i32 %68, 1
  %71 = mul i32 %68, %70
  %72 = urem i32 %71, 2
  %73 = icmp eq i32 %72, 0
  %74 = icmp slt i32 %69, 10
  %75 = or i1 %73, %74
  br i1 %75, label %originalBB29, label %originalBB29alteredBB

originalBB29:                                     ; preds = %if.end13, %originalBB29alteredBB
  %76 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !98
  call void @bst_free(%struct.Node* %76), !dbg !99
  %77 = load i32*, i32** %sorted, align 8, !dbg !100
  %78 = bitcast i32* %77 to i8*, !dbg !100
  call void @free(i8* %78), !dbg !101
  %call14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !102
  store i32 0, i32* %retval, align 4, !dbg !103
  %79 = load i32, i32* @x
  %80 = load i32, i32* @y
  %81 = sub i32 %79, 1
  %82 = mul i32 %79, %81
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %80, 10
  %86 = or i1 %84, %85
  br i1 %86, label %originalBBpart231, label %originalBB29alteredBB

originalBBpart231:                                ; preds = %originalBB29
  br label %return, !dbg !103

return:                                           ; preds = %originalBBpart231, %if.then7, %if.then3, %if.then
  %87 = load i32, i32* %retval, align 4, !dbg !104
  ret i32 %87, !dbg !104

originalBBalteredBB:                              ; preds = %originalBB, %for.body
  %88 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %89 = load i32, i32* %i, align 4, !dbg !56
  %_ = sub i32 0, %89
  %gen = add i32 %_, 1
  %_15 = sub i32 0, %89
  %gen16 = add i32 %_15, 1
  %_17 = sub i32 0, %89
  %gen18 = add i32 %_17, 1
  %_19 = sub i32 0, %89
  %gen20 = add i32 %_19, 1
  %addalteredBB = add nsw i32 %89, 1, !dbg !57
  %idxpromalteredBB = sext i32 %addalteredBB to i64, !dbg !55
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %88, i64 %idxpromalteredBB, !dbg !55
  %90 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !55
  %callalteredBB = call i32 @atoi(i8* %90), !dbg !58
  store i32 %callalteredBB, i32* %value, align 4, !dbg !54
  %91 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !59
  %92 = load i32, i32* %value, align 4, !dbg !60
  %call2alteredBB = call %struct.Node* @bst_insert(%struct.Node* %91, i32 %92), !dbg !61
  store %struct.Node* %call2alteredBB, %struct.Node** %root, align 8, !dbg !62
  %93 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !63
  %toboolalteredBB = icmp ne %struct.Node* %93, null, !dbg !63
  br label %originalBB

originalBB21alteredBB:                            ; preds = %originalBB21, %if.end4
  br label %originalBB21

originalBB25alteredBB:                            ; preds = %originalBB25, %if.then11
  %94 = load i32*, i32** %sorted, align 8, !dbg !95
  %arrayidx12alteredBB = getelementptr inbounds i32, i32* %94, i64 0, !dbg !95
  %95 = load i32, i32* %arrayidx12alteredBB, align 4, !dbg !95
  store i32 %95, i32* @result, align 4, !dbg !96
  br label %originalBB25

originalBB29alteredBB:                            ; preds = %originalBB29, %if.end13
  %96 = load %struct.Node*, %struct.Node** %root, align 8, !dbg !98
  call void @bst_free(%struct.Node* %96), !dbg !99
  %97 = load i32*, i32** %sorted, align 8, !dbg !100
  %98 = bitcast i32* %97 to i8*, !dbg !100
  call void @free(i8* %98), !dbg !101
  %call14alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !102
  store i32 0, i32* %retval, align 4, !dbg !103
  br label %originalBB29
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

; Function Attrs: noinline nounwind uwtable
define internal %struct.Node* @bst_insert(%struct.Node* %root, i32 %key) #0 !dbg !105 {
entry:
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = sub i32 %0, 1
  %3 = mul i32 %0, %2
  %4 = urem i32 %3, 2
  %5 = icmp eq i32 %4, 0
  %6 = icmp slt i32 %1, 10
  %7 = or i1 %5, %6
  br i1 %7, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %entry, %originalBBalteredBB
  %retval = alloca %struct.Node*, align 8
  %root.addr = alloca %struct.Node*, align 8
  %key.addr = alloca i32, align 4
  %node = alloca %struct.Node*, align 8
  store %struct.Node* %root, %struct.Node** %root.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Node** %root.addr, metadata !108, metadata !DIExpression()), !dbg !109
  store i32 %key, i32* %key.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %key.addr, metadata !110, metadata !DIExpression()), !dbg !111
  %8 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !112
  %tobool = icmp ne %struct.Node* %8, null, !dbg !112
  %9 = load i32, i32* @x.1
  %10 = load i32, i32* @y.2
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %tobool, label %if.end4, label %if.then, !dbg !114

if.then:                                          ; preds = %originalBBpart2
  call void @llvm.dbg.declare(metadata %struct.Node** %node, metadata !115, metadata !DIExpression()), !dbg !117
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB14, label %originalBB14alteredBB

originalBB14:                                     ; preds = %if.then, %originalBB14alteredBB
  %call = call i8* @malloc(i64 24), !dbg !118
  %25 = bitcast i8* %call to %struct.Node*, !dbg !119
  store %struct.Node* %25, %struct.Node** %node, align 8, !dbg !117
  %26 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !120
  %tobool1 = icmp ne %struct.Node* %26, null, !dbg !120
  %27 = load i32, i32* @x.1
  %28 = load i32, i32* @y.2
  %29 = sub i32 %27, 1
  %30 = mul i32 %27, %29
  %31 = urem i32 %30, 2
  %32 = icmp eq i32 %31, 0
  %33 = icmp slt i32 %28, 10
  %34 = or i1 %32, %33
  br i1 %34, label %originalBBpart216, label %originalBB14alteredBB

originalBBpart216:                                ; preds = %originalBB14
  br i1 %tobool1, label %if.end, label %if.then2, !dbg !122

if.then2:                                         ; preds = %originalBBpart216
  store %struct.Node* null, %struct.Node** %retval, align 8, !dbg !123
  br label %return, !dbg !123

if.end:                                           ; preds = %originalBBpart216
  %35 = load i32, i32* @x.1
  %36 = load i32, i32* @y.2
  %37 = sub i32 %35, 1
  %38 = mul i32 %35, %37
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %36, 10
  %42 = or i1 %40, %41
  br i1 %42, label %originalBB18, label %originalBB18alteredBB

originalBB18:                                     ; preds = %if.end, %originalBB18alteredBB
  %43 = load i32, i32* %key.addr, align 4, !dbg !124
  %44 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !125
  %key3 = getelementptr inbounds %struct.Node, %struct.Node* %44, i32 0, i32 0, !dbg !126
  store i32 %43, i32* %key3, align 8, !dbg !127
  %45 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !128
  %left = getelementptr inbounds %struct.Node, %struct.Node* %45, i32 0, i32 1, !dbg !129
  store %struct.Node* null, %struct.Node** %left, align 8, !dbg !130
  %46 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !131
  %right = getelementptr inbounds %struct.Node, %struct.Node* %46, i32 0, i32 2, !dbg !132
  store %struct.Node* null, %struct.Node** %right, align 8, !dbg !133
  %47 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !134
  store %struct.Node* %47, %struct.Node** %retval, align 8, !dbg !135
  %48 = load i32, i32* @x.1
  %49 = load i32, i32* @y.2
  %50 = sub i32 %48, 1
  %51 = mul i32 %48, %50
  %52 = urem i32 %51, 2
  %53 = icmp eq i32 %52, 0
  %54 = icmp slt i32 %49, 10
  %55 = or i1 %53, %54
  br i1 %55, label %originalBBpart220, label %originalBB18alteredBB

originalBBpart220:                                ; preds = %originalBB18
  br label %return, !dbg !135

if.end4:                                          ; preds = %originalBBpart2
  %56 = load i32, i32* @x.1
  %57 = load i32, i32* @y.2
  %58 = sub i32 %56, 1
  %59 = mul i32 %56, %58
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %57, 10
  %63 = or i1 %61, %62
  br i1 %63, label %originalBB22, label %originalBB22alteredBB

originalBB22:                                     ; preds = %if.end4, %originalBB22alteredBB
  %64 = load i32, i32* %key.addr, align 4, !dbg !136
  %65 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !138
  %key5 = getelementptr inbounds %struct.Node, %struct.Node* %65, i32 0, i32 0, !dbg !139
  %66 = load i32, i32* %key5, align 8, !dbg !139
  %cmp = icmp slt i32 %64, %66, !dbg !140
  %67 = load i32, i32* @x.1
  %68 = load i32, i32* @y.2
  %69 = sub i32 %67, 1
  %70 = mul i32 %67, %69
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %68, 10
  %74 = or i1 %72, %73
  br i1 %74, label %originalBBpart224, label %originalBB22alteredBB

originalBBpart224:                                ; preds = %originalBB22
  br i1 %cmp, label %if.then6, label %if.else, !dbg !141

if.then6:                                         ; preds = %originalBBpart224
  %75 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !142
  %left7 = getelementptr inbounds %struct.Node, %struct.Node* %75, i32 0, i32 1, !dbg !143
  %76 = load %struct.Node*, %struct.Node** %left7, align 8, !dbg !143
  %77 = load i32, i32* %key.addr, align 4, !dbg !144
  %call8 = call %struct.Node* @bst_insert(%struct.Node* %76, i32 %77), !dbg !145
  %78 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !146
  %left9 = getelementptr inbounds %struct.Node, %struct.Node* %78, i32 0, i32 1, !dbg !147
  store %struct.Node* %call8, %struct.Node** %left9, align 8, !dbg !148
  br label %if.end13, !dbg !146

if.else:                                          ; preds = %originalBBpart224
  %79 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !149
  %right10 = getelementptr inbounds %struct.Node, %struct.Node* %79, i32 0, i32 2, !dbg !150
  %80 = load %struct.Node*, %struct.Node** %right10, align 8, !dbg !150
  %81 = load i32, i32* %key.addr, align 4, !dbg !151
  %call11 = call %struct.Node* @bst_insert(%struct.Node* %80, i32 %81), !dbg !152
  %82 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !153
  %right12 = getelementptr inbounds %struct.Node, %struct.Node* %82, i32 0, i32 2, !dbg !154
  store %struct.Node* %call11, %struct.Node** %right12, align 8, !dbg !155
  br label %if.end13

if.end13:                                         ; preds = %if.else, %if.then6
  %83 = load i32, i32* @x.1
  %84 = load i32, i32* @y.2
  %85 = sub i32 %83, 1
  %86 = mul i32 %83, %85
  %87 = urem i32 %86, 2
  %88 = icmp eq i32 %87, 0
  %89 = icmp slt i32 %84, 10
  %90 = or i1 %88, %89
  br i1 %90, label %originalBB26, label %originalBB26alteredBB

originalBB26:                                     ; preds = %if.end13, %originalBB26alteredBB
  %91 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !156
  store %struct.Node* %91, %struct.Node** %retval, align 8, !dbg !157
  %92 = load i32, i32* @x.1
  %93 = load i32, i32* @y.2
  %94 = sub i32 %92, 1
  %95 = mul i32 %92, %94
  %96 = urem i32 %95, 2
  %97 = icmp eq i32 %96, 0
  %98 = icmp slt i32 %93, 10
  %99 = or i1 %97, %98
  br i1 %99, label %originalBBpart228, label %originalBB26alteredBB

originalBBpart228:                                ; preds = %originalBB26
  br label %return, !dbg !157

return:                                           ; preds = %originalBBpart228, %originalBBpart220, %if.then2
  %100 = load %struct.Node*, %struct.Node** %retval, align 8, !dbg !158
  ret %struct.Node* %100, !dbg !158

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %retvalalteredBB = alloca %struct.Node*, align 8
  %root.addralteredBB = alloca %struct.Node*, align 8
  %key.addralteredBB = alloca i32, align 4
  %nodealteredBB = alloca %struct.Node*, align 8
  store %struct.Node* %root, %struct.Node** %root.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata %struct.Node** %root.addralteredBB, metadata !159, metadata !DIExpression()), !dbg !109
  store i32 %key, i32* %key.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %key.addralteredBB, metadata !174, metadata !DIExpression()), !dbg !111
  %101 = load %struct.Node*, %struct.Node** %root.addralteredBB, align 8, !dbg !112
  %toboolalteredBB = icmp ne %struct.Node* %101, null, !dbg !112
  br label %originalBB

originalBB14alteredBB:                            ; preds = %originalBB14, %if.then
  %callalteredBB = call i8* @malloc(i64 24), !dbg !118
  %102 = bitcast i8* %callalteredBB to %struct.Node*, !dbg !119
  store %struct.Node* %102, %struct.Node** %node, align 8, !dbg !117
  %103 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !120
  %tobool1alteredBB = icmp ne %struct.Node* %103, null, !dbg !120
  br label %originalBB14

originalBB18alteredBB:                            ; preds = %originalBB18, %if.end
  %104 = load i32, i32* %key.addr, align 4, !dbg !124
  %105 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !125
  %key3alteredBB = getelementptr inbounds %struct.Node, %struct.Node* %105, i32 0, i32 0, !dbg !126
  store i32 %104, i32* %key3alteredBB, align 8, !dbg !127
  %106 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !128
  %leftalteredBB = getelementptr inbounds %struct.Node, %struct.Node* %106, i32 0, i32 1, !dbg !129
  store %struct.Node* null, %struct.Node** %leftalteredBB, align 8, !dbg !130
  %107 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !131
  %rightalteredBB = getelementptr inbounds %struct.Node, %struct.Node* %107, i32 0, i32 2, !dbg !132
  store %struct.Node* null, %struct.Node** %rightalteredBB, align 8, !dbg !133
  %108 = load %struct.Node*, %struct.Node** %node, align 8, !dbg !134
  store %struct.Node* %108, %struct.Node** %retval, align 8, !dbg !135
  br label %originalBB18

originalBB22alteredBB:                            ; preds = %originalBB22, %if.end4
  %109 = load i32, i32* %key.addr, align 4, !dbg !136
  %110 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !138
  %key5alteredBB = getelementptr inbounds %struct.Node, %struct.Node* %110, i32 0, i32 0, !dbg !139
  %111 = load i32, i32* %key5alteredBB, align 8, !dbg !139
  %cmpalteredBB = icmp slt i32 %109, %111, !dbg !140
  br label %originalBB22

originalBB26alteredBB:                            ; preds = %originalBB26, %if.end13
  %112 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !156
  store %struct.Node* %112, %struct.Node** %retval, align 8, !dbg !157
  br label %originalBB26
}

declare dso_local i8* @malloc(i64) #2

; Function Attrs: noinline nounwind uwtable
define internal void @bst_free(%struct.Node* %root) #0 !dbg !175 {
entry:
  %root.addr = alloca %struct.Node*, align 8
  store %struct.Node* %root, %struct.Node** %root.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Node** %root.addr, metadata !178, metadata !DIExpression()), !dbg !179
  %0 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !180
  %tobool = icmp ne %struct.Node* %0, null, !dbg !180
  br i1 %tobool, label %if.end, label %if.then, !dbg !182

if.then:                                          ; preds = %entry
  %1 = load i32, i32* @x.3
  %2 = load i32, i32* @y.4
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then, %originalBBalteredBB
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
  br label %return, !dbg !183

if.end:                                           ; preds = %entry
  %17 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !184
  %left = getelementptr inbounds %struct.Node, %struct.Node* %17, i32 0, i32 1, !dbg !185
  %18 = load %struct.Node*, %struct.Node** %left, align 8, !dbg !185
  call void @bst_free(%struct.Node* %18), !dbg !186
  %19 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !187
  %right = getelementptr inbounds %struct.Node, %struct.Node* %19, i32 0, i32 2, !dbg !188
  %20 = load %struct.Node*, %struct.Node** %right, align 8, !dbg !188
  call void @bst_free(%struct.Node* %20), !dbg !189
  %21 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !190
  %22 = bitcast %struct.Node* %21 to i8*, !dbg !190
  call void @free(i8* %22), !dbg !191
  br label %return, !dbg !192

return:                                           ; preds = %if.end, %originalBBpart2
  ret void, !dbg !192

originalBBalteredBB:                              ; preds = %originalBB, %if.then
  br label %originalBB
}

; Function Attrs: noinline nounwind uwtable
define internal void @bst_inorder(%struct.Node* %root, i32* %arr, i32* %idx) #0 !dbg !193 {
entry:
  %0 = load i32, i32* @x.5
  %1 = load i32, i32* @y.6
  %2 = sub i32 %0, 1
  %3 = mul i32 %0, %2
  %4 = urem i32 %3, 2
  %5 = icmp eq i32 %4, 0
  %6 = icmp slt i32 %1, 10
  %7 = or i1 %5, %6
  br i1 %7, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %entry, %originalBBalteredBB
  %root.addr = alloca %struct.Node*, align 8
  %arr.addr = alloca i32*, align 8
  %idx.addr = alloca i32*, align 8
  store %struct.Node* %root, %struct.Node** %root.addr, align 8
  call void @llvm.dbg.declare(metadata %struct.Node** %root.addr, metadata !196, metadata !DIExpression()), !dbg !197
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !198, metadata !DIExpression()), !dbg !199
  store i32* %idx, i32** %idx.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %idx.addr, metadata !200, metadata !DIExpression()), !dbg !201
  %8 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !202
  %tobool = icmp ne %struct.Node* %8, null, !dbg !202
  %9 = load i32, i32* @x.5
  %10 = load i32, i32* @y.6
  %11 = sub i32 %9, 1
  %12 = mul i32 %9, %11
  %13 = urem i32 %12, 2
  %14 = icmp eq i32 %13, 0
  %15 = icmp slt i32 %10, 10
  %16 = or i1 %14, %15
  br i1 %16, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %tobool, label %if.end, label %if.then, !dbg !204

if.then:                                          ; preds = %originalBBpart2
  br label %return, !dbg !205

if.end:                                           ; preds = %originalBBpart2
  %17 = load i32, i32* @x.5
  %18 = load i32, i32* @y.6
  %19 = sub i32 %17, 1
  %20 = mul i32 %17, %19
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %18, 10
  %24 = or i1 %22, %23
  br i1 %24, label %originalBB1, label %originalBB1alteredBB

originalBB1:                                      ; preds = %if.end, %originalBB1alteredBB
  %25 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !206
  %left = getelementptr inbounds %struct.Node, %struct.Node* %25, i32 0, i32 1, !dbg !207
  %26 = load %struct.Node*, %struct.Node** %left, align 8, !dbg !207
  %27 = load i32*, i32** %arr.addr, align 8, !dbg !208
  %28 = load i32*, i32** %idx.addr, align 8, !dbg !209
  call void @bst_inorder(%struct.Node* %26, i32* %27, i32* %28), !dbg !210
  %29 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !211
  %key = getelementptr inbounds %struct.Node, %struct.Node* %29, i32 0, i32 0, !dbg !212
  %30 = load i32, i32* %key, align 8, !dbg !212
  %31 = load i32*, i32** %arr.addr, align 8, !dbg !213
  %32 = load i32*, i32** %idx.addr, align 8, !dbg !214
  %33 = load i32, i32* %32, align 4, !dbg !215
  %inc = add nsw i32 %33, 1, !dbg !215
  store i32 %inc, i32* %32, align 4, !dbg !215
  %idxprom = sext i32 %33 to i64, !dbg !213
  %arrayidx = getelementptr inbounds i32, i32* %31, i64 %idxprom, !dbg !213
  store i32 %30, i32* %arrayidx, align 4, !dbg !216
  %34 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !217
  %right = getelementptr inbounds %struct.Node, %struct.Node* %34, i32 0, i32 2, !dbg !218
  %35 = load %struct.Node*, %struct.Node** %right, align 8, !dbg !218
  %36 = load i32*, i32** %arr.addr, align 8, !dbg !219
  %37 = load i32*, i32** %idx.addr, align 8, !dbg !220
  call void @bst_inorder(%struct.Node* %35, i32* %36, i32* %37), !dbg !221
  %38 = load i32, i32* @x.5
  %39 = load i32, i32* @y.6
  %40 = sub i32 %38, 1
  %41 = mul i32 %38, %40
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %39, 10
  %45 = or i1 %43, %44
  br i1 %45, label %originalBBpart24, label %originalBB1alteredBB

originalBBpart24:                                 ; preds = %originalBB1
  br label %return, !dbg !222

return:                                           ; preds = %originalBBpart24, %if.then
  ret void, !dbg !222

originalBBalteredBB:                              ; preds = %originalBB, %entry
  %root.addralteredBB = alloca %struct.Node*, align 8
  %arr.addralteredBB = alloca i32*, align 8
  %idx.addralteredBB = alloca i32*, align 8
  store %struct.Node* %root, %struct.Node** %root.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata %struct.Node** %root.addralteredBB, metadata !223, metadata !DIExpression()), !dbg !197
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !238, metadata !DIExpression()), !dbg !199
  store i32* %idx, i32** %idx.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %idx.addralteredBB, metadata !239, metadata !DIExpression()), !dbg !201
  %46 = load %struct.Node*, %struct.Node** %root.addralteredBB, align 8, !dbg !202
  %toboolalteredBB = icmp ne %struct.Node* %46, null, !dbg !202
  br label %originalBB

originalBB1alteredBB:                             ; preds = %originalBB1, %if.end
  %47 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !206
  %leftalteredBB = getelementptr inbounds %struct.Node, %struct.Node* %47, i32 0, i32 1, !dbg !207
  %48 = load %struct.Node*, %struct.Node** %leftalteredBB, align 8, !dbg !207
  %49 = load i32*, i32** %arr.addr, align 8, !dbg !208
  %50 = load i32*, i32** %idx.addr, align 8, !dbg !209
  call void @bst_inorder(%struct.Node* %48, i32* %49, i32* %50), !dbg !210
  %51 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !211
  %keyalteredBB = getelementptr inbounds %struct.Node, %struct.Node* %51, i32 0, i32 0, !dbg !212
  %52 = load i32, i32* %keyalteredBB, align 8, !dbg !212
  %53 = load i32*, i32** %arr.addr, align 8, !dbg !213
  %54 = load i32*, i32** %idx.addr, align 8, !dbg !214
  %55 = load i32, i32* %54, align 4, !dbg !215
  %_ = shl i32 %55, 1
  %_2 = sub i32 %55, 1
  %gen = mul i32 %_2, 1
  %incalteredBB = add nsw i32 %55, 1, !dbg !215
  store i32 %incalteredBB, i32* %54, align 4, !dbg !215
  %idxpromalteredBB = sext i32 %55 to i64, !dbg !213
  %arrayidxalteredBB = getelementptr inbounds i32, i32* %53, i64 %idxpromalteredBB, !dbg !213
  store i32 %52, i32* %arrayidxalteredBB, align 4, !dbg !216
  %56 = load %struct.Node*, %struct.Node** %root.addr, align 8, !dbg !217
  %rightalteredBB = getelementptr inbounds %struct.Node, %struct.Node* %56, i32 0, i32 2, !dbg !218
  %57 = load %struct.Node*, %struct.Node** %rightalteredBB, align 8, !dbg !218
  %58 = load i32*, i32** %arr.addr, align 8, !dbg !219
  %59 = load i32*, i32** %idx.addr, align 8, !dbg !220
  call void @bst_inorder(%struct.Node* %57, i32* %58, i32* %59), !dbg !221
  br label %originalBB1
}

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!17, !18, !19}
!llvm.ident = !{!20}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !11, line: 15, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/tree_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!10 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Node", file: !11, line: 23, size: 192, elements: !12)
!11 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/tree_sort.c", directory: "/CC-Artifact")
!12 = !{!13, !14, !15}
!13 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !10, file: !11, line: 24, baseType: !7, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !10, file: !11, line: 25, baseType: !9, size: 64, offset: 64)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !10, file: !11, line: 26, baseType: !9, size: 64, offset: 128)
!16 = !{!0}
!17 = !{i32 7, !"Dwarf Version", i32 4}
!18 = !{i32 2, !"Debug Info Version", i32 3}
!19 = !{i32 1, !"wchar_size", i32 4}
!20 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!21 = distinct !DISubprogram(name: "main", scope: !11, file: !11, line: 65, type: !22, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!22 = !DISubroutineType(types: !23)
!23 = !{!7, !7, !24}
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 64)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!26 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!27 = !DILocalVariable(name: "argc", arg: 1, scope: !21, file: !11, line: 65, type: !7)
!28 = !DILocation(line: 65, column: 14, scope: !21)
!29 = !DILocalVariable(name: "argv", arg: 2, scope: !21, file: !11, line: 65, type: !24)
!30 = !DILocation(line: 65, column: 26, scope: !21)
!31 = !DILocation(line: 67, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !21, file: !11, line: 67, column: 9)
!33 = !DILocation(line: 67, column: 14, scope: !32)
!34 = !DILocation(line: 67, column: 9, scope: !21)
!35 = !DILocation(line: 68, column: 9, scope: !36)
!36 = distinct !DILexicalBlock(scope: !32, file: !11, line: 67, column: 20)
!37 = !DILocalVariable(name: "n", scope: !21, file: !11, line: 71, type: !7)
!38 = !DILocation(line: 71, column: 9, scope: !21)
!39 = !DILocation(line: 71, column: 13, scope: !21)
!40 = !DILocation(line: 71, column: 18, scope: !21)
!41 = !DILocalVariable(name: "root", scope: !21, file: !11, line: 74, type: !9)
!42 = !DILocation(line: 74, column: 18, scope: !21)
!43 = !DILocalVariable(name: "i", scope: !44, file: !11, line: 75, type: !7)
!44 = distinct !DILexicalBlock(scope: !21, file: !11, line: 75, column: 5)
!45 = !DILocation(line: 75, column: 14, scope: !44)
!46 = !DILocation(line: 75, column: 10, scope: !44)
!47 = !DILocation(line: 75, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !44, file: !11, line: 75, column: 5)
!49 = !DILocation(line: 75, column: 25, scope: !48)
!50 = !DILocation(line: 75, column: 23, scope: !48)
!51 = !DILocation(line: 75, column: 5, scope: !44)
!52 = !DILocalVariable(name: "value", scope: !53, file: !11, line: 76, type: !7)
!53 = distinct !DILexicalBlock(scope: !48, file: !11, line: 75, column: 33)
!54 = !DILocation(line: 76, column: 13, scope: !53)
!55 = !DILocation(line: 76, column: 26, scope: !53)
!56 = !DILocation(line: 76, column: 31, scope: !53)
!57 = !DILocation(line: 76, column: 33, scope: !53)
!58 = !DILocation(line: 76, column: 21, scope: !53)
!59 = !DILocation(line: 77, column: 27, scope: !53)
!60 = !DILocation(line: 77, column: 33, scope: !53)
!61 = !DILocation(line: 77, column: 16, scope: !53)
!62 = !DILocation(line: 77, column: 14, scope: !53)
!63 = !DILocation(line: 78, column: 14, scope: !64)
!64 = distinct !DILexicalBlock(scope: !53, file: !11, line: 78, column: 13)
!65 = !DILocation(line: 78, column: 13, scope: !53)
!66 = !DILocation(line: 78, column: 20, scope: !64)
!67 = !DILocation(line: 79, column: 5, scope: !53)
!68 = !DILocation(line: 75, column: 28, scope: !48)
!69 = !DILocation(line: 75, column: 5, scope: !48)
!70 = distinct !{!70, !51, !71}
!71 = !DILocation(line: 79, column: 5, scope: !44)
!72 = !DILocalVariable(name: "sorted", scope: !21, file: !11, line: 82, type: !6)
!73 = !DILocation(line: 82, column: 10, scope: !21)
!74 = !DILocation(line: 82, column: 48, scope: !21)
!75 = !DILocation(line: 82, column: 33, scope: !21)
!76 = !DILocation(line: 82, column: 50, scope: !21)
!77 = !DILocation(line: 82, column: 26, scope: !21)
!78 = !DILocation(line: 82, column: 19, scope: !21)
!79 = !DILocation(line: 83, column: 10, scope: !80)
!80 = distinct !DILexicalBlock(scope: !21, file: !11, line: 83, column: 9)
!81 = !DILocation(line: 83, column: 9, scope: !21)
!82 = !DILocation(line: 84, column: 18, scope: !83)
!83 = distinct !DILexicalBlock(scope: !80, file: !11, line: 83, column: 18)
!84 = !DILocation(line: 84, column: 9, scope: !83)
!85 = !DILocation(line: 85, column: 9, scope: !83)
!86 = !DILocalVariable(name: "idx", scope: !21, file: !11, line: 89, type: !7)
!87 = !DILocation(line: 89, column: 9, scope: !21)
!88 = !DILocation(line: 90, column: 17, scope: !21)
!89 = !DILocation(line: 90, column: 23, scope: !21)
!90 = !DILocation(line: 90, column: 5, scope: !21)
!91 = !DILocation(line: 93, column: 9, scope: !92)
!92 = distinct !DILexicalBlock(scope: !21, file: !11, line: 93, column: 9)
!93 = !DILocation(line: 93, column: 11, scope: !92)
!94 = !DILocation(line: 93, column: 9, scope: !21)
!95 = !DILocation(line: 93, column: 25, scope: !92)
!96 = !DILocation(line: 93, column: 23, scope: !92)
!97 = !DILocation(line: 93, column: 16, scope: !92)
!98 = !DILocation(line: 96, column: 14, scope: !21)
!99 = !DILocation(line: 96, column: 5, scope: !21)
!100 = !DILocation(line: 97, column: 10, scope: !21)
!101 = !DILocation(line: 97, column: 5, scope: !21)
!102 = !DILocation(line: 99, column: 5, scope: !21)
!103 = !DILocation(line: 100, column: 5, scope: !21)
!104 = !DILocation(line: 101, column: 1, scope: !21)
!105 = distinct !DISubprogram(name: "bst_insert", scope: !11, file: !11, line: 30, type: !106, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!106 = !DISubroutineType(types: !107)
!107 = !{!9, !9, !7}
!108 = !DILocalVariable(name: "root", arg: 1, scope: !105, file: !11, line: 30, type: !9)
!109 = !DILocation(line: 30, column: 45, scope: !105)
!110 = !DILocalVariable(name: "key", arg: 2, scope: !105, file: !11, line: 30, type: !7)
!111 = !DILocation(line: 30, column: 55, scope: !105)
!112 = !DILocation(line: 32, column: 10, scope: !113)
!113 = distinct !DILexicalBlock(scope: !105, file: !11, line: 32, column: 9)
!114 = !DILocation(line: 32, column: 9, scope: !105)
!115 = !DILocalVariable(name: "node", scope: !116, file: !11, line: 33, type: !9)
!116 = distinct !DILexicalBlock(scope: !113, file: !11, line: 32, column: 16)
!117 = !DILocation(line: 33, column: 22, scope: !116)
!118 = !DILocation(line: 33, column: 44, scope: !116)
!119 = !DILocation(line: 33, column: 29, scope: !116)
!120 = !DILocation(line: 34, column: 14, scope: !121)
!121 = distinct !DILexicalBlock(scope: !116, file: !11, line: 34, column: 13)
!122 = !DILocation(line: 34, column: 13, scope: !116)
!123 = !DILocation(line: 34, column: 20, scope: !121)
!124 = !DILocation(line: 35, column: 21, scope: !116)
!125 = !DILocation(line: 35, column: 9, scope: !116)
!126 = !DILocation(line: 35, column: 15, scope: !116)
!127 = !DILocation(line: 35, column: 19, scope: !116)
!128 = !DILocation(line: 36, column: 9, scope: !116)
!129 = !DILocation(line: 36, column: 15, scope: !116)
!130 = !DILocation(line: 36, column: 20, scope: !116)
!131 = !DILocation(line: 37, column: 9, scope: !116)
!132 = !DILocation(line: 37, column: 15, scope: !116)
!133 = !DILocation(line: 37, column: 21, scope: !116)
!134 = !DILocation(line: 38, column: 16, scope: !116)
!135 = !DILocation(line: 38, column: 9, scope: !116)
!136 = !DILocation(line: 40, column: 9, scope: !137)
!137 = distinct !DILexicalBlock(scope: !105, file: !11, line: 40, column: 9)
!138 = !DILocation(line: 40, column: 15, scope: !137)
!139 = !DILocation(line: 40, column: 21, scope: !137)
!140 = !DILocation(line: 40, column: 13, scope: !137)
!141 = !DILocation(line: 40, column: 9, scope: !105)
!142 = !DILocation(line: 41, column: 34, scope: !137)
!143 = !DILocation(line: 41, column: 40, scope: !137)
!144 = !DILocation(line: 41, column: 47, scope: !137)
!145 = !DILocation(line: 41, column: 23, scope: !137)
!146 = !DILocation(line: 41, column: 9, scope: !137)
!147 = !DILocation(line: 41, column: 15, scope: !137)
!148 = !DILocation(line: 41, column: 21, scope: !137)
!149 = !DILocation(line: 43, column: 34, scope: !137)
!150 = !DILocation(line: 43, column: 40, scope: !137)
!151 = !DILocation(line: 43, column: 47, scope: !137)
!152 = !DILocation(line: 43, column: 23, scope: !137)
!153 = !DILocation(line: 43, column: 9, scope: !137)
!154 = !DILocation(line: 43, column: 15, scope: !137)
!155 = !DILocation(line: 43, column: 21, scope: !137)
!156 = !DILocation(line: 44, column: 12, scope: !105)
!157 = !DILocation(line: 44, column: 5, scope: !105)
!158 = !DILocation(line: 45, column: 1, scope: !105)
!159 = !DILocalVariable(name: "root", arg: 1, scope: !160, file: !11, line: 30, type: !163)
!160 = distinct !DISubprogram(name: "bst_insert", scope: !11, file: !11, line: 30, type: !161, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !169, retainedNodes: !4)
!161 = !DISubroutineType(types: !162)
!162 = !{!163, !163, !7}
!163 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !164, size: 64)
!164 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Node", file: !11, line: 23, size: 192, elements: !165)
!165 = !{!166, !167, !168}
!166 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !164, file: !11, line: 24, baseType: !7, size: 32)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !164, file: !11, line: 25, baseType: !163, size: 64, offset: 64)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !164, file: !11, line: 26, baseType: !163, size: 64, offset: 128)
!169 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !170, globals: !171, splitDebugInlining: false, nameTableKind: None)
!170 = !{!6, !8, !163}
!171 = !{!172}
!172 = !DIGlobalVariableExpression(var: !173, expr: !DIExpression())
!173 = distinct !DIGlobalVariable(name: "result", scope: !169, file: !11, line: 15, type: !7, isLocal: false, isDefinition: true)
!174 = !DILocalVariable(name: "key", arg: 2, scope: !160, file: !11, line: 30, type: !7)
!175 = distinct !DISubprogram(name: "bst_free", scope: !11, file: !11, line: 57, type: !176, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!176 = !DISubroutineType(types: !177)
!177 = !{null, !9}
!178 = !DILocalVariable(name: "root", arg: 1, scope: !175, file: !11, line: 57, type: !9)
!179 = !DILocation(line: 57, column: 35, scope: !175)
!180 = !DILocation(line: 59, column: 10, scope: !181)
!181 = distinct !DILexicalBlock(scope: !175, file: !11, line: 59, column: 9)
!182 = !DILocation(line: 59, column: 9, scope: !175)
!183 = !DILocation(line: 59, column: 16, scope: !181)
!184 = !DILocation(line: 60, column: 14, scope: !175)
!185 = !DILocation(line: 60, column: 20, scope: !175)
!186 = !DILocation(line: 60, column: 5, scope: !175)
!187 = !DILocation(line: 61, column: 14, scope: !175)
!188 = !DILocation(line: 61, column: 20, scope: !175)
!189 = !DILocation(line: 61, column: 5, scope: !175)
!190 = !DILocation(line: 62, column: 10, scope: !175)
!191 = !DILocation(line: 62, column: 5, scope: !175)
!192 = !DILocation(line: 63, column: 1, scope: !175)
!193 = distinct !DISubprogram(name: "bst_inorder", scope: !11, file: !11, line: 48, type: !194, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !4)
!194 = !DISubroutineType(types: !195)
!195 = !{null, !9, !6, !6}
!196 = !DILocalVariable(name: "root", arg: 1, scope: !193, file: !11, line: 48, type: !9)
!197 = !DILocation(line: 48, column: 38, scope: !193)
!198 = !DILocalVariable(name: "arr", arg: 2, scope: !193, file: !11, line: 48, type: !6)
!199 = !DILocation(line: 48, column: 49, scope: !193)
!200 = !DILocalVariable(name: "idx", arg: 3, scope: !193, file: !11, line: 48, type: !6)
!201 = !DILocation(line: 48, column: 59, scope: !193)
!202 = !DILocation(line: 50, column: 10, scope: !203)
!203 = distinct !DILexicalBlock(scope: !193, file: !11, line: 50, column: 9)
!204 = !DILocation(line: 50, column: 9, scope: !193)
!205 = !DILocation(line: 50, column: 16, scope: !203)
!206 = !DILocation(line: 51, column: 17, scope: !193)
!207 = !DILocation(line: 51, column: 23, scope: !193)
!208 = !DILocation(line: 51, column: 30, scope: !193)
!209 = !DILocation(line: 51, column: 35, scope: !193)
!210 = !DILocation(line: 51, column: 5, scope: !193)
!211 = !DILocation(line: 52, column: 21, scope: !193)
!212 = !DILocation(line: 52, column: 27, scope: !193)
!213 = !DILocation(line: 52, column: 5, scope: !193)
!214 = !DILocation(line: 52, column: 11, scope: !193)
!215 = !DILocation(line: 52, column: 15, scope: !193)
!216 = !DILocation(line: 52, column: 19, scope: !193)
!217 = !DILocation(line: 53, column: 17, scope: !193)
!218 = !DILocation(line: 53, column: 23, scope: !193)
!219 = !DILocation(line: 53, column: 30, scope: !193)
!220 = !DILocation(line: 53, column: 35, scope: !193)
!221 = !DILocation(line: 53, column: 5, scope: !193)
!222 = !DILocation(line: 54, column: 1, scope: !193)
!223 = !DILocalVariable(name: "root", arg: 1, scope: !224, file: !11, line: 48, type: !227)
!224 = distinct !DISubprogram(name: "bst_inorder", scope: !11, file: !11, line: 48, type: !225, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !233, retainedNodes: !4)
!225 = !DISubroutineType(types: !226)
!226 = !{null, !227, !6, !6}
!227 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !228, size: 64)
!228 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Node", file: !11, line: 23, size: 192, elements: !229)
!229 = !{!230, !231, !232}
!230 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !228, file: !11, line: 24, baseType: !7, size: 32)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !228, file: !11, line: 25, baseType: !227, size: 64, offset: 64)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !228, file: !11, line: 26, baseType: !227, size: 64, offset: 128)
!233 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !234, globals: !235, splitDebugInlining: false, nameTableKind: None)
!234 = !{!6, !8, !227}
!235 = !{!236}
!236 = !DIGlobalVariableExpression(var: !237, expr: !DIExpression())
!237 = distinct !DIGlobalVariable(name: "result", scope: !233, file: !11, line: 15, type: !7, isLocal: false, isDefinition: true)
!238 = !DILocalVariable(name: "arr", arg: 2, scope: !224, file: !11, line: 48, type: !6)
!239 = !DILocalVariable(name: "idx", arg: 3, scope: !224, file: !11, line: 48, type: !6)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lis.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lis.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @max(i32 %a, i32 %b) #0 !dbg !14 {
entry:
  %a.addr = alloca i32, align 4
  %b.addr = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %a.addr, metadata !17, metadata !DIExpression()), !dbg !18
  store i32 %b, i32* %b.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %b.addr, metadata !19, metadata !DIExpression()), !dbg !20
  %0 = load i32, i32* %a.addr, align 4, !dbg !21
  %1 = load i32, i32* %b.addr, align 4, !dbg !22
  %cmp = icmp sgt i32 %0, %1, !dbg !23
  br i1 %cmp, label %cond.true, label %cond.false, !dbg !24

cond.true:                                        ; preds = %entry
  %2 = load i32, i32* %a.addr, align 4, !dbg !25
  br label %cond.end, !dbg !24

cond.false:                                       ; preds = %entry
  %3 = load i32, i32* %b.addr, align 4, !dbg !26
  br label %cond.end, !dbg !24

cond.end:                                         ; preds = %cond.false, %cond.true
  %cond = phi i32 [ %2, %cond.true ], [ %3, %cond.false ], !dbg !24
  ret i32 %cond, !dbg !27
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !28 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %lis = alloca i32*, align 8
  %i = alloca i32, align 4
  %i14 = alloca i32, align 4
  %j = alloca i32, align 4
  %max_len = alloca i32, align 4
  %i49 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !34, metadata !DIExpression()), !dbg !35
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !36, metadata !DIExpression()), !dbg !37
  %0 = load i32, i32* %argc.addr, align 4, !dbg !38
  %cmp = icmp sle i32 %0, 1, !dbg !40
  br i1 %cmp, label %if.then, label %if.end, !dbg !41

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !42
  br label %return, !dbg !42

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !44, metadata !DIExpression()), !dbg !45
  %1 = load i32, i32* @x.1
  %2 = load i32, i32* @y.2
  %3 = sub i32 %1, 1
  %4 = mul i32 %1, %3
  %5 = urem i32 %4, 2
  %6 = icmp eq i32 %5, 0
  %7 = icmp slt i32 %2, 10
  %8 = or i1 %6, %7
  br i1 %8, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.end, %originalBBalteredBB
  %9 = load i32, i32* %argc.addr, align 4, !dbg !46
  %sub = sub nsw i32 %9, 1, !dbg !47
  store i32 %sub, i32* %n, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !48, metadata !DIExpression()), !dbg !49
  %10 = load i32, i32* %n, align 4, !dbg !50
  %conv = sext i32 %10 to i64, !dbg !50
  %mul = mul i64 %conv, 4, !dbg !51
  %call = call i8* @malloc(i64 %mul), !dbg !52
  %11 = bitcast i8* %call to i32*, !dbg !53
  store i32* %11, i32** %arr, align 8, !dbg !49
  call void @llvm.dbg.declare(metadata i32** %lis, metadata !54, metadata !DIExpression()), !dbg !55
  %12 = load i32, i32* %n, align 4, !dbg !56
  %conv1 = sext i32 %12 to i64, !dbg !56
  %mul2 = mul i64 %conv1, 4, !dbg !57
  %call3 = call i8* @malloc(i64 %mul2), !dbg !58
  %13 = bitcast i8* %call3 to i32*, !dbg !59
  store i32* %13, i32** %lis, align 8, !dbg !55
  %14 = load i32*, i32** %arr, align 8, !dbg !60
  %tobool = icmp ne i32* %14, null, !dbg !60
  %15 = load i32, i32* @x.1
  %16 = load i32, i32* @y.2
  %17 = sub i32 %15, 1
  %18 = mul i32 %15, %17
  %19 = urem i32 %18, 2
  %20 = icmp eq i32 %19, 0
  %21 = icmp slt i32 %16, 10
  %22 = or i1 %20, %21
  br i1 %22, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br i1 %tobool, label %lor.lhs.false, label %if.then5, !dbg !62

lor.lhs.false:                                    ; preds = %originalBBpart2
  %23 = load i32*, i32** %lis, align 8, !dbg !63
  %tobool4 = icmp ne i32* %23, null, !dbg !63
  br i1 %tobool4, label %if.end6, label %if.then5, !dbg !64

if.then5:                                         ; preds = %lor.lhs.false, %originalBBpart2
  store i32 1, i32* %retval, align 4, !dbg !65
  br label %return, !dbg !65

if.end6:                                          ; preds = %lor.lhs.false
  call void @llvm.dbg.declare(metadata i32* %i, metadata !67, metadata !DIExpression()), !dbg !69
  store i32 0, i32* %i, align 4, !dbg !69
  br label %for.cond, !dbg !70

for.cond:                                         ; preds = %for.inc, %if.end6
  %24 = load i32, i32* %i, align 4, !dbg !71
  %25 = load i32, i32* %n, align 4, !dbg !73
  %cmp7 = icmp slt i32 %24, %25, !dbg !74
  br i1 %cmp7, label %for.body, label %for.end, !dbg !75

for.body:                                         ; preds = %for.cond
  %26 = load i8**, i8*** %argv.addr, align 8, !dbg !76
  %27 = load i32, i32* %i, align 4, !dbg !78
  %add = add nsw i32 %27, 1, !dbg !79
  %idxprom = sext i32 %add to i64, !dbg !76
  %arrayidx = getelementptr inbounds i8*, i8** %26, i64 %idxprom, !dbg !76
  %28 = load i8*, i8** %arrayidx, align 8, !dbg !76
  %call9 = call i32 @atoi(i8* %28), !dbg !80
  %29 = load i32*, i32** %arr, align 8, !dbg !81
  %30 = load i32, i32* %i, align 4, !dbg !82
  %idxprom10 = sext i32 %30 to i64, !dbg !81
  %arrayidx11 = getelementptr inbounds i32, i32* %29, i64 %idxprom10, !dbg !81
  store i32 %call9, i32* %arrayidx11, align 4, !dbg !83
  %31 = load i32*, i32** %lis, align 8, !dbg !84
  %32 = load i32, i32* %i, align 4, !dbg !85
  %idxprom12 = sext i32 %32 to i64, !dbg !84
  %arrayidx13 = getelementptr inbounds i32, i32* %31, i64 %idxprom12, !dbg !84
  store i32 1, i32* %arrayidx13, align 4, !dbg !86
  br label %for.inc, !dbg !87

for.inc:                                          ; preds = %for.body
  %33 = load i32, i32* %i, align 4, !dbg !88
  %inc = add nsw i32 %33, 1, !dbg !88
  store i32 %inc, i32* %i, align 4, !dbg !88
  br label %for.cond, !dbg !89, !llvm.loop !90

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %i14, metadata !92, metadata !DIExpression()), !dbg !94
  %34 = load i32, i32* @x.1
  %35 = load i32, i32* @y.2
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBB72, label %originalBB72alteredBB

originalBB72:                                     ; preds = %for.end, %originalBB72alteredBB
  store i32 1, i32* %i14, align 4, !dbg !94
  %42 = load i32, i32* @x.1
  %43 = load i32, i32* @y.2
  %44 = sub i32 %42, 1
  %45 = mul i32 %42, %44
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %43, 10
  %49 = or i1 %47, %48
  br i1 %49, label %originalBBpart274, label %originalBB72alteredBB

originalBBpart274:                                ; preds = %originalBB72
  br label %for.cond15, !dbg !95

for.cond15:                                       ; preds = %for.inc46, %originalBBpart274
  %50 = load i32, i32* %i14, align 4, !dbg !96
  %51 = load i32, i32* %n, align 4, !dbg !98
  %cmp16 = icmp slt i32 %50, %51, !dbg !99
  br i1 %cmp16, label %for.body18, label %for.end48, !dbg !100

for.body18:                                       ; preds = %for.cond15
  call void @llvm.dbg.declare(metadata i32* %j, metadata !101, metadata !DIExpression()), !dbg !104
  store i32 0, i32* %j, align 4, !dbg !104
  br label %for.cond19, !dbg !105

for.cond19:                                       ; preds = %for.inc43, %for.body18
  %52 = load i32, i32* %j, align 4, !dbg !106
  %53 = load i32, i32* %i14, align 4, !dbg !108
  %cmp20 = icmp slt i32 %52, %53, !dbg !109
  br i1 %cmp20, label %for.body22, label %for.end45, !dbg !110

for.body22:                                       ; preds = %for.cond19
  %54 = load i32*, i32** %arr, align 8, !dbg !111
  %55 = load i32, i32* %i14, align 4, !dbg !114
  %idxprom23 = sext i32 %55 to i64, !dbg !111
  %arrayidx24 = getelementptr inbounds i32, i32* %54, i64 %idxprom23, !dbg !111
  %56 = load i32, i32* %arrayidx24, align 4, !dbg !111
  %57 = load i32*, i32** %arr, align 8, !dbg !115
  %58 = load i32, i32* %j, align 4, !dbg !116
  %idxprom25 = sext i32 %58 to i64, !dbg !115
  %arrayidx26 = getelementptr inbounds i32, i32* %57, i64 %idxprom25, !dbg !115
  %59 = load i32, i32* %arrayidx26, align 4, !dbg !115
  %cmp27 = icmp sgt i32 %56, %59, !dbg !117
  br i1 %cmp27, label %land.lhs.true, label %if.end42, !dbg !118

land.lhs.true:                                    ; preds = %for.body22
  %60 = load i32*, i32** %lis, align 8, !dbg !119
  %61 = load i32, i32* %i14, align 4, !dbg !120
  %idxprom29 = sext i32 %61 to i64, !dbg !119
  %arrayidx30 = getelementptr inbounds i32, i32* %60, i64 %idxprom29, !dbg !119
  %62 = load i32, i32* %arrayidx30, align 4, !dbg !119
  %63 = load i32*, i32** %lis, align 8, !dbg !121
  %64 = load i32, i32* %j, align 4, !dbg !122
  %idxprom31 = sext i32 %64 to i64, !dbg !121
  %arrayidx32 = getelementptr inbounds i32, i32* %63, i64 %idxprom31, !dbg !121
  %65 = load i32, i32* %arrayidx32, align 4, !dbg !121
  %add33 = add nsw i32 %65, 1, !dbg !123
  %cmp34 = icmp slt i32 %62, %add33, !dbg !124
  br i1 %cmp34, label %if.then36, label %if.end42, !dbg !125

if.then36:                                        ; preds = %land.lhs.true
  %66 = load i32, i32* @x.1
  %67 = load i32, i32* @y.2
  %68 = sub i32 %66, 1
  %69 = mul i32 %66, %68
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %67, 10
  %73 = or i1 %71, %72
  br i1 %73, label %originalBB76, label %originalBB76alteredBB

originalBB76:                                     ; preds = %if.then36, %originalBB76alteredBB
  %74 = load i32*, i32** %lis, align 8, !dbg !126
  %75 = load i32, i32* %j, align 4, !dbg !128
  %idxprom37 = sext i32 %75 to i64, !dbg !126
  %arrayidx38 = getelementptr inbounds i32, i32* %74, i64 %idxprom37, !dbg !126
  %76 = load i32, i32* %arrayidx38, align 4, !dbg !126
  %add39 = add nsw i32 %76, 1, !dbg !129
  %77 = load i32*, i32** %lis, align 8, !dbg !130
  %78 = load i32, i32* %i14, align 4, !dbg !131
  %idxprom40 = sext i32 %78 to i64, !dbg !130
  %arrayidx41 = getelementptr inbounds i32, i32* %77, i64 %idxprom40, !dbg !130
  store i32 %add39, i32* %arrayidx41, align 4, !dbg !132
  %79 = load i32, i32* @x.1
  %80 = load i32, i32* @y.2
  %81 = sub i32 %79, 1
  %82 = mul i32 %79, %81
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %80, 10
  %86 = or i1 %84, %85
  br i1 %86, label %originalBBpart289, label %originalBB76alteredBB

originalBBpart289:                                ; preds = %originalBB76
  br label %if.end42, !dbg !133

if.end42:                                         ; preds = %originalBBpart289, %land.lhs.true, %for.body22
  br label %for.inc43, !dbg !134

for.inc43:                                        ; preds = %if.end42
  %87 = load i32, i32* %j, align 4, !dbg !135
  %inc44 = add nsw i32 %87, 1, !dbg !135
  store i32 %inc44, i32* %j, align 4, !dbg !135
  br label %for.cond19, !dbg !136, !llvm.loop !137

for.end45:                                        ; preds = %for.cond19
  %88 = load i32, i32* @x.1
  %89 = load i32, i32* @y.2
  %90 = sub i32 %88, 1
  %91 = mul i32 %88, %90
  %92 = urem i32 %91, 2
  %93 = icmp eq i32 %92, 0
  %94 = icmp slt i32 %89, 10
  %95 = or i1 %93, %94
  br i1 %95, label %originalBB91, label %originalBB91alteredBB

originalBB91:                                     ; preds = %for.end45, %originalBB91alteredBB
  %96 = load i32, i32* @x.1
  %97 = load i32, i32* @y.2
  %98 = sub i32 %96, 1
  %99 = mul i32 %96, %98
  %100 = urem i32 %99, 2
  %101 = icmp eq i32 %100, 0
  %102 = icmp slt i32 %97, 10
  %103 = or i1 %101, %102
  br i1 %103, label %originalBBpart293, label %originalBB91alteredBB

originalBBpart293:                                ; preds = %originalBB91
  br label %for.inc46, !dbg !139

for.inc46:                                        ; preds = %originalBBpart293
  %104 = load i32, i32* %i14, align 4, !dbg !140
  %inc47 = add nsw i32 %104, 1, !dbg !140
  store i32 %inc47, i32* %i14, align 4, !dbg !140
  br label %for.cond15, !dbg !141, !llvm.loop !142

for.end48:                                        ; preds = %for.cond15
  call void @llvm.dbg.declare(metadata i32* %max_len, metadata !144, metadata !DIExpression()), !dbg !145
  %105 = load i32, i32* @x.1
  %106 = load i32, i32* @y.2
  %107 = sub i32 %105, 1
  %108 = mul i32 %105, %107
  %109 = urem i32 %108, 2
  %110 = icmp eq i32 %109, 0
  %111 = icmp slt i32 %106, 10
  %112 = or i1 %110, %111
  br i1 %112, label %originalBB95, label %originalBB95alteredBB

originalBB95:                                     ; preds = %for.end48, %originalBB95alteredBB
  store i32 0, i32* %max_len, align 4, !dbg !145
  call void @llvm.dbg.declare(metadata i32* %i49, metadata !146, metadata !DIExpression()), !dbg !148
  store i32 0, i32* %i49, align 4, !dbg !148
  %113 = load i32, i32* @x.1
  %114 = load i32, i32* @y.2
  %115 = sub i32 %113, 1
  %116 = mul i32 %113, %115
  %117 = urem i32 %116, 2
  %118 = icmp eq i32 %117, 0
  %119 = icmp slt i32 %114, 10
  %120 = or i1 %118, %119
  br i1 %120, label %originalBBpart297, label %originalBB95alteredBB

originalBBpart297:                                ; preds = %originalBB95
  br label %for.cond50, !dbg !149

for.cond50:                                       ; preds = %for.inc62, %originalBBpart297
  %121 = load i32, i32* @x.1
  %122 = load i32, i32* @y.2
  %123 = sub i32 %121, 1
  %124 = mul i32 %121, %123
  %125 = urem i32 %124, 2
  %126 = icmp eq i32 %125, 0
  %127 = icmp slt i32 %122, 10
  %128 = or i1 %126, %127
  br i1 %128, label %originalBB99, label %originalBB99alteredBB

originalBB99:                                     ; preds = %for.cond50, %originalBB99alteredBB
  %129 = load i32, i32* %i49, align 4, !dbg !150
  %130 = load i32, i32* %n, align 4, !dbg !152
  %cmp51 = icmp slt i32 %129, %130, !dbg !153
  %131 = load i32, i32* @x.1
  %132 = load i32, i32* @y.2
  %133 = sub i32 %131, 1
  %134 = mul i32 %131, %133
  %135 = urem i32 %134, 2
  %136 = icmp eq i32 %135, 0
  %137 = icmp slt i32 %132, 10
  %138 = or i1 %136, %137
  br i1 %138, label %originalBBpart2101, label %originalBB99alteredBB

originalBBpart2101:                               ; preds = %originalBB99
  br i1 %cmp51, label %for.body53, label %for.end64, !dbg !154

for.body53:                                       ; preds = %originalBBpart2101
  %139 = load i32*, i32** %lis, align 8, !dbg !155
  %140 = load i32, i32* %i49, align 4, !dbg !158
  %idxprom54 = sext i32 %140 to i64, !dbg !155
  %arrayidx55 = getelementptr inbounds i32, i32* %139, i64 %idxprom54, !dbg !155
  %141 = load i32, i32* %arrayidx55, align 4, !dbg !155
  %142 = load i32, i32* %max_len, align 4, !dbg !159
  %cmp56 = icmp sgt i32 %141, %142, !dbg !160
  br i1 %cmp56, label %if.then58, label %if.end61, !dbg !161

if.then58:                                        ; preds = %for.body53
  %143 = load i32*, i32** %lis, align 8, !dbg !162
  %144 = load i32, i32* %i49, align 4, !dbg !164
  %idxprom59 = sext i32 %144 to i64, !dbg !162
  %arrayidx60 = getelementptr inbounds i32, i32* %143, i64 %idxprom59, !dbg !162
  %145 = load i32, i32* %arrayidx60, align 4, !dbg !162
  store i32 %145, i32* %max_len, align 4, !dbg !165
  br label %if.end61, !dbg !166

if.end61:                                         ; preds = %if.then58, %for.body53
  %146 = load i32, i32* @x.1
  %147 = load i32, i32* @y.2
  %148 = sub i32 %146, 1
  %149 = mul i32 %146, %148
  %150 = urem i32 %149, 2
  %151 = icmp eq i32 %150, 0
  %152 = icmp slt i32 %147, 10
  %153 = or i1 %151, %152
  br i1 %153, label %originalBB103, label %originalBB103alteredBB

originalBB103:                                    ; preds = %if.end61, %originalBB103alteredBB
  %154 = load i32, i32* @x.1
  %155 = load i32, i32* @y.2
  %156 = sub i32 %154, 1
  %157 = mul i32 %154, %156
  %158 = urem i32 %157, 2
  %159 = icmp eq i32 %158, 0
  %160 = icmp slt i32 %155, 10
  %161 = or i1 %159, %160
  br i1 %161, label %originalBBpart2105, label %originalBB103alteredBB

originalBBpart2105:                               ; preds = %originalBB103
  br label %for.inc62, !dbg !167

for.inc62:                                        ; preds = %originalBBpart2105
  %162 = load i32, i32* %i49, align 4, !dbg !168
  %inc63 = add nsw i32 %162, 1, !dbg !168
  store i32 %inc63, i32* %i49, align 4, !dbg !168
  br label %for.cond50, !dbg !169, !llvm.loop !170

for.end64:                                        ; preds = %originalBBpart2101
  %163 = load i32, i32* @x.1
  %164 = load i32, i32* @y.2
  %165 = sub i32 %163, 1
  %166 = mul i32 %163, %165
  %167 = urem i32 %166, 2
  %168 = icmp eq i32 %167, 0
  %169 = icmp slt i32 %164, 10
  %170 = or i1 %168, %169
  br i1 %170, label %originalBB107, label %originalBB107alteredBB

originalBB107:                                    ; preds = %for.end64, %originalBB107alteredBB
  %171 = load i32, i32* %max_len, align 4, !dbg !172
  store i32 %171, i32* @result, align 4, !dbg !173
  %172 = load i32*, i32** %arr, align 8, !dbg !174
  %173 = bitcast i32* %172 to i8*, !dbg !174
  call void @free(i8* %173), !dbg !175
  %174 = load i32*, i32** %lis, align 8, !dbg !176
  %175 = bitcast i32* %174 to i8*, !dbg !176
  call void @free(i8* %175), !dbg !177
  %call65 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !178
  store i32 0, i32* %retval, align 4, !dbg !179
  %176 = load i32, i32* @x.1
  %177 = load i32, i32* @y.2
  %178 = sub i32 %176, 1
  %179 = mul i32 %176, %178
  %180 = urem i32 %179, 2
  %181 = icmp eq i32 %180, 0
  %182 = icmp slt i32 %177, 10
  %183 = or i1 %181, %182
  br i1 %183, label %originalBBpart2109, label %originalBB107alteredBB

originalBBpart2109:                               ; preds = %originalBB107
  br label %return, !dbg !179

return:                                           ; preds = %originalBBpart2109, %if.then5, %if.then
  %184 = load i32, i32* %retval, align 4, !dbg !180
  ret i32 %184, !dbg !180

originalBBalteredBB:                              ; preds = %originalBB, %if.end
  %185 = load i32, i32* %argc.addr, align 4, !dbg !46
  %_ = shl i32 %185, 1
  %_66 = shl i32 %185, 1
  %_67 = sub i32 0, %185
  %gen = add i32 %_67, 1
  %subalteredBB = sub nsw i32 %185, 1, !dbg !47
  store i32 %subalteredBB, i32* %n, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata !4, metadata !181, metadata !DIExpression()), !dbg !49
  %186 = load i32, i32* %n, align 4, !dbg !50
  %convalteredBB = sext i32 %186 to i64, !dbg !50
  %_68 = sub i64 0, %convalteredBB
  %gen69 = add i64 %_68, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !51
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !52
  %187 = bitcast i8* %callalteredBB to i32*, !dbg !53
  store i32* %187, i32** %arr, align 8, !dbg !49
  call void @llvm.dbg.declare(metadata !4, metadata !187, metadata !DIExpression()), !dbg !55
  %188 = load i32, i32* %n, align 4, !dbg !56
  %conv1alteredBB = sext i32 %188 to i64, !dbg !56
  %_70 = sub i64 0, %conv1alteredBB
  %gen71 = add i64 %_70, 4
  %mul2alteredBB = mul i64 %conv1alteredBB, 4, !dbg !57
  %call3alteredBB = call i8* @malloc(i64 %mul2alteredBB), !dbg !58
  %189 = bitcast i8* %call3alteredBB to i32*, !dbg !59
  store i32* %189, i32** %lis, align 8, !dbg !55
  %190 = load i32*, i32** %arr, align 8, !dbg !60
  %toboolalteredBB = icmp ne i32* %190, null, !dbg !60
  br label %originalBB

originalBB72alteredBB:                            ; preds = %originalBB72, %for.end
  store i32 1, i32* %i14, align 4, !dbg !94
  br label %originalBB72

originalBB76alteredBB:                            ; preds = %originalBB76, %if.then36
  %191 = load i32*, i32** %lis, align 8, !dbg !126
  %192 = load i32, i32* %j, align 4, !dbg !128
  %idxprom37alteredBB = sext i32 %192 to i64, !dbg !126
  %arrayidx38alteredBB = getelementptr inbounds i32, i32* %191, i64 %idxprom37alteredBB, !dbg !126
  %193 = load i32, i32* %arrayidx38alteredBB, align 4, !dbg !126
  %_77 = shl i32 %193, 1
  %_78 = sub i32 0, %193
  %gen79 = add i32 %_78, 1
  %_80 = sub i32 %193, 1
  %gen81 = mul i32 %_80, 1
  %_82 = sub i32 %193, 1
  %gen83 = mul i32 %_82, 1
  %_84 = sub i32 %193, 1
  %gen85 = mul i32 %_84, 1
  %_86 = sub i32 %193, 1
  %gen87 = mul i32 %_86, 1
  %add39alteredBB = add nsw i32 %193, 1, !dbg !129
  %194 = load i32*, i32** %lis, align 8, !dbg !130
  %195 = load i32, i32* %i14, align 4, !dbg !131
  %idxprom40alteredBB = sext i32 %195 to i64, !dbg !130
  %arrayidx41alteredBB = getelementptr inbounds i32, i32* %194, i64 %idxprom40alteredBB, !dbg !130
  store i32 %add39alteredBB, i32* %arrayidx41alteredBB, align 4, !dbg !132
  br label %originalBB76

originalBB91alteredBB:                            ; preds = %originalBB91, %for.end45
  br label %originalBB91

originalBB95alteredBB:                            ; preds = %originalBB95, %for.end48
  store i32 0, i32* %max_len, align 4, !dbg !145
  call void @llvm.dbg.declare(metadata !4, metadata !188, metadata !DIExpression()), !dbg !148
  store i32 0, i32* %i49, align 4, !dbg !148
  br label %originalBB95

originalBB99alteredBB:                            ; preds = %originalBB99, %for.cond50
  %196 = load i32, i32* %i49, align 4, !dbg !150
  %197 = load i32, i32* %n, align 4, !dbg !152
  %cmp51alteredBB = icmp slt i32 %196, %197, !dbg !153
  br label %originalBB99

originalBB103alteredBB:                           ; preds = %originalBB103, %if.end61
  br label %originalBB103

originalBB107alteredBB:                           ; preds = %originalBB107, %for.end64
  %198 = load i32, i32* %max_len, align 4, !dbg !172
  store i32 %198, i32* @result, align 4, !dbg !173
  %199 = load i32*, i32** %arr, align 8, !dbg !174
  %200 = bitcast i32* %199 to i8*, !dbg !174
  call void @free(i8* %200), !dbg !175
  %201 = load i32*, i32** %lis, align 8, !dbg !176
  %202 = bitcast i32* %201 to i8*, !dbg !176
  call void @free(i8* %202), !dbg !177
  %call65alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !178
  store i32 0, i32* %retval, align 4, !dbg !179
  br label %originalBB107
}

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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/lis.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/lis.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "max", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !7}
!17 = !DILocalVariable(name: "a", arg: 1, scope: !14, file: !9, line: 25, type: !7)
!18 = !DILocation(line: 25, column: 13, scope: !14)
!19 = !DILocalVariable(name: "b", arg: 2, scope: !14, file: !9, line: 25, type: !7)
!20 = !DILocation(line: 25, column: 20, scope: !14)
!21 = !DILocation(line: 26, column: 13, scope: !14)
!22 = !DILocation(line: 26, column: 17, scope: !14)
!23 = !DILocation(line: 26, column: 15, scope: !14)
!24 = !DILocation(line: 26, column: 12, scope: !14)
!25 = !DILocation(line: 26, column: 22, scope: !14)
!26 = !DILocation(line: 26, column: 26, scope: !14)
!27 = !DILocation(line: 26, column: 5, scope: !14)
!28 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 29, type: !29, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!29 = !DISubroutineType(types: !30)
!30 = !{!7, !7, !31}
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!33 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!34 = !DILocalVariable(name: "argc", arg: 1, scope: !28, file: !9, line: 29, type: !7)
!35 = !DILocation(line: 29, column: 14, scope: !28)
!36 = !DILocalVariable(name: "argv", arg: 2, scope: !28, file: !9, line: 29, type: !31)
!37 = !DILocation(line: 29, column: 26, scope: !28)
!38 = !DILocation(line: 30, column: 9, scope: !39)
!39 = distinct !DILexicalBlock(scope: !28, file: !9, line: 30, column: 9)
!40 = !DILocation(line: 30, column: 14, scope: !39)
!41 = !DILocation(line: 30, column: 9, scope: !28)
!42 = !DILocation(line: 31, column: 9, scope: !43)
!43 = distinct !DILexicalBlock(scope: !39, file: !9, line: 30, column: 20)
!44 = !DILocalVariable(name: "n", scope: !28, file: !9, line: 34, type: !7)
!45 = !DILocation(line: 34, column: 9, scope: !28)
!46 = !DILocation(line: 34, column: 13, scope: !28)
!47 = !DILocation(line: 34, column: 18, scope: !28)
!48 = !DILocalVariable(name: "arr", scope: !28, file: !9, line: 35, type: !6)
!49 = !DILocation(line: 35, column: 10, scope: !28)
!50 = !DILocation(line: 35, column: 30, scope: !28)
!51 = !DILocation(line: 35, column: 32, scope: !28)
!52 = !DILocation(line: 35, column: 23, scope: !28)
!53 = !DILocation(line: 35, column: 16, scope: !28)
!54 = !DILocalVariable(name: "lis", scope: !28, file: !9, line: 36, type: !6)
!55 = !DILocation(line: 36, column: 10, scope: !28)
!56 = !DILocation(line: 36, column: 30, scope: !28)
!57 = !DILocation(line: 36, column: 32, scope: !28)
!58 = !DILocation(line: 36, column: 23, scope: !28)
!59 = !DILocation(line: 36, column: 16, scope: !28)
!60 = !DILocation(line: 37, column: 10, scope: !61)
!61 = distinct !DILexicalBlock(scope: !28, file: !9, line: 37, column: 9)
!62 = !DILocation(line: 37, column: 14, scope: !61)
!63 = !DILocation(line: 37, column: 18, scope: !61)
!64 = !DILocation(line: 37, column: 9, scope: !28)
!65 = !DILocation(line: 38, column: 9, scope: !66)
!66 = distinct !DILexicalBlock(scope: !61, file: !9, line: 37, column: 23)
!67 = !DILocalVariable(name: "i", scope: !68, file: !9, line: 41, type: !7)
!68 = distinct !DILexicalBlock(scope: !28, file: !9, line: 41, column: 5)
!69 = !DILocation(line: 41, column: 14, scope: !68)
!70 = !DILocation(line: 41, column: 10, scope: !68)
!71 = !DILocation(line: 41, column: 21, scope: !72)
!72 = distinct !DILexicalBlock(scope: !68, file: !9, line: 41, column: 5)
!73 = !DILocation(line: 41, column: 25, scope: !72)
!74 = !DILocation(line: 41, column: 23, scope: !72)
!75 = !DILocation(line: 41, column: 5, scope: !68)
!76 = !DILocation(line: 42, column: 23, scope: !77)
!77 = distinct !DILexicalBlock(scope: !72, file: !9, line: 41, column: 33)
!78 = !DILocation(line: 42, column: 28, scope: !77)
!79 = !DILocation(line: 42, column: 30, scope: !77)
!80 = !DILocation(line: 42, column: 18, scope: !77)
!81 = !DILocation(line: 42, column: 9, scope: !77)
!82 = !DILocation(line: 42, column: 13, scope: !77)
!83 = !DILocation(line: 42, column: 16, scope: !77)
!84 = !DILocation(line: 43, column: 9, scope: !77)
!85 = !DILocation(line: 43, column: 13, scope: !77)
!86 = !DILocation(line: 43, column: 16, scope: !77)
!87 = !DILocation(line: 44, column: 5, scope: !77)
!88 = !DILocation(line: 41, column: 28, scope: !72)
!89 = !DILocation(line: 41, column: 5, scope: !72)
!90 = distinct !{!90, !75, !91}
!91 = !DILocation(line: 44, column: 5, scope: !68)
!92 = !DILocalVariable(name: "i", scope: !93, file: !9, line: 46, type: !7)
!93 = distinct !DILexicalBlock(scope: !28, file: !9, line: 46, column: 5)
!94 = !DILocation(line: 46, column: 14, scope: !93)
!95 = !DILocation(line: 46, column: 10, scope: !93)
!96 = !DILocation(line: 46, column: 21, scope: !97)
!97 = distinct !DILexicalBlock(scope: !93, file: !9, line: 46, column: 5)
!98 = !DILocation(line: 46, column: 25, scope: !97)
!99 = !DILocation(line: 46, column: 23, scope: !97)
!100 = !DILocation(line: 46, column: 5, scope: !93)
!101 = !DILocalVariable(name: "j", scope: !102, file: !9, line: 47, type: !7)
!102 = distinct !DILexicalBlock(scope: !103, file: !9, line: 47, column: 9)
!103 = distinct !DILexicalBlock(scope: !97, file: !9, line: 46, column: 33)
!104 = !DILocation(line: 47, column: 18, scope: !102)
!105 = !DILocation(line: 47, column: 14, scope: !102)
!106 = !DILocation(line: 47, column: 25, scope: !107)
!107 = distinct !DILexicalBlock(scope: !102, file: !9, line: 47, column: 9)
!108 = !DILocation(line: 47, column: 29, scope: !107)
!109 = !DILocation(line: 47, column: 27, scope: !107)
!110 = !DILocation(line: 47, column: 9, scope: !102)
!111 = !DILocation(line: 48, column: 17, scope: !112)
!112 = distinct !DILexicalBlock(scope: !113, file: !9, line: 48, column: 17)
!113 = distinct !DILexicalBlock(scope: !107, file: !9, line: 47, column: 37)
!114 = !DILocation(line: 48, column: 21, scope: !112)
!115 = !DILocation(line: 48, column: 26, scope: !112)
!116 = !DILocation(line: 48, column: 30, scope: !112)
!117 = !DILocation(line: 48, column: 24, scope: !112)
!118 = !DILocation(line: 48, column: 33, scope: !112)
!119 = !DILocation(line: 48, column: 36, scope: !112)
!120 = !DILocation(line: 48, column: 40, scope: !112)
!121 = !DILocation(line: 48, column: 45, scope: !112)
!122 = !DILocation(line: 48, column: 49, scope: !112)
!123 = !DILocation(line: 48, column: 52, scope: !112)
!124 = !DILocation(line: 48, column: 43, scope: !112)
!125 = !DILocation(line: 48, column: 17, scope: !113)
!126 = !DILocation(line: 49, column: 26, scope: !127)
!127 = distinct !DILexicalBlock(scope: !112, file: !9, line: 48, column: 57)
!128 = !DILocation(line: 49, column: 30, scope: !127)
!129 = !DILocation(line: 49, column: 33, scope: !127)
!130 = !DILocation(line: 49, column: 17, scope: !127)
!131 = !DILocation(line: 49, column: 21, scope: !127)
!132 = !DILocation(line: 49, column: 24, scope: !127)
!133 = !DILocation(line: 50, column: 13, scope: !127)
!134 = !DILocation(line: 51, column: 9, scope: !113)
!135 = !DILocation(line: 47, column: 32, scope: !107)
!136 = !DILocation(line: 47, column: 9, scope: !107)
!137 = distinct !{!137, !110, !138}
!138 = !DILocation(line: 51, column: 9, scope: !102)
!139 = !DILocation(line: 52, column: 5, scope: !103)
!140 = !DILocation(line: 46, column: 28, scope: !97)
!141 = !DILocation(line: 46, column: 5, scope: !97)
!142 = distinct !{!142, !100, !143}
!143 = !DILocation(line: 52, column: 5, scope: !93)
!144 = !DILocalVariable(name: "max_len", scope: !28, file: !9, line: 54, type: !7)
!145 = !DILocation(line: 54, column: 9, scope: !28)
!146 = !DILocalVariable(name: "i", scope: !147, file: !9, line: 55, type: !7)
!147 = distinct !DILexicalBlock(scope: !28, file: !9, line: 55, column: 5)
!148 = !DILocation(line: 55, column: 14, scope: !147)
!149 = !DILocation(line: 55, column: 10, scope: !147)
!150 = !DILocation(line: 55, column: 21, scope: !151)
!151 = distinct !DILexicalBlock(scope: !147, file: !9, line: 55, column: 5)
!152 = !DILocation(line: 55, column: 25, scope: !151)
!153 = !DILocation(line: 55, column: 23, scope: !151)
!154 = !DILocation(line: 55, column: 5, scope: !147)
!155 = !DILocation(line: 56, column: 13, scope: !156)
!156 = distinct !DILexicalBlock(scope: !157, file: !9, line: 56, column: 13)
!157 = distinct !DILexicalBlock(scope: !151, file: !9, line: 55, column: 33)
!158 = !DILocation(line: 56, column: 17, scope: !156)
!159 = !DILocation(line: 56, column: 22, scope: !156)
!160 = !DILocation(line: 56, column: 20, scope: !156)
!161 = !DILocation(line: 56, column: 13, scope: !157)
!162 = !DILocation(line: 57, column: 23, scope: !163)
!163 = distinct !DILexicalBlock(scope: !156, file: !9, line: 56, column: 31)
!164 = !DILocation(line: 57, column: 27, scope: !163)
!165 = !DILocation(line: 57, column: 21, scope: !163)
!166 = !DILocation(line: 58, column: 9, scope: !163)
!167 = !DILocation(line: 59, column: 5, scope: !157)
!168 = !DILocation(line: 55, column: 28, scope: !151)
!169 = !DILocation(line: 55, column: 5, scope: !151)
!170 = distinct !{!170, !154, !171}
!171 = !DILocation(line: 59, column: 5, scope: !147)
!172 = !DILocation(line: 61, column: 14, scope: !28)
!173 = !DILocation(line: 61, column: 12, scope: !28)
!174 = !DILocation(line: 63, column: 10, scope: !28)
!175 = !DILocation(line: 63, column: 5, scope: !28)
!176 = !DILocation(line: 64, column: 10, scope: !28)
!177 = !DILocation(line: 64, column: 5, scope: !28)
!178 = !DILocation(line: 66, column: 5, scope: !28)
!179 = !DILocation(line: 67, column: 5, scope: !28)
!180 = !DILocation(line: 68, column: 1, scope: !28)
!181 = !DILocalVariable(name: "arr", scope: !182, file: !9, line: 35, type: !6)
!182 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 29, type: !29, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !183, retainedNodes: !4)
!183 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !184, splitDebugInlining: false, nameTableKind: None)
!184 = !{!185}
!185 = !DIGlobalVariableExpression(var: !186, expr: !DIExpression())
!186 = distinct !DIGlobalVariable(name: "result", scope: !183, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)
!187 = !DILocalVariable(name: "lis", scope: !182, file: !9, line: 36, type: !6)
!188 = !DILocalVariable(name: "i", scope: !189, file: !9, line: 55, type: !7)
!189 = distinct !DILexicalBlock(scope: !190, file: !9, line: 55, column: 5)
!190 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 29, type: !29, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !191, retainedNodes: !4)
!191 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !192, splitDebugInlining: false, nameTableKind: None)
!192 = !{!193}
!193 = !DIGlobalVariableExpression(var: !194, expr: !DIExpression())
!194 = distinct !DIGlobalVariable(name: "result", scope: !191, file: !9, line: 18, type: !7, isLocal: false, isDefinition: true)

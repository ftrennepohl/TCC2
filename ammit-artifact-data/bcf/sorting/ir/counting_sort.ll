; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/counting_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/counting_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %max = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %count = alloca i32*, align 8
  %i23 = alloca i32, align 4
  %i33 = alloca i32, align 4
  %idx = alloca i32, align 4
  %i46 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  %cmp = icmp sle i32 %0, 1, !dbg !27
  br i1 %cmp, label %if.then, label %if.end, !dbg !28

if.then:                                          ; preds = %entry
  store i32 1, i32* %retval, align 4, !dbg !29
  br label %return, !dbg !29

if.end:                                           ; preds = %entry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !31, metadata !DIExpression()), !dbg !32
  %1 = load i32, i32* %argc.addr, align 4, !dbg !33
  %sub = sub nsw i32 %1, 1, !dbg !34
  store i32 %sub, i32* %n, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32** %data, metadata !35, metadata !DIExpression()), !dbg !36
  %2 = load i32, i32* %n, align 4, !dbg !37
  %conv = sext i32 %2 to i64, !dbg !38
  %mul = mul i64 %conv, 4, !dbg !39
  %call = call i8* @malloc(i64 %mul), !dbg !40
  %3 = bitcast i8* %call to i32*, !dbg !41
  store i32* %3, i32** %data, align 8, !dbg !36
  %4 = load i32*, i32** %data, align 8, !dbg !42
  %tobool = icmp ne i32* %4, null, !dbg !42
  br i1 %tobool, label %if.end2, label %if.then1, !dbg !44

if.then1:                                         ; preds = %if.end
  %5 = load i32, i32* @x
  %6 = load i32, i32* @y
  %7 = sub i32 %5, 1
  %8 = mul i32 %5, %7
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %6, 10
  %12 = or i1 %10, %11
  br i1 %12, label %originalBB, label %originalBBalteredBB

originalBB:                                       ; preds = %if.then1, %originalBBalteredBB
  store i32 1, i32* %retval, align 4, !dbg !45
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
  br label %return, !dbg !45

if.end2:                                          ; preds = %if.end
  call void @llvm.dbg.declare(metadata i32* %max, metadata !46, metadata !DIExpression()), !dbg !47
  %21 = load i32, i32* @x
  %22 = load i32, i32* @y
  %23 = sub i32 %21, 1
  %24 = mul i32 %21, %23
  %25 = urem i32 %24, 2
  %26 = icmp eq i32 %25, 0
  %27 = icmp slt i32 %22, 10
  %28 = or i1 %26, %27
  br i1 %28, label %originalBB65, label %originalBB65alteredBB

originalBB65:                                     ; preds = %if.end2, %originalBB65alteredBB
  store i32 0, i32* %max, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata i32* %i, metadata !48, metadata !DIExpression()), !dbg !50
  store i32 0, i32* %i, align 4, !dbg !50
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 %29, 1
  %32 = mul i32 %29, %31
  %33 = urem i32 %32, 2
  %34 = icmp eq i32 %33, 0
  %35 = icmp slt i32 %30, 10
  %36 = or i1 %34, %35
  br i1 %36, label %originalBBpart267, label %originalBB65alteredBB

originalBBpart267:                                ; preds = %originalBB65
  br label %for.cond, !dbg !51

for.cond:                                         ; preds = %originalBBpart284, %originalBBpart267
  %37 = load i32, i32* %i, align 4, !dbg !52
  %38 = load i32, i32* %n, align 4, !dbg !54
  %cmp3 = icmp slt i32 %37, %38, !dbg !55
  br i1 %cmp3, label %for.body, label %for.end, !dbg !56

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %value, metadata !57, metadata !DIExpression()), !dbg !59
  %39 = load i8**, i8*** %argv.addr, align 8, !dbg !60
  %40 = load i32, i32* %i, align 4, !dbg !61
  %add = add nsw i32 %40, 1, !dbg !62
  %idxprom = sext i32 %add to i64, !dbg !60
  %arrayidx = getelementptr inbounds i8*, i8** %39, i64 %idxprom, !dbg !60
  %41 = load i8*, i8** %arrayidx, align 8, !dbg !60
  %call5 = call i32 @atoi(i8* %41), !dbg !63
  store i32 %call5, i32* %value, align 4, !dbg !59
  %42 = load i32, i32* %value, align 4, !dbg !64
  %cmp6 = icmp slt i32 %42, 0, !dbg !66
  br i1 %cmp6, label %if.then8, label %if.end9, !dbg !67

if.then8:                                         ; preds = %for.body
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBB69, label %originalBB69alteredBB

originalBB69:                                     ; preds = %if.then8, %originalBB69alteredBB
  %51 = load i32*, i32** %data, align 8, !dbg !68
  %52 = bitcast i32* %51 to i8*, !dbg !68
  call void @free(i8* %52), !dbg !70
  store i32 1, i32* %retval, align 4, !dbg !71
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = sub i32 %53, 1
  %56 = mul i32 %53, %55
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %54, 10
  %60 = or i1 %58, %59
  br i1 %60, label %originalBBpart271, label %originalBB69alteredBB

originalBBpart271:                                ; preds = %originalBB69
  br label %return, !dbg !71

if.end9:                                          ; preds = %for.body
  %61 = load i32, i32* %value, align 4, !dbg !72
  %62 = load i32*, i32** %data, align 8, !dbg !73
  %63 = load i32, i32* %i, align 4, !dbg !74
  %idxprom10 = sext i32 %63 to i64, !dbg !73
  %arrayidx11 = getelementptr inbounds i32, i32* %62, i64 %idxprom10, !dbg !73
  store i32 %61, i32* %arrayidx11, align 4, !dbg !75
  %64 = load i32, i32* %value, align 4, !dbg !76
  %65 = load i32, i32* %max, align 4, !dbg !78
  %cmp12 = icmp sgt i32 %64, %65, !dbg !79
  br i1 %cmp12, label %if.then14, label %if.end15, !dbg !80

if.then14:                                        ; preds = %if.end9
  %66 = load i32, i32* %value, align 4, !dbg !81
  store i32 %66, i32* %max, align 4, !dbg !82
  br label %if.end15, !dbg !83

if.end15:                                         ; preds = %if.then14, %if.end9
  br label %for.inc, !dbg !84

for.inc:                                          ; preds = %if.end15
  %67 = load i32, i32* @x
  %68 = load i32, i32* @y
  %69 = sub i32 %67, 1
  %70 = mul i32 %67, %69
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %68, 10
  %74 = or i1 %72, %73
  br i1 %74, label %originalBB73, label %originalBB73alteredBB

originalBB73:                                     ; preds = %for.inc, %originalBB73alteredBB
  %75 = load i32, i32* %i, align 4, !dbg !85
  %inc = add nsw i32 %75, 1, !dbg !85
  store i32 %inc, i32* %i, align 4, !dbg !85
  %76 = load i32, i32* @x
  %77 = load i32, i32* @y
  %78 = sub i32 %76, 1
  %79 = mul i32 %76, %78
  %80 = urem i32 %79, 2
  %81 = icmp eq i32 %80, 0
  %82 = icmp slt i32 %77, 10
  %83 = or i1 %81, %82
  br i1 %83, label %originalBBpart284, label %originalBB73alteredBB

originalBBpart284:                                ; preds = %originalBB73
  br label %for.cond, !dbg !86, !llvm.loop !87

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32** %count, metadata !89, metadata !DIExpression()), !dbg !90
  %84 = load i32, i32* %max, align 4, !dbg !91
  %add16 = add nsw i32 %84, 1, !dbg !92
  %conv17 = sext i32 %add16 to i64, !dbg !93
  %mul18 = mul i64 %conv17, 4, !dbg !94
  %call19 = call i8* @malloc(i64 %mul18), !dbg !95
  %85 = bitcast i8* %call19 to i32*, !dbg !96
  store i32* %85, i32** %count, align 8, !dbg !90
  %86 = load i32*, i32** %count, align 8, !dbg !97
  %tobool20 = icmp ne i32* %86, null, !dbg !97
  br i1 %tobool20, label %if.end22, label %if.then21, !dbg !99

if.then21:                                        ; preds = %for.end
  %87 = load i32, i32* @x
  %88 = load i32, i32* @y
  %89 = sub i32 %87, 1
  %90 = mul i32 %87, %89
  %91 = urem i32 %90, 2
  %92 = icmp eq i32 %91, 0
  %93 = icmp slt i32 %88, 10
  %94 = or i1 %92, %93
  br i1 %94, label %originalBB86, label %originalBB86alteredBB

originalBB86:                                     ; preds = %if.then21, %originalBB86alteredBB
  %95 = load i32*, i32** %data, align 8, !dbg !100
  %96 = bitcast i32* %95 to i8*, !dbg !100
  call void @free(i8* %96), !dbg !102
  store i32 1, i32* %retval, align 4, !dbg !103
  %97 = load i32, i32* @x
  %98 = load i32, i32* @y
  %99 = sub i32 %97, 1
  %100 = mul i32 %97, %99
  %101 = urem i32 %100, 2
  %102 = icmp eq i32 %101, 0
  %103 = icmp slt i32 %98, 10
  %104 = or i1 %102, %103
  br i1 %104, label %originalBBpart288, label %originalBB86alteredBB

originalBBpart288:                                ; preds = %originalBB86
  br label %return, !dbg !103

if.end22:                                         ; preds = %for.end
  call void @llvm.dbg.declare(metadata i32* %i23, metadata !104, metadata !DIExpression()), !dbg !106
  store i32 0, i32* %i23, align 4, !dbg !106
  br label %for.cond24, !dbg !107

for.cond24:                                       ; preds = %originalBBpart2102, %if.end22
  %105 = load i32, i32* @x
  %106 = load i32, i32* @y
  %107 = sub i32 %105, 1
  %108 = mul i32 %105, %107
  %109 = urem i32 %108, 2
  %110 = icmp eq i32 %109, 0
  %111 = icmp slt i32 %106, 10
  %112 = or i1 %110, %111
  br i1 %112, label %originalBB90, label %originalBB90alteredBB

originalBB90:                                     ; preds = %for.cond24, %originalBB90alteredBB
  %113 = load i32, i32* %i23, align 4, !dbg !108
  %114 = load i32, i32* %max, align 4, !dbg !110
  %cmp25 = icmp sle i32 %113, %114, !dbg !111
  %115 = load i32, i32* @x
  %116 = load i32, i32* @y
  %117 = sub i32 %115, 1
  %118 = mul i32 %115, %117
  %119 = urem i32 %118, 2
  %120 = icmp eq i32 %119, 0
  %121 = icmp slt i32 %116, 10
  %122 = or i1 %120, %121
  br i1 %122, label %originalBBpart292, label %originalBB90alteredBB

originalBBpart292:                                ; preds = %originalBB90
  br i1 %cmp25, label %for.body27, label %for.end32, !dbg !112

for.body27:                                       ; preds = %originalBBpart292
  %123 = load i32*, i32** %count, align 8, !dbg !113
  %124 = load i32, i32* %i23, align 4, !dbg !114
  %idxprom28 = sext i32 %124 to i64, !dbg !113
  %arrayidx29 = getelementptr inbounds i32, i32* %123, i64 %idxprom28, !dbg !113
  store i32 0, i32* %arrayidx29, align 4, !dbg !115
  br label %for.inc30, !dbg !113

for.inc30:                                        ; preds = %for.body27
  %125 = load i32, i32* @x
  %126 = load i32, i32* @y
  %127 = sub i32 %125, 1
  %128 = mul i32 %125, %127
  %129 = urem i32 %128, 2
  %130 = icmp eq i32 %129, 0
  %131 = icmp slt i32 %126, 10
  %132 = or i1 %130, %131
  br i1 %132, label %originalBB94, label %originalBB94alteredBB

originalBB94:                                     ; preds = %for.inc30, %originalBB94alteredBB
  %133 = load i32, i32* %i23, align 4, !dbg !116
  %inc31 = add nsw i32 %133, 1, !dbg !116
  store i32 %inc31, i32* %i23, align 4, !dbg !116
  %134 = load i32, i32* @x
  %135 = load i32, i32* @y
  %136 = sub i32 %134, 1
  %137 = mul i32 %134, %136
  %138 = urem i32 %137, 2
  %139 = icmp eq i32 %138, 0
  %140 = icmp slt i32 %135, 10
  %141 = or i1 %139, %140
  br i1 %141, label %originalBBpart2102, label %originalBB94alteredBB

originalBBpart2102:                               ; preds = %originalBB94
  br label %for.cond24, !dbg !117, !llvm.loop !118

for.end32:                                        ; preds = %originalBBpart292
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !120, metadata !DIExpression()), !dbg !122
  store i32 0, i32* %i33, align 4, !dbg !122
  br label %for.cond34, !dbg !123

for.cond34:                                       ; preds = %for.inc43, %for.end32
  %142 = load i32, i32* @x
  %143 = load i32, i32* @y
  %144 = sub i32 %142, 1
  %145 = mul i32 %142, %144
  %146 = urem i32 %145, 2
  %147 = icmp eq i32 %146, 0
  %148 = icmp slt i32 %143, 10
  %149 = or i1 %147, %148
  br i1 %149, label %originalBB104, label %originalBB104alteredBB

originalBB104:                                    ; preds = %for.cond34, %originalBB104alteredBB
  %150 = load i32, i32* %i33, align 4, !dbg !124
  %151 = load i32, i32* %n, align 4, !dbg !126
  %cmp35 = icmp slt i32 %150, %151, !dbg !127
  %152 = load i32, i32* @x
  %153 = load i32, i32* @y
  %154 = sub i32 %152, 1
  %155 = mul i32 %152, %154
  %156 = urem i32 %155, 2
  %157 = icmp eq i32 %156, 0
  %158 = icmp slt i32 %153, 10
  %159 = or i1 %157, %158
  br i1 %159, label %originalBBpart2106, label %originalBB104alteredBB

originalBBpart2106:                               ; preds = %originalBB104
  br i1 %cmp35, label %for.body37, label %for.end45, !dbg !128

for.body37:                                       ; preds = %originalBBpart2106
  %160 = load i32, i32* @x
  %161 = load i32, i32* @y
  %162 = sub i32 %160, 1
  %163 = mul i32 %160, %162
  %164 = urem i32 %163, 2
  %165 = icmp eq i32 %164, 0
  %166 = icmp slt i32 %161, 10
  %167 = or i1 %165, %166
  br i1 %167, label %originalBB108, label %originalBB108alteredBB

originalBB108:                                    ; preds = %for.body37, %originalBB108alteredBB
  %168 = load i32*, i32** %count, align 8, !dbg !129
  %169 = load i32*, i32** %data, align 8, !dbg !130
  %170 = load i32, i32* %i33, align 4, !dbg !131
  %idxprom38 = sext i32 %170 to i64, !dbg !130
  %arrayidx39 = getelementptr inbounds i32, i32* %169, i64 %idxprom38, !dbg !130
  %171 = load i32, i32* %arrayidx39, align 4, !dbg !130
  %idxprom40 = sext i32 %171 to i64, !dbg !129
  %arrayidx41 = getelementptr inbounds i32, i32* %168, i64 %idxprom40, !dbg !129
  %172 = load i32, i32* %arrayidx41, align 4, !dbg !132
  %inc42 = add nsw i32 %172, 1, !dbg !132
  store i32 %inc42, i32* %arrayidx41, align 4, !dbg !132
  %173 = load i32, i32* @x
  %174 = load i32, i32* @y
  %175 = sub i32 %173, 1
  %176 = mul i32 %173, %175
  %177 = urem i32 %176, 2
  %178 = icmp eq i32 %177, 0
  %179 = icmp slt i32 %174, 10
  %180 = or i1 %178, %179
  br i1 %180, label %originalBBpart2121, label %originalBB108alteredBB

originalBBpart2121:                               ; preds = %originalBB108
  br label %for.inc43, !dbg !129

for.inc43:                                        ; preds = %originalBBpart2121
  %181 = load i32, i32* %i33, align 4, !dbg !133
  %inc44 = add nsw i32 %181, 1, !dbg !133
  store i32 %inc44, i32* %i33, align 4, !dbg !133
  br label %for.cond34, !dbg !134, !llvm.loop !135

for.end45:                                        ; preds = %originalBBpart2106
  call void @llvm.dbg.declare(metadata i32* %idx, metadata !137, metadata !DIExpression()), !dbg !138
  %182 = load i32, i32* @x
  %183 = load i32, i32* @y
  %184 = sub i32 %182, 1
  %185 = mul i32 %182, %184
  %186 = urem i32 %185, 2
  %187 = icmp eq i32 %186, 0
  %188 = icmp slt i32 %183, 10
  %189 = or i1 %187, %188
  br i1 %189, label %originalBB123, label %originalBB123alteredBB

originalBB123:                                    ; preds = %for.end45, %originalBB123alteredBB
  store i32 0, i32* %idx, align 4, !dbg !138
  call void @llvm.dbg.declare(metadata i32* %i46, metadata !139, metadata !DIExpression()), !dbg !141
  store i32 0, i32* %i46, align 4, !dbg !141
  %190 = load i32, i32* @x
  %191 = load i32, i32* @y
  %192 = sub i32 %190, 1
  %193 = mul i32 %190, %192
  %194 = urem i32 %193, 2
  %195 = icmp eq i32 %194, 0
  %196 = icmp slt i32 %191, 10
  %197 = or i1 %195, %196
  br i1 %197, label %originalBBpart2125, label %originalBB123alteredBB

originalBBpart2125:                               ; preds = %originalBB123
  br label %for.cond47, !dbg !142

for.cond47:                                       ; preds = %for.inc60, %originalBBpart2125
  %198 = load i32, i32* @x
  %199 = load i32, i32* @y
  %200 = sub i32 %198, 1
  %201 = mul i32 %198, %200
  %202 = urem i32 %201, 2
  %203 = icmp eq i32 %202, 0
  %204 = icmp slt i32 %199, 10
  %205 = or i1 %203, %204
  br i1 %205, label %originalBB127, label %originalBB127alteredBB

originalBB127:                                    ; preds = %for.cond47, %originalBB127alteredBB
  %206 = load i32, i32* %i46, align 4, !dbg !143
  %207 = load i32, i32* %max, align 4, !dbg !145
  %cmp48 = icmp sle i32 %206, %207, !dbg !146
  %208 = load i32, i32* @x
  %209 = load i32, i32* @y
  %210 = sub i32 %208, 1
  %211 = mul i32 %208, %210
  %212 = urem i32 %211, 2
  %213 = icmp eq i32 %212, 0
  %214 = icmp slt i32 %209, 10
  %215 = or i1 %213, %214
  br i1 %215, label %originalBBpart2129, label %originalBB127alteredBB

originalBBpart2129:                               ; preds = %originalBB127
  br i1 %cmp48, label %for.body50, label %for.end62, !dbg !147

for.body50:                                       ; preds = %originalBBpart2129
  br label %while.cond, !dbg !148

while.cond:                                       ; preds = %while.body, %for.body50
  %216 = load i32, i32* @x
  %217 = load i32, i32* @y
  %218 = sub i32 %216, 1
  %219 = mul i32 %216, %218
  %220 = urem i32 %219, 2
  %221 = icmp eq i32 %220, 0
  %222 = icmp slt i32 %217, 10
  %223 = or i1 %221, %222
  br i1 %223, label %originalBB131, label %originalBB131alteredBB

originalBB131:                                    ; preds = %while.cond, %originalBB131alteredBB
  %224 = load i32*, i32** %count, align 8, !dbg !150
  %225 = load i32, i32* %i46, align 4, !dbg !151
  %idxprom51 = sext i32 %225 to i64, !dbg !150
  %arrayidx52 = getelementptr inbounds i32, i32* %224, i64 %idxprom51, !dbg !150
  %226 = load i32, i32* %arrayidx52, align 4, !dbg !150
  %cmp53 = icmp sgt i32 %226, 0, !dbg !152
  %227 = load i32, i32* @x
  %228 = load i32, i32* @y
  %229 = sub i32 %227, 1
  %230 = mul i32 %227, %229
  %231 = urem i32 %230, 2
  %232 = icmp eq i32 %231, 0
  %233 = icmp slt i32 %228, 10
  %234 = or i1 %232, %233
  br i1 %234, label %originalBBpart2133, label %originalBB131alteredBB

originalBBpart2133:                               ; preds = %originalBB131
  br i1 %cmp53, label %while.body, label %while.end, !dbg !148

while.body:                                       ; preds = %originalBBpart2133
  %235 = load i32, i32* %i46, align 4, !dbg !153
  %236 = load i32*, i32** %data, align 8, !dbg !155
  %237 = load i32, i32* %idx, align 4, !dbg !156
  %inc55 = add nsw i32 %237, 1, !dbg !156
  store i32 %inc55, i32* %idx, align 4, !dbg !156
  %idxprom56 = sext i32 %237 to i64, !dbg !155
  %arrayidx57 = getelementptr inbounds i32, i32* %236, i64 %idxprom56, !dbg !155
  store i32 %235, i32* %arrayidx57, align 4, !dbg !157
  %238 = load i32*, i32** %count, align 8, !dbg !158
  %239 = load i32, i32* %i46, align 4, !dbg !159
  %idxprom58 = sext i32 %239 to i64, !dbg !158
  %arrayidx59 = getelementptr inbounds i32, i32* %238, i64 %idxprom58, !dbg !158
  %240 = load i32, i32* %arrayidx59, align 4, !dbg !160
  %dec = add nsw i32 %240, -1, !dbg !160
  store i32 %dec, i32* %arrayidx59, align 4, !dbg !160
  br label %while.cond, !dbg !148, !llvm.loop !161

while.end:                                        ; preds = %originalBBpart2133
  br label %for.inc60, !dbg !163

for.inc60:                                        ; preds = %while.end
  %241 = load i32, i32* %i46, align 4, !dbg !164
  %inc61 = add nsw i32 %241, 1, !dbg !164
  store i32 %inc61, i32* %i46, align 4, !dbg !164
  br label %for.cond47, !dbg !165, !llvm.loop !166

for.end62:                                        ; preds = %originalBBpart2129
  %242 = load i32*, i32** %data, align 8, !dbg !168
  %arrayidx63 = getelementptr inbounds i32, i32* %242, i64 0, !dbg !168
  %243 = load i32, i32* %arrayidx63, align 4, !dbg !168
  store i32 %243, i32* @result, align 4, !dbg !169
  %244 = load i32*, i32** %count, align 8, !dbg !170
  %245 = bitcast i32* %244 to i8*, !dbg !170
  call void @free(i8* %245), !dbg !171
  %246 = load i32*, i32** %data, align 8, !dbg !172
  %247 = bitcast i32* %246 to i8*, !dbg !172
  call void @free(i8* %247), !dbg !173
  %call64 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !174
  store i32 0, i32* %retval, align 4, !dbg !175
  br label %return, !dbg !175

return:                                           ; preds = %for.end62, %originalBBpart288, %originalBBpart271, %originalBBpart2, %if.then
  %248 = load i32, i32* %retval, align 4, !dbg !176
  ret i32 %248, !dbg !176

originalBBalteredBB:                              ; preds = %originalBB, %if.then1
  store i32 1, i32* %retval, align 4, !dbg !45
  br label %originalBB

originalBB65alteredBB:                            ; preds = %originalBB65, %if.end2
  store i32 0, i32* %max, align 4, !dbg !47
  call void @llvm.dbg.declare(metadata !4, metadata !177, metadata !DIExpression()), !dbg !50
  store i32 0, i32* %i, align 4, !dbg !50
  br label %originalBB65

originalBB69alteredBB:                            ; preds = %originalBB69, %if.then8
  %249 = load i32*, i32** %data, align 8, !dbg !68
  %250 = bitcast i32* %249 to i8*, !dbg !68
  call void @free(i8* %250), !dbg !70
  store i32 1, i32* %retval, align 4, !dbg !71
  br label %originalBB69

originalBB73alteredBB:                            ; preds = %originalBB73, %for.inc
  %251 = load i32, i32* %i, align 4, !dbg !85
  %_ = sub i32 %251, 1
  %gen = mul i32 %_, 1
  %_74 = sub i32 %251, 1
  %gen75 = mul i32 %_74, 1
  %_76 = sub i32 0, %251
  %gen77 = add i32 %_76, 1
  %_78 = sub i32 %251, 1
  %gen79 = mul i32 %_78, 1
  %_80 = shl i32 %251, 1
  %_81 = shl i32 %251, 1
  %_82 = shl i32 %251, 1
  %incalteredBB = add nsw i32 %251, 1, !dbg !85
  store i32 %incalteredBB, i32* %i, align 4, !dbg !85
  br label %originalBB73

originalBB86alteredBB:                            ; preds = %originalBB86, %if.then21
  %252 = load i32*, i32** %data, align 8, !dbg !100
  %253 = bitcast i32* %252 to i8*, !dbg !100
  call void @free(i8* %253), !dbg !102
  store i32 1, i32* %retval, align 4, !dbg !103
  br label %originalBB86

originalBB90alteredBB:                            ; preds = %originalBB90, %for.cond24
  %254 = load i32, i32* %i23, align 4, !dbg !108
  %255 = load i32, i32* %max, align 4, !dbg !110
  %cmp25alteredBB = icmp sle i32 %254, %255, !dbg !111
  br label %originalBB90

originalBB94alteredBB:                            ; preds = %originalBB94, %for.inc30
  %256 = load i32, i32* %i23, align 4, !dbg !116
  %_95 = shl i32 %256, 1
  %_96 = sub i32 %256, 1
  %gen97 = mul i32 %_96, 1
  %_98 = shl i32 %256, 1
  %_99 = sub i32 %256, 1
  %gen100 = mul i32 %_99, 1
  %inc31alteredBB = add nsw i32 %256, 1, !dbg !116
  store i32 %inc31alteredBB, i32* %i23, align 4, !dbg !116
  br label %originalBB94

originalBB104alteredBB:                           ; preds = %originalBB104, %for.cond34
  %257 = load i32, i32* %i33, align 4, !dbg !124
  %258 = load i32, i32* %n, align 4, !dbg !126
  %cmp35alteredBB = icmp slt i32 %257, %258, !dbg !127
  br label %originalBB104

originalBB108alteredBB:                           ; preds = %originalBB108, %for.body37
  %259 = load i32*, i32** %count, align 8, !dbg !129
  %260 = load i32*, i32** %data, align 8, !dbg !130
  %261 = load i32, i32* %i33, align 4, !dbg !131
  %idxprom38alteredBB = sext i32 %261 to i64, !dbg !130
  %arrayidx39alteredBB = getelementptr inbounds i32, i32* %260, i64 %idxprom38alteredBB, !dbg !130
  %262 = load i32, i32* %arrayidx39alteredBB, align 4, !dbg !130
  %idxprom40alteredBB = sext i32 %262 to i64, !dbg !129
  %arrayidx41alteredBB = getelementptr inbounds i32, i32* %259, i64 %idxprom40alteredBB, !dbg !129
  %263 = load i32, i32* %arrayidx41alteredBB, align 4, !dbg !132
  %_109 = sub i32 0, %263
  %gen110 = add i32 %_109, 1
  %_111 = sub i32 0, %263
  %gen112 = add i32 %_111, 1
  %_113 = shl i32 %263, 1
  %_114 = shl i32 %263, 1
  %_115 = shl i32 %263, 1
  %_116 = sub i32 0, %263
  %gen117 = add i32 %_116, 1
  %_118 = sub i32 %263, 1
  %gen119 = mul i32 %_118, 1
  %inc42alteredBB = add nsw i32 %263, 1, !dbg !132
  store i32 %inc42alteredBB, i32* %arrayidx41alteredBB, align 4, !dbg !132
  br label %originalBB108

originalBB123alteredBB:                           ; preds = %originalBB123, %for.end45
  store i32 0, i32* %idx, align 4, !dbg !138
  call void @llvm.dbg.declare(metadata !4, metadata !184, metadata !DIExpression()), !dbg !141
  store i32 0, i32* %i46, align 4, !dbg !141
  br label %originalBB123

originalBB127alteredBB:                           ; preds = %originalBB127, %for.cond47
  %264 = load i32, i32* %i46, align 4, !dbg !143
  %265 = load i32, i32* %max, align 4, !dbg !145
  %cmp48alteredBB = icmp sle i32 %264, %265, !dbg !146
  br label %originalBB127

originalBB131alteredBB:                           ; preds = %originalBB131, %while.cond
  %266 = load i32*, i32** %count, align 8, !dbg !150
  %267 = load i32, i32* %i46, align 4, !dbg !151
  %idxprom51alteredBB = sext i32 %267 to i64, !dbg !150
  %arrayidx52alteredBB = getelementptr inbounds i32, i32* %266, i64 %idxprom51alteredBB, !dbg !150
  %268 = load i32, i32* %arrayidx52alteredBB, align 4, !dbg !150
  %cmp53alteredBB = icmp sgt i32 %268, 0, !dbg !152
  br label %originalBB131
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
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 15, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/counting_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/counting_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 22, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 22, type: !7)
!22 = !DILocation(line: 22, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 22, type: !18)
!24 = !DILocation(line: 22, column: 26, scope: !15)
!25 = !DILocation(line: 23, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 23, column: 9)
!27 = !DILocation(line: 23, column: 14, scope: !26)
!28 = !DILocation(line: 23, column: 9, scope: !15)
!29 = !DILocation(line: 24, column: 9, scope: !30)
!30 = distinct !DILexicalBlock(scope: !26, file: !10, line: 23, column: 20)
!31 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 27, type: !7)
!32 = !DILocation(line: 27, column: 9, scope: !15)
!33 = !DILocation(line: 27, column: 13, scope: !15)
!34 = !DILocation(line: 27, column: 18, scope: !15)
!35 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 29, type: !6)
!36 = !DILocation(line: 29, column: 10, scope: !15)
!37 = !DILocation(line: 29, column: 46, scope: !15)
!38 = !DILocation(line: 29, column: 31, scope: !15)
!39 = !DILocation(line: 29, column: 48, scope: !15)
!40 = !DILocation(line: 29, column: 24, scope: !15)
!41 = !DILocation(line: 29, column: 17, scope: !15)
!42 = !DILocation(line: 30, column: 10, scope: !43)
!43 = distinct !DILexicalBlock(scope: !15, file: !10, line: 30, column: 9)
!44 = !DILocation(line: 30, column: 9, scope: !15)
!45 = !DILocation(line: 30, column: 16, scope: !43)
!46 = !DILocalVariable(name: "max", scope: !15, file: !10, line: 32, type: !7)
!47 = !DILocation(line: 32, column: 9, scope: !15)
!48 = !DILocalVariable(name: "i", scope: !49, file: !10, line: 34, type: !7)
!49 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 5)
!50 = !DILocation(line: 34, column: 14, scope: !49)
!51 = !DILocation(line: 34, column: 10, scope: !49)
!52 = !DILocation(line: 34, column: 21, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !10, line: 34, column: 5)
!54 = !DILocation(line: 34, column: 25, scope: !53)
!55 = !DILocation(line: 34, column: 23, scope: !53)
!56 = !DILocation(line: 34, column: 5, scope: !49)
!57 = !DILocalVariable(name: "value", scope: !58, file: !10, line: 35, type: !7)
!58 = distinct !DILexicalBlock(scope: !53, file: !10, line: 34, column: 33)
!59 = !DILocation(line: 35, column: 13, scope: !58)
!60 = !DILocation(line: 35, column: 26, scope: !58)
!61 = !DILocation(line: 35, column: 31, scope: !58)
!62 = !DILocation(line: 35, column: 33, scope: !58)
!63 = !DILocation(line: 35, column: 21, scope: !58)
!64 = !DILocation(line: 36, column: 13, scope: !65)
!65 = distinct !DILexicalBlock(scope: !58, file: !10, line: 36, column: 13)
!66 = !DILocation(line: 36, column: 19, scope: !65)
!67 = !DILocation(line: 36, column: 13, scope: !58)
!68 = !DILocation(line: 37, column: 18, scope: !69)
!69 = distinct !DILexicalBlock(scope: !65, file: !10, line: 36, column: 24)
!70 = !DILocation(line: 37, column: 13, scope: !69)
!71 = !DILocation(line: 38, column: 13, scope: !69)
!72 = !DILocation(line: 40, column: 19, scope: !58)
!73 = !DILocation(line: 40, column: 9, scope: !58)
!74 = !DILocation(line: 40, column: 14, scope: !58)
!75 = !DILocation(line: 40, column: 17, scope: !58)
!76 = !DILocation(line: 41, column: 13, scope: !77)
!77 = distinct !DILexicalBlock(scope: !58, file: !10, line: 41, column: 13)
!78 = !DILocation(line: 41, column: 21, scope: !77)
!79 = !DILocation(line: 41, column: 19, scope: !77)
!80 = !DILocation(line: 41, column: 13, scope: !58)
!81 = !DILocation(line: 41, column: 32, scope: !77)
!82 = !DILocation(line: 41, column: 30, scope: !77)
!83 = !DILocation(line: 41, column: 26, scope: !77)
!84 = !DILocation(line: 42, column: 5, scope: !58)
!85 = !DILocation(line: 34, column: 28, scope: !53)
!86 = !DILocation(line: 34, column: 5, scope: !53)
!87 = distinct !{!87, !56, !88}
!88 = !DILocation(line: 42, column: 5, scope: !49)
!89 = !DILocalVariable(name: "count", scope: !15, file: !10, line: 44, type: !6)
!90 = !DILocation(line: 44, column: 10, scope: !15)
!91 = !DILocation(line: 44, column: 48, scope: !15)
!92 = !DILocation(line: 44, column: 52, scope: !15)
!93 = !DILocation(line: 44, column: 32, scope: !15)
!94 = !DILocation(line: 44, column: 57, scope: !15)
!95 = !DILocation(line: 44, column: 25, scope: !15)
!96 = !DILocation(line: 44, column: 18, scope: !15)
!97 = !DILocation(line: 45, column: 10, scope: !98)
!98 = distinct !DILexicalBlock(scope: !15, file: !10, line: 45, column: 9)
!99 = !DILocation(line: 45, column: 9, scope: !15)
!100 = !DILocation(line: 46, column: 14, scope: !101)
!101 = distinct !DILexicalBlock(scope: !98, file: !10, line: 45, column: 17)
!102 = !DILocation(line: 46, column: 9, scope: !101)
!103 = !DILocation(line: 47, column: 9, scope: !101)
!104 = !DILocalVariable(name: "i", scope: !105, file: !10, line: 50, type: !7)
!105 = distinct !DILexicalBlock(scope: !15, file: !10, line: 50, column: 5)
!106 = !DILocation(line: 50, column: 14, scope: !105)
!107 = !DILocation(line: 50, column: 10, scope: !105)
!108 = !DILocation(line: 50, column: 21, scope: !109)
!109 = distinct !DILexicalBlock(scope: !105, file: !10, line: 50, column: 5)
!110 = !DILocation(line: 50, column: 26, scope: !109)
!111 = !DILocation(line: 50, column: 23, scope: !109)
!112 = !DILocation(line: 50, column: 5, scope: !105)
!113 = !DILocation(line: 50, column: 36, scope: !109)
!114 = !DILocation(line: 50, column: 42, scope: !109)
!115 = !DILocation(line: 50, column: 45, scope: !109)
!116 = !DILocation(line: 50, column: 31, scope: !109)
!117 = !DILocation(line: 50, column: 5, scope: !109)
!118 = distinct !{!118, !112, !119}
!119 = !DILocation(line: 50, column: 47, scope: !105)
!120 = !DILocalVariable(name: "i", scope: !121, file: !10, line: 51, type: !7)
!121 = distinct !DILexicalBlock(scope: !15, file: !10, line: 51, column: 5)
!122 = !DILocation(line: 51, column: 14, scope: !121)
!123 = !DILocation(line: 51, column: 10, scope: !121)
!124 = !DILocation(line: 51, column: 21, scope: !125)
!125 = distinct !DILexicalBlock(scope: !121, file: !10, line: 51, column: 5)
!126 = !DILocation(line: 51, column: 25, scope: !125)
!127 = !DILocation(line: 51, column: 23, scope: !125)
!128 = !DILocation(line: 51, column: 5, scope: !121)
!129 = !DILocation(line: 51, column: 33, scope: !125)
!130 = !DILocation(line: 51, column: 39, scope: !125)
!131 = !DILocation(line: 51, column: 44, scope: !125)
!132 = !DILocation(line: 51, column: 47, scope: !125)
!133 = !DILocation(line: 51, column: 28, scope: !125)
!134 = !DILocation(line: 51, column: 5, scope: !125)
!135 = distinct !{!135, !128, !136}
!136 = !DILocation(line: 51, column: 47, scope: !121)
!137 = !DILocalVariable(name: "idx", scope: !15, file: !10, line: 53, type: !7)
!138 = !DILocation(line: 53, column: 9, scope: !15)
!139 = !DILocalVariable(name: "i", scope: !140, file: !10, line: 54, type: !7)
!140 = distinct !DILexicalBlock(scope: !15, file: !10, line: 54, column: 5)
!141 = !DILocation(line: 54, column: 14, scope: !140)
!142 = !DILocation(line: 54, column: 10, scope: !140)
!143 = !DILocation(line: 54, column: 21, scope: !144)
!144 = distinct !DILexicalBlock(scope: !140, file: !10, line: 54, column: 5)
!145 = !DILocation(line: 54, column: 26, scope: !144)
!146 = !DILocation(line: 54, column: 23, scope: !144)
!147 = !DILocation(line: 54, column: 5, scope: !140)
!148 = !DILocation(line: 55, column: 9, scope: !149)
!149 = distinct !DILexicalBlock(scope: !144, file: !10, line: 54, column: 36)
!150 = !DILocation(line: 55, column: 16, scope: !149)
!151 = !DILocation(line: 55, column: 22, scope: !149)
!152 = !DILocation(line: 55, column: 25, scope: !149)
!153 = !DILocation(line: 56, column: 27, scope: !154)
!154 = distinct !DILexicalBlock(scope: !149, file: !10, line: 55, column: 30)
!155 = !DILocation(line: 56, column: 13, scope: !154)
!156 = !DILocation(line: 56, column: 21, scope: !154)
!157 = !DILocation(line: 56, column: 25, scope: !154)
!158 = !DILocation(line: 57, column: 13, scope: !154)
!159 = !DILocation(line: 57, column: 19, scope: !154)
!160 = !DILocation(line: 57, column: 21, scope: !154)
!161 = distinct !{!161, !148, !162}
!162 = !DILocation(line: 58, column: 9, scope: !149)
!163 = !DILocation(line: 59, column: 5, scope: !149)
!164 = !DILocation(line: 54, column: 31, scope: !144)
!165 = !DILocation(line: 54, column: 5, scope: !144)
!166 = distinct !{!166, !147, !167}
!167 = !DILocation(line: 59, column: 5, scope: !140)
!168 = !DILocation(line: 61, column: 14, scope: !15)
!169 = !DILocation(line: 61, column: 12, scope: !15)
!170 = !DILocation(line: 63, column: 10, scope: !15)
!171 = !DILocation(line: 63, column: 5, scope: !15)
!172 = !DILocation(line: 64, column: 10, scope: !15)
!173 = !DILocation(line: 64, column: 5, scope: !15)
!174 = !DILocation(line: 66, column: 5, scope: !15)
!175 = !DILocation(line: 67, column: 5, scope: !15)
!176 = !DILocation(line: 68, column: 1, scope: !15)
!177 = !DILocalVariable(name: "i", scope: !178, file: !10, line: 34, type: !7)
!178 = distinct !DILexicalBlock(scope: !179, file: !10, line: 34, column: 5)
!179 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 22, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !180, retainedNodes: !4)
!180 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !181, splitDebugInlining: false, nameTableKind: None)
!181 = !{!182}
!182 = !DIGlobalVariableExpression(var: !183, expr: !DIExpression())
!183 = distinct !DIGlobalVariable(name: "result", scope: !180, file: !10, line: 15, type: !7, isLocal: false, isDefinition: true)
!184 = !DILocalVariable(name: "i", scope: !185, file: !10, line: 54, type: !7)
!185 = distinct !DILexicalBlock(scope: !186, file: !10, line: 54, column: 5)
!186 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 22, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !187, retainedNodes: !4)
!187 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !188, splitDebugInlining: false, nameTableKind: None)
!188 = !{!189}
!189 = !DIGlobalVariableExpression(var: !190, expr: !DIExpression())
!190 = distinct !DIGlobalVariable(name: "result", scope: !187, file: !10, line: 15, type: !7, isLocal: false, isDefinition: true)

; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c"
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
  %n = alloca i32, align 4
  %total = alloca i32, align 4
  %i = alloca i32, align 4
  %current_max = alloca i32, align 4
  %current_min = alloca i32, align 4
  %j = alloca i32, align 4
  %value = alloca i32, align 4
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
  call void @llvm.dbg.declare(metadata i32* %n, metadata !28, metadata !DIExpression()), !dbg !29
  %1 = load i32, i32* %argc.addr, align 4, !dbg !30
  %sub = sub nsw i32 %1, 1, !dbg !31
  store i32 %sub, i32* %n, align 4, !dbg !29
  call void @llvm.dbg.declare(metadata i32* %total, metadata !32, metadata !DIExpression()), !dbg !33
  store i32 0, i32* %total, align 4, !dbg !33
  call void @llvm.dbg.declare(metadata i32* %i, metadata !34, metadata !DIExpression()), !dbg !36
  store i32 1, i32* %i, align 4, !dbg !36
  br label %for.cond, !dbg !37

for.cond:                                         ; preds = %originalBBpart255, %if.end
  %2 = load i32, i32* %i, align 4, !dbg !38
  %3 = load i32, i32* %n, align 4, !dbg !40
  %cmp1 = icmp sle i32 %2, %3, !dbg !41
  br i1 %cmp1, label %for.body, label %for.end24, !dbg !42

for.body:                                         ; preds = %for.cond
  call void @llvm.dbg.declare(metadata i32* %current_max, metadata !43, metadata !DIExpression()), !dbg !45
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
  %12 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %13 = load i32, i32* %i, align 4, !dbg !47
  %idxprom = sext i32 %13 to i64, !dbg !46
  %arrayidx = getelementptr inbounds i8*, i8** %12, i64 %idxprom, !dbg !46
  %14 = load i8*, i8** %arrayidx, align 8, !dbg !46
  %call = call i32 @atoi(i8* %14), !dbg !48
  store i32 %call, i32* %current_max, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata i32* %current_min, metadata !49, metadata !DIExpression()), !dbg !50
  %15 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %16 = load i32, i32* %i, align 4, !dbg !52
  %idxprom2 = sext i32 %16 to i64, !dbg !51
  %arrayidx3 = getelementptr inbounds i8*, i8** %15, i64 %idxprom2, !dbg !51
  %17 = load i8*, i8** %arrayidx3, align 8, !dbg !51
  %call4 = call i32 @atoi(i8* %17), !dbg !53
  store i32 %call4, i32* %current_min, align 4, !dbg !50
  call void @llvm.dbg.declare(metadata i32* %j, metadata !54, metadata !DIExpression()), !dbg !56
  %18 = load i32, i32* %i, align 4, !dbg !57
  store i32 %18, i32* %j, align 4, !dbg !56
  %19 = load i32, i32* @x
  %20 = load i32, i32* @y
  %21 = sub i32 %19, 1
  %22 = mul i32 %19, %21
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %20, 10
  %26 = or i1 %24, %25
  br i1 %26, label %originalBBpart2, label %originalBBalteredBB

originalBBpart2:                                  ; preds = %originalBB
  br label %for.cond5, !dbg !58

for.cond5:                                        ; preds = %for.inc, %originalBBpart2
  %27 = load i32, i32* %j, align 4, !dbg !59
  %28 = load i32, i32* %n, align 4, !dbg !61
  %cmp6 = icmp sle i32 %27, %28, !dbg !62
  br i1 %cmp6, label %for.body7, label %for.end, !dbg !63

for.body7:                                        ; preds = %for.cond5
  call void @llvm.dbg.declare(metadata i32* %value, metadata !64, metadata !DIExpression()), !dbg !66
  %29 = load i8**, i8*** %argv.addr, align 8, !dbg !67
  %30 = load i32, i32* %j, align 4, !dbg !68
  %idxprom8 = sext i32 %30 to i64, !dbg !67
  %arrayidx9 = getelementptr inbounds i8*, i8** %29, i64 %idxprom8, !dbg !67
  %31 = load i8*, i8** %arrayidx9, align 8, !dbg !67
  %call10 = call i32 @atoi(i8* %31), !dbg !69
  store i32 %call10, i32* %value, align 4, !dbg !66
  %32 = load i32, i32* %value, align 4, !dbg !70
  %33 = load i32, i32* %current_max, align 4, !dbg !72
  %cmp11 = icmp sgt i32 %32, %33, !dbg !73
  br i1 %cmp11, label %if.then12, label %if.end13, !dbg !74

if.then12:                                        ; preds = %for.body7
  %34 = load i32, i32* @x
  %35 = load i32, i32* @y
  %36 = sub i32 %34, 1
  %37 = mul i32 %34, %36
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %35, 10
  %41 = or i1 %39, %40
  br i1 %41, label %originalBB26, label %originalBB26alteredBB

originalBB26:                                     ; preds = %if.then12, %originalBB26alteredBB
  %42 = load i32, i32* %value, align 4, !dbg !75
  store i32 %42, i32* %current_max, align 4, !dbg !77
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 %43, 1
  %46 = mul i32 %43, %45
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %44, 10
  %50 = or i1 %48, %49
  br i1 %50, label %originalBBpart228, label %originalBB26alteredBB

originalBBpart228:                                ; preds = %originalBB26
  br label %if.end13, !dbg !78

if.end13:                                         ; preds = %originalBBpart228, %for.body7
  %51 = load i32, i32* %value, align 4, !dbg !79
  %52 = load i32, i32* %current_min, align 4, !dbg !81
  %cmp14 = icmp slt i32 %51, %52, !dbg !82
  br i1 %cmp14, label %if.then15, label %if.end16, !dbg !83

if.then15:                                        ; preds = %if.end13
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = sub i32 %53, 1
  %56 = mul i32 %53, %55
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %54, 10
  %60 = or i1 %58, %59
  br i1 %60, label %originalBB30, label %originalBB30alteredBB

originalBB30:                                     ; preds = %if.then15, %originalBB30alteredBB
  %61 = load i32, i32* %value, align 4, !dbg !84
  store i32 %61, i32* %current_min, align 4, !dbg !86
  %62 = load i32, i32* @x
  %63 = load i32, i32* @y
  %64 = sub i32 %62, 1
  %65 = mul i32 %62, %64
  %66 = urem i32 %65, 2
  %67 = icmp eq i32 %66, 0
  %68 = icmp slt i32 %63, 10
  %69 = or i1 %67, %68
  br i1 %69, label %originalBBpart232, label %originalBB30alteredBB

originalBBpart232:                                ; preds = %originalBB30
  br label %if.end16, !dbg !87

if.end16:                                         ; preds = %originalBBpart232, %if.end13
  %70 = load i32, i32* %current_max, align 4, !dbg !88
  %71 = load i32, i32* %current_min, align 4, !dbg !90
  %sub17 = sub nsw i32 %70, %71, !dbg !91
  %cmp18 = icmp sle i32 %sub17, 5, !dbg !92
  br i1 %cmp18, label %if.then19, label %if.end20, !dbg !93

if.then19:                                        ; preds = %if.end16
  %72 = load i32, i32* @x
  %73 = load i32, i32* @y
  %74 = sub i32 %72, 1
  %75 = mul i32 %72, %74
  %76 = urem i32 %75, 2
  %77 = icmp eq i32 %76, 0
  %78 = icmp slt i32 %73, 10
  %79 = or i1 %77, %78
  br i1 %79, label %originalBB34, label %originalBB34alteredBB

originalBB34:                                     ; preds = %if.then19, %originalBB34alteredBB
  %80 = load i32, i32* %total, align 4, !dbg !94
  %inc = add nsw i32 %80, 1, !dbg !94
  store i32 %inc, i32* %total, align 4, !dbg !94
  %81 = load i32, i32* @x
  %82 = load i32, i32* @y
  %83 = sub i32 %81, 1
  %84 = mul i32 %81, %83
  %85 = urem i32 %84, 2
  %86 = icmp eq i32 %85, 0
  %87 = icmp slt i32 %82, 10
  %88 = or i1 %86, %87
  br i1 %88, label %originalBBpart242, label %originalBB34alteredBB

originalBBpart242:                                ; preds = %originalBB34
  br label %if.end20, !dbg !96

if.end20:                                         ; preds = %originalBBpart242, %if.end16
  br label %for.inc, !dbg !97

for.inc:                                          ; preds = %if.end20
  %89 = load i32, i32* %j, align 4, !dbg !98
  %inc21 = add nsw i32 %89, 1, !dbg !98
  store i32 %inc21, i32* %j, align 4, !dbg !98
  br label %for.cond5, !dbg !99, !llvm.loop !100

for.end:                                          ; preds = %for.cond5
  %90 = load i32, i32* @x
  %91 = load i32, i32* @y
  %92 = sub i32 %90, 1
  %93 = mul i32 %90, %92
  %94 = urem i32 %93, 2
  %95 = icmp eq i32 %94, 0
  %96 = icmp slt i32 %91, 10
  %97 = or i1 %95, %96
  br i1 %97, label %originalBB44, label %originalBB44alteredBB

originalBB44:                                     ; preds = %for.end, %originalBB44alteredBB
  %98 = load i32, i32* @x
  %99 = load i32, i32* @y
  %100 = sub i32 %98, 1
  %101 = mul i32 %98, %100
  %102 = urem i32 %101, 2
  %103 = icmp eq i32 %102, 0
  %104 = icmp slt i32 %99, 10
  %105 = or i1 %103, %104
  br i1 %105, label %originalBBpart246, label %originalBB44alteredBB

originalBBpart246:                                ; preds = %originalBB44
  br label %for.inc22, !dbg !102

for.inc22:                                        ; preds = %originalBBpart246
  %106 = load i32, i32* @x
  %107 = load i32, i32* @y
  %108 = sub i32 %106, 1
  %109 = mul i32 %106, %108
  %110 = urem i32 %109, 2
  %111 = icmp eq i32 %110, 0
  %112 = icmp slt i32 %107, 10
  %113 = or i1 %111, %112
  br i1 %113, label %originalBB48, label %originalBB48alteredBB

originalBB48:                                     ; preds = %for.inc22, %originalBB48alteredBB
  %114 = load i32, i32* %i, align 4, !dbg !103
  %inc23 = add nsw i32 %114, 1, !dbg !103
  store i32 %inc23, i32* %i, align 4, !dbg !103
  %115 = load i32, i32* @x
  %116 = load i32, i32* @y
  %117 = sub i32 %115, 1
  %118 = mul i32 %115, %117
  %119 = urem i32 %118, 2
  %120 = icmp eq i32 %119, 0
  %121 = icmp slt i32 %116, 10
  %122 = or i1 %120, %121
  br i1 %122, label %originalBBpart255, label %originalBB48alteredBB

originalBBpart255:                                ; preds = %originalBB48
  br label %for.cond, !dbg !104, !llvm.loop !105

for.end24:                                        ; preds = %for.cond
  %123 = load i32, i32* @x
  %124 = load i32, i32* @y
  %125 = sub i32 %123, 1
  %126 = mul i32 %123, %125
  %127 = urem i32 %126, 2
  %128 = icmp eq i32 %127, 0
  %129 = icmp slt i32 %124, 10
  %130 = or i1 %128, %129
  br i1 %130, label %originalBB57, label %originalBB57alteredBB

originalBB57:                                     ; preds = %for.end24, %originalBB57alteredBB
  %131 = load i32, i32* %total, align 4, !dbg !107
  store i32 %131, i32* @result, align 4, !dbg !108
  %call25 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !109
  store i32 0, i32* %retval, align 4, !dbg !110
  %132 = load i32, i32* @x
  %133 = load i32, i32* @y
  %134 = sub i32 %132, 1
  %135 = mul i32 %132, %134
  %136 = urem i32 %135, 2
  %137 = icmp eq i32 %136, 0
  %138 = icmp slt i32 %133, 10
  %139 = or i1 %137, %138
  br i1 %139, label %originalBBpart259, label %originalBB57alteredBB

originalBBpart259:                                ; preds = %originalBB57
  br label %return, !dbg !110

return:                                           ; preds = %originalBBpart259, %if.then
  %140 = load i32, i32* @x
  %141 = load i32, i32* @y
  %142 = sub i32 %140, 1
  %143 = mul i32 %140, %142
  %144 = urem i32 %143, 2
  %145 = icmp eq i32 %144, 0
  %146 = icmp slt i32 %141, 10
  %147 = or i1 %145, %146
  br i1 %147, label %originalBB61, label %originalBB61alteredBB

originalBB61:                                     ; preds = %return, %originalBB61alteredBB
  %148 = load i32, i32* %retval, align 4, !dbg !111
  %149 = load i32, i32* @x
  %150 = load i32, i32* @y
  %151 = sub i32 %149, 1
  %152 = mul i32 %149, %151
  %153 = urem i32 %152, 2
  %154 = icmp eq i32 %153, 0
  %155 = icmp slt i32 %150, 10
  %156 = or i1 %154, %155
  br i1 %156, label %originalBBpart263, label %originalBB61alteredBB

originalBBpart263:                                ; preds = %originalBB61
  ret i32 %148, !dbg !111

originalBBalteredBB:                              ; preds = %originalBB, %for.body
  %157 = load i8**, i8*** %argv.addr, align 8, !dbg !46
  %158 = load i32, i32* %i, align 4, !dbg !47
  %idxpromalteredBB = sext i32 %158 to i64, !dbg !46
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %157, i64 %idxpromalteredBB, !dbg !46
  %159 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !46
  %callalteredBB = call i32 @atoi(i8* %159), !dbg !48
  store i32 %callalteredBB, i32* %current_max, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata !4, metadata !112, metadata !DIExpression()), !dbg !50
  %160 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %161 = load i32, i32* %i, align 4, !dbg !52
  %idxprom2alteredBB = sext i32 %161 to i64, !dbg !51
  %arrayidx3alteredBB = getelementptr inbounds i8*, i8** %160, i64 %idxprom2alteredBB, !dbg !51
  %162 = load i8*, i8** %arrayidx3alteredBB, align 8, !dbg !51
  %call4alteredBB = call i32 @atoi(i8* %162), !dbg !53
  store i32 %call4alteredBB, i32* %current_min, align 4, !dbg !50
  call void @llvm.dbg.declare(metadata !4, metadata !121, metadata !DIExpression()), !dbg !56
  %163 = load i32, i32* %i, align 4, !dbg !57
  store i32 %163, i32* %j, align 4, !dbg !56
  br label %originalBB

originalBB26alteredBB:                            ; preds = %originalBB26, %if.then12
  %164 = load i32, i32* %value, align 4, !dbg !75
  store i32 %164, i32* %current_max, align 4, !dbg !77
  br label %originalBB26

originalBB30alteredBB:                            ; preds = %originalBB30, %if.then15
  %165 = load i32, i32* %value, align 4, !dbg !84
  store i32 %165, i32* %current_min, align 4, !dbg !86
  br label %originalBB30

originalBB34alteredBB:                            ; preds = %originalBB34, %if.then19
  %166 = load i32, i32* %total, align 4, !dbg !94
  %_ = shl i32 %166, 1
  %_35 = sub i32 0, %166
  %gen = add i32 %_35, 1
  %_36 = sub i32 0, %166
  %gen37 = add i32 %_36, 1
  %_38 = sub i32 0, %166
  %gen39 = add i32 %_38, 1
  %_40 = shl i32 %166, 1
  %incalteredBB = add nsw i32 %166, 1, !dbg !94
  store i32 %incalteredBB, i32* %total, align 4, !dbg !94
  br label %originalBB34

originalBB44alteredBB:                            ; preds = %originalBB44, %for.end
  br label %originalBB44

originalBB48alteredBB:                            ; preds = %originalBB48, %for.inc22
  %167 = load i32, i32* %i, align 4, !dbg !103
  %_49 = sub i32 %167, 1
  %gen50 = mul i32 %_49, 1
  %_51 = shl i32 %167, 1
  %_52 = shl i32 %167, 1
  %_53 = shl i32 %167, 1
  %inc23alteredBB = add nsw i32 %167, 1, !dbg !103
  store i32 %inc23alteredBB, i32* %i, align 4, !dbg !103
  br label %originalBB48

originalBB57alteredBB:                            ; preds = %originalBB57, %for.end24
  %168 = load i32, i32* %total, align 4, !dbg !107
  store i32 %168, i32* @result, align 4, !dbg !108
  %call25alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !109
  store i32 0, i32* %retval, align 4, !dbg !110
  br label %originalBB57

originalBB61alteredBB:                            ; preds = %originalBB61, %return
  %169 = load i32, i32* %retval, align 4, !dbg !111
  br label %originalBB61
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/bounded_diff_subarrays.c", directory: "/CC-Artifact")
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
!28 = !DILocalVariable(name: "n", scope: !12, file: !6, line: 31, type: !7)
!29 = !DILocation(line: 31, column: 9, scope: !12)
!30 = !DILocation(line: 31, column: 13, scope: !12)
!31 = !DILocation(line: 31, column: 18, scope: !12)
!32 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 32, type: !7)
!33 = !DILocation(line: 32, column: 9, scope: !12)
!34 = !DILocalVariable(name: "i", scope: !35, file: !6, line: 34, type: !7)
!35 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!36 = !DILocation(line: 34, column: 14, scope: !35)
!37 = !DILocation(line: 34, column: 10, scope: !35)
!38 = !DILocation(line: 34, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 34, column: 5)
!40 = !DILocation(line: 34, column: 26, scope: !39)
!41 = !DILocation(line: 34, column: 23, scope: !39)
!42 = !DILocation(line: 34, column: 5, scope: !35)
!43 = !DILocalVariable(name: "current_max", scope: !44, file: !6, line: 35, type: !7)
!44 = distinct !DILexicalBlock(scope: !39, file: !6, line: 34, column: 34)
!45 = !DILocation(line: 35, column: 13, scope: !44)
!46 = !DILocation(line: 35, column: 32, scope: !44)
!47 = !DILocation(line: 35, column: 37, scope: !44)
!48 = !DILocation(line: 35, column: 27, scope: !44)
!49 = !DILocalVariable(name: "current_min", scope: !44, file: !6, line: 36, type: !7)
!50 = !DILocation(line: 36, column: 13, scope: !44)
!51 = !DILocation(line: 36, column: 32, scope: !44)
!52 = !DILocation(line: 36, column: 37, scope: !44)
!53 = !DILocation(line: 36, column: 27, scope: !44)
!54 = !DILocalVariable(name: "j", scope: !55, file: !6, line: 37, type: !7)
!55 = distinct !DILexicalBlock(scope: !44, file: !6, line: 37, column: 9)
!56 = !DILocation(line: 37, column: 18, scope: !55)
!57 = !DILocation(line: 37, column: 22, scope: !55)
!58 = !DILocation(line: 37, column: 14, scope: !55)
!59 = !DILocation(line: 37, column: 25, scope: !60)
!60 = distinct !DILexicalBlock(scope: !55, file: !6, line: 37, column: 9)
!61 = !DILocation(line: 37, column: 30, scope: !60)
!62 = !DILocation(line: 37, column: 27, scope: !60)
!63 = !DILocation(line: 37, column: 9, scope: !55)
!64 = !DILocalVariable(name: "value", scope: !65, file: !6, line: 38, type: !7)
!65 = distinct !DILexicalBlock(scope: !60, file: !6, line: 37, column: 38)
!66 = !DILocation(line: 38, column: 17, scope: !65)
!67 = !DILocation(line: 38, column: 30, scope: !65)
!68 = !DILocation(line: 38, column: 35, scope: !65)
!69 = !DILocation(line: 38, column: 25, scope: !65)
!70 = !DILocation(line: 39, column: 17, scope: !71)
!71 = distinct !DILexicalBlock(scope: !65, file: !6, line: 39, column: 17)
!72 = !DILocation(line: 39, column: 25, scope: !71)
!73 = !DILocation(line: 39, column: 23, scope: !71)
!74 = !DILocation(line: 39, column: 17, scope: !65)
!75 = !DILocation(line: 40, column: 31, scope: !76)
!76 = distinct !DILexicalBlock(scope: !71, file: !6, line: 39, column: 38)
!77 = !DILocation(line: 40, column: 29, scope: !76)
!78 = !DILocation(line: 41, column: 13, scope: !76)
!79 = !DILocation(line: 42, column: 17, scope: !80)
!80 = distinct !DILexicalBlock(scope: !65, file: !6, line: 42, column: 17)
!81 = !DILocation(line: 42, column: 25, scope: !80)
!82 = !DILocation(line: 42, column: 23, scope: !80)
!83 = !DILocation(line: 42, column: 17, scope: !65)
!84 = !DILocation(line: 43, column: 31, scope: !85)
!85 = distinct !DILexicalBlock(scope: !80, file: !6, line: 42, column: 38)
!86 = !DILocation(line: 43, column: 29, scope: !85)
!87 = !DILocation(line: 44, column: 13, scope: !85)
!88 = !DILocation(line: 45, column: 17, scope: !89)
!89 = distinct !DILexicalBlock(scope: !65, file: !6, line: 45, column: 17)
!90 = !DILocation(line: 45, column: 31, scope: !89)
!91 = !DILocation(line: 45, column: 29, scope: !89)
!92 = !DILocation(line: 45, column: 43, scope: !89)
!93 = !DILocation(line: 45, column: 17, scope: !65)
!94 = !DILocation(line: 46, column: 22, scope: !95)
!95 = distinct !DILexicalBlock(scope: !89, file: !6, line: 45, column: 49)
!96 = !DILocation(line: 47, column: 13, scope: !95)
!97 = !DILocation(line: 48, column: 9, scope: !65)
!98 = !DILocation(line: 37, column: 34, scope: !60)
!99 = !DILocation(line: 37, column: 9, scope: !60)
!100 = distinct !{!100, !63, !101}
!101 = !DILocation(line: 48, column: 9, scope: !55)
!102 = !DILocation(line: 49, column: 5, scope: !44)
!103 = !DILocation(line: 34, column: 30, scope: !39)
!104 = !DILocation(line: 34, column: 5, scope: !39)
!105 = distinct !{!105, !42, !106}
!106 = !DILocation(line: 49, column: 5, scope: !35)
!107 = !DILocation(line: 52, column: 14, scope: !12)
!108 = !DILocation(line: 52, column: 12, scope: !12)
!109 = !DILocation(line: 54, column: 5, scope: !12)
!110 = !DILocation(line: 56, column: 5, scope: !12)
!111 = !DILocation(line: 57, column: 1, scope: !12)
!112 = !DILocalVariable(name: "current_min", scope: !113, file: !6, line: 36, type: !7)
!113 = distinct !DILexicalBlock(scope: !114, file: !6, line: 34, column: 34)
!114 = distinct !DILexicalBlock(scope: !115, file: !6, line: 34, column: 5)
!115 = distinct !DILexicalBlock(scope: !116, file: !6, line: 34, column: 5)
!116 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !117, retainedNodes: !4)
!117 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !118, splitDebugInlining: false, nameTableKind: None)
!118 = !{!119}
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(name: "result", scope: !117, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!121 = !DILocalVariable(name: "j", scope: !122, file: !6, line: 37, type: !7)
!122 = distinct !DILexicalBlock(scope: !113, file: !6, line: 37, column: 9)

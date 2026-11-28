; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_perfect(i32 %n) #0 !dbg !12 {
entry:
  %cmp4.reg2mem = alloca i1
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 991625465, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar47 = load i32, i32* %switchVar
  switch i32 %switchVar47, label %switchDefault [
    i32 991625465, label %first
    i32 -873888791, label %if.then
    i32 -1793130647, label %if.end
    i32 -781398201, label %for.cond
    i32 1440045952, label %originalBB
    i32 1486601716, label %originalBBpart2
    i32 833338141, label %for.body
    i32 1728002154, label %if.then3
    i32 -299086774, label %originalBB16
    i32 -1256344692, label %originalBBpart241
    i32 459437841, label %if.then5
    i32 403870126, label %if.end8
    i32 1889255942, label %if.end9
    i32 -1390709372, label %originalBB43
    i32 837575288, label %originalBBpart245
    i32 1267127322, label %for.inc
    i32 102894841, label %for.end
    i32 1347282772, label %return
    i32 -1084475357, label %originalBBalteredBB
    i32 594721595, label %originalBB16alteredBB
    i32 -1465962798, label %originalBB43alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !19
  %1 = select i1 %cmp, i32 -873888791, i32 -1793130647
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 1347282772, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !22, metadata !DIExpression()), !dbg !23
  store i32 1, i32* %sum, align 4, !dbg !23
  call void @llvm.dbg.declare(metadata i32* %i, metadata !24, metadata !DIExpression()), !dbg !26
  store i32 2, i32* %i, align 4, !dbg !26
  store i32 -781398201, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, 1387517292
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 1387517292
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 1440045952, i32 -1084475357
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %17 = load i32, i32* %i, align 4, !dbg !27
  %18 = load i32, i32* %i, align 4, !dbg !29
  %mul = mul nsw i32 %17, %18, !dbg !30
  %19 = load i32, i32* %n.addr, align 4, !dbg !31
  %cmp1 = icmp sle i32 %mul, %19, !dbg !32
  store i1 %cmp1, i1* %cmp1.reg2mem
  %20 = load i32, i32* @x
  %21 = load i32, i32* @y
  %22 = sub i32 %20, -208713217
  %23 = sub i32 %22, 1
  %24 = add i32 %23, -208713217
  %25 = sub i32 %20, 1
  %26 = mul i32 %20, %24
  %27 = urem i32 %26, 2
  %28 = icmp eq i32 %27, 0
  %29 = icmp slt i32 %21, 10
  %30 = xor i1 %28, true
  %31 = xor i1 %29, true
  %32 = xor i1 false, true
  %33 = and i1 %30, false
  %34 = and i1 %28, %32
  %35 = and i1 %31, false
  %36 = and i1 %29, %32
  %37 = or i1 %33, %34
  %38 = or i1 %35, %36
  %39 = xor i1 %37, %38
  %40 = or i1 %30, %31
  %41 = xor i1 %40, true
  %42 = or i1 false, %32
  %43 = and i1 %41, %42
  %44 = or i1 %39, %43
  %45 = or i1 %28, %29
  %46 = select i1 %44, i32 1486601716, i32 -1084475357
  store i32 %46, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %47 = select i1 %cmp1.reload, i32 833338141, i32 102894841
  store i32 %47, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %48 = load i32, i32* %n.addr, align 4, !dbg !33
  %49 = load i32, i32* %i, align 4, !dbg !36
  %rem = srem i32 %48, %49, !dbg !37
  %cmp2 = icmp eq i32 %rem, 0, !dbg !38
  %50 = select i1 %cmp2, i32 1728002154, i32 1889255942
  store i32 %50, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = add i32 %51, 856038378
  %54 = sub i32 %53, 1
  %55 = sub i32 %54, 856038378
  %56 = sub i32 %51, 1
  %57 = mul i32 %51, %55
  %58 = urem i32 %57, 2
  %59 = icmp eq i32 %58, 0
  %60 = icmp slt i32 %52, 10
  %61 = and i1 %59, %60
  %62 = xor i1 %59, %60
  %63 = or i1 %61, %62
  %64 = or i1 %59, %60
  %65 = select i1 %63, i32 -299086774, i32 594721595
  store i32 %65, i32* %switchVar
  br label %loopEnd

originalBB16:                                     ; preds = %loopEntry
  %66 = load i32, i32* %i, align 4, !dbg !39
  %67 = load i32, i32* %sum, align 4, !dbg !41
  %68 = sub i32 0, %67
  %69 = sub i32 0, %66
  %70 = add i32 %68, %69
  %71 = sub i32 0, %70
  %add = add nsw i32 %67, %66, !dbg !41
  store i32 %71, i32* %sum, align 4, !dbg !41
  %72 = load i32, i32* %i, align 4, !dbg !42
  %73 = load i32, i32* %n.addr, align 4, !dbg !44
  %74 = load i32, i32* %i, align 4, !dbg !45
  %div = sdiv i32 %73, %74, !dbg !46
  %cmp4 = icmp ne i32 %72, %div, !dbg !47
  store i1 %cmp4, i1* %cmp4.reg2mem
  %75 = load i32, i32* @x
  %76 = load i32, i32* @y
  %77 = add i32 %75, 525004706
  %78 = sub i32 %77, 1
  %79 = sub i32 %78, 525004706
  %80 = sub i32 %75, 1
  %81 = mul i32 %75, %79
  %82 = urem i32 %81, 2
  %83 = icmp eq i32 %82, 0
  %84 = icmp slt i32 %76, 10
  %85 = xor i1 %83, true
  %86 = xor i1 %84, true
  %87 = xor i1 false, true
  %88 = and i1 %85, false
  %89 = and i1 %83, %87
  %90 = and i1 %86, false
  %91 = and i1 %84, %87
  %92 = or i1 %88, %89
  %93 = or i1 %90, %91
  %94 = xor i1 %92, %93
  %95 = or i1 %85, %86
  %96 = xor i1 %95, true
  %97 = or i1 false, %87
  %98 = and i1 %96, %97
  %99 = or i1 %94, %98
  %100 = or i1 %83, %84
  %101 = select i1 %99, i32 -1256344692, i32 594721595
  store i32 %101, i32* %switchVar
  br label %loopEnd

originalBBpart241:                                ; preds = %loopEntry
  %cmp4.reload = load volatile i1, i1* %cmp4.reg2mem
  %102 = select i1 %cmp4.reload, i32 459437841, i32 403870126
  store i32 %102, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %103 = load i32, i32* %n.addr, align 4, !dbg !48
  %104 = load i32, i32* %i, align 4, !dbg !50
  %div6 = sdiv i32 %103, %104, !dbg !51
  %105 = load i32, i32* %sum, align 4, !dbg !52
  %106 = sub i32 %105, -648989923
  %107 = add i32 %106, %div6
  %108 = add i32 %107, -648989923
  %add7 = add nsw i32 %105, %div6, !dbg !52
  store i32 %108, i32* %sum, align 4, !dbg !52
  store i32 403870126, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  store i32 1889255942, i32* %switchVar
  br label %loopEnd

if.end9:                                          ; preds = %loopEntry
  %109 = load i32, i32* @x
  %110 = load i32, i32* @y
  %111 = sub i32 0, 1
  %112 = add i32 %109, %111
  %113 = sub i32 %109, 1
  %114 = mul i32 %109, %112
  %115 = urem i32 %114, 2
  %116 = icmp eq i32 %115, 0
  %117 = icmp slt i32 %110, 10
  %118 = and i1 %116, %117
  %119 = xor i1 %116, %117
  %120 = or i1 %118, %119
  %121 = or i1 %116, %117
  %122 = select i1 %120, i32 -1390709372, i32 -1465962798
  store i32 %122, i32* %switchVar
  br label %loopEnd

originalBB43:                                     ; preds = %loopEntry
  %123 = load i32, i32* @x
  %124 = load i32, i32* @y
  %125 = sub i32 %123, -1292885733
  %126 = sub i32 %125, 1
  %127 = add i32 %126, -1292885733
  %128 = sub i32 %123, 1
  %129 = mul i32 %123, %127
  %130 = urem i32 %129, 2
  %131 = icmp eq i32 %130, 0
  %132 = icmp slt i32 %124, 10
  %133 = xor i1 %131, true
  %134 = xor i1 %132, true
  %135 = xor i1 true, true
  %136 = and i1 %133, true
  %137 = and i1 %131, %135
  %138 = and i1 %134, true
  %139 = and i1 %132, %135
  %140 = or i1 %136, %137
  %141 = or i1 %138, %139
  %142 = xor i1 %140, %141
  %143 = or i1 %133, %134
  %144 = xor i1 %143, true
  %145 = or i1 true, %135
  %146 = and i1 %144, %145
  %147 = or i1 %142, %146
  %148 = or i1 %131, %132
  %149 = select i1 %147, i32 837575288, i32 -1465962798
  store i32 %149, i32* %switchVar
  br label %loopEnd

originalBBpart245:                                ; preds = %loopEntry
  store i32 1267127322, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %150 = load i32, i32* %i, align 4, !dbg !53
  %151 = sub i32 0, %150
  %152 = sub i32 0, 1
  %153 = add i32 %151, %152
  %154 = sub i32 0, %153
  %inc = add nsw i32 %150, 1, !dbg !53
  store i32 %154, i32* %i, align 4, !dbg !53
  store i32 -781398201, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %155 = load i32, i32* %sum, align 4, !dbg !54
  %156 = load i32, i32* %n.addr, align 4, !dbg !55
  %cmp10 = icmp eq i32 %155, %156, !dbg !56
  %conv = zext i1 %cmp10 to i32, !dbg !56
  store i32 %conv, i32* %retval, align 4, !dbg !57
  store i32 1347282772, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %157 = load i32, i32* %retval, align 4, !dbg !58
  ret i32 %157, !dbg !58

originalBBalteredBB:                              ; preds = %loopEntry
  %158 = load i32, i32* %i, align 4, !dbg !27
  %159 = load i32, i32* %i, align 4, !dbg !29
  %160 = sub i32 %158, -1103379416
  %161 = sub i32 %160, %159
  %162 = add i32 %161, -1103379416
  %_ = sub i32 %158, %159
  %gen = mul i32 %162, %159
  %163 = sub i32 %158, -1684635347
  %164 = sub i32 %163, %159
  %165 = add i32 %164, -1684635347
  %_11 = sub i32 %158, %159
  %gen12 = mul i32 %165, %159
  %_13 = shl i32 %158, %159
  %166 = sub i32 0, %158
  %167 = add i32 0, %166
  %_14 = sub i32 0, %158
  %168 = sub i32 0, %159
  %169 = sub i32 %167, %168
  %gen15 = add i32 %167, %159
  %mulalteredBB = mul nsw i32 %158, %159, !dbg !30
  %170 = load i32, i32* %n.addr, align 4, !dbg !31
  %cmp1alteredBB = icmp sle i32 %mulalteredBB, %170, !dbg !32
  store i32 1440045952, i32* %switchVar
  br label %loopEnd

originalBB16alteredBB:                            ; preds = %loopEntry
  %171 = load i32, i32* %i, align 4, !dbg !39
  %172 = load i32, i32* %sum, align 4, !dbg !41
  %173 = sub i32 0, 630042973
  %174 = sub i32 %173, %172
  %175 = add i32 %174, 630042973
  %_17 = sub i32 0, %172
  %176 = sub i32 0, %175
  %177 = sub i32 0, %171
  %178 = add i32 %176, %177
  %179 = sub i32 0, %178
  %gen18 = add i32 %175, %171
  %_19 = shl i32 %172, %171
  %180 = sub i32 0, -856798615
  %181 = sub i32 %180, %172
  %182 = add i32 %181, -856798615
  %_20 = sub i32 0, %172
  %183 = add i32 %182, -1752712295
  %184 = add i32 %183, %171
  %185 = sub i32 %184, -1752712295
  %gen21 = add i32 %182, %171
  %186 = sub i32 0, %172
  %187 = add i32 0, %186
  %_22 = sub i32 0, %172
  %188 = sub i32 %187, 1531053993
  %189 = add i32 %188, %171
  %190 = add i32 %189, 1531053993
  %gen23 = add i32 %187, %171
  %191 = sub i32 0, 811367665
  %192 = sub i32 %191, %172
  %193 = add i32 %192, 811367665
  %_24 = sub i32 0, %172
  %194 = sub i32 0, %171
  %195 = sub i32 %193, %194
  %gen25 = add i32 %193, %171
  %_26 = shl i32 %172, %171
  %196 = sub i32 0, 1630776194
  %197 = sub i32 %196, %172
  %198 = add i32 %197, 1630776194
  %_27 = sub i32 0, %172
  %199 = sub i32 0, %171
  %200 = sub i32 %198, %199
  %gen28 = add i32 %198, %171
  %_29 = shl i32 %172, %171
  %201 = sub i32 0, %171
  %202 = sub i32 %172, %201
  %addalteredBB = add nsw i32 %172, %171, !dbg !41
  store i32 %202, i32* %sum, align 4, !dbg !41
  %203 = load i32, i32* %i, align 4, !dbg !42
  %204 = load i32, i32* %n.addr, align 4, !dbg !44
  %205 = load i32, i32* %i, align 4, !dbg !45
  %_30 = shl i32 %204, %205
  %_31 = shl i32 %204, %205
  %_32 = shl i32 %204, %205
  %206 = sub i32 %204, 133042296
  %207 = sub i32 %206, %205
  %208 = add i32 %207, 133042296
  %_33 = sub i32 %204, %205
  %gen34 = mul i32 %208, %205
  %209 = sub i32 0, %205
  %210 = add i32 %204, %209
  %_35 = sub i32 %204, %205
  %gen36 = mul i32 %210, %205
  %_37 = shl i32 %204, %205
  %211 = sub i32 0, %204
  %212 = add i32 0, %211
  %_38 = sub i32 0, %204
  %213 = sub i32 0, %205
  %214 = sub i32 %212, %213
  %gen39 = add i32 %212, %205
  %divalteredBB = sdiv i32 %204, %205, !dbg !46
  %cmp4alteredBB = icmp ne i32 %203, %divalteredBB, !dbg !47
  store i32 -299086774, i32* %switchVar
  br label %loopEnd

originalBB43alteredBB:                            ; preds = %loopEntry
  store i32 -1390709372, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB43alteredBB, %originalBB16alteredBB, %originalBBalteredBB, %for.end, %for.inc, %originalBBpart245, %originalBB43, %if.end9, %if.end8, %if.then5, %originalBBpart241, %originalBB16, %if.then3, %for.body, %originalBBpart2, %originalBB, %for.cond, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !59 {
entry:
  %.reg2mem30 = alloca i32
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %perfect_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !65, metadata !DIExpression()), !dbg !66
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !67, metadata !DIExpression()), !dbg !68
  %0 = load i32, i32* %argc.addr, align 4, !dbg !69
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1503851855, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar29 = load i32, i32* %switchVar
  switch i32 %switchVar29, label %switchDefault [
    i32 1503851855, label %first
    i32 994666144, label %if.then
    i32 785824325, label %if.end
    i32 621285706, label %originalBB
    i32 718709653, label %originalBBpart2
    i32 1866382830, label %for.cond
    i32 -369650269, label %originalBB7
    i32 -725784079, label %originalBBpart29
    i32 1768893835, label %for.body
    i32 -1920823946, label %if.then3
    i32 -659679231, label %if.end4
    i32 -1490352399, label %for.inc
    i32 743779498, label %originalBB11
    i32 -253223471, label %originalBBpart223
    i32 -133818242, label %for.end
    i32 140967203, label %return
    i32 -971986554, label %originalBB25
    i32 942088881, label %originalBBpart227
    i32 -1118876423, label %originalBBalteredBB
    i32 -623533358, label %originalBB7alteredBB
    i32 1380999209, label %originalBB11alteredBB
    i32 -900574352, label %originalBB25alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !71
  %1 = select i1 %cmp, i32 994666144, i32 785824325
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !72
  store i32 140967203, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %perfect_count, metadata !74, metadata !DIExpression()), !dbg !75
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
  %4 = sub i32 %2, 953634017
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 953634017
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 621285706, i32 -1118876423
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %perfect_count, align 4, !dbg !75
  call void @llvm.dbg.declare(metadata i32* %i, metadata !76, metadata !DIExpression()), !dbg !78
  store i32 1, i32* %i, align 4, !dbg !78
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
  %19 = sub i32 %17, -1991340369
  %20 = sub i32 %19, 1
  %21 = add i32 %20, -1991340369
  %22 = sub i32 %17, 1
  %23 = mul i32 %17, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %18, 10
  %27 = xor i1 %25, true
  %28 = xor i1 %26, true
  %29 = xor i1 true, true
  %30 = and i1 %27, true
  %31 = and i1 %25, %29
  %32 = and i1 %28, true
  %33 = and i1 %26, %29
  %34 = or i1 %30, %31
  %35 = or i1 %32, %33
  %36 = xor i1 %34, %35
  %37 = or i1 %27, %28
  %38 = xor i1 %37, true
  %39 = or i1 true, %29
  %40 = and i1 %38, %39
  %41 = or i1 %36, %40
  %42 = or i1 %25, %26
  %43 = select i1 %41, i32 718709653, i32 -1118876423
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1866382830, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %44 = load i32, i32* @x.1
  %45 = load i32, i32* @y.2
  %46 = sub i32 %44, 220997030
  %47 = sub i32 %46, 1
  %48 = add i32 %47, 220997030
  %49 = sub i32 %44, 1
  %50 = mul i32 %44, %48
  %51 = urem i32 %50, 2
  %52 = icmp eq i32 %51, 0
  %53 = icmp slt i32 %45, 10
  %54 = and i1 %52, %53
  %55 = xor i1 %52, %53
  %56 = or i1 %54, %55
  %57 = or i1 %52, %53
  %58 = select i1 %56, i32 -369650269, i32 -623533358
  store i32 %58, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %59 = load i32, i32* %i, align 4, !dbg !79
  %60 = load i32, i32* %argc.addr, align 4, !dbg !81
  %cmp1 = icmp slt i32 %59, %60, !dbg !82
  store i1 %cmp1, i1* %cmp1.reg2mem
  %61 = load i32, i32* @x.1
  %62 = load i32, i32* @y.2
  %63 = sub i32 0, 1
  %64 = add i32 %61, %63
  %65 = sub i32 %61, 1
  %66 = mul i32 %61, %64
  %67 = urem i32 %66, 2
  %68 = icmp eq i32 %67, 0
  %69 = icmp slt i32 %62, 10
  %70 = and i1 %68, %69
  %71 = xor i1 %68, %69
  %72 = or i1 %70, %71
  %73 = or i1 %68, %69
  %74 = select i1 %72, i32 -725784079, i32 -623533358
  store i32 %74, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %75 = select i1 %cmp1.reload, i32 1768893835, i32 -133818242
  store i32 %75, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !83, metadata !DIExpression()), !dbg !85
  %76 = load i8**, i8*** %argv.addr, align 8, !dbg !86
  %77 = load i32, i32* %i, align 4, !dbg !87
  %idxprom = sext i32 %77 to i64, !dbg !86
  %arrayidx = getelementptr inbounds i8*, i8** %76, i64 %idxprom, !dbg !86
  %78 = load i8*, i8** %arrayidx, align 8, !dbg !86
  %call = call i32 @atoi(i8* %78), !dbg !88
  store i32 %call, i32* %value, align 4, !dbg !85
  %79 = load i32, i32* %value, align 4, !dbg !89
  %call2 = call i32 @is_perfect(i32 %79), !dbg !91
  %tobool = icmp ne i32 %call2, 0, !dbg !91
  %80 = select i1 %tobool, i32 -1920823946, i32 -659679231
  store i32 %80, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %81 = load i32, i32* %perfect_count, align 4, !dbg !92
  %82 = add i32 %81, -203744266
  %83 = add i32 %82, 1
  %84 = sub i32 %83, -203744266
  %inc = add nsw i32 %81, 1, !dbg !92
  store i32 %84, i32* %perfect_count, align 4, !dbg !92
  store i32 -659679231, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 -1490352399, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %85 = load i32, i32* @x.1
  %86 = load i32, i32* @y.2
  %87 = sub i32 %85, 676832302
  %88 = sub i32 %87, 1
  %89 = add i32 %88, 676832302
  %90 = sub i32 %85, 1
  %91 = mul i32 %85, %89
  %92 = urem i32 %91, 2
  %93 = icmp eq i32 %92, 0
  %94 = icmp slt i32 %86, 10
  %95 = xor i1 %93, true
  %96 = xor i1 %94, true
  %97 = xor i1 true, true
  %98 = and i1 %95, true
  %99 = and i1 %93, %97
  %100 = and i1 %96, true
  %101 = and i1 %94, %97
  %102 = or i1 %98, %99
  %103 = or i1 %100, %101
  %104 = xor i1 %102, %103
  %105 = or i1 %95, %96
  %106 = xor i1 %105, true
  %107 = or i1 true, %97
  %108 = and i1 %106, %107
  %109 = or i1 %104, %108
  %110 = or i1 %93, %94
  %111 = select i1 %109, i32 743779498, i32 1380999209
  store i32 %111, i32* %switchVar
  br label %loopEnd

originalBB11:                                     ; preds = %loopEntry
  %112 = load i32, i32* %i, align 4, !dbg !94
  %113 = sub i32 0, %112
  %114 = sub i32 0, 1
  %115 = add i32 %113, %114
  %116 = sub i32 0, %115
  %inc5 = add nsw i32 %112, 1, !dbg !94
  store i32 %116, i32* %i, align 4, !dbg !94
  %117 = load i32, i32* @x.1
  %118 = load i32, i32* @y.2
  %119 = sub i32 %117, -1848151382
  %120 = sub i32 %119, 1
  %121 = add i32 %120, -1848151382
  %122 = sub i32 %117, 1
  %123 = mul i32 %117, %121
  %124 = urem i32 %123, 2
  %125 = icmp eq i32 %124, 0
  %126 = icmp slt i32 %118, 10
  %127 = and i1 %125, %126
  %128 = xor i1 %125, %126
  %129 = or i1 %127, %128
  %130 = or i1 %125, %126
  %131 = select i1 %129, i32 -253223471, i32 1380999209
  store i32 %131, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  store i32 1866382830, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %132 = load i32, i32* %perfect_count, align 4, !dbg !95
  store i32 %132, i32* @result, align 4, !dbg !96
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !97
  store i32 0, i32* %retval, align 4, !dbg !98
  store i32 140967203, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %133 = load i32, i32* @x.1
  %134 = load i32, i32* @y.2
  %135 = sub i32 0, 1
  %136 = add i32 %133, %135
  %137 = sub i32 %133, 1
  %138 = mul i32 %133, %136
  %139 = urem i32 %138, 2
  %140 = icmp eq i32 %139, 0
  %141 = icmp slt i32 %134, 10
  %142 = and i1 %140, %141
  %143 = xor i1 %140, %141
  %144 = or i1 %142, %143
  %145 = or i1 %140, %141
  %146 = select i1 %144, i32 -971986554, i32 -900574352
  store i32 %146, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  %147 = load i32, i32* %retval, align 4, !dbg !99
  store i32 %147, i32* %.reg2mem30
  %148 = load i32, i32* @x.1
  %149 = load i32, i32* @y.2
  %150 = sub i32 %148, -1567102198
  %151 = sub i32 %150, 1
  %152 = add i32 %151, -1567102198
  %153 = sub i32 %148, 1
  %154 = mul i32 %148, %152
  %155 = urem i32 %154, 2
  %156 = icmp eq i32 %155, 0
  %157 = icmp slt i32 %149, 10
  %158 = and i1 %156, %157
  %159 = xor i1 %156, %157
  %160 = or i1 %158, %159
  %161 = or i1 %156, %157
  %162 = select i1 %160, i32 942088881, i32 -900574352
  store i32 %162, i32* %switchVar
  br label %loopEnd

originalBBpart227:                                ; preds = %loopEntry
  %.reload31 = load volatile i32, i32* %.reg2mem30
  ret i32 %.reload31, !dbg !99

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %perfect_count, align 4, !dbg !75
  call void @llvm.dbg.declare(metadata !4, metadata !100, metadata !DIExpression()), !dbg !78
  store i32 1, i32* %i, align 4, !dbg !78
  store i32 621285706, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %163 = load i32, i32* %i, align 4, !dbg !79
  %164 = load i32, i32* %argc.addr, align 4, !dbg !81
  %cmp1alteredBB = icmp slt i32 %163, %164, !dbg !82
  store i32 -369650269, i32* %switchVar
  br label %loopEnd

originalBB11alteredBB:                            ; preds = %loopEntry
  %165 = load i32, i32* %i, align 4, !dbg !94
  %166 = sub i32 %165, 390968821
  %167 = sub i32 %166, 1
  %168 = add i32 %167, 390968821
  %_ = sub i32 %165, 1
  %gen = mul i32 %168, 1
  %_12 = shl i32 %165, 1
  %169 = sub i32 0, -829941178
  %170 = sub i32 %169, %165
  %171 = add i32 %170, -829941178
  %_13 = sub i32 0, %165
  %172 = sub i32 0, %171
  %173 = sub i32 0, 1
  %174 = add i32 %172, %173
  %175 = sub i32 0, %174
  %gen14 = add i32 %171, 1
  %_15 = shl i32 %165, 1
  %176 = add i32 0, 945232373
  %177 = sub i32 %176, %165
  %178 = sub i32 %177, 945232373
  %_16 = sub i32 0, %165
  %179 = add i32 %178, -1903643278
  %180 = add i32 %179, 1
  %181 = sub i32 %180, -1903643278
  %gen17 = add i32 %178, 1
  %182 = sub i32 0, 72860245
  %183 = sub i32 %182, %165
  %184 = add i32 %183, 72860245
  %_18 = sub i32 0, %165
  %185 = sub i32 0, 1
  %186 = sub i32 %184, %185
  %gen19 = add i32 %184, 1
  %187 = sub i32 0, -26401107
  %188 = sub i32 %187, %165
  %189 = add i32 %188, -26401107
  %_20 = sub i32 0, %165
  %190 = sub i32 0, %189
  %191 = sub i32 0, 1
  %192 = add i32 %190, %191
  %193 = sub i32 0, %192
  %gen21 = add i32 %189, 1
  %194 = sub i32 %165, -1177629136
  %195 = add i32 %194, 1
  %196 = add i32 %195, -1177629136
  %inc5alteredBB = add nsw i32 %165, 1, !dbg !94
  store i32 %196, i32* %i, align 4, !dbg !94
  store i32 743779498, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  %197 = load i32, i32* %retval, align 4, !dbg !99
  store i32 -971986554, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB25alteredBB, %originalBB11alteredBB, %originalBB7alteredBB, %originalBBalteredBB, %originalBB25, %return, %for.end, %originalBBpart223, %originalBB11, %for.inc, %if.end4, %if.then3, %for.body, %originalBBpart29, %originalBB7, %for.cond, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/perfect_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/perfect_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_perfect", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!16 = !DILocation(line: 26, column: 20, scope: !12)
!17 = !DILocation(line: 27, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!19 = !DILocation(line: 27, column: 11, scope: !18)
!20 = !DILocation(line: 28, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 27, column: 17)
!22 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 30, type: !7)
!23 = !DILocation(line: 30, column: 9, scope: !12)
!24 = !DILocalVariable(name: "i", scope: !25, file: !6, line: 31, type: !7)
!25 = distinct !DILexicalBlock(scope: !12, file: !6, line: 31, column: 5)
!26 = !DILocation(line: 31, column: 14, scope: !25)
!27 = !DILocation(line: 31, column: 21, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !6, line: 31, column: 5)
!29 = !DILocation(line: 31, column: 25, scope: !28)
!30 = !DILocation(line: 31, column: 23, scope: !28)
!31 = !DILocation(line: 31, column: 30, scope: !28)
!32 = !DILocation(line: 31, column: 27, scope: !28)
!33 = !DILocation(line: 32, column: 13, scope: !34)
!34 = distinct !DILexicalBlock(scope: !35, file: !6, line: 32, column: 13)
!35 = distinct !DILexicalBlock(scope: !28, file: !6, line: 31, column: 38)
!36 = !DILocation(line: 32, column: 17, scope: !34)
!37 = !DILocation(line: 32, column: 15, scope: !34)
!38 = !DILocation(line: 32, column: 19, scope: !34)
!39 = !DILocation(line: 33, column: 20, scope: !40)
!40 = distinct !DILexicalBlock(scope: !34, file: !6, line: 32, column: 25)
!41 = !DILocation(line: 33, column: 17, scope: !40)
!42 = !DILocation(line: 34, column: 17, scope: !43)
!43 = distinct !DILexicalBlock(scope: !40, file: !6, line: 34, column: 17)
!44 = !DILocation(line: 34, column: 22, scope: !43)
!45 = !DILocation(line: 34, column: 26, scope: !43)
!46 = !DILocation(line: 34, column: 24, scope: !43)
!47 = !DILocation(line: 34, column: 19, scope: !43)
!48 = !DILocation(line: 35, column: 24, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 34, column: 29)
!50 = !DILocation(line: 35, column: 28, scope: !49)
!51 = !DILocation(line: 35, column: 26, scope: !49)
!52 = !DILocation(line: 35, column: 21, scope: !49)
!53 = !DILocation(line: 31, column: 34, scope: !28)
!54 = !DILocation(line: 39, column: 12, scope: !12)
!55 = !DILocation(line: 39, column: 19, scope: !12)
!56 = !DILocation(line: 39, column: 16, scope: !12)
!57 = !DILocation(line: 39, column: 5, scope: !12)
!58 = !DILocation(line: 40, column: 1, scope: !12)
!59 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !60, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!60 = !DISubroutineType(types: !61)
!61 = !{!7, !7, !62}
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!64 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!65 = !DILocalVariable(name: "argc", arg: 1, scope: !59, file: !6, line: 42, type: !7)
!66 = !DILocation(line: 42, column: 14, scope: !59)
!67 = !DILocalVariable(name: "argv", arg: 2, scope: !59, file: !6, line: 42, type: !62)
!68 = !DILocation(line: 42, column: 26, scope: !59)
!69 = !DILocation(line: 43, column: 9, scope: !70)
!70 = distinct !DILexicalBlock(scope: !59, file: !6, line: 43, column: 9)
!71 = !DILocation(line: 43, column: 14, scope: !70)
!72 = !DILocation(line: 44, column: 9, scope: !73)
!73 = distinct !DILexicalBlock(scope: !70, file: !6, line: 43, column: 20)
!74 = !DILocalVariable(name: "perfect_count", scope: !59, file: !6, line: 47, type: !7)
!75 = !DILocation(line: 47, column: 9, scope: !59)
!76 = !DILocalVariable(name: "i", scope: !77, file: !6, line: 49, type: !7)
!77 = distinct !DILexicalBlock(scope: !59, file: !6, line: 49, column: 5)
!78 = !DILocation(line: 49, column: 14, scope: !77)
!79 = !DILocation(line: 49, column: 21, scope: !80)
!80 = distinct !DILexicalBlock(scope: !77, file: !6, line: 49, column: 5)
!81 = !DILocation(line: 49, column: 25, scope: !80)
!82 = !DILocation(line: 49, column: 23, scope: !80)
!83 = !DILocalVariable(name: "value", scope: !84, file: !6, line: 50, type: !7)
!84 = distinct !DILexicalBlock(scope: !80, file: !6, line: 49, column: 36)
!85 = !DILocation(line: 50, column: 13, scope: !84)
!86 = !DILocation(line: 50, column: 26, scope: !84)
!87 = !DILocation(line: 50, column: 31, scope: !84)
!88 = !DILocation(line: 50, column: 21, scope: !84)
!89 = !DILocation(line: 51, column: 24, scope: !90)
!90 = distinct !DILexicalBlock(scope: !84, file: !6, line: 51, column: 13)
!91 = !DILocation(line: 51, column: 13, scope: !90)
!92 = !DILocation(line: 52, column: 26, scope: !93)
!93 = distinct !DILexicalBlock(scope: !90, file: !6, line: 51, column: 32)
!94 = !DILocation(line: 49, column: 31, scope: !80)
!95 = !DILocation(line: 56, column: 14, scope: !59)
!96 = !DILocation(line: 56, column: 12, scope: !59)
!97 = !DILocation(line: 58, column: 5, scope: !59)
!98 = !DILocation(line: 60, column: 5, scope: !59)
!99 = !DILocation(line: 61, column: 1, scope: !59)
!100 = !DILocalVariable(name: "i", scope: !101, file: !6, line: 49, type: !7)
!101 = distinct !DILexicalBlock(scope: !102, file: !6, line: 49, column: 5)
!102 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !60, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !103, retainedNodes: !4)
!103 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !104, splitDebugInlining: false, nameTableKind: None)
!104 = !{!105}
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(name: "result", scope: !103, file: !6, line: 20, type: !7, isLocal: false, isDefinition: true)

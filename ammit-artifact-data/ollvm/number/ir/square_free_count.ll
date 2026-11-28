; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/square_free_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/square_free_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_square_free(i32 %n) #0 !dbg !12 {
entry:
  %cmp6.reg2mem = alloca i1
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  %square = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1520231485, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar29 = load i32, i32* %switchVar
  switch i32 %switchVar29, label %switchDefault [
    i32 1520231485, label %first
    i32 1767848959, label %if.then
    i32 -1596687727, label %if.end
    i32 157990070, label %originalBB
    i32 2141037817, label %originalBBpart2
    i32 877965044, label %if.then2
    i32 -1429859217, label %if.end3
    i32 1843943122, label %for.cond
    i32 -2035341508, label %for.body
    i32 -530147215, label %originalBB9
    i32 769885055, label %originalBBpart223
    i32 80761621, label %if.then7
    i32 -712211653, label %if.end8
    i32 1138842459, label %for.inc
    i32 1930571460, label %for.end
    i32 198977010, label %originalBB25
    i32 -1514348924, label %originalBBpart227
    i32 -2131787255, label %return
    i32 1471418113, label %originalBBalteredBB
    i32 -1618987048, label %originalBB9alteredBB
    i32 -1730757004, label %originalBB25alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp eq i32 %.reload, 0, !dbg !19
  %1 = select i1 %cmp, i32 1767848959, i32 -1596687727
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 -2131787255, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 0, 1
  %5 = add i32 %2, %4
  %6 = sub i32 %2, 1
  %7 = mul i32 %2, %5
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %3, 10
  %11 = xor i1 %9, true
  %12 = xor i1 %10, true
  %13 = xor i1 true, true
  %14 = and i1 %11, true
  %15 = and i1 %9, %13
  %16 = and i1 %12, true
  %17 = and i1 %10, %13
  %18 = or i1 %14, %15
  %19 = or i1 %16, %17
  %20 = xor i1 %18, %19
  %21 = or i1 %11, %12
  %22 = xor i1 %21, true
  %23 = or i1 true, %13
  %24 = and i1 %22, %23
  %25 = or i1 %20, %24
  %26 = or i1 %9, %10
  %27 = select i1 %25, i32 157990070, i32 1471418113
  store i32 %27, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %28 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1 = icmp slt i32 %28, 0, !dbg !24
  store i1 %cmp1, i1* %cmp1.reg2mem
  %29 = load i32, i32* @x
  %30 = load i32, i32* @y
  %31 = sub i32 0, 1
  %32 = add i32 %29, %31
  %33 = sub i32 %29, 1
  %34 = mul i32 %29, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %30, 10
  %38 = and i1 %36, %37
  %39 = xor i1 %36, %37
  %40 = or i1 %38, %39
  %41 = or i1 %36, %37
  %42 = select i1 %40, i32 2141037817, i32 1471418113
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %43 = select i1 %cmp1.reload, i32 877965044, i32 -1429859217
  store i32 %43, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  %44 = load i32, i32* %n.addr, align 4, !dbg !25
  %45 = sub i32 0, -858454192
  %46 = sub i32 %45, %44
  %47 = add i32 %46, -858454192
  %sub = sub nsw i32 0, %44, !dbg !27
  store i32 %47, i32* %n.addr, align 4, !dbg !28
  store i32 -1429859217, i32* %switchVar
  br label %loopEnd

if.end3:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  store i32 2, i32* %i, align 4, !dbg !31
  store i32 1843943122, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %48 = load i32, i32* %i, align 4, !dbg !32
  %49 = load i32, i32* %i, align 4, !dbg !34
  %mul = mul nsw i32 %48, %49, !dbg !35
  %50 = load i32, i32* %n.addr, align 4, !dbg !36
  %cmp4 = icmp sle i32 %mul, %50, !dbg !37
  %51 = select i1 %cmp4, i32 -2035341508, i32 1930571460
  store i32 %51, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %square, metadata !38, metadata !DIExpression()), !dbg !40
  %52 = load i32, i32* @x
  %53 = load i32, i32* @y
  %54 = add i32 %52, -751371324
  %55 = sub i32 %54, 1
  %56 = sub i32 %55, -751371324
  %57 = sub i32 %52, 1
  %58 = mul i32 %52, %56
  %59 = urem i32 %58, 2
  %60 = icmp eq i32 %59, 0
  %61 = icmp slt i32 %53, 10
  %62 = xor i1 %60, true
  %63 = xor i1 %61, true
  %64 = xor i1 false, true
  %65 = and i1 %62, false
  %66 = and i1 %60, %64
  %67 = and i1 %63, false
  %68 = and i1 %61, %64
  %69 = or i1 %65, %66
  %70 = or i1 %67, %68
  %71 = xor i1 %69, %70
  %72 = or i1 %62, %63
  %73 = xor i1 %72, true
  %74 = or i1 false, %64
  %75 = and i1 %73, %74
  %76 = or i1 %71, %75
  %77 = or i1 %60, %61
  %78 = select i1 %76, i32 -530147215, i32 -1618987048
  store i32 %78, i32* %switchVar
  br label %loopEnd

originalBB9:                                      ; preds = %loopEntry
  %79 = load i32, i32* %i, align 4, !dbg !41
  %80 = load i32, i32* %i, align 4, !dbg !42
  %mul5 = mul nsw i32 %79, %80, !dbg !43
  store i32 %mul5, i32* %square, align 4, !dbg !40
  %81 = load i32, i32* %n.addr, align 4, !dbg !44
  %82 = load i32, i32* %square, align 4, !dbg !46
  %rem = srem i32 %81, %82, !dbg !47
  %cmp6 = icmp eq i32 %rem, 0, !dbg !48
  store i1 %cmp6, i1* %cmp6.reg2mem
  %83 = load i32, i32* @x
  %84 = load i32, i32* @y
  %85 = add i32 %83, -2135629779
  %86 = sub i32 %85, 1
  %87 = sub i32 %86, -2135629779
  %88 = sub i32 %83, 1
  %89 = mul i32 %83, %87
  %90 = urem i32 %89, 2
  %91 = icmp eq i32 %90, 0
  %92 = icmp slt i32 %84, 10
  %93 = and i1 %91, %92
  %94 = xor i1 %91, %92
  %95 = or i1 %93, %94
  %96 = or i1 %91, %92
  %97 = select i1 %95, i32 769885055, i32 -1618987048
  store i32 %97, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  %cmp6.reload = load volatile i1, i1* %cmp6.reg2mem
  %98 = select i1 %cmp6.reload, i32 80761621, i32 -712211653
  store i32 %98, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !49
  store i32 -2131787255, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  store i32 1138842459, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %99 = load i32, i32* %i, align 4, !dbg !51
  %100 = add i32 %99, 1233000618
  %101 = add i32 %100, 1
  %102 = sub i32 %101, 1233000618
  %inc = add nsw i32 %99, 1, !dbg !51
  store i32 %102, i32* %i, align 4, !dbg !51
  store i32 1843943122, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %103 = load i32, i32* @x
  %104 = load i32, i32* @y
  %105 = sub i32 %103, -928822107
  %106 = sub i32 %105, 1
  %107 = add i32 %106, -928822107
  %108 = sub i32 %103, 1
  %109 = mul i32 %103, %107
  %110 = urem i32 %109, 2
  %111 = icmp eq i32 %110, 0
  %112 = icmp slt i32 %104, 10
  %113 = and i1 %111, %112
  %114 = xor i1 %111, %112
  %115 = or i1 %113, %114
  %116 = or i1 %111, %112
  %117 = select i1 %115, i32 198977010, i32 -1730757004
  store i32 %117, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !52
  %118 = load i32, i32* @x
  %119 = load i32, i32* @y
  %120 = sub i32 %118, 819716720
  %121 = sub i32 %120, 1
  %122 = add i32 %121, 819716720
  %123 = sub i32 %118, 1
  %124 = mul i32 %118, %122
  %125 = urem i32 %124, 2
  %126 = icmp eq i32 %125, 0
  %127 = icmp slt i32 %119, 10
  %128 = xor i1 %126, true
  %129 = xor i1 %127, true
  %130 = xor i1 true, true
  %131 = and i1 %128, true
  %132 = and i1 %126, %130
  %133 = and i1 %129, true
  %134 = and i1 %127, %130
  %135 = or i1 %131, %132
  %136 = or i1 %133, %134
  %137 = xor i1 %135, %136
  %138 = or i1 %128, %129
  %139 = xor i1 %138, true
  %140 = or i1 true, %130
  %141 = and i1 %139, %140
  %142 = or i1 %137, %141
  %143 = or i1 %126, %127
  %144 = select i1 %142, i32 -1514348924, i32 -1730757004
  store i32 %144, i32* %switchVar
  br label %loopEnd

originalBBpart227:                                ; preds = %loopEntry
  store i32 -2131787255, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %145 = load i32, i32* %retval, align 4, !dbg !53
  ret i32 %145, !dbg !53

originalBBalteredBB:                              ; preds = %loopEntry
  %146 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1alteredBB = icmp slt i32 %146, 0, !dbg !24
  store i32 157990070, i32* %switchVar
  br label %loopEnd

originalBB9alteredBB:                             ; preds = %loopEntry
  %147 = load i32, i32* %i, align 4, !dbg !41
  %148 = load i32, i32* %i, align 4, !dbg !42
  %149 = sub i32 %147, 1301298620
  %150 = sub i32 %149, %148
  %151 = add i32 %150, 1301298620
  %_ = sub i32 %147, %148
  %gen = mul i32 %151, %148
  %152 = add i32 %147, 732801446
  %153 = sub i32 %152, %148
  %154 = sub i32 %153, 732801446
  %_10 = sub i32 %147, %148
  %gen11 = mul i32 %154, %148
  %_12 = shl i32 %147, %148
  %_13 = shl i32 %147, %148
  %_14 = shl i32 %147, %148
  %mul5alteredBB = mul nsw i32 %147, %148, !dbg !43
  store i32 %mul5alteredBB, i32* %square, align 4, !dbg !40
  %155 = load i32, i32* %n.addr, align 4, !dbg !44
  %156 = load i32, i32* %square, align 4, !dbg !46
  %157 = sub i32 0, -510269009
  %158 = sub i32 %157, %155
  %159 = add i32 %158, -510269009
  %_15 = sub i32 0, %155
  %160 = add i32 %159, 39175035
  %161 = add i32 %160, %156
  %162 = sub i32 %161, 39175035
  %gen16 = add i32 %159, %156
  %_17 = shl i32 %155, %156
  %163 = sub i32 0, %155
  %164 = add i32 0, %163
  %_18 = sub i32 0, %155
  %165 = sub i32 0, %164
  %166 = sub i32 0, %156
  %167 = add i32 %165, %166
  %168 = sub i32 0, %167
  %gen19 = add i32 %164, %156
  %169 = sub i32 %155, -2063806165
  %170 = sub i32 %169, %156
  %171 = add i32 %170, -2063806165
  %_20 = sub i32 %155, %156
  %gen21 = mul i32 %171, %156
  %remalteredBB = srem i32 %155, %156, !dbg !47
  %cmp6alteredBB = icmp eq i32 %remalteredBB, 0, !dbg !48
  store i32 -530147215, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !52
  store i32 198977010, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB25alteredBB, %originalBB9alteredBB, %originalBBalteredBB, %originalBBpart227, %originalBB25, %for.end, %for.inc, %if.end8, %if.then7, %originalBBpart223, %originalBB9, %for.body, %for.cond, %if.end3, %if.then2, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !54 {
entry:
  %.reg2mem16 = alloca i32
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %square_free_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !60, metadata !DIExpression()), !dbg !61
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !62, metadata !DIExpression()), !dbg !63
  %0 = load i32, i32* %argc.addr, align 4, !dbg !64
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1748084190, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar15 = load i32, i32* %switchVar
  switch i32 %switchVar15, label %switchDefault [
    i32 1748084190, label %first
    i32 1156995569, label %if.then
    i32 1412041308, label %if.end
    i32 -1453202613, label %for.cond
    i32 -1689357548, label %originalBB
    i32 -569961900, label %originalBBpart2
    i32 -618299487, label %for.body
    i32 -969178668, label %if.then3
    i32 695544741, label %if.end4
    i32 230638250, label %for.inc
    i32 1101166009, label %for.end
    i32 -467842804, label %originalBB7
    i32 -1048210954, label %originalBBpart29
    i32 1251536864, label %return
    i32 -688301147, label %originalBB11
    i32 -1514337332, label %originalBBpart213
    i32 1472315688, label %originalBBalteredBB
    i32 -134298068, label %originalBB7alteredBB
    i32 1440980760, label %originalBB11alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !66
  %1 = select i1 %cmp, i32 1156995569, i32 1412041308
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !67
  store i32 1251536864, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %square_free_count, metadata !69, metadata !DIExpression()), !dbg !70
  store i32 0, i32* %square_free_count, align 4, !dbg !70
  call void @llvm.dbg.declare(metadata i32* %i, metadata !71, metadata !DIExpression()), !dbg !73
  store i32 1, i32* %i, align 4, !dbg !73
  store i32 -1453202613, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
  %4 = sub i32 0, 1
  %5 = add i32 %2, %4
  %6 = sub i32 %2, 1
  %7 = mul i32 %2, %5
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %3, 10
  %11 = and i1 %9, %10
  %12 = xor i1 %9, %10
  %13 = or i1 %11, %12
  %14 = or i1 %9, %10
  %15 = select i1 %13, i32 -1689357548, i32 1472315688
  store i32 %15, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %16 = load i32, i32* %i, align 4, !dbg !74
  %17 = load i32, i32* %argc.addr, align 4, !dbg !76
  %cmp1 = icmp slt i32 %16, %17, !dbg !77
  store i1 %cmp1, i1* %cmp1.reg2mem
  %18 = load i32, i32* @x.1
  %19 = load i32, i32* @y.2
  %20 = add i32 %18, 543974925
  %21 = sub i32 %20, 1
  %22 = sub i32 %21, 543974925
  %23 = sub i32 %18, 1
  %24 = mul i32 %18, %22
  %25 = urem i32 %24, 2
  %26 = icmp eq i32 %25, 0
  %27 = icmp slt i32 %19, 10
  %28 = and i1 %26, %27
  %29 = xor i1 %26, %27
  %30 = or i1 %28, %29
  %31 = or i1 %26, %27
  %32 = select i1 %30, i32 -569961900, i32 1472315688
  store i32 %32, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %33 = select i1 %cmp1.reload, i32 -618299487, i32 1101166009
  store i32 %33, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !78, metadata !DIExpression()), !dbg !80
  %34 = load i8**, i8*** %argv.addr, align 8, !dbg !81
  %35 = load i32, i32* %i, align 4, !dbg !82
  %idxprom = sext i32 %35 to i64, !dbg !81
  %arrayidx = getelementptr inbounds i8*, i8** %34, i64 %idxprom, !dbg !81
  %36 = load i8*, i8** %arrayidx, align 8, !dbg !81
  %call = call i32 @atoi(i8* %36), !dbg !83
  store i32 %call, i32* %value, align 4, !dbg !80
  %37 = load i32, i32* %value, align 4, !dbg !84
  %call2 = call i32 @is_square_free(i32 %37), !dbg !86
  %tobool = icmp ne i32 %call2, 0, !dbg !86
  %38 = select i1 %tobool, i32 -969178668, i32 695544741
  store i32 %38, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %39 = load i32, i32* %square_free_count, align 4, !dbg !87
  %40 = sub i32 0, %39
  %41 = sub i32 0, 1
  %42 = add i32 %40, %41
  %43 = sub i32 0, %42
  %inc = add nsw i32 %39, 1, !dbg !87
  store i32 %43, i32* %square_free_count, align 4, !dbg !87
  store i32 695544741, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 230638250, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %44 = load i32, i32* %i, align 4, !dbg !89
  %45 = sub i32 0, %44
  %46 = sub i32 0, 1
  %47 = add i32 %45, %46
  %48 = sub i32 0, %47
  %inc5 = add nsw i32 %44, 1, !dbg !89
  store i32 %48, i32* %i, align 4, !dbg !89
  store i32 -1453202613, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %49 = load i32, i32* @x.1
  %50 = load i32, i32* @y.2
  %51 = sub i32 %49, 1069534500
  %52 = sub i32 %51, 1
  %53 = add i32 %52, 1069534500
  %54 = sub i32 %49, 1
  %55 = mul i32 %49, %53
  %56 = urem i32 %55, 2
  %57 = icmp eq i32 %56, 0
  %58 = icmp slt i32 %50, 10
  %59 = and i1 %57, %58
  %60 = xor i1 %57, %58
  %61 = or i1 %59, %60
  %62 = or i1 %57, %58
  %63 = select i1 %61, i32 -467842804, i32 -134298068
  store i32 %63, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %64 = load i32, i32* %square_free_count, align 4, !dbg !90
  store i32 %64, i32* @result, align 4, !dbg !91
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !92
  store i32 0, i32* %retval, align 4, !dbg !93
  %65 = load i32, i32* @x.1
  %66 = load i32, i32* @y.2
  %67 = sub i32 0, 1
  %68 = add i32 %65, %67
  %69 = sub i32 %65, 1
  %70 = mul i32 %65, %68
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %66, 10
  %74 = xor i1 %72, true
  %75 = xor i1 %73, true
  %76 = xor i1 true, true
  %77 = and i1 %74, true
  %78 = and i1 %72, %76
  %79 = and i1 %75, true
  %80 = and i1 %73, %76
  %81 = or i1 %77, %78
  %82 = or i1 %79, %80
  %83 = xor i1 %81, %82
  %84 = or i1 %74, %75
  %85 = xor i1 %84, true
  %86 = or i1 true, %76
  %87 = and i1 %85, %86
  %88 = or i1 %83, %87
  %89 = or i1 %72, %73
  %90 = select i1 %88, i32 -1048210954, i32 -134298068
  store i32 %90, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  store i32 1251536864, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %91 = load i32, i32* @x.1
  %92 = load i32, i32* @y.2
  %93 = sub i32 %91, 1321708787
  %94 = sub i32 %93, 1
  %95 = add i32 %94, 1321708787
  %96 = sub i32 %91, 1
  %97 = mul i32 %91, %95
  %98 = urem i32 %97, 2
  %99 = icmp eq i32 %98, 0
  %100 = icmp slt i32 %92, 10
  %101 = xor i1 %99, true
  %102 = xor i1 %100, true
  %103 = xor i1 true, true
  %104 = and i1 %101, true
  %105 = and i1 %99, %103
  %106 = and i1 %102, true
  %107 = and i1 %100, %103
  %108 = or i1 %104, %105
  %109 = or i1 %106, %107
  %110 = xor i1 %108, %109
  %111 = or i1 %101, %102
  %112 = xor i1 %111, true
  %113 = or i1 true, %103
  %114 = and i1 %112, %113
  %115 = or i1 %110, %114
  %116 = or i1 %99, %100
  %117 = select i1 %115, i32 -688301147, i32 1440980760
  store i32 %117, i32* %switchVar
  br label %loopEnd

originalBB11:                                     ; preds = %loopEntry
  %118 = load i32, i32* %retval, align 4, !dbg !94
  store i32 %118, i32* %.reg2mem16
  %119 = load i32, i32* @x.1
  %120 = load i32, i32* @y.2
  %121 = sub i32 %119, 269363911
  %122 = sub i32 %121, 1
  %123 = add i32 %122, 269363911
  %124 = sub i32 %119, 1
  %125 = mul i32 %119, %123
  %126 = urem i32 %125, 2
  %127 = icmp eq i32 %126, 0
  %128 = icmp slt i32 %120, 10
  %129 = and i1 %127, %128
  %130 = xor i1 %127, %128
  %131 = or i1 %129, %130
  %132 = or i1 %127, %128
  %133 = select i1 %131, i32 -1514337332, i32 1440980760
  store i32 %133, i32* %switchVar
  br label %loopEnd

originalBBpart213:                                ; preds = %loopEntry
  %.reload17 = load volatile i32, i32* %.reg2mem16
  ret i32 %.reload17, !dbg !94

originalBBalteredBB:                              ; preds = %loopEntry
  %134 = load i32, i32* %i, align 4, !dbg !74
  %135 = load i32, i32* %argc.addr, align 4, !dbg !76
  %cmp1alteredBB = icmp slt i32 %134, %135, !dbg !77
  store i32 -1689357548, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %136 = load i32, i32* %square_free_count, align 4, !dbg !90
  store i32 %136, i32* @result, align 4, !dbg !91
  %call6alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !92
  store i32 0, i32* %retval, align 4, !dbg !93
  store i32 -467842804, i32* %switchVar
  br label %loopEnd

originalBB11alteredBB:                            ; preds = %loopEntry
  %137 = load i32, i32* %retval, align 4, !dbg !94
  store i32 -688301147, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB11alteredBB, %originalBB7alteredBB, %originalBBalteredBB, %originalBB11, %return, %originalBBpart29, %originalBB7, %for.end, %for.inc, %if.end4, %if.then3, %for.body, %originalBBpart2, %originalBB, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/square_free_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/square_free_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_square_free", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!16 = !DILocation(line: 26, column: 24, scope: !12)
!17 = !DILocation(line: 27, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!19 = !DILocation(line: 27, column: 11, scope: !18)
!20 = !DILocation(line: 28, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 27, column: 17)
!22 = !DILocation(line: 30, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 9)
!24 = !DILocation(line: 30, column: 11, scope: !23)
!25 = !DILocation(line: 31, column: 14, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 30, column: 16)
!27 = !DILocation(line: 31, column: 13, scope: !26)
!28 = !DILocation(line: 31, column: 11, scope: !26)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 33, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!31 = !DILocation(line: 33, column: 14, scope: !30)
!32 = !DILocation(line: 33, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 33, column: 5)
!34 = !DILocation(line: 33, column: 25, scope: !33)
!35 = !DILocation(line: 33, column: 23, scope: !33)
!36 = !DILocation(line: 33, column: 30, scope: !33)
!37 = !DILocation(line: 33, column: 27, scope: !33)
!38 = !DILocalVariable(name: "square", scope: !39, file: !6, line: 34, type: !7)
!39 = distinct !DILexicalBlock(scope: !33, file: !6, line: 33, column: 38)
!40 = !DILocation(line: 34, column: 13, scope: !39)
!41 = !DILocation(line: 34, column: 22, scope: !39)
!42 = !DILocation(line: 34, column: 26, scope: !39)
!43 = !DILocation(line: 34, column: 24, scope: !39)
!44 = !DILocation(line: 35, column: 13, scope: !45)
!45 = distinct !DILexicalBlock(scope: !39, file: !6, line: 35, column: 13)
!46 = !DILocation(line: 35, column: 17, scope: !45)
!47 = !DILocation(line: 35, column: 15, scope: !45)
!48 = !DILocation(line: 35, column: 24, scope: !45)
!49 = !DILocation(line: 36, column: 13, scope: !50)
!50 = distinct !DILexicalBlock(scope: !45, file: !6, line: 35, column: 30)
!51 = !DILocation(line: 33, column: 34, scope: !33)
!52 = !DILocation(line: 39, column: 5, scope: !12)
!53 = !DILocation(line: 40, column: 1, scope: !12)
!54 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 42, type: !55, scopeLine: 42, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!55 = !DISubroutineType(types: !56)
!56 = !{!7, !7, !57}
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!58 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 64)
!59 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!60 = !DILocalVariable(name: "argc", arg: 1, scope: !54, file: !6, line: 42, type: !7)
!61 = !DILocation(line: 42, column: 14, scope: !54)
!62 = !DILocalVariable(name: "argv", arg: 2, scope: !54, file: !6, line: 42, type: !57)
!63 = !DILocation(line: 42, column: 26, scope: !54)
!64 = !DILocation(line: 43, column: 9, scope: !65)
!65 = distinct !DILexicalBlock(scope: !54, file: !6, line: 43, column: 9)
!66 = !DILocation(line: 43, column: 14, scope: !65)
!67 = !DILocation(line: 44, column: 9, scope: !68)
!68 = distinct !DILexicalBlock(scope: !65, file: !6, line: 43, column: 20)
!69 = !DILocalVariable(name: "square_free_count", scope: !54, file: !6, line: 47, type: !7)
!70 = !DILocation(line: 47, column: 9, scope: !54)
!71 = !DILocalVariable(name: "i", scope: !72, file: !6, line: 49, type: !7)
!72 = distinct !DILexicalBlock(scope: !54, file: !6, line: 49, column: 5)
!73 = !DILocation(line: 49, column: 14, scope: !72)
!74 = !DILocation(line: 49, column: 21, scope: !75)
!75 = distinct !DILexicalBlock(scope: !72, file: !6, line: 49, column: 5)
!76 = !DILocation(line: 49, column: 25, scope: !75)
!77 = !DILocation(line: 49, column: 23, scope: !75)
!78 = !DILocalVariable(name: "value", scope: !79, file: !6, line: 50, type: !7)
!79 = distinct !DILexicalBlock(scope: !75, file: !6, line: 49, column: 36)
!80 = !DILocation(line: 50, column: 13, scope: !79)
!81 = !DILocation(line: 50, column: 26, scope: !79)
!82 = !DILocation(line: 50, column: 31, scope: !79)
!83 = !DILocation(line: 50, column: 21, scope: !79)
!84 = !DILocation(line: 51, column: 28, scope: !85)
!85 = distinct !DILexicalBlock(scope: !79, file: !6, line: 51, column: 13)
!86 = !DILocation(line: 51, column: 13, scope: !85)
!87 = !DILocation(line: 52, column: 30, scope: !88)
!88 = distinct !DILexicalBlock(scope: !85, file: !6, line: 51, column: 36)
!89 = !DILocation(line: 49, column: 31, scope: !75)
!90 = !DILocation(line: 56, column: 14, scope: !54)
!91 = !DILocation(line: 56, column: 12, scope: !54)
!92 = !DILocation(line: 58, column: 5, scope: !54)
!93 = !DILocation(line: 60, column: 5, scope: !54)
!94 = !DILocation(line: 61, column: 1, scope: !54)

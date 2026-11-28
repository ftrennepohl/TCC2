; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/number/composite_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/number/composite_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @is_prime(i32 %n) #0 !dbg !12 {
entry:
  %cmp7.reg2mem = alloca i1
  %cmp4.reg2mem = alloca i1
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %n.addr = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !15, metadata !DIExpression()), !dbg !16
  %0 = load i32, i32* %n.addr, align 4, !dbg !17
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1853741616, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar46 = load i32, i32* %switchVar
  switch i32 %switchVar46, label %switchDefault [
    i32 1853741616, label %first
    i32 -251005893, label %if.then
    i32 -1242812484, label %if.end
    i32 360476967, label %originalBB
    i32 276885676, label %originalBBpart2
    i32 -1346344656, label %if.then2
    i32 804440104, label %if.end3
    i32 -1383692210, label %originalBB12
    i32 -1719411445, label %originalBBpart217
    i32 622537057, label %if.then5
    i32 -1863714857, label %if.end6
    i32 912960933, label %originalBB19
    i32 -969213296, label %originalBBpart221
    i32 -1784907534, label %for.cond
    i32 -631886038, label %originalBB23
    i32 -35733516, label %originalBBpart240
    i32 -1799423911, label %for.body
    i32 -1445388504, label %if.then10
    i32 1869624406, label %if.end11
    i32 -1731372825, label %for.inc
    i32 -1646550928, label %for.end
    i32 -732161625, label %originalBB42
    i32 722341940, label %originalBBpart244
    i32 1374698126, label %return
    i32 -364841220, label %originalBBalteredBB
    i32 -877728863, label %originalBB12alteredBB
    i32 -1702865727, label %originalBB19alteredBB
    i32 -2052329834, label %originalBB23alteredBB
    i32 332782641, label %originalBB42alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !19
  %1 = select i1 %cmp, i32 -251005893, i32 -1242812484
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !20
  store i32 1374698126, i32* %switchVar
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
  %11 = and i1 %9, %10
  %12 = xor i1 %9, %10
  %13 = or i1 %11, %12
  %14 = or i1 %9, %10
  %15 = select i1 %13, i32 360476967, i32 -364841220
  store i32 %15, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %16 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1 = icmp eq i32 %16, 2, !dbg !24
  store i1 %cmp1, i1* %cmp1.reg2mem
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 %17, -526647896
  %20 = sub i32 %19, 1
  %21 = add i32 %20, -526647896
  %22 = sub i32 %17, 1
  %23 = mul i32 %17, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %18, 10
  %27 = and i1 %25, %26
  %28 = xor i1 %25, %26
  %29 = or i1 %27, %28
  %30 = or i1 %25, %26
  %31 = select i1 %29, i32 276885676, i32 -364841220
  store i32 %31, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %32 = select i1 %cmp1.reload, i32 -1346344656, i32 804440104
  store i32 %32, i32* %switchVar
  br label %loopEnd

if.then2:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 1374698126, i32* %switchVar
  br label %loopEnd

if.end3:                                          ; preds = %loopEntry
  %33 = load i32, i32* @x
  %34 = load i32, i32* @y
  %35 = sub i32 %33, 1413314485
  %36 = sub i32 %35, 1
  %37 = add i32 %36, 1413314485
  %38 = sub i32 %33, 1
  %39 = mul i32 %33, %37
  %40 = urem i32 %39, 2
  %41 = icmp eq i32 %40, 0
  %42 = icmp slt i32 %34, 10
  %43 = xor i1 %41, true
  %44 = xor i1 %42, true
  %45 = xor i1 true, true
  %46 = and i1 %43, true
  %47 = and i1 %41, %45
  %48 = and i1 %44, true
  %49 = and i1 %42, %45
  %50 = or i1 %46, %47
  %51 = or i1 %48, %49
  %52 = xor i1 %50, %51
  %53 = or i1 %43, %44
  %54 = xor i1 %53, true
  %55 = or i1 true, %45
  %56 = and i1 %54, %55
  %57 = or i1 %52, %56
  %58 = or i1 %41, %42
  %59 = select i1 %57, i32 -1383692210, i32 -877728863
  store i32 %59, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  %60 = load i32, i32* %n.addr, align 4, !dbg !27
  %rem = srem i32 %60, 2, !dbg !29
  %cmp4 = icmp eq i32 %rem, 0, !dbg !30
  store i1 %cmp4, i1* %cmp4.reg2mem
  %61 = load i32, i32* @x
  %62 = load i32, i32* @y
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
  %74 = select i1 %72, i32 -1719411445, i32 -877728863
  store i32 %74, i32* %switchVar
  br label %loopEnd

originalBBpart217:                                ; preds = %loopEntry
  %cmp4.reload = load volatile i1, i1* %cmp4.reg2mem
  %75 = select i1 %cmp4.reload, i32 622537057, i32 -1863714857
  store i32 %75, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !31
  store i32 1374698126, i32* %switchVar
  br label %loopEnd

if.end6:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !33, metadata !DIExpression()), !dbg !35
  %76 = load i32, i32* @x
  %77 = load i32, i32* @y
  %78 = sub i32 %76, -1517063964
  %79 = sub i32 %78, 1
  %80 = add i32 %79, -1517063964
  %81 = sub i32 %76, 1
  %82 = mul i32 %76, %80
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %77, 10
  %86 = and i1 %84, %85
  %87 = xor i1 %84, %85
  %88 = or i1 %86, %87
  %89 = or i1 %84, %85
  %90 = select i1 %88, i32 912960933, i32 -1702865727
  store i32 %90, i32* %switchVar
  br label %loopEnd

originalBB19:                                     ; preds = %loopEntry
  store i32 3, i32* %i, align 4, !dbg !35
  %91 = load i32, i32* @x
  %92 = load i32, i32* @y
  %93 = sub i32 0, 1
  %94 = add i32 %91, %93
  %95 = sub i32 %91, 1
  %96 = mul i32 %91, %94
  %97 = urem i32 %96, 2
  %98 = icmp eq i32 %97, 0
  %99 = icmp slt i32 %92, 10
  %100 = and i1 %98, %99
  %101 = xor i1 %98, %99
  %102 = or i1 %100, %101
  %103 = or i1 %98, %99
  %104 = select i1 %102, i32 -969213296, i32 -1702865727
  store i32 %104, i32* %switchVar
  br label %loopEnd

originalBBpart221:                                ; preds = %loopEntry
  store i32 -1784907534, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %105 = load i32, i32* @x
  %106 = load i32, i32* @y
  %107 = sub i32 %105, -1596192365
  %108 = sub i32 %107, 1
  %109 = add i32 %108, -1596192365
  %110 = sub i32 %105, 1
  %111 = mul i32 %105, %109
  %112 = urem i32 %111, 2
  %113 = icmp eq i32 %112, 0
  %114 = icmp slt i32 %106, 10
  %115 = and i1 %113, %114
  %116 = xor i1 %113, %114
  %117 = or i1 %115, %116
  %118 = or i1 %113, %114
  %119 = select i1 %117, i32 -631886038, i32 -2052329834
  store i32 %119, i32* %switchVar
  br label %loopEnd

originalBB23:                                     ; preds = %loopEntry
  %120 = load i32, i32* %i, align 4, !dbg !36
  %121 = load i32, i32* %i, align 4, !dbg !38
  %mul = mul nsw i32 %120, %121, !dbg !39
  %122 = load i32, i32* %n.addr, align 4, !dbg !40
  %cmp7 = icmp sle i32 %mul, %122, !dbg !41
  store i1 %cmp7, i1* %cmp7.reg2mem
  %123 = load i32, i32* @x
  %124 = load i32, i32* @y
  %125 = sub i32 %123, 1642886063
  %126 = sub i32 %125, 1
  %127 = add i32 %126, 1642886063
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
  %149 = select i1 %147, i32 -35733516, i32 -2052329834
  store i32 %149, i32* %switchVar
  br label %loopEnd

originalBBpart240:                                ; preds = %loopEntry
  %cmp7.reload = load volatile i1, i1* %cmp7.reg2mem
  %150 = select i1 %cmp7.reload, i32 -1799423911, i32 -1646550928
  store i32 %150, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %151 = load i32, i32* %n.addr, align 4, !dbg !42
  %152 = load i32, i32* %i, align 4, !dbg !45
  %rem8 = srem i32 %151, %152, !dbg !46
  %cmp9 = icmp eq i32 %rem8, 0, !dbg !47
  %153 = select i1 %cmp9, i32 -1445388504, i32 1869624406
  store i32 %153, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  store i32 0, i32* %retval, align 4, !dbg !48
  store i32 1374698126, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  store i32 -1731372825, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %154 = load i32, i32* %i, align 4, !dbg !50
  %155 = add i32 %154, 1811711883
  %156 = add i32 %155, 2
  %157 = sub i32 %156, 1811711883
  %add = add nsw i32 %154, 2, !dbg !50
  store i32 %157, i32* %i, align 4, !dbg !50
  store i32 -1784907534, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %158 = load i32, i32* @x
  %159 = load i32, i32* @y
  %160 = sub i32 %158, -141047271
  %161 = sub i32 %160, 1
  %162 = add i32 %161, -141047271
  %163 = sub i32 %158, 1
  %164 = mul i32 %158, %162
  %165 = urem i32 %164, 2
  %166 = icmp eq i32 %165, 0
  %167 = icmp slt i32 %159, 10
  %168 = xor i1 %166, true
  %169 = xor i1 %167, true
  %170 = xor i1 true, true
  %171 = and i1 %168, true
  %172 = and i1 %166, %170
  %173 = and i1 %169, true
  %174 = and i1 %167, %170
  %175 = or i1 %171, %172
  %176 = or i1 %173, %174
  %177 = xor i1 %175, %176
  %178 = or i1 %168, %169
  %179 = xor i1 %178, true
  %180 = or i1 true, %170
  %181 = and i1 %179, %180
  %182 = or i1 %177, %181
  %183 = or i1 %166, %167
  %184 = select i1 %182, i32 -732161625, i32 332782641
  store i32 %184, i32* %switchVar
  br label %loopEnd

originalBB42:                                     ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !51
  %185 = load i32, i32* @x
  %186 = load i32, i32* @y
  %187 = add i32 %185, 817768726
  %188 = sub i32 %187, 1
  %189 = sub i32 %188, 817768726
  %190 = sub i32 %185, 1
  %191 = mul i32 %185, %189
  %192 = urem i32 %191, 2
  %193 = icmp eq i32 %192, 0
  %194 = icmp slt i32 %186, 10
  %195 = and i1 %193, %194
  %196 = xor i1 %193, %194
  %197 = or i1 %195, %196
  %198 = or i1 %193, %194
  %199 = select i1 %197, i32 722341940, i32 332782641
  store i32 %199, i32* %switchVar
  br label %loopEnd

originalBBpart244:                                ; preds = %loopEntry
  store i32 1374698126, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %200 = load i32, i32* %retval, align 4, !dbg !52
  ret i32 %200, !dbg !52

originalBBalteredBB:                              ; preds = %loopEntry
  %201 = load i32, i32* %n.addr, align 4, !dbg !22
  %cmp1alteredBB = icmp eq i32 %201, 2, !dbg !24
  store i32 360476967, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  %202 = load i32, i32* %n.addr, align 4, !dbg !27
  %203 = sub i32 0, %202
  %204 = add i32 0, %203
  %_ = sub i32 0, %202
  %205 = sub i32 %204, -257807961
  %206 = add i32 %205, 2
  %207 = add i32 %206, -257807961
  %gen = add i32 %204, 2
  %_13 = shl i32 %202, 2
  %_14 = shl i32 %202, 2
  %_15 = shl i32 %202, 2
  %remalteredBB = srem i32 %202, 2, !dbg !29
  %cmp4alteredBB = icmp eq i32 %remalteredBB, 0, !dbg !30
  store i32 -1383692210, i32* %switchVar
  br label %loopEnd

originalBB19alteredBB:                            ; preds = %loopEntry
  store i32 3, i32* %i, align 4, !dbg !35
  store i32 912960933, i32* %switchVar
  br label %loopEnd

originalBB23alteredBB:                            ; preds = %loopEntry
  %208 = load i32, i32* %i, align 4, !dbg !36
  %209 = load i32, i32* %i, align 4, !dbg !38
  %210 = add i32 0, 752358734
  %211 = sub i32 %210, %208
  %212 = sub i32 %211, 752358734
  %_24 = sub i32 0, %208
  %213 = sub i32 0, %212
  %214 = sub i32 0, %209
  %215 = add i32 %213, %214
  %216 = sub i32 0, %215
  %gen25 = add i32 %212, %209
  %217 = add i32 0, 497123919
  %218 = sub i32 %217, %208
  %219 = sub i32 %218, 497123919
  %_26 = sub i32 0, %208
  %220 = add i32 %219, -1996299347
  %221 = add i32 %220, %209
  %222 = sub i32 %221, -1996299347
  %gen27 = add i32 %219, %209
  %_28 = shl i32 %208, %209
  %223 = add i32 %208, -1867621403
  %224 = sub i32 %223, %209
  %225 = sub i32 %224, -1867621403
  %_29 = sub i32 %208, %209
  %gen30 = mul i32 %225, %209
  %_31 = shl i32 %208, %209
  %226 = sub i32 0, %209
  %227 = add i32 %208, %226
  %_32 = sub i32 %208, %209
  %gen33 = mul i32 %227, %209
  %228 = add i32 0, -1610262411
  %229 = sub i32 %228, %208
  %230 = sub i32 %229, -1610262411
  %_34 = sub i32 0, %208
  %231 = add i32 %230, -891058122
  %232 = add i32 %231, %209
  %233 = sub i32 %232, -891058122
  %gen35 = add i32 %230, %209
  %_36 = shl i32 %208, %209
  %234 = sub i32 %208, -270226699
  %235 = sub i32 %234, %209
  %236 = add i32 %235, -270226699
  %_37 = sub i32 %208, %209
  %gen38 = mul i32 %236, %209
  %mulalteredBB = mul nsw i32 %208, %209, !dbg !39
  %237 = load i32, i32* %n.addr, align 4, !dbg !40
  %cmp7alteredBB = icmp sle i32 %mulalteredBB, %237, !dbg !41
  store i32 -631886038, i32* %switchVar
  br label %loopEnd

originalBB42alteredBB:                            ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !51
  store i32 -732161625, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB42alteredBB, %originalBB23alteredBB, %originalBB19alteredBB, %originalBB12alteredBB, %originalBBalteredBB, %originalBBpart244, %originalBB42, %for.end, %for.inc, %if.end11, %if.then10, %for.body, %originalBBpart240, %originalBB23, %for.cond, %originalBBpart221, %originalBB19, %if.end6, %if.then5, %originalBBpart217, %originalBB12, %if.end3, %if.then2, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !53 {
entry:
  %.reg2mem17 = alloca i32
  %cmp1.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %composite_count = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !59, metadata !DIExpression()), !dbg !60
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !61, metadata !DIExpression()), !dbg !62
  %0 = load i32, i32* %argc.addr, align 4, !dbg !63
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1742761541, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar16 = load i32, i32* %switchVar
  switch i32 %switchVar16, label %switchDefault [
    i32 1742761541, label %first
    i32 -2010893195, label %if.then
    i32 -2089280033, label %if.end
    i32 -1028642282, label %originalBB
    i32 -778944725, label %originalBBpart2
    i32 -954593840, label %for.cond
    i32 1237162942, label %originalBB8
    i32 618124795, label %originalBBpart210
    i32 1359905337, label %for.body
    i32 -774338927, label %land.lhs.true
    i32 -361239889, label %if.then4
    i32 1669340767, label %if.end5
    i32 2007129030, label %for.inc
    i32 1786647148, label %for.end
    i32 1841447936, label %return
    i32 1602108007, label %originalBB12
    i32 1327995595, label %originalBBpart214
    i32 -350107170, label %originalBBalteredBB
    i32 209328512, label %originalBB8alteredBB
    i32 -131554567, label %originalBB12alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !65
  %1 = select i1 %cmp, i32 -2010893195, i32 -2089280033
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !66
  store i32 1841447936, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %composite_count, metadata !68, metadata !DIExpression()), !dbg !69
  %2 = load i32, i32* @x.1
  %3 = load i32, i32* @y.2
  %4 = sub i32 %2, 2026828274
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 2026828274
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 -1028642282, i32 -350107170
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 0, i32* %composite_count, align 4, !dbg !69
  call void @llvm.dbg.declare(metadata i32* %i, metadata !70, metadata !DIExpression()), !dbg !72
  store i32 1, i32* %i, align 4, !dbg !72
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
  %19 = sub i32 %17, -931970880
  %20 = sub i32 %19, 1
  %21 = add i32 %20, -931970880
  %22 = sub i32 %17, 1
  %23 = mul i32 %17, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %18, 10
  %27 = xor i1 %25, true
  %28 = xor i1 %26, true
  %29 = xor i1 false, true
  %30 = and i1 %27, false
  %31 = and i1 %25, %29
  %32 = and i1 %28, false
  %33 = and i1 %26, %29
  %34 = or i1 %30, %31
  %35 = or i1 %32, %33
  %36 = xor i1 %34, %35
  %37 = or i1 %27, %28
  %38 = xor i1 %37, true
  %39 = or i1 false, %29
  %40 = and i1 %38, %39
  %41 = or i1 %36, %40
  %42 = or i1 %25, %26
  %43 = select i1 %41, i32 -778944725, i32 -350107170
  store i32 %43, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -954593840, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %44 = load i32, i32* @x.1
  %45 = load i32, i32* @y.2
  %46 = sub i32 %44, -1939903499
  %47 = sub i32 %46, 1
  %48 = add i32 %47, -1939903499
  %49 = sub i32 %44, 1
  %50 = mul i32 %44, %48
  %51 = urem i32 %50, 2
  %52 = icmp eq i32 %51, 0
  %53 = icmp slt i32 %45, 10
  %54 = xor i1 %52, true
  %55 = xor i1 %53, true
  %56 = xor i1 false, true
  %57 = and i1 %54, false
  %58 = and i1 %52, %56
  %59 = and i1 %55, false
  %60 = and i1 %53, %56
  %61 = or i1 %57, %58
  %62 = or i1 %59, %60
  %63 = xor i1 %61, %62
  %64 = or i1 %54, %55
  %65 = xor i1 %64, true
  %66 = or i1 false, %56
  %67 = and i1 %65, %66
  %68 = or i1 %63, %67
  %69 = or i1 %52, %53
  %70 = select i1 %68, i32 1237162942, i32 209328512
  store i32 %70, i32* %switchVar
  br label %loopEnd

originalBB8:                                      ; preds = %loopEntry
  %71 = load i32, i32* %i, align 4, !dbg !73
  %72 = load i32, i32* %argc.addr, align 4, !dbg !75
  %cmp1 = icmp slt i32 %71, %72, !dbg !76
  store i1 %cmp1, i1* %cmp1.reg2mem
  %73 = load i32, i32* @x.1
  %74 = load i32, i32* @y.2
  %75 = sub i32 %73, -733106501
  %76 = sub i32 %75, 1
  %77 = add i32 %76, -733106501
  %78 = sub i32 %73, 1
  %79 = mul i32 %73, %77
  %80 = urem i32 %79, 2
  %81 = icmp eq i32 %80, 0
  %82 = icmp slt i32 %74, 10
  %83 = and i1 %81, %82
  %84 = xor i1 %81, %82
  %85 = or i1 %83, %84
  %86 = or i1 %81, %82
  %87 = select i1 %85, i32 618124795, i32 209328512
  store i32 %87, i32* %switchVar
  br label %loopEnd

originalBBpart210:                                ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %88 = select i1 %cmp1.reload, i32 1359905337, i32 1786647148
  store i32 %88, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !77, metadata !DIExpression()), !dbg !79
  %89 = load i8**, i8*** %argv.addr, align 8, !dbg !80
  %90 = load i32, i32* %i, align 4, !dbg !81
  %idxprom = sext i32 %90 to i64, !dbg !80
  %arrayidx = getelementptr inbounds i8*, i8** %89, i64 %idxprom, !dbg !80
  %91 = load i8*, i8** %arrayidx, align 8, !dbg !80
  %call = call i32 @atoi(i8* %91), !dbg !82
  store i32 %call, i32* %value, align 4, !dbg !79
  %92 = load i32, i32* %value, align 4, !dbg !83
  %cmp2 = icmp sgt i32 %92, 1, !dbg !85
  %93 = select i1 %cmp2, i32 -774338927, i32 1669340767
  store i32 %93, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %94 = load i32, i32* %value, align 4, !dbg !86
  %call3 = call i32 @is_prime(i32 %94), !dbg !87
  %tobool = icmp ne i32 %call3, 0, !dbg !87
  %95 = select i1 %tobool, i32 1669340767, i32 -361239889
  store i32 %95, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %96 = load i32, i32* %composite_count, align 4, !dbg !88
  %97 = sub i32 %96, -1834406114
  %98 = add i32 %97, 1
  %99 = add i32 %98, -1834406114
  %inc = add nsw i32 %96, 1, !dbg !88
  store i32 %99, i32* %composite_count, align 4, !dbg !88
  store i32 1669340767, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  store i32 2007129030, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %100 = load i32, i32* %i, align 4, !dbg !90
  %101 = sub i32 0, 1
  %102 = sub i32 %100, %101
  %inc6 = add nsw i32 %100, 1, !dbg !90
  store i32 %102, i32* %i, align 4, !dbg !90
  store i32 -954593840, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %103 = load i32, i32* %composite_count, align 4, !dbg !91
  store i32 %103, i32* @result, align 4, !dbg !92
  %call7 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !93
  store i32 0, i32* %retval, align 4, !dbg !94
  store i32 1841447936, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %104 = load i32, i32* @x.1
  %105 = load i32, i32* @y.2
  %106 = sub i32 %104, -1651751117
  %107 = sub i32 %106, 1
  %108 = add i32 %107, -1651751117
  %109 = sub i32 %104, 1
  %110 = mul i32 %104, %108
  %111 = urem i32 %110, 2
  %112 = icmp eq i32 %111, 0
  %113 = icmp slt i32 %105, 10
  %114 = xor i1 %112, true
  %115 = xor i1 %113, true
  %116 = xor i1 true, true
  %117 = and i1 %114, true
  %118 = and i1 %112, %116
  %119 = and i1 %115, true
  %120 = and i1 %113, %116
  %121 = or i1 %117, %118
  %122 = or i1 %119, %120
  %123 = xor i1 %121, %122
  %124 = or i1 %114, %115
  %125 = xor i1 %124, true
  %126 = or i1 true, %116
  %127 = and i1 %125, %126
  %128 = or i1 %123, %127
  %129 = or i1 %112, %113
  %130 = select i1 %128, i32 1602108007, i32 -131554567
  store i32 %130, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  %131 = load i32, i32* %retval, align 4, !dbg !95
  store i32 %131, i32* %.reg2mem17
  %132 = load i32, i32* @x.1
  %133 = load i32, i32* @y.2
  %134 = sub i32 0, 1
  %135 = add i32 %132, %134
  %136 = sub i32 %132, 1
  %137 = mul i32 %132, %135
  %138 = urem i32 %137, 2
  %139 = icmp eq i32 %138, 0
  %140 = icmp slt i32 %133, 10
  %141 = and i1 %139, %140
  %142 = xor i1 %139, %140
  %143 = or i1 %141, %142
  %144 = or i1 %139, %140
  %145 = select i1 %143, i32 1327995595, i32 -131554567
  store i32 %145, i32* %switchVar
  br label %loopEnd

originalBBpart214:                                ; preds = %loopEntry
  %.reload18 = load volatile i32, i32* %.reg2mem17
  ret i32 %.reload18, !dbg !95

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 0, i32* %composite_count, align 4, !dbg !69
  call void @llvm.dbg.declare(metadata !4, metadata !96, metadata !DIExpression()), !dbg !72
  store i32 1, i32* %i, align 4, !dbg !72
  store i32 -1028642282, i32* %switchVar
  br label %loopEnd

originalBB8alteredBB:                             ; preds = %loopEntry
  %146 = load i32, i32* %i, align 4, !dbg !73
  %147 = load i32, i32* %argc.addr, align 4, !dbg !75
  %cmp1alteredBB = icmp slt i32 %146, %147, !dbg !76
  store i32 1237162942, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  %148 = load i32, i32* %retval, align 4, !dbg !95
  store i32 1602108007, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB12alteredBB, %originalBB8alteredBB, %originalBBalteredBB, %originalBB12, %return, %for.end, %for.inc, %if.end5, %if.then4, %land.lhs.true, %for.body, %originalBBpart210, %originalBB8, %for.cond, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/number/composite_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/number/composite_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "is_prime", scope: !6, file: !6, line: 23, type: !13, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7}
!15 = !DILocalVariable(name: "n", arg: 1, scope: !12, file: !6, line: 23, type: !7)
!16 = !DILocation(line: 23, column: 18, scope: !12)
!17 = !DILocation(line: 24, column: 9, scope: !18)
!18 = distinct !DILexicalBlock(scope: !12, file: !6, line: 24, column: 9)
!19 = !DILocation(line: 24, column: 11, scope: !18)
!20 = !DILocation(line: 25, column: 9, scope: !21)
!21 = distinct !DILexicalBlock(scope: !18, file: !6, line: 24, column: 17)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 11, scope: !23)
!25 = !DILocation(line: 28, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 17)
!27 = !DILocation(line: 30, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !12, file: !6, line: 30, column: 9)
!29 = !DILocation(line: 30, column: 11, scope: !28)
!30 = !DILocation(line: 30, column: 15, scope: !28)
!31 = !DILocation(line: 31, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !28, file: !6, line: 30, column: 21)
!33 = !DILocalVariable(name: "i", scope: !34, file: !6, line: 33, type: !7)
!34 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!35 = !DILocation(line: 33, column: 14, scope: !34)
!36 = !DILocation(line: 33, column: 21, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !6, line: 33, column: 5)
!38 = !DILocation(line: 33, column: 25, scope: !37)
!39 = !DILocation(line: 33, column: 23, scope: !37)
!40 = !DILocation(line: 33, column: 30, scope: !37)
!41 = !DILocation(line: 33, column: 27, scope: !37)
!42 = !DILocation(line: 34, column: 13, scope: !43)
!43 = distinct !DILexicalBlock(scope: !44, file: !6, line: 34, column: 13)
!44 = distinct !DILexicalBlock(scope: !37, file: !6, line: 33, column: 41)
!45 = !DILocation(line: 34, column: 17, scope: !43)
!46 = !DILocation(line: 34, column: 15, scope: !43)
!47 = !DILocation(line: 34, column: 19, scope: !43)
!48 = !DILocation(line: 35, column: 13, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 34, column: 25)
!50 = !DILocation(line: 33, column: 35, scope: !37)
!51 = !DILocation(line: 38, column: 5, scope: !12)
!52 = !DILocation(line: 39, column: 1, scope: !12)
!53 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !54, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!54 = !DISubroutineType(types: !55)
!55 = !{!7, !7, !56}
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!58 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!59 = !DILocalVariable(name: "argc", arg: 1, scope: !53, file: !6, line: 41, type: !7)
!60 = !DILocation(line: 41, column: 14, scope: !53)
!61 = !DILocalVariable(name: "argv", arg: 2, scope: !53, file: !6, line: 41, type: !56)
!62 = !DILocation(line: 41, column: 26, scope: !53)
!63 = !DILocation(line: 42, column: 9, scope: !64)
!64 = distinct !DILexicalBlock(scope: !53, file: !6, line: 42, column: 9)
!65 = !DILocation(line: 42, column: 14, scope: !64)
!66 = !DILocation(line: 43, column: 9, scope: !67)
!67 = distinct !DILexicalBlock(scope: !64, file: !6, line: 42, column: 20)
!68 = !DILocalVariable(name: "composite_count", scope: !53, file: !6, line: 46, type: !7)
!69 = !DILocation(line: 46, column: 9, scope: !53)
!70 = !DILocalVariable(name: "i", scope: !71, file: !6, line: 48, type: !7)
!71 = distinct !DILexicalBlock(scope: !53, file: !6, line: 48, column: 5)
!72 = !DILocation(line: 48, column: 14, scope: !71)
!73 = !DILocation(line: 48, column: 21, scope: !74)
!74 = distinct !DILexicalBlock(scope: !71, file: !6, line: 48, column: 5)
!75 = !DILocation(line: 48, column: 25, scope: !74)
!76 = !DILocation(line: 48, column: 23, scope: !74)
!77 = !DILocalVariable(name: "value", scope: !78, file: !6, line: 49, type: !7)
!78 = distinct !DILexicalBlock(scope: !74, file: !6, line: 48, column: 36)
!79 = !DILocation(line: 49, column: 13, scope: !78)
!80 = !DILocation(line: 49, column: 26, scope: !78)
!81 = !DILocation(line: 49, column: 31, scope: !78)
!82 = !DILocation(line: 49, column: 21, scope: !78)
!83 = !DILocation(line: 50, column: 13, scope: !84)
!84 = distinct !DILexicalBlock(scope: !78, file: !6, line: 50, column: 13)
!85 = !DILocation(line: 50, column: 19, scope: !84)
!86 = !DILocation(line: 50, column: 36, scope: !84)
!87 = !DILocation(line: 50, column: 27, scope: !84)
!88 = !DILocation(line: 51, column: 28, scope: !89)
!89 = distinct !DILexicalBlock(scope: !84, file: !6, line: 50, column: 44)
!90 = !DILocation(line: 48, column: 31, scope: !74)
!91 = !DILocation(line: 55, column: 14, scope: !53)
!92 = !DILocation(line: 55, column: 12, scope: !53)
!93 = !DILocation(line: 57, column: 5, scope: !53)
!94 = !DILocation(line: 59, column: 5, scope: !53)
!95 = !DILocation(line: 60, column: 1, scope: !53)
!96 = !DILocalVariable(name: "i", scope: !97, file: !6, line: 48, type: !7)
!97 = distinct !DILexicalBlock(scope: !98, file: !6, line: 48, column: 5)
!98 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 41, type: !54, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !4)
!99 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !100, splitDebugInlining: false, nameTableKind: None)
!100 = !{!101}
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(name: "result", scope: !99, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)

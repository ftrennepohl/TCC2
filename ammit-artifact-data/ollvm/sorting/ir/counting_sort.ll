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
  %cmp35.reg2mem = alloca i1
  %tobool20.reg2mem = alloca i1
  %cmp6.reg2mem = alloca i1
  %tobool.reg2mem = alloca i1
  %.reg2mem = alloca i32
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
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -638865976, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar156 = load i32, i32* %switchVar
  switch i32 %switchVar156, label %switchDefault [
    i32 -638865976, label %first
    i32 -1101762024, label %if.then
    i32 2040902912, label %if.end
    i32 -1341998708, label %originalBB
    i32 1297147764, label %originalBBpart2
    i32 -460101105, label %if.then1
    i32 511304045, label %if.end2
    i32 -1414991115, label %for.cond
    i32 -1976227648, label %for.body
    i32 -596086448, label %originalBB78
    i32 1637318353, label %originalBBpart283
    i32 1373990439, label %if.then8
    i32 -92333570, label %if.end9
    i32 -435088614, label %if.then14
    i32 1278354549, label %if.end15
    i32 -1989349873, label %originalBB85
    i32 -1011650911, label %originalBBpart287
    i32 2144042315, label %for.inc
    i32 -796368601, label %originalBB89
    i32 448055719, label %originalBBpart293
    i32 840364941, label %for.end
    i32 1031282760, label %originalBB95
    i32 1190402577, label %originalBBpart2106
    i32 -1542996689, label %if.then21
    i32 490017685, label %originalBB108
    i32 175158025, label %originalBBpart2110
    i32 1003855175, label %if.end22
    i32 118295379, label %for.cond24
    i32 1106886920, label %for.body27
    i32 474199904, label %for.inc30
    i32 -36893622, label %originalBB112
    i32 333251297, label %originalBBpart2118
    i32 2008755366, label %for.end32
    i32 -812926308, label %originalBB120
    i32 -1043696317, label %originalBBpart2122
    i32 -1253022859, label %for.cond34
    i32 -1100196742, label %originalBB124
    i32 668473948, label %originalBBpart2126
    i32 1781410735, label %for.body37
    i32 1008251446, label %originalBB128
    i32 -1741647203, label %originalBBpart2134
    i32 -1036435056, label %for.inc43
    i32 -174232048, label %originalBB136
    i32 -288138490, label %originalBBpart2150
    i32 -150929642, label %for.end45
    i32 -1647608934, label %for.cond47
    i32 -452216013, label %for.body50
    i32 585627785, label %originalBB152
    i32 -1981971365, label %originalBBpart2154
    i32 2038977842, label %while.cond
    i32 -434317593, label %while.body
    i32 -1237863684, label %while.end
    i32 -1969158275, label %for.inc60
    i32 30263996, label %for.end62
    i32 1027685288, label %return
    i32 448102844, label %originalBBalteredBB
    i32 649770385, label %originalBB78alteredBB
    i32 -1484668870, label %originalBB85alteredBB
    i32 1276581255, label %originalBB89alteredBB
    i32 -1899974151, label %originalBB95alteredBB
    i32 -2030657219, label %originalBB108alteredBB
    i32 -39344322, label %originalBB112alteredBB
    i32 1515258519, label %originalBB120alteredBB
    i32 -1720950719, label %originalBB124alteredBB
    i32 -1930592627, label %originalBB128alteredBB
    i32 -686662367, label %originalBB136alteredBB
    i32 -262514626, label %originalBB152alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 -1101762024, i32 2040902912
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 1027685288, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 %2, 1249042134
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 1249042134
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = xor i1 %10, true
  %13 = xor i1 %11, true
  %14 = xor i1 true, true
  %15 = and i1 %12, true
  %16 = and i1 %10, %14
  %17 = and i1 %13, true
  %18 = and i1 %11, %14
  %19 = or i1 %15, %16
  %20 = or i1 %17, %18
  %21 = xor i1 %19, %20
  %22 = or i1 %12, %13
  %23 = xor i1 %22, true
  %24 = or i1 true, %14
  %25 = and i1 %23, %24
  %26 = or i1 %21, %25
  %27 = or i1 %10, %11
  %28 = select i1 %26, i32 -1341998708, i32 448102844
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %29 = load i32, i32* %argc.addr, align 4, !dbg !32
  %30 = sub i32 0, 1
  %31 = add i32 %29, %30
  %sub = sub nsw i32 %29, 1, !dbg !33
  store i32 %31, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %data, metadata !34, metadata !DIExpression()), !dbg !35
  %32 = load i32, i32* %n, align 4, !dbg !36
  %conv = sext i32 %32 to i64, !dbg !37
  %mul = mul i64 %conv, 4, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %33 = bitcast i8* %call to i32*, !dbg !40
  store i32* %33, i32** %data, align 8, !dbg !35
  %34 = load i32*, i32** %data, align 8, !dbg !41
  %tobool = icmp ne i32* %34, null, !dbg !41
  store i1 %tobool, i1* %tobool.reg2mem
  %35 = load i32, i32* @x
  %36 = load i32, i32* @y
  %37 = sub i32 0, 1
  %38 = add i32 %35, %37
  %39 = sub i32 %35, 1
  %40 = mul i32 %35, %38
  %41 = urem i32 %40, 2
  %42 = icmp eq i32 %41, 0
  %43 = icmp slt i32 %36, 10
  %44 = and i1 %42, %43
  %45 = xor i1 %42, %43
  %46 = or i1 %44, %45
  %47 = or i1 %42, %43
  %48 = select i1 %46, i32 1297147764, i32 448102844
  store i32 %48, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %49 = select i1 %tobool.reload, i32 511304045, i32 -460101105
  store i32 %49, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !43
  store i32 1027685288, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %max, metadata !44, metadata !DIExpression()), !dbg !45
  store i32 0, i32* %max, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata i32* %i, metadata !46, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %i, align 4, !dbg !48
  store i32 -1414991115, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %50 = load i32, i32* %i, align 4, !dbg !49
  %51 = load i32, i32* %n, align 4, !dbg !51
  %cmp3 = icmp slt i32 %50, %51, !dbg !52
  %52 = select i1 %cmp3, i32 -1976227648, i32 840364941
  store i32 %52, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !53, metadata !DIExpression()), !dbg !55
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = sub i32 0, 1
  %56 = add i32 %53, %55
  %57 = sub i32 %53, 1
  %58 = mul i32 %53, %56
  %59 = urem i32 %58, 2
  %60 = icmp eq i32 %59, 0
  %61 = icmp slt i32 %54, 10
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
  %78 = select i1 %76, i32 -596086448, i32 649770385
  store i32 %78, i32* %switchVar
  br label %loopEnd

originalBB78:                                     ; preds = %loopEntry
  %79 = load i8**, i8*** %argv.addr, align 8, !dbg !56
  %80 = load i32, i32* %i, align 4, !dbg !57
  %81 = sub i32 0, 1
  %82 = sub i32 %80, %81
  %add = add nsw i32 %80, 1, !dbg !58
  %idxprom = sext i32 %82 to i64, !dbg !56
  %arrayidx = getelementptr inbounds i8*, i8** %79, i64 %idxprom, !dbg !56
  %83 = load i8*, i8** %arrayidx, align 8, !dbg !56
  %call5 = call i32 @atoi(i8* %83), !dbg !59
  store i32 %call5, i32* %value, align 4, !dbg !55
  %84 = load i32, i32* %value, align 4, !dbg !60
  %cmp6 = icmp slt i32 %84, 0, !dbg !62
  store i1 %cmp6, i1* %cmp6.reg2mem
  %85 = load i32, i32* @x
  %86 = load i32, i32* @y
  %87 = sub i32 %85, 140796771
  %88 = sub i32 %87, 1
  %89 = add i32 %88, 140796771
  %90 = sub i32 %85, 1
  %91 = mul i32 %85, %89
  %92 = urem i32 %91, 2
  %93 = icmp eq i32 %92, 0
  %94 = icmp slt i32 %86, 10
  %95 = xor i1 %93, true
  %96 = xor i1 %94, true
  %97 = xor i1 false, true
  %98 = and i1 %95, false
  %99 = and i1 %93, %97
  %100 = and i1 %96, false
  %101 = and i1 %94, %97
  %102 = or i1 %98, %99
  %103 = or i1 %100, %101
  %104 = xor i1 %102, %103
  %105 = or i1 %95, %96
  %106 = xor i1 %105, true
  %107 = or i1 false, %97
  %108 = and i1 %106, %107
  %109 = or i1 %104, %108
  %110 = or i1 %93, %94
  %111 = select i1 %109, i32 1637318353, i32 649770385
  store i32 %111, i32* %switchVar
  br label %loopEnd

originalBBpart283:                                ; preds = %loopEntry
  %cmp6.reload = load volatile i1, i1* %cmp6.reg2mem
  %112 = select i1 %cmp6.reload, i32 1373990439, i32 -92333570
  store i32 %112, i32* %switchVar
  br label %loopEnd

if.then8:                                         ; preds = %loopEntry
  %113 = load i32*, i32** %data, align 8, !dbg !63
  %114 = bitcast i32* %113 to i8*, !dbg !63
  call void @free(i8* %114), !dbg !65
  store i32 1, i32* %retval, align 4, !dbg !66
  store i32 1027685288, i32* %switchVar
  br label %loopEnd

if.end9:                                          ; preds = %loopEntry
  %115 = load i32, i32* %value, align 4, !dbg !67
  %116 = load i32*, i32** %data, align 8, !dbg !68
  %117 = load i32, i32* %i, align 4, !dbg !69
  %idxprom10 = sext i32 %117 to i64, !dbg !68
  %arrayidx11 = getelementptr inbounds i32, i32* %116, i64 %idxprom10, !dbg !68
  store i32 %115, i32* %arrayidx11, align 4, !dbg !70
  %118 = load i32, i32* %value, align 4, !dbg !71
  %119 = load i32, i32* %max, align 4, !dbg !73
  %cmp12 = icmp sgt i32 %118, %119, !dbg !74
  %120 = select i1 %cmp12, i32 -435088614, i32 1278354549
  store i32 %120, i32* %switchVar
  br label %loopEnd

if.then14:                                        ; preds = %loopEntry
  %121 = load i32, i32* %value, align 4, !dbg !75
  store i32 %121, i32* %max, align 4, !dbg !76
  store i32 1278354549, i32* %switchVar
  br label %loopEnd

if.end15:                                         ; preds = %loopEntry
  %122 = load i32, i32* @x
  %123 = load i32, i32* @y
  %124 = sub i32 0, 1
  %125 = add i32 %122, %124
  %126 = sub i32 %122, 1
  %127 = mul i32 %122, %125
  %128 = urem i32 %127, 2
  %129 = icmp eq i32 %128, 0
  %130 = icmp slt i32 %123, 10
  %131 = and i1 %129, %130
  %132 = xor i1 %129, %130
  %133 = or i1 %131, %132
  %134 = or i1 %129, %130
  %135 = select i1 %133, i32 -1989349873, i32 -1484668870
  store i32 %135, i32* %switchVar
  br label %loopEnd

originalBB85:                                     ; preds = %loopEntry
  %136 = load i32, i32* @x
  %137 = load i32, i32* @y
  %138 = sub i32 %136, 2005767243
  %139 = sub i32 %138, 1
  %140 = add i32 %139, 2005767243
  %141 = sub i32 %136, 1
  %142 = mul i32 %136, %140
  %143 = urem i32 %142, 2
  %144 = icmp eq i32 %143, 0
  %145 = icmp slt i32 %137, 10
  %146 = and i1 %144, %145
  %147 = xor i1 %144, %145
  %148 = or i1 %146, %147
  %149 = or i1 %144, %145
  %150 = select i1 %148, i32 -1011650911, i32 -1484668870
  store i32 %150, i32* %switchVar
  br label %loopEnd

originalBBpart287:                                ; preds = %loopEntry
  store i32 2144042315, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %151 = load i32, i32* @x
  %152 = load i32, i32* @y
  %153 = sub i32 %151, 997367425
  %154 = sub i32 %153, 1
  %155 = add i32 %154, 997367425
  %156 = sub i32 %151, 1
  %157 = mul i32 %151, %155
  %158 = urem i32 %157, 2
  %159 = icmp eq i32 %158, 0
  %160 = icmp slt i32 %152, 10
  %161 = and i1 %159, %160
  %162 = xor i1 %159, %160
  %163 = or i1 %161, %162
  %164 = or i1 %159, %160
  %165 = select i1 %163, i32 -796368601, i32 1276581255
  store i32 %165, i32* %switchVar
  br label %loopEnd

originalBB89:                                     ; preds = %loopEntry
  %166 = load i32, i32* %i, align 4, !dbg !77
  %167 = sub i32 0, 1
  %168 = sub i32 %166, %167
  %inc = add nsw i32 %166, 1, !dbg !77
  store i32 %168, i32* %i, align 4, !dbg !77
  %169 = load i32, i32* @x
  %170 = load i32, i32* @y
  %171 = sub i32 0, 1
  %172 = add i32 %169, %171
  %173 = sub i32 %169, 1
  %174 = mul i32 %169, %172
  %175 = urem i32 %174, 2
  %176 = icmp eq i32 %175, 0
  %177 = icmp slt i32 %170, 10
  %178 = xor i1 %176, true
  %179 = xor i1 %177, true
  %180 = xor i1 true, true
  %181 = and i1 %178, true
  %182 = and i1 %176, %180
  %183 = and i1 %179, true
  %184 = and i1 %177, %180
  %185 = or i1 %181, %182
  %186 = or i1 %183, %184
  %187 = xor i1 %185, %186
  %188 = or i1 %178, %179
  %189 = xor i1 %188, true
  %190 = or i1 true, %180
  %191 = and i1 %189, %190
  %192 = or i1 %187, %191
  %193 = or i1 %176, %177
  %194 = select i1 %192, i32 448055719, i32 1276581255
  store i32 %194, i32* %switchVar
  br label %loopEnd

originalBBpart293:                                ; preds = %loopEntry
  store i32 -1414991115, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32** %count, metadata !78, metadata !DIExpression()), !dbg !79
  %195 = load i32, i32* @x
  %196 = load i32, i32* @y
  %197 = sub i32 %195, -1168836118
  %198 = sub i32 %197, 1
  %199 = add i32 %198, -1168836118
  %200 = sub i32 %195, 1
  %201 = mul i32 %195, %199
  %202 = urem i32 %201, 2
  %203 = icmp eq i32 %202, 0
  %204 = icmp slt i32 %196, 10
  %205 = and i1 %203, %204
  %206 = xor i1 %203, %204
  %207 = or i1 %205, %206
  %208 = or i1 %203, %204
  %209 = select i1 %207, i32 1031282760, i32 -1899974151
  store i32 %209, i32* %switchVar
  br label %loopEnd

originalBB95:                                     ; preds = %loopEntry
  %210 = load i32, i32* %max, align 4, !dbg !80
  %211 = sub i32 0, %210
  %212 = sub i32 0, 1
  %213 = add i32 %211, %212
  %214 = sub i32 0, %213
  %add16 = add nsw i32 %210, 1, !dbg !81
  %conv17 = sext i32 %214 to i64, !dbg !82
  %mul18 = mul i64 %conv17, 4, !dbg !83
  %call19 = call i8* @malloc(i64 %mul18), !dbg !84
  %215 = bitcast i8* %call19 to i32*, !dbg !85
  store i32* %215, i32** %count, align 8, !dbg !79
  %216 = load i32*, i32** %count, align 8, !dbg !86
  %tobool20 = icmp ne i32* %216, null, !dbg !86
  store i1 %tobool20, i1* %tobool20.reg2mem
  %217 = load i32, i32* @x
  %218 = load i32, i32* @y
  %219 = sub i32 %217, 699979440
  %220 = sub i32 %219, 1
  %221 = add i32 %220, 699979440
  %222 = sub i32 %217, 1
  %223 = mul i32 %217, %221
  %224 = urem i32 %223, 2
  %225 = icmp eq i32 %224, 0
  %226 = icmp slt i32 %218, 10
  %227 = and i1 %225, %226
  %228 = xor i1 %225, %226
  %229 = or i1 %227, %228
  %230 = or i1 %225, %226
  %231 = select i1 %229, i32 1190402577, i32 -1899974151
  store i32 %231, i32* %switchVar
  br label %loopEnd

originalBBpart2106:                               ; preds = %loopEntry
  %tobool20.reload = load volatile i1, i1* %tobool20.reg2mem
  %232 = select i1 %tobool20.reload, i32 1003855175, i32 -1542996689
  store i32 %232, i32* %switchVar
  br label %loopEnd

if.then21:                                        ; preds = %loopEntry
  %233 = load i32, i32* @x
  %234 = load i32, i32* @y
  %235 = sub i32 %233, 1015405256
  %236 = sub i32 %235, 1
  %237 = add i32 %236, 1015405256
  %238 = sub i32 %233, 1
  %239 = mul i32 %233, %237
  %240 = urem i32 %239, 2
  %241 = icmp eq i32 %240, 0
  %242 = icmp slt i32 %234, 10
  %243 = and i1 %241, %242
  %244 = xor i1 %241, %242
  %245 = or i1 %243, %244
  %246 = or i1 %241, %242
  %247 = select i1 %245, i32 490017685, i32 -2030657219
  store i32 %247, i32* %switchVar
  br label %loopEnd

originalBB108:                                    ; preds = %loopEntry
  %248 = load i32*, i32** %data, align 8, !dbg !88
  %249 = bitcast i32* %248 to i8*, !dbg !88
  call void @free(i8* %249), !dbg !90
  store i32 1, i32* %retval, align 4, !dbg !91
  %250 = load i32, i32* @x
  %251 = load i32, i32* @y
  %252 = sub i32 0, 1
  %253 = add i32 %250, %252
  %254 = sub i32 %250, 1
  %255 = mul i32 %250, %253
  %256 = urem i32 %255, 2
  %257 = icmp eq i32 %256, 0
  %258 = icmp slt i32 %251, 10
  %259 = and i1 %257, %258
  %260 = xor i1 %257, %258
  %261 = or i1 %259, %260
  %262 = or i1 %257, %258
  %263 = select i1 %261, i32 175158025, i32 -2030657219
  store i32 %263, i32* %switchVar
  br label %loopEnd

originalBBpart2110:                               ; preds = %loopEntry
  store i32 1027685288, i32* %switchVar
  br label %loopEnd

if.end22:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i23, metadata !92, metadata !DIExpression()), !dbg !94
  store i32 0, i32* %i23, align 4, !dbg !94
  store i32 118295379, i32* %switchVar
  br label %loopEnd

for.cond24:                                       ; preds = %loopEntry
  %264 = load i32, i32* %i23, align 4, !dbg !95
  %265 = load i32, i32* %max, align 4, !dbg !97
  %cmp25 = icmp sle i32 %264, %265, !dbg !98
  %266 = select i1 %cmp25, i32 1106886920, i32 2008755366
  store i32 %266, i32* %switchVar
  br label %loopEnd

for.body27:                                       ; preds = %loopEntry
  %267 = load i32*, i32** %count, align 8, !dbg !99
  %268 = load i32, i32* %i23, align 4, !dbg !100
  %idxprom28 = sext i32 %268 to i64, !dbg !99
  %arrayidx29 = getelementptr inbounds i32, i32* %267, i64 %idxprom28, !dbg !99
  store i32 0, i32* %arrayidx29, align 4, !dbg !101
  store i32 474199904, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %269 = load i32, i32* @x
  %270 = load i32, i32* @y
  %271 = sub i32 %269, 1025961711
  %272 = sub i32 %271, 1
  %273 = add i32 %272, 1025961711
  %274 = sub i32 %269, 1
  %275 = mul i32 %269, %273
  %276 = urem i32 %275, 2
  %277 = icmp eq i32 %276, 0
  %278 = icmp slt i32 %270, 10
  %279 = and i1 %277, %278
  %280 = xor i1 %277, %278
  %281 = or i1 %279, %280
  %282 = or i1 %277, %278
  %283 = select i1 %281, i32 -36893622, i32 -39344322
  store i32 %283, i32* %switchVar
  br label %loopEnd

originalBB112:                                    ; preds = %loopEntry
  %284 = load i32, i32* %i23, align 4, !dbg !102
  %285 = sub i32 0, %284
  %286 = sub i32 0, 1
  %287 = add i32 %285, %286
  %288 = sub i32 0, %287
  %inc31 = add nsw i32 %284, 1, !dbg !102
  store i32 %288, i32* %i23, align 4, !dbg !102
  %289 = load i32, i32* @x
  %290 = load i32, i32* @y
  %291 = sub i32 0, 1
  %292 = add i32 %289, %291
  %293 = sub i32 %289, 1
  %294 = mul i32 %289, %292
  %295 = urem i32 %294, 2
  %296 = icmp eq i32 %295, 0
  %297 = icmp slt i32 %290, 10
  %298 = and i1 %296, %297
  %299 = xor i1 %296, %297
  %300 = or i1 %298, %299
  %301 = or i1 %296, %297
  %302 = select i1 %300, i32 333251297, i32 -39344322
  store i32 %302, i32* %switchVar
  br label %loopEnd

originalBBpart2118:                               ; preds = %loopEntry
  store i32 118295379, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !103, metadata !DIExpression()), !dbg !105
  %303 = load i32, i32* @x
  %304 = load i32, i32* @y
  %305 = add i32 %303, 201642443
  %306 = sub i32 %305, 1
  %307 = sub i32 %306, 201642443
  %308 = sub i32 %303, 1
  %309 = mul i32 %303, %307
  %310 = urem i32 %309, 2
  %311 = icmp eq i32 %310, 0
  %312 = icmp slt i32 %304, 10
  %313 = xor i1 %311, true
  %314 = xor i1 %312, true
  %315 = xor i1 true, true
  %316 = and i1 %313, true
  %317 = and i1 %311, %315
  %318 = and i1 %314, true
  %319 = and i1 %312, %315
  %320 = or i1 %316, %317
  %321 = or i1 %318, %319
  %322 = xor i1 %320, %321
  %323 = or i1 %313, %314
  %324 = xor i1 %323, true
  %325 = or i1 true, %315
  %326 = and i1 %324, %325
  %327 = or i1 %322, %326
  %328 = or i1 %311, %312
  %329 = select i1 %327, i32 -812926308, i32 1515258519
  store i32 %329, i32* %switchVar
  br label %loopEnd

originalBB120:                                    ; preds = %loopEntry
  store i32 0, i32* %i33, align 4, !dbg !105
  %330 = load i32, i32* @x
  %331 = load i32, i32* @y
  %332 = sub i32 %330, -1124166370
  %333 = sub i32 %332, 1
  %334 = add i32 %333, -1124166370
  %335 = sub i32 %330, 1
  %336 = mul i32 %330, %334
  %337 = urem i32 %336, 2
  %338 = icmp eq i32 %337, 0
  %339 = icmp slt i32 %331, 10
  %340 = and i1 %338, %339
  %341 = xor i1 %338, %339
  %342 = or i1 %340, %341
  %343 = or i1 %338, %339
  %344 = select i1 %342, i32 -1043696317, i32 1515258519
  store i32 %344, i32* %switchVar
  br label %loopEnd

originalBBpart2122:                               ; preds = %loopEntry
  store i32 -1253022859, i32* %switchVar
  br label %loopEnd

for.cond34:                                       ; preds = %loopEntry
  %345 = load i32, i32* @x
  %346 = load i32, i32* @y
  %347 = sub i32 0, 1
  %348 = add i32 %345, %347
  %349 = sub i32 %345, 1
  %350 = mul i32 %345, %348
  %351 = urem i32 %350, 2
  %352 = icmp eq i32 %351, 0
  %353 = icmp slt i32 %346, 10
  %354 = xor i1 %352, true
  %355 = xor i1 %353, true
  %356 = xor i1 false, true
  %357 = and i1 %354, false
  %358 = and i1 %352, %356
  %359 = and i1 %355, false
  %360 = and i1 %353, %356
  %361 = or i1 %357, %358
  %362 = or i1 %359, %360
  %363 = xor i1 %361, %362
  %364 = or i1 %354, %355
  %365 = xor i1 %364, true
  %366 = or i1 false, %356
  %367 = and i1 %365, %366
  %368 = or i1 %363, %367
  %369 = or i1 %352, %353
  %370 = select i1 %368, i32 -1100196742, i32 -1720950719
  store i32 %370, i32* %switchVar
  br label %loopEnd

originalBB124:                                    ; preds = %loopEntry
  %371 = load i32, i32* %i33, align 4, !dbg !106
  %372 = load i32, i32* %n, align 4, !dbg !108
  %cmp35 = icmp slt i32 %371, %372, !dbg !109
  store i1 %cmp35, i1* %cmp35.reg2mem
  %373 = load i32, i32* @x
  %374 = load i32, i32* @y
  %375 = add i32 %373, 1502628750
  %376 = sub i32 %375, 1
  %377 = sub i32 %376, 1502628750
  %378 = sub i32 %373, 1
  %379 = mul i32 %373, %377
  %380 = urem i32 %379, 2
  %381 = icmp eq i32 %380, 0
  %382 = icmp slt i32 %374, 10
  %383 = xor i1 %381, true
  %384 = xor i1 %382, true
  %385 = xor i1 true, true
  %386 = and i1 %383, true
  %387 = and i1 %381, %385
  %388 = and i1 %384, true
  %389 = and i1 %382, %385
  %390 = or i1 %386, %387
  %391 = or i1 %388, %389
  %392 = xor i1 %390, %391
  %393 = or i1 %383, %384
  %394 = xor i1 %393, true
  %395 = or i1 true, %385
  %396 = and i1 %394, %395
  %397 = or i1 %392, %396
  %398 = or i1 %381, %382
  %399 = select i1 %397, i32 668473948, i32 -1720950719
  store i32 %399, i32* %switchVar
  br label %loopEnd

originalBBpart2126:                               ; preds = %loopEntry
  %cmp35.reload = load volatile i1, i1* %cmp35.reg2mem
  %400 = select i1 %cmp35.reload, i32 1781410735, i32 -150929642
  store i32 %400, i32* %switchVar
  br label %loopEnd

for.body37:                                       ; preds = %loopEntry
  %401 = load i32, i32* @x
  %402 = load i32, i32* @y
  %403 = sub i32 %401, -1521628709
  %404 = sub i32 %403, 1
  %405 = add i32 %404, -1521628709
  %406 = sub i32 %401, 1
  %407 = mul i32 %401, %405
  %408 = urem i32 %407, 2
  %409 = icmp eq i32 %408, 0
  %410 = icmp slt i32 %402, 10
  %411 = and i1 %409, %410
  %412 = xor i1 %409, %410
  %413 = or i1 %411, %412
  %414 = or i1 %409, %410
  %415 = select i1 %413, i32 1008251446, i32 -1930592627
  store i32 %415, i32* %switchVar
  br label %loopEnd

originalBB128:                                    ; preds = %loopEntry
  %416 = load i32*, i32** %count, align 8, !dbg !110
  %417 = load i32*, i32** %data, align 8, !dbg !111
  %418 = load i32, i32* %i33, align 4, !dbg !112
  %idxprom38 = sext i32 %418 to i64, !dbg !111
  %arrayidx39 = getelementptr inbounds i32, i32* %417, i64 %idxprom38, !dbg !111
  %419 = load i32, i32* %arrayidx39, align 4, !dbg !111
  %idxprom40 = sext i32 %419 to i64, !dbg !110
  %arrayidx41 = getelementptr inbounds i32, i32* %416, i64 %idxprom40, !dbg !110
  %420 = load i32, i32* %arrayidx41, align 4, !dbg !113
  %421 = add i32 %420, 827438354
  %422 = add i32 %421, 1
  %423 = sub i32 %422, 827438354
  %inc42 = add nsw i32 %420, 1, !dbg !113
  store i32 %423, i32* %arrayidx41, align 4, !dbg !113
  %424 = load i32, i32* @x
  %425 = load i32, i32* @y
  %426 = add i32 %424, -1318755936
  %427 = sub i32 %426, 1
  %428 = sub i32 %427, -1318755936
  %429 = sub i32 %424, 1
  %430 = mul i32 %424, %428
  %431 = urem i32 %430, 2
  %432 = icmp eq i32 %431, 0
  %433 = icmp slt i32 %425, 10
  %434 = and i1 %432, %433
  %435 = xor i1 %432, %433
  %436 = or i1 %434, %435
  %437 = or i1 %432, %433
  %438 = select i1 %436, i32 -1741647203, i32 -1930592627
  store i32 %438, i32* %switchVar
  br label %loopEnd

originalBBpart2134:                               ; preds = %loopEntry
  store i32 -1036435056, i32* %switchVar
  br label %loopEnd

for.inc43:                                        ; preds = %loopEntry
  %439 = load i32, i32* @x
  %440 = load i32, i32* @y
  %441 = add i32 %439, 1703805499
  %442 = sub i32 %441, 1
  %443 = sub i32 %442, 1703805499
  %444 = sub i32 %439, 1
  %445 = mul i32 %439, %443
  %446 = urem i32 %445, 2
  %447 = icmp eq i32 %446, 0
  %448 = icmp slt i32 %440, 10
  %449 = and i1 %447, %448
  %450 = xor i1 %447, %448
  %451 = or i1 %449, %450
  %452 = or i1 %447, %448
  %453 = select i1 %451, i32 -174232048, i32 -686662367
  store i32 %453, i32* %switchVar
  br label %loopEnd

originalBB136:                                    ; preds = %loopEntry
  %454 = load i32, i32* %i33, align 4, !dbg !114
  %455 = sub i32 0, 1
  %456 = sub i32 %454, %455
  %inc44 = add nsw i32 %454, 1, !dbg !114
  store i32 %456, i32* %i33, align 4, !dbg !114
  %457 = load i32, i32* @x
  %458 = load i32, i32* @y
  %459 = sub i32 %457, 1839545351
  %460 = sub i32 %459, 1
  %461 = add i32 %460, 1839545351
  %462 = sub i32 %457, 1
  %463 = mul i32 %457, %461
  %464 = urem i32 %463, 2
  %465 = icmp eq i32 %464, 0
  %466 = icmp slt i32 %458, 10
  %467 = xor i1 %465, true
  %468 = xor i1 %466, true
  %469 = xor i1 true, true
  %470 = and i1 %467, true
  %471 = and i1 %465, %469
  %472 = and i1 %468, true
  %473 = and i1 %466, %469
  %474 = or i1 %470, %471
  %475 = or i1 %472, %473
  %476 = xor i1 %474, %475
  %477 = or i1 %467, %468
  %478 = xor i1 %477, true
  %479 = or i1 true, %469
  %480 = and i1 %478, %479
  %481 = or i1 %476, %480
  %482 = or i1 %465, %466
  %483 = select i1 %481, i32 -288138490, i32 -686662367
  store i32 %483, i32* %switchVar
  br label %loopEnd

originalBBpart2150:                               ; preds = %loopEntry
  store i32 -1253022859, i32* %switchVar
  br label %loopEnd

for.end45:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %idx, metadata !115, metadata !DIExpression()), !dbg !116
  store i32 0, i32* %idx, align 4, !dbg !116
  call void @llvm.dbg.declare(metadata i32* %i46, metadata !117, metadata !DIExpression()), !dbg !119
  store i32 0, i32* %i46, align 4, !dbg !119
  store i32 -1647608934, i32* %switchVar
  br label %loopEnd

for.cond47:                                       ; preds = %loopEntry
  %484 = load i32, i32* %i46, align 4, !dbg !120
  %485 = load i32, i32* %max, align 4, !dbg !122
  %cmp48 = icmp sle i32 %484, %485, !dbg !123
  %486 = select i1 %cmp48, i32 -452216013, i32 30263996
  store i32 %486, i32* %switchVar
  br label %loopEnd

for.body50:                                       ; preds = %loopEntry
  %487 = load i32, i32* @x
  %488 = load i32, i32* @y
  %489 = sub i32 %487, 863891
  %490 = sub i32 %489, 1
  %491 = add i32 %490, 863891
  %492 = sub i32 %487, 1
  %493 = mul i32 %487, %491
  %494 = urem i32 %493, 2
  %495 = icmp eq i32 %494, 0
  %496 = icmp slt i32 %488, 10
  %497 = and i1 %495, %496
  %498 = xor i1 %495, %496
  %499 = or i1 %497, %498
  %500 = or i1 %495, %496
  %501 = select i1 %499, i32 585627785, i32 -262514626
  store i32 %501, i32* %switchVar
  br label %loopEnd

originalBB152:                                    ; preds = %loopEntry
  %502 = load i32, i32* @x
  %503 = load i32, i32* @y
  %504 = sub i32 %502, -1468886479
  %505 = sub i32 %504, 1
  %506 = add i32 %505, -1468886479
  %507 = sub i32 %502, 1
  %508 = mul i32 %502, %506
  %509 = urem i32 %508, 2
  %510 = icmp eq i32 %509, 0
  %511 = icmp slt i32 %503, 10
  %512 = xor i1 %510, true
  %513 = xor i1 %511, true
  %514 = xor i1 false, true
  %515 = and i1 %512, false
  %516 = and i1 %510, %514
  %517 = and i1 %513, false
  %518 = and i1 %511, %514
  %519 = or i1 %515, %516
  %520 = or i1 %517, %518
  %521 = xor i1 %519, %520
  %522 = or i1 %512, %513
  %523 = xor i1 %522, true
  %524 = or i1 false, %514
  %525 = and i1 %523, %524
  %526 = or i1 %521, %525
  %527 = or i1 %510, %511
  %528 = select i1 %526, i32 -1981971365, i32 -262514626
  store i32 %528, i32* %switchVar
  br label %loopEnd

originalBBpart2154:                               ; preds = %loopEntry
  store i32 2038977842, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %529 = load i32*, i32** %count, align 8, !dbg !124
  %530 = load i32, i32* %i46, align 4, !dbg !126
  %idxprom51 = sext i32 %530 to i64, !dbg !124
  %arrayidx52 = getelementptr inbounds i32, i32* %529, i64 %idxprom51, !dbg !124
  %531 = load i32, i32* %arrayidx52, align 4, !dbg !124
  %cmp53 = icmp sgt i32 %531, 0, !dbg !127
  %532 = select i1 %cmp53, i32 -434317593, i32 -1237863684
  store i32 %532, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %533 = load i32, i32* %i46, align 4, !dbg !128
  %534 = load i32*, i32** %data, align 8, !dbg !130
  %535 = load i32, i32* %idx, align 4, !dbg !131
  %536 = add i32 %535, 1020147253
  %537 = add i32 %536, 1
  %538 = sub i32 %537, 1020147253
  %inc55 = add nsw i32 %535, 1, !dbg !131
  store i32 %538, i32* %idx, align 4, !dbg !131
  %idxprom56 = sext i32 %535 to i64, !dbg !130
  %arrayidx57 = getelementptr inbounds i32, i32* %534, i64 %idxprom56, !dbg !130
  store i32 %533, i32* %arrayidx57, align 4, !dbg !132
  %539 = load i32*, i32** %count, align 8, !dbg !133
  %540 = load i32, i32* %i46, align 4, !dbg !134
  %idxprom58 = sext i32 %540 to i64, !dbg !133
  %arrayidx59 = getelementptr inbounds i32, i32* %539, i64 %idxprom58, !dbg !133
  %541 = load i32, i32* %arrayidx59, align 4, !dbg !135
  %542 = sub i32 0, %541
  %543 = sub i32 0, -1
  %544 = add i32 %542, %543
  %545 = sub i32 0, %544
  %dec = add nsw i32 %541, -1, !dbg !135
  store i32 %545, i32* %arrayidx59, align 4, !dbg !135
  store i32 2038977842, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  store i32 -1969158275, i32* %switchVar
  br label %loopEnd

for.inc60:                                        ; preds = %loopEntry
  %546 = load i32, i32* %i46, align 4, !dbg !136
  %547 = sub i32 0, %546
  %548 = sub i32 0, 1
  %549 = add i32 %547, %548
  %550 = sub i32 0, %549
  %inc61 = add nsw i32 %546, 1, !dbg !136
  store i32 %550, i32* %i46, align 4, !dbg !136
  store i32 -1647608934, i32* %switchVar
  br label %loopEnd

for.end62:                                        ; preds = %loopEntry
  %551 = load i32*, i32** %data, align 8, !dbg !137
  %arrayidx63 = getelementptr inbounds i32, i32* %551, i64 0, !dbg !137
  %552 = load i32, i32* %arrayidx63, align 4, !dbg !137
  store i32 %552, i32* @result, align 4, !dbg !138
  %553 = load i32*, i32** %count, align 8, !dbg !139
  %554 = bitcast i32* %553 to i8*, !dbg !139
  call void @free(i8* %554), !dbg !140
  %555 = load i32*, i32** %data, align 8, !dbg !141
  %556 = bitcast i32* %555 to i8*, !dbg !141
  call void @free(i8* %556), !dbg !142
  %call64 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !143
  store i32 0, i32* %retval, align 4, !dbg !144
  store i32 1027685288, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %557 = load i32, i32* %retval, align 4, !dbg !145
  ret i32 %557, !dbg !145

originalBBalteredBB:                              ; preds = %loopEntry
  %558 = load i32, i32* %argc.addr, align 4, !dbg !32
  %559 = sub i32 0, 1
  %560 = add i32 %558, %559
  %_ = sub i32 %558, 1
  %gen = mul i32 %560, 1
  %561 = sub i32 0, 1
  %562 = add i32 %558, %561
  %_65 = sub i32 %558, 1
  %gen66 = mul i32 %562, 1
  %563 = add i32 %558, -1569024731
  %564 = sub i32 %563, 1
  %565 = sub i32 %564, -1569024731
  %_67 = sub i32 %558, 1
  %gen68 = mul i32 %565, 1
  %566 = sub i32 0, 1
  %567 = add i32 %558, %566
  %subalteredBB = sub nsw i32 %558, 1, !dbg !33
  store i32 %567, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata !4, metadata !146, metadata !DIExpression()), !dbg !35
  %568 = load i32, i32* %n, align 4, !dbg !36
  %convalteredBB = sext i32 %568 to i64, !dbg !37
  %569 = sub i64 0, 4
  %570 = add i64 %convalteredBB, %569
  %_69 = sub i64 %convalteredBB, 4
  %gen70 = mul i64 %570, 4
  %571 = sub i64 0, -8647663481788237601
  %572 = sub i64 %571, %convalteredBB
  %573 = add i64 %572, -8647663481788237601
  %_71 = sub i64 0, %convalteredBB
  %574 = sub i64 %573, 8080980495969182280
  %575 = add i64 %574, 4
  %576 = add i64 %575, 8080980495969182280
  %gen72 = add i64 %573, 4
  %_73 = shl i64 %convalteredBB, 4
  %577 = sub i64 0, -3880751570630248450
  %578 = sub i64 %577, %convalteredBB
  %579 = add i64 %578, -3880751570630248450
  %_74 = sub i64 0, %convalteredBB
  %580 = sub i64 0, %579
  %581 = sub i64 0, 4
  %582 = add i64 %580, %581
  %583 = sub i64 0, %582
  %gen75 = add i64 %579, 4
  %584 = sub i64 0, %convalteredBB
  %585 = add i64 0, %584
  %_76 = sub i64 0, %convalteredBB
  %586 = add i64 %585, -915281462620767957
  %587 = add i64 %586, 4
  %588 = sub i64 %587, -915281462620767957
  %gen77 = add i64 %585, 4
  %mulalteredBB = mul i64 %convalteredBB, 4, !dbg !38
  %callalteredBB = call i8* @malloc(i64 %mulalteredBB), !dbg !39
  %589 = bitcast i8* %callalteredBB to i32*, !dbg !40
  store i32* %589, i32** %data, align 8, !dbg !35
  %590 = load i32*, i32** %data, align 8, !dbg !41
  %toboolalteredBB = icmp ne i32* %590, null, !dbg !41
  store i32 -1341998708, i32* %switchVar
  br label %loopEnd

originalBB78alteredBB:                            ; preds = %loopEntry
  %591 = load i8**, i8*** %argv.addr, align 8, !dbg !56
  %592 = load i32, i32* %i, align 4, !dbg !57
  %_79 = shl i32 %592, 1
  %593 = sub i32 %592, 490229739
  %594 = sub i32 %593, 1
  %595 = add i32 %594, 490229739
  %_80 = sub i32 %592, 1
  %gen81 = mul i32 %595, 1
  %596 = sub i32 0, %592
  %597 = sub i32 0, 1
  %598 = add i32 %596, %597
  %599 = sub i32 0, %598
  %addalteredBB = add nsw i32 %592, 1, !dbg !58
  %idxpromalteredBB = sext i32 %599 to i64, !dbg !56
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %591, i64 %idxpromalteredBB, !dbg !56
  %600 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !56
  %call5alteredBB = call i32 @atoi(i8* %600), !dbg !59
  store i32 %call5alteredBB, i32* %value, align 4, !dbg !55
  %601 = load i32, i32* %value, align 4, !dbg !60
  %cmp6alteredBB = icmp slt i32 %601, 0, !dbg !62
  store i32 -596086448, i32* %switchVar
  br label %loopEnd

originalBB85alteredBB:                            ; preds = %loopEntry
  store i32 -1989349873, i32* %switchVar
  br label %loopEnd

originalBB89alteredBB:                            ; preds = %loopEntry
  %602 = load i32, i32* %i, align 4, !dbg !77
  %603 = sub i32 %602, 1032767442
  %604 = sub i32 %603, 1
  %605 = add i32 %604, 1032767442
  %_90 = sub i32 %602, 1
  %gen91 = mul i32 %605, 1
  %606 = sub i32 %602, -1916950384
  %607 = add i32 %606, 1
  %608 = add i32 %607, -1916950384
  %incalteredBB = add nsw i32 %602, 1, !dbg !77
  store i32 %608, i32* %i, align 4, !dbg !77
  store i32 -796368601, i32* %switchVar
  br label %loopEnd

originalBB95alteredBB:                            ; preds = %loopEntry
  %609 = load i32, i32* %max, align 4, !dbg !80
  %_96 = shl i32 %609, 1
  %_97 = shl i32 %609, 1
  %610 = sub i32 %609, -22318169
  %611 = add i32 %610, 1
  %612 = add i32 %611, -22318169
  %add16alteredBB = add nsw i32 %609, 1, !dbg !81
  %conv17alteredBB = sext i32 %612 to i64, !dbg !82
  %_98 = shl i64 %conv17alteredBB, 4
  %613 = sub i64 %conv17alteredBB, 7009812816265201299
  %614 = sub i64 %613, 4
  %615 = add i64 %614, 7009812816265201299
  %_99 = sub i64 %conv17alteredBB, 4
  %gen100 = mul i64 %615, 4
  %_101 = shl i64 %conv17alteredBB, 4
  %_102 = shl i64 %conv17alteredBB, 4
  %616 = sub i64 0, %conv17alteredBB
  %617 = add i64 0, %616
  %_103 = sub i64 0, %conv17alteredBB
  %618 = add i64 %617, -8829344002758992574
  %619 = add i64 %618, 4
  %620 = sub i64 %619, -8829344002758992574
  %gen104 = add i64 %617, 4
  %mul18alteredBB = mul i64 %conv17alteredBB, 4, !dbg !83
  %call19alteredBB = call i8* @malloc(i64 %mul18alteredBB), !dbg !84
  %621 = bitcast i8* %call19alteredBB to i32*, !dbg !85
  store i32* %621, i32** %count, align 8, !dbg !79
  %622 = load i32*, i32** %count, align 8, !dbg !86
  %tobool20alteredBB = icmp ne i32* %622, null, !dbg !86
  store i32 1031282760, i32* %switchVar
  br label %loopEnd

originalBB108alteredBB:                           ; preds = %loopEntry
  %623 = load i32*, i32** %data, align 8, !dbg !88
  %624 = bitcast i32* %623 to i8*, !dbg !88
  call void @free(i8* %624), !dbg !90
  store i32 1, i32* %retval, align 4, !dbg !91
  store i32 490017685, i32* %switchVar
  br label %loopEnd

originalBB112alteredBB:                           ; preds = %loopEntry
  %625 = load i32, i32* %i23, align 4, !dbg !102
  %626 = add i32 0, 1243013514
  %627 = sub i32 %626, %625
  %628 = sub i32 %627, 1243013514
  %_113 = sub i32 0, %625
  %629 = add i32 %628, -253215190
  %630 = add i32 %629, 1
  %631 = sub i32 %630, -253215190
  %gen114 = add i32 %628, 1
  %632 = add i32 0, 1810828885
  %633 = sub i32 %632, %625
  %634 = sub i32 %633, 1810828885
  %_115 = sub i32 0, %625
  %635 = sub i32 0, %634
  %636 = sub i32 0, 1
  %637 = add i32 %635, %636
  %638 = sub i32 0, %637
  %gen116 = add i32 %634, 1
  %639 = sub i32 0, %625
  %640 = sub i32 0, 1
  %641 = add i32 %639, %640
  %642 = sub i32 0, %641
  %inc31alteredBB = add nsw i32 %625, 1, !dbg !102
  store i32 %642, i32* %i23, align 4, !dbg !102
  store i32 -36893622, i32* %switchVar
  br label %loopEnd

originalBB120alteredBB:                           ; preds = %loopEntry
  store i32 0, i32* %i33, align 4, !dbg !105
  store i32 -812926308, i32* %switchVar
  br label %loopEnd

originalBB124alteredBB:                           ; preds = %loopEntry
  %643 = load i32, i32* %i33, align 4, !dbg !106
  %644 = load i32, i32* %n, align 4, !dbg !108
  %cmp35alteredBB = icmp slt i32 %643, %644, !dbg !109
  store i32 -1100196742, i32* %switchVar
  br label %loopEnd

originalBB128alteredBB:                           ; preds = %loopEntry
  %645 = load i32*, i32** %count, align 8, !dbg !110
  %646 = load i32*, i32** %data, align 8, !dbg !111
  %647 = load i32, i32* %i33, align 4, !dbg !112
  %idxprom38alteredBB = sext i32 %647 to i64, !dbg !111
  %arrayidx39alteredBB = getelementptr inbounds i32, i32* %646, i64 %idxprom38alteredBB, !dbg !111
  %648 = load i32, i32* %arrayidx39alteredBB, align 4, !dbg !111
  %idxprom40alteredBB = sext i32 %648 to i64, !dbg !110
  %arrayidx41alteredBB = getelementptr inbounds i32, i32* %645, i64 %idxprom40alteredBB, !dbg !110
  %649 = load i32, i32* %arrayidx41alteredBB, align 4, !dbg !113
  %650 = sub i32 0, %649
  %651 = add i32 0, %650
  %_129 = sub i32 0, %649
  %652 = add i32 %651, 1511484165
  %653 = add i32 %652, 1
  %654 = sub i32 %653, 1511484165
  %gen130 = add i32 %651, 1
  %655 = add i32 0, 1457868759
  %656 = sub i32 %655, %649
  %657 = sub i32 %656, 1457868759
  %_131 = sub i32 0, %649
  %658 = sub i32 %657, -302803583
  %659 = add i32 %658, 1
  %660 = add i32 %659, -302803583
  %gen132 = add i32 %657, 1
  %661 = add i32 %649, 2076614569
  %662 = add i32 %661, 1
  %663 = sub i32 %662, 2076614569
  %inc42alteredBB = add nsw i32 %649, 1, !dbg !113
  store i32 %663, i32* %arrayidx41alteredBB, align 4, !dbg !113
  store i32 1008251446, i32* %switchVar
  br label %loopEnd

originalBB136alteredBB:                           ; preds = %loopEntry
  %664 = load i32, i32* %i33, align 4, !dbg !114
  %_137 = shl i32 %664, 1
  %665 = sub i32 0, %664
  %666 = add i32 0, %665
  %_138 = sub i32 0, %664
  %667 = sub i32 0, 1
  %668 = sub i32 %666, %667
  %gen139 = add i32 %666, 1
  %_140 = shl i32 %664, 1
  %669 = sub i32 0, 1
  %670 = add i32 %664, %669
  %_141 = sub i32 %664, 1
  %gen142 = mul i32 %670, 1
  %_143 = shl i32 %664, 1
  %671 = sub i32 0, %664
  %672 = add i32 0, %671
  %_144 = sub i32 0, %664
  %673 = sub i32 0, 1
  %674 = sub i32 %672, %673
  %gen145 = add i32 %672, 1
  %_146 = shl i32 %664, 1
  %675 = sub i32 0, %664
  %676 = add i32 0, %675
  %_147 = sub i32 0, %664
  %677 = sub i32 0, %676
  %678 = sub i32 0, 1
  %679 = add i32 %677, %678
  %680 = sub i32 0, %679
  %gen148 = add i32 %676, 1
  %681 = sub i32 0, 1
  %682 = sub i32 %664, %681
  %inc44alteredBB = add nsw i32 %664, 1, !dbg !114
  store i32 %682, i32* %i33, align 4, !dbg !114
  store i32 -174232048, i32* %switchVar
  br label %loopEnd

originalBB152alteredBB:                           ; preds = %loopEntry
  store i32 585627785, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB152alteredBB, %originalBB136alteredBB, %originalBB128alteredBB, %originalBB124alteredBB, %originalBB120alteredBB, %originalBB112alteredBB, %originalBB108alteredBB, %originalBB95alteredBB, %originalBB89alteredBB, %originalBB85alteredBB, %originalBB78alteredBB, %originalBBalteredBB, %for.end62, %for.inc60, %while.end, %while.body, %while.cond, %originalBBpart2154, %originalBB152, %for.body50, %for.cond47, %for.end45, %originalBBpart2150, %originalBB136, %for.inc43, %originalBBpart2134, %originalBB128, %for.body37, %originalBBpart2126, %originalBB124, %for.cond34, %originalBBpart2122, %originalBB120, %for.end32, %originalBBpart2118, %originalBB112, %for.inc30, %for.body27, %for.cond24, %if.end22, %originalBBpart2110, %originalBB108, %if.then21, %originalBBpart2106, %originalBB95, %for.end, %originalBBpart293, %originalBB89, %for.inc, %originalBBpart287, %originalBB85, %if.end15, %if.then14, %if.end9, %if.then8, %originalBBpart283, %originalBB78, %for.body, %for.cond, %if.end2, %if.then1, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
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
!28 = !DILocation(line: 24, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !10, line: 23, column: 20)
!30 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 27, type: !7)
!31 = !DILocation(line: 27, column: 9, scope: !15)
!32 = !DILocation(line: 27, column: 13, scope: !15)
!33 = !DILocation(line: 27, column: 18, scope: !15)
!34 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 29, type: !6)
!35 = !DILocation(line: 29, column: 10, scope: !15)
!36 = !DILocation(line: 29, column: 46, scope: !15)
!37 = !DILocation(line: 29, column: 31, scope: !15)
!38 = !DILocation(line: 29, column: 48, scope: !15)
!39 = !DILocation(line: 29, column: 24, scope: !15)
!40 = !DILocation(line: 29, column: 17, scope: !15)
!41 = !DILocation(line: 30, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !15, file: !10, line: 30, column: 9)
!43 = !DILocation(line: 30, column: 16, scope: !42)
!44 = !DILocalVariable(name: "max", scope: !15, file: !10, line: 32, type: !7)
!45 = !DILocation(line: 32, column: 9, scope: !15)
!46 = !DILocalVariable(name: "i", scope: !47, file: !10, line: 34, type: !7)
!47 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 5)
!48 = !DILocation(line: 34, column: 14, scope: !47)
!49 = !DILocation(line: 34, column: 21, scope: !50)
!50 = distinct !DILexicalBlock(scope: !47, file: !10, line: 34, column: 5)
!51 = !DILocation(line: 34, column: 25, scope: !50)
!52 = !DILocation(line: 34, column: 23, scope: !50)
!53 = !DILocalVariable(name: "value", scope: !54, file: !10, line: 35, type: !7)
!54 = distinct !DILexicalBlock(scope: !50, file: !10, line: 34, column: 33)
!55 = !DILocation(line: 35, column: 13, scope: !54)
!56 = !DILocation(line: 35, column: 26, scope: !54)
!57 = !DILocation(line: 35, column: 31, scope: !54)
!58 = !DILocation(line: 35, column: 33, scope: !54)
!59 = !DILocation(line: 35, column: 21, scope: !54)
!60 = !DILocation(line: 36, column: 13, scope: !61)
!61 = distinct !DILexicalBlock(scope: !54, file: !10, line: 36, column: 13)
!62 = !DILocation(line: 36, column: 19, scope: !61)
!63 = !DILocation(line: 37, column: 18, scope: !64)
!64 = distinct !DILexicalBlock(scope: !61, file: !10, line: 36, column: 24)
!65 = !DILocation(line: 37, column: 13, scope: !64)
!66 = !DILocation(line: 38, column: 13, scope: !64)
!67 = !DILocation(line: 40, column: 19, scope: !54)
!68 = !DILocation(line: 40, column: 9, scope: !54)
!69 = !DILocation(line: 40, column: 14, scope: !54)
!70 = !DILocation(line: 40, column: 17, scope: !54)
!71 = !DILocation(line: 41, column: 13, scope: !72)
!72 = distinct !DILexicalBlock(scope: !54, file: !10, line: 41, column: 13)
!73 = !DILocation(line: 41, column: 21, scope: !72)
!74 = !DILocation(line: 41, column: 19, scope: !72)
!75 = !DILocation(line: 41, column: 32, scope: !72)
!76 = !DILocation(line: 41, column: 30, scope: !72)
!77 = !DILocation(line: 34, column: 28, scope: !50)
!78 = !DILocalVariable(name: "count", scope: !15, file: !10, line: 44, type: !6)
!79 = !DILocation(line: 44, column: 10, scope: !15)
!80 = !DILocation(line: 44, column: 48, scope: !15)
!81 = !DILocation(line: 44, column: 52, scope: !15)
!82 = !DILocation(line: 44, column: 32, scope: !15)
!83 = !DILocation(line: 44, column: 57, scope: !15)
!84 = !DILocation(line: 44, column: 25, scope: !15)
!85 = !DILocation(line: 44, column: 18, scope: !15)
!86 = !DILocation(line: 45, column: 10, scope: !87)
!87 = distinct !DILexicalBlock(scope: !15, file: !10, line: 45, column: 9)
!88 = !DILocation(line: 46, column: 14, scope: !89)
!89 = distinct !DILexicalBlock(scope: !87, file: !10, line: 45, column: 17)
!90 = !DILocation(line: 46, column: 9, scope: !89)
!91 = !DILocation(line: 47, column: 9, scope: !89)
!92 = !DILocalVariable(name: "i", scope: !93, file: !10, line: 50, type: !7)
!93 = distinct !DILexicalBlock(scope: !15, file: !10, line: 50, column: 5)
!94 = !DILocation(line: 50, column: 14, scope: !93)
!95 = !DILocation(line: 50, column: 21, scope: !96)
!96 = distinct !DILexicalBlock(scope: !93, file: !10, line: 50, column: 5)
!97 = !DILocation(line: 50, column: 26, scope: !96)
!98 = !DILocation(line: 50, column: 23, scope: !96)
!99 = !DILocation(line: 50, column: 36, scope: !96)
!100 = !DILocation(line: 50, column: 42, scope: !96)
!101 = !DILocation(line: 50, column: 45, scope: !96)
!102 = !DILocation(line: 50, column: 31, scope: !96)
!103 = !DILocalVariable(name: "i", scope: !104, file: !10, line: 51, type: !7)
!104 = distinct !DILexicalBlock(scope: !15, file: !10, line: 51, column: 5)
!105 = !DILocation(line: 51, column: 14, scope: !104)
!106 = !DILocation(line: 51, column: 21, scope: !107)
!107 = distinct !DILexicalBlock(scope: !104, file: !10, line: 51, column: 5)
!108 = !DILocation(line: 51, column: 25, scope: !107)
!109 = !DILocation(line: 51, column: 23, scope: !107)
!110 = !DILocation(line: 51, column: 33, scope: !107)
!111 = !DILocation(line: 51, column: 39, scope: !107)
!112 = !DILocation(line: 51, column: 44, scope: !107)
!113 = !DILocation(line: 51, column: 47, scope: !107)
!114 = !DILocation(line: 51, column: 28, scope: !107)
!115 = !DILocalVariable(name: "idx", scope: !15, file: !10, line: 53, type: !7)
!116 = !DILocation(line: 53, column: 9, scope: !15)
!117 = !DILocalVariable(name: "i", scope: !118, file: !10, line: 54, type: !7)
!118 = distinct !DILexicalBlock(scope: !15, file: !10, line: 54, column: 5)
!119 = !DILocation(line: 54, column: 14, scope: !118)
!120 = !DILocation(line: 54, column: 21, scope: !121)
!121 = distinct !DILexicalBlock(scope: !118, file: !10, line: 54, column: 5)
!122 = !DILocation(line: 54, column: 26, scope: !121)
!123 = !DILocation(line: 54, column: 23, scope: !121)
!124 = !DILocation(line: 55, column: 16, scope: !125)
!125 = distinct !DILexicalBlock(scope: !121, file: !10, line: 54, column: 36)
!126 = !DILocation(line: 55, column: 22, scope: !125)
!127 = !DILocation(line: 55, column: 25, scope: !125)
!128 = !DILocation(line: 56, column: 27, scope: !129)
!129 = distinct !DILexicalBlock(scope: !125, file: !10, line: 55, column: 30)
!130 = !DILocation(line: 56, column: 13, scope: !129)
!131 = !DILocation(line: 56, column: 21, scope: !129)
!132 = !DILocation(line: 56, column: 25, scope: !129)
!133 = !DILocation(line: 57, column: 13, scope: !129)
!134 = !DILocation(line: 57, column: 19, scope: !129)
!135 = !DILocation(line: 57, column: 21, scope: !129)
!136 = !DILocation(line: 54, column: 31, scope: !121)
!137 = !DILocation(line: 61, column: 14, scope: !15)
!138 = !DILocation(line: 61, column: 12, scope: !15)
!139 = !DILocation(line: 63, column: 10, scope: !15)
!140 = !DILocation(line: 63, column: 5, scope: !15)
!141 = !DILocation(line: 64, column: 10, scope: !15)
!142 = !DILocation(line: 64, column: 5, scope: !15)
!143 = !DILocation(line: 66, column: 5, scope: !15)
!144 = !DILocation(line: 67, column: 5, scope: !15)
!145 = !DILocation(line: 68, column: 1, scope: !15)
!146 = !DILocalVariable(name: "data", scope: !147, file: !10, line: 29, type: !6)
!147 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 22, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !148, retainedNodes: !4)
!148 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !149, splitDebugInlining: false, nameTableKind: None)
!149 = !{!150}
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(name: "result", scope: !148, file: !10, line: 15, type: !7, isLocal: false, isDefinition: true)

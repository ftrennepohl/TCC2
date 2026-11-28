; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/selection_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/selection_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %cmp30.reg2mem = alloca i1
  %cmp16.reg2mem = alloca i1
  %cmp11.reg2mem = alloca i1
  %cmp3.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %temp.reg2mem = alloca i32*
  %j.reg2mem = alloca i32*
  %min_idx.reg2mem = alloca i32*
  %i8.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %data.reg2mem = alloca i32**
  %n.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem80 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 0, 1
  %3 = add i32 %0, %2
  %4 = sub i32 %0, 1
  %5 = mul i32 %0, %3
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  store i1 %7, i1* %.reg2mem
  %8 = icmp slt i32 %1, 10
  store i1 %8, i1* %.reg2mem80
  %switchVar = alloca i32
  store i32 -798742146, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar79 = load i32, i32* %switchVar
  switch i32 %switchVar79, label %switchDefault [
    i32 -798742146, label %first
    i32 886776317, label %originalBB
    i32 -1477908511, label %originalBBpart2
    i32 -279082518, label %if.then
    i32 741575724, label %if.end
    i32 929032262, label %if.then1
    i32 601084315, label %originalBB47
    i32 -1913054636, label %originalBBpart249
    i32 -990450292, label %if.end2
    i32 -1098843815, label %originalBB51
    i32 1931259820, label %originalBBpart253
    i32 1752922774, label %for.cond
    i32 -826291748, label %originalBB55
    i32 2130657305, label %originalBBpart257
    i32 1987586439, label %for.body
    i32 1874805378, label %for.inc
    i32 -1844353201, label %for.end
    i32 1105968033, label %for.cond9
    i32 2040901667, label %originalBB59
    i32 869122934, label %originalBBpart265
    i32 349528951, label %for.body13
    i32 -458652817, label %for.cond15
    i32 322321011, label %originalBB67
    i32 -1980779448, label %originalBBpart269
    i32 -179020848, label %for.body18
    i32 65908395, label %if.then25
    i32 -1857832075, label %originalBB71
    i32 759613608, label %originalBBpart273
    i32 -291917342, label %if.end26
    i32 637035407, label %for.inc27
    i32 -1488276212, label %for.end29
    i32 -2061349638, label %originalBB75
    i32 -1430255960, label %originalBBpart277
    i32 -398404940, label %if.then32
    i32 61544840, label %if.end41
    i32 -1336618251, label %for.inc42
    i32 328128991, label %for.end44
    i32 788217876, label %return
    i32 1901626900, label %originalBBalteredBB
    i32 510254945, label %originalBB47alteredBB
    i32 323155469, label %originalBB51alteredBB
    i32 -261057725, label %originalBB55alteredBB
    i32 586448041, label %originalBB59alteredBB
    i32 1507658693, label %originalBB67alteredBB
    i32 -1103411190, label %originalBB71alteredBB
    i32 1921357825, label %originalBB75alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload81 = load volatile i1, i1* %.reg2mem80
  %9 = and i1 %.reload, %.reload81
  %10 = xor i1 %.reload, %.reload81
  %11 = or i1 %9, %10
  %12 = or i1 %.reload, %.reload81
  %13 = select i1 %11, i32 886776317, i32 1901626900
  store i32 %13, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %n = alloca i32, align 4
  store i32* %n, i32** %n.reg2mem
  %data = alloca i32*, align 8
  store i32** %data, i32*** %data.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %i8 = alloca i32, align 4
  store i32* %i8, i32** %i8.reg2mem
  %min_idx = alloca i32, align 4
  store i32* %min_idx, i32** %min_idx.reg2mem
  %j = alloca i32, align 4
  store i32* %j, i32** %j.reg2mem
  %temp = alloca i32, align 4
  store i32* %temp, i32** %temp.reg2mem
  %retval.reload86 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload86, align 4
  %argc.addr.reload88 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload88, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  %argv.addr.reload89 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload89, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %argc.addr.reload87 = load volatile i32*, i32** %argc.addr.reg2mem
  %14 = load i32, i32* %argc.addr.reload87, align 4, !dbg !25
  %cmp = icmp sle i32 %14, 1, !dbg !27
  store i1 %cmp, i1* %cmp.reg2mem
  %15 = load i32, i32* @x
  %16 = load i32, i32* @y
  %17 = sub i32 0, 1
  %18 = add i32 %15, %17
  %19 = sub i32 %15, 1
  %20 = mul i32 %15, %18
  %21 = urem i32 %20, 2
  %22 = icmp eq i32 %21, 0
  %23 = icmp slt i32 %16, 10
  %24 = and i1 %22, %23
  %25 = xor i1 %22, %23
  %26 = or i1 %24, %25
  %27 = or i1 %22, %23
  %28 = select i1 %26, i32 -1477908511, i32 1901626900
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %29 = select i1 %cmp.reload, i32 -279082518, i32 741575724
  store i32 %29, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload85 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload85, align 4, !dbg !28
  store i32 788217876, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %30 = load i32, i32* %argc.addr.reload, align 4, !dbg !32
  %31 = sub i32 0, 1
  %32 = add i32 %30, %31
  %sub = sub nsw i32 %30, 1, !dbg !33
  %n.reload96 = load volatile i32*, i32** %n.reg2mem
  store i32 %32, i32* %n.reload96, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %data, metadata !34, metadata !DIExpression()), !dbg !35
  %n.reload95 = load volatile i32*, i32** %n.reg2mem
  %33 = load i32, i32* %n.reload95, align 4, !dbg !36
  %conv = sext i32 %33 to i64, !dbg !37
  %mul = mul i64 %conv, 4, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %34 = bitcast i8* %call to i32*, !dbg !40
  %data.reload106 = load volatile i32**, i32*** %data.reg2mem
  store i32* %34, i32** %data.reload106, align 8, !dbg !35
  %data.reload105 = load volatile i32**, i32*** %data.reg2mem
  %35 = load i32*, i32** %data.reload105, align 8, !dbg !41
  %tobool = icmp ne i32* %35, null, !dbg !41
  %36 = select i1 %tobool, i32 -990450292, i32 929032262
  store i32 %36, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %37 = load i32, i32* @x
  %38 = load i32, i32* @y
  %39 = add i32 %37, -380253435
  %40 = sub i32 %39, 1
  %41 = sub i32 %40, -380253435
  %42 = sub i32 %37, 1
  %43 = mul i32 %37, %41
  %44 = urem i32 %43, 2
  %45 = icmp eq i32 %44, 0
  %46 = icmp slt i32 %38, 10
  %47 = xor i1 %45, true
  %48 = xor i1 %46, true
  %49 = xor i1 true, true
  %50 = and i1 %47, true
  %51 = and i1 %45, %49
  %52 = and i1 %48, true
  %53 = and i1 %46, %49
  %54 = or i1 %50, %51
  %55 = or i1 %52, %53
  %56 = xor i1 %54, %55
  %57 = or i1 %47, %48
  %58 = xor i1 %57, true
  %59 = or i1 true, %49
  %60 = and i1 %58, %59
  %61 = or i1 %56, %60
  %62 = or i1 %45, %46
  %63 = select i1 %61, i32 601084315, i32 510254945
  store i32 %63, i32* %switchVar
  br label %loopEnd

originalBB47:                                     ; preds = %loopEntry
  %retval.reload84 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload84, align 4, !dbg !43
  %64 = load i32, i32* @x
  %65 = load i32, i32* @y
  %66 = add i32 %64, 1634688032
  %67 = sub i32 %66, 1
  %68 = sub i32 %67, 1634688032
  %69 = sub i32 %64, 1
  %70 = mul i32 %64, %68
  %71 = urem i32 %70, 2
  %72 = icmp eq i32 %71, 0
  %73 = icmp slt i32 %65, 10
  %74 = xor i1 %72, true
  %75 = xor i1 %73, true
  %76 = xor i1 false, true
  %77 = and i1 %74, false
  %78 = and i1 %72, %76
  %79 = and i1 %75, false
  %80 = and i1 %73, %76
  %81 = or i1 %77, %78
  %82 = or i1 %79, %80
  %83 = xor i1 %81, %82
  %84 = or i1 %74, %75
  %85 = xor i1 %84, true
  %86 = or i1 false, %76
  %87 = and i1 %85, %86
  %88 = or i1 %83, %87
  %89 = or i1 %72, %73
  %90 = select i1 %88, i32 -1913054636, i32 510254945
  store i32 %90, i32* %switchVar
  br label %loopEnd

originalBBpart249:                                ; preds = %loopEntry
  store i32 788217876, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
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
  %104 = select i1 %102, i32 -1098843815, i32 323155469
  store i32 %104, i32* %switchVar
  br label %loopEnd

originalBB51:                                     ; preds = %loopEntry
  %i.reload113 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload113, align 4, !dbg !46
  %105 = load i32, i32* @x
  %106 = load i32, i32* @y
  %107 = add i32 %105, -872031851
  %108 = sub i32 %107, 1
  %109 = sub i32 %108, -872031851
  %110 = sub i32 %105, 1
  %111 = mul i32 %105, %109
  %112 = urem i32 %111, 2
  %113 = icmp eq i32 %112, 0
  %114 = icmp slt i32 %106, 10
  %115 = and i1 %113, %114
  %116 = xor i1 %113, %114
  %117 = or i1 %115, %116
  %118 = or i1 %113, %114
  %119 = select i1 %117, i32 1931259820, i32 323155469
  store i32 %119, i32* %switchVar
  br label %loopEnd

originalBBpart253:                                ; preds = %loopEntry
  store i32 1752922774, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %120 = load i32, i32* @x
  %121 = load i32, i32* @y
  %122 = sub i32 %120, 1933378787
  %123 = sub i32 %122, 1
  %124 = add i32 %123, 1933378787
  %125 = sub i32 %120, 1
  %126 = mul i32 %120, %124
  %127 = urem i32 %126, 2
  %128 = icmp eq i32 %127, 0
  %129 = icmp slt i32 %121, 10
  %130 = and i1 %128, %129
  %131 = xor i1 %128, %129
  %132 = or i1 %130, %131
  %133 = or i1 %128, %129
  %134 = select i1 %132, i32 -826291748, i32 -261057725
  store i32 %134, i32* %switchVar
  br label %loopEnd

originalBB55:                                     ; preds = %loopEntry
  %i.reload112 = load volatile i32*, i32** %i.reg2mem
  %135 = load i32, i32* %i.reload112, align 4, !dbg !47
  %n.reload94 = load volatile i32*, i32** %n.reg2mem
  %136 = load i32, i32* %n.reload94, align 4, !dbg !49
  %cmp3 = icmp slt i32 %135, %136, !dbg !50
  store i1 %cmp3, i1* %cmp3.reg2mem
  %137 = load i32, i32* @x
  %138 = load i32, i32* @y
  %139 = add i32 %137, -1727850704
  %140 = sub i32 %139, 1
  %141 = sub i32 %140, -1727850704
  %142 = sub i32 %137, 1
  %143 = mul i32 %137, %141
  %144 = urem i32 %143, 2
  %145 = icmp eq i32 %144, 0
  %146 = icmp slt i32 %138, 10
  %147 = xor i1 %145, true
  %148 = xor i1 %146, true
  %149 = xor i1 false, true
  %150 = and i1 %147, false
  %151 = and i1 %145, %149
  %152 = and i1 %148, false
  %153 = and i1 %146, %149
  %154 = or i1 %150, %151
  %155 = or i1 %152, %153
  %156 = xor i1 %154, %155
  %157 = or i1 %147, %148
  %158 = xor i1 %157, true
  %159 = or i1 false, %149
  %160 = and i1 %158, %159
  %161 = or i1 %156, %160
  %162 = or i1 %145, %146
  %163 = select i1 %161, i32 2130657305, i32 -261057725
  store i32 %163, i32* %switchVar
  br label %loopEnd

originalBBpart257:                                ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %164 = select i1 %cmp3.reload, i32 1987586439, i32 -1844353201
  store i32 %164, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %165 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !51
  %i.reload111 = load volatile i32*, i32** %i.reg2mem
  %166 = load i32, i32* %i.reload111, align 4, !dbg !53
  %167 = sub i32 0, %166
  %168 = sub i32 0, 1
  %169 = add i32 %167, %168
  %170 = sub i32 0, %169
  %add = add nsw i32 %166, 1, !dbg !54
  %idxprom = sext i32 %170 to i64, !dbg !51
  %arrayidx = getelementptr inbounds i8*, i8** %165, i64 %idxprom, !dbg !51
  %171 = load i8*, i8** %arrayidx, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %171), !dbg !55
  %data.reload104 = load volatile i32**, i32*** %data.reg2mem
  %172 = load i32*, i32** %data.reload104, align 8, !dbg !56
  %i.reload110 = load volatile i32*, i32** %i.reg2mem
  %173 = load i32, i32* %i.reload110, align 4, !dbg !57
  %idxprom6 = sext i32 %173 to i64, !dbg !56
  %arrayidx7 = getelementptr inbounds i32, i32* %172, i64 %idxprom6, !dbg !56
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !58
  store i32 1874805378, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload109 = load volatile i32*, i32** %i.reg2mem
  %174 = load i32, i32* %i.reload109, align 4, !dbg !59
  %175 = sub i32 0, 1
  %176 = sub i32 %174, %175
  %inc = add nsw i32 %174, 1, !dbg !59
  %i.reload108 = load volatile i32*, i32** %i.reg2mem
  store i32 %176, i32* %i.reload108, align 4, !dbg !59
  store i32 1752922774, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !60, metadata !DIExpression()), !dbg !62
  %i8.reload123 = load volatile i32*, i32** %i8.reg2mem
  store i32 0, i32* %i8.reload123, align 4, !dbg !62
  store i32 1105968033, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %177 = load i32, i32* @x
  %178 = load i32, i32* @y
  %179 = sub i32 %177, -236935925
  %180 = sub i32 %179, 1
  %181 = add i32 %180, -236935925
  %182 = sub i32 %177, 1
  %183 = mul i32 %177, %181
  %184 = urem i32 %183, 2
  %185 = icmp eq i32 %184, 0
  %186 = icmp slt i32 %178, 10
  %187 = and i1 %185, %186
  %188 = xor i1 %185, %186
  %189 = or i1 %187, %188
  %190 = or i1 %185, %186
  %191 = select i1 %189, i32 2040901667, i32 586448041
  store i32 %191, i32* %switchVar
  br label %loopEnd

originalBB59:                                     ; preds = %loopEntry
  %i8.reload122 = load volatile i32*, i32** %i8.reg2mem
  %192 = load i32, i32* %i8.reload122, align 4, !dbg !63
  %n.reload93 = load volatile i32*, i32** %n.reg2mem
  %193 = load i32, i32* %n.reload93, align 4, !dbg !65
  %194 = sub i32 0, 1
  %195 = add i32 %193, %194
  %sub10 = sub nsw i32 %193, 1, !dbg !66
  %cmp11 = icmp slt i32 %192, %195, !dbg !67
  store i1 %cmp11, i1* %cmp11.reg2mem
  %196 = load i32, i32* @x
  %197 = load i32, i32* @y
  %198 = sub i32 0, 1
  %199 = add i32 %196, %198
  %200 = sub i32 %196, 1
  %201 = mul i32 %196, %199
  %202 = urem i32 %201, 2
  %203 = icmp eq i32 %202, 0
  %204 = icmp slt i32 %197, 10
  %205 = xor i1 %203, true
  %206 = xor i1 %204, true
  %207 = xor i1 false, true
  %208 = and i1 %205, false
  %209 = and i1 %203, %207
  %210 = and i1 %206, false
  %211 = and i1 %204, %207
  %212 = or i1 %208, %209
  %213 = or i1 %210, %211
  %214 = xor i1 %212, %213
  %215 = or i1 %205, %206
  %216 = xor i1 %215, true
  %217 = or i1 false, %207
  %218 = and i1 %216, %217
  %219 = or i1 %214, %218
  %220 = or i1 %203, %204
  %221 = select i1 %219, i32 869122934, i32 586448041
  store i32 %221, i32* %switchVar
  br label %loopEnd

originalBBpart265:                                ; preds = %loopEntry
  %cmp11.reload = load volatile i1, i1* %cmp11.reg2mem
  %222 = select i1 %cmp11.reload, i32 349528951, i32 328128991
  store i32 %222, i32* %switchVar
  br label %loopEnd

for.body13:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min_idx, metadata !68, metadata !DIExpression()), !dbg !70
  %i8.reload121 = load volatile i32*, i32** %i8.reg2mem
  %223 = load i32, i32* %i8.reload121, align 4, !dbg !71
  %min_idx.reload130 = load volatile i32*, i32** %min_idx.reg2mem
  store i32 %223, i32* %min_idx.reload130, align 4, !dbg !70
  call void @llvm.dbg.declare(metadata i32* %j, metadata !72, metadata !DIExpression()), !dbg !74
  %i8.reload120 = load volatile i32*, i32** %i8.reg2mem
  %224 = load i32, i32* %i8.reload120, align 4, !dbg !75
  %225 = sub i32 %224, -985880282
  %226 = add i32 %225, 1
  %227 = add i32 %226, -985880282
  %add14 = add nsw i32 %224, 1, !dbg !76
  %j.reload137 = load volatile i32*, i32** %j.reg2mem
  store i32 %227, i32* %j.reload137, align 4, !dbg !74
  store i32 -458652817, i32* %switchVar
  br label %loopEnd

for.cond15:                                       ; preds = %loopEntry
  %228 = load i32, i32* @x
  %229 = load i32, i32* @y
  %230 = add i32 %228, 280744296
  %231 = sub i32 %230, 1
  %232 = sub i32 %231, 280744296
  %233 = sub i32 %228, 1
  %234 = mul i32 %228, %232
  %235 = urem i32 %234, 2
  %236 = icmp eq i32 %235, 0
  %237 = icmp slt i32 %229, 10
  %238 = and i1 %236, %237
  %239 = xor i1 %236, %237
  %240 = or i1 %238, %239
  %241 = or i1 %236, %237
  %242 = select i1 %240, i32 322321011, i32 1507658693
  store i32 %242, i32* %switchVar
  br label %loopEnd

originalBB67:                                     ; preds = %loopEntry
  %j.reload136 = load volatile i32*, i32** %j.reg2mem
  %243 = load i32, i32* %j.reload136, align 4, !dbg !77
  %n.reload92 = load volatile i32*, i32** %n.reg2mem
  %244 = load i32, i32* %n.reload92, align 4, !dbg !79
  %cmp16 = icmp slt i32 %243, %244, !dbg !80
  store i1 %cmp16, i1* %cmp16.reg2mem
  %245 = load i32, i32* @x
  %246 = load i32, i32* @y
  %247 = add i32 %245, -1690209794
  %248 = sub i32 %247, 1
  %249 = sub i32 %248, -1690209794
  %250 = sub i32 %245, 1
  %251 = mul i32 %245, %249
  %252 = urem i32 %251, 2
  %253 = icmp eq i32 %252, 0
  %254 = icmp slt i32 %246, 10
  %255 = xor i1 %253, true
  %256 = xor i1 %254, true
  %257 = xor i1 true, true
  %258 = and i1 %255, true
  %259 = and i1 %253, %257
  %260 = and i1 %256, true
  %261 = and i1 %254, %257
  %262 = or i1 %258, %259
  %263 = or i1 %260, %261
  %264 = xor i1 %262, %263
  %265 = or i1 %255, %256
  %266 = xor i1 %265, true
  %267 = or i1 true, %257
  %268 = and i1 %266, %267
  %269 = or i1 %264, %268
  %270 = or i1 %253, %254
  %271 = select i1 %269, i32 -1980779448, i32 1507658693
  store i32 %271, i32* %switchVar
  br label %loopEnd

originalBBpart269:                                ; preds = %loopEntry
  %cmp16.reload = load volatile i1, i1* %cmp16.reg2mem
  %272 = select i1 %cmp16.reload, i32 -179020848, i32 -1488276212
  store i32 %272, i32* %switchVar
  br label %loopEnd

for.body18:                                       ; preds = %loopEntry
  %data.reload103 = load volatile i32**, i32*** %data.reg2mem
  %273 = load i32*, i32** %data.reload103, align 8, !dbg !81
  %j.reload135 = load volatile i32*, i32** %j.reg2mem
  %274 = load i32, i32* %j.reload135, align 4, !dbg !84
  %idxprom19 = sext i32 %274 to i64, !dbg !81
  %arrayidx20 = getelementptr inbounds i32, i32* %273, i64 %idxprom19, !dbg !81
  %275 = load i32, i32* %arrayidx20, align 4, !dbg !81
  %data.reload102 = load volatile i32**, i32*** %data.reg2mem
  %276 = load i32*, i32** %data.reload102, align 8, !dbg !85
  %min_idx.reload129 = load volatile i32*, i32** %min_idx.reg2mem
  %277 = load i32, i32* %min_idx.reload129, align 4, !dbg !86
  %idxprom21 = sext i32 %277 to i64, !dbg !85
  %arrayidx22 = getelementptr inbounds i32, i32* %276, i64 %idxprom21, !dbg !85
  %278 = load i32, i32* %arrayidx22, align 4, !dbg !85
  %cmp23 = icmp slt i32 %275, %278, !dbg !87
  %279 = select i1 %cmp23, i32 65908395, i32 -291917342
  store i32 %279, i32* %switchVar
  br label %loopEnd

if.then25:                                        ; preds = %loopEntry
  %280 = load i32, i32* @x
  %281 = load i32, i32* @y
  %282 = sub i32 0, 1
  %283 = add i32 %280, %282
  %284 = sub i32 %280, 1
  %285 = mul i32 %280, %283
  %286 = urem i32 %285, 2
  %287 = icmp eq i32 %286, 0
  %288 = icmp slt i32 %281, 10
  %289 = xor i1 %287, true
  %290 = xor i1 %288, true
  %291 = xor i1 false, true
  %292 = and i1 %289, false
  %293 = and i1 %287, %291
  %294 = and i1 %290, false
  %295 = and i1 %288, %291
  %296 = or i1 %292, %293
  %297 = or i1 %294, %295
  %298 = xor i1 %296, %297
  %299 = or i1 %289, %290
  %300 = xor i1 %299, true
  %301 = or i1 false, %291
  %302 = and i1 %300, %301
  %303 = or i1 %298, %302
  %304 = or i1 %287, %288
  %305 = select i1 %303, i32 -1857832075, i32 -1103411190
  store i32 %305, i32* %switchVar
  br label %loopEnd

originalBB71:                                     ; preds = %loopEntry
  %j.reload134 = load volatile i32*, i32** %j.reg2mem
  %306 = load i32, i32* %j.reload134, align 4, !dbg !88
  %min_idx.reload128 = load volatile i32*, i32** %min_idx.reg2mem
  store i32 %306, i32* %min_idx.reload128, align 4, !dbg !90
  %307 = load i32, i32* @x
  %308 = load i32, i32* @y
  %309 = sub i32 0, 1
  %310 = add i32 %307, %309
  %311 = sub i32 %307, 1
  %312 = mul i32 %307, %310
  %313 = urem i32 %312, 2
  %314 = icmp eq i32 %313, 0
  %315 = icmp slt i32 %308, 10
  %316 = and i1 %314, %315
  %317 = xor i1 %314, %315
  %318 = or i1 %316, %317
  %319 = or i1 %314, %315
  %320 = select i1 %318, i32 759613608, i32 -1103411190
  store i32 %320, i32* %switchVar
  br label %loopEnd

originalBBpart273:                                ; preds = %loopEntry
  store i32 -291917342, i32* %switchVar
  br label %loopEnd

if.end26:                                         ; preds = %loopEntry
  store i32 637035407, i32* %switchVar
  br label %loopEnd

for.inc27:                                        ; preds = %loopEntry
  %j.reload133 = load volatile i32*, i32** %j.reg2mem
  %321 = load i32, i32* %j.reload133, align 4, !dbg !91
  %322 = sub i32 0, 1
  %323 = sub i32 %321, %322
  %inc28 = add nsw i32 %321, 1, !dbg !91
  %j.reload132 = load volatile i32*, i32** %j.reg2mem
  store i32 %323, i32* %j.reload132, align 4, !dbg !91
  store i32 -458652817, i32* %switchVar
  br label %loopEnd

for.end29:                                        ; preds = %loopEntry
  %324 = load i32, i32* @x
  %325 = load i32, i32* @y
  %326 = sub i32 0, 1
  %327 = add i32 %324, %326
  %328 = sub i32 %324, 1
  %329 = mul i32 %324, %327
  %330 = urem i32 %329, 2
  %331 = icmp eq i32 %330, 0
  %332 = icmp slt i32 %325, 10
  %333 = xor i1 %331, true
  %334 = xor i1 %332, true
  %335 = xor i1 true, true
  %336 = and i1 %333, true
  %337 = and i1 %331, %335
  %338 = and i1 %334, true
  %339 = and i1 %332, %335
  %340 = or i1 %336, %337
  %341 = or i1 %338, %339
  %342 = xor i1 %340, %341
  %343 = or i1 %333, %334
  %344 = xor i1 %343, true
  %345 = or i1 true, %335
  %346 = and i1 %344, %345
  %347 = or i1 %342, %346
  %348 = or i1 %331, %332
  %349 = select i1 %347, i32 -2061349638, i32 1921357825
  store i32 %349, i32* %switchVar
  br label %loopEnd

originalBB75:                                     ; preds = %loopEntry
  %min_idx.reload127 = load volatile i32*, i32** %min_idx.reg2mem
  %350 = load i32, i32* %min_idx.reload127, align 4, !dbg !92
  %i8.reload119 = load volatile i32*, i32** %i8.reg2mem
  %351 = load i32, i32* %i8.reload119, align 4, !dbg !94
  %cmp30 = icmp ne i32 %350, %351, !dbg !95
  store i1 %cmp30, i1* %cmp30.reg2mem
  %352 = load i32, i32* @x
  %353 = load i32, i32* @y
  %354 = sub i32 0, 1
  %355 = add i32 %352, %354
  %356 = sub i32 %352, 1
  %357 = mul i32 %352, %355
  %358 = urem i32 %357, 2
  %359 = icmp eq i32 %358, 0
  %360 = icmp slt i32 %353, 10
  %361 = xor i1 %359, true
  %362 = xor i1 %360, true
  %363 = xor i1 true, true
  %364 = and i1 %361, true
  %365 = and i1 %359, %363
  %366 = and i1 %362, true
  %367 = and i1 %360, %363
  %368 = or i1 %364, %365
  %369 = or i1 %366, %367
  %370 = xor i1 %368, %369
  %371 = or i1 %361, %362
  %372 = xor i1 %371, true
  %373 = or i1 true, %363
  %374 = and i1 %372, %373
  %375 = or i1 %370, %374
  %376 = or i1 %359, %360
  %377 = select i1 %375, i32 -1430255960, i32 1921357825
  store i32 %377, i32* %switchVar
  br label %loopEnd

originalBBpart277:                                ; preds = %loopEntry
  %cmp30.reload = load volatile i1, i1* %cmp30.reg2mem
  %378 = select i1 %cmp30.reload, i32 -398404940, i32 61544840
  store i32 %378, i32* %switchVar
  br label %loopEnd

if.then32:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %temp, metadata !96, metadata !DIExpression()), !dbg !98
  %data.reload101 = load volatile i32**, i32*** %data.reg2mem
  %379 = load i32*, i32** %data.reload101, align 8, !dbg !99
  %i8.reload118 = load volatile i32*, i32** %i8.reg2mem
  %380 = load i32, i32* %i8.reload118, align 4, !dbg !100
  %idxprom33 = sext i32 %380 to i64, !dbg !99
  %arrayidx34 = getelementptr inbounds i32, i32* %379, i64 %idxprom33, !dbg !99
  %381 = load i32, i32* %arrayidx34, align 4, !dbg !99
  %temp.reload138 = load volatile i32*, i32** %temp.reg2mem
  store i32 %381, i32* %temp.reload138, align 4, !dbg !98
  %data.reload100 = load volatile i32**, i32*** %data.reg2mem
  %382 = load i32*, i32** %data.reload100, align 8, !dbg !101
  %min_idx.reload126 = load volatile i32*, i32** %min_idx.reg2mem
  %383 = load i32, i32* %min_idx.reload126, align 4, !dbg !102
  %idxprom35 = sext i32 %383 to i64, !dbg !101
  %arrayidx36 = getelementptr inbounds i32, i32* %382, i64 %idxprom35, !dbg !101
  %384 = load i32, i32* %arrayidx36, align 4, !dbg !101
  %data.reload99 = load volatile i32**, i32*** %data.reg2mem
  %385 = load i32*, i32** %data.reload99, align 8, !dbg !103
  %i8.reload117 = load volatile i32*, i32** %i8.reg2mem
  %386 = load i32, i32* %i8.reload117, align 4, !dbg !104
  %idxprom37 = sext i32 %386 to i64, !dbg !103
  %arrayidx38 = getelementptr inbounds i32, i32* %385, i64 %idxprom37, !dbg !103
  store i32 %384, i32* %arrayidx38, align 4, !dbg !105
  %temp.reload = load volatile i32*, i32** %temp.reg2mem
  %387 = load i32, i32* %temp.reload, align 4, !dbg !106
  %data.reload98 = load volatile i32**, i32*** %data.reg2mem
  %388 = load i32*, i32** %data.reload98, align 8, !dbg !107
  %min_idx.reload125 = load volatile i32*, i32** %min_idx.reg2mem
  %389 = load i32, i32* %min_idx.reload125, align 4, !dbg !108
  %idxprom39 = sext i32 %389 to i64, !dbg !107
  %arrayidx40 = getelementptr inbounds i32, i32* %388, i64 %idxprom39, !dbg !107
  store i32 %387, i32* %arrayidx40, align 4, !dbg !109
  store i32 61544840, i32* %switchVar
  br label %loopEnd

if.end41:                                         ; preds = %loopEntry
  store i32 -1336618251, i32* %switchVar
  br label %loopEnd

for.inc42:                                        ; preds = %loopEntry
  %i8.reload116 = load volatile i32*, i32** %i8.reg2mem
  %390 = load i32, i32* %i8.reload116, align 4, !dbg !110
  %391 = sub i32 0, %390
  %392 = sub i32 0, 1
  %393 = add i32 %391, %392
  %394 = sub i32 0, %393
  %inc43 = add nsw i32 %390, 1, !dbg !110
  %i8.reload115 = load volatile i32*, i32** %i8.reg2mem
  store i32 %394, i32* %i8.reload115, align 4, !dbg !110
  store i32 1105968033, i32* %switchVar
  br label %loopEnd

for.end44:                                        ; preds = %loopEntry
  %data.reload97 = load volatile i32**, i32*** %data.reg2mem
  %395 = load i32*, i32** %data.reload97, align 8, !dbg !111
  %arrayidx45 = getelementptr inbounds i32, i32* %395, i64 0, !dbg !111
  %396 = load i32, i32* %arrayidx45, align 4, !dbg !111
  store i32 %396, i32* @result, align 4, !dbg !112
  %data.reload = load volatile i32**, i32*** %data.reg2mem
  %397 = load i32*, i32** %data.reload, align 8, !dbg !113
  %398 = bitcast i32* %397 to i8*, !dbg !113
  call void @free(i8* %398), !dbg !114
  %call46 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !115
  %retval.reload83 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload83, align 4, !dbg !116
  store i32 788217876, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload82 = load volatile i32*, i32** %retval.reg2mem
  %399 = load i32, i32* %retval.reload82, align 4, !dbg !117
  ret i32 %399, !dbg !117

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %dataalteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  %i8alteredBB = alloca i32, align 4
  %min_idxalteredBB = alloca i32, align 4
  %jalteredBB = alloca i32, align 4
  %tempalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !118, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !124, metadata !DIExpression()), !dbg !24
  %400 = load i32, i32* %argc.addralteredBB, align 4, !dbg !25
  %cmpalteredBB = icmp sle i32 %400, 1, !dbg !27
  store i32 886776317, i32* %switchVar
  br label %loopEnd

originalBB47alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload, align 4, !dbg !43
  store i32 601084315, i32* %switchVar
  br label %loopEnd

originalBB51alteredBB:                            ; preds = %loopEntry
  %i.reload107 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload107, align 4, !dbg !46
  store i32 -1098843815, i32* %switchVar
  br label %loopEnd

originalBB55alteredBB:                            ; preds = %loopEntry
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %401 = load i32, i32* %i.reload, align 4, !dbg !47
  %n.reload91 = load volatile i32*, i32** %n.reg2mem
  %402 = load i32, i32* %n.reload91, align 4, !dbg !49
  %cmp3alteredBB = icmp slt i32 %401, %402, !dbg !50
  store i32 -826291748, i32* %switchVar
  br label %loopEnd

originalBB59alteredBB:                            ; preds = %loopEntry
  %i8.reload114 = load volatile i32*, i32** %i8.reg2mem
  %403 = load i32, i32* %i8.reload114, align 4, !dbg !63
  %n.reload90 = load volatile i32*, i32** %n.reg2mem
  %404 = load i32, i32* %n.reload90, align 4, !dbg !65
  %405 = add i32 %404, 1300248209
  %406 = sub i32 %405, 1
  %407 = sub i32 %406, 1300248209
  %_ = sub i32 %404, 1
  %gen = mul i32 %407, 1
  %408 = add i32 0, -44736961
  %409 = sub i32 %408, %404
  %410 = sub i32 %409, -44736961
  %_60 = sub i32 0, %404
  %411 = add i32 %410, 408796147
  %412 = add i32 %411, 1
  %413 = sub i32 %412, 408796147
  %gen61 = add i32 %410, 1
  %414 = sub i32 0, 1
  %415 = add i32 %404, %414
  %_62 = sub i32 %404, 1
  %gen63 = mul i32 %415, 1
  %416 = add i32 %404, -401866459
  %417 = sub i32 %416, 1
  %418 = sub i32 %417, -401866459
  %sub10alteredBB = sub nsw i32 %404, 1, !dbg !66
  %cmp11alteredBB = icmp slt i32 %403, %418, !dbg !67
  store i32 2040901667, i32* %switchVar
  br label %loopEnd

originalBB67alteredBB:                            ; preds = %loopEntry
  %j.reload131 = load volatile i32*, i32** %j.reg2mem
  %419 = load i32, i32* %j.reload131, align 4, !dbg !77
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %420 = load i32, i32* %n.reload, align 4, !dbg !79
  %cmp16alteredBB = icmp slt i32 %419, %420, !dbg !80
  store i32 322321011, i32* %switchVar
  br label %loopEnd

originalBB71alteredBB:                            ; preds = %loopEntry
  %j.reload = load volatile i32*, i32** %j.reg2mem
  %421 = load i32, i32* %j.reload, align 4, !dbg !88
  %min_idx.reload124 = load volatile i32*, i32** %min_idx.reg2mem
  store i32 %421, i32* %min_idx.reload124, align 4, !dbg !90
  store i32 -1857832075, i32* %switchVar
  br label %loopEnd

originalBB75alteredBB:                            ; preds = %loopEntry
  %min_idx.reload = load volatile i32*, i32** %min_idx.reg2mem
  %422 = load i32, i32* %min_idx.reload, align 4, !dbg !92
  %i8.reload = load volatile i32*, i32** %i8.reg2mem
  %423 = load i32, i32* %i8.reload, align 4, !dbg !94
  %cmp30alteredBB = icmp ne i32 %422, %423, !dbg !95
  store i32 -2061349638, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB75alteredBB, %originalBB71alteredBB, %originalBB67alteredBB, %originalBB59alteredBB, %originalBB55alteredBB, %originalBB51alteredBB, %originalBB47alteredBB, %originalBBalteredBB, %for.end44, %for.inc42, %if.end41, %if.then32, %originalBBpart277, %originalBB75, %for.end29, %for.inc27, %if.end26, %originalBBpart273, %originalBB71, %if.then25, %for.body18, %originalBBpart269, %originalBB67, %for.cond15, %for.body13, %originalBBpart265, %originalBB59, %for.cond9, %for.end, %for.inc, %for.body, %originalBBpart257, %originalBB55, %for.cond, %originalBBpart253, %originalBB51, %if.end2, %originalBBpart249, %originalBB47, %if.then1, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/selection_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/selection_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 21, type: !7)
!22 = !DILocation(line: 21, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 21, type: !18)
!24 = !DILocation(line: 21, column: 26, scope: !15)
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
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 32, type: !7)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 32, column: 5)
!46 = !DILocation(line: 32, column: 14, scope: !45)
!47 = !DILocation(line: 32, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !10, line: 32, column: 5)
!49 = !DILocation(line: 32, column: 25, scope: !48)
!50 = !DILocation(line: 32, column: 23, scope: !48)
!51 = !DILocation(line: 33, column: 24, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !10, line: 32, column: 33)
!53 = !DILocation(line: 33, column: 29, scope: !52)
!54 = !DILocation(line: 33, column: 31, scope: !52)
!55 = !DILocation(line: 33, column: 19, scope: !52)
!56 = !DILocation(line: 33, column: 9, scope: !52)
!57 = !DILocation(line: 33, column: 14, scope: !52)
!58 = !DILocation(line: 33, column: 17, scope: !52)
!59 = !DILocation(line: 32, column: 28, scope: !48)
!60 = !DILocalVariable(name: "i", scope: !61, file: !10, line: 37, type: !7)
!61 = distinct !DILexicalBlock(scope: !15, file: !10, line: 37, column: 5)
!62 = !DILocation(line: 37, column: 14, scope: !61)
!63 = !DILocation(line: 37, column: 21, scope: !64)
!64 = distinct !DILexicalBlock(scope: !61, file: !10, line: 37, column: 5)
!65 = !DILocation(line: 37, column: 25, scope: !64)
!66 = !DILocation(line: 37, column: 27, scope: !64)
!67 = !DILocation(line: 37, column: 23, scope: !64)
!68 = !DILocalVariable(name: "min_idx", scope: !69, file: !10, line: 38, type: !7)
!69 = distinct !DILexicalBlock(scope: !64, file: !10, line: 37, column: 37)
!70 = !DILocation(line: 38, column: 13, scope: !69)
!71 = !DILocation(line: 38, column: 23, scope: !69)
!72 = !DILocalVariable(name: "j", scope: !73, file: !10, line: 39, type: !7)
!73 = distinct !DILexicalBlock(scope: !69, file: !10, line: 39, column: 9)
!74 = !DILocation(line: 39, column: 18, scope: !73)
!75 = !DILocation(line: 39, column: 22, scope: !73)
!76 = !DILocation(line: 39, column: 24, scope: !73)
!77 = !DILocation(line: 39, column: 29, scope: !78)
!78 = distinct !DILexicalBlock(scope: !73, file: !10, line: 39, column: 9)
!79 = !DILocation(line: 39, column: 33, scope: !78)
!80 = !DILocation(line: 39, column: 31, scope: !78)
!81 = !DILocation(line: 40, column: 17, scope: !82)
!82 = distinct !DILexicalBlock(scope: !83, file: !10, line: 40, column: 17)
!83 = distinct !DILexicalBlock(scope: !78, file: !10, line: 39, column: 41)
!84 = !DILocation(line: 40, column: 22, scope: !82)
!85 = !DILocation(line: 40, column: 27, scope: !82)
!86 = !DILocation(line: 40, column: 32, scope: !82)
!87 = !DILocation(line: 40, column: 25, scope: !82)
!88 = !DILocation(line: 41, column: 27, scope: !89)
!89 = distinct !DILexicalBlock(scope: !82, file: !10, line: 40, column: 42)
!90 = !DILocation(line: 41, column: 25, scope: !89)
!91 = !DILocation(line: 39, column: 36, scope: !78)
!92 = !DILocation(line: 44, column: 13, scope: !93)
!93 = distinct !DILexicalBlock(scope: !69, file: !10, line: 44, column: 13)
!94 = !DILocation(line: 44, column: 24, scope: !93)
!95 = !DILocation(line: 44, column: 21, scope: !93)
!96 = !DILocalVariable(name: "temp", scope: !97, file: !10, line: 45, type: !7)
!97 = distinct !DILexicalBlock(scope: !93, file: !10, line: 44, column: 27)
!98 = !DILocation(line: 45, column: 17, scope: !97)
!99 = !DILocation(line: 45, column: 24, scope: !97)
!100 = !DILocation(line: 45, column: 29, scope: !97)
!101 = !DILocation(line: 46, column: 23, scope: !97)
!102 = !DILocation(line: 46, column: 28, scope: !97)
!103 = !DILocation(line: 46, column: 13, scope: !97)
!104 = !DILocation(line: 46, column: 18, scope: !97)
!105 = !DILocation(line: 46, column: 21, scope: !97)
!106 = !DILocation(line: 47, column: 29, scope: !97)
!107 = !DILocation(line: 47, column: 13, scope: !97)
!108 = !DILocation(line: 47, column: 18, scope: !97)
!109 = !DILocation(line: 47, column: 27, scope: !97)
!110 = !DILocation(line: 37, column: 32, scope: !64)
!111 = !DILocation(line: 51, column: 14, scope: !15)
!112 = !DILocation(line: 51, column: 12, scope: !15)
!113 = !DILocation(line: 53, column: 10, scope: !15)
!114 = !DILocation(line: 53, column: 5, scope: !15)
!115 = !DILocation(line: 55, column: 5, scope: !15)
!116 = !DILocation(line: 56, column: 5, scope: !15)
!117 = !DILocation(line: 57, column: 1, scope: !15)
!118 = !DILocalVariable(name: "argc", arg: 1, scope: !119, file: !10, line: 21, type: !7)
!119 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !120, retainedNodes: !4)
!120 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !121, splitDebugInlining: false, nameTableKind: None)
!121 = !{!122}
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(name: "result", scope: !120, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!124 = !DILocalVariable(name: "argv", arg: 2, scope: !119, file: !10, line: 21, type: !18)

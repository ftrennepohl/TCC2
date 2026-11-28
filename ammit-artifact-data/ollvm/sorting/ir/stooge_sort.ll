; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/stooge_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/stooge_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0
@x.3 = common global i32 0
@y.4 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !15 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %t = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !20, metadata !DIExpression()), !dbg !21
  call void @llvm.dbg.declare(metadata i32* %t, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32*, i32** %a.addr, align 8, !dbg !24
  %1 = load i32, i32* %0, align 4, !dbg !25
  store i32 %1, i32* %t, align 4, !dbg !23
  %2 = load i32*, i32** %b.addr, align 8, !dbg !26
  %3 = load i32, i32* %2, align 4, !dbg !27
  %4 = load i32*, i32** %a.addr, align 8, !dbg !28
  store i32 %3, i32* %4, align 4, !dbg !29
  %5 = load i32, i32* %t, align 4, !dbg !30
  %6 = load i32*, i32** %b.addr, align 8, !dbg !31
  store i32 %5, i32* %6, align 4, !dbg !32
  ret void, !dbg !33
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @stooge_sort(i32* %arr, i32 %l, i32 %h) #0 !dbg !34 {
entry:
  %cmp.reg2mem = alloca i1
  %t.reg2mem = alloca i32*
  %h.addr.reg2mem = alloca i32*
  %l.addr.reg2mem = alloca i32*
  %arr.addr.reg2mem = alloca i32**
  %.reg2mem57 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.1
  %1 = load i32, i32* @y.2
  %2 = add i32 %0, -15332089
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -15332089
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem57
  %switchVar = alloca i32
  store i32 -916575046, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar56 = load i32, i32* %switchVar
  switch i32 %switchVar56, label %switchDefault [
    i32 -916575046, label %first
    i32 -2139672688, label %originalBB
    i32 741458593, label %originalBBpart2
    i32 -384931490, label %if.then
    i32 576181219, label %originalBB18
    i32 -696474432, label %originalBBpart220
    i32 -2074560039, label %if.end
    i32 -419429751, label %if.then4
    i32 -492273928, label %if.end9
    i32 1859859248, label %if.then11
    i32 460034221, label %originalBB22
    i32 1502223723, label %originalBBpart254
    i32 -706393805, label %if.end17
    i32 -491437133, label %originalBBalteredBB
    i32 -227892424, label %originalBB18alteredBB
    i32 324351987, label %originalBB22alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload58 = load volatile i1, i1* %.reg2mem57
  %10 = and i1 %.reload, %.reload58
  %11 = xor i1 %.reload, %.reload58
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload58
  %14 = select i1 %12, i32 -2139672688, i32 -491437133
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %arr.addr = alloca i32*, align 8
  store i32** %arr.addr, i32*** %arr.addr.reg2mem
  %l.addr = alloca i32, align 4
  store i32* %l.addr, i32** %l.addr.reg2mem
  %h.addr = alloca i32, align 4
  store i32* %h.addr, i32** %h.addr.reg2mem
  %t = alloca i32, align 4
  store i32* %t, i32** %t.reg2mem
  %arr.addr.reload68 = load volatile i32**, i32*** %arr.addr.reg2mem
  store i32* %arr, i32** %arr.addr.reload68, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !37, metadata !DIExpression()), !dbg !38
  %l.addr.reload80 = load volatile i32*, i32** %l.addr.reg2mem
  store i32 %l, i32* %l.addr.reload80, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addr, metadata !39, metadata !DIExpression()), !dbg !40
  %h.addr.reload92 = load volatile i32*, i32** %h.addr.reg2mem
  store i32 %h, i32* %h.addr.reload92, align 4
  call void @llvm.dbg.declare(metadata i32* %h.addr, metadata !41, metadata !DIExpression()), !dbg !42
  %l.addr.reload79 = load volatile i32*, i32** %l.addr.reg2mem
  %15 = load i32, i32* %l.addr.reload79, align 4, !dbg !43
  %h.addr.reload91 = load volatile i32*, i32** %h.addr.reg2mem
  %16 = load i32, i32* %h.addr.reload91, align 4, !dbg !45
  %cmp = icmp sge i32 %15, %16, !dbg !46
  store i1 %cmp, i1* %cmp.reg2mem
  %17 = load i32, i32* @x.1
  %18 = load i32, i32* @y.2
  %19 = sub i32 %17, 856043632
  %20 = sub i32 %19, 1
  %21 = add i32 %20, 856043632
  %22 = sub i32 %17, 1
  %23 = mul i32 %17, %21
  %24 = urem i32 %23, 2
  %25 = icmp eq i32 %24, 0
  %26 = icmp slt i32 %18, 10
  %27 = and i1 %25, %26
  %28 = xor i1 %25, %26
  %29 = or i1 %27, %28
  %30 = or i1 %25, %26
  %31 = select i1 %29, i32 741458593, i32 -491437133
  store i32 %31, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %32 = select i1 %cmp.reload, i32 -384931490, i32 -2074560039
  store i32 %32, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %33 = load i32, i32* @x.1
  %34 = load i32, i32* @y.2
  %35 = sub i32 0, 1
  %36 = add i32 %33, %35
  %37 = sub i32 %33, 1
  %38 = mul i32 %33, %36
  %39 = urem i32 %38, 2
  %40 = icmp eq i32 %39, 0
  %41 = icmp slt i32 %34, 10
  %42 = and i1 %40, %41
  %43 = xor i1 %40, %41
  %44 = or i1 %42, %43
  %45 = or i1 %40, %41
  %46 = select i1 %44, i32 576181219, i32 -227892424
  store i32 %46, i32* %switchVar
  br label %loopEnd

originalBB18:                                     ; preds = %loopEntry
  %47 = load i32, i32* @x.1
  %48 = load i32, i32* @y.2
  %49 = sub i32 0, 1
  %50 = add i32 %47, %49
  %51 = sub i32 %47, 1
  %52 = mul i32 %47, %50
  %53 = urem i32 %52, 2
  %54 = icmp eq i32 %53, 0
  %55 = icmp slt i32 %48, 10
  %56 = and i1 %54, %55
  %57 = xor i1 %54, %55
  %58 = or i1 %56, %57
  %59 = or i1 %54, %55
  %60 = select i1 %58, i32 -696474432, i32 -227892424
  store i32 %60, i32* %switchVar
  br label %loopEnd

originalBBpart220:                                ; preds = %loopEntry
  store i32 -706393805, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  %arr.addr.reload67 = load volatile i32**, i32*** %arr.addr.reg2mem
  %61 = load i32*, i32** %arr.addr.reload67, align 8, !dbg !47
  %l.addr.reload78 = load volatile i32*, i32** %l.addr.reg2mem
  %62 = load i32, i32* %l.addr.reload78, align 4, !dbg !49
  %idxprom = sext i32 %62 to i64, !dbg !47
  %arrayidx = getelementptr inbounds i32, i32* %61, i64 %idxprom, !dbg !47
  %63 = load i32, i32* %arrayidx, align 4, !dbg !47
  %arr.addr.reload66 = load volatile i32**, i32*** %arr.addr.reg2mem
  %64 = load i32*, i32** %arr.addr.reload66, align 8, !dbg !50
  %h.addr.reload90 = load volatile i32*, i32** %h.addr.reg2mem
  %65 = load i32, i32* %h.addr.reload90, align 4, !dbg !51
  %idxprom1 = sext i32 %65 to i64, !dbg !50
  %arrayidx2 = getelementptr inbounds i32, i32* %64, i64 %idxprom1, !dbg !50
  %66 = load i32, i32* %arrayidx2, align 4, !dbg !50
  %cmp3 = icmp sgt i32 %63, %66, !dbg !52
  %67 = select i1 %cmp3, i32 -419429751, i32 -492273928
  store i32 %67, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %arr.addr.reload65 = load volatile i32**, i32*** %arr.addr.reg2mem
  %68 = load i32*, i32** %arr.addr.reload65, align 8, !dbg !53
  %l.addr.reload77 = load volatile i32*, i32** %l.addr.reg2mem
  %69 = load i32, i32* %l.addr.reload77, align 4, !dbg !55
  %idxprom5 = sext i32 %69 to i64, !dbg !53
  %arrayidx6 = getelementptr inbounds i32, i32* %68, i64 %idxprom5, !dbg !53
  %arr.addr.reload64 = load volatile i32**, i32*** %arr.addr.reg2mem
  %70 = load i32*, i32** %arr.addr.reload64, align 8, !dbg !56
  %h.addr.reload89 = load volatile i32*, i32** %h.addr.reg2mem
  %71 = load i32, i32* %h.addr.reload89, align 4, !dbg !57
  %idxprom7 = sext i32 %71 to i64, !dbg !56
  %arrayidx8 = getelementptr inbounds i32, i32* %70, i64 %idxprom7, !dbg !56
  call void @swap(i32* %arrayidx6, i32* %arrayidx8), !dbg !58
  store i32 -492273928, i32* %switchVar
  br label %loopEnd

if.end9:                                          ; preds = %loopEntry
  %h.addr.reload88 = load volatile i32*, i32** %h.addr.reg2mem
  %72 = load i32, i32* %h.addr.reload88, align 4, !dbg !59
  %l.addr.reload76 = load volatile i32*, i32** %l.addr.reg2mem
  %73 = load i32, i32* %l.addr.reload76, align 4, !dbg !61
  %74 = sub i32 0, %73
  %75 = add i32 %72, %74
  %sub = sub nsw i32 %72, %73, !dbg !62
  %76 = sub i32 0, %75
  %77 = sub i32 0, 1
  %78 = add i32 %76, %77
  %79 = sub i32 0, %78
  %add = add nsw i32 %75, 1, !dbg !63
  %cmp10 = icmp sgt i32 %79, 2, !dbg !64
  %80 = select i1 %cmp10, i32 1859859248, i32 -706393805
  store i32 %80, i32* %switchVar
  br label %loopEnd

if.then11:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %t, metadata !65, metadata !DIExpression()), !dbg !67
  %81 = load i32, i32* @x.1
  %82 = load i32, i32* @y.2
  %83 = sub i32 0, 1
  %84 = add i32 %81, %83
  %85 = sub i32 %81, 1
  %86 = mul i32 %81, %84
  %87 = urem i32 %86, 2
  %88 = icmp eq i32 %87, 0
  %89 = icmp slt i32 %82, 10
  %90 = xor i1 %88, true
  %91 = xor i1 %89, true
  %92 = xor i1 true, true
  %93 = and i1 %90, true
  %94 = and i1 %88, %92
  %95 = and i1 %91, true
  %96 = and i1 %89, %92
  %97 = or i1 %93, %94
  %98 = or i1 %95, %96
  %99 = xor i1 %97, %98
  %100 = or i1 %90, %91
  %101 = xor i1 %100, true
  %102 = or i1 true, %92
  %103 = and i1 %101, %102
  %104 = or i1 %99, %103
  %105 = or i1 %88, %89
  %106 = select i1 %104, i32 460034221, i32 324351987
  store i32 %106, i32* %switchVar
  br label %loopEnd

originalBB22:                                     ; preds = %loopEntry
  %h.addr.reload87 = load volatile i32*, i32** %h.addr.reg2mem
  %107 = load i32, i32* %h.addr.reload87, align 4, !dbg !68
  %l.addr.reload75 = load volatile i32*, i32** %l.addr.reg2mem
  %108 = load i32, i32* %l.addr.reload75, align 4, !dbg !69
  %109 = add i32 %107, -1118432512
  %110 = sub i32 %109, %108
  %111 = sub i32 %110, -1118432512
  %sub12 = sub nsw i32 %107, %108, !dbg !70
  %112 = sub i32 0, 1
  %113 = sub i32 %111, %112
  %add13 = add nsw i32 %111, 1, !dbg !71
  %div = sdiv i32 %113, 3, !dbg !72
  %t.reload99 = load volatile i32*, i32** %t.reg2mem
  store i32 %div, i32* %t.reload99, align 4, !dbg !67
  %arr.addr.reload63 = load volatile i32**, i32*** %arr.addr.reg2mem
  %114 = load i32*, i32** %arr.addr.reload63, align 8, !dbg !73
  %l.addr.reload74 = load volatile i32*, i32** %l.addr.reg2mem
  %115 = load i32, i32* %l.addr.reload74, align 4, !dbg !74
  %h.addr.reload86 = load volatile i32*, i32** %h.addr.reg2mem
  %116 = load i32, i32* %h.addr.reload86, align 4, !dbg !75
  %t.reload98 = load volatile i32*, i32** %t.reg2mem
  %117 = load i32, i32* %t.reload98, align 4, !dbg !76
  %118 = sub i32 %116, -1674590049
  %119 = sub i32 %118, %117
  %120 = add i32 %119, -1674590049
  %sub14 = sub nsw i32 %116, %117, !dbg !77
  call void @stooge_sort(i32* %114, i32 %115, i32 %120), !dbg !78
  %arr.addr.reload62 = load volatile i32**, i32*** %arr.addr.reg2mem
  %121 = load i32*, i32** %arr.addr.reload62, align 8, !dbg !79
  %l.addr.reload73 = load volatile i32*, i32** %l.addr.reg2mem
  %122 = load i32, i32* %l.addr.reload73, align 4, !dbg !80
  %t.reload97 = load volatile i32*, i32** %t.reg2mem
  %123 = load i32, i32* %t.reload97, align 4, !dbg !81
  %124 = sub i32 0, %122
  %125 = sub i32 0, %123
  %126 = add i32 %124, %125
  %127 = sub i32 0, %126
  %add15 = add nsw i32 %122, %123, !dbg !82
  %h.addr.reload85 = load volatile i32*, i32** %h.addr.reg2mem
  %128 = load i32, i32* %h.addr.reload85, align 4, !dbg !83
  call void @stooge_sort(i32* %121, i32 %127, i32 %128), !dbg !84
  %arr.addr.reload61 = load volatile i32**, i32*** %arr.addr.reg2mem
  %129 = load i32*, i32** %arr.addr.reload61, align 8, !dbg !85
  %l.addr.reload72 = load volatile i32*, i32** %l.addr.reg2mem
  %130 = load i32, i32* %l.addr.reload72, align 4, !dbg !86
  %h.addr.reload84 = load volatile i32*, i32** %h.addr.reg2mem
  %131 = load i32, i32* %h.addr.reload84, align 4, !dbg !87
  %t.reload96 = load volatile i32*, i32** %t.reg2mem
  %132 = load i32, i32* %t.reload96, align 4, !dbg !88
  %133 = sub i32 0, %132
  %134 = add i32 %131, %133
  %sub16 = sub nsw i32 %131, %132, !dbg !89
  call void @stooge_sort(i32* %129, i32 %130, i32 %134), !dbg !90
  %135 = load i32, i32* @x.1
  %136 = load i32, i32* @y.2
  %137 = sub i32 0, 1
  %138 = add i32 %135, %137
  %139 = sub i32 %135, 1
  %140 = mul i32 %135, %138
  %141 = urem i32 %140, 2
  %142 = icmp eq i32 %141, 0
  %143 = icmp slt i32 %136, 10
  %144 = and i1 %142, %143
  %145 = xor i1 %142, %143
  %146 = or i1 %144, %145
  %147 = or i1 %142, %143
  %148 = select i1 %146, i32 1502223723, i32 324351987
  store i32 %148, i32* %switchVar
  br label %loopEnd

originalBBpart254:                                ; preds = %loopEntry
  store i32 -706393805, i32* %switchVar
  br label %loopEnd

if.end17:                                         ; preds = %loopEntry
  ret void, !dbg !91

originalBBalteredBB:                              ; preds = %loopEntry
  %arr.addralteredBB = alloca i32*, align 8
  %l.addralteredBB = alloca i32, align 4
  %h.addralteredBB = alloca i32, align 4
  %talteredBB = alloca i32, align 4
  store i32* %arr, i32** %arr.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addralteredBB, metadata !92, metadata !DIExpression()), !dbg !38
  store i32 %l, i32* %l.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %l.addralteredBB, metadata !98, metadata !DIExpression()), !dbg !40
  store i32 %h, i32* %h.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %h.addralteredBB, metadata !99, metadata !DIExpression()), !dbg !42
  %149 = load i32, i32* %l.addralteredBB, align 4, !dbg !43
  %150 = load i32, i32* %h.addralteredBB, align 4, !dbg !45
  %cmpalteredBB = icmp sge i32 %149, %150, !dbg !46
  store i32 -2139672688, i32* %switchVar
  br label %loopEnd

originalBB18alteredBB:                            ; preds = %loopEntry
  store i32 576181219, i32* %switchVar
  br label %loopEnd

originalBB22alteredBB:                            ; preds = %loopEntry
  %h.addr.reload83 = load volatile i32*, i32** %h.addr.reg2mem
  %151 = load i32, i32* %h.addr.reload83, align 4, !dbg !68
  %l.addr.reload71 = load volatile i32*, i32** %l.addr.reg2mem
  %152 = load i32, i32* %l.addr.reload71, align 4, !dbg !69
  %153 = sub i32 0, -1173531422
  %154 = sub i32 %153, %151
  %155 = add i32 %154, -1173531422
  %_ = sub i32 0, %151
  %156 = add i32 %155, -758969506
  %157 = add i32 %156, %152
  %158 = sub i32 %157, -758969506
  %gen = add i32 %155, %152
  %159 = sub i32 0, %152
  %160 = add i32 %151, %159
  %sub12alteredBB = sub nsw i32 %151, %152, !dbg !70
  %161 = add i32 0, 360298027
  %162 = sub i32 %161, %160
  %163 = sub i32 %162, 360298027
  %_23 = sub i32 0, %160
  %164 = sub i32 %163, -1401952499
  %165 = add i32 %164, 1
  %166 = add i32 %165, -1401952499
  %gen24 = add i32 %163, 1
  %_25 = shl i32 %160, 1
  %167 = sub i32 0, 1
  %168 = add i32 %160, %167
  %_26 = sub i32 %160, 1
  %gen27 = mul i32 %168, 1
  %169 = sub i32 0, %160
  %170 = add i32 0, %169
  %_28 = sub i32 0, %160
  %171 = sub i32 0, %170
  %172 = sub i32 0, 1
  %173 = add i32 %171, %172
  %174 = sub i32 0, %173
  %gen29 = add i32 %170, 1
  %175 = sub i32 %160, 764722274
  %176 = sub i32 %175, 1
  %177 = add i32 %176, 764722274
  %_30 = sub i32 %160, 1
  %gen31 = mul i32 %177, 1
  %178 = sub i32 0, 1
  %179 = sub i32 %160, %178
  %add13alteredBB = add nsw i32 %160, 1, !dbg !71
  %180 = sub i32 %179, 1421346980
  %181 = sub i32 %180, 3
  %182 = add i32 %181, 1421346980
  %_32 = sub i32 %179, 3
  %gen33 = mul i32 %182, 3
  %divalteredBB = sdiv i32 %179, 3, !dbg !72
  %t.reload95 = load volatile i32*, i32** %t.reg2mem
  store i32 %divalteredBB, i32* %t.reload95, align 4, !dbg !67
  %arr.addr.reload60 = load volatile i32**, i32*** %arr.addr.reg2mem
  %183 = load i32*, i32** %arr.addr.reload60, align 8, !dbg !73
  %l.addr.reload70 = load volatile i32*, i32** %l.addr.reg2mem
  %184 = load i32, i32* %l.addr.reload70, align 4, !dbg !74
  %h.addr.reload82 = load volatile i32*, i32** %h.addr.reg2mem
  %185 = load i32, i32* %h.addr.reload82, align 4, !dbg !75
  %t.reload94 = load volatile i32*, i32** %t.reg2mem
  %186 = load i32, i32* %t.reload94, align 4, !dbg !76
  %187 = sub i32 0, %186
  %188 = add i32 %185, %187
  %_34 = sub i32 %185, %186
  %gen35 = mul i32 %188, %186
  %189 = add i32 %185, 732150122
  %190 = sub i32 %189, %186
  %191 = sub i32 %190, 732150122
  %sub14alteredBB = sub nsw i32 %185, %186, !dbg !77
  call void @stooge_sort(i32* %183, i32 %184, i32 %191), !dbg !78
  %arr.addr.reload59 = load volatile i32**, i32*** %arr.addr.reg2mem
  %192 = load i32*, i32** %arr.addr.reload59, align 8, !dbg !79
  %l.addr.reload69 = load volatile i32*, i32** %l.addr.reg2mem
  %193 = load i32, i32* %l.addr.reload69, align 4, !dbg !80
  %t.reload93 = load volatile i32*, i32** %t.reg2mem
  %194 = load i32, i32* %t.reload93, align 4, !dbg !81
  %195 = sub i32 0, -1209120723
  %196 = sub i32 %195, %193
  %197 = add i32 %196, -1209120723
  %_36 = sub i32 0, %193
  %198 = sub i32 0, %197
  %199 = sub i32 0, %194
  %200 = add i32 %198, %199
  %201 = sub i32 0, %200
  %gen37 = add i32 %197, %194
  %202 = sub i32 0, %194
  %203 = add i32 %193, %202
  %_38 = sub i32 %193, %194
  %gen39 = mul i32 %203, %194
  %204 = sub i32 0, %194
  %205 = add i32 %193, %204
  %_40 = sub i32 %193, %194
  %gen41 = mul i32 %205, %194
  %206 = sub i32 %193, 1248609722
  %207 = sub i32 %206, %194
  %208 = add i32 %207, 1248609722
  %_42 = sub i32 %193, %194
  %gen43 = mul i32 %208, %194
  %_44 = shl i32 %193, %194
  %_45 = shl i32 %193, %194
  %209 = sub i32 %193, 1488057208
  %210 = add i32 %209, %194
  %211 = add i32 %210, 1488057208
  %add15alteredBB = add nsw i32 %193, %194, !dbg !82
  %h.addr.reload81 = load volatile i32*, i32** %h.addr.reg2mem
  %212 = load i32, i32* %h.addr.reload81, align 4, !dbg !83
  call void @stooge_sort(i32* %192, i32 %211, i32 %212), !dbg !84
  %arr.addr.reload = load volatile i32**, i32*** %arr.addr.reg2mem
  %213 = load i32*, i32** %arr.addr.reload, align 8, !dbg !85
  %l.addr.reload = load volatile i32*, i32** %l.addr.reg2mem
  %214 = load i32, i32* %l.addr.reload, align 4, !dbg !86
  %h.addr.reload = load volatile i32*, i32** %h.addr.reg2mem
  %215 = load i32, i32* %h.addr.reload, align 4, !dbg !87
  %t.reload = load volatile i32*, i32** %t.reg2mem
  %216 = load i32, i32* %t.reload, align 4, !dbg !88
  %217 = sub i32 0, %215
  %218 = add i32 0, %217
  %_46 = sub i32 0, %215
  %219 = add i32 %218, 1725154511
  %220 = add i32 %219, %216
  %221 = sub i32 %220, 1725154511
  %gen47 = add i32 %218, %216
  %222 = add i32 0, 473043627
  %223 = sub i32 %222, %215
  %224 = sub i32 %223, 473043627
  %_48 = sub i32 0, %215
  %225 = sub i32 %224, -2137567995
  %226 = add i32 %225, %216
  %227 = add i32 %226, -2137567995
  %gen49 = add i32 %224, %216
  %228 = sub i32 0, 1352796177
  %229 = sub i32 %228, %215
  %230 = add i32 %229, 1352796177
  %_50 = sub i32 0, %215
  %231 = sub i32 0, %230
  %232 = sub i32 0, %216
  %233 = add i32 %231, %232
  %234 = sub i32 0, %233
  %gen51 = add i32 %230, %216
  %_52 = shl i32 %215, %216
  %235 = sub i32 0, %216
  %236 = add i32 %215, %235
  %sub16alteredBB = sub nsw i32 %215, %216, !dbg !89
  call void @stooge_sort(i32* %213, i32 %214, i32 %236), !dbg !90
  store i32 460034221, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB22alteredBB, %originalBB18alteredBB, %originalBBalteredBB, %originalBBpart254, %originalBB22, %if.then11, %if.end9, %if.then4, %if.end, %originalBBpart220, %originalBB18, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !100 {
entry:
  %cmp3.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %i.reg2mem = alloca i32*
  %arr.reg2mem = alloca i32**
  %n.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem31 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x.3
  %1 = load i32, i32* @y.4
  %2 = add i32 %0, -1949806570
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -1949806570
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem31
  %switchVar = alloca i32
  store i32 -372988553, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar30 = load i32, i32* %switchVar
  switch i32 %switchVar30, label %switchDefault [
    i32 -372988553, label %first
    i32 716670809, label %originalBB
    i32 -440755731, label %originalBBpart2
    i32 986857088, label %if.then
    i32 311390159, label %if.end
    i32 -1560261707, label %if.then1
    i32 -1439653303, label %if.end2
    i32 541790975, label %originalBB11
    i32 -1948659650, label %originalBBpart213
    i32 391105353, label %for.cond
    i32 -437293039, label %originalBB15
    i32 2043288966, label %originalBBpart217
    i32 -1250932618, label %for.body
    i32 -1096240378, label %for.inc
    i32 536660029, label %for.end
    i32 -321682856, label %originalBB19
    i32 1618964888, label %originalBBpart228
    i32 1015955709, label %return
    i32 -1204182262, label %originalBBalteredBB
    i32 1645389807, label %originalBB11alteredBB
    i32 1011581285, label %originalBB15alteredBB
    i32 -1320908424, label %originalBB19alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload32 = load volatile i1, i1* %.reg2mem31
  %10 = and i1 %.reload, %.reload32
  %11 = xor i1 %.reload, %.reload32
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload32
  %14 = select i1 %12, i32 716670809, i32 -1204182262
  store i32 %14, i32* %switchVar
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
  %arr = alloca i32*, align 8
  store i32** %arr, i32*** %arr.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %retval.reload37 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload37, align 4
  %argc.addr.reload39 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload39, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !106, metadata !DIExpression()), !dbg !107
  %argv.addr.reload40 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload40, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !108, metadata !DIExpression()), !dbg !109
  %argc.addr.reload38 = load volatile i32*, i32** %argc.addr.reg2mem
  %15 = load i32, i32* %argc.addr.reload38, align 4, !dbg !110
  %cmp = icmp sle i32 %15, 1, !dbg !112
  store i1 %cmp, i1* %cmp.reg2mem
  %16 = load i32, i32* @x.3
  %17 = load i32, i32* @y.4
  %18 = add i32 %16, -1725300140
  %19 = sub i32 %18, 1
  %20 = sub i32 %19, -1725300140
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = xor i1 %24, true
  %27 = xor i1 %25, true
  %28 = xor i1 true, true
  %29 = and i1 %26, true
  %30 = and i1 %24, %28
  %31 = and i1 %27, true
  %32 = and i1 %25, %28
  %33 = or i1 %29, %30
  %34 = or i1 %31, %32
  %35 = xor i1 %33, %34
  %36 = or i1 %26, %27
  %37 = xor i1 %36, true
  %38 = or i1 true, %28
  %39 = and i1 %37, %38
  %40 = or i1 %35, %39
  %41 = or i1 %24, %25
  %42 = select i1 %40, i32 -440755731, i32 -1204182262
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %43 = select i1 %cmp.reload, i32 986857088, i32 311390159
  store i32 %43, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload36 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload36, align 4, !dbg !113
  store i32 1015955709, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !115, metadata !DIExpression()), !dbg !116
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %44 = load i32, i32* %argc.addr.reload, align 4, !dbg !117
  %45 = sub i32 %44, -177678420
  %46 = sub i32 %45, 1
  %47 = add i32 %46, -177678420
  %sub = sub nsw i32 %44, 1, !dbg !118
  %n.reload45 = load volatile i32*, i32** %n.reg2mem
  store i32 %47, i32* %n.reload45, align 4, !dbg !116
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !119, metadata !DIExpression()), !dbg !120
  %n.reload44 = load volatile i32*, i32** %n.reg2mem
  %48 = load i32, i32* %n.reload44, align 4, !dbg !121
  %conv = sext i32 %48 to i64, !dbg !122
  %mul = mul i64 %conv, 4, !dbg !123
  %call = call i8* @malloc(i64 %mul), !dbg !124
  %49 = bitcast i8* %call to i32*, !dbg !125
  %arr.reload53 = load volatile i32**, i32*** %arr.reg2mem
  store i32* %49, i32** %arr.reload53, align 8, !dbg !120
  %arr.reload52 = load volatile i32**, i32*** %arr.reg2mem
  %50 = load i32*, i32** %arr.reload52, align 8, !dbg !126
  %tobool = icmp ne i32* %50, null, !dbg !126
  %51 = select i1 %tobool, i32 -1439653303, i32 -1560261707
  store i32 %51, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %retval.reload35 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload35, align 4, !dbg !128
  store i32 1015955709, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !129, metadata !DIExpression()), !dbg !131
  %52 = load i32, i32* @x.3
  %53 = load i32, i32* @y.4
  %54 = sub i32 0, 1
  %55 = add i32 %52, %54
  %56 = sub i32 %52, 1
  %57 = mul i32 %52, %55
  %58 = urem i32 %57, 2
  %59 = icmp eq i32 %58, 0
  %60 = icmp slt i32 %53, 10
  %61 = and i1 %59, %60
  %62 = xor i1 %59, %60
  %63 = or i1 %61, %62
  %64 = or i1 %59, %60
  %65 = select i1 %63, i32 541790975, i32 1645389807
  store i32 %65, i32* %switchVar
  br label %loopEnd

originalBB11:                                     ; preds = %loopEntry
  %i.reload60 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload60, align 4, !dbg !131
  %66 = load i32, i32* @x.3
  %67 = load i32, i32* @y.4
  %68 = sub i32 0, 1
  %69 = add i32 %66, %68
  %70 = sub i32 %66, 1
  %71 = mul i32 %66, %69
  %72 = urem i32 %71, 2
  %73 = icmp eq i32 %72, 0
  %74 = icmp slt i32 %67, 10
  %75 = and i1 %73, %74
  %76 = xor i1 %73, %74
  %77 = or i1 %75, %76
  %78 = or i1 %73, %74
  %79 = select i1 %77, i32 -1948659650, i32 1645389807
  store i32 %79, i32* %switchVar
  br label %loopEnd

originalBBpart213:                                ; preds = %loopEntry
  store i32 391105353, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %80 = load i32, i32* @x.3
  %81 = load i32, i32* @y.4
  %82 = add i32 %80, 464413292
  %83 = sub i32 %82, 1
  %84 = sub i32 %83, 464413292
  %85 = sub i32 %80, 1
  %86 = mul i32 %80, %84
  %87 = urem i32 %86, 2
  %88 = icmp eq i32 %87, 0
  %89 = icmp slt i32 %81, 10
  %90 = and i1 %88, %89
  %91 = xor i1 %88, %89
  %92 = or i1 %90, %91
  %93 = or i1 %88, %89
  %94 = select i1 %92, i32 -437293039, i32 1011581285
  store i32 %94, i32* %switchVar
  br label %loopEnd

originalBB15:                                     ; preds = %loopEntry
  %i.reload59 = load volatile i32*, i32** %i.reg2mem
  %95 = load i32, i32* %i.reload59, align 4, !dbg !132
  %n.reload43 = load volatile i32*, i32** %n.reg2mem
  %96 = load i32, i32* %n.reload43, align 4, !dbg !134
  %cmp3 = icmp slt i32 %95, %96, !dbg !135
  store i1 %cmp3, i1* %cmp3.reg2mem
  %97 = load i32, i32* @x.3
  %98 = load i32, i32* @y.4
  %99 = add i32 %97, -1373566299
  %100 = sub i32 %99, 1
  %101 = sub i32 %100, -1373566299
  %102 = sub i32 %97, 1
  %103 = mul i32 %97, %101
  %104 = urem i32 %103, 2
  %105 = icmp eq i32 %104, 0
  %106 = icmp slt i32 %98, 10
  %107 = and i1 %105, %106
  %108 = xor i1 %105, %106
  %109 = or i1 %107, %108
  %110 = or i1 %105, %106
  %111 = select i1 %109, i32 2043288966, i32 1011581285
  store i32 %111, i32* %switchVar
  br label %loopEnd

originalBBpart217:                                ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %112 = select i1 %cmp3.reload, i32 -1250932618, i32 536660029
  store i32 %112, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %113 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !136
  %i.reload58 = load volatile i32*, i32** %i.reg2mem
  %114 = load i32, i32* %i.reload58, align 4, !dbg !138
  %115 = sub i32 0, %114
  %116 = sub i32 0, 1
  %117 = add i32 %115, %116
  %118 = sub i32 0, %117
  %add = add nsw i32 %114, 1, !dbg !139
  %idxprom = sext i32 %118 to i64, !dbg !136
  %arrayidx = getelementptr inbounds i8*, i8** %113, i64 %idxprom, !dbg !136
  %119 = load i8*, i8** %arrayidx, align 8, !dbg !136
  %call5 = call i32 @atoi(i8* %119), !dbg !140
  %arr.reload51 = load volatile i32**, i32*** %arr.reg2mem
  %120 = load i32*, i32** %arr.reload51, align 8, !dbg !141
  %i.reload57 = load volatile i32*, i32** %i.reg2mem
  %121 = load i32, i32* %i.reload57, align 4, !dbg !142
  %idxprom6 = sext i32 %121 to i64, !dbg !141
  %arrayidx7 = getelementptr inbounds i32, i32* %120, i64 %idxprom6, !dbg !141
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !143
  store i32 -1096240378, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload56 = load volatile i32*, i32** %i.reg2mem
  %122 = load i32, i32* %i.reload56, align 4, !dbg !144
  %123 = sub i32 0, %122
  %124 = sub i32 0, 1
  %125 = add i32 %123, %124
  %126 = sub i32 0, %125
  %inc = add nsw i32 %122, 1, !dbg !144
  %i.reload55 = load volatile i32*, i32** %i.reg2mem
  store i32 %126, i32* %i.reload55, align 4, !dbg !144
  store i32 391105353, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %127 = load i32, i32* @x.3
  %128 = load i32, i32* @y.4
  %129 = sub i32 %127, -1125232963
  %130 = sub i32 %129, 1
  %131 = add i32 %130, -1125232963
  %132 = sub i32 %127, 1
  %133 = mul i32 %127, %131
  %134 = urem i32 %133, 2
  %135 = icmp eq i32 %134, 0
  %136 = icmp slt i32 %128, 10
  %137 = xor i1 %135, true
  %138 = xor i1 %136, true
  %139 = xor i1 false, true
  %140 = and i1 %137, false
  %141 = and i1 %135, %139
  %142 = and i1 %138, false
  %143 = and i1 %136, %139
  %144 = or i1 %140, %141
  %145 = or i1 %142, %143
  %146 = xor i1 %144, %145
  %147 = or i1 %137, %138
  %148 = xor i1 %147, true
  %149 = or i1 false, %139
  %150 = and i1 %148, %149
  %151 = or i1 %146, %150
  %152 = or i1 %135, %136
  %153 = select i1 %151, i32 -321682856, i32 -1320908424
  store i32 %153, i32* %switchVar
  br label %loopEnd

originalBB19:                                     ; preds = %loopEntry
  %arr.reload50 = load volatile i32**, i32*** %arr.reg2mem
  %154 = load i32*, i32** %arr.reload50, align 8, !dbg !145
  %n.reload42 = load volatile i32*, i32** %n.reg2mem
  %155 = load i32, i32* %n.reload42, align 4, !dbg !146
  %156 = sub i32 %155, 924807445
  %157 = sub i32 %156, 1
  %158 = add i32 %157, 924807445
  %sub8 = sub nsw i32 %155, 1, !dbg !147
  call void @stooge_sort(i32* %154, i32 0, i32 %158), !dbg !148
  %arr.reload49 = load volatile i32**, i32*** %arr.reg2mem
  %159 = load i32*, i32** %arr.reload49, align 8, !dbg !149
  %arrayidx9 = getelementptr inbounds i32, i32* %159, i64 0, !dbg !149
  %160 = load i32, i32* %arrayidx9, align 4, !dbg !149
  store i32 %160, i32* @result, align 4, !dbg !150
  %arr.reload48 = load volatile i32**, i32*** %arr.reg2mem
  %161 = load i32*, i32** %arr.reload48, align 8, !dbg !151
  %162 = bitcast i32* %161 to i8*, !dbg !151
  call void @free(i8* %162), !dbg !152
  %call10 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !153
  %retval.reload34 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload34, align 4, !dbg !154
  %163 = load i32, i32* @x.3
  %164 = load i32, i32* @y.4
  %165 = sub i32 %163, -1255186832
  %166 = sub i32 %165, 1
  %167 = add i32 %166, -1255186832
  %168 = sub i32 %163, 1
  %169 = mul i32 %163, %167
  %170 = urem i32 %169, 2
  %171 = icmp eq i32 %170, 0
  %172 = icmp slt i32 %164, 10
  %173 = and i1 %171, %172
  %174 = xor i1 %171, %172
  %175 = or i1 %173, %174
  %176 = or i1 %171, %172
  %177 = select i1 %175, i32 1618964888, i32 -1320908424
  store i32 %177, i32* %switchVar
  br label %loopEnd

originalBBpart228:                                ; preds = %loopEntry
  store i32 1015955709, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload33 = load volatile i32*, i32** %retval.reg2mem
  %178 = load i32, i32* %retval.reload33, align 4, !dbg !155
  ret i32 %178, !dbg !155

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %arralteredBB = alloca i32*, align 8
  %ialteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !156, metadata !DIExpression()), !dbg !107
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !162, metadata !DIExpression()), !dbg !109
  %179 = load i32, i32* %argc.addralteredBB, align 4, !dbg !110
  %cmpalteredBB = icmp sle i32 %179, 1, !dbg !112
  store i32 716670809, i32* %switchVar
  br label %loopEnd

originalBB11alteredBB:                            ; preds = %loopEntry
  %i.reload54 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload54, align 4, !dbg !131
  store i32 541790975, i32* %switchVar
  br label %loopEnd

originalBB15alteredBB:                            ; preds = %loopEntry
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %180 = load i32, i32* %i.reload, align 4, !dbg !132
  %n.reload41 = load volatile i32*, i32** %n.reg2mem
  %181 = load i32, i32* %n.reload41, align 4, !dbg !134
  %cmp3alteredBB = icmp slt i32 %180, %181, !dbg !135
  store i32 -437293039, i32* %switchVar
  br label %loopEnd

originalBB19alteredBB:                            ; preds = %loopEntry
  %arr.reload47 = load volatile i32**, i32*** %arr.reg2mem
  %182 = load i32*, i32** %arr.reload47, align 8, !dbg !145
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %183 = load i32, i32* %n.reload, align 4, !dbg !146
  %184 = sub i32 0, 1
  %185 = add i32 %183, %184
  %_ = sub i32 %183, 1
  %gen = mul i32 %185, 1
  %186 = sub i32 0, 1
  %187 = add i32 %183, %186
  %_20 = sub i32 %183, 1
  %gen21 = mul i32 %187, 1
  %_22 = shl i32 %183, 1
  %188 = sub i32 %183, -1828212808
  %189 = sub i32 %188, 1
  %190 = add i32 %189, -1828212808
  %_23 = sub i32 %183, 1
  %gen24 = mul i32 %190, 1
  %_25 = shl i32 %183, 1
  %_26 = shl i32 %183, 1
  %191 = add i32 %183, -1407750056
  %192 = sub i32 %191, 1
  %193 = sub i32 %192, -1407750056
  %sub8alteredBB = sub nsw i32 %183, 1, !dbg !147
  call void @stooge_sort(i32* %182, i32 0, i32 %193), !dbg !148
  %arr.reload46 = load volatile i32**, i32*** %arr.reg2mem
  %194 = load i32*, i32** %arr.reload46, align 8, !dbg !149
  %arrayidx9alteredBB = getelementptr inbounds i32, i32* %194, i64 0, !dbg !149
  %195 = load i32, i32* %arrayidx9alteredBB, align 4, !dbg !149
  store i32 %195, i32* @result, align 4, !dbg !150
  %arr.reload = load volatile i32**, i32*** %arr.reg2mem
  %196 = load i32*, i32** %arr.reload, align 8, !dbg !151
  %197 = bitcast i32* %196 to i8*, !dbg !151
  call void @free(i8* %197), !dbg !152
  %call10alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !153
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload, align 4, !dbg !154
  store i32 -321682856, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB19alteredBB, %originalBB15alteredBB, %originalBB11alteredBB, %originalBBalteredBB, %originalBBpart228, %originalBB19, %for.end, %for.inc, %for.body, %originalBBpart217, %originalBB15, %for.cond, %originalBBpart213, %originalBB11, %if.end2, %if.then1, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
  br label %loopEntry
}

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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/stooge_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/stooge_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 24, type: !16, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !6, !6}
!18 = !DILocalVariable(name: "a", arg: 1, scope: !15, file: !10, line: 24, type: !6)
!19 = !DILocation(line: 24, column: 16, scope: !15)
!20 = !DILocalVariable(name: "b", arg: 2, scope: !15, file: !10, line: 24, type: !6)
!21 = !DILocation(line: 24, column: 24, scope: !15)
!22 = !DILocalVariable(name: "t", scope: !15, file: !10, line: 25, type: !7)
!23 = !DILocation(line: 25, column: 9, scope: !15)
!24 = !DILocation(line: 25, column: 14, scope: !15)
!25 = !DILocation(line: 25, column: 13, scope: !15)
!26 = !DILocation(line: 26, column: 11, scope: !15)
!27 = !DILocation(line: 26, column: 10, scope: !15)
!28 = !DILocation(line: 26, column: 6, scope: !15)
!29 = !DILocation(line: 26, column: 8, scope: !15)
!30 = !DILocation(line: 27, column: 10, scope: !15)
!31 = !DILocation(line: 27, column: 6, scope: !15)
!32 = !DILocation(line: 27, column: 8, scope: !15)
!33 = !DILocation(line: 28, column: 1, scope: !15)
!34 = distinct !DISubprogram(name: "stooge_sort", scope: !10, file: !10, line: 30, type: !35, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!35 = !DISubroutineType(types: !36)
!36 = !{null, !6, !7, !7}
!37 = !DILocalVariable(name: "arr", arg: 1, scope: !34, file: !10, line: 30, type: !6)
!38 = !DILocation(line: 30, column: 23, scope: !34)
!39 = !DILocalVariable(name: "l", arg: 2, scope: !34, file: !10, line: 30, type: !7)
!40 = !DILocation(line: 30, column: 32, scope: !34)
!41 = !DILocalVariable(name: "h", arg: 3, scope: !34, file: !10, line: 30, type: !7)
!42 = !DILocation(line: 30, column: 39, scope: !34)
!43 = !DILocation(line: 31, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !34, file: !10, line: 31, column: 9)
!45 = !DILocation(line: 31, column: 14, scope: !44)
!46 = !DILocation(line: 31, column: 11, scope: !44)
!47 = !DILocation(line: 33, column: 9, scope: !48)
!48 = distinct !DILexicalBlock(scope: !34, file: !10, line: 33, column: 9)
!49 = !DILocation(line: 33, column: 13, scope: !48)
!50 = !DILocation(line: 33, column: 18, scope: !48)
!51 = !DILocation(line: 33, column: 22, scope: !48)
!52 = !DILocation(line: 33, column: 16, scope: !48)
!53 = !DILocation(line: 34, column: 15, scope: !54)
!54 = distinct !DILexicalBlock(scope: !48, file: !10, line: 33, column: 26)
!55 = !DILocation(line: 34, column: 19, scope: !54)
!56 = !DILocation(line: 34, column: 24, scope: !54)
!57 = !DILocation(line: 34, column: 28, scope: !54)
!58 = !DILocation(line: 34, column: 9, scope: !54)
!59 = !DILocation(line: 37, column: 9, scope: !60)
!60 = distinct !DILexicalBlock(scope: !34, file: !10, line: 37, column: 9)
!61 = !DILocation(line: 37, column: 13, scope: !60)
!62 = !DILocation(line: 37, column: 11, scope: !60)
!63 = !DILocation(line: 37, column: 15, scope: !60)
!64 = !DILocation(line: 37, column: 19, scope: !60)
!65 = !DILocalVariable(name: "t", scope: !66, file: !10, line: 38, type: !7)
!66 = distinct !DILexicalBlock(scope: !60, file: !10, line: 37, column: 24)
!67 = !DILocation(line: 38, column: 13, scope: !66)
!68 = !DILocation(line: 38, column: 18, scope: !66)
!69 = !DILocation(line: 38, column: 22, scope: !66)
!70 = !DILocation(line: 38, column: 20, scope: !66)
!71 = !DILocation(line: 38, column: 24, scope: !66)
!72 = !DILocation(line: 38, column: 29, scope: !66)
!73 = !DILocation(line: 39, column: 21, scope: !66)
!74 = !DILocation(line: 39, column: 26, scope: !66)
!75 = !DILocation(line: 39, column: 29, scope: !66)
!76 = !DILocation(line: 39, column: 33, scope: !66)
!77 = !DILocation(line: 39, column: 31, scope: !66)
!78 = !DILocation(line: 39, column: 9, scope: !66)
!79 = !DILocation(line: 40, column: 21, scope: !66)
!80 = !DILocation(line: 40, column: 26, scope: !66)
!81 = !DILocation(line: 40, column: 30, scope: !66)
!82 = !DILocation(line: 40, column: 28, scope: !66)
!83 = !DILocation(line: 40, column: 33, scope: !66)
!84 = !DILocation(line: 40, column: 9, scope: !66)
!85 = !DILocation(line: 41, column: 21, scope: !66)
!86 = !DILocation(line: 41, column: 26, scope: !66)
!87 = !DILocation(line: 41, column: 29, scope: !66)
!88 = !DILocation(line: 41, column: 33, scope: !66)
!89 = !DILocation(line: 41, column: 31, scope: !66)
!90 = !DILocation(line: 41, column: 9, scope: !66)
!91 = !DILocation(line: 43, column: 1, scope: !34)
!92 = !DILocalVariable(name: "arr", arg: 1, scope: !93, file: !10, line: 30, type: !6)
!93 = distinct !DISubprogram(name: "stooge_sort", scope: !10, file: !10, line: 30, type: !35, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !94, retainedNodes: !4)
!94 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !95, splitDebugInlining: false, nameTableKind: None)
!95 = !{!96}
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(name: "result", scope: !94, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)
!98 = !DILocalVariable(name: "l", arg: 2, scope: !93, file: !10, line: 30, type: !7)
!99 = !DILocalVariable(name: "h", arg: 3, scope: !93, file: !10, line: 30, type: !7)
!100 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 45, type: !101, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!101 = !DISubroutineType(types: !102)
!102 = !{!7, !7, !103}
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 64)
!104 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 64)
!105 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!106 = !DILocalVariable(name: "argc", arg: 1, scope: !100, file: !10, line: 45, type: !7)
!107 = !DILocation(line: 45, column: 14, scope: !100)
!108 = !DILocalVariable(name: "argv", arg: 2, scope: !100, file: !10, line: 45, type: !103)
!109 = !DILocation(line: 45, column: 26, scope: !100)
!110 = !DILocation(line: 46, column: 9, scope: !111)
!111 = distinct !DILexicalBlock(scope: !100, file: !10, line: 46, column: 9)
!112 = !DILocation(line: 46, column: 14, scope: !111)
!113 = !DILocation(line: 47, column: 9, scope: !114)
!114 = distinct !DILexicalBlock(scope: !111, file: !10, line: 46, column: 20)
!115 = !DILocalVariable(name: "n", scope: !100, file: !10, line: 50, type: !7)
!116 = !DILocation(line: 50, column: 9, scope: !100)
!117 = !DILocation(line: 50, column: 13, scope: !100)
!118 = !DILocation(line: 50, column: 18, scope: !100)
!119 = !DILocalVariable(name: "arr", scope: !100, file: !10, line: 51, type: !6)
!120 = !DILocation(line: 51, column: 10, scope: !100)
!121 = !DILocation(line: 51, column: 45, scope: !100)
!122 = !DILocation(line: 51, column: 30, scope: !100)
!123 = !DILocation(line: 51, column: 47, scope: !100)
!124 = !DILocation(line: 51, column: 23, scope: !100)
!125 = !DILocation(line: 51, column: 16, scope: !100)
!126 = !DILocation(line: 52, column: 10, scope: !127)
!127 = distinct !DILexicalBlock(scope: !100, file: !10, line: 52, column: 9)
!128 = !DILocation(line: 52, column: 15, scope: !127)
!129 = !DILocalVariable(name: "i", scope: !130, file: !10, line: 54, type: !7)
!130 = distinct !DILexicalBlock(scope: !100, file: !10, line: 54, column: 5)
!131 = !DILocation(line: 54, column: 14, scope: !130)
!132 = !DILocation(line: 54, column: 21, scope: !133)
!133 = distinct !DILexicalBlock(scope: !130, file: !10, line: 54, column: 5)
!134 = !DILocation(line: 54, column: 25, scope: !133)
!135 = !DILocation(line: 54, column: 23, scope: !133)
!136 = !DILocation(line: 55, column: 23, scope: !137)
!137 = distinct !DILexicalBlock(scope: !133, file: !10, line: 54, column: 33)
!138 = !DILocation(line: 55, column: 28, scope: !137)
!139 = !DILocation(line: 55, column: 30, scope: !137)
!140 = !DILocation(line: 55, column: 18, scope: !137)
!141 = !DILocation(line: 55, column: 9, scope: !137)
!142 = !DILocation(line: 55, column: 13, scope: !137)
!143 = !DILocation(line: 55, column: 16, scope: !137)
!144 = !DILocation(line: 54, column: 28, scope: !133)
!145 = !DILocation(line: 58, column: 17, scope: !100)
!146 = !DILocation(line: 58, column: 25, scope: !100)
!147 = !DILocation(line: 58, column: 27, scope: !100)
!148 = !DILocation(line: 58, column: 5, scope: !100)
!149 = !DILocation(line: 60, column: 14, scope: !100)
!150 = !DILocation(line: 60, column: 12, scope: !100)
!151 = !DILocation(line: 62, column: 10, scope: !100)
!152 = !DILocation(line: 62, column: 5, scope: !100)
!153 = !DILocation(line: 64, column: 5, scope: !100)
!154 = !DILocation(line: 65, column: 5, scope: !100)
!155 = !DILocation(line: 66, column: 1, scope: !100)
!156 = !DILocalVariable(name: "argc", arg: 1, scope: !157, file: !10, line: 45, type: !7)
!157 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 45, type: !101, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !158, retainedNodes: !4)
!158 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !159, splitDebugInlining: false, nameTableKind: None)
!159 = !{!160}
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(name: "result", scope: !158, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)
!162 = !DILocalVariable(name: "argv", arg: 2, scope: !157, file: !10, line: 45, type: !103)

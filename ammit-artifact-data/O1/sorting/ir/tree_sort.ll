; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/tree_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/tree_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Node = type { i32, %struct.Node*, %struct.Node* }

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !31 {
entry:
  %idx = alloca i32, align 4
  call void @llvm.dbg.value(metadata i32 %argc, metadata !37, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i8** %argv, metadata !38, metadata !DIExpression()), !dbg !48
  %cmp = icmp slt i32 %argc, 2, !dbg !49
  br i1 %cmp, label %return, label %if.end, !dbg !51

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !52
  call void @llvm.dbg.value(metadata i32 %sub, metadata !39, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata %struct.Node* null, metadata !40, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i32 0, metadata !41, metadata !DIExpression()), !dbg !53
  %0 = add i32 %argc, -1, !dbg !54
  %wide.trip.count = zext i32 %0 to i64, !dbg !55
  br label %for.cond, !dbg !54

for.cond:                                         ; preds = %for.body, %if.end
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body ], [ 0, %if.end ], !dbg !53
  %root.0 = phi %struct.Node* [ %call2, %for.body ], [ null, %if.end ], !dbg !48
  %retval.0 = phi i32 [ %.retval.0, %for.body ], [ 0, %if.end ]
  call void @llvm.dbg.value(metadata %struct.Node* %root.0, metadata !40, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !41, metadata !DIExpression()), !dbg !53
  %exitcond = icmp eq i64 %indvars.iv, %wide.trip.count, !dbg !55
  br i1 %exitcond, label %cleanup5, label %for.body, !dbg !56

for.body:                                         ; preds = %for.cond
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !57
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !58
  %1 = load i8*, i8** %arrayidx, align 8, !dbg !58, !tbaa !59
  %call = call i32 @atoi(i8* %1), !dbg !63
  call void @llvm.dbg.value(metadata i32 %call, metadata !43, metadata !DIExpression()), !dbg !64
  %call2 = call fastcc %struct.Node* @bst_insert(%struct.Node* %root.0, i32 %call), !dbg !65
  call void @llvm.dbg.value(metadata %struct.Node* %call2, metadata !40, metadata !DIExpression()), !dbg !48
  %tobool = icmp eq %struct.Node* %call2, null, !dbg !66
  %.retval.0 = select i1 %tobool, i32 1, i32 %retval.0, !dbg !68
  br i1 %tobool, label %cleanup5, label %for.cond, !llvm.loop !69

cleanup5:                                         ; preds = %for.cond, %for.body
  %cleanup.dest.slot.1 = phi i1 [ false, %for.body ], [ true, %for.cond ]
  %root.1 = phi %struct.Node* [ %call2, %for.body ], [ %root.0, %for.cond ], !dbg !48
  %retval.2 = phi i32 [ %.retval.0, %for.body ], [ %retval.0, %for.cond ]
  call void @llvm.dbg.value(metadata %struct.Node* %root.1, metadata !40, metadata !DIExpression()), !dbg !48
  br i1 %cleanup.dest.slot.1, label %for.end, label %return

for.end:                                          ; preds = %cleanup5
  %conv = sext i32 %sub to i64, !dbg !71
  %mul = shl nsw i64 %conv, 2, !dbg !72
  %call7 = call i8* @malloc(i64 %mul), !dbg !73
  %2 = bitcast i8* %call7 to i32*, !dbg !74
  call void @llvm.dbg.value(metadata i32* %2, metadata !46, metadata !DIExpression()), !dbg !48
  %tobool8 = icmp eq i8* %call7, null, !dbg !75
  br i1 %tobool8, label %if.then9, label %if.end10, !dbg !77

if.then9:                                         ; preds = %for.end
  call fastcc void @bst_free(%struct.Node* %root.1), !dbg !78
  br label %return, !dbg !80

if.end10:                                         ; preds = %for.end
  %3 = bitcast i32* %idx to i8*, !dbg !81
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %3) #8, !dbg !81
  call void @llvm.dbg.value(metadata i32 0, metadata !47, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %idx, align 4, !dbg !82, !tbaa !83
  call void @llvm.dbg.value(metadata i32* %idx, metadata !47, metadata !DIExpression(DW_OP_deref)), !dbg !48
  call fastcc void @bst_inorder(%struct.Node* %root.1, i32* nonnull %2, i32* nonnull %idx), !dbg !85
  %cmp11 = icmp sgt i32 %argc, 1, !dbg !86
  br i1 %cmp11, label %if.then13, label %if.end15, !dbg !88

if.then13:                                        ; preds = %if.end10
  %4 = load i32, i32* %2, align 4, !dbg !89, !tbaa !83
  store i32 %4, i32* @result, align 4, !dbg !90, !tbaa !83
  br label %if.end15, !dbg !91

if.end15:                                         ; preds = %if.then13, %if.end10
  call fastcc void @bst_free(%struct.Node* %root.1), !dbg !92
  call void @free(i8* %call7), !dbg !93
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !94
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %3) #8, !dbg !95
  br label %return

return:                                           ; preds = %cleanup5, %if.end15, %if.then9, %entry
  %retval.5 = phi i32 [ 1, %entry ], [ %retval.2, %cleanup5 ], [ 0, %if.end15 ], [ 1, %if.then9 ], !dbg !48
  ret i32 %retval.5, !dbg !95
}

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #1

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define internal fastcc %struct.Node* @bst_insert(%struct.Node* %root, i32 %key) unnamed_addr #3 !dbg !96 {
entry:
  call void @llvm.dbg.value(metadata %struct.Node* %root, metadata !100, metadata !DIExpression()), !dbg !105
  call void @llvm.dbg.value(metadata i32 %key, metadata !101, metadata !DIExpression()), !dbg !105
  %tobool = icmp eq %struct.Node* %root, null, !dbg !106
  br i1 %tobool, label %if.then, label %if.end4, !dbg !107

if.then:                                          ; preds = %entry
  %call = call dereferenceable_or_null(24) i8* @malloc(i64 24), !dbg !108
  call void @llvm.dbg.value(metadata i8* %call, metadata !102, metadata !DIExpression()), !dbg !109
  %tobool1 = icmp eq i8* %call, null, !dbg !110
  br i1 %tobool1, label %return, label %if.end, !dbg !112

if.end:                                           ; preds = %if.then
  %0 = bitcast i8* %call to %struct.Node*, !dbg !113
  call void @llvm.dbg.value(metadata %struct.Node* %0, metadata !102, metadata !DIExpression()), !dbg !109
  %key3 = bitcast i8* %call to i32*, !dbg !114
  store i32 %key, i32* %key3, align 8, !dbg !115, !tbaa !116
  %left = getelementptr inbounds i8, i8* %call, i64 8, !dbg !118
  call void @llvm.memset.p0i8.i64(i8* nonnull align 8 dereferenceable(16) %left, i8 0, i64 16, i1 false), !dbg !119
  br label %return, !dbg !120

if.end4:                                          ; preds = %entry
  %key5 = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 0, !dbg !121
  %1 = load i32, i32* %key5, align 8, !dbg !121, !tbaa !116
  %cmp = icmp sgt i32 %1, %key, !dbg !123
  br i1 %cmp, label %if.then6, label %if.else, !dbg !124

if.then6:                                         ; preds = %if.end4
  %left7 = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 1, !dbg !125
  %2 = load %struct.Node*, %struct.Node** %left7, align 8, !dbg !125, !tbaa !126
  %call8 = call fastcc %struct.Node* @bst_insert(%struct.Node* %2, i32 %key), !dbg !127
  store %struct.Node* %call8, %struct.Node** %left7, align 8, !dbg !128, !tbaa !126
  br label %return, !dbg !129

if.else:                                          ; preds = %if.end4
  %right10 = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 2, !dbg !130
  %3 = load %struct.Node*, %struct.Node** %right10, align 8, !dbg !130, !tbaa !131
  %call11 = call fastcc %struct.Node* @bst_insert(%struct.Node* %3, i32 %key), !dbg !132
  store %struct.Node* %call11, %struct.Node** %right10, align 8, !dbg !133, !tbaa !131
  br label %return

return:                                           ; preds = %if.then6, %if.else, %if.end, %if.then
  %retval.1 = phi %struct.Node* [ %0, %if.end ], [ null, %if.then ], [ %root, %if.else ], [ %root, %if.then6 ], !dbg !105
  ret %struct.Node* %retval.1, !dbg !134
}

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #1

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #4

; Function Attrs: nounwind uwtable
define internal fastcc void @bst_free(%struct.Node* %root) unnamed_addr #0 !dbg !135 {
entry:
  call void @llvm.dbg.value(metadata %struct.Node* %root, metadata !139, metadata !DIExpression()), !dbg !140
  %tobool = icmp eq %struct.Node* %root, null, !dbg !141
  br i1 %tobool, label %return, label %if.end, !dbg !143

if.end:                                           ; preds = %entry
  %left = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 1, !dbg !144
  %0 = load %struct.Node*, %struct.Node** %left, align 8, !dbg !144, !tbaa !126
  call fastcc void @bst_free(%struct.Node* %0), !dbg !145
  %right = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 2, !dbg !146
  %1 = load %struct.Node*, %struct.Node** %right, align 8, !dbg !146, !tbaa !131
  call fastcc void @bst_free(%struct.Node* %1), !dbg !147
  %2 = bitcast %struct.Node* %root to i8*, !dbg !148
  call void @free(i8* %2), !dbg !149
  br label %return, !dbg !150

return:                                           ; preds = %entry, %if.end
  ret void, !dbg !150
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc void @bst_inorder(%struct.Node* readonly %root, i32* %arr, i32* %idx) unnamed_addr #3 !dbg !151 {
entry:
  call void @llvm.dbg.value(metadata %struct.Node* %root, metadata !155, metadata !DIExpression()), !dbg !158
  call void @llvm.dbg.value(metadata i32* %arr, metadata !156, metadata !DIExpression()), !dbg !158
  call void @llvm.dbg.value(metadata i32* %idx, metadata !157, metadata !DIExpression()), !dbg !158
  %tobool = icmp eq %struct.Node* %root, null, !dbg !159
  br i1 %tobool, label %return, label %if.end, !dbg !161

if.end:                                           ; preds = %entry
  %left = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 1, !dbg !162
  %0 = load %struct.Node*, %struct.Node** %left, align 8, !dbg !162, !tbaa !126
  call fastcc void @bst_inorder(%struct.Node* %0, i32* %arr, i32* %idx), !dbg !163
  %key = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 0, !dbg !164
  %1 = load i32, i32* %key, align 8, !dbg !164, !tbaa !116
  %2 = load i32, i32* %idx, align 4, !dbg !165, !tbaa !83
  %inc = add nsw i32 %2, 1, !dbg !165
  store i32 %inc, i32* %idx, align 4, !dbg !165, !tbaa !83
  %idxprom = sext i32 %2 to i64, !dbg !166
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !166
  store i32 %1, i32* %arrayidx, align 4, !dbg !167, !tbaa !83
  %right = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 2, !dbg !168
  %3 = load %struct.Node*, %struct.Node** %right, align 8, !dbg !168, !tbaa !131
  call fastcc void @bst_inorder(%struct.Node* %3, i32* %arr, i32* nonnull %idx), !dbg !169
  br label %return, !dbg !170

return:                                           ; preds = %entry, %if.end
  ret void, !dbg !170
}

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #6

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #7

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #1

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { argmemonly nounwind willreturn }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind readnone speculatable willreturn }
attributes #7 = { nofree nounwind }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!27, !28, !29}
!llvm.ident = !{!30}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 15, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !26, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/tree_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !14, !15, !16, !20}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 18, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/tree_sort.c", directory: "/CC-Artifact")
!8 = !DISubroutineType(types: !9)
!9 = !{!10, !11}
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!13 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!15 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!16 = !DISubprogram(name: "free", scope: !7, file: !7, line: 20, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Node", file: !7, line: 23, size: 192, elements: !22)
!22 = !{!23, !24, !25}
!23 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !21, file: !7, line: 24, baseType: !10, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !21, file: !7, line: 25, baseType: !20, size: 64, offset: 64)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !21, file: !7, line: 26, baseType: !20, size: 64, offset: 128)
!26 = !{!0}
!27 = !{i32 7, !"Dwarf Version", i32 4}
!28 = !{i32 2, !"Debug Info Version", i32 3}
!29 = !{i32 1, !"wchar_size", i32 4}
!30 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!31 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 65, type: !32, scopeLine: 66, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !36)
!32 = !DISubroutineType(types: !33)
!33 = !{!10, !10, !34}
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!36 = !{!37, !38, !39, !40, !41, !43, !46, !47}
!37 = !DILocalVariable(name: "argc", arg: 1, scope: !31, file: !7, line: 65, type: !10)
!38 = !DILocalVariable(name: "argv", arg: 2, scope: !31, file: !7, line: 65, type: !34)
!39 = !DILocalVariable(name: "n", scope: !31, file: !7, line: 71, type: !10)
!40 = !DILocalVariable(name: "root", scope: !31, file: !7, line: 74, type: !20)
!41 = !DILocalVariable(name: "i", scope: !42, file: !7, line: 75, type: !10)
!42 = distinct !DILexicalBlock(scope: !31, file: !7, line: 75, column: 5)
!43 = !DILocalVariable(name: "value", scope: !44, file: !7, line: 76, type: !10)
!44 = distinct !DILexicalBlock(scope: !45, file: !7, line: 75, column: 33)
!45 = distinct !DILexicalBlock(scope: !42, file: !7, line: 75, column: 5)
!46 = !DILocalVariable(name: "sorted", scope: !31, file: !7, line: 82, type: !14)
!47 = !DILocalVariable(name: "idx", scope: !31, file: !7, line: 89, type: !10)
!48 = !DILocation(line: 0, scope: !31)
!49 = !DILocation(line: 67, column: 14, scope: !50)
!50 = distinct !DILexicalBlock(scope: !31, file: !7, line: 67, column: 9)
!51 = !DILocation(line: 67, column: 9, scope: !31)
!52 = !DILocation(line: 71, column: 18, scope: !31)
!53 = !DILocation(line: 0, scope: !42)
!54 = !DILocation(line: 75, column: 10, scope: !42)
!55 = !DILocation(line: 75, column: 23, scope: !45)
!56 = !DILocation(line: 75, column: 5, scope: !42)
!57 = !DILocation(line: 76, column: 33, scope: !44)
!58 = !DILocation(line: 76, column: 26, scope: !44)
!59 = !{!60, !60, i64 0}
!60 = !{!"any pointer", !61, i64 0}
!61 = !{!"omnipotent char", !62, i64 0}
!62 = !{!"Simple C/C++ TBAA"}
!63 = !DILocation(line: 76, column: 21, scope: !44)
!64 = !DILocation(line: 0, scope: !44)
!65 = !DILocation(line: 77, column: 16, scope: !44)
!66 = !DILocation(line: 78, column: 14, scope: !67)
!67 = distinct !DILexicalBlock(scope: !44, file: !7, line: 78, column: 13)
!68 = !DILocation(line: 0, scope: !45)
!69 = distinct !{!69, !56, !70}
!70 = !DILocation(line: 79, column: 5, scope: !42)
!71 = !DILocation(line: 82, column: 33, scope: !31)
!72 = !DILocation(line: 82, column: 50, scope: !31)
!73 = !DILocation(line: 82, column: 26, scope: !31)
!74 = !DILocation(line: 82, column: 19, scope: !31)
!75 = !DILocation(line: 83, column: 10, scope: !76)
!76 = distinct !DILexicalBlock(scope: !31, file: !7, line: 83, column: 9)
!77 = !DILocation(line: 83, column: 9, scope: !31)
!78 = !DILocation(line: 84, column: 9, scope: !79)
!79 = distinct !DILexicalBlock(scope: !76, file: !7, line: 83, column: 18)
!80 = !DILocation(line: 85, column: 9, scope: !79)
!81 = !DILocation(line: 89, column: 5, scope: !31)
!82 = !DILocation(line: 89, column: 9, scope: !31)
!83 = !{!84, !84, i64 0}
!84 = !{!"int", !61, i64 0}
!85 = !DILocation(line: 90, column: 5, scope: !31)
!86 = !DILocation(line: 93, column: 11, scope: !87)
!87 = distinct !DILexicalBlock(scope: !31, file: !7, line: 93, column: 9)
!88 = !DILocation(line: 93, column: 9, scope: !31)
!89 = !DILocation(line: 93, column: 25, scope: !87)
!90 = !DILocation(line: 93, column: 23, scope: !87)
!91 = !DILocation(line: 93, column: 16, scope: !87)
!92 = !DILocation(line: 96, column: 5, scope: !31)
!93 = !DILocation(line: 97, column: 5, scope: !31)
!94 = !DILocation(line: 99, column: 5, scope: !31)
!95 = !DILocation(line: 101, column: 1, scope: !31)
!96 = distinct !DISubprogram(name: "bst_insert", scope: !7, file: !7, line: 30, type: !97, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !99)
!97 = !DISubroutineType(types: !98)
!98 = !{!20, !20, !10}
!99 = !{!100, !101, !102}
!100 = !DILocalVariable(name: "root", arg: 1, scope: !96, file: !7, line: 30, type: !20)
!101 = !DILocalVariable(name: "key", arg: 2, scope: !96, file: !7, line: 30, type: !10)
!102 = !DILocalVariable(name: "node", scope: !103, file: !7, line: 33, type: !20)
!103 = distinct !DILexicalBlock(scope: !104, file: !7, line: 32, column: 16)
!104 = distinct !DILexicalBlock(scope: !96, file: !7, line: 32, column: 9)
!105 = !DILocation(line: 0, scope: !96)
!106 = !DILocation(line: 32, column: 10, scope: !104)
!107 = !DILocation(line: 32, column: 9, scope: !96)
!108 = !DILocation(line: 33, column: 44, scope: !103)
!109 = !DILocation(line: 0, scope: !103)
!110 = !DILocation(line: 34, column: 14, scope: !111)
!111 = distinct !DILexicalBlock(scope: !103, file: !7, line: 34, column: 13)
!112 = !DILocation(line: 34, column: 13, scope: !103)
!113 = !DILocation(line: 33, column: 29, scope: !103)
!114 = !DILocation(line: 35, column: 15, scope: !103)
!115 = !DILocation(line: 35, column: 19, scope: !103)
!116 = !{!117, !84, i64 0}
!117 = !{!"Node", !84, i64 0, !60, i64 8, !60, i64 16}
!118 = !DILocation(line: 36, column: 15, scope: !103)
!119 = !DILocation(line: 37, column: 21, scope: !103)
!120 = !DILocation(line: 38, column: 9, scope: !103)
!121 = !DILocation(line: 40, column: 21, scope: !122)
!122 = distinct !DILexicalBlock(scope: !96, file: !7, line: 40, column: 9)
!123 = !DILocation(line: 40, column: 13, scope: !122)
!124 = !DILocation(line: 40, column: 9, scope: !96)
!125 = !DILocation(line: 41, column: 40, scope: !122)
!126 = !{!117, !60, i64 8}
!127 = !DILocation(line: 41, column: 23, scope: !122)
!128 = !DILocation(line: 41, column: 21, scope: !122)
!129 = !DILocation(line: 41, column: 9, scope: !122)
!130 = !DILocation(line: 43, column: 40, scope: !122)
!131 = !{!117, !60, i64 16}
!132 = !DILocation(line: 43, column: 23, scope: !122)
!133 = !DILocation(line: 43, column: 21, scope: !122)
!134 = !DILocation(line: 45, column: 1, scope: !96)
!135 = distinct !DISubprogram(name: "bst_free", scope: !7, file: !7, line: 57, type: !136, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !138)
!136 = !DISubroutineType(types: !137)
!137 = !{null, !20}
!138 = !{!139}
!139 = !DILocalVariable(name: "root", arg: 1, scope: !135, file: !7, line: 57, type: !20)
!140 = !DILocation(line: 0, scope: !135)
!141 = !DILocation(line: 59, column: 10, scope: !142)
!142 = distinct !DILexicalBlock(scope: !135, file: !7, line: 59, column: 9)
!143 = !DILocation(line: 59, column: 9, scope: !135)
!144 = !DILocation(line: 60, column: 20, scope: !135)
!145 = !DILocation(line: 60, column: 5, scope: !135)
!146 = !DILocation(line: 61, column: 20, scope: !135)
!147 = !DILocation(line: 61, column: 5, scope: !135)
!148 = !DILocation(line: 62, column: 10, scope: !135)
!149 = !DILocation(line: 62, column: 5, scope: !135)
!150 = !DILocation(line: 63, column: 1, scope: !135)
!151 = distinct !DISubprogram(name: "bst_inorder", scope: !7, file: !7, line: 48, type: !152, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !154)
!152 = !DISubroutineType(types: !153)
!153 = !{null, !20, !14, !14}
!154 = !{!155, !156, !157}
!155 = !DILocalVariable(name: "root", arg: 1, scope: !151, file: !7, line: 48, type: !20)
!156 = !DILocalVariable(name: "arr", arg: 2, scope: !151, file: !7, line: 48, type: !14)
!157 = !DILocalVariable(name: "idx", arg: 3, scope: !151, file: !7, line: 48, type: !14)
!158 = !DILocation(line: 0, scope: !151)
!159 = !DILocation(line: 50, column: 10, scope: !160)
!160 = distinct !DILexicalBlock(scope: !151, file: !7, line: 50, column: 9)
!161 = !DILocation(line: 50, column: 9, scope: !151)
!162 = !DILocation(line: 51, column: 23, scope: !151)
!163 = !DILocation(line: 51, column: 5, scope: !151)
!164 = !DILocation(line: 52, column: 27, scope: !151)
!165 = !DILocation(line: 52, column: 15, scope: !151)
!166 = !DILocation(line: 52, column: 5, scope: !151)
!167 = !DILocation(line: 52, column: 19, scope: !151)
!168 = !DILocation(line: 53, column: 23, scope: !151)
!169 = !DILocation(line: 53, column: 5, scope: !151)
!170 = !DILocation(line: 54, column: 1, scope: !151)

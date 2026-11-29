<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:09a2725c-c4f8-406c-9b21-17d5a24a27e0(sortingdsl.editor)">
  <persistence version="9" />
  <languages>
    <use id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor" version="15" />
    <use id="aee9cad2-acd4-4608-aef2-0004f6a1cdbd" name="jetbrains.mps.lang.actions" version="4" />
    <use id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel" version="19" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <use id="1919c723-b60b-4592-9318-9ce96d91da44" name="de.itemis.mps.editor.celllayout" version="0" />
    <devkit ref="fbc25dd2-5da4-483a-8b19-70928e1b62d7(jetbrains.mps.devkit.general-purpose)" />
  </languages>
  <imports>
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" />
    <import index="s7x" ref="r:4e977bc6-b449-41a3-9d94-2b3a50da8882(sortingdsl.structure)" />
    <import index="mhbf" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.model(MPS.OpenAPI/)" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
    <import index="c17a" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.language(MPS.OpenAPI/)" />
  </imports>
  <registry>
    <language id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor">
      <concept id="1071666914219" name="jetbrains.mps.lang.editor.structure.ConceptEditorDeclaration" flags="ig" index="24kQdi">
        <child id="1078153129734" name="inspectedCellModel" index="6VMZX" />
      </concept>
      <concept id="1140524381322" name="jetbrains.mps.lang.editor.structure.CellModel_ListWithRole" flags="ng" index="2czfm3">
        <child id="1140524464360" name="cellLayout" index="2czzBx" />
      </concept>
      <concept id="1106270549637" name="jetbrains.mps.lang.editor.structure.CellLayout_Horizontal" flags="nn" index="2iRfu4" />
      <concept id="1106270571710" name="jetbrains.mps.lang.editor.structure.CellLayout_Vertical" flags="nn" index="2iRkQZ" />
      <concept id="1237303669825" name="jetbrains.mps.lang.editor.structure.CellLayout_Indent" flags="nn" index="l2Vlx" />
      <concept id="1237307900041" name="jetbrains.mps.lang.editor.structure.IndentLayoutIndentStyleClassItem" flags="ln" index="lj46D" />
      <concept id="1237375020029" name="jetbrains.mps.lang.editor.structure.IndentLayoutNewLineChildrenStyleClassItem" flags="ln" index="pj6Ft" />
      <concept id="1142886221719" name="jetbrains.mps.lang.editor.structure.QueryFunction_NodeCondition" flags="in" index="pkWqt" />
      <concept id="1142886811589" name="jetbrains.mps.lang.editor.structure.ConceptFunctionParameter_node" flags="nn" index="pncrf" />
      <concept id="1237385578942" name="jetbrains.mps.lang.editor.structure.IndentLayoutOnNewLineStyleClassItem" flags="ln" index="pVoyu" />
      <concept id="1080736578640" name="jetbrains.mps.lang.editor.structure.BaseEditorComponent" flags="ig" index="2wURMF">
        <child id="1080736633877" name="cellModel" index="2wV5jI" />
      </concept>
      <concept id="1186403694788" name="jetbrains.mps.lang.editor.structure.ColorStyleClassItem" flags="ln" index="VaVBg">
        <property id="1186403713874" name="color" index="Vb096" />
      </concept>
      <concept id="1186403751766" name="jetbrains.mps.lang.editor.structure.FontStyleStyleClassItem" flags="ln" index="Vb9p2">
        <property id="1186403771423" name="style" index="Vbekb" />
      </concept>
      <concept id="1186404549998" name="jetbrains.mps.lang.editor.structure.ForegroundColorStyleClassItem" flags="ln" index="VechU" />
      <concept id="1186414536763" name="jetbrains.mps.lang.editor.structure.BooleanStyleSheetItem" flags="ln" index="VOi$J">
        <property id="1186414551515" name="flag" index="VOm3f" />
      </concept>
      <concept id="1186414928363" name="jetbrains.mps.lang.editor.structure.SelectableStyleSheetItem" flags="ln" index="VPM3Z" />
      <concept id="1233758997495" name="jetbrains.mps.lang.editor.structure.PunctuationLeftStyleClassItem" flags="ln" index="11L4FC" />
      <concept id="1233759184865" name="jetbrains.mps.lang.editor.structure.PunctuationRightStyleClassItem" flags="ln" index="11LMrY" />
      <concept id="1088013125922" name="jetbrains.mps.lang.editor.structure.CellModel_RefCell" flags="sg" stub="730538219795941030" index="1iCGBv">
        <child id="1088186146602" name="editorComponent" index="1sWHZn" />
      </concept>
      <concept id="1088185857835" name="jetbrains.mps.lang.editor.structure.InlineEditorComponent" flags="ig" index="1sVBvm" />
      <concept id="1139848536355" name="jetbrains.mps.lang.editor.structure.CellModel_WithRole" flags="ng" index="1$h60E">
        <property id="1140017977771" name="readOnly" index="1Intyy" />
        <reference id="1140103550593" name="relationDeclaration" index="1NtTu8" />
      </concept>
      <concept id="1073389446423" name="jetbrains.mps.lang.editor.structure.CellModel_Collection" flags="sn" stub="3013115976261988961" index="3EZMnI">
        <child id="1106270802874" name="cellLayout" index="2iSdaV" />
        <child id="1073389446424" name="childCellModel" index="3EZMnx" />
      </concept>
      <concept id="1073389577006" name="jetbrains.mps.lang.editor.structure.CellModel_Constant" flags="sn" stub="3610246225209162225" index="3F0ifn">
        <property id="1073389577007" name="text" index="3F0ifm" />
      </concept>
      <concept id="1073389658414" name="jetbrains.mps.lang.editor.structure.CellModel_Property" flags="sg" stub="730538219796134133" index="3F0A7n" />
      <concept id="1219418625346" name="jetbrains.mps.lang.editor.structure.IStyleContainer" flags="ngI" index="3F0Thp">
        <child id="1219418656006" name="styleItem" index="3F10Kt" />
      </concept>
      <concept id="1073389882823" name="jetbrains.mps.lang.editor.structure.CellModel_RefNode" flags="sg" stub="730538219795960754" index="3F1sOY" />
      <concept id="1073390211982" name="jetbrains.mps.lang.editor.structure.CellModel_RefNodeList" flags="sg" stub="2794558372793454595" index="3F2HdR" />
      <concept id="1225898583838" name="jetbrains.mps.lang.editor.structure.ReadOnlyModelAccessor" flags="ng" index="1HfYo3">
        <child id="1225898971709" name="getter" index="1Hhtcw" />
      </concept>
      <concept id="1225900081164" name="jetbrains.mps.lang.editor.structure.CellModel_ReadOnlyModelAccessor" flags="sg" stub="3708815482283559694" index="1HlG4h">
        <child id="1225900141900" name="modelAccessor" index="1HlULh" />
      </concept>
      <concept id="1088612959204" name="jetbrains.mps.lang.editor.structure.CellModel_Alternation" flags="sg" stub="8104358048506729361" index="1QoScp">
        <property id="1088613081987" name="vertical" index="1QpmdY" />
        <child id="1145918517974" name="alternationCondition" index="3e4ffs" />
        <child id="1088612958265" name="ifTrueCellModel" index="1QoS34" />
        <child id="1088612973955" name="ifFalseCellModel" index="1QoVPY" />
      </concept>
      <concept id="1176717841777" name="jetbrains.mps.lang.editor.structure.QueryFunction_ModelAccess_Getter" flags="in" index="3TQlhw" />
      <concept id="1166049232041" name="jetbrains.mps.lang.editor.structure.AbstractComponent" flags="ng" index="1XWOmA">
        <reference id="1166049300910" name="conceptDeclaration" index="1XX52x" />
      </concept>
    </language>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1080223426719" name="jetbrains.mps.baseLanguage.structure.OrExpression" flags="nn" index="22lmx$" />
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1137021947720" name="jetbrains.mps.baseLanguage.structure.ConceptFunction" flags="in" index="2VMwT0">
        <child id="1137022507850" name="body" index="2VODD2" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1070534058343" name="jetbrains.mps.baseLanguage.structure.NullLiteral" flags="nn" index="10Nm6u" />
      <concept id="1068580123152" name="jetbrains.mps.baseLanguage.structure.EqualsExpression" flags="nn" index="3clFbC" />
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068581242878" name="jetbrains.mps.baseLanguage.structure.ReturnStatement" flags="nn" index="3cpWs6">
        <child id="1068581517676" name="expression" index="3cqZAk" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
      <concept id="1073239437375" name="jetbrains.mps.baseLanguage.structure.NotEqualsExpression" flags="nn" index="3y3z36" />
      <concept id="1080120340718" name="jetbrains.mps.baseLanguage.structure.AndExpression" flags="nn" index="1Wc70l" />
    </language>
    <language id="1919c723-b60b-4592-9318-9ce96d91da44" name="de.itemis.mps.editor.celllayout">
      <concept id="4159435463404697501" name="de.itemis.mps.editor.celllayout.structure.GridLayoutWithFlattenSupport" flags="ng" index="nRRWp" />
      <concept id="9000758320091481718" name="de.itemis.mps.editor.celllayout.structure.GridLayoutFlattenStyle" flags="lg" index="1QQdxR" />
    </language>
    <language id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel">
      <concept id="1177026924588" name="jetbrains.mps.lang.smodel.structure.RefConcept_Reference" flags="nn" index="chp4Y">
        <reference id="1177026940964" name="conceptDeclaration" index="cht4Q" />
      </concept>
      <concept id="2396822768958367367" name="jetbrains.mps.lang.smodel.structure.AbstractTypeCastExpression" flags="nn" index="$5XWr">
        <child id="6733348108486823193" name="leftExpression" index="1m5AlR" />
        <child id="3906496115198199033" name="conceptArgument" index="3oSUPX" />
      </concept>
      <concept id="1145404486709" name="jetbrains.mps.lang.smodel.structure.SemanticDowncastExpression" flags="nn" index="2JrnkZ">
        <child id="1145404616321" name="leftExpression" index="2JrQYb" />
      </concept>
      <concept id="2644386474302386080" name="jetbrains.mps.lang.smodel.structure.PropertyIdRefExpression" flags="nn" index="355D3s">
        <reference id="2644386474302386081" name="conceptDeclaration" index="355D3t" />
        <reference id="2644386474302386082" name="propertyDeclaration" index="355D3u" />
      </concept>
      <concept id="1139613262185" name="jetbrains.mps.lang.smodel.structure.Node_GetParentOperation" flags="nn" index="1mfA1w" />
      <concept id="1171999116870" name="jetbrains.mps.lang.smodel.structure.Node_IsNullOperation" flags="nn" index="3w_OXm" />
      <concept id="1140137987495" name="jetbrains.mps.lang.smodel.structure.SNodeTypeCastExpression" flags="nn" index="1PxgMI">
        <property id="1238684351431" name="asCast" index="1BlNFB" />
      </concept>
      <concept id="1138056022639" name="jetbrains.mps.lang.smodel.structure.SPropertyAccess" flags="nn" index="3TrcHB">
        <reference id="1138056395725" name="property" index="3TsBF5" />
      </concept>
      <concept id="1138056143562" name="jetbrains.mps.lang.smodel.structure.SLinkAccess" flags="nn" index="3TrEf2">
        <reference id="1138056516764" name="link" index="3Tt5mk" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="24kQdi" id="4ReOe_j$7zI">
    <property role="TrG5h" value="SortingSystem_Editor" />
    <ref role="1XX52x" to="s7x:4ReOe_jzW71" resolve="SortingSystem" />
    <node concept="3EZMnI" id="4ReOe_j$tMF" role="2wV5jI">
      <node concept="l2Vlx" id="4ReOe_j$tMG" role="2iSdaV" />
      <node concept="3EZMnI" id="4ReOe_j$tMH" role="3EZMnx">
        <node concept="VPM3Z" id="4ReOe_j$tMI" role="3F10Kt" />
        <node concept="l2Vlx" id="4ReOe_j$tMK" role="2iSdaV" />
        <node concept="3F0ifn" id="4ReOe_j$tML" role="3EZMnx">
          <property role="3F0ifm" value="sorting system" />
          <node concept="VechU" id="4ReOe_jIFtw" role="3F10Kt">
            <property role="Vb096" value="g1_eI4o/darkBlue" />
          </node>
        </node>
        <node concept="3F0A7n" id="4ReOe_j$tMM" role="3EZMnx">
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
      <node concept="3EZMnI" id="4ReOe_j$tMN" role="3EZMnx">
        <node concept="l2Vlx" id="4ReOe_j$tMQ" role="2iSdaV" />
        <node concept="3F0ifn" id="4ReOe_j$tMR" role="3EZMnx">
          <property role="3F0ifm" value="attributes {" />
          <node concept="VechU" id="4ReOe_jIFtz" role="3F10Kt">
            <property role="Vb096" value="g1_eI4o/darkBlue" />
          </node>
        </node>
        <node concept="3F2HdR" id="4ReOe_j$tMS" role="3EZMnx">
          <ref role="1NtTu8" to="s7x:4ReOe_jzW79" resolve="attributes" />
          <node concept="l2Vlx" id="4ReOe_j$tMU" role="2czzBx" />
          <node concept="pVoyu" id="4ReOe_j$tMV" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="4ReOe_j$tMW" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="pj6Ft" id="4ReOe_j$tMX" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="3F0ifn" id="4ReOe_j$tMY" role="3EZMnx">
          <property role="3F0ifm" value="}" />
        </node>
        <node concept="pVoyu" id="4ReOe_j$tMZ" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4ReOe_j$tN0" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3EZMnI" id="4ReOe_j$tN1" role="3EZMnx">
        <node concept="l2Vlx" id="4ReOe_j$tN4" role="2iSdaV" />
        <node concept="3F0ifn" id="4ReOe_j$tN5" role="3EZMnx">
          <property role="3F0ifm" value="zones {" />
          <node concept="VechU" id="4ReOe_jIFtA" role="3F10Kt">
            <property role="Vb096" value="g1_eI4o/darkBlue" />
          </node>
        </node>
        <node concept="3F2HdR" id="4ReOe_j$tN6" role="3EZMnx">
          <ref role="1NtTu8" to="s7x:4ReOe_jzW7a" resolve="zones" />
          <node concept="l2Vlx" id="4ReOe_j$tN8" role="2czzBx" />
          <node concept="pVoyu" id="4ReOe_j$tN9" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="lj46D" id="4ReOe_j$tNa" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
          <node concept="pj6Ft" id="4ReOe_j$tNb" role="3F10Kt">
            <property role="VOm3f" value="true" />
          </node>
        </node>
        <node concept="3F0ifn" id="4ReOe_j$tNc" role="3EZMnx">
          <property role="3F0ifm" value="}" />
        </node>
        <node concept="pVoyu" id="4ReOe_j$tNd" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4ReOe_j$tNe" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3EZMnI" id="4ReOe_j$tNf" role="3EZMnx">
        <node concept="2iRkQZ" id="4ReOe_jBkq_" role="2iSdaV" />
        <node concept="3F0ifn" id="4ReOe_j$tNj" role="3EZMnx">
          <property role="3F0ifm" value="rules {" />
          <node concept="VechU" id="4ReOe_jIFtD" role="3F10Kt">
            <property role="Vb096" value="g1_eI4o/darkBlue" />
          </node>
        </node>
        <node concept="3EZMnI" id="4ReOe_jAyZt" role="3EZMnx">
          <node concept="VPM3Z" id="4ReOe_jAyZu" role="3F10Kt" />
          <node concept="nRRWp" id="28zo0V0D6aM" role="2iSdaV" />
          <node concept="3EZMnI" id="4ReOe_jAqKz" role="3EZMnx">
            <node concept="VPM3Z" id="4ReOe_jAqK$" role="3F10Kt" />
            <node concept="2iRfu4" id="4ReOe_jAqKA" role="2iSdaV" />
            <node concept="3F0ifn" id="4ReOe_jAqKB" role="3EZMnx">
              <property role="3F0ifm" value="Rule" />
              <node concept="Vb9p2" id="4ReOe_jIFus" role="3F10Kt">
                <property role="Vbekb" value="g1_k_vY/BOLD" />
              </node>
            </node>
            <node concept="3F0ifn" id="4ReOe_jGo93" role="3EZMnx">
              <property role="3F0ifm" value="    " />
            </node>
            <node concept="3F0ifn" id="4ReOe_jAqKC" role="3EZMnx">
              <property role="3F0ifm" value="Condition" />
              <node concept="Vb9p2" id="4ReOe_jIFuv" role="3F10Kt">
                <property role="Vbekb" value="g1_k_vY/BOLD" />
              </node>
            </node>
            <node concept="3F0ifn" id="4ReOe_jGo96" role="3EZMnx">
              <property role="3F0ifm" value="    " />
            </node>
            <node concept="3F0ifn" id="4ReOe_jAqKD" role="3EZMnx">
              <property role="3F0ifm" value="Target zone" />
              <node concept="Vb9p2" id="4ReOe_jIFuy" role="3F10Kt">
                <property role="Vbekb" value="g1_k_vY/BOLD" />
              </node>
            </node>
            <node concept="1QQdxR" id="28zo0V0D6aP" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
          <node concept="3F2HdR" id="4ReOe_j$tNk" role="3EZMnx">
            <ref role="1NtTu8" to="s7x:4ReOe_jzW7b" resolve="rules" />
            <node concept="2iRkQZ" id="4ReOe_jIp85" role="2czzBx" />
            <node concept="1QQdxR" id="28zo0V0D6aS" role="3F10Kt">
              <property role="VOm3f" value="true" />
            </node>
          </node>
        </node>
        <node concept="3F0ifn" id="4ReOe_j$tNq" role="3EZMnx">
          <property role="3F0ifm" value="}" />
        </node>
        <node concept="pVoyu" id="4ReOe_jBsFv" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4ReOe_jB_1u" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_j$7$i">
    <property role="TrG5h" value="BooleanAttribute_Editor" />
    <ref role="1XX52x" to="s7x:4ReOe_jzW73" resolve="BooleanAttribute" />
    <node concept="3EZMnI" id="4ReOe_j$7_I" role="2wV5jI">
      <node concept="l2Vlx" id="4ReOe_j$7_J" role="2iSdaV" />
      <node concept="3F0ifn" id="4ReOe_j$7_K" role="3EZMnx">
        <property role="3F0ifm" value="boolean" />
        <node concept="VechU" id="4ReOe_jIFtG" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0A7n" id="4ReOe_j$7_L" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_j$7$r">
    <property role="TrG5h" value="SortingZone_Editor" />
    <ref role="1XX52x" to="s7x:4ReOe_jzW74" resolve="SortingZone" />
    <node concept="3EZMnI" id="4ReOe_j$7_O" role="2wV5jI">
      <node concept="l2Vlx" id="4ReOe_j$7_P" role="2iSdaV" />
      <node concept="3F0ifn" id="4ReOe_j$7_Q" role="3EZMnx">
        <property role="3F0ifm" value="zone" />
        <node concept="VechU" id="4ReOe_jIFtJ" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0A7n" id="4ReOe_j$7_R" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_j$7$$">
    <property role="TrG5h" value="ClassificationRule_Editor" />
    <ref role="1XX52x" to="s7x:4ReOe_jzW75" resolve="ClassificationRule" />
    <node concept="3EZMnI" id="4ReOe_j$7_U" role="2wV5jI">
      <node concept="2iRfu4" id="4ReOe_jAqKw" role="2iSdaV" />
      <node concept="3F0A7n" id="4ReOe_j$7_X" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="4ReOe_jBkqP" role="3EZMnx">
        <property role="3F0ifm" value="    " />
      </node>
      <node concept="3F1sOY" id="4ReOe_j$7_Z" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jzW7f" resolve="condition" />
      </node>
      <node concept="3F0ifn" id="4ReOe_jBkqS" role="3EZMnx">
        <property role="3F0ifm" value="    " />
      </node>
      <node concept="1iCGBv" id="4ReOe_j$7A1" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jzW7g" resolve="target" />
        <node concept="1sVBvm" id="4ReOe_j$7A2" role="1sWHZn">
          <node concept="3F0A7n" id="4ReOe_j$7A3" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
        <node concept="VechU" id="4ReOe_jIFup" role="3F10Kt">
          <property role="Vb096" value="g1_qVrt/darkMagenta" />
        </node>
      </node>
      <node concept="1QQdxR" id="28zo0V0D6aV" role="3F10Kt">
        <property role="VOm3f" value="true" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_j$7$Z">
    <property role="TrG5h" value="AttributeReference_Editor" />
    <ref role="1XX52x" to="s7x:4ReOe_jzW77" resolve="AttributeReference" />
    <node concept="1iCGBv" id="4ReOe_j$7A6" role="2wV5jI">
      <ref role="1NtTu8" to="s7x:4ReOe_jzW7i" resolve="attribute" />
      <node concept="1sVBvm" id="4ReOe_j$7A7" role="1sWHZn">
        <node concept="3F0A7n" id="4ReOe_j$7A8" role="2wV5jI">
          <property role="1Intyy" value="true" />
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
      <node concept="VechU" id="4ReOe_jIFug" role="3F10Kt">
        <property role="Vb096" value="g1_qVrt/darkMagenta" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_j$7_e">
    <property role="TrG5h" value="Literal_Editor" />
    <ref role="1XX52x" to="s7x:4ReOe_jzW78" resolve="Literal" />
    <node concept="3EZMnI" id="4ReOe_jCK0x" role="2wV5jI">
      <node concept="1QoScp" id="4ReOe_jCK0z" role="3EZMnx">
        <property role="1QpmdY" value="true" />
        <node concept="pkWqt" id="4ReOe_jCK0$" role="3e4ffs">
          <node concept="3clFbS" id="4ReOe_jCK0R" role="2VODD2">
            <node concept="3cpWs6" id="4ReOe_jEI9A" role="3cqZAp">
              <node concept="1Wc70l" id="4ReOe_jHe9b" role="3cqZAk">
                <node concept="3y3z36" id="4ReOe_jHe9c" role="3uHU7B">
                  <node concept="2OqwBi" id="4ReOe_jHexO" role="3uHU7B">
                    <node concept="2JrnkZ" id="4ReOe_jHexP" role="2Oq$k0">
                      <node concept="pncrf" id="4ReOe_jHexQ" role="2JrQYb" />
                    </node>
                    <node concept="liA8E" id="4ReOe_jHexR" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getProperty(org.jetbrains.mps.openapi.language.SProperty)" resolve="getProperty" />
                      <node concept="355D3s" id="4ReOe_jHexS" role="37wK5m">
                        <ref role="355D3t" to="s7x:4ReOe_jzW78" resolve="Literal" />
                        <ref role="355D3u" to="s7x:4ReOe_jzW7j" resolve="kind" />
                      </node>
                    </node>
                  </node>
                  <node concept="10Nm6u" id="4ReOe_jHe9e" role="3uHU7w" />
                </node>
                <node concept="2OqwBi" id="4ReOe_jHeyi" role="3uHU7w">
                  <node concept="2OqwBi" id="4ReOe_jHeyj" role="2Oq$k0">
                    <node concept="2JrnkZ" id="4ReOe_jHeyk" role="2Oq$k0">
                      <node concept="pncrf" id="4ReOe_jHeyl" role="2JrQYb" />
                    </node>
                    <node concept="liA8E" id="4ReOe_jHeym" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getProperty(org.jetbrains.mps.openapi.language.SProperty)" resolve="getProperty" />
                      <node concept="355D3s" id="4ReOe_jHeyn" role="37wK5m">
                        <ref role="355D3t" to="s7x:4ReOe_jzW78" resolve="Literal" />
                        <ref role="355D3u" to="s7x:4ReOe_jzW7j" resolve="kind" />
                      </node>
                    </node>
                  </node>
                  <node concept="liA8E" id="4ReOe_jHeyo" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
                    <node concept="Xl_RD" id="4ReOe_jHeyp" role="37wK5m">
                      <property role="Xl_RC" value="INTEGER" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3F0A7n" id="4ReOe_jCK0_" role="1QoS34">
          <ref role="1NtTu8" to="s7x:4ReOe_jzW7k" resolve="integerValue" />
          <node concept="VechU" id="4ReOe_jIFu1" role="3F10Kt">
            <property role="Vb096" value="g1_qRwE/darkGreen" />
          </node>
        </node>
        <node concept="1QoScp" id="4ReOe_jCK0A" role="1QoVPY">
          <property role="1QpmdY" value="true" />
          <node concept="pkWqt" id="4ReOe_jCK0B" role="3e4ffs">
            <node concept="3clFbS" id="4ReOe_jCKuq" role="2VODD2">
              <node concept="3cpWs6" id="4ReOe_jEZSK" role="3cqZAp">
                <node concept="22lmx$" id="4ReOe_jEZSL" role="3cqZAk">
                  <node concept="3clFbC" id="4ReOe_jEZSM" role="3uHU7B">
                    <node concept="2OqwBi" id="4ReOe_jEZU6" role="3uHU7B">
                      <node concept="2JrnkZ" id="4ReOe_jEZTn" role="2Oq$k0">
                        <node concept="pncrf" id="4ReOe_jEZSU" role="2JrQYb" />
                      </node>
                      <node concept="liA8E" id="4ReOe_jEZU7" role="2OqNvi">
                        <ref role="37wK5l" to="mhbf:~SNode.getProperty(org.jetbrains.mps.openapi.language.SProperty)" resolve="getProperty" />
                        <node concept="355D3s" id="4ReOe_jF0ow" role="37wK5m">
                          <ref role="355D3t" to="s7x:4ReOe_jzW78" resolve="Literal" />
                          <ref role="355D3u" to="s7x:4ReOe_jzW7j" resolve="kind" />
                        </node>
                      </node>
                    </node>
                    <node concept="10Nm6u" id="4ReOe_jEZSP" role="3uHU7w" />
                  </node>
                  <node concept="2OqwBi" id="4ReOe_jGWlL" role="3uHU7w">
                    <node concept="2OqwBi" id="4ReOe_jGWlM" role="2Oq$k0">
                      <node concept="2JrnkZ" id="4ReOe_jGWlN" role="2Oq$k0">
                        <node concept="pncrf" id="4ReOe_jGWlO" role="2JrQYb" />
                      </node>
                      <node concept="liA8E" id="4ReOe_jGWlP" role="2OqNvi">
                        <ref role="37wK5l" to="mhbf:~SNode.getProperty(org.jetbrains.mps.openapi.language.SProperty)" resolve="getProperty" />
                        <node concept="355D3s" id="4ReOe_jGWlQ" role="37wK5m">
                          <ref role="355D3t" to="s7x:4ReOe_jzW78" resolve="Literal" />
                          <ref role="355D3u" to="s7x:4ReOe_jzW7j" resolve="kind" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="4ReOe_jGWlR" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
                      <node concept="Xl_RD" id="4ReOe_jGWlS" role="37wK5m">
                        <property role="Xl_RC" value="BOOLEAN" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
          <node concept="3F0A7n" id="4ReOe_jCK0C" role="1QoS34">
            <ref role="1NtTu8" to="s7x:4ReOe_jzW7l" resolve="booleanValue" />
            <node concept="VechU" id="4ReOe_jIFu4" role="3F10Kt">
              <property role="Vb096" value="g1_qRwE/darkGreen" />
            </node>
          </node>
          <node concept="3EZMnI" id="4ReOe_jHwnE" role="1QoVPY">
            <node concept="VPM3Z" id="4ReOe_jHwnF" role="3F10Kt" />
            <node concept="l2Vlx" id="4ReOe_jHwnH" role="2iSdaV" />
            <node concept="1HlG4h" id="4ReOe_jHwnO" role="3EZMnx">
              <node concept="1HfYo3" id="4ReOe_jHwnP" role="1HlULh">
                <node concept="3TQlhw" id="4ReOe_jHwnQ" role="1Hhtcw">
                  <node concept="3clFbS" id="4ReOe_jHwnR" role="2VODD2">
                    <node concept="3clFbJ" id="4ReOe_jHwnY" role="3cqZAp">
                      <node concept="22lmx$" id="4ReOe_jHOkq" role="3clFbw">
                        <node concept="22lmx$" id="4ReOe_jHOkr" role="3uHU7B">
                          <node concept="2OqwBi" id="4ReOe_jHOks" role="3uHU7B">
                            <node concept="2OqwBi" id="4ReOe_jHOkt" role="2Oq$k0">
                              <node concept="pncrf" id="4ReOe_jHOku" role="2Oq$k0" />
                              <node concept="3TrEf2" id="4ReOe_jHOkv" role="2OqNvi">
                                <ref role="3Tt5mk" to="s7x:4ReOe_jCz$n" resolve="enumValue" />
                              </node>
                            </node>
                            <node concept="3w_OXm" id="4ReOe_jHOkw" role="2OqNvi" />
                          </node>
                          <node concept="2OqwBi" id="4ReOe_jHOkx" role="3uHU7w">
                            <node concept="1PxgMI" id="4ReOe_jHOky" role="2Oq$k0">
                              <property role="1BlNFB" value="true" />
                              <node concept="2OqwBi" id="4ReOe_jHOkz" role="1m5AlR">
                                <node concept="2OqwBi" id="4ReOe_jHOk$" role="2Oq$k0">
                                  <node concept="pncrf" id="4ReOe_jHOk_" role="2Oq$k0" />
                                  <node concept="3TrEf2" id="4ReOe_jHOkA" role="2OqNvi">
                                    <ref role="3Tt5mk" to="s7x:4ReOe_jCz$n" resolve="enumValue" />
                                  </node>
                                </node>
                                <node concept="1mfA1w" id="4ReOe_jHOkB" role="2OqNvi" />
                              </node>
                              <node concept="chp4Y" id="4ReOe_jHOkC" role="3oSUPX">
                                <ref role="cht4Q" to="s7x:4ReOe_jBXSN" resolve="EnumAttribute" />
                              </node>
                            </node>
                            <node concept="3w_OXm" id="4ReOe_jHOkD" role="2OqNvi" />
                          </node>
                        </node>
                        <node concept="3clFbC" id="4ReOe_jHOkE" role="3uHU7w">
                          <node concept="2OqwBi" id="4ReOe_jHOkF" role="3uHU7B">
                            <node concept="1PxgMI" id="4ReOe_jHOkG" role="2Oq$k0">
                              <property role="1BlNFB" value="true" />
                              <node concept="2OqwBi" id="4ReOe_jHOkH" role="1m5AlR">
                                <node concept="2OqwBi" id="4ReOe_jHOkI" role="2Oq$k0">
                                  <node concept="pncrf" id="4ReOe_jHOkJ" role="2Oq$k0" />
                                  <node concept="3TrEf2" id="4ReOe_jHOkK" role="2OqNvi">
                                    <ref role="3Tt5mk" to="s7x:4ReOe_jCz$n" resolve="enumValue" />
                                  </node>
                                </node>
                                <node concept="1mfA1w" id="4ReOe_jHOkL" role="2OqNvi" />
                              </node>
                              <node concept="chp4Y" id="4ReOe_jHOkM" role="3oSUPX">
                                <ref role="cht4Q" to="s7x:4ReOe_jBXSN" resolve="EnumAttribute" />
                              </node>
                            </node>
                            <node concept="3TrcHB" id="4ReOe_jHOkN" role="2OqNvi">
                              <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                            </node>
                          </node>
                          <node concept="10Nm6u" id="4ReOe_jHOkO" role="3uHU7w" />
                        </node>
                      </node>
                      <node concept="3clFbS" id="4ReOe_jHwo2" role="3clFbx">
                        <node concept="3cpWs6" id="4ReOe_jHwo0" role="3cqZAp">
                          <node concept="Xl_RD" id="4ReOe_jHwo1" role="3cqZAk">
                            <property role="Xl_RC" value="" />
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="3cpWs6" id="4ReOe_jHwo3" role="3cqZAp">
                      <node concept="2OqwBi" id="4ReOe_jHx1U" role="3cqZAk">
                        <node concept="1PxgMI" id="4ReOe_jHx1V" role="2Oq$k0">
                          <property role="1BlNFB" value="true" />
                          <node concept="2OqwBi" id="4ReOe_jHx1W" role="1m5AlR">
                            <node concept="2OqwBi" id="4ReOe_jHx1X" role="2Oq$k0">
                              <node concept="pncrf" id="4ReOe_jHx1Y" role="2Oq$k0" />
                              <node concept="3TrEf2" id="4ReOe_jHx1Z" role="2OqNvi">
                                <ref role="3Tt5mk" to="s7x:4ReOe_jCz$n" resolve="enumValue" />
                              </node>
                            </node>
                            <node concept="1mfA1w" id="4ReOe_jHx20" role="2OqNvi" />
                          </node>
                          <node concept="chp4Y" id="4ReOe_jHx21" role="3oSUPX">
                            <ref role="cht4Q" to="s7x:4ReOe_jBXSN" resolve="EnumAttribute" />
                          </node>
                        </node>
                        <node concept="3TrcHB" id="4ReOe_jHx22" role="2OqNvi">
                          <ref role="3TsBF5" to="tpck:h0TrG11" resolve="name" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="VechU" id="4ReOe_jIFum" role="3F10Kt">
                <property role="Vb096" value="g1_qVrt/darkMagenta" />
              </node>
            </node>
            <node concept="3F0ifn" id="4ReOe_jHwnU" role="3EZMnx">
              <property role="3F0ifm" value="." />
              <node concept="11L4FC" id="4ReOe_jHxTV" role="3F10Kt">
                <property role="VOm3f" value="true" />
              </node>
              <node concept="11LMrY" id="4ReOe_jHxTY" role="3F10Kt">
                <property role="VOm3f" value="true" />
              </node>
            </node>
            <node concept="1iCGBv" id="4ReOe_jCK0D" role="3EZMnx">
              <ref role="1NtTu8" to="s7x:4ReOe_jCz$n" resolve="enumValue" />
              <node concept="1sVBvm" id="4ReOe_jCK0E" role="1sWHZn">
                <node concept="3F0A7n" id="4ReOe_jCK0F" role="2wV5jI">
                  <property role="1Intyy" value="true" />
                  <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
                </node>
              </node>
              <node concept="VechU" id="4ReOe_jIFuj" role="3F10Kt">
                <property role="Vb096" value="g1_qVrt/darkMagenta" />
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="l2Vlx" id="4ReOe_jCK0G" role="2iSdaV" />
    </node>
    <node concept="3F0A7n" id="4ReOe_jFi3Y" role="6VMZX">
      <ref role="1NtTu8" to="s7x:4ReOe_jzW7j" resolve="kind" />
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_jBYiC">
    <property role="TrG5h" value="IntegerAttribute_Editor" />
    <ref role="1XX52x" to="s7x:4ReOe_jBXSM" resolve="IntegerAttribute" />
    <node concept="3EZMnI" id="4ReOe_jBYiD" role="2wV5jI">
      <node concept="l2Vlx" id="4ReOe_jBYiE" role="2iSdaV" />
      <node concept="3F0ifn" id="4ReOe_jBYiF" role="3EZMnx">
        <property role="3F0ifm" value="integer" />
        <node concept="VechU" id="4ReOe_jIFtM" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0A7n" id="4ReOe_jBYiG" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="4ReOe_jBYiH" role="3EZMnx">
        <property role="3F0ifm" value="[" />
        <node concept="11LMrY" id="4ReOe_jIFtc" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0A7n" id="4ReOe_jBYiI" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jBXSP" resolve="min" />
        <node concept="VechU" id="4ReOe_jIFu7" role="3F10Kt">
          <property role="Vb096" value="g1_qRwE/darkGreen" />
        </node>
      </node>
      <node concept="3F0ifn" id="4ReOe_jBYiJ" role="3EZMnx">
        <property role="3F0ifm" value=".." />
        <node concept="11L4FC" id="4ReOe_jIFtf" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="11LMrY" id="4ReOe_jIFti" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0A7n" id="4ReOe_jBYiK" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jBXSQ" resolve="max" />
        <node concept="VechU" id="4ReOe_jIFua" role="3F10Kt">
          <property role="Vb096" value="g1_qRwE/darkGreen" />
        </node>
      </node>
      <node concept="3F0ifn" id="4ReOe_jBYiL" role="3EZMnx">
        <property role="3F0ifm" value="]" />
        <node concept="11L4FC" id="4ReOe_jIFtl" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_jBYiM">
    <property role="TrG5h" value="EnumAttribute_Editor" />
    <ref role="1XX52x" to="s7x:4ReOe_jBXSN" resolve="EnumAttribute" />
    <node concept="3EZMnI" id="4ReOe_jCavw" role="2wV5jI">
      <node concept="l2Vlx" id="4ReOe_jCavx" role="2iSdaV" />
      <node concept="3F0ifn" id="4ReOe_jCavy" role="3EZMnx">
        <property role="3F0ifm" value="enum" />
        <node concept="VechU" id="4ReOe_jIFtP" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F0A7n" id="4ReOe_jCavz" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="4ReOe_jCav$" role="3EZMnx">
        <property role="3F0ifm" value="{" />
      </node>
      <node concept="3F2HdR" id="4ReOe_jCav_" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jBXSR" resolve="values" />
        <node concept="l2Vlx" id="4ReOe_jCavB" role="2czzBx" />
        <node concept="pVoyu" id="4ReOe_jCavC" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="lj46D" id="4ReOe_jCavD" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="pj6Ft" id="4ReOe_jCavE" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F0ifn" id="4ReOe_jCavF" role="3EZMnx">
        <property role="3F0ifm" value="}" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_jBYiY">
    <property role="TrG5h" value="EnumValue_Editor" />
    <ref role="1XX52x" to="s7x:4ReOe_jBXSO" resolve="EnumValue" />
    <node concept="3EZMnI" id="4ReOe_jBYiZ" role="2wV5jI">
      <node concept="l2Vlx" id="4ReOe_jBYj0" role="2iSdaV" />
      <node concept="3F0A7n" id="4ReOe_jBYj1" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        <node concept="VechU" id="4ReOe_jIFud" role="3F10Kt">
          <property role="Vb096" value="g1_qVrt/darkMagenta" />
        </node>
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_jCJYn">
    <ref role="1XX52x" to="s7x:4ReOe_jCyX8" resolve="ComparisonExpression" />
    <node concept="3EZMnI" id="4ReOe_jCJZn" role="2wV5jI">
      <node concept="3F0ifn" id="4ReOe_jCJZo" role="3EZMnx">
        <property role="3F0ifm" value="(" />
        <node concept="11LMrY" id="4ReOe_jIFsU" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F1sOY" id="4ReOe_jCJZp" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jCyXc" resolve="left" />
      </node>
      <node concept="3F0A7n" id="4ReOe_jCJZr" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jCyXb" resolve="operator" />
        <node concept="VechU" id="4ReOe_jIFtS" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F1sOY" id="4ReOe_jCJZt" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jCyXd" resolve="right" />
      </node>
      <node concept="3F0ifn" id="4ReOe_jCJZu" role="3EZMnx">
        <property role="3F0ifm" value=")" />
        <node concept="11L4FC" id="4ReOe_jIFsX" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="l2Vlx" id="4ReOe_jCJZv" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_jCJYF">
    <ref role="1XX52x" to="s7x:4ReOe_jCyX9" resolve="LogicalExpression" />
    <node concept="3EZMnI" id="4ReOe_jCJZy" role="2wV5jI">
      <node concept="3F0ifn" id="4ReOe_jCJZz" role="3EZMnx">
        <property role="3F0ifm" value="(" />
        <node concept="11LMrY" id="4ReOe_jIFt0" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="3F1sOY" id="4ReOe_jCJZ$" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jCyXf" resolve="left" />
      </node>
      <node concept="3F0A7n" id="4ReOe_jCJZA" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jCyXe" resolve="operator" />
        <node concept="VechU" id="4ReOe_jIFtV" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F1sOY" id="4ReOe_jCJZC" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jCyXg" resolve="right" />
      </node>
      <node concept="3F0ifn" id="4ReOe_jCJZD" role="3EZMnx">
        <property role="3F0ifm" value=")" />
        <node concept="11L4FC" id="4ReOe_jIFt3" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="l2Vlx" id="4ReOe_jCJZE" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_jCJYZ">
    <ref role="1XX52x" to="s7x:4ReOe_jCyXa" resolve="NotExpression" />
    <node concept="3EZMnI" id="4ReOe_jCJZH" role="2wV5jI">
      <node concept="3F0ifn" id="4ReOe_jCJZI" role="3EZMnx">
        <property role="3F0ifm" value="NOT (" />
        <node concept="11LMrY" id="4ReOe_jIFt6" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
        <node concept="VechU" id="4ReOe_jIFtY" role="3F10Kt">
          <property role="Vb096" value="g1_eI4o/darkBlue" />
        </node>
      </node>
      <node concept="3F1sOY" id="4ReOe_jCJZJ" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jCyXh" resolve="operand" />
      </node>
      <node concept="3F0ifn" id="4ReOe_jCJZK" role="3EZMnx">
        <property role="3F0ifm" value=")" />
        <node concept="11L4FC" id="4ReOe_jIFt9" role="3F10Kt">
          <property role="VOm3f" value="true" />
        </node>
      </node>
      <node concept="l2Vlx" id="4ReOe_jCJZL" role="2iSdaV" />
    </node>
  </node>
</model>


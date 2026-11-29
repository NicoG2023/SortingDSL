<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:09a2725c-c4f8-406c-9b21-17d5a24a27e0(sortingdsl.editor)">
  <persistence version="9" />
  <languages>
    <use id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor" version="15" />
    <use id="aee9cad2-acd4-4608-aef2-0004f6a1cdbd" name="jetbrains.mps.lang.actions" version="4" />
    <devkit ref="fbc25dd2-5da4-483a-8b19-70928e1b62d7(jetbrains.mps.devkit.general-purpose)" />
  </languages>
  <imports>
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" />
    <import index="s7x" ref="r:4e977bc6-b449-41a3-9d94-2b3a50da8882(sortingdsl.structure)" />
  </imports>
  <registry>
    <language id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor">
      <concept id="1071666914219" name="jetbrains.mps.lang.editor.structure.ConceptEditorDeclaration" flags="ig" index="24kQdi" />
      <concept id="1140524381322" name="jetbrains.mps.lang.editor.structure.CellModel_ListWithRole" flags="ng" index="2czfm3">
        <child id="1140524464360" name="cellLayout" index="2czzBx" />
      </concept>
      <concept id="1106270549637" name="jetbrains.mps.lang.editor.structure.CellLayout_Horizontal" flags="nn" index="2iRfu4" />
      <concept id="1106270571710" name="jetbrains.mps.lang.editor.structure.CellLayout_Vertical" flags="nn" index="2iRkQZ" />
      <concept id="1237303669825" name="jetbrains.mps.lang.editor.structure.CellLayout_Indent" flags="nn" index="l2Vlx" />
      <concept id="1237307900041" name="jetbrains.mps.lang.editor.structure.IndentLayoutIndentStyleClassItem" flags="ln" index="lj46D" />
      <concept id="1237375020029" name="jetbrains.mps.lang.editor.structure.IndentLayoutNewLineChildrenStyleClassItem" flags="ln" index="pj6Ft" />
      <concept id="1237385578942" name="jetbrains.mps.lang.editor.structure.IndentLayoutOnNewLineStyleClassItem" flags="ln" index="pVoyu" />
      <concept id="1080736578640" name="jetbrains.mps.lang.editor.structure.BaseEditorComponent" flags="ig" index="2wURMF">
        <child id="1080736633877" name="cellModel" index="2wV5jI" />
      </concept>
      <concept id="1239814640496" name="jetbrains.mps.lang.editor.structure.CellLayout_VerticalGrid" flags="nn" index="2EHx9g" />
      <concept id="1186414536763" name="jetbrains.mps.lang.editor.structure.BooleanStyleSheetItem" flags="ln" index="VOi$J">
        <property id="1186414551515" name="flag" index="VOm3f" />
      </concept>
      <concept id="1186414928363" name="jetbrains.mps.lang.editor.structure.SelectableStyleSheetItem" flags="ln" index="VPM3Z" />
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
      <concept id="1166049232041" name="jetbrains.mps.lang.editor.structure.AbstractComponent" flags="ng" index="1XWOmA">
        <reference id="1166049300910" name="conceptDeclaration" index="1XX52x" />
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
          <property role="3F0ifm" value="sorting system " />
        </node>
        <node concept="3F0A7n" id="4ReOe_j$tMM" role="3EZMnx">
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
      </node>
      <node concept="3EZMnI" id="4ReOe_j$tMN" role="3EZMnx">
        <node concept="l2Vlx" id="4ReOe_j$tMQ" role="2iSdaV" />
        <node concept="3F0ifn" id="4ReOe_j$tMR" role="3EZMnx">
          <property role="3F0ifm" value="attributes {" />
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
        </node>
        <node concept="3EZMnI" id="4ReOe_jAyZt" role="3EZMnx">
          <node concept="VPM3Z" id="4ReOe_jAyZu" role="3F10Kt" />
          <node concept="2EHx9g" id="4ReOe_jB3W$" role="2iSdaV" />
          <node concept="3EZMnI" id="4ReOe_jAqKz" role="3EZMnx">
            <node concept="VPM3Z" id="4ReOe_jAqK$" role="3F10Kt" />
            <node concept="2iRfu4" id="4ReOe_jAqKA" role="2iSdaV" />
            <node concept="3F0ifn" id="4ReOe_jAqKB" role="3EZMnx">
              <property role="3F0ifm" value="Rule" />
            </node>
            <node concept="3F0ifn" id="4ReOe_jBkqJ" role="3EZMnx">
              <property role="3F0ifm" value="    " />
            </node>
            <node concept="3F0ifn" id="4ReOe_jAqKC" role="3EZMnx">
              <property role="3F0ifm" value="Condition" />
            </node>
            <node concept="3F0ifn" id="4ReOe_jBkqM" role="3EZMnx">
              <property role="3F0ifm" value="    " />
            </node>
            <node concept="3F0ifn" id="4ReOe_jAqKD" role="3EZMnx">
              <property role="3F0ifm" value="Target zone" />
            </node>
          </node>
          <node concept="3F2HdR" id="4ReOe_j$tNk" role="3EZMnx">
            <ref role="1NtTu8" to="s7x:4ReOe_jzW7b" resolve="rules" />
            <node concept="2iRkQZ" id="4ReOe_jBPBO" role="2czzBx" />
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
        <property role="3F0ifm" value="boolean " />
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
        <property role="3F0ifm" value="zone " />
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
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_j$7_e">
    <property role="TrG5h" value="Literal_Editor" />
    <ref role="1XX52x" to="s7x:4ReOe_jzW78" resolve="Literal" />
    <node concept="3EZMnI" id="4ReOe_j$tMA" role="2wV5jI">
      <node concept="l2Vlx" id="4ReOe_j$tMB" role="2iSdaV" />
      <node concept="3F0A7n" id="4ReOe_j$tMC" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jzW7l" resolve="booleanValue" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_jBYiC">
    <property role="TrG5h" value="IntegerAttribute_Editor" />
    <ref role="1XX52x" to="s7x:4ReOe_jBXSM" resolve="IntegerAttribute" />
    <node concept="3EZMnI" id="4ReOe_jBYiD" role="2wV5jI">
      <node concept="l2Vlx" id="4ReOe_jBYiE" role="2iSdaV" />
      <node concept="3F0ifn" id="4ReOe_jBYiF" role="3EZMnx">
        <property role="3F0ifm" value="integer " />
      </node>
      <node concept="3F0A7n" id="4ReOe_jBYiG" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="4ReOe_jBYiH" role="3EZMnx">
        <property role="3F0ifm" value=" [" />
      </node>
      <node concept="3F0A7n" id="4ReOe_jBYiI" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jBXSP" resolve="min" />
      </node>
      <node concept="3F0ifn" id="4ReOe_jBYiJ" role="3EZMnx">
        <property role="3F0ifm" value=".." />
      </node>
      <node concept="3F0A7n" id="4ReOe_jBYiK" role="3EZMnx">
        <ref role="1NtTu8" to="s7x:4ReOe_jBXSQ" resolve="max" />
      </node>
      <node concept="3F0ifn" id="4ReOe_jBYiL" role="3EZMnx">
        <property role="3F0ifm" value="]" />
      </node>
    </node>
  </node>
  <node concept="24kQdi" id="4ReOe_jBYiM">
    <property role="TrG5h" value="EnumAttribute_Editor" />
    <ref role="1XX52x" to="s7x:4ReOe_jBXSN" resolve="EnumAttribute" />
    <node concept="3EZMnI" id="4ReOe_jCavw" role="2wV5jI">
      <node concept="l2Vlx" id="4ReOe_jCavx" role="2iSdaV" />
      <node concept="3F0ifn" id="4ReOe_jCavy" role="3EZMnx">
        <property role="3F0ifm" value="enum " />
      </node>
      <node concept="3F0A7n" id="4ReOe_jCavz" role="3EZMnx">
        <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
      </node>
      <node concept="3F0ifn" id="4ReOe_jCav$" role="3EZMnx">
        <property role="3F0ifm" value=" {" />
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
      </node>
    </node>
  </node>
</model>


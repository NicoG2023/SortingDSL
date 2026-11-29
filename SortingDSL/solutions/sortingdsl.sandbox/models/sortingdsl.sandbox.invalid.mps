<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:c5735fdb-48fe-4461-b89c-322ecbae9f99(sortingdsl.sandbox.invalid)">
  <persistence version="9" />
  <languages>
    <use id="9bf2b397-617e-45f3-889f-5e87e67f57b2" name="sortingdsl" version="0" />
  </languages>
  <imports>
    <import index="qr7r" ref="r:5c2dec77-b1c4-4b4b-a808-5e675207431c(sortingdsl.sandbox.demo)" />
  </imports>
  <registry>
    <language id="9bf2b397-617e-45f3-889f-5e87e67f57b2" name="sortingdsl">
      <concept id="5606648286670733768" name="sortingdsl.structure.Literal" flags="ng" index="ugh4x">
        <property id="5606648286670733779" name="kind" index="ugh4U" />
        <property id="5606648286670733781" name="booleanValue" index="ugh4W" />
        <reference id="5606648286671943959" name="enumValue" index="ureBY" />
      </concept>
      <concept id="5606648286670733761" name="sortingdsl.structure.SortingSystem" flags="ng" index="ugh4C">
        <child id="5606648286670733769" name="attributes" index="ugh4w" />
        <child id="5606648286670733771" name="rules" index="ugh4y" />
        <child id="5606648286670733770" name="zones" index="ugh4z" />
      </concept>
      <concept id="5606648286670733763" name="sortingdsl.structure.BooleanAttribute" flags="ng" index="ugh4E" />
      <concept id="5606648286670733765" name="sortingdsl.structure.ClassificationRule" flags="ng" index="ugh4G">
        <reference id="5606648286670733776" name="target" index="ugh4T" />
        <child id="5606648286670733775" name="condition" index="ugh4A" />
      </concept>
      <concept id="5606648286670733764" name="sortingdsl.structure.SortingZone" flags="ng" index="ugh4H" />
      <concept id="5606648286670733767" name="sortingdsl.structure.AttributeReference" flags="ng" index="ugh4I">
        <reference id="5606648286670733778" name="attribute" index="ugh4V" />
      </concept>
      <concept id="5606648286671789619" name="sortingdsl.structure.EnumAttribute" flags="ng" index="ukgVq">
        <child id="5606648286671789623" name="values" index="ukgVu" />
      </concept>
      <concept id="5606648286671789618" name="sortingdsl.structure.IntegerAttribute" flags="ng" index="ukgVr">
        <property id="5606648286671789621" name="min" index="ukgVs" />
        <property id="5606648286671789622" name="max" index="ukgVv" />
      </concept>
      <concept id="5606648286671789620" name="sortingdsl.structure.EnumValue" flags="ng" index="ukgVt" />
      <concept id="5606648286671941448" name="sortingdsl.structure.ComparisonExpression" flags="ng" index="urfYx">
        <child id="5606648286671941453" name="right" index="urfY$" />
        <child id="5606648286671941452" name="left" index="urfY_" />
      </concept>
      <concept id="5606648286671941450" name="sortingdsl.structure.NotExpression" flags="ng" index="urfYz">
        <child id="5606648286671941457" name="operand" index="urfYS" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="ugh4C" id="6AhciV62BBj">
    <property role="TrG5h" value="InvalidDeclarations" />
    <node concept="ukgVr" id="6AhciV62BBk" role="ugh4w">
      <property role="TrG5h" value="duplicate" />
      <property role="ukgVs" value="10" />
      <property role="ukgVv" value="1" />
    </node>
    <node concept="ugh4E" id="6AhciV62BBl" role="ugh4w">
      <property role="TrG5h" value="duplicate" />
    </node>
    <node concept="ukgVq" id="6AhciV62BBm" role="ugh4w">
      <property role="TrG5h" value="mode" />
      <node concept="ukgVt" id="6AhciV62BBn" role="ukgVu">
        <property role="TrG5h" value="ON" />
      </node>
      <node concept="ukgVt" id="6AhciV62BBo" role="ukgVu">
        <property role="TrG5h" value="ON" />
      </node>
    </node>
    <node concept="ugh4H" id="6AhciV62BBp" role="ugh4z">
      <property role="TrG5h" value="Zone" />
    </node>
  </node>
  <node concept="ugh4C" id="6AhciV62BBq">
    <property role="TrG5h" value="InvalidReferences" />
    <node concept="ugh4E" id="6AhciV62BBr" role="ugh4w">
      <property role="TrG5h" value="localFlag" />
    </node>
    <node concept="ukgVq" id="6AhciV62BBs" role="ugh4w">
      <property role="TrG5h" value="localMode" />
      <node concept="ukgVt" id="6AhciV62BBt" role="ukgVu">
        <property role="TrG5h" value="LOCAL" />
      </node>
    </node>
    <node concept="ugh4H" id="6AhciV62BBu" role="ugh4z">
      <property role="TrG5h" value="LocalZone" />
    </node>
    <node concept="ugh4G" id="6AhciV62BBv" role="ugh4y">
      <property role="TrG5h" value="ForeignAttribute" />
      <ref role="ugh4T" node="6AhciV62BBu" resolve="LocalZone" />
      <node concept="ugh4I" id="6AhciV62BBw" role="ugh4A">
        <ref role="ugh4V" to="qr7r:4ReOe_jBYj6" resolve="fragile" />
      </node>
    </node>
    <node concept="ugh4G" id="6AhciV62BBx" role="ugh4y">
      <property role="TrG5h" value="ForeignZone" />
      <ref role="ugh4T" to="qr7r:4ReOe_jBYje" resolve="Standard" />
      <node concept="ugh4x" id="6AhciV62BBy" role="ugh4A">
        <property role="ugh4W" value="true" />
      </node>
    </node>
    <node concept="ugh4G" id="6AhciV62BBz" role="ugh4y">
      <property role="TrG5h" value="ForeignEnumValueInactive" />
      <ref role="ugh4T" node="6AhciV62BBu" resolve="LocalZone" />
      <node concept="urfYx" id="6AhciV62BRc" role="ugh4A">
        <node concept="ugh4x" id="6AhciV62BRd" role="urfY_">
          <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
          <ref role="ureBY" to="qr7r:4ReOe_jCJZT" resolve="INTERNATIONAL" />
        </node>
        <node concept="ugh4x" id="6AhciV62BRe" role="urfY$">
          <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
          <ref role="ureBY" to="qr7r:4ReOe_jCJZT" resolve="INTERNATIONAL" />
        </node>
      </node>
    </node>
  </node>
  <node concept="ugh4C" id="6AhciV62BB_">
    <property role="TrG5h" value="InvalidExpressions" />
    <node concept="ukgVr" id="6AhciV62BBA" role="ugh4w">
      <property role="TrG5h" value="weight" />
      <property role="ukgVs" value="0" />
      <property role="ukgVv" value="10" />
    </node>
    <node concept="ugh4E" id="6AhciV62BBB" role="ugh4w">
      <property role="TrG5h" value="flag" />
    </node>
    <node concept="ukgVq" id="6AhciV62BBC" role="ugh4w">
      <property role="TrG5h" value="destinationLocal" />
      <node concept="ukgVt" id="6AhciV62BBD" role="ukgVu">
        <property role="TrG5h" value="LOCAL" />
      </node>
    </node>
    <node concept="ukgVq" id="6AhciV62BBE" role="ugh4w">
      <property role="TrG5h" value="priorityHigh" />
      <node concept="ukgVt" id="6AhciV62BBF" role="ukgVu">
        <property role="TrG5h" value="HIGH" />
      </node>
    </node>
    <node concept="ugh4H" id="6AhciV62BBG" role="ugh4z">
      <property role="TrG5h" value="Zone" />
    </node>
    <node concept="ugh4G" id="6AhciV62BBH" role="ugh4y">
      <property role="TrG5h" value="IntEqualsBool" />
      <ref role="ugh4T" node="6AhciV62BBG" resolve="Zone" />
      <node concept="urfYx" id="6AhciV62BBI" role="ugh4A">
        <node concept="ugh4I" id="6AhciV62BBJ" role="urfY_">
          <ref role="ugh4V" node="6AhciV62BBA" resolve="weight" />
        </node>
        <node concept="ugh4x" id="6AhciV62BBK" role="urfY$">
          <property role="ugh4W" value="true" />
        </node>
      </node>
    </node>
    <node concept="ugh4G" id="6AhciV62BBL" role="ugh4y">
      <property role="TrG5h" value="NotInteger" />
      <ref role="ugh4T" node="6AhciV62BBG" resolve="Zone" />
      <node concept="urfYz" id="6AhciV62BBM" role="ugh4A">
        <node concept="ugh4I" id="6AhciV62BBN" role="urfYS">
          <ref role="ugh4V" node="6AhciV62BBA" resolve="weight" />
        </node>
      </node>
    </node>
    <node concept="ugh4G" id="6AhciV62BBO" role="ugh4y">
      <property role="TrG5h" value="DifferentEnums" />
      <ref role="ugh4T" node="6AhciV62BBG" resolve="Zone" />
      <node concept="urfYx" id="6AhciV62BBP" role="ugh4A">
        <node concept="ugh4x" id="6AhciV62BBQ" role="urfY_">
          <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
          <ref role="ureBY" node="6AhciV62BBD" resolve="LOCAL" />
        </node>
        <node concept="ugh4x" id="6AhciV62BBR" role="urfY$">
          <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
          <ref role="ureBY" node="6AhciV62BBF" resolve="HIGH" />
        </node>
      </node>
    </node>
    <node concept="ugh4G" id="6AhciV62BBS" role="ugh4y">
      <property role="TrG5h" value="NonBooleanCondition" />
      <ref role="ugh4T" node="6AhciV62BBG" resolve="Zone" />
      <node concept="ugh4I" id="6AhciV62BBT" role="ugh4A">
        <ref role="ugh4V" node="6AhciV62BBA" resolve="weight" />
      </node>
    </node>
  </node>
</model>


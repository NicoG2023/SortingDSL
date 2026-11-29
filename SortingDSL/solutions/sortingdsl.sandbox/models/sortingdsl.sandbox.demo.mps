<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:5c2dec77-b1c4-4b4b-a808-5e675207431c(sortingdsl.sandbox.demo)">
  <persistence version="9" />
  <languages>
    <use id="9bf2b397-617e-45f3-889f-5e87e67f57b2" name="sortingdsl" version="0" />
  </languages>
  <imports />
  <registry>
    <language id="9bf2b397-617e-45f3-889f-5e87e67f57b2" name="sortingdsl">
      <concept id="5606648286670733768" name="sortingdsl.structure.Literal" flags="ng" index="ugh4x">
        <property id="5606648286670733781" name="booleanValue" index="ugh4W" />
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
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="ugh4C" id="4ReOe_j$7Aj">
    <property role="TrG5h" value="TestSystem" />
    <node concept="ugh4E" id="4ReOe_j$7Ak" role="ugh4w">
      <property role="TrG5h" value="fragile" />
    </node>
    <node concept="ugh4H" id="4ReOe_j$7Al" role="ugh4z">
      <property role="TrG5h" value="Standard" />
    </node>
    <node concept="ugh4H" id="4ReOe_j$7Am" role="ugh4z">
      <property role="TrG5h" value="Special" />
    </node>
    <node concept="ugh4G" id="4ReOe_j$7An" role="ugh4y">
      <property role="TrG5h" value="R1" />
      <ref role="ugh4T" node="4ReOe_j$7Am" resolve="Special" />
      <node concept="ugh4I" id="4ReOe_j$7Ao" role="ugh4A">
        <ref role="ugh4V" node="4ReOe_j$7Ak" resolve="fragile" />
      </node>
    </node>
    <node concept="ugh4G" id="4ReOe_j$7Ap" role="ugh4y">
      <property role="TrG5h" value="R2" />
      <ref role="ugh4T" node="4ReOe_j$7Al" resolve="Standard" />
      <node concept="ugh4x" id="4ReOe_j$7Aq" role="ugh4A">
        <property role="ugh4W" value="true" />
      </node>
    </node>
  </node>
  <node concept="ugh4C" id="4ReOe_jBYj4">
    <property role="TrG5h" value="AttributeDemo" />
    <node concept="ukgVr" id="4ReOe_jBYj5" role="ugh4w">
      <property role="TrG5h" value="weight" />
      <property role="ukgVs" value="1" />
      <property role="ukgVv" value="30" />
    </node>
    <node concept="ugh4E" id="4ReOe_jBYj6" role="ugh4w">
      <property role="TrG5h" value="fragile" />
    </node>
    <node concept="ukgVq" id="4ReOe_jBYj7" role="ugh4w">
      <property role="TrG5h" value="destination" />
      <node concept="ukgVt" id="4ReOe_jBYj8" role="ukgVu">
        <property role="TrG5h" value="LOCAL" />
      </node>
      <node concept="ukgVt" id="4ReOe_jBYj9" role="ukgVu">
        <property role="TrG5h" value="INTERNATIONAL" />
      </node>
    </node>
    <node concept="ukgVq" id="4ReOe_jBYja" role="ugh4w">
      <property role="TrG5h" value="priority" />
      <node concept="ukgVt" id="4ReOe_jBYjb" role="ukgVu">
        <property role="TrG5h" value="LOW" />
      </node>
      <node concept="ukgVt" id="4ReOe_jBYjc" role="ukgVu">
        <property role="TrG5h" value="MEDIUM" />
      </node>
      <node concept="ukgVt" id="4ReOe_jBYjd" role="ukgVu">
        <property role="TrG5h" value="HIGH" />
      </node>
    </node>
    <node concept="ugh4H" id="4ReOe_jBYje" role="ugh4z">
      <property role="TrG5h" value="Standard" />
    </node>
    <node concept="ugh4H" id="4ReOe_jBYjf" role="ugh4z">
      <property role="TrG5h" value="Heavy" />
    </node>
    <node concept="ugh4H" id="4ReOe_jBYjg" role="ugh4z">
      <property role="TrG5h" value="Express" />
    </node>
    <node concept="ugh4H" id="4ReOe_jBYjh" role="ugh4z">
      <property role="TrG5h" value="Special" />
    </node>
  </node>
</model>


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
        <property id="5606648286670733779" name="kind" index="ugh4U" />
        <property id="5606648286670733781" name="booleanValue" index="ugh4W" />
        <property id="5606648286670733780" name="integerValue" index="ugh4X" />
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
      <concept id="5606648286671941449" name="sortingdsl.structure.LogicalExpression" flags="ng" index="urfYw">
        <property id="5606648286671941454" name="operator" index="urfYB" />
        <child id="5606648286671941455" name="left" index="urfYA" />
        <child id="5606648286671941456" name="right" index="urfYT" />
      </concept>
      <concept id="5606648286671941448" name="sortingdsl.structure.ComparisonExpression" flags="ng" index="urfYx">
        <property id="5606648286671941451" name="operator" index="urfYy" />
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
  <node concept="ugh4C" id="4ReOe_jCJZO">
    <property role="TrG5h" value="ExpressionDemo" />
    <node concept="ukgVr" id="4ReOe_jCJZP" role="ugh4w">
      <property role="TrG5h" value="weight" />
      <property role="ukgVs" value="1" />
      <property role="ukgVv" value="30" />
    </node>
    <node concept="ugh4E" id="4ReOe_jCJZQ" role="ugh4w">
      <property role="TrG5h" value="fragile" />
    </node>
    <node concept="ukgVq" id="4ReOe_jCJZR" role="ugh4w">
      <property role="TrG5h" value="destination" />
      <node concept="ukgVt" id="4ReOe_jCJZS" role="ukgVu">
        <property role="TrG5h" value="LOCAL" />
      </node>
      <node concept="ukgVt" id="4ReOe_jCJZT" role="ukgVu">
        <property role="TrG5h" value="INTERNATIONAL" />
      </node>
    </node>
    <node concept="ukgVq" id="4ReOe_jCJZU" role="ugh4w">
      <property role="TrG5h" value="priority" />
      <node concept="ukgVt" id="4ReOe_jCJZV" role="ukgVu">
        <property role="TrG5h" value="LOW" />
      </node>
      <node concept="ukgVt" id="4ReOe_jCJZW" role="ukgVu">
        <property role="TrG5h" value="MEDIUM" />
      </node>
      <node concept="ukgVt" id="4ReOe_jCJZX" role="ukgVu">
        <property role="TrG5h" value="HIGH" />
      </node>
    </node>
    <node concept="ugh4H" id="4ReOe_jCJZY" role="ugh4z">
      <property role="TrG5h" value="Standard" />
    </node>
    <node concept="ugh4H" id="4ReOe_jCJZZ" role="ugh4z">
      <property role="TrG5h" value="Heavy" />
    </node>
    <node concept="ugh4H" id="4ReOe_jCK00" role="ugh4z">
      <property role="TrG5h" value="Express" />
    </node>
    <node concept="ugh4H" id="4ReOe_jCK01" role="ugh4z">
      <property role="TrG5h" value="Special" />
    </node>
    <node concept="ugh4G" id="4ReOe_jCK02" role="ugh4y">
      <property role="TrG5h" value="R1" />
      <ref role="ugh4T" node="4ReOe_jCJZY" resolve="Standard" />
      <node concept="urfYw" id="4ReOe_jCK03" role="ugh4A">
        <node concept="urfYx" id="4ReOe_jCK04" role="urfYA">
          <property role="urfYy" value="390sruKEbDp/LE" />
          <node concept="ugh4I" id="4ReOe_jCK05" role="urfY_">
            <ref role="ugh4V" node="4ReOe_jCJZP" resolve="weight" />
          </node>
          <node concept="ugh4x" id="4ReOe_jCK06" role="urfY$">
            <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
            <property role="ugh4X" value="10" />
          </node>
        </node>
        <node concept="urfYx" id="4ReOe_jCK07" role="urfYT">
          <node concept="ugh4I" id="4ReOe_jCK08" role="urfY_">
            <ref role="ugh4V" node="4ReOe_jCJZR" resolve="destination" />
          </node>
          <node concept="ugh4x" id="4ReOe_jCK09" role="urfY$">
            <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
            <ref role="ureBY" node="4ReOe_jCJZS" resolve="LOCAL" />
          </node>
        </node>
      </node>
    </node>
    <node concept="ugh4G" id="4ReOe_jCK0a" role="ugh4y">
      <property role="TrG5h" value="R2" />
      <ref role="ugh4T" node="4ReOe_jCJZZ" resolve="Heavy" />
      <node concept="urfYw" id="4ReOe_jCK0b" role="ugh4A">
        <node concept="urfYx" id="4ReOe_jCK0c" role="urfYA">
          <property role="urfYy" value="2G88MBfMABC/GT" />
          <node concept="ugh4I" id="4ReOe_jCK0d" role="urfY_">
            <ref role="ugh4V" node="4ReOe_jCJZP" resolve="weight" />
          </node>
          <node concept="ugh4x" id="4ReOe_jCK0e" role="urfY$">
            <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
            <property role="ugh4X" value="10" />
          </node>
        </node>
        <node concept="urfYz" id="4ReOe_jCK0f" role="urfYT">
          <node concept="ugh4I" id="4ReOe_jCK0g" role="urfYS">
            <ref role="ugh4V" node="4ReOe_jCJZQ" resolve="fragile" />
          </node>
        </node>
      </node>
    </node>
    <node concept="ugh4G" id="4ReOe_jCK0h" role="ugh4y">
      <property role="TrG5h" value="R3" />
      <ref role="ugh4T" node="4ReOe_jCK00" resolve="Express" />
      <node concept="urfYw" id="4ReOe_jCK0i" role="ugh4A">
        <node concept="urfYx" id="4ReOe_jCK0j" role="urfYA">
          <property role="urfYy" value="6BEgnLIWxmy/GE" />
          <node concept="ugh4I" id="4ReOe_jCK0k" role="urfY_">
            <ref role="ugh4V" node="4ReOe_jCJZP" resolve="weight" />
          </node>
          <node concept="ugh4x" id="4ReOe_jCK0l" role="urfY$">
            <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
            <property role="ugh4X" value="1" />
          </node>
        </node>
        <node concept="urfYx" id="4ReOe_jCK0m" role="urfYT">
          <property role="urfYy" value="XdDXjLuOOZ/LT" />
          <node concept="ugh4I" id="4ReOe_jCK0n" role="urfY_">
            <ref role="ugh4V" node="4ReOe_jCJZP" resolve="weight" />
          </node>
          <node concept="ugh4x" id="4ReOe_jCK0o" role="urfY$">
            <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
            <property role="ugh4X" value="30" />
          </node>
        </node>
      </node>
    </node>
    <node concept="ugh4G" id="4ReOe_jCK0p" role="ugh4y">
      <property role="TrG5h" value="R4" />
      <ref role="ugh4T" node="4ReOe_jCK01" resolve="Special" />
      <node concept="urfYw" id="4ReOe_jCK0q" role="ugh4A">
        <property role="urfYB" value="7qFZH0JVTU8/OR" />
        <node concept="urfYx" id="4ReOe_jCK0r" role="urfYA">
          <node concept="ugh4I" id="4ReOe_jCK0s" role="urfY_">
            <ref role="ugh4V" node="4ReOe_jCJZP" resolve="weight" />
          </node>
          <node concept="ugh4x" id="4ReOe_jCK0t" role="urfY$">
            <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
            <property role="ugh4X" value="30" />
          </node>
        </node>
        <node concept="urfYx" id="4ReOe_jCK0u" role="urfYT">
          <property role="urfYy" value="1AqBG_tzecP/NE" />
          <node concept="ugh4I" id="4ReOe_jCK0v" role="urfY_">
            <ref role="ugh4V" node="4ReOe_jCJZU" resolve="priority" />
          </node>
          <node concept="ugh4x" id="4ReOe_jCK0w" role="urfY$">
            <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
            <ref role="ureBY" node="4ReOe_jCJZV" resolve="LOW" />
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="ugh4C" id="4ReOe_jFzLT">
    <property role="TrG5h" value="DistributionCenter" />
    <node concept="ukgVr" id="4ReOe_jFzLU" role="ugh4w">
      <property role="TrG5h" value="weight" />
      <property role="ukgVs" value="1" />
      <property role="ukgVv" value="30" />
    </node>
    <node concept="ugh4E" id="4ReOe_jFzLV" role="ugh4w">
      <property role="TrG5h" value="fragile" />
    </node>
    <node concept="ukgVq" id="4ReOe_jFzLW" role="ugh4w">
      <property role="TrG5h" value="destination" />
      <node concept="ukgVt" id="4ReOe_jFzLX" role="ukgVu">
        <property role="TrG5h" value="LOCAL" />
      </node>
      <node concept="ukgVt" id="4ReOe_jFzLY" role="ukgVu">
        <property role="TrG5h" value="INTERNATIONAL" />
      </node>
    </node>
    <node concept="ugh4H" id="4ReOe_jFzLZ" role="ugh4z">
      <property role="TrG5h" value="Standard" />
    </node>
    <node concept="ugh4H" id="4ReOe_jFzM0" role="ugh4z">
      <property role="TrG5h" value="Heavy" />
    </node>
    <node concept="ugh4H" id="4ReOe_jFzM1" role="ugh4z">
      <property role="TrG5h" value="Express" />
    </node>
    <node concept="ugh4H" id="4ReOe_jFzM2" role="ugh4z">
      <property role="TrG5h" value="Special" />
    </node>
    <node concept="ugh4G" id="4ReOe_jFzM3" role="ugh4y">
      <property role="TrG5h" value="R1" />
      <ref role="ugh4T" node="4ReOe_jFzLZ" resolve="Standard" />
      <node concept="urfYw" id="4ReOe_jFzM4" role="ugh4A">
        <node concept="urfYw" id="4ReOe_jFzM5" role="urfYA">
          <node concept="urfYx" id="4ReOe_jFzM6" role="urfYA">
            <property role="urfYy" value="390sruKEbDp/LE" />
            <node concept="ugh4I" id="4ReOe_jFzM7" role="urfY_">
              <ref role="ugh4V" node="4ReOe_jFzLU" resolve="weight" />
            </node>
            <node concept="ugh4x" id="4ReOe_jFzM8" role="urfY$">
              <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
              <property role="ugh4X" value="10" />
            </node>
          </node>
          <node concept="urfYx" id="4ReOe_jFzM9" role="urfYT">
            <node concept="ugh4I" id="4ReOe_jFzMa" role="urfY_">
              <ref role="ugh4V" node="4ReOe_jFzLW" resolve="destination" />
            </node>
            <node concept="ugh4x" id="4ReOe_jFzMb" role="urfY$">
              <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
              <ref role="ureBY" node="4ReOe_jFzLX" resolve="LOCAL" />
            </node>
          </node>
        </node>
        <node concept="urfYz" id="4ReOe_jFzMc" role="urfYT">
          <node concept="ugh4I" id="4ReOe_jFzMd" role="urfYS">
            <ref role="ugh4V" node="4ReOe_jFzLV" resolve="fragile" />
          </node>
        </node>
      </node>
    </node>
    <node concept="ugh4G" id="4ReOe_jFzMe" role="ugh4y">
      <property role="TrG5h" value="R2" />
      <ref role="ugh4T" node="4ReOe_jFzM0" resolve="Heavy" />
      <node concept="urfYw" id="4ReOe_jFzMf" role="ugh4A">
        <node concept="urfYw" id="4ReOe_jFzMg" role="urfYA">
          <node concept="urfYx" id="4ReOe_jFzMh" role="urfYA">
            <property role="urfYy" value="2G88MBfMABC/GT" />
            <node concept="ugh4I" id="4ReOe_jFzMi" role="urfY_">
              <ref role="ugh4V" node="4ReOe_jFzLU" resolve="weight" />
            </node>
            <node concept="ugh4x" id="4ReOe_jFzMj" role="urfY$">
              <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
              <property role="ugh4X" value="10" />
            </node>
          </node>
          <node concept="urfYx" id="4ReOe_jFzMk" role="urfYT">
            <node concept="ugh4I" id="4ReOe_jFzMl" role="urfY_">
              <ref role="ugh4V" node="4ReOe_jFzLW" resolve="destination" />
            </node>
            <node concept="ugh4x" id="4ReOe_jFzMm" role="urfY$">
              <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
              <ref role="ureBY" node="4ReOe_jFzLX" resolve="LOCAL" />
            </node>
          </node>
        </node>
        <node concept="urfYz" id="4ReOe_jFzMn" role="urfYT">
          <node concept="ugh4I" id="4ReOe_jFzMo" role="urfYS">
            <ref role="ugh4V" node="4ReOe_jFzLV" resolve="fragile" />
          </node>
        </node>
      </node>
    </node>
    <node concept="ugh4G" id="4ReOe_jFzMp" role="ugh4y">
      <property role="TrG5h" value="R3" />
      <ref role="ugh4T" node="4ReOe_jFzM1" resolve="Express" />
      <node concept="urfYw" id="4ReOe_jFzMq" role="ugh4A">
        <node concept="urfYx" id="4ReOe_jFzMr" role="urfYA">
          <node concept="ugh4I" id="4ReOe_jFzMs" role="urfY_">
            <ref role="ugh4V" node="4ReOe_jFzLW" resolve="destination" />
          </node>
          <node concept="ugh4x" id="4ReOe_jFzMt" role="urfY$">
            <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
            <ref role="ureBY" node="4ReOe_jFzLY" resolve="INTERNATIONAL" />
          </node>
        </node>
        <node concept="urfYz" id="4ReOe_jFzMu" role="urfYT">
          <node concept="ugh4I" id="4ReOe_jFzMv" role="urfYS">
            <ref role="ugh4V" node="4ReOe_jFzLV" resolve="fragile" />
          </node>
        </node>
      </node>
    </node>
    <node concept="ugh4G" id="4ReOe_jFzMw" role="ugh4y">
      <property role="TrG5h" value="R4" />
      <ref role="ugh4T" node="4ReOe_jFzM2" resolve="Special" />
      <node concept="ugh4I" id="4ReOe_jFzMx" role="ugh4A">
        <ref role="ugh4V" node="4ReOe_jFzLV" resolve="fragile" />
      </node>
    </node>
  </node>
</model>


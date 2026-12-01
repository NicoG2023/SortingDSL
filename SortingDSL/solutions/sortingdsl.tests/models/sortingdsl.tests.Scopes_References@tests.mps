<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:faa01952-9e6b-4a21-b7d7-a73dbf57a8d5(sortingdsl.tests.Scopes_References@tests)">
  <persistence version="9" />
  <languages>
    <use id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test" version="6" />
    <use id="f61473f9-130f-42f6-b98d-6c438812c2f6" name="jetbrains.mps.baseLanguage.unitTest" version="1" />
    <use id="9bf2b397-617e-45f3-889f-5e87e67f57b2" name="sortingdsl" version="0" />
  </languages>
  <imports />
  <registry>
    <language id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test">
      <concept id="1216913645126" name="jetbrains.mps.lang.test.structure.NodesTestCase" flags="lg" index="1lH9Xt">
        <property id="2616911529524314943" name="accessMode" index="3DII0k" />
        <child id="1217501822150" name="nodesToCheck" index="1SKRRt" />
      </concept>
      <concept id="1216989428737" name="jetbrains.mps.lang.test.structure.TestNode" flags="ng" index="1qefOq">
        <child id="1216989461394" name="nodeToCheck" index="1qenE9" />
      </concept>
    </language>
    <language id="9bf2b397-617e-45f3-889f-5e87e67f57b2" name="sortingdsl">
      <concept id="5606648286670733768" name="sortingdsl.structure.Literal" flags="ng" index="ugh4x">
        <property id="5606648286670733779" name="kind" index="ugh4U" />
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
        <child id="5606648286671941455" name="left" index="urfYA" />
        <child id="5606648286671941456" name="right" index="urfYT" />
      </concept>
      <concept id="5606648286671941448" name="sortingdsl.structure.ComparisonExpression" flags="ng" index="urfYx">
        <property id="5606648286671941451" name="operator" index="urfYy" />
        <child id="5606648286671941453" name="right" index="urfY$" />
        <child id="5606648286671941452" name="left" index="urfY_" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="1lH9Xt" id="4Lt6aTSMVr8">
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <property role="TrG5h" value="Scopes_References" />
    <node concept="1qefOq" id="4Lt6aTSMVr9" role="1SKRRt">
      <node concept="ugh4C" id="4Lt6aTSMVrb" role="1qenE9">
        <property role="TrG5h" value="LocalScopeValidSystem" />
        <node concept="ugh4G" id="4Lt6aTSMVrP" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="4Lt6aTSMVrO" resolve="Rapido" />
          <node concept="urfYw" id="4Lt6aTSMVub" role="ugh4A">
            <node concept="urfYx" id="4Lt6aTSMVuu" role="urfYA">
              <property role="urfYy" value="2G88MBfMABC/GT" />
              <node concept="ugh4I" id="4Lt6aTSMVvb" role="urfY_">
                <ref role="ugh4V" node="4Lt6aTSMVre" resolve="peso" />
              </node>
              <node concept="ugh4x" id="4Lt6aTSMVv_" role="urfY$">
                <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                <property role="ugh4X" value="0" />
              </node>
            </node>
            <node concept="ugh4I" id="4Lt6aTSMVwV" role="urfYT">
              <ref role="ugh4V" node="4Lt6aTSMVrA" resolve="fragile" />
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="4Lt6aTSMVxs" role="ugh4y">
          <property role="TrG5h" value="R2" />
          <ref role="ugh4T" node="4Lt6aTSMVrd" resolve="Standard" />
          <node concept="urfYx" id="4Lt6aTSMVx$" role="ugh4A">
            <node concept="ugh4I" id="4Lt6aTSMVyb" role="urfY_">
              <ref role="ugh4V" node="4Lt6aTSMVxN" resolve="Destino" />
            </node>
            <node concept="ugh4x" id="4Lt6aTSMVym" role="urfY$">
              <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
              <ref role="ureBY" node="4Lt6aTSMVxP" resolve="LOCAL" />
            </node>
          </node>
        </node>
        <node concept="ukgVr" id="4Lt6aTSMVre" role="ugh4w">
          <property role="TrG5h" value="peso" />
          <property role="ukgVs" value="0" />
          <property role="ukgVv" value="100" />
        </node>
        <node concept="ugh4E" id="4Lt6aTSMVrA" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ukgVq" id="4Lt6aTSMVxN" role="ugh4w">
          <property role="TrG5h" value="Destino" />
          <node concept="ukgVt" id="4Lt6aTSMVxP" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="4Lt6aTSMVy4" role="ukgVu">
            <property role="TrG5h" value="INTERNACIONAL" />
          </node>
        </node>
        <node concept="ugh4H" id="4Lt6aTSMVrd" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="4Lt6aTSMVrO" role="ugh4z">
          <property role="TrG5h" value="Rapido" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="4Lt6aTSMVzj" role="1SKRRt">
      <node concept="ugh4C" id="4Lt6aTSMVzl" role="1qenE9">
        <property role="TrG5h" value="ScopeIsolation_Alpha" />
        <node concept="ugh4G" id="4Lt6aTSMV$a" role="ugh4y">
          <property role="TrG5h" value="RA" />
          <ref role="ugh4T" node="4Lt6aTSMVzn" resolve="ZonaAlpha" />
          <node concept="urfYx" id="4Lt6aTSMV$i" role="ugh4A">
            <property role="urfYy" value="2G88MBfMABC/GT" />
            <node concept="ugh4I" id="4Lt6aTSMV$D" role="urfY_">
              <ref role="ugh4V" node="4Lt6aTSMVzo" resolve="pesoAlpha" />
            </node>
            <node concept="ugh4x" id="4Lt6aTSMV$S" role="urfY$">
              <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
              <property role="ugh4X" value="0" />
            </node>
          </node>
        </node>
        <node concept="ukgVr" id="4Lt6aTSMVzo" role="ugh4w">
          <property role="TrG5h" value="pesoAlpha" />
          <property role="ukgVs" value="0" />
          <property role="ukgVv" value="50" />
        </node>
        <node concept="ukgVq" id="4Lt6aTSMVzK" role="ugh4w">
          <property role="TrG5h" value="CanalA" />
          <node concept="ukgVt" id="4Lt6aTSMVzM" role="ukgVu">
            <property role="TrG5h" value="A1" />
          </node>
          <node concept="ukgVt" id="4Lt6aTSMV$3" role="ukgVu">
            <property role="TrG5h" value="A2" />
          </node>
        </node>
        <node concept="ugh4H" id="4Lt6aTSMVzn" role="ugh4z">
          <property role="TrG5h" value="ZonaAlpha" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="4Lt6aTSMV_Q" role="1SKRRt">
      <node concept="ugh4C" id="4Lt6aTSMV_S" role="1qenE9">
        <property role="TrG5h" value="ScopeIsolation_Beta" />
        <node concept="ukgVr" id="4Lt6aTSMVAE" role="ugh4w">
          <property role="TrG5h" value="pesoB" />
          <property role="ukgVs" value="0" />
          <property role="ukgVv" value="50" />
        </node>
        <node concept="ugh4G" id="4Lt6aTSMVAc" role="ugh4y">
          <property role="TrG5h" value="RB" />
          <ref role="ugh4T" node="4Lt6aTSMV_U" resolve="ZoneBeta" />
          <node concept="urfYx" id="4Lt6aTSMVAi" role="ugh4A">
            <property role="urfYy" value="2G88MBfMABC/GT" />
            <node concept="ugh4I" id="4Lt6aTSMVAV" role="urfY_">
              <ref role="ugh4V" node="4Lt6aTSMVAE" resolve="pesoB" />
            </node>
            <node concept="ugh4x" id="4Lt6aTSMVBa" role="urfY$">
              <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
              <property role="ugh4X" value="0" />
            </node>
          </node>
        </node>
        <node concept="ukgVq" id="4Lt6aTSMV_V" role="ugh4w">
          <property role="TrG5h" value="CanalB" />
          <node concept="ukgVt" id="4Lt6aTSMV_X" role="ukgVu">
            <property role="TrG5h" value="B1" />
          </node>
          <node concept="ukgVt" id="4Lt6aTSMVA8" role="ukgVu">
            <property role="TrG5h" value="B2" />
          </node>
        </node>
        <node concept="ugh4H" id="4Lt6aTSMV_U" role="ugh4z">
          <property role="TrG5h" value="ZoneBeta" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="4Lt6aTSMVCs" role="1SKRRt">
      <node concept="ugh4C" id="4Lt6aTSMVCu" role="1qenE9">
        <property role="TrG5h" value="InvalidReferenceScopeTest" />
        <node concept="ugh4G" id="4Lt6aTSMVDq" role="ugh4y">
          <property role="TrG5h" value="R_err" />
          <ref role="ugh4T" node="4Lt6aTSMVCw" resolve="LocalZone" />
          <node concept="urfYx" id="4Lt6aTSMVDK" role="ugh4A">
            <property role="urfYy" value="2G88MBfMABC/GT" />
            <node concept="ugh4I" id="4Lt6aTSMVDY" role="urfY_">
              <ref role="ugh4V" node="4Lt6aTSMVCx" resolve="localWeight" />
            </node>
            <node concept="ugh4x" id="4Lt6aTSMVEp" role="urfY$">
              <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
              <property role="ugh4X" value="0" />
            </node>
          </node>
        </node>
        <node concept="ukgVr" id="4Lt6aTSMVCx" role="ugh4w">
          <property role="TrG5h" value="localWeight" />
          <property role="ukgVs" value="0" />
          <property role="ukgVv" value="20" />
        </node>
        <node concept="ugh4H" id="4Lt6aTSMVCw" role="ugh4z">
          <property role="TrG5h" value="LocalZone" />
        </node>
      </node>
    </node>
  </node>
</model>


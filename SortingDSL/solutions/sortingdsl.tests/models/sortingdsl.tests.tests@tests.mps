<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:3c7268df-085f-4349-8db0-4215a5727a79(sortingdsl.tests.tests@tests)">
  <persistence version="9" />
  <languages>
    <use id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test" version="6" />
    <use id="f61473f9-130f-42f6-b98d-6c438812c2f6" name="jetbrains.mps.baseLanguage.unitTest" version="1" />
    <use id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel" version="19" />
    <use id="83888646-71ce-4f1c-9c53-c54016f6ad4f" name="jetbrains.mps.baseLanguage.collections" version="2" />
    <use id="9bf2b397-617e-45f3-889f-5e87e67f57b2" name="sortingdsl" version="0" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
  </languages>
  <imports />
  <registry>
    <language id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test">
      <concept id="1215507671101" name="jetbrains.mps.lang.test.structure.NodeErrorCheckOperation" flags="ng" index="1TM$A" />
      <concept id="1215603922101" name="jetbrains.mps.lang.test.structure.NodeOperationsContainer" flags="ng" index="7CXmI">
        <child id="1215604436604" name="nodeOperations" index="7EUXB" />
      </concept>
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
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <child id="5169995583184591170" name="smodelAttribute" index="lGtFl" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
      <concept id="4222318806802425298" name="jetbrains.mps.lang.core.structure.SuppressErrorsAnnotation" flags="ng" index="15s5l7">
        <property id="8575328350543493365" name="message" index="huDt6" />
        <property id="2423417345669755629" name="filter" index="1eyWvh" />
      </concept>
    </language>
  </registry>
  <node concept="1lH9Xt" id="4Lt6aTSMxzf">
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <property role="TrG5h" value="StaticSemantics_Declarations" />
    <node concept="1qefOq" id="4Lt6aTSMQCn" role="1SKRRt">
      <node concept="ugh4C" id="4Lt6aTSMQCk" role="1qenE9">
        <property role="TrG5h" value="ValidSystem" />
        <node concept="ugh4H" id="4Lt6aTSMQCm" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="4Lt6aTSMQNg" role="ugh4z">
          <property role="TrG5h" value="Express" />
        </node>
        <node concept="ukgVr" id="4Lt6aTSMQG1" role="ugh4w">
          <property role="TrG5h" value="weight" />
          <property role="ukgVs" value="0" />
          <property role="ukgVv" value="100" />
        </node>
        <node concept="ugh4E" id="4Lt6aTSMQIK" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ukgVq" id="4Lt6aTSMQJv" role="ugh4w">
          <property role="TrG5h" value="Dest" />
          <node concept="ukgVt" id="4Lt6aTSMQJx" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="4Lt6aTSMQLk" role="ukgVu">
            <property role="TrG5h" value="INTERNACIONAL" />
          </node>
        </node>
        <node concept="ugh4G" id="4ReOe_jFzMp" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="4Lt6aTSMQNg" resolve="Express" />
          <node concept="urfYw" id="4ReOe_jFzMq" role="ugh4A">
            <node concept="ugh4I" id="4Lt6aTSMSbY" role="urfYT">
              <ref role="ugh4V" node="4Lt6aTSMQIK" resolve="fragile" />
            </node>
            <node concept="urfYx" id="4Lt6aTSMSt6" role="urfYA">
              <property role="urfYy" value="2G88MBfMABC/GT" />
              <node concept="ugh4I" id="4Lt6aTSMSu8" role="urfY_">
                <ref role="ugh4V" node="4Lt6aTSMQG1" resolve="weight" />
              </node>
              <node concept="ugh4x" id="4Lt6aTSMTjJ" role="urfY$">
                <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                <property role="ugh4X" value="0" />
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="15s5l7" id="4Lt6aTSMRLS" role="lGtFl">
        <property role="1eyWvh" value="FLAVOUR_ISSUE_KIND=&quot;typesystem (typesystem)&quot;;" />
        <property role="huDt6" value="all typesystem messages" />
      </node>
    </node>
    <node concept="1qefOq" id="4Lt6aTSMTmC" role="1SKRRt">
      <node concept="ugh4C" id="4Lt6aTSMTnq" role="1qenE9">
        <property role="TrG5h" value="InvalidRangeSystem" />
        <node concept="ugh4H" id="4Lt6aTSMUmJ" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ukgVr" id="4Lt6aTSMTq5" role="ugh4w">
          <property role="TrG5h" value="rango" />
          <property role="ukgVs" value="50" />
          <property role="ukgVv" value="10" />
          <node concept="7CXmI" id="4Lt6aTSMUmE" role="lGtFl">
            <node concept="1TM$A" id="4Lt6aTSMUmF" role="7EUXB" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="4Lt6aTSMTtw" role="1SKRRt">
      <node concept="ugh4C" id="4Lt6aTSMTuq" role="1qenE9">
        <property role="TrG5h" value="DuplicateNameSystem" />
        <node concept="ugh4H" id="4Lt6aTSMTus" role="ugh4z">
          <property role="TrG5h" value="Standard" />
          <node concept="7CXmI" id="4Lt6aTSMUmv" role="lGtFl">
            <node concept="1TM$A" id="4Lt6aTSMUmw" role="7EUXB" />
          </node>
        </node>
        <node concept="ugh4H" id="4Lt6aTSMTvX" role="ugh4z">
          <property role="TrG5h" value="Standard" />
          <node concept="7CXmI" id="4Lt6aTSMUmx" role="lGtFl">
            <node concept="1TM$A" id="4Lt6aTSMUmy" role="7EUXB" />
          </node>
        </node>
        <node concept="ugh4E" id="4Lt6aTSMUmz" role="ugh4w">
          <property role="TrG5h" value="true" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="4Lt6aTSMTxS" role="1SKRRt">
      <node concept="ugh4C" id="4Lt6aTSMTyi" role="1qenE9">
        <property role="TrG5h" value="EnumMismatch_R09" />
        <node concept="ugh4H" id="4Lt6aTSMTMQ" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4G" id="4Lt6aTSMTM2" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="4Lt6aTSMTMQ" resolve="Standard" />
          <node concept="urfYx" id="4Lt6aTSMTOz" role="ugh4A">
            <node concept="ugh4I" id="4Lt6aTSMTP1" role="urfY_">
              <ref role="ugh4V" node="4Lt6aTSMTzt" resolve="enumA" />
              <node concept="7CXmI" id="4Lt6aTSMUFi" role="lGtFl">
                <node concept="1TM$A" id="4Lt6aTSMUFj" role="7EUXB" />
              </node>
            </node>
            <node concept="ugh4I" id="4Lt6aTSMTPs" role="urfY$">
              <ref role="ugh4V" node="4Lt6aTSMT$N" resolve="enumB" />
            </node>
          </node>
        </node>
        <node concept="ukgVq" id="4Lt6aTSMTzt" role="ugh4w">
          <property role="TrG5h" value="enumA" />
          <node concept="ukgVt" id="4Lt6aTSMTzv" role="ukgVu">
            <property role="TrG5h" value="OPT1" />
          </node>
        </node>
        <node concept="ukgVq" id="4Lt6aTSMT$N" role="ugh4w">
          <property role="TrG5h" value="enumB" />
          <node concept="ukgVt" id="4Lt6aTSMT$P" role="ukgVu">
            <property role="TrG5h" value="OPT1" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="4Lt6aTSMV0q" role="1SKRRt">
      <node concept="ugh4C" id="4Lt6aTSMV0s" role="1qenE9">
        <property role="TrG5h" value="NonBooleanConditionSystem" />
        <node concept="ugh4G" id="4Lt6aTSMV0K" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="4Lt6aTSMV0u" resolve="Standard" />
          <node concept="ugh4I" id="4Lt6aTSMV0S" role="ugh4A">
            <ref role="ugh4V" node="4Lt6aTSMV0v" resolve="int" />
            <node concept="7CXmI" id="4Lt6aTSMV0Z" role="lGtFl">
              <node concept="1TM$A" id="4Lt6aTSMV10" role="7EUXB" />
            </node>
          </node>
        </node>
        <node concept="ukgVr" id="4Lt6aTSMV0v" role="ugh4w">
          <property role="TrG5h" value="int" />
          <property role="ukgVs" value="1" />
          <property role="ukgVv" value="20" />
        </node>
        <node concept="ugh4H" id="4Lt6aTSMV0u" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
      </node>
    </node>
  </node>
</model>


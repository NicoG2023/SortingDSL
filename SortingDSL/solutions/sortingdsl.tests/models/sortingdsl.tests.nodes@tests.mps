<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:4da96e5d-7bd9-4380-980e-2b6060956e03(sortingdsl.tests.nodes@tests)">
  <persistence version="9" />
  <languages>
    <use id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test" version="6" />
    <use id="f61473f9-130f-42f6-b98d-6c438812c2f6" name="jetbrains.mps.baseLanguage.unitTest" version="1" />
    <use id="9bf2b397-617e-45f3-889f-5e87e67f57b2" name="sortingdsl" version="0" />
  </languages>
  <imports />
  <registry>
    <language id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test">
      <concept id="1215507671101" name="jetbrains.mps.lang.test.structure.NodeErrorCheckOperation" flags="ng" index="1TM$A" />
      <concept id="1215526290564" name="jetbrains.mps.lang.test.structure.NodeTypeCheckOperation" flags="ng" index="30Omv">
        <child id="1215526393912" name="type" index="31d$z" />
      </concept>
      <concept id="1215603922101" name="jetbrains.mps.lang.test.structure.NodeOperationsContainer" flags="ng" index="7CXmI">
        <child id="1215604436604" name="nodeOperations" index="7EUXB" />
      </concept>
      <concept id="1215607067978" name="jetbrains.mps.lang.test.structure.CheckNodeForErrorMessagesOperation" flags="ng" index="7OXhh">
        <property id="852155438140865198" name="allowWarnings" index="G7GLP" />
        <property id="852155438140865197" name="allowErrors" index="G7GLQ" />
        <property id="3743352646565420194" name="includeSelf" index="GvXf4" />
      </concept>
      <concept id="7835233914439520906" name="jetbrains.mps.lang.test.structure.AbstractNodeRuleCheckOperation" flags="ng" index="mZCkL">
        <child id="710597951278798299" name="expectedMessage" index="1DMPz9" />
      </concept>
      <concept id="1216913645126" name="jetbrains.mps.lang.test.structure.NodesTestCase" flags="lg" index="1lH9Xt">
        <property id="2616911529524314943" name="accessMode" index="3DII0k" />
        <child id="1217501822150" name="nodesToCheck" index="1SKRRt" />
      </concept>
      <concept id="1216989428737" name="jetbrains.mps.lang.test.structure.TestNode" flags="ng" index="1qefOq">
        <child id="1216989461394" name="nodeToCheck" index="1qenE9" />
      </concept>
      <concept id="710597951278798236" name="jetbrains.mps.lang.test.structure.ExpectedMessageContainer" flags="ng" index="1DMPye">
        <property id="710597951278798237" name="text" index="1DMPyf" />
      </concept>
    </language>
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
      <concept id="7606915322565122138" name="sortingdsl.structure.SortingBoolType" flags="ng" index="2Gqm_O" />
      <concept id="7606915322565122139" name="sortingdsl.structure.SortingEnumType" flags="ng" index="2Gqm_P">
        <reference id="7606915322565197956" name="attribute" index="2Gqb6E" />
      </concept>
      <concept id="7606915322565122137" name="sortingdsl.structure.SortingIntType" flags="ng" index="2Gqm_R" />
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <child id="5169995583184591170" name="smodelAttribute" index="lGtFl" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="1lH9Xt" id="2iHTHhf3iFd">
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <property role="TrG5h" value="NativeFrameworkSmokeTest" />
    <node concept="1qefOq" id="2iHTHhf3iFe" role="1SKRRt">
      <node concept="ugh4x" id="2iHTHhf3iFf" role="1qenE9">
        <property role="ugh4W" value="true" />
        <node concept="7CXmI" id="2iHTHhf3iFg" role="lGtFl">
          <node concept="30Omv" id="2iHTHhf3iFh" role="7EUXB">
            <node concept="2Gqm_O" id="2iHTHhf3iNT" role="31d$z" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf3iS3" role="1SKRRt">
      <node concept="ugh4x" id="2iHTHhf3iS4" role="1qenE9">
        <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
        <property role="ugh4X" value="42" />
        <node concept="7CXmI" id="2iHTHhf3iS5" role="lGtFl">
          <node concept="30Omv" id="2iHTHhf3iS6" role="7EUXB">
            <node concept="2Gqm_R" id="2iHTHhf3iS7" role="31d$z" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7TzT" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7TzU" role="1qenE9">
        <property role="TrG5h" value="CleanSystem" />
        <node concept="ugh4E" id="2iHTHhf7TzV" role="ugh4w">
          <property role="TrG5h" value="flag" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7TzW" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="7CXmI" id="2iHTHhf7TzX" role="lGtFl">
          <node concept="7OXhh" id="2iHTHhf7TzY" role="7EUXB">
            <property role="GvXf4" value="true" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7UUH" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7UUI" role="1qenE9">
        <property role="TrG5h" value="" />
        <node concept="ugh4E" id="2iHTHhf7UUJ" role="ugh4w">
          <property role="TrG5h" value="flag" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7UUK" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="7CXmI" id="2iHTHhf7UUL" role="lGtFl">
          <node concept="1TM$A" id="2iHTHhf7UUM" role="7EUXB">
            <node concept="1DMPye" id="2iHTHhf7UUN" role="1DMPz9">
              <property role="1DMPyf" value="Error: Name is required" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7UUO" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7UUP" role="1qenE9">
        <property role="TrG5h" value="9invalid-name" />
        <node concept="ugh4E" id="2iHTHhf7UUQ" role="ugh4w">
          <property role="TrG5h" value="flag" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7UUR" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="7CXmI" id="2iHTHhf7UUS" role="lGtFl">
          <node concept="1TM$A" id="2iHTHhf7UUT" role="7EUXB">
            <node concept="1DMPye" id="2iHTHhf7UUU" role="1DMPz9">
              <property role="1DMPyf" value="Error: Name must match [A-Za-z_][A-Za-z0-9_]*" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7UUV" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7UUW" role="1qenE9">
        <property role="TrG5h" value="DuplicateZones" />
        <node concept="ugh4E" id="2iHTHhf7UUX" role="ugh4w">
          <property role="TrG5h" value="flag" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7UUY" role="ugh4z">
          <property role="TrG5h" value="Shared" />
          <node concept="7CXmI" id="2iHTHhf7YFV" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf7YFW" role="7EUXB">
              <node concept="1DMPye" id="2iHTHhf7YFX" role="1DMPz9">
                <property role="1DMPyf" value="Error: Duplicate name in this scope" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf7UUZ" role="ugh4z">
          <property role="TrG5h" value="Shared" />
          <node concept="7CXmI" id="2iHTHhf7UV0" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf7UV1" role="7EUXB">
              <node concept="1DMPye" id="2iHTHhf7UV2" role="1DMPz9">
                <property role="1DMPyf" value="Error: Duplicate name in this scope" />
              </node>
            </node>
          </node>
        </node>
        <node concept="7CXmI" id="2iHTHhf7UV3" role="lGtFl">
          <node concept="7OXhh" id="2iHTHhf7UV4" role="7EUXB">
            <property role="GvXf4" value="true" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7UV5" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7UV6" role="1qenE9">
        <property role="TrG5h" value="DuplicateRules" />
        <node concept="ugh4E" id="2iHTHhf7UV7" role="ugh4w">
          <property role="TrG5h" value="flag" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7UV8" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4G" id="2iHTHhf7UV9" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhf7UV8" resolve="Standard" />
          <node concept="ugh4x" id="2iHTHhf7UVa" role="ugh4A">
            <property role="ugh4W" value="true" />
          </node>
          <node concept="7CXmI" id="2iHTHhf7YFY" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf7YFZ" role="7EUXB">
              <node concept="1DMPye" id="2iHTHhf7YG0" role="1DMPz9">
                <property role="1DMPyf" value="Error: Duplicate name in this scope" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7UVb" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhf7UV8" resolve="Standard" />
          <node concept="ugh4x" id="2iHTHhf7UVc" role="ugh4A">
            <property role="ugh4W" value="true" />
          </node>
          <node concept="7CXmI" id="2iHTHhf7UVd" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf7UVe" role="7EUXB">
              <node concept="1DMPye" id="2iHTHhf7UVf" role="1DMPz9">
                <property role="1DMPyf" value="Error: Duplicate name in this scope" />
              </node>
            </node>
          </node>
        </node>
        <node concept="7CXmI" id="2iHTHhf7UVg" role="lGtFl">
          <node concept="7OXhh" id="2iHTHhf7UVh" role="7EUXB">
            <property role="GvXf4" value="true" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7UVi" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7UVj" role="1qenE9">
        <property role="TrG5h" value="DuplicateEnumValues" />
        <node concept="ukgVq" id="2iHTHhf7UVk" role="ugh4w">
          <property role="TrG5h" value="destination" />
          <node concept="ukgVt" id="2iHTHhf7UVl" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
            <node concept="7CXmI" id="2iHTHhf7YG1" role="lGtFl">
              <node concept="1TM$A" id="2iHTHhf7YG2" role="7EUXB">
                <node concept="1DMPye" id="2iHTHhf7YG3" role="1DMPz9">
                  <property role="1DMPyf" value="Error: Duplicate name in this scope" />
                </node>
              </node>
            </node>
          </node>
          <node concept="ukgVt" id="2iHTHhf7UVm" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
            <node concept="7CXmI" id="2iHTHhf7UVn" role="lGtFl">
              <node concept="1TM$A" id="2iHTHhf7UVo" role="7EUXB">
                <node concept="1DMPye" id="2iHTHhf7UVp" role="1DMPz9">
                  <property role="1DMPyf" value="Error: Duplicate name in this scope" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf7UVq" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="7CXmI" id="2iHTHhf7UVr" role="lGtFl">
          <node concept="7OXhh" id="2iHTHhf7UVs" role="7EUXB">
            <property role="GvXf4" value="true" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7UVt" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7UVu" role="1qenE9">
        <property role="TrG5h" value="InvertedRange" />
        <node concept="ukgVr" id="2iHTHhf7UVv" role="ugh4w">
          <property role="TrG5h" value="weight" />
          <property role="ukgVs" value="9" />
          <property role="ukgVv" value="1" />
          <node concept="7CXmI" id="2iHTHhf7UVw" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf7UVx" role="7EUXB">
              <node concept="1DMPye" id="2iHTHhf7UVy" role="1DMPz9">
                <property role="1DMPyf" value="Error: Integer minimum must not exceed maximum" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf7UVz" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="7CXmI" id="2iHTHhf7UV$" role="lGtFl">
          <node concept="7OXhh" id="2iHTHhf7UV_" role="7EUXB">
            <property role="GvXf4" value="true" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7UVA" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7UVB" role="1qenE9">
        <property role="TrG5h" value="UnitRangeValid" />
        <node concept="ukgVr" id="2iHTHhf7UVC" role="ugh4w">
          <property role="TrG5h" value="weight" />
          <property role="ukgVs" value="7" />
          <property role="ukgVv" value="7" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7UVD" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="7CXmI" id="2iHTHhf7UVE" role="lGtFl">
          <node concept="7OXhh" id="2iHTHhf7UVF" role="7EUXB">
            <property role="GvXf4" value="true" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7UVG" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7UVH" role="1qenE9">
        <property role="TrG5h" value="NoRulesValid" />
        <node concept="ugh4E" id="2iHTHhf7UVI" role="ugh4w">
          <property role="TrG5h" value="flag" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7UVJ" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="7CXmI" id="2iHTHhf7UVK" role="lGtFl">
          <node concept="7OXhh" id="2iHTHhf7UVL" role="7EUXB">
            <property role="GvXf4" value="true" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7UVM" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7UVN" role="1qenE9">
        <property role="TrG5h" value="SameNameAcrossCategories" />
        <node concept="ugh4E" id="2iHTHhf7UVO" role="ugh4w">
          <property role="TrG5h" value="Shared" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7UVP" role="ugh4z">
          <property role="TrG5h" value="Shared" />
        </node>
        <node concept="7CXmI" id="2iHTHhf7UVQ" role="lGtFl">
          <node concept="7OXhh" id="2iHTHhf7UVR" role="7EUXB">
            <property role="GvXf4" value="true" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf9IBp" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf9IBq" role="1qenE9">
        <property role="TrG5h" value="CrossScopeSameNames" />
        <node concept="ugh4E" id="2iHTHhf9IBr" role="ugh4w">
          <property role="TrG5h" value="Shared" />
        </node>
        <node concept="ugh4H" id="2iHTHhf9IBs" role="ugh4z">
          <property role="TrG5h" value="Shared" />
        </node>
        <node concept="7CXmI" id="2iHTHhf9IBt" role="lGtFl">
          <node concept="7OXhh" id="2iHTHhf9IBu" role="7EUXB">
            <property role="GvXf4" value="true" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7UVS" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7UVT" role="1qenE9">
        <property role="TrG5h" value="EmptyEnum" />
        <node concept="ukgVq" id="2iHTHhf7UVU" role="ugh4w">
          <property role="TrG5h" value="destination" />
          <node concept="7CXmI" id="2iHTHhf7UVV" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf7UVW" role="7EUXB" />
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf7UVY" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="7CXmI" id="2iHTHhf7UVZ" role="lGtFl">
          <node concept="7OXhh" id="2iHTHhf7UW0" role="7EUXB">
            <property role="GvXf4" value="true" />
            <property role="G7GLQ" value="false" />
            <property role="G7GLP" value="false" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7UYn" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7UYo" role="1qenE9">
        <property role="TrG5h" value="MissingTarget" />
        <node concept="ugh4E" id="2iHTHhf7UYp" role="ugh4w">
          <property role="TrG5h" value="flag" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7UYq" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4G" id="2iHTHhf7UYr" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <node concept="ugh4x" id="2iHTHhf7UYs" role="ugh4A">
            <property role="ugh4W" value="true" />
          </node>
          <node concept="7CXmI" id="2iHTHhf7UYt" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf7UYu" role="7EUXB" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7UYw" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7UYx" role="1qenE9">
        <property role="TrG5h" value="MissingAttributeRef" />
        <node concept="ugh4E" id="2iHTHhf7UYy" role="ugh4w">
          <property role="TrG5h" value="flag" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7UYz" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4G" id="2iHTHhf7UY$" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhf7UYz" resolve="Standard" />
          <node concept="ugh4I" id="2iHTHhf7UY_" role="ugh4A">
            <node concept="7CXmI" id="2iHTHhf8G9m" role="lGtFl">
              <node concept="1TM$A" id="2iHTHhf8G9n" role="7EUXB" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf87Rx" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf87Ry" role="1qenE9">
        <property role="TrG5h" value="InvalidDeclarationNames" />
        <node concept="ugh4E" id="2iHTHhf87Rz" role="ugh4w">
          <property role="TrG5h" value="" />
          <node concept="7CXmI" id="2iHTHhf87R$" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf87R_" role="7EUXB">
              <node concept="1DMPye" id="2iHTHhf87RA" role="1DMPz9">
                <property role="1DMPyf" value="Error: Name is required" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ukgVr" id="2iHTHhf87RB" role="ugh4w">
          <property role="TrG5h" value="9weight" />
          <property role="ukgVs" value="0" />
          <property role="ukgVv" value="10" />
          <node concept="7CXmI" id="2iHTHhf87RC" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf87RD" role="7EUXB">
              <node concept="1DMPye" id="2iHTHhf87RE" role="1DMPz9">
                <property role="1DMPyf" value="Error: Name must match [A-Za-z_][A-Za-z0-9_]*" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ukgVq" id="2iHTHhf87RF" role="ugh4w">
          <property role="TrG5h" value="mode" />
          <node concept="ukgVt" id="2iHTHhf87RG" role="ukgVu">
            <property role="TrG5h" value="bad-value" />
            <node concept="7CXmI" id="2iHTHhf87RH" role="lGtFl">
              <node concept="1TM$A" id="2iHTHhf87RI" role="7EUXB">
                <node concept="1DMPye" id="2iHTHhf87RJ" role="1DMPz9">
                  <property role="1DMPyf" value="Error: Name must match [A-Za-z_][A-Za-z0-9_]*" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf87RK" role="ugh4z">
          <property role="TrG5h" value="bad-zone" />
          <node concept="7CXmI" id="2iHTHhf87RL" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf87RM" role="7EUXB">
              <node concept="1DMPye" id="2iHTHhf87RN" role="1DMPz9">
                <property role="1DMPyf" value="Error: Name must match [A-Za-z_][A-Za-z0-9_]*" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87RO" role="ugh4y">
          <property role="TrG5h" value="bad-rule" />
          <ref role="ugh4T" node="2iHTHhf87RK" resolve="bad-zone" />
          <node concept="ugh4x" id="2iHTHhf87RP" role="ugh4A">
            <property role="ugh4W" value="true" />
          </node>
          <node concept="7CXmI" id="2iHTHhf87RQ" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf87RR" role="7EUXB">
              <node concept="1DMPye" id="2iHTHhf87RS" role="1DMPz9">
                <property role="1DMPyf" value="Error: Name must match [A-Za-z_][A-Za-z0-9_]*" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1lH9Xt" id="2iHTHhf3iZm">
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <property role="TrG5h" value="DuplicateAttributeDiagnosticsTest" />
    <node concept="1qefOq" id="2iHTHhf3iZn" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf3iZo" role="1qenE9">
        <property role="TrG5h" value="DuplicateAttributeSystem" />
        <node concept="ugh4E" id="2iHTHhf3iZp" role="ugh4w">
          <property role="TrG5h" value="duplicate" />
          <node concept="7CXmI" id="2iHTHhf3iZq" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf3iZr" role="7EUXB">
              <node concept="1DMPye" id="2iHTHhf3iZs" role="1DMPz9">
                <property role="1DMPyf" value="Error: Duplicate name in this scope" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4E" id="2iHTHhf3iZt" role="ugh4w">
          <property role="TrG5h" value="duplicate" />
          <node concept="7CXmI" id="2iHTHhf3iZu" role="lGtFl">
            <node concept="1TM$A" id="2iHTHhf3iZv" role="7EUXB">
              <node concept="1DMPye" id="2iHTHhf3iZw" role="1DMPz9">
                <property role="1DMPyf" value="Error: Duplicate name in this scope" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf3iZx" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
      </node>
    </node>
  </node>
  <node concept="1lH9Xt" id="2iHTHhf87Sb">
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <property role="TrG5h" value="SortingDSLTypeInferenceTest" />
    <node concept="1qefOq" id="2iHTHhf87Sl" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf87Sm" role="1qenE9">
        <property role="TrG5h" value="TypesystemFixture" />
        <node concept="ukgVr" id="2iHTHhf87Sn" role="ugh4w">
          <property role="TrG5h" value="weight" />
          <property role="ukgVs" value="0" />
          <property role="ukgVv" value="20" />
        </node>
        <node concept="ugh4E" id="2iHTHhf87So" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ukgVq" id="2iHTHhf87Sp" role="ugh4w">
          <property role="TrG5h" value="destination" />
          <node concept="ukgVt" id="2iHTHhf87Sq" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="2iHTHhf87Sr" role="ukgVu">
            <property role="TrG5h" value="INTERNATIONAL" />
          </node>
        </node>
        <node concept="ukgVq" id="2iHTHhf87Ss" role="ugh4w">
          <property role="TrG5h" value="priority" />
          <node concept="ukgVt" id="2iHTHhf87St" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="2iHTHhf87Su" role="ukgVu">
            <property role="TrG5h" value="HIGH" />
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf87Sv" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4G" id="2iHTHhf87Sw" role="ugh4y">
          <property role="TrG5h" value="T01_IntReferenceAndOrder" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYx" id="2iHTHhf87Sx" role="ugh4A">
            <property role="urfYy" value="XdDXjLuOOZ/LT" />
            <node concept="ugh4I" id="2iHTHhf87Sy" role="urfY_">
              <ref role="ugh4V" node="2iHTHhf87Sn" resolve="weight" />
              <node concept="7CXmI" id="2iHTHhf87Sz" role="lGtFl">
                <node concept="30Omv" id="2iHTHhf87S$" role="7EUXB">
                  <node concept="2Gqm_R" id="2iHTHhf87S_" role="31d$z" />
                </node>
              </node>
            </node>
            <node concept="ugh4x" id="2iHTHhf87SA" role="urfY$">
              <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
              <property role="ugh4X" value="4" />
            </node>
            <node concept="7CXmI" id="2iHTHhf87SB" role="lGtFl">
              <node concept="30Omv" id="2iHTHhf87SC" role="7EUXB">
                <node concept="2Gqm_O" id="2iHTHhf87SD" role="31d$z" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87SE" role="ugh4y">
          <property role="TrG5h" value="T02_BoolReference" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="ugh4I" id="2iHTHhf87SF" role="ugh4A">
            <ref role="ugh4V" node="2iHTHhf87So" resolve="fragile" />
            <node concept="7CXmI" id="2iHTHhf87SG" role="lGtFl">
              <node concept="30Omv" id="2iHTHhf87SH" role="7EUXB">
                <node concept="2Gqm_O" id="2iHTHhf87SI" role="31d$z" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87SJ" role="ugh4y">
          <property role="TrG5h" value="T03_EnumReference" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYx" id="2iHTHhf882C" role="ugh4A">
            <node concept="ugh4I" id="2iHTHhf882D" role="urfY_">
              <ref role="ugh4V" node="2iHTHhf87Sp" resolve="destination" />
              <node concept="7CXmI" id="2iHTHhf882E" role="lGtFl">
                <node concept="30Omv" id="2iHTHhf882F" role="7EUXB">
                  <node concept="2Gqm_P" id="2iHTHhf882G" role="31d$z">
                    <ref role="2Gqb6E" node="2iHTHhf87Sp" resolve="destination" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="ugh4x" id="2iHTHhf882H" role="urfY$">
              <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
              <ref role="ureBY" node="2iHTHhf87Sq" resolve="LOCAL" />
              <node concept="7CXmI" id="2iHTHhf882I" role="lGtFl">
                <node concept="30Omv" id="2iHTHhf882J" role="7EUXB">
                  <node concept="2Gqm_P" id="2iHTHhf882K" role="31d$z">
                    <ref role="2Gqb6E" node="2iHTHhf87Sp" resolve="destination" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87SO" role="ugh4y">
          <property role="TrG5h" value="T04_EnumLiteral" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYx" id="2iHTHhf882v" role="ugh4A">
            <node concept="ugh4I" id="2iHTHhf882w" role="urfY_">
              <ref role="ugh4V" node="2iHTHhf87Sp" resolve="destination" />
              <node concept="7CXmI" id="2iHTHhf882x" role="lGtFl">
                <node concept="30Omv" id="2iHTHhf882y" role="7EUXB">
                  <node concept="2Gqm_P" id="2iHTHhf882z" role="31d$z">
                    <ref role="2Gqb6E" node="2iHTHhf87Sp" resolve="destination" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="ugh4x" id="2iHTHhf882$" role="urfY$">
              <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
              <ref role="ureBY" node="2iHTHhf87Sq" resolve="LOCAL" />
              <node concept="7CXmI" id="2iHTHhf882_" role="lGtFl">
                <node concept="30Omv" id="2iHTHhf882A" role="7EUXB">
                  <node concept="2Gqm_P" id="2iHTHhf882B" role="31d$z">
                    <ref role="2Gqb6E" node="2iHTHhf87Sp" resolve="destination" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87ST" role="ugh4y">
          <property role="TrG5h" value="T05_EnumEquality" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYx" id="2iHTHhf87SU" role="ugh4A">
            <node concept="ugh4I" id="2iHTHhf87SV" role="urfY_">
              <ref role="ugh4V" node="2iHTHhf87Sp" resolve="destination" />
            </node>
            <node concept="ugh4x" id="2iHTHhf87SW" role="urfY$">
              <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
              <ref role="ureBY" node="2iHTHhf87Sq" resolve="LOCAL" />
            </node>
            <node concept="7CXmI" id="2iHTHhf87SX" role="lGtFl">
              <node concept="30Omv" id="2iHTHhf87SY" role="7EUXB">
                <node concept="2Gqm_O" id="2iHTHhf87SZ" role="31d$z" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87T0" role="ugh4y">
          <property role="TrG5h" value="T06_EnumInequality" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYx" id="2iHTHhf87T1" role="ugh4A">
            <property role="urfYy" value="1AqBG_tzecP/NE" />
            <node concept="ugh4I" id="2iHTHhf87T2" role="urfY_">
              <ref role="ugh4V" node="2iHTHhf87Sp" resolve="destination" />
            </node>
            <node concept="ugh4x" id="2iHTHhf87T3" role="urfY$">
              <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
              <ref role="ureBY" node="2iHTHhf87Sq" resolve="LOCAL" />
            </node>
            <node concept="7CXmI" id="2iHTHhf87T4" role="lGtFl">
              <node concept="30Omv" id="2iHTHhf87T5" role="7EUXB">
                <node concept="2Gqm_O" id="2iHTHhf87T6" role="31d$z" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87T7" role="ugh4y">
          <property role="TrG5h" value="T07_BoolEquality" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYx" id="2iHTHhf87T8" role="ugh4A">
            <node concept="ugh4I" id="2iHTHhf87T9" role="urfY_">
              <ref role="ugh4V" node="2iHTHhf87So" resolve="fragile" />
            </node>
            <node concept="ugh4x" id="2iHTHhf87Ta" role="urfY$">
              <property role="ugh4W" value="false" />
            </node>
            <node concept="7CXmI" id="2iHTHhf87Tb" role="lGtFl">
              <node concept="30Omv" id="2iHTHhf87Tc" role="7EUXB">
                <node concept="2Gqm_O" id="2iHTHhf87Td" role="31d$z" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87Te" role="ugh4y">
          <property role="TrG5h" value="T08_And" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYw" id="2iHTHhf87Tf" role="ugh4A">
            <node concept="ugh4I" id="2iHTHhf87Tg" role="urfYA">
              <ref role="ugh4V" node="2iHTHhf87So" resolve="fragile" />
            </node>
            <node concept="urfYx" id="2iHTHhf87Th" role="urfYT">
              <property role="urfYy" value="2G88MBfMABC/GT" />
              <node concept="ugh4I" id="2iHTHhf87Ti" role="urfY_">
                <ref role="ugh4V" node="2iHTHhf87Sn" resolve="weight" />
              </node>
              <node concept="ugh4x" id="2iHTHhf87Tj" role="urfY$">
                <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                <property role="ugh4X" value="2" />
              </node>
            </node>
            <node concept="7CXmI" id="2iHTHhf87Tk" role="lGtFl">
              <node concept="30Omv" id="2iHTHhf87Tl" role="7EUXB">
                <node concept="2Gqm_O" id="2iHTHhf87Tm" role="31d$z" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87Tn" role="ugh4y">
          <property role="TrG5h" value="T09_Or" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYw" id="2iHTHhf87To" role="ugh4A">
            <property role="urfYB" value="7qFZH0JVTU8/OR" />
            <node concept="ugh4I" id="2iHTHhf87Tp" role="urfYA">
              <ref role="ugh4V" node="2iHTHhf87So" resolve="fragile" />
            </node>
            <node concept="urfYz" id="2iHTHhf87Tq" role="urfYT">
              <node concept="ugh4I" id="2iHTHhf87Tr" role="urfYS">
                <ref role="ugh4V" node="2iHTHhf87So" resolve="fragile" />
              </node>
            </node>
            <node concept="7CXmI" id="2iHTHhf87Ts" role="lGtFl">
              <node concept="30Omv" id="2iHTHhf87Tt" role="7EUXB">
                <node concept="2Gqm_O" id="2iHTHhf87Tu" role="31d$z" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87Tv" role="ugh4y">
          <property role="TrG5h" value="T10_Nested" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYz" id="2iHTHhf87Tw" role="ugh4A">
            <node concept="urfYw" id="2iHTHhf87Tx" role="urfYS">
              <node concept="ugh4I" id="2iHTHhf87Ty" role="urfYA">
                <ref role="ugh4V" node="2iHTHhf87So" resolve="fragile" />
              </node>
              <node concept="urfYw" id="2iHTHhf87Tz" role="urfYT">
                <property role="urfYB" value="7qFZH0JVTU8/OR" />
                <node concept="ugh4I" id="2iHTHhf87T$" role="urfYA">
                  <ref role="ugh4V" node="2iHTHhf87So" resolve="fragile" />
                </node>
                <node concept="ugh4x" id="2iHTHhf87T_" role="urfYT">
                  <property role="ugh4W" value="true" />
                </node>
              </node>
            </node>
            <node concept="7CXmI" id="2iHTHhf87TA" role="lGtFl">
              <node concept="30Omv" id="2iHTHhf87TB" role="7EUXB">
                <node concept="2Gqm_O" id="2iHTHhf87TC" role="31d$z" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87TD" role="ugh4y">
          <property role="TrG5h" value="T11_IntBoolMismatch" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYx" id="2iHTHhf87TE" role="ugh4A">
            <node concept="ugh4I" id="2iHTHhf87TF" role="urfY_">
              <ref role="ugh4V" node="2iHTHhf87Sn" resolve="weight" />
              <node concept="7CXmI" id="2iHTHhf882U" role="lGtFl">
                <node concept="1TM$A" id="2iHTHhf882V" role="7EUXB" />
              </node>
            </node>
            <node concept="ugh4I" id="2iHTHhf87TG" role="urfY$">
              <ref role="ugh4V" node="2iHTHhf87So" resolve="fragile" />
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87TJ" role="ugh4y">
          <property role="TrG5h" value="T12_BoolOrdering" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYx" id="2iHTHhf87TK" role="ugh4A">
            <property role="urfYy" value="2G88MBfMABC/GT" />
            <node concept="ugh4I" id="2iHTHhf87TL" role="urfY_">
              <ref role="ugh4V" node="2iHTHhf87So" resolve="fragile" />
              <node concept="7CXmI" id="2iHTHhf882Y" role="lGtFl">
                <node concept="1TM$A" id="2iHTHhf882Z" role="7EUXB" />
              </node>
            </node>
            <node concept="ugh4x" id="2iHTHhf87TM" role="urfY$">
              <property role="ugh4W" value="false" />
              <node concept="7CXmI" id="2iHTHhf8830" role="lGtFl">
                <node concept="1TM$A" id="2iHTHhf8831" role="7EUXB" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87TP" role="ugh4y">
          <property role="TrG5h" value="T13_EnumOrdering" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYx" id="2iHTHhf87TQ" role="ugh4A">
            <property role="urfYy" value="XdDXjLuOOZ/LT" />
            <node concept="ugh4I" id="2iHTHhf87TR" role="urfY_">
              <ref role="ugh4V" node="2iHTHhf87Sp" resolve="destination" />
              <node concept="7CXmI" id="2iHTHhf8832" role="lGtFl">
                <node concept="1TM$A" id="2iHTHhf8833" role="7EUXB" />
              </node>
            </node>
            <node concept="ugh4x" id="2iHTHhf87TS" role="urfY$">
              <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
              <ref role="ureBY" node="2iHTHhf87Sq" resolve="LOCAL" />
              <node concept="7CXmI" id="2iHTHhf8834" role="lGtFl">
                <node concept="1TM$A" id="2iHTHhf8835" role="7EUXB" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87TV" role="ugh4y">
          <property role="TrG5h" value="T14_NotInteger" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYz" id="2iHTHhf87TW" role="ugh4A">
            <node concept="ugh4I" id="2iHTHhf87TX" role="urfYS">
              <ref role="ugh4V" node="2iHTHhf87Sn" resolve="weight" />
              <node concept="7CXmI" id="2iHTHhf8836" role="lGtFl">
                <node concept="1TM$A" id="2iHTHhf8837" role="7EUXB" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87U0" role="ugh4y">
          <property role="TrG5h" value="T15_AndMismatch" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYw" id="2iHTHhf87U1" role="ugh4A">
            <node concept="ugh4I" id="2iHTHhf87U2" role="urfYA">
              <ref role="ugh4V" node="2iHTHhf87So" resolve="fragile" />
            </node>
            <node concept="ugh4I" id="2iHTHhf87U3" role="urfYT">
              <ref role="ugh4V" node="2iHTHhf87Sn" resolve="weight" />
              <node concept="7CXmI" id="2iHTHhf8838" role="lGtFl">
                <node concept="1TM$A" id="2iHTHhf8839" role="7EUXB" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87U6" role="ugh4y">
          <property role="TrG5h" value="T16_OrMismatch" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYw" id="2iHTHhf87U7" role="ugh4A">
            <property role="urfYB" value="7qFZH0JVTU8/OR" />
            <node concept="ugh4I" id="2iHTHhf87U8" role="urfYA">
              <ref role="ugh4V" node="2iHTHhf87So" resolve="fragile" />
            </node>
            <node concept="ugh4I" id="2iHTHhf87U9" role="urfYT">
              <ref role="ugh4V" node="2iHTHhf87Sp" resolve="destination" />
              <node concept="7CXmI" id="2iHTHhf883a" role="lGtFl">
                <node concept="1TM$A" id="2iHTHhf883b" role="7EUXB" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf87Uc" role="ugh4y">
          <property role="TrG5h" value="T17_NonBooleanCondition" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="ugh4x" id="2iHTHhf87Ud" role="ugh4A">
            <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
            <property role="ugh4X" value="1" />
            <node concept="7CXmI" id="2iHTHhf87Ue" role="lGtFl">
              <node concept="1TM$A" id="2iHTHhf87Uf" role="7EUXB" />
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf883u" role="ugh4y">
          <property role="TrG5h" value="T18_NominalEnumMismatch" />
          <ref role="ugh4T" node="2iHTHhf87Sv" resolve="Standard" />
          <node concept="urfYx" id="2iHTHhf883v" role="ugh4A">
            <node concept="ugh4I" id="2iHTHhf883w" role="urfY_">
              <ref role="ugh4V" node="2iHTHhf87Sp" resolve="destination" />
              <node concept="7CXmI" id="2iHTHhf88c_" role="lGtFl">
                <node concept="1TM$A" id="2iHTHhf88cA" role="7EUXB" />
              </node>
            </node>
            <node concept="ugh4x" id="2iHTHhf883x" role="urfY$">
              <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
              <ref role="ureBY" node="2iHTHhf87St" resolve="LOCAL" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf8X5j" role="1SKRRt">
      <node concept="ugh4x" id="2iHTHhf8X5k" role="1qenE9">
        <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
        <node concept="7CXmI" id="2iHTHhf8X5l" role="lGtFl">
          <node concept="1TM$A" id="2iHTHhf8X5m" role="7EUXB">
            <node concept="1DMPye" id="2iHTHhf8X5n" role="1DMPz9">
              <property role="1DMPyf" value="Error: Enum literal requires a value" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>


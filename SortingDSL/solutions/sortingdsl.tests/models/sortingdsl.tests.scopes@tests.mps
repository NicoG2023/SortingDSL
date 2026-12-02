<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:969081e1-0976-4097-8852-b7f09ba6177e(sortingdsl.tests.scopes@tests)">
  <persistence version="9" />
  <languages>
    <use id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test" version="6" />
    <use id="f61473f9-130f-42f6-b98d-6c438812c2f6" name="jetbrains.mps.baseLanguage.unitTest" version="1" />
    <use id="9bf2b397-617e-45f3-889f-5e87e67f57b2" name="sortingdsl" version="0" />
  </languages>
  <imports>
    <import index="qr7r" ref="r:5c2dec77-b1c4-4b4b-a808-5e675207431c(sortingdsl.sandbox.demo)" />
  </imports>
  <registry>
    <language id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test">
      <concept id="1215526290564" name="jetbrains.mps.lang.test.structure.NodeTypeCheckOperation" flags="ng" index="30Omv">
        <child id="1215526393912" name="type" index="31d$z" />
      </concept>
      <concept id="1215603922101" name="jetbrains.mps.lang.test.structure.NodeOperationsContainer" flags="ng" index="7CXmI">
        <child id="1215604436604" name="nodeOperations" index="7EUXB" />
      </concept>
      <concept id="511191073233700873" name="jetbrains.mps.lang.test.structure.ScopesTest" flags="ng" index="2rqxmr">
        <reference id="5449224527592117654" name="checkingReference" index="1BTHP0" />
        <child id="3655334166513314307" name="nodes" index="3KTr4d" />
      </concept>
      <concept id="1216913645126" name="jetbrains.mps.lang.test.structure.NodesTestCase" flags="lg" index="1lH9Xt">
        <property id="2616911529524314943" name="accessMode" index="3DII0k" />
        <child id="1217501822150" name="nodesToCheck" index="1SKRRt" />
      </concept>
      <concept id="1216989428737" name="jetbrains.mps.lang.test.structure.TestNode" flags="ng" index="1qefOq">
        <child id="1216989461394" name="nodeToCheck" index="1qenE9" />
      </concept>
      <concept id="3655334166513314291" name="jetbrains.mps.lang.test.structure.ScopesExpectedNode" flags="ng" index="3KTrbX">
        <reference id="4052780437578824735" name="ref" index="3AHY9a" />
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
      <concept id="5606648286671941448" name="sortingdsl.structure.ComparisonExpression" flags="ng" index="urfYx">
        <property id="5606648286671941451" name="operator" index="urfYy" />
        <child id="5606648286671941453" name="right" index="urfY$" />
        <child id="5606648286671941452" name="left" index="urfY_" />
      </concept>
      <concept id="5606648286671941450" name="sortingdsl.structure.NotExpression" flags="ng" index="urfYz">
        <child id="5606648286671941457" name="operand" index="urfYS" />
      </concept>
      <concept id="7606915322565122138" name="sortingdsl.structure.SortingBoolType" flags="ng" index="2Gqm_O" />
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
  <node concept="1lH9Xt" id="2iHTHhf3jwY">
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <property role="TrG5h" value="LocalAttributeScopeTest" />
    <node concept="1qefOq" id="2iHTHhf3jwZ" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf3jx0" role="1qenE9">
        <property role="TrG5h" value="ScopeFixture" />
        <node concept="ugh4E" id="2iHTHhf3jx1" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ugh4H" id="2iHTHhf3jx2" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4G" id="2iHTHhf3jx3" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhf3jx2" resolve="Standard" />
          <node concept="urfYz" id="2iHTHhf3jx4" role="ugh4A">
            <node concept="ugh4I" id="2iHTHhf3jx5" role="urfYS">
              <ref role="ugh4V" node="2iHTHhf3jx1" resolve="fragile" />
              <node concept="2rqxmr" id="2iHTHhf3jxf" role="lGtFl">
                <ref role="1BTHP0" node="2iHTHhf3jx1" resolve="fragile" />
                <node concept="3KTrbX" id="2iHTHhf3jxg" role="3KTr4d">
                  <ref role="3AHY9a" node="2iHTHhf3jx1" resolve="fragile" />
                </node>
                <node concept="3KTrbX" id="2iHTHhf8X3R" role="3KTr4d">
                  <ref role="3AHY9a" node="2iHTHhf8X3A" resolve="weight" />
                </node>
                <node concept="3KTrbX" id="2iHTHhf8X3S" role="3KTr4d">
                  <ref role="3AHY9a" node="2iHTHhf8X3B" resolve="destination" />
                </node>
                <node concept="3KTrbX" id="2iHTHhf8X3T" role="3KTr4d">
                  <ref role="3AHY9a" node="2iHTHhf8X3E" resolve="priority" />
                </node>
              </node>
            </node>
          </node>
          <node concept="2rqxmr" id="2iHTHhf8X3U" role="lGtFl">
            <ref role="1BTHP0" node="2iHTHhf3jx2" resolve="Standard" />
            <node concept="3KTrbX" id="2iHTHhf8X3V" role="3KTr4d">
              <ref role="3AHY9a" node="2iHTHhf3jx2" resolve="Standard" />
            </node>
            <node concept="3KTrbX" id="2iHTHhf8X3W" role="3KTr4d">
              <ref role="3AHY9a" node="2iHTHhf8X3H" resolve="Heavy" />
            </node>
          </node>
        </node>
        <node concept="ukgVr" id="2iHTHhf8X3A" role="ugh4w">
          <property role="TrG5h" value="weight" />
          <property role="ukgVs" value="0" />
          <property role="ukgVv" value="20" />
        </node>
        <node concept="ukgVq" id="2iHTHhf8X3B" role="ugh4w">
          <property role="TrG5h" value="destination" />
          <node concept="ukgVt" id="2iHTHhf8X3C" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="2iHTHhf8X3D" role="ukgVu">
            <property role="TrG5h" value="INTERNATIONAL" />
          </node>
        </node>
        <node concept="ukgVq" id="2iHTHhf8X3E" role="ugh4w">
          <property role="TrG5h" value="priority" />
          <node concept="ukgVt" id="2iHTHhf8X3F" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="2iHTHhf8X3G" role="ukgVu">
            <property role="TrG5h" value="HIGH" />
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf8X3H" role="ugh4z">
          <property role="TrG5h" value="Heavy" />
        </node>
        <node concept="ugh4G" id="2iHTHhf8X46" role="ugh4y">
          <property role="TrG5h" value="R2_weightScope" />
          <ref role="ugh4T" node="2iHTHhf3jx2" resolve="Standard" />
          <node concept="urfYx" id="2iHTHhf8X47" role="ugh4A">
            <property role="urfYy" value="2G88MBfMABC/GT" />
            <node concept="ugh4I" id="2iHTHhf8X48" role="urfY_">
              <ref role="ugh4V" node="2iHTHhf8X3A" resolve="weight" />
              <node concept="2rqxmr" id="2iHTHhf8X4n" role="lGtFl">
                <ref role="1BTHP0" node="2iHTHhf8X3A" resolve="weight" />
                <node concept="3KTrbX" id="2iHTHhf8X4o" role="3KTr4d">
                  <ref role="3AHY9a" node="2iHTHhf3jx1" resolve="fragile" />
                </node>
                <node concept="3KTrbX" id="2iHTHhf8X4p" role="3KTr4d">
                  <ref role="3AHY9a" node="2iHTHhf8X3A" resolve="weight" />
                </node>
                <node concept="3KTrbX" id="2iHTHhf8X4q" role="3KTr4d">
                  <ref role="3AHY9a" node="2iHTHhf8X3B" resolve="destination" />
                </node>
                <node concept="3KTrbX" id="2iHTHhf8X4r" role="3KTr4d">
                  <ref role="3AHY9a" node="2iHTHhf8X3E" resolve="priority" />
                </node>
              </node>
            </node>
            <node concept="ugh4x" id="2iHTHhf8X49" role="urfY$">
              <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
              <property role="ugh4X" value="0" />
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf8X4a" role="ugh4y">
          <property role="TrG5h" value="R3_enumScope" />
          <ref role="ugh4T" node="2iHTHhf3jx2" resolve="Standard" />
          <node concept="urfYx" id="2iHTHhf8X4b" role="ugh4A">
            <node concept="ugh4I" id="2iHTHhf8X4c" role="urfY_">
              <ref role="ugh4V" node="2iHTHhf8X3B" resolve="destination" />
            </node>
            <node concept="ugh4x" id="2iHTHhf8X4d" role="urfY$">
              <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
              <ref role="ureBY" node="2iHTHhf8X3C" resolve="LOCAL" />
              <node concept="2rqxmr" id="2iHTHhf8X4s" role="lGtFl">
                <ref role="1BTHP0" node="2iHTHhf8X3C" resolve="LOCAL" />
                <node concept="3KTrbX" id="2iHTHhf8X4t" role="3KTr4d">
                  <ref role="3AHY9a" node="2iHTHhf8X3C" resolve="LOCAL" />
                </node>
                <node concept="3KTrbX" id="2iHTHhf8X4u" role="3KTr4d">
                  <ref role="3AHY9a" node="2iHTHhf8X3D" resolve="INTERNATIONAL" />
                </node>
                <node concept="3KTrbX" id="2iHTHhf8X4v" role="3KTr4d">
                  <ref role="3AHY9a" node="2iHTHhf8X3F" resolve="LOCAL" />
                </node>
                <node concept="3KTrbX" id="2iHTHhf8X4w" role="3KTr4d">
                  <ref role="3AHY9a" node="2iHTHhf8X3G" resolve="HIGH" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf8X4x" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf8X4y" role="1qenE9">
        <property role="TrG5h" value="OtherSystemCandidate" />
        <node concept="ugh4E" id="2iHTHhf8X4z" role="ugh4w">
          <property role="TrG5h" value="otherFlag" />
        </node>
        <node concept="ukgVq" id="2iHTHhf8X4$" role="ugh4w">
          <property role="TrG5h" value="otherMode" />
          <node concept="ukgVt" id="2iHTHhf8X4_" role="ukgVu">
            <property role="TrG5h" value="REMOTE" />
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf8X4A" role="ugh4z">
          <property role="TrG5h" value="Foreign" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf8X4K" role="1SKRRt">
      <node concept="ugh4x" id="2iHTHhf8X4L" role="1qenE9">
        <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
        <property role="ugh4X" value="1" />
        <ref role="ureBY" node="2iHTHhf8X3C" resolve="LOCAL" />
        <node concept="7CXmI" id="2iHTHhf8X4M" role="lGtFl">
          <node concept="30Omv" id="2iHTHhf8X4N" role="7EUXB">
            <node concept="2Gqm_R" id="2iHTHhf8X4O" role="31d$z" />
          </node>
        </node>
        <node concept="2rqxmr" id="2iHTHhf8X4P" role="lGtFl">
          <ref role="1BTHP0" node="2iHTHhf8X3C" resolve="LOCAL" />
          <node concept="3KTrbX" id="2iHTHhf8X4Q" role="3KTr4d">
            <ref role="3AHY9a" node="2iHTHhf8X3C" resolve="LOCAL" />
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf8X53" role="1SKRRt">
      <node concept="ugh4x" id="2iHTHhf8X54" role="1qenE9">
        <property role="ugh4W" value="true" />
        <ref role="ureBY" node="2iHTHhf8X3F" resolve="LOCAL" />
        <node concept="7CXmI" id="2iHTHhf8X55" role="lGtFl">
          <node concept="30Omv" id="2iHTHhf8X56" role="7EUXB">
            <node concept="2Gqm_O" id="2iHTHhf8X57" role="31d$z" />
          </node>
        </node>
        <node concept="2rqxmr" id="2iHTHhf8X58" role="lGtFl">
          <ref role="1BTHP0" node="2iHTHhf8X3F" resolve="LOCAL" />
          <node concept="3KTrbX" id="2iHTHhf8X59" role="3KTr4d">
            <ref role="3AHY9a" node="2iHTHhf8X3F" resolve="LOCAL" />
          </node>
        </node>
      </node>
    </node>
  </node>
</model>


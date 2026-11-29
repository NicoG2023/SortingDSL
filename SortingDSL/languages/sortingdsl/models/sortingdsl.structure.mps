<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:4e977bc6-b449-41a3-9d94-2b3a50da8882(sortingdsl.structure)">
  <persistence version="9" />
  <languages>
    <devkit ref="78434eb8-b0e5-444b-850d-e7c4ad2da9ab(jetbrains.mps.devkit.aspect.structure)" />
  </languages>
  <imports>
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" implicit="true" />
  </imports>
  <registry>
    <language id="c72da2b9-7cce-4447-8389-f407dc1158b7" name="jetbrains.mps.lang.structure">
      <concept id="3348158742936976480" name="jetbrains.mps.lang.structure.structure.EnumerationMemberDeclaration" flags="ng" index="25R33">
        <property id="1421157252384165432" name="memberId" index="3tVfz5" />
        <property id="672037151186491528" name="presentation" index="1L1pqM" />
      </concept>
      <concept id="3348158742936976479" name="jetbrains.mps.lang.structure.structure.EnumerationDeclaration" flags="ng" index="25R3W">
        <reference id="1075010451642646892" name="defaultMember" index="1H5jkz" />
        <child id="3348158742936976577" name="members" index="25R1y" />
      </concept>
      <concept id="1082978164218" name="jetbrains.mps.lang.structure.structure.DataTypeDeclaration" flags="ng" index="AxPO6">
        <property id="7791109065626895363" name="datatypeId" index="3F6X1D" />
      </concept>
      <concept id="1169125787135" name="jetbrains.mps.lang.structure.structure.AbstractConceptDeclaration" flags="ig" index="PkWjJ">
        <property id="6714410169261853888" name="conceptId" index="EcuMT" />
        <property id="4628067390765907488" name="conceptShortDescription" index="R4oN_" />
        <property id="4628067390765956802" name="abstract" index="R5$K7" />
        <property id="5092175715804935370" name="conceptAlias" index="34LRSv" />
        <child id="1071489727083" name="linkDeclaration" index="1TKVEi" />
        <child id="1071489727084" name="propertyDeclaration" index="1TKVEl" />
      </concept>
      <concept id="1169127622168" name="jetbrains.mps.lang.structure.structure.InterfaceConceptReference" flags="ig" index="PrWs8">
        <reference id="1169127628841" name="intfc" index="PrY4T" />
      </concept>
      <concept id="1071489090640" name="jetbrains.mps.lang.structure.structure.ConceptDeclaration" flags="ig" index="1TIwiD">
        <property id="1096454100552" name="rootable" index="19KtqR" />
        <reference id="1071489389519" name="extends" index="1TJDcQ" />
        <child id="1169129564478" name="implements" index="PzmwI" />
      </concept>
      <concept id="1071489288299" name="jetbrains.mps.lang.structure.structure.PropertyDeclaration" flags="ig" index="1TJgyi">
        <property id="241647608299431129" name="propertyId" index="IQ2nx" />
        <reference id="1082985295845" name="dataType" index="AX2Wp" />
      </concept>
      <concept id="1071489288298" name="jetbrains.mps.lang.structure.structure.LinkDeclaration" flags="ig" index="1TJgyj">
        <property id="1071599776563" name="role" index="20kJfa" />
        <property id="1071599893252" name="sourceCardinality" index="20lbJX" />
        <property id="1071599937831" name="metaClass" index="20lmBu" />
        <property id="241647608299431140" name="linkId" index="IQ2ns" />
        <reference id="1071599976176" name="target" index="20lvS9" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="25R3W" id="4ReOe_jzW6U">
    <property role="3F6X1D" value="5606648286670733754" />
    <property role="TrG5h" value="LiteralKind" />
    <ref role="1H5jkz" node="4ReOe_jzW6X" resolve="BOOLEAN" />
    <node concept="25R33" id="4ReOe_jzW6W" role="25R1y">
      <property role="3tVfz5" value="3673498395331267601" />
      <property role="TrG5h" value="INTEGER" />
      <property role="1L1pqM" value="Integer" />
    </node>
    <node concept="25R33" id="4ReOe_jzW6X" role="25R1y">
      <property role="3tVfz5" value="5108508805518216257" />
      <property role="TrG5h" value="BOOLEAN" />
      <property role="1L1pqM" value="Boolean" />
    </node>
    <node concept="25R33" id="4ReOe_jzW6Y" role="25R1y">
      <property role="3tVfz5" value="1233476907825823420" />
      <property role="TrG5h" value="ENUM" />
      <property role="1L1pqM" value="Enum" />
    </node>
  </node>
  <node concept="1TIwiD" id="4ReOe_jzW71">
    <property role="EcuMT" value="5606648286670733761" />
    <property role="TrG5h" value="SortingSystem" />
    <property role="R4oN_" value="Root sorting system" />
    <property role="19KtqR" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4ReOe_jzW79" role="1TKVEi">
      <property role="IQ2ns" value="5606648286670733769" />
      <property role="20kJfa" value="attributes" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4ReOe_jzW72" resolve="Attribute" />
    </node>
    <node concept="1TJgyj" id="4ReOe_jzW7a" role="1TKVEi">
      <property role="IQ2ns" value="5606648286670733770" />
      <property role="20kJfa" value="zones" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4ReOe_jzW74" resolve="SortingZone" />
    </node>
    <node concept="1TJgyj" id="4ReOe_jzW7b" role="1TKVEi">
      <property role="IQ2ns" value="5606648286670733771" />
      <property role="20kJfa" value="rules" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj5/_0__n" />
      <ref role="20lvS9" node="4ReOe_jzW75" resolve="ClassificationRule" />
    </node>
    <node concept="PrWs8" id="4ReOe_jzW7c" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="4ReOe_jzW72">
    <property role="EcuMT" value="5606648286670733762" />
    <property role="TrG5h" value="Attribute" />
    <property role="R4oN_" value="Base sorting attribute" />
    <property role="R5$K7" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="4ReOe_jzW7d" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="4ReOe_jzW73">
    <property role="EcuMT" value="5606648286670733763" />
    <property role="TrG5h" value="BooleanAttribute" />
    <property role="R4oN_" value="Boolean attribute" />
    <ref role="1TJDcQ" node="4ReOe_jzW72" resolve="Attribute" />
  </node>
  <node concept="1TIwiD" id="4ReOe_jzW74">
    <property role="EcuMT" value="5606648286670733764" />
    <property role="TrG5h" value="SortingZone" />
    <property role="R4oN_" value="Destination zone" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="4ReOe_jzW7e" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="4ReOe_jzW75">
    <property role="EcuMT" value="5606648286670733765" />
    <property role="TrG5h" value="ClassificationRule" />
    <property role="R4oN_" value="Boolean classification rule" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="4ReOe_jzW7f" role="1TKVEi">
      <property role="IQ2ns" value="5606648286670733775" />
      <property role="20kJfa" value="condition" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4ReOe_jzW76" resolve="Expression" />
    </node>
    <node concept="1TJgyj" id="4ReOe_jzW7g" role="1TKVEi">
      <property role="IQ2ns" value="5606648286670733776" />
      <property role="20kJfa" value="target" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4ReOe_jzW74" resolve="SortingZone" />
    </node>
    <node concept="PrWs8" id="4ReOe_jzW7h" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="1TIwiD" id="4ReOe_jzW76">
    <property role="EcuMT" value="5606648286670733766" />
    <property role="TrG5h" value="Expression" />
    <property role="R4oN_" value="Base boolean expression" />
    <property role="R5$K7" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
  </node>
  <node concept="1TIwiD" id="4ReOe_jzW77">
    <property role="EcuMT" value="5606648286670733767" />
    <property role="TrG5h" value="AttributeReference" />
    <property role="R4oN_" value="Reference to an attribute" />
    <ref role="1TJDcQ" node="4ReOe_jzW76" resolve="Expression" />
    <node concept="1TJgyj" id="4ReOe_jzW7i" role="1TKVEi">
      <property role="IQ2ns" value="5606648286670733778" />
      <property role="20kJfa" value="attribute" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4ReOe_jzW72" resolve="Attribute" />
    </node>
  </node>
  <node concept="1TIwiD" id="4ReOe_jzW78">
    <property role="EcuMT" value="5606648286670733768" />
    <property role="TrG5h" value="Literal" />
    <property role="R4oN_" value="Typed literal" />
    <ref role="1TJDcQ" node="4ReOe_jzW76" resolve="Expression" />
    <node concept="1TJgyi" id="4ReOe_jzW7j" role="1TKVEl">
      <property role="IQ2nx" value="5606648286670733779" />
      <property role="TrG5h" value="kind" />
      <ref role="AX2Wp" node="4ReOe_jzW6U" resolve="LiteralKind" />
    </node>
    <node concept="1TJgyi" id="4ReOe_jzW7k" role="1TKVEl">
      <property role="IQ2nx" value="5606648286670733780" />
      <property role="TrG5h" value="integerValue" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="1TJgyi" id="4ReOe_jzW7l" role="1TKVEl">
      <property role="IQ2nx" value="5606648286670733781" />
      <property role="TrG5h" value="booleanValue" />
      <ref role="AX2Wp" to="tpck:fKAQMTB" resolve="boolean" />
    </node>
    <node concept="1TJgyj" id="4ReOe_jCz$n" role="1TKVEi">
      <property role="IQ2ns" value="5606648286671943959" />
      <property role="20kJfa" value="enumValue" />
      <ref role="20lvS9" node="4ReOe_jBXSO" resolve="EnumValue" />
    </node>
  </node>
  <node concept="1TIwiD" id="4ReOe_jBXSM">
    <property role="EcuMT" value="5606648286671789618" />
    <property role="TrG5h" value="IntegerAttribute" />
    <property role="R4oN_" value="An integer-valued sorting attribute." />
    <ref role="1TJDcQ" node="4ReOe_jzW72" resolve="Attribute" />
    <node concept="1TJgyi" id="4ReOe_jBXSP" role="1TKVEl">
      <property role="IQ2nx" value="5606648286671789621" />
      <property role="TrG5h" value="min" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="1TJgyi" id="4ReOe_jBXSQ" role="1TKVEl">
      <property role="IQ2nx" value="5606648286671789622" />
      <property role="TrG5h" value="max" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
  </node>
  <node concept="1TIwiD" id="4ReOe_jBXSN">
    <property role="EcuMT" value="5606648286671789619" />
    <property role="TrG5h" value="EnumAttribute" />
    <property role="R4oN_" value="An attribute with model-defined enumerated values." />
    <ref role="1TJDcQ" node="4ReOe_jzW72" resolve="Attribute" />
    <node concept="1TJgyj" id="4ReOe_jBXSR" role="1TKVEi">
      <property role="IQ2ns" value="5606648286671789623" />
      <property role="20kJfa" value="values" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj6/_1__n" />
      <ref role="20lvS9" node="4ReOe_jBXSO" resolve="EnumValue" />
    </node>
  </node>
  <node concept="1TIwiD" id="4ReOe_jBXSO">
    <property role="EcuMT" value="5606648286671789620" />
    <property role="TrG5h" value="EnumValue" />
    <property role="R4oN_" value="A named value owned by an enumeration attribute." />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="4ReOe_jBXSS" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
  </node>
  <node concept="25R3W" id="4ReOe_jCyWS">
    <property role="3F6X1D" value="5606648286671941432" />
    <property role="TrG5h" value="ComparisonOperator" />
    <ref role="1H5jkz" node="4ReOe_jCyWU" resolve="EQ" />
    <node concept="25R33" id="4ReOe_jCyWU" role="25R1y">
      <property role="3tVfz5" value="7245473368422160120" />
      <property role="TrG5h" value="EQ" />
      <property role="1L1pqM" value="==" />
    </node>
    <node concept="25R33" id="4ReOe_jCyWV" role="25R1y">
      <property role="3tVfz5" value="1844961585056768821" />
      <property role="TrG5h" value="NE" />
      <property role="1L1pqM" value="!=" />
    </node>
    <node concept="25R33" id="4ReOe_jCyWW" role="25R1y">
      <property role="3tVfz5" value="1102722016801934655" />
      <property role="TrG5h" value="LT" />
      <property role="1L1pqM" value="&lt;" />
    </node>
    <node concept="25R33" id="4ReOe_jCyWX" role="25R1y">
      <property role="3tVfz5" value="3621019134162680409" />
      <property role="TrG5h" value="LE" />
      <property role="1L1pqM" value="&lt;=" />
    </node>
    <node concept="25R33" id="4ReOe_jCyWY" role="25R1y">
      <property role="3tVfz5" value="3100767005931366888" />
      <property role="TrG5h" value="GT" />
      <property role="1L1pqM" value="&gt;" />
    </node>
    <node concept="25R33" id="4ReOe_jCyWZ" role="25R1y">
      <property role="3tVfz5" value="7631984521225835938" />
      <property role="TrG5h" value="GE" />
      <property role="1L1pqM" value="&gt;=" />
    </node>
  </node>
  <node concept="25R3W" id="4ReOe_jCyX2">
    <property role="3F6X1D" value="5606648286671941442" />
    <property role="TrG5h" value="LogicalOperator" />
    <ref role="1H5jkz" node="4ReOe_jCyX4" resolve="AND" />
    <node concept="25R33" id="4ReOe_jCyX4" role="25R1y">
      <property role="3tVfz5" value="3864642129343499604" />
      <property role="TrG5h" value="AND" />
      <property role="1L1pqM" value="AND" />
    </node>
    <node concept="25R33" id="4ReOe_jCyX5" role="25R1y">
      <property role="3tVfz5" value="8551208487603904136" />
      <property role="TrG5h" value="OR" />
      <property role="1L1pqM" value="OR" />
    </node>
  </node>
  <node concept="1TIwiD" id="4ReOe_jCyX8">
    <property role="EcuMT" value="5606648286671941448" />
    <property role="TrG5h" value="ComparisonExpression" />
    <property role="34LRSv" value="compare" />
    <property role="R4oN_" value="Comparison between two expressions." />
    <ref role="1TJDcQ" node="4ReOe_jzW76" resolve="Expression" />
    <node concept="1TJgyi" id="4ReOe_jCyXb" role="1TKVEl">
      <property role="IQ2nx" value="5606648286671941451" />
      <property role="TrG5h" value="operator" />
      <ref role="AX2Wp" node="4ReOe_jCyWS" resolve="ComparisonOperator" />
    </node>
    <node concept="1TJgyj" id="4ReOe_jCyXc" role="1TKVEi">
      <property role="IQ2ns" value="5606648286671941452" />
      <property role="20kJfa" value="left" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4ReOe_jzW76" resolve="Expression" />
    </node>
    <node concept="1TJgyj" id="4ReOe_jCyXd" role="1TKVEi">
      <property role="IQ2ns" value="5606648286671941453" />
      <property role="20kJfa" value="right" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4ReOe_jzW76" resolve="Expression" />
    </node>
  </node>
  <node concept="1TIwiD" id="4ReOe_jCyX9">
    <property role="EcuMT" value="5606648286671941449" />
    <property role="TrG5h" value="LogicalExpression" />
    <property role="34LRSv" value="logical" />
    <property role="R4oN_" value="Logical combination of two expressions." />
    <ref role="1TJDcQ" node="4ReOe_jzW76" resolve="Expression" />
    <node concept="1TJgyi" id="4ReOe_jCyXe" role="1TKVEl">
      <property role="IQ2nx" value="5606648286671941454" />
      <property role="TrG5h" value="operator" />
      <ref role="AX2Wp" node="4ReOe_jCyX2" resolve="LogicalOperator" />
    </node>
    <node concept="1TJgyj" id="4ReOe_jCyXf" role="1TKVEi">
      <property role="IQ2ns" value="5606648286671941455" />
      <property role="20kJfa" value="left" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4ReOe_jzW76" resolve="Expression" />
    </node>
    <node concept="1TJgyj" id="4ReOe_jCyXg" role="1TKVEi">
      <property role="IQ2ns" value="5606648286671941456" />
      <property role="20kJfa" value="right" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4ReOe_jzW76" resolve="Expression" />
    </node>
  </node>
  <node concept="1TIwiD" id="4ReOe_jCyXa">
    <property role="EcuMT" value="5606648286671941450" />
    <property role="TrG5h" value="NotExpression" />
    <property role="34LRSv" value="not" />
    <property role="R4oN_" value="Negation of an expression." />
    <ref role="1TJDcQ" node="4ReOe_jzW76" resolve="Expression" />
    <node concept="1TJgyj" id="4ReOe_jCyXh" role="1TKVEi">
      <property role="IQ2ns" value="5606648286671941457" />
      <property role="20kJfa" value="operand" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4ReOe_jzW76" resolve="Expression" />
    </node>
  </node>
  <node concept="1TIwiD" id="6AhciV5Y5xp">
    <property role="EcuMT" value="7606915322565122137" />
    <property role="TrG5h" value="SortingIntType" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
  </node>
  <node concept="1TIwiD" id="6AhciV5Y5xq">
    <property role="EcuMT" value="7606915322565122138" />
    <property role="TrG5h" value="SortingBoolType" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
  </node>
  <node concept="1TIwiD" id="6AhciV5Y5xr">
    <property role="EcuMT" value="7606915322565122139" />
    <property role="TrG5h" value="SortingEnumType" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="6AhciV5Yo24" role="1TKVEi">
      <property role="IQ2ns" value="7606915322565197956" />
      <property role="20kJfa" value="attribute" />
      <property role="20lbJX" value="fLJekj4/_1" />
      <ref role="20lvS9" node="4ReOe_jBXSN" resolve="EnumAttribute" />
    </node>
  </node>
</model>


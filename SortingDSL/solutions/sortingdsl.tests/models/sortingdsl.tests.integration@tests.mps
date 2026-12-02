<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:fa6792fc-1585-4439-b4d5-2d5a19d6148f(sortingdsl.tests.integration@tests)">
  <persistence version="9" />
  <languages>
    <use id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test" version="6" />
    <use id="f61473f9-130f-42f6-b98d-6c438812c2f6" name="jetbrains.mps.baseLanguage.unitTest" version="1" />
    <use id="9bf2b397-617e-45f3-889f-5e87e67f57b2" name="sortingdsl" version="0" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <use id="fd392034-7849-419d-9071-12563d152375" name="jetbrains.mps.baseLanguage.closures" version="0" />
  </languages>
  <imports>
    <import index="m2vl" ref="r:fd0b591b-b6d8-4c61-bf58-a1e33ac59388(sortingdsl.reasoner.adapter)" />
    <import index="xlxw" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.math(JDK/)" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
    <import index="33ny" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util(JDK/)" />
    <import index="mhbf" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.model(MPS.OpenAPI/)" />
    <import index="c17a" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.language(MPS.OpenAPI/)" />
    <import index="qdam" ref="r:88d6f39c-558b-4660-b737-338f24c3f0bd(sortingdsl.reasoner.core)" />
  </imports>
  <registry>
    <language id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test">
      <concept id="1216913645126" name="jetbrains.mps.lang.test.structure.NodesTestCase" flags="lg" index="1lH9Xt">
        <property id="2616911529524314943" name="accessMode" index="3DII0k" />
        <child id="1217501822150" name="nodesToCheck" index="1SKRRt" />
        <child id="1217501895093" name="testMethods" index="1SL9yI" />
      </concept>
      <concept id="1216989428737" name="jetbrains.mps.lang.test.structure.TestNode" flags="ng" index="1qefOq">
        <child id="1216989461394" name="nodeToCheck" index="1qenE9" />
      </concept>
      <concept id="1210673684636" name="jetbrains.mps.lang.test.structure.TestNodeAnnotation" flags="ng" index="3xLA65" />
      <concept id="1210674524691" name="jetbrains.mps.lang.test.structure.TestNodeReference" flags="nn" index="3xONca">
        <reference id="1210674534086" name="declaration" index="3xOPvv" />
      </concept>
      <concept id="1225978065297" name="jetbrains.mps.lang.test.structure.SimpleNodeTest" flags="ng" index="1LZb2c" />
    </language>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1080223426719" name="jetbrains.mps.baseLanguage.structure.OrExpression" flags="nn" index="22lmx$" />
      <concept id="1215693861676" name="jetbrains.mps.baseLanguage.structure.BaseAssignmentExpression" flags="nn" index="d038R">
        <child id="1068498886297" name="rValue" index="37vLTx" />
        <child id="1068498886295" name="lValue" index="37vLTJ" />
      </concept>
      <concept id="1153422305557" name="jetbrains.mps.baseLanguage.structure.LessThanOrEqualsExpression" flags="nn" index="2dkUwp" />
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="1239714755177" name="jetbrains.mps.baseLanguage.structure.AbstractUnaryNumberOperation" flags="nn" index="2$Kvd9">
        <child id="1239714902950" name="expression" index="2$L3a6" />
      </concept>
      <concept id="1154032098014" name="jetbrains.mps.baseLanguage.structure.AbstractLoopStatement" flags="nn" index="2LF5Ji">
        <child id="1154032183016" name="body" index="2LFqv$" />
      </concept>
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1083260308424" name="jetbrains.mps.baseLanguage.structure.EnumConstantReference" flags="nn" index="Rm8GO">
        <reference id="1083260308426" name="enumConstantDeclaration" index="Rm8GQ" />
        <reference id="1144432896254" name="enumClass" index="1Px2BO" />
      </concept>
      <concept id="1145552977093" name="jetbrains.mps.baseLanguage.structure.GenericNewExpression" flags="nn" index="2ShNRf">
        <child id="1145553007750" name="creator" index="2ShVmc" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1081236700938" name="jetbrains.mps.baseLanguage.structure.StaticMethodDeclaration" flags="ig" index="2YIFZL" />
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1164991038168" name="jetbrains.mps.baseLanguage.structure.ThrowStatement" flags="nn" index="YS8fn">
        <child id="1164991057263" name="throwable" index="YScLw" />
      </concept>
      <concept id="1070533707846" name="jetbrains.mps.baseLanguage.structure.StaticFieldReference" flags="nn" index="10M0yZ">
        <reference id="1144433057691" name="classifier" index="1PxDUh" />
      </concept>
      <concept id="1070534058343" name="jetbrains.mps.baseLanguage.structure.NullLiteral" flags="nn" index="10Nm6u" />
      <concept id="1070534370425" name="jetbrains.mps.baseLanguage.structure.IntegerType" flags="in" index="10Oyi0" />
      <concept id="1070534644030" name="jetbrains.mps.baseLanguage.structure.BooleanType" flags="in" index="10P_77" />
      <concept id="1068390468198" name="jetbrains.mps.baseLanguage.structure.ClassConcept" flags="ig" index="312cEu" />
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1513279640923991009" name="jetbrains.mps.baseLanguage.structure.IGenericClassCreator" flags="ngI" index="366HgL">
        <property id="1513279640906337053" name="inferTypeParams" index="373rjd" />
      </concept>
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="1068498886292" name="jetbrains.mps.baseLanguage.structure.ParameterDeclaration" flags="ir" index="37vLTG" />
      <concept id="1068498886294" name="jetbrains.mps.baseLanguage.structure.AssignmentExpression" flags="nn" index="37vLTI" />
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="4269842503726207156" name="jetbrains.mps.baseLanguage.structure.LongLiteral" flags="nn" index="1adDum">
        <property id="4269842503726207157" name="value" index="1adDun" />
      </concept>
      <concept id="1068580123132" name="jetbrains.mps.baseLanguage.structure.BaseMethodDeclaration" flags="ng" index="3clF44">
        <child id="1068580123133" name="returnType" index="3clF45" />
        <child id="1068580123134" name="parameter" index="3clF46" />
        <child id="1068580123135" name="body" index="3clF47" />
      </concept>
      <concept id="1068580123152" name="jetbrains.mps.baseLanguage.structure.EqualsExpression" flags="nn" index="3clFbC" />
      <concept id="1068580123155" name="jetbrains.mps.baseLanguage.structure.ExpressionStatement" flags="nn" index="3clFbF">
        <child id="1068580123156" name="expression" index="3clFbG" />
      </concept>
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068580320020" name="jetbrains.mps.baseLanguage.structure.IntegerConstant" flags="nn" index="3cmrfG">
        <property id="1068580320021" name="value" index="3cmrfH" />
      </concept>
      <concept id="1068581242875" name="jetbrains.mps.baseLanguage.structure.PlusExpression" flags="nn" index="3cpWs3" />
      <concept id="1068581242878" name="jetbrains.mps.baseLanguage.structure.ReturnStatement" flags="nn" index="3cpWs6">
        <child id="1068581517676" name="expression" index="3cqZAk" />
      </concept>
      <concept id="1068581242864" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclarationStatement" flags="nn" index="3cpWs8">
        <child id="1068581242865" name="localVariableDeclaration" index="3cpWs9" />
      </concept>
      <concept id="1068581242867" name="jetbrains.mps.baseLanguage.structure.LongType" flags="in" index="3cpWsb" />
      <concept id="1068581242863" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclaration" flags="nr" index="3cpWsn" />
      <concept id="1068581517677" name="jetbrains.mps.baseLanguage.structure.VoidType" flags="in" index="3cqZAl" />
      <concept id="1081506762703" name="jetbrains.mps.baseLanguage.structure.GreaterThanExpression" flags="nn" index="3eOSWO" />
      <concept id="1081506773034" name="jetbrains.mps.baseLanguage.structure.LessThanExpression" flags="nn" index="3eOVzh" />
      <concept id="1081516740877" name="jetbrains.mps.baseLanguage.structure.NotExpression" flags="nn" index="3fqX7Q">
        <child id="1081516765348" name="expression" index="3fr31v" />
      </concept>
      <concept id="1154542696413" name="jetbrains.mps.baseLanguage.structure.ArrayCreatorWithInitializer" flags="nn" index="3g6Rrh">
        <child id="1154542793668" name="componentType" index="3g7fb8" />
        <child id="1154542803372" name="initValue" index="3g7hyw" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1212685548494" name="jetbrains.mps.baseLanguage.structure.ClassCreator" flags="nn" index="1pGfFk">
        <child id="1212687122400" name="typeParameter" index="1pMfVU" />
      </concept>
      <concept id="1107461130800" name="jetbrains.mps.baseLanguage.structure.Classifier" flags="ng" index="3pOWGL">
        <child id="5375687026011219971" name="member" index="jymVt" unordered="true" />
      </concept>
      <concept id="7812454656619025412" name="jetbrains.mps.baseLanguage.structure.LocalMethodCall" flags="nn" index="1rXfSq" />
      <concept id="1107535904670" name="jetbrains.mps.baseLanguage.structure.ClassifierType" flags="in" index="3uibUv">
        <reference id="1107535924139" name="classifier" index="3uigEE" />
        <child id="1109201940907" name="parameter" index="11_B2D" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
      <concept id="1214918800624" name="jetbrains.mps.baseLanguage.structure.PostfixIncrementExpression" flags="nn" index="3uNrnE" />
      <concept id="1073239437375" name="jetbrains.mps.baseLanguage.structure.NotEqualsExpression" flags="nn" index="3y3z36" />
      <concept id="1178549954367" name="jetbrains.mps.baseLanguage.structure.IVisible" flags="ngI" index="1B3ioH">
        <child id="1178549979242" name="visibility" index="1B3o_S" />
      </concept>
      <concept id="1144226303539" name="jetbrains.mps.baseLanguage.structure.ForeachStatement" flags="nn" index="1DcWWT">
        <child id="1144226360166" name="iterable" index="1DdaDG" />
      </concept>
      <concept id="1144230876926" name="jetbrains.mps.baseLanguage.structure.AbstractForStatement" flags="nn" index="1DupvO">
        <child id="1144230900587" name="variable" index="1Duv9x" />
      </concept>
      <concept id="1144231330558" name="jetbrains.mps.baseLanguage.structure.ForStatement" flags="nn" index="1Dw8fO">
        <child id="1144231399730" name="condition" index="1Dwp0S" />
        <child id="1144231408325" name="iteration" index="1Dwrff" />
      </concept>
      <concept id="1163668896201" name="jetbrains.mps.baseLanguage.structure.TernaryOperatorExpression" flags="nn" index="3K4zz7">
        <child id="1163668914799" name="condition" index="3K4Cdx" />
        <child id="1163668922816" name="ifTrue" index="3K4E3e" />
        <child id="1163668934364" name="ifFalse" index="3K4GZi" />
      </concept>
      <concept id="1146644602865" name="jetbrains.mps.baseLanguage.structure.PublicVisibility" flags="nn" index="3Tm1VV" />
      <concept id="1146644623116" name="jetbrains.mps.baseLanguage.structure.PrivateVisibility" flags="nn" index="3Tm6S6" />
      <concept id="1080120340718" name="jetbrains.mps.baseLanguage.structure.AndExpression" flags="nn" index="1Wc70l" />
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
  <node concept="1lH9Xt" id="2iHTHhf7quy">
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <property role="TrG5h" value="SortingSystemIntegrationTest" />
    <node concept="1qefOq" id="2iHTHhf7quz" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7qu$" role="1qenE9">
        <property role="TrG5h" value="TestSystem" />
        <node concept="ugh4E" id="2iHTHhf7qu_" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7quA" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7quB" role="ugh4z">
          <property role="TrG5h" value="Special" />
        </node>
        <node concept="ugh4G" id="2iHTHhf7quC" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhf7quB" resolve="Special" />
          <node concept="ugh4I" id="2iHTHhf7quD" role="ugh4A">
            <ref role="ugh4V" node="2iHTHhf7qu_" resolve="fragile" />
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7quE" role="ugh4y">
          <property role="TrG5h" value="R2" />
          <ref role="ugh4T" node="2iHTHhf7quA" resolve="Standard" />
          <node concept="ugh4x" id="2iHTHhf7quF" role="ugh4A">
            <property role="ugh4W" value="true" />
          </node>
        </node>
        <node concept="3xLA65" id="2iHTHhf7quG" role="lGtFl">
          <property role="TrG5h" value="TestSystem" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhfeE0C" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhfeE0D" role="1qenE9">
        <property role="TrG5h" value="SameDestination" />
        <node concept="ugh4E" id="2iHTHhfeE0E" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ugh4H" id="2iHTHhfeE0F" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="2iHTHhfeE0G" role="ugh4z">
          <property role="TrG5h" value="Special" />
        </node>
        <node concept="ugh4G" id="2iHTHhfeE0H" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhfeE0F" resolve="Standard" />
          <node concept="ugh4x" id="2iHTHhfeE0W" role="ugh4A">
            <property role="ugh4W" value="true" />
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhfeE0J" role="ugh4y">
          <property role="TrG5h" value="R2" />
          <ref role="ugh4T" node="2iHTHhfeE0F" resolve="Standard" />
          <node concept="ugh4x" id="2iHTHhfeE0K" role="ugh4A">
            <property role="ugh4W" value="true" />
          </node>
        </node>
        <node concept="3xLA65" id="2iHTHhfeE0L" role="lGtFl">
          <property role="TrG5h" value="SameDestination" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhfeE0u" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhfeE0v" role="1qenE9">
        <property role="TrG5h" value="PartialFirstConflict" />
        <node concept="ugh4E" id="2iHTHhfeE0w" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ugh4H" id="2iHTHhfeE0x" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="2iHTHhfeE0y" role="ugh4z">
          <property role="TrG5h" value="Special" />
        </node>
        <node concept="ugh4G" id="2iHTHhfeE0z" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhfeE0y" resolve="Special" />
          <node concept="ugh4x" id="2iHTHhfeE0V" role="ugh4A">
            <property role="ugh4W" value="true" />
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhfeE0_" role="ugh4y">
          <property role="TrG5h" value="R2" />
          <ref role="ugh4T" node="2iHTHhfeE0x" resolve="Standard" />
          <node concept="ugh4x" id="2iHTHhfeE0A" role="ugh4A">
            <property role="ugh4W" value="true" />
          </node>
        </node>
        <node concept="3xLA65" id="2iHTHhfeE0B" role="lGtFl">
          <property role="TrG5h" value="PartialFirstConflict" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7quH" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7quI" role="1qenE9">
        <property role="TrG5h" value="AttributeDemo" />
        <node concept="ukgVr" id="2iHTHhf7quJ" role="ugh4w">
          <property role="ukgVs" value="1" />
          <property role="ukgVv" value="30" />
          <property role="TrG5h" value="weight" />
        </node>
        <node concept="ugh4E" id="2iHTHhf7quK" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ukgVq" id="2iHTHhf7quL" role="ugh4w">
          <property role="TrG5h" value="destination" />
          <node concept="ukgVt" id="2iHTHhf7quM" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="2iHTHhf7quN" role="ukgVu">
            <property role="TrG5h" value="INTERNATIONAL" />
          </node>
        </node>
        <node concept="ukgVq" id="2iHTHhf7quO" role="ugh4w">
          <property role="TrG5h" value="priority" />
          <node concept="ukgVt" id="2iHTHhf7quP" role="ukgVu">
            <property role="TrG5h" value="LOW" />
          </node>
          <node concept="ukgVt" id="2iHTHhf7quQ" role="ukgVu">
            <property role="TrG5h" value="MEDIUM" />
          </node>
          <node concept="ukgVt" id="2iHTHhf7quR" role="ukgVu">
            <property role="TrG5h" value="HIGH" />
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf7quS" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7quT" role="ugh4z">
          <property role="TrG5h" value="Heavy" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7quU" role="ugh4z">
          <property role="TrG5h" value="Express" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7quV" role="ugh4z">
          <property role="TrG5h" value="Special" />
        </node>
        <node concept="3xLA65" id="2iHTHhf7quW" role="lGtFl">
          <property role="TrG5h" value="AttributeDemo" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7quX" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7quY" role="1qenE9">
        <property role="TrG5h" value="ExpressionDemo" />
        <node concept="ukgVr" id="2iHTHhf7quZ" role="ugh4w">
          <property role="ukgVs" value="1" />
          <property role="ukgVv" value="30" />
          <property role="TrG5h" value="weight" />
        </node>
        <node concept="ugh4E" id="2iHTHhf7qv0" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ukgVq" id="2iHTHhf7qv1" role="ugh4w">
          <property role="TrG5h" value="destination" />
          <node concept="ukgVt" id="2iHTHhf7qv2" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="2iHTHhf7qv3" role="ukgVu">
            <property role="TrG5h" value="INTERNATIONAL" />
          </node>
        </node>
        <node concept="ukgVq" id="2iHTHhf7qv4" role="ugh4w">
          <property role="TrG5h" value="priority" />
          <node concept="ukgVt" id="2iHTHhf7qv5" role="ukgVu">
            <property role="TrG5h" value="LOW" />
          </node>
          <node concept="ukgVt" id="2iHTHhf7qv6" role="ukgVu">
            <property role="TrG5h" value="MEDIUM" />
          </node>
          <node concept="ukgVt" id="2iHTHhf7qv7" role="ukgVu">
            <property role="TrG5h" value="HIGH" />
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf7qv8" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7qv9" role="ugh4z">
          <property role="TrG5h" value="Heavy" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7qva" role="ugh4z">
          <property role="TrG5h" value="Express" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7qvb" role="ugh4z">
          <property role="TrG5h" value="Special" />
        </node>
        <node concept="ugh4G" id="2iHTHhf7qvc" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhf7qv8" resolve="Standard" />
          <node concept="urfYw" id="2iHTHhf7qvd" role="ugh4A">
            <node concept="urfYx" id="2iHTHhf7qve" role="urfYA">
              <property role="urfYy" value="390sruKEbDp/LE" />
              <node concept="ugh4I" id="2iHTHhf7qvf" role="urfY_">
                <ref role="ugh4V" node="2iHTHhf7quZ" resolve="weight" />
              </node>
              <node concept="ugh4x" id="2iHTHhf7qvg" role="urfY$">
                <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                <property role="ugh4X" value="10" />
              </node>
            </node>
            <node concept="urfYx" id="2iHTHhf7qvh" role="urfYT">
              <node concept="ugh4I" id="2iHTHhf7qvi" role="urfY_">
                <ref role="ugh4V" node="2iHTHhf7qv1" resolve="destination" />
              </node>
              <node concept="ugh4x" id="2iHTHhf7qvj" role="urfY$">
                <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                <ref role="ureBY" node="2iHTHhf7qv2" resolve="LOCAL" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7qvk" role="ugh4y">
          <property role="TrG5h" value="R2" />
          <ref role="ugh4T" node="2iHTHhf7qv9" resolve="Heavy" />
          <node concept="urfYw" id="2iHTHhf7qvl" role="ugh4A">
            <node concept="urfYx" id="2iHTHhf7qvm" role="urfYA">
              <property role="urfYy" value="2G88MBfMABC/GT" />
              <node concept="ugh4I" id="2iHTHhf7qvn" role="urfY_">
                <ref role="ugh4V" node="2iHTHhf7quZ" resolve="weight" />
              </node>
              <node concept="ugh4x" id="2iHTHhf7qvo" role="urfY$">
                <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                <property role="ugh4X" value="10" />
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhf7qvp" role="urfYT">
              <node concept="ugh4I" id="2iHTHhf7qvq" role="urfYS">
                <ref role="ugh4V" node="2iHTHhf7qv0" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7qvr" role="ugh4y">
          <property role="TrG5h" value="R3" />
          <ref role="ugh4T" node="2iHTHhf7qva" resolve="Express" />
          <node concept="urfYw" id="2iHTHhf7qvs" role="ugh4A">
            <node concept="urfYx" id="2iHTHhf7qvt" role="urfYA">
              <property role="urfYy" value="6BEgnLIWxmy/GE" />
              <node concept="ugh4I" id="2iHTHhf7qvu" role="urfY_">
                <ref role="ugh4V" node="2iHTHhf7quZ" resolve="weight" />
              </node>
              <node concept="ugh4x" id="2iHTHhf7qvv" role="urfY$">
                <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                <property role="ugh4X" value="1" />
              </node>
            </node>
            <node concept="urfYx" id="2iHTHhf7qvw" role="urfYT">
              <property role="urfYy" value="XdDXjLuOOZ/LT" />
              <node concept="ugh4I" id="2iHTHhf7qvx" role="urfY_">
                <ref role="ugh4V" node="2iHTHhf7quZ" resolve="weight" />
              </node>
              <node concept="ugh4x" id="2iHTHhf7qvy" role="urfY$">
                <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                <property role="ugh4X" value="30" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7qvz" role="ugh4y">
          <property role="TrG5h" value="R4" />
          <ref role="ugh4T" node="2iHTHhf7qvb" resolve="Special" />
          <node concept="urfYw" id="2iHTHhf7qv$" role="ugh4A">
            <property role="urfYB" value="7qFZH0JVTU8/OR" />
            <node concept="urfYx" id="2iHTHhf7qv_" role="urfYA">
              <node concept="ugh4I" id="2iHTHhf7qvA" role="urfY_">
                <ref role="ugh4V" node="2iHTHhf7quZ" resolve="weight" />
              </node>
              <node concept="ugh4x" id="2iHTHhf7qvB" role="urfY$">
                <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                <property role="ugh4X" value="30" />
              </node>
            </node>
            <node concept="urfYx" id="2iHTHhf7qvC" role="urfYT">
              <property role="urfYy" value="1AqBG_tzecP/NE" />
              <node concept="ugh4I" id="2iHTHhf7qvD" role="urfY_">
                <ref role="ugh4V" node="2iHTHhf7qv4" resolve="priority" />
              </node>
              <node concept="ugh4x" id="2iHTHhf7qvE" role="urfY$">
                <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                <ref role="ureBY" node="2iHTHhf7qv5" resolve="LOW" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3xLA65" id="2iHTHhf7qvF" role="lGtFl">
          <property role="TrG5h" value="ExpressionDemo" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7qvG" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7qvH" role="1qenE9">
        <property role="TrG5h" value="DistributionCenter" />
        <node concept="ukgVr" id="2iHTHhf7qvI" role="ugh4w">
          <property role="ukgVs" value="1" />
          <property role="ukgVv" value="30" />
          <property role="TrG5h" value="weight" />
        </node>
        <node concept="ugh4E" id="2iHTHhf7qvJ" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ukgVq" id="2iHTHhf7qvK" role="ugh4w">
          <property role="TrG5h" value="destination" />
          <node concept="ukgVt" id="2iHTHhf7qvL" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="2iHTHhf7qvM" role="ukgVu">
            <property role="TrG5h" value="INTERNATIONAL" />
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf7qvN" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7qvO" role="ugh4z">
          <property role="TrG5h" value="Heavy" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7qvP" role="ugh4z">
          <property role="TrG5h" value="Express" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7qvQ" role="ugh4z">
          <property role="TrG5h" value="Special" />
        </node>
        <node concept="ugh4G" id="2iHTHhf7qvR" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhf7qvN" resolve="Standard" />
          <node concept="urfYw" id="2iHTHhf7qvS" role="ugh4A">
            <node concept="urfYw" id="2iHTHhf7qvT" role="urfYA">
              <node concept="urfYx" id="2iHTHhf7qvU" role="urfYA">
                <property role="urfYy" value="390sruKEbDp/LE" />
                <node concept="ugh4I" id="2iHTHhf7qvV" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7qvI" resolve="weight" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7qvW" role="urfY$">
                  <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                  <property role="ugh4X" value="10" />
                </node>
              </node>
              <node concept="urfYx" id="2iHTHhf7qvX" role="urfYT">
                <node concept="ugh4I" id="2iHTHhf7qvY" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7qvK" resolve="destination" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7qvZ" role="urfY$">
                  <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                  <ref role="ureBY" node="2iHTHhf7qvL" resolve="LOCAL" />
                </node>
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhf7qw0" role="urfYT">
              <node concept="ugh4I" id="2iHTHhf7qw1" role="urfYS">
                <ref role="ugh4V" node="2iHTHhf7qvJ" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7qw2" role="ugh4y">
          <property role="TrG5h" value="R2" />
          <ref role="ugh4T" node="2iHTHhf7qvO" resolve="Heavy" />
          <node concept="urfYw" id="2iHTHhf7qw3" role="ugh4A">
            <node concept="urfYw" id="2iHTHhf7qw4" role="urfYA">
              <node concept="urfYx" id="2iHTHhf7qw5" role="urfYA">
                <property role="urfYy" value="2G88MBfMABC/GT" />
                <node concept="ugh4I" id="2iHTHhf7qw6" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7qvI" resolve="weight" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7qw7" role="urfY$">
                  <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                  <property role="ugh4X" value="10" />
                </node>
              </node>
              <node concept="urfYx" id="2iHTHhf7qw8" role="urfYT">
                <node concept="ugh4I" id="2iHTHhf7qw9" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7qvK" resolve="destination" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7qwa" role="urfY$">
                  <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                  <ref role="ureBY" node="2iHTHhf7qvL" resolve="LOCAL" />
                </node>
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhf7qwb" role="urfYT">
              <node concept="ugh4I" id="2iHTHhf7qwc" role="urfYS">
                <ref role="ugh4V" node="2iHTHhf7qvJ" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7qwd" role="ugh4y">
          <property role="TrG5h" value="R3" />
          <ref role="ugh4T" node="2iHTHhf7qvP" resolve="Express" />
          <node concept="urfYw" id="2iHTHhf7qwe" role="ugh4A">
            <node concept="urfYx" id="2iHTHhf7qwf" role="urfYA">
              <node concept="ugh4I" id="2iHTHhf7qwg" role="urfY_">
                <ref role="ugh4V" node="2iHTHhf7qvK" resolve="destination" />
              </node>
              <node concept="ugh4x" id="2iHTHhf7qwh" role="urfY$">
                <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                <ref role="ureBY" node="2iHTHhf7qvM" resolve="INTERNATIONAL" />
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhf7qwi" role="urfYT">
              <node concept="ugh4I" id="2iHTHhf7qwj" role="urfYS">
                <ref role="ugh4V" node="2iHTHhf7qvJ" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7qwk" role="ugh4y">
          <property role="TrG5h" value="R4" />
          <ref role="ugh4T" node="2iHTHhf7qvQ" resolve="Special" />
          <node concept="ugh4I" id="2iHTHhf7qwl" role="ugh4A">
            <ref role="ugh4V" node="2iHTHhf7qvJ" resolve="fragile" />
          </node>
        </node>
        <node concept="3xLA65" id="2iHTHhf7qwm" role="lGtFl">
          <property role="TrG5h" value="DistributionCenter" />
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhf7qEE" role="1SL9yI">
      <property role="TrG5h" value="testDistributionCenterAst" />
      <node concept="3cqZAl" id="2iHTHhf7qEG" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhf7qEH" role="3clF47">
        <node concept="3clFbF" id="2iHTHhf7qEJ" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhf7qEM" role="3clFbG">
            <ref role="1Pybhc" to="m2vl:2sHQDGKZd0j" resolve="SortingSystemReasonerChecks" />
            <ref role="37wK5l" to="m2vl:2sHQDGKZd1B" resolve="verifyAll" />
            <node concept="3xONca" id="2iHTHhf7qPM" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7qwm" resolve="DistributionCenter" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhfgAlt" role="1SL9yI">
      <property role="TrG5h" value="testRejectInvalidExpression" />
      <node concept="3cqZAl" id="2iHTHhfgAlu" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhfgAlv" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfgAlw" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfgAlx" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfg4d4" resolve="verifyInvalidExpression" />
            <node concept="3xONca" id="2iHTHhfgAly" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhfg4bX" resolve="InvalidExpression" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhfgAln" role="1SL9yI">
      <property role="TrG5h" value="testRejectInvalidReference" />
      <node concept="3cqZAl" id="2iHTHhfgAlo" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhfgAlp" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfgAlq" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfgAlr" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfg4cU" resolve="verifyInvalidReference" />
            <node concept="3xONca" id="2iHTHhfgAls" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhfg4bi" resolve="InvalidReference" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhfgAlh" role="1SL9yI">
      <property role="TrG5h" value="testRejectInvalidDeclaration" />
      <node concept="3cqZAl" id="2iHTHhfgAli" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhfgAlj" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfgAlk" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfgAll" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfg4cK" resolve="verifyInvalidDeclaration" />
            <node concept="3xONca" id="2iHTHhfgAlm" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhfg4aB" resolve="InvalidDeclaration" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhfdXwi" role="1SL9yI">
      <property role="TrG5h" value="testFullBudget" />
      <node concept="3cqZAl" id="2iHTHhfdXwj" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhfdXwk" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfdXwl" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfdXwm" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfdvT6" resolve="verifyFullBudget" />
            <node concept="3xONca" id="2iHTHhfdXwn" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7qwm" resolve="DistributionCenter" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhfdXwc" role="1SL9yI">
      <property role="TrG5h" value="testPartialTen" />
      <node concept="3cqZAl" id="2iHTHhfdXwd" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhfdXwe" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfdXwf" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfdXwg" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfdvS1" resolve="verifyPartialTen" />
            <node concept="3xONca" id="2iHTHhfdXwh" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7qwm" resolve="DistributionCenter" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhfdXw6" role="1SL9yI">
      <property role="TrG5h" value="testPartialZero" />
      <node concept="3cqZAl" id="2iHTHhfdXw7" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhfdXw8" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfdXw9" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfdXwa" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfdvQV" resolve="verifyPartialZero" />
            <node concept="3xONca" id="2iHTHhfdXwb" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7qwm" resolve="DistributionCenter" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhfcQxa" role="1SL9yI">
      <property role="TrG5h" value="testDistributionCenterOracle" />
      <node concept="3cqZAl" id="2iHTHhfcQxb" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhfcQxc" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfcQxd" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfcQxe" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfclGn" resolve="verifyDistributionCenter" />
            <node concept="3xONca" id="2iHTHhfcQxf" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7qwm" resolve="DistributionCenter" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhfbSp9" role="1SL9yI">
      <property role="TrG5h" value="testDistributionCenterR02" />
      <node concept="3cqZAl" id="2iHTHhfbSpa" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhfbSpb" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfbSpc" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfbSpd" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfbnN3" resolve="verifyR02" />
            <node concept="3xONca" id="2iHTHhfbSpe" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7t4m" resolve="DistributionCenter_R02" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhfbSoC" role="1SL9yI">
      <property role="TrG5h" value="testDistributionCenterR01" />
      <node concept="3cqZAl" id="2iHTHhfbSoD" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhfbSoE" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfbSoF" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfbSoG" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfbnK_" resolve="verifyR01" />
            <node concept="3xONca" id="2iHTHhfbSoH" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7t3B" resolve="DistributionCenter_R01" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhf7qPN" role="1SL9yI">
      <property role="TrG5h" value="testTestSystemAst" />
      <node concept="3cqZAl" id="2iHTHhf7qPP" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhf7qPQ" role="3clF47">
        <node concept="3clFbF" id="2iHTHhf7qPS" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhf7qPV" role="3clFbG">
            <ref role="1Pybhc" to="m2vl:2sHQDGKZd0j" resolve="SortingSystemReasonerChecks" />
            <ref role="37wK5l" to="m2vl:2sHQDGKZd1B" resolve="verifyAll" />
            <node concept="3xONca" id="2iHTHhf7r2o" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7quG" resolve="TestSystem" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhffg2G" role="1SL9yI">
      <property role="TrG5h" value="testSameDestinationRules" />
      <node concept="3cqZAl" id="2iHTHhffg2H" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhffg2I" role="3clF47">
        <node concept="3clFbF" id="2iHTHhffg2J" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhffg2K" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfeE2U" resolve="verifySameDestination" />
            <node concept="3xONca" id="2iHTHhffg2L" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhfeE0L" resolve="SameDestination" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhffg2y" role="1SL9yI">
      <property role="TrG5h" value="testPartialEarlyConflict" />
      <node concept="3cqZAl" id="2iHTHhffg2z" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhffg2$" role="3clF47">
        <node concept="3clFbF" id="2iHTHhffg2_" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhffg2A" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfeE16" resolve="verifyEarlyConflict" />
            <node concept="3xONca" id="2iHTHhffg2B" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhfeE0B" resolve="PartialFirstConflict" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhfcQxy" role="1SL9yI">
      <property role="TrG5h" value="testTestSystemOracle" />
      <node concept="3cqZAl" id="2iHTHhfcQxz" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhfcQx$" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfcQx_" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfcQxA" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfclIc" resolve="verifyTestSystem" />
            <node concept="3xONca" id="2iHTHhfcQxB" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7quG" resolve="TestSystem" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhf7r2p" role="1SL9yI">
      <property role="TrG5h" value="testAttributeDemoAst" />
      <node concept="3cqZAl" id="2iHTHhf7r2r" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhf7r2s" role="3clF47">
        <node concept="3clFbF" id="2iHTHhf7r2u" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhf7r2x" role="3clFbG">
            <ref role="1Pybhc" to="m2vl:2sHQDGKZd0j" resolve="SortingSystemReasonerChecks" />
            <ref role="37wK5l" to="m2vl:2sHQDGKZd1B" resolve="verifyAll" />
            <node concept="3xONca" id="2iHTHhf7rfI" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7quW" resolve="AttributeDemo" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhfcQxU" role="1SL9yI">
      <property role="TrG5h" value="testAttributeDemoOracle" />
      <node concept="3cqZAl" id="2iHTHhfcQxV" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhfcQxW" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfcQxX" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfcQxY" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfclK4" resolve="verifyAttributeDemo" />
            <node concept="3xONca" id="2iHTHhfcQxZ" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7quW" resolve="AttributeDemo" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhf7rfJ" role="1SL9yI">
      <property role="TrG5h" value="testExpressionDemoAst" />
      <node concept="3cqZAl" id="2iHTHhf7rfL" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhf7rfM" role="3clF47">
        <node concept="3clFbF" id="2iHTHhf7rfO" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhf7rfR" role="3clFbG">
            <ref role="1Pybhc" to="m2vl:2sHQDGKZd0j" resolve="SortingSystemReasonerChecks" />
            <ref role="37wK5l" to="m2vl:2sHQDGKZd1B" resolve="verifyAll" />
            <node concept="3xONca" id="2iHTHhf7rtO" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7qvF" resolve="ExpressionDemo" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1LZb2c" id="2iHTHhfcQyi" role="1SL9yI">
      <property role="TrG5h" value="testExpressionDemoOracle" />
      <node concept="3cqZAl" id="2iHTHhfcQyj" role="3clF45" />
      <node concept="3clFbS" id="2iHTHhfcQyk" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfcQyl" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfcQym" role="3clFbG">
            <ref role="1Pybhc" node="2iHTHhfbnDj" resolve="IntegrationOracle" />
            <ref role="37wK5l" node="2iHTHhfclL2" resolve="verifyExpressionDemo" />
            <node concept="3xONca" id="2iHTHhfcQyn" role="37wK5m">
              <ref role="3xOPvv" node="2iHTHhf7qvF" resolve="ExpressionDemo" />
            </node>
          </node>
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7t2X" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7t2Y" role="1qenE9">
        <property role="TrG5h" value="DistributionCenter_R01" />
        <node concept="ukgVr" id="2iHTHhf7t2Z" role="ugh4w">
          <property role="ukgVs" value="1" />
          <property role="ukgVv" value="30" />
          <property role="TrG5h" value="weight" />
        </node>
        <node concept="ugh4E" id="2iHTHhf7t30" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ukgVq" id="2iHTHhf7t31" role="ugh4w">
          <property role="TrG5h" value="destination" />
          <node concept="ukgVt" id="2iHTHhf7t32" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="2iHTHhf7t33" role="ukgVu">
            <property role="TrG5h" value="INTERNATIONAL" />
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf7t34" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7t35" role="ugh4z">
          <property role="TrG5h" value="Heavy" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7t36" role="ugh4z">
          <property role="TrG5h" value="Express" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7t37" role="ugh4z">
          <property role="TrG5h" value="Special" />
        </node>
        <node concept="ugh4G" id="2iHTHhf7t38" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhf7t34" resolve="Standard" />
          <node concept="urfYw" id="2iHTHhf7t39" role="ugh4A">
            <node concept="urfYw" id="2iHTHhf7t3a" role="urfYA">
              <node concept="urfYx" id="2iHTHhf7t3b" role="urfYA">
                <property role="urfYy" value="390sruKEbDp/LE" />
                <node concept="ugh4I" id="2iHTHhf7t3c" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7t2Z" resolve="weight" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7t3d" role="urfY$">
                  <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                  <property role="ugh4X" value="10" />
                </node>
              </node>
              <node concept="urfYx" id="2iHTHhf7t3e" role="urfYT">
                <node concept="ugh4I" id="2iHTHhf7t3f" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7t31" resolve="destination" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7t3g" role="urfY$">
                  <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                  <ref role="ureBY" node="2iHTHhf7t32" resolve="LOCAL" />
                </node>
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhf7t3h" role="urfYT">
              <node concept="ugh4I" id="2iHTHhf7t3i" role="urfYS">
                <ref role="ugh4V" node="2iHTHhf7t30" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7t3j" role="ugh4y">
          <property role="TrG5h" value="R2" />
          <ref role="ugh4T" node="2iHTHhf7t35" resolve="Heavy" />
          <node concept="urfYw" id="2iHTHhf7t3k" role="ugh4A">
            <node concept="urfYw" id="2iHTHhf7t3l" role="urfYA">
              <node concept="urfYx" id="2iHTHhf7t3m" role="urfYA">
                <property role="urfYy" value="6BEgnLIWxmy/GE" />
                <node concept="ugh4I" id="2iHTHhf7t3n" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7t2Z" resolve="weight" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7t3o" role="urfY$">
                  <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                  <property role="ugh4X" value="10" />
                </node>
              </node>
              <node concept="urfYx" id="2iHTHhf7t3p" role="urfYT">
                <node concept="ugh4I" id="2iHTHhf7t3q" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7t31" resolve="destination" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7t3r" role="urfY$">
                  <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                  <ref role="ureBY" node="2iHTHhf7t32" resolve="LOCAL" />
                </node>
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhf7t3s" role="urfYT">
              <node concept="ugh4I" id="2iHTHhf7t3t" role="urfYS">
                <ref role="ugh4V" node="2iHTHhf7t30" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7t3u" role="ugh4y">
          <property role="TrG5h" value="R3" />
          <ref role="ugh4T" node="2iHTHhf7t36" resolve="Express" />
          <node concept="urfYw" id="2iHTHhf7t3v" role="ugh4A">
            <node concept="urfYx" id="2iHTHhf7t3w" role="urfYA">
              <node concept="ugh4I" id="2iHTHhf7t3x" role="urfY_">
                <ref role="ugh4V" node="2iHTHhf7t31" resolve="destination" />
              </node>
              <node concept="ugh4x" id="2iHTHhf7t3y" role="urfY$">
                <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                <ref role="ureBY" node="2iHTHhf7t33" resolve="INTERNATIONAL" />
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhf7t3z" role="urfYT">
              <node concept="ugh4I" id="2iHTHhf7t3$" role="urfYS">
                <ref role="ugh4V" node="2iHTHhf7t30" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7t3_" role="ugh4y">
          <property role="TrG5h" value="R4" />
          <ref role="ugh4T" node="2iHTHhf7t37" resolve="Special" />
          <node concept="ugh4I" id="2iHTHhf7t3A" role="ugh4A">
            <ref role="ugh4V" node="2iHTHhf7t30" resolve="fragile" />
          </node>
        </node>
        <node concept="3xLA65" id="2iHTHhf7t3B" role="lGtFl">
          <property role="TrG5h" value="DistributionCenter_R01" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhfg4bj" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhfg4bk" role="1qenE9">
        <property role="TrG5h" value="InvalidExpression" />
        <node concept="ukgVr" id="2iHTHhfg4bl" role="ugh4w">
          <property role="ukgVs" value="1" />
          <property role="ukgVv" value="30" />
          <property role="TrG5h" value="weight" />
        </node>
        <node concept="ugh4E" id="2iHTHhfg4bm" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ukgVq" id="2iHTHhfg4bn" role="ugh4w">
          <property role="TrG5h" value="destination" />
          <node concept="ukgVt" id="2iHTHhfg4bo" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="2iHTHhfg4bp" role="ukgVu">
            <property role="TrG5h" value="INTERNATIONAL" />
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhfg4bq" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="2iHTHhfg4br" role="ugh4z">
          <property role="TrG5h" value="Heavy" />
        </node>
        <node concept="ugh4H" id="2iHTHhfg4bs" role="ugh4z">
          <property role="TrG5h" value="Express" />
        </node>
        <node concept="ugh4H" id="2iHTHhfg4bt" role="ugh4z">
          <property role="TrG5h" value="Special" />
        </node>
        <node concept="ugh4G" id="2iHTHhfg4bu" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhfg4bq" resolve="Standard" />
          <node concept="ugh4x" id="2iHTHhfg4c7" role="ugh4A">
            <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
            <property role="ugh4X" value="1" />
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhfg4bD" role="ugh4y">
          <property role="TrG5h" value="R2" />
          <ref role="ugh4T" node="2iHTHhfg4br" resolve="Heavy" />
          <node concept="urfYw" id="2iHTHhfg4bE" role="ugh4A">
            <node concept="urfYw" id="2iHTHhfg4bF" role="urfYA">
              <node concept="urfYx" id="2iHTHhfg4bG" role="urfYA">
                <property role="urfYy" value="6BEgnLIWxmy/GE" />
                <node concept="ugh4I" id="2iHTHhfg4bH" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhfg4bl" resolve="weight" />
                </node>
                <node concept="ugh4x" id="2iHTHhfg4bI" role="urfY$">
                  <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                  <property role="ugh4X" value="10" />
                </node>
              </node>
              <node concept="urfYx" id="2iHTHhfg4bJ" role="urfYT">
                <node concept="ugh4I" id="2iHTHhfg4bK" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhfg4bn" resolve="destination" />
                </node>
                <node concept="ugh4x" id="2iHTHhfg4bL" role="urfY$">
                  <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                  <ref role="ureBY" node="2iHTHhfg4bo" resolve="LOCAL" />
                </node>
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhfg4bM" role="urfYT">
              <node concept="ugh4I" id="2iHTHhfg4bN" role="urfYS">
                <ref role="ugh4V" node="2iHTHhfg4bm" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhfg4bO" role="ugh4y">
          <property role="TrG5h" value="R3" />
          <ref role="ugh4T" node="2iHTHhfg4bs" resolve="Express" />
          <node concept="urfYw" id="2iHTHhfg4bP" role="ugh4A">
            <node concept="urfYx" id="2iHTHhfg4bQ" role="urfYA">
              <node concept="ugh4I" id="2iHTHhfg4bR" role="urfY_">
                <ref role="ugh4V" node="2iHTHhfg4bn" resolve="destination" />
              </node>
              <node concept="ugh4x" id="2iHTHhfg4bS" role="urfY$">
                <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                <ref role="ureBY" node="2iHTHhfg4bp" resolve="INTERNATIONAL" />
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhfg4bT" role="urfYT">
              <node concept="ugh4I" id="2iHTHhfg4bU" role="urfYS">
                <ref role="ugh4V" node="2iHTHhfg4bm" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhfg4bV" role="ugh4y">
          <property role="TrG5h" value="R4" />
          <ref role="ugh4T" node="2iHTHhfg4bt" resolve="Special" />
          <node concept="ugh4I" id="2iHTHhfg4bW" role="ugh4A">
            <ref role="ugh4V" node="2iHTHhfg4bm" resolve="fragile" />
          </node>
        </node>
        <node concept="3xLA65" id="2iHTHhfg4bX" role="lGtFl">
          <property role="TrG5h" value="InvalidExpression" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhfg4aC" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhfg4aD" role="1qenE9">
        <property role="TrG5h" value="InvalidReference" />
        <node concept="ukgVr" id="2iHTHhfg4aE" role="ugh4w">
          <property role="ukgVs" value="1" />
          <property role="ukgVv" value="30" />
          <property role="TrG5h" value="weight" />
        </node>
        <node concept="ugh4E" id="2iHTHhfg4aF" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ukgVq" id="2iHTHhfg4aG" role="ugh4w">
          <property role="TrG5h" value="destination" />
          <node concept="ukgVt" id="2iHTHhfg4aH" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="2iHTHhfg4aI" role="ukgVu">
            <property role="TrG5h" value="INTERNATIONAL" />
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhfg4aJ" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="2iHTHhfg4aK" role="ugh4z">
          <property role="TrG5h" value="Heavy" />
        </node>
        <node concept="ugh4H" id="2iHTHhfg4aL" role="ugh4z">
          <property role="TrG5h" value="Express" />
        </node>
        <node concept="ugh4H" id="2iHTHhfg4aM" role="ugh4z">
          <property role="TrG5h" value="Special" />
        </node>
        <node concept="ugh4G" id="2iHTHhfg4aN" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhfeE0x" resolve="Standard" />
          <node concept="urfYw" id="2iHTHhfg4aO" role="ugh4A">
            <node concept="urfYw" id="2iHTHhfg4aP" role="urfYA">
              <node concept="urfYx" id="2iHTHhfg4aQ" role="urfYA">
                <property role="urfYy" value="390sruKEbDp/LE" />
                <node concept="ugh4I" id="2iHTHhfg4aR" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhfg4aE" resolve="weight" />
                </node>
                <node concept="ugh4x" id="2iHTHhfg4aS" role="urfY$">
                  <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                  <property role="ugh4X" value="10" />
                </node>
              </node>
              <node concept="urfYx" id="2iHTHhfg4aT" role="urfYT">
                <node concept="ugh4I" id="2iHTHhfg4aU" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhfg4aG" resolve="destination" />
                </node>
                <node concept="ugh4x" id="2iHTHhfg4aV" role="urfY$">
                  <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                  <ref role="ureBY" node="2iHTHhfg4aH" resolve="LOCAL" />
                </node>
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhfg4aW" role="urfYT">
              <node concept="ugh4I" id="2iHTHhfg4aX" role="urfYS">
                <ref role="ugh4V" node="2iHTHhfg4aF" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhfg4aY" role="ugh4y">
          <property role="TrG5h" value="R2" />
          <ref role="ugh4T" node="2iHTHhfg4aK" resolve="Heavy" />
          <node concept="urfYw" id="2iHTHhfg4aZ" role="ugh4A">
            <node concept="urfYw" id="2iHTHhfg4b0" role="urfYA">
              <node concept="urfYx" id="2iHTHhfg4b1" role="urfYA">
                <property role="urfYy" value="6BEgnLIWxmy/GE" />
                <node concept="ugh4I" id="2iHTHhfg4b2" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhfg4aE" resolve="weight" />
                </node>
                <node concept="ugh4x" id="2iHTHhfg4b3" role="urfY$">
                  <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                  <property role="ugh4X" value="10" />
                </node>
              </node>
              <node concept="urfYx" id="2iHTHhfg4b4" role="urfYT">
                <node concept="ugh4I" id="2iHTHhfg4b5" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhfg4aG" resolve="destination" />
                </node>
                <node concept="ugh4x" id="2iHTHhfg4b6" role="urfY$">
                  <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                  <ref role="ureBY" node="2iHTHhfg4aH" resolve="LOCAL" />
                </node>
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhfg4b7" role="urfYT">
              <node concept="ugh4I" id="2iHTHhfg4b8" role="urfYS">
                <ref role="ugh4V" node="2iHTHhfg4aF" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhfg4b9" role="ugh4y">
          <property role="TrG5h" value="R3" />
          <ref role="ugh4T" node="2iHTHhfg4aL" resolve="Express" />
          <node concept="urfYw" id="2iHTHhfg4ba" role="ugh4A">
            <node concept="urfYx" id="2iHTHhfg4bb" role="urfYA">
              <node concept="ugh4I" id="2iHTHhfg4bc" role="urfY_">
                <ref role="ugh4V" node="2iHTHhfg4aG" resolve="destination" />
              </node>
              <node concept="ugh4x" id="2iHTHhfg4bd" role="urfY$">
                <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                <ref role="ureBY" node="2iHTHhfg4aI" resolve="INTERNATIONAL" />
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhfg4be" role="urfYT">
              <node concept="ugh4I" id="2iHTHhfg4bf" role="urfYS">
                <ref role="ugh4V" node="2iHTHhfg4aF" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhfg4bg" role="ugh4y">
          <property role="TrG5h" value="R4" />
          <ref role="ugh4T" node="2iHTHhfg4aM" resolve="Special" />
          <node concept="ugh4I" id="2iHTHhfg4bh" role="ugh4A">
            <ref role="ugh4V" node="2iHTHhfg4aF" resolve="fragile" />
          </node>
        </node>
        <node concept="3xLA65" id="2iHTHhfg4bi" role="lGtFl">
          <property role="TrG5h" value="InvalidReference" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhfg49X" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhfg49Y" role="1qenE9">
        <property role="TrG5h" value="InvalidDeclaration" />
        <node concept="ukgVr" id="2iHTHhfg49Z" role="ugh4w">
          <property role="ukgVs" value="31" />
          <property role="ukgVv" value="30" />
          <property role="TrG5h" value="weight" />
        </node>
        <node concept="ugh4E" id="2iHTHhfg4a0" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ukgVq" id="2iHTHhfg4a1" role="ugh4w">
          <property role="TrG5h" value="destination" />
          <node concept="ukgVt" id="2iHTHhfg4a2" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="2iHTHhfg4a3" role="ukgVu">
            <property role="TrG5h" value="INTERNATIONAL" />
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhfg4a4" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="2iHTHhfg4a5" role="ugh4z">
          <property role="TrG5h" value="Heavy" />
        </node>
        <node concept="ugh4H" id="2iHTHhfg4a6" role="ugh4z">
          <property role="TrG5h" value="Express" />
        </node>
        <node concept="ugh4H" id="2iHTHhfg4a7" role="ugh4z">
          <property role="TrG5h" value="Special" />
        </node>
        <node concept="ugh4G" id="2iHTHhfg4a8" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhfg4a4" resolve="Standard" />
          <node concept="urfYw" id="2iHTHhfg4a9" role="ugh4A">
            <node concept="urfYw" id="2iHTHhfg4aa" role="urfYA">
              <node concept="urfYx" id="2iHTHhfg4ab" role="urfYA">
                <property role="urfYy" value="390sruKEbDp/LE" />
                <node concept="ugh4I" id="2iHTHhfg4ac" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhfg49Z" resolve="weight" />
                </node>
                <node concept="ugh4x" id="2iHTHhfg4ad" role="urfY$">
                  <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                  <property role="ugh4X" value="10" />
                </node>
              </node>
              <node concept="urfYx" id="2iHTHhfg4ae" role="urfYT">
                <node concept="ugh4I" id="2iHTHhfg4af" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhfg4a1" resolve="destination" />
                </node>
                <node concept="ugh4x" id="2iHTHhfg4ag" role="urfY$">
                  <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                  <ref role="ureBY" node="2iHTHhfg4a2" resolve="LOCAL" />
                </node>
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhfg4ah" role="urfYT">
              <node concept="ugh4I" id="2iHTHhfg4ai" role="urfYS">
                <ref role="ugh4V" node="2iHTHhfg4a0" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhfg4aj" role="ugh4y">
          <property role="TrG5h" value="R2" />
          <ref role="ugh4T" node="2iHTHhfg4a5" resolve="Heavy" />
          <node concept="urfYw" id="2iHTHhfg4ak" role="ugh4A">
            <node concept="urfYw" id="2iHTHhfg4al" role="urfYA">
              <node concept="urfYx" id="2iHTHhfg4am" role="urfYA">
                <property role="urfYy" value="6BEgnLIWxmy/GE" />
                <node concept="ugh4I" id="2iHTHhfg4an" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhfg49Z" resolve="weight" />
                </node>
                <node concept="ugh4x" id="2iHTHhfg4ao" role="urfY$">
                  <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                  <property role="ugh4X" value="10" />
                </node>
              </node>
              <node concept="urfYx" id="2iHTHhfg4ap" role="urfYT">
                <node concept="ugh4I" id="2iHTHhfg4aq" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhfg4a1" resolve="destination" />
                </node>
                <node concept="ugh4x" id="2iHTHhfg4ar" role="urfY$">
                  <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                  <ref role="ureBY" node="2iHTHhfg4a2" resolve="LOCAL" />
                </node>
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhfg4as" role="urfYT">
              <node concept="ugh4I" id="2iHTHhfg4at" role="urfYS">
                <ref role="ugh4V" node="2iHTHhfg4a0" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhfg4au" role="ugh4y">
          <property role="TrG5h" value="R3" />
          <ref role="ugh4T" node="2iHTHhfg4a6" resolve="Express" />
          <node concept="urfYw" id="2iHTHhfg4av" role="ugh4A">
            <node concept="urfYx" id="2iHTHhfg4aw" role="urfYA">
              <node concept="ugh4I" id="2iHTHhfg4ax" role="urfY_">
                <ref role="ugh4V" node="2iHTHhfg4a1" resolve="destination" />
              </node>
              <node concept="ugh4x" id="2iHTHhfg4ay" role="urfY$">
                <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                <ref role="ureBY" node="2iHTHhfg4a3" resolve="INTERNATIONAL" />
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhfg4az" role="urfYT">
              <node concept="ugh4I" id="2iHTHhfg4a$" role="urfYS">
                <ref role="ugh4V" node="2iHTHhfg4a0" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhfg4a_" role="ugh4y">
          <property role="TrG5h" value="R4" />
          <ref role="ugh4T" node="2iHTHhfg4a7" resolve="Special" />
          <node concept="ugh4I" id="2iHTHhfg4aA" role="ugh4A">
            <ref role="ugh4V" node="2iHTHhfg4a0" resolve="fragile" />
          </node>
        </node>
        <node concept="3xLA65" id="2iHTHhfg4aB" role="lGtFl">
          <property role="TrG5h" value="InvalidDeclaration" />
        </node>
      </node>
    </node>
    <node concept="1qefOq" id="2iHTHhf7t3C" role="1SKRRt">
      <node concept="ugh4C" id="2iHTHhf7t3D" role="1qenE9">
        <property role="TrG5h" value="DistributionCenter_R02" />
        <node concept="ukgVr" id="2iHTHhf7t3E" role="ugh4w">
          <property role="ukgVs" value="1" />
          <property role="ukgVv" value="30" />
          <property role="TrG5h" value="weight" />
        </node>
        <node concept="ugh4E" id="2iHTHhf7t3F" role="ugh4w">
          <property role="TrG5h" value="fragile" />
        </node>
        <node concept="ukgVq" id="2iHTHhf7t3G" role="ugh4w">
          <property role="TrG5h" value="destination" />
          <node concept="ukgVt" id="2iHTHhf7t3H" role="ukgVu">
            <property role="TrG5h" value="LOCAL" />
          </node>
          <node concept="ukgVt" id="2iHTHhf7t3I" role="ukgVu">
            <property role="TrG5h" value="INTERNATIONAL" />
          </node>
        </node>
        <node concept="ugh4H" id="2iHTHhf7t3J" role="ugh4z">
          <property role="TrG5h" value="Standard" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7t3K" role="ugh4z">
          <property role="TrG5h" value="Heavy" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7t3L" role="ugh4z">
          <property role="TrG5h" value="Express" />
        </node>
        <node concept="ugh4H" id="2iHTHhf7t3M" role="ugh4z">
          <property role="TrG5h" value="Special" />
        </node>
        <node concept="ugh4G" id="2iHTHhf7t3N" role="ugh4y">
          <property role="TrG5h" value="R1" />
          <ref role="ugh4T" node="2iHTHhf7t3J" resolve="Standard" />
          <node concept="urfYw" id="2iHTHhf7t3O" role="ugh4A">
            <node concept="urfYw" id="2iHTHhf7t3P" role="urfYA">
              <node concept="urfYx" id="2iHTHhf7t3Q" role="urfYA">
                <property role="urfYy" value="390sruKEbDp/LE" />
                <node concept="ugh4I" id="2iHTHhf7t3R" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7t3E" resolve="weight" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7t3S" role="urfY$">
                  <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                  <property role="ugh4X" value="10" />
                </node>
              </node>
              <node concept="urfYx" id="2iHTHhf7t3T" role="urfYT">
                <node concept="ugh4I" id="2iHTHhf7t3U" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7t3G" resolve="destination" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7t3V" role="urfY$">
                  <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                  <ref role="ureBY" node="2iHTHhf7t3H" resolve="LOCAL" />
                </node>
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhf7t3W" role="urfYT">
              <node concept="ugh4I" id="2iHTHhf7t3X" role="urfYS">
                <ref role="ugh4V" node="2iHTHhf7t3F" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7t3Y" role="ugh4y">
          <property role="TrG5h" value="R2" />
          <ref role="ugh4T" node="2iHTHhf7t3K" resolve="Heavy" />
          <node concept="urfYw" id="2iHTHhf7t3Z" role="ugh4A">
            <node concept="urfYw" id="2iHTHhf7t40" role="urfYA">
              <node concept="urfYx" id="2iHTHhf7t41" role="urfYA">
                <property role="urfYy" value="2G88MBfMABC/GT" />
                <node concept="ugh4I" id="2iHTHhf7t42" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7t3E" resolve="weight" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7t43" role="urfY$">
                  <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                  <property role="ugh4X" value="10" />
                </node>
              </node>
              <node concept="urfYx" id="2iHTHhf7t44" role="urfYT">
                <node concept="ugh4I" id="2iHTHhf7t45" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7t3G" resolve="destination" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7t46" role="urfY$">
                  <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                  <ref role="ureBY" node="2iHTHhf7t3H" resolve="LOCAL" />
                </node>
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhf7t47" role="urfYT">
              <node concept="ugh4I" id="2iHTHhf7t48" role="urfYS">
                <ref role="ugh4V" node="2iHTHhf7t3F" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7t49" role="ugh4y">
          <property role="TrG5h" value="R3" />
          <ref role="ugh4T" node="2iHTHhf7t3L" resolve="Express" />
          <node concept="urfYw" id="2iHTHhf7t4a" role="ugh4A">
            <node concept="urfYw" id="2iHTHhf7t4b" role="urfYA">
              <node concept="urfYx" id="2iHTHhf7t4c" role="urfYA">
                <property role="urfYy" value="390sruKEbDp/LE" />
                <node concept="ugh4I" id="2iHTHhf7t4d" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7t3E" resolve="weight" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7t4e" role="urfY$">
                  <property role="ugh4U" value="3bUSPfoG0Kh/INTEGER" />
                  <property role="ugh4X" value="20" />
                </node>
              </node>
              <node concept="urfYx" id="2iHTHhf7t4f" role="urfYT">
                <node concept="ugh4I" id="2iHTHhf7t4g" role="urfY_">
                  <ref role="ugh4V" node="2iHTHhf7t3G" resolve="destination" />
                </node>
                <node concept="ugh4x" id="2iHTHhf7t4h" role="urfY$">
                  <property role="ugh4U" value="14ucbpxAJUW/ENUM" />
                  <ref role="ureBY" node="2iHTHhf7t3I" resolve="INTERNATIONAL" />
                </node>
              </node>
            </node>
            <node concept="urfYz" id="2iHTHhf7t4i" role="urfYT">
              <node concept="ugh4I" id="2iHTHhf7t4j" role="urfYS">
                <ref role="ugh4V" node="2iHTHhf7t3F" resolve="fragile" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ugh4G" id="2iHTHhf7t4k" role="ugh4y">
          <property role="TrG5h" value="R4" />
          <ref role="ugh4T" node="2iHTHhf7t3M" resolve="Special" />
          <node concept="ugh4I" id="2iHTHhf7t4l" role="ugh4A">
            <ref role="ugh4V" node="2iHTHhf7t3F" resolve="fragile" />
          </node>
        </node>
        <node concept="3xLA65" id="2iHTHhf7t4m" role="lGtFl">
          <property role="TrG5h" value="DistributionCenter_R02" />
        </node>
      </node>
    </node>
  </node>
  <node concept="312cEu" id="2iHTHhfbnDj">
    <property role="TrG5h" value="IntegrationOracle" />
    <node concept="3Tm1VV" id="2iHTHhfbnDk" role="1B3o_S" />
    <node concept="2YIFZL" id="2iHTHhfbnDl" role="jymVt">
      <property role="TrG5h" value="require" />
      <node concept="37vLTG" id="2iHTHhfbnDm" role="3clF46">
        <property role="TrG5h" value="ok" />
        <node concept="10P_77" id="2iHTHhfbnDn" role="1tU5fm" />
      </node>
      <node concept="37vLTG" id="2iHTHhfbnDo" role="3clF46">
        <property role="TrG5h" value="message" />
        <node concept="3uibUv" id="2iHTHhfbnDp" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnDq" role="3clF47">
        <node concept="3clFbJ" id="2iHTHhfbnDr" role="3cqZAp">
          <node concept="3fqX7Q" id="2iHTHhfbnDs" role="3clFbw">
            <node concept="37vLTw" id="2iHTHhfbnDt" role="3fr31v">
              <ref role="3cqZAo" node="2iHTHhfbnDm" resolve="ok" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfbnDx" role="3clFbx">
            <node concept="YS8fn" id="2iHTHhfbnDw" role="3cqZAp">
              <node concept="2ShNRf" id="2iHTHhfbo8A" role="YScLw">
                <node concept="1pGfFk" id="2iHTHhfbobs" role="2ShVmc">
                  <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
                  <node concept="37vLTw" id="2iHTHhfbobt" role="37wK5m">
                    <ref role="3cqZAo" node="2iHTHhfbnDo" resolve="message" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfbnDy" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfbnDz" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnD$" role="jymVt">
      <property role="TrG5h" value="children" />
      <node concept="37vLTG" id="2iHTHhfbnD_" role="3clF46">
        <property role="TrG5h" value="parent" />
        <node concept="3uibUv" id="2iHTHhfbnDA" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="37vLTG" id="2iHTHhfbnDB" role="3clF46">
        <property role="TrG5h" value="role" />
        <node concept="3uibUv" id="2iHTHhfbnDC" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnDD" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfbnDF" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnDE" role="3cpWs9">
            <property role="TrG5h" value="result" />
            <node concept="3uibUv" id="2iHTHhfbnDG" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="3uibUv" id="2iHTHhfbnDH" role="11_B2D">
                <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
              </node>
            </node>
            <node concept="2ShNRf" id="2iHTHhfbobu" role="33vP2m">
              <node concept="1pGfFk" id="2iHTHhfbobz" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~ArrayList.&lt;init&gt;()" resolve="ArrayList" />
                <node concept="3uibUv" id="2iHTHhfbob$" role="1pMfVU">
                  <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="2iHTHhfbnDK" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHhfbqgv" role="1DdaDG">
            <node concept="2OqwBi" id="2iHTHhfbphr" role="2Oq$k0">
              <node concept="37vLTw" id="2iHTHhfbobJ" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfbnD_" resolve="parent" />
              </node>
              <node concept="liA8E" id="2iHTHhfbphs" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getConcept()" resolve="getConcept" />
              </node>
            </node>
            <node concept="liA8E" id="2iHTHhfbqgw" role="2OqNvi">
              <ref role="37wK5l" to="c17a:~SAbstractConcept.getContainmentLinks()" resolve="getContainmentLinks" />
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfbnE4" role="1Duv9x">
            <property role="TrG5h" value="link" />
            <node concept="3uibUv" id="2iHTHhfbnE6" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SContainmentLink" resolve="SContainmentLink" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfbnDM" role="2LFqv$">
            <node concept="3clFbJ" id="2iHTHhfbnDN" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfbphE" role="3clFbw">
                <node concept="37vLTw" id="2iHTHhfbobN" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnDB" resolve="role" />
                </node>
                <node concept="liA8E" id="2iHTHhfbphF" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                  <node concept="2OqwBi" id="2iHTHhfbrbH" role="37wK5m">
                    <node concept="37vLTw" id="2iHTHhfbqgz" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnE4" resolve="link" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbrbI" role="2OqNvi">
                      <ref role="37wK5l" to="c17a:~SNamedElement.getName()" resolve="getName" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="2iHTHhfbnDR" role="3clFbx">
                <node concept="1DcWWT" id="2iHTHhfbnDS" role="3cqZAp">
                  <node concept="2OqwBi" id="2iHTHhfbphQ" role="1DdaDG">
                    <node concept="37vLTw" id="2iHTHhfbobS" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnD_" resolve="parent" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbphR" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getChildren(org.jetbrains.mps.openapi.language.SContainmentLink)" resolve="getChildren" />
                      <node concept="37vLTw" id="2iHTHhfbphS" role="37wK5m">
                        <ref role="3cqZAo" node="2iHTHhfbnE4" resolve="link" />
                      </node>
                    </node>
                  </node>
                  <node concept="3cpWsn" id="2iHTHhfbnDX" role="1Duv9x">
                    <property role="TrG5h" value="node" />
                    <node concept="3uibUv" id="2iHTHhfbnDZ" role="1tU5fm">
                      <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
                    </node>
                  </node>
                  <node concept="3clFbS" id="2iHTHhfbnDW" role="2LFqv$">
                    <node concept="3clFbF" id="2iHTHhfbnDT" role="3cqZAp">
                      <node concept="2OqwBi" id="2iHTHhfbpkb" role="3clFbG">
                        <node concept="37vLTw" id="2iHTHhfbobX" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfbnDE" resolve="result" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfbpkc" role="2OqNvi">
                          <ref role="37wK5l" to="33ny:~List.add(java.lang.Object)" resolve="add" />
                          <node concept="37vLTw" id="2iHTHhfbpkd" role="37wK5m">
                            <ref role="3cqZAo" node="2iHTHhfbnDX" resolve="node" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3cpWs6" id="2iHTHhfbnE2" role="3cqZAp">
                  <node concept="37vLTw" id="2iHTHhfbnE3" role="3cqZAk">
                    <ref role="3cqZAo" node="2iHTHhfbnDE" resolve="result" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="YS8fn" id="2iHTHhfbnEd" role="3cqZAp">
          <node concept="2ShNRf" id="2iHTHhfboc0" role="YScLw">
            <node concept="1pGfFk" id="2iHTHhfbokQ" role="2ShVmc">
              <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
              <node concept="3cpWs3" id="2iHTHhfbokR" role="37wK5m">
                <node concept="Xl_RD" id="2iHTHhfbokS" role="3uHU7B">
                  <property role="Xl_RC" value="Missing containment role " />
                </node>
                <node concept="37vLTw" id="2iHTHhfbokT" role="3uHU7w">
                  <ref role="3cqZAo" node="2iHTHhfbnDB" resolve="role" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfbnEe" role="1B3o_S" />
      <node concept="3uibUv" id="2iHTHhfbnEf" role="3clF45">
        <ref role="3uigEE" to="33ny:~List" resolve="List" />
        <node concept="3uibUv" id="2iHTHhfbnEg" role="11_B2D">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnEh" role="jymVt">
      <property role="TrG5h" value="reference" />
      <node concept="37vLTG" id="2iHTHhfbnEi" role="3clF46">
        <property role="TrG5h" value="node" />
        <node concept="3uibUv" id="2iHTHhfbnEj" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="37vLTG" id="2iHTHhfbnEk" role="3clF46">
        <property role="TrG5h" value="role" />
        <node concept="3uibUv" id="2iHTHhfbnEl" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnEm" role="3clF47">
        <node concept="1DcWWT" id="2iHTHhfbnEn" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHhfbqgO" role="1DdaDG">
            <node concept="2OqwBi" id="2iHTHhfbpkv" role="2Oq$k0">
              <node concept="37vLTw" id="2iHTHhfbol4" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfbnEi" resolve="node" />
              </node>
              <node concept="liA8E" id="2iHTHhfbpkw" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getConcept()" resolve="getConcept" />
              </node>
            </node>
            <node concept="liA8E" id="2iHTHhfbqgP" role="2OqNvi">
              <ref role="37wK5l" to="c17a:~SAbstractConcept.getReferenceLinks()" resolve="getReferenceLinks" />
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfbnEw" role="1Duv9x">
            <property role="TrG5h" value="link" />
            <node concept="3uibUv" id="2iHTHhfbnEy" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SReferenceLink" resolve="SReferenceLink" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfbnEv" role="2LFqv$">
            <node concept="3clFbJ" id="2iHTHhfbnEo" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfbpkI" role="3clFbw">
                <node concept="37vLTw" id="2iHTHhfbol8" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnEk" resolve="role" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpkJ" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                  <node concept="2OqwBi" id="2iHTHhfbrbS" role="37wK5m">
                    <node concept="37vLTw" id="2iHTHhfbqgS" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnEw" resolve="link" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbrbT" role="2OqNvi">
                      <ref role="37wK5l" to="c17a:~SNamedElement.getName()" resolve="getName" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="2iHTHhfbnEu" role="3clFbx">
                <node concept="3cpWs6" id="2iHTHhfbnEr" role="3cqZAp">
                  <node concept="2OqwBi" id="2iHTHhfbpkU" role="3cqZAk">
                    <node concept="37vLTw" id="2iHTHhfbold" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnEi" resolve="node" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbpkV" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getReferenceTarget(org.jetbrains.mps.openapi.language.SReferenceLink)" resolve="getReferenceTarget" />
                      <node concept="37vLTw" id="2iHTHhfbpkW" role="37wK5m">
                        <ref role="3cqZAo" node="2iHTHhfbnEw" resolve="link" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="YS8fn" id="2iHTHhfbnED" role="3cqZAp">
          <node concept="2ShNRf" id="2iHTHhfbolg" role="YScLw">
            <node concept="1pGfFk" id="2iHTHhfbou6" role="2ShVmc">
              <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
              <node concept="3cpWs3" id="2iHTHhfbou7" role="37wK5m">
                <node concept="Xl_RD" id="2iHTHhfbou8" role="3uHU7B">
                  <property role="Xl_RC" value="Missing reference role " />
                </node>
                <node concept="37vLTw" id="2iHTHhfbou9" role="3uHU7w">
                  <ref role="3cqZAo" node="2iHTHhfbnEk" resolve="role" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfbnEE" role="1B3o_S" />
      <node concept="3uibUv" id="2iHTHhfbnEF" role="3clF45">
        <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
      </node>
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnEG" role="jymVt">
      <property role="TrG5h" value="prop" />
      <node concept="37vLTG" id="2iHTHhfbnEH" role="3clF46">
        <property role="TrG5h" value="node" />
        <node concept="3uibUv" id="2iHTHhfbnEI" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="37vLTG" id="2iHTHhfbnEJ" role="3clF46">
        <property role="TrG5h" value="role" />
        <node concept="3uibUv" id="2iHTHhfbnEK" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnEL" role="3clF47">
        <node concept="1DcWWT" id="2iHTHhfbnEM" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHhfbqh9" role="1DdaDG">
            <node concept="2OqwBi" id="2iHTHhfbple" role="2Oq$k0">
              <node concept="37vLTw" id="2iHTHhfbouk" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfbnEH" resolve="node" />
              </node>
              <node concept="liA8E" id="2iHTHhfbplf" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getConcept()" resolve="getConcept" />
              </node>
            </node>
            <node concept="liA8E" id="2iHTHhfbqha" role="2OqNvi">
              <ref role="37wK5l" to="c17a:~SAbstractConcept.getProperties()" resolve="getProperties" />
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfbnEV" role="1Duv9x">
            <property role="TrG5h" value="property" />
            <node concept="3uibUv" id="2iHTHhfbnEX" role="1tU5fm">
              <ref role="3uigEE" to="c17a:~SProperty" resolve="SProperty" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfbnEU" role="2LFqv$">
            <node concept="3clFbJ" id="2iHTHhfbnEN" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfbplt" role="3clFbw">
                <node concept="37vLTw" id="2iHTHhfbouo" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnEJ" resolve="role" />
                </node>
                <node concept="liA8E" id="2iHTHhfbplu" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                  <node concept="2OqwBi" id="2iHTHhfbrc3" role="37wK5m">
                    <node concept="37vLTw" id="2iHTHhfbqhd" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnEV" resolve="property" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbrc4" role="2OqNvi">
                      <ref role="37wK5l" to="c17a:~SProperty.getName()" resolve="getName" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="2iHTHhfbnET" role="3clFbx">
                <node concept="3cpWs6" id="2iHTHhfbnEQ" role="3cqZAp">
                  <node concept="2OqwBi" id="2iHTHhfbplD" role="3cqZAk">
                    <node concept="37vLTw" id="2iHTHhfbout" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnEH" resolve="node" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbplE" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getProperty(org.jetbrains.mps.openapi.language.SProperty)" resolve="getProperty" />
                      <node concept="37vLTw" id="2iHTHhfbplF" role="37wK5m">
                        <ref role="3cqZAo" node="2iHTHhfbnEV" resolve="property" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="YS8fn" id="2iHTHhfbnF4" role="3cqZAp">
          <node concept="2ShNRf" id="2iHTHhfbouw" role="YScLw">
            <node concept="1pGfFk" id="2iHTHhfboBm" role="2ShVmc">
              <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
              <node concept="3cpWs3" id="2iHTHhfboBn" role="37wK5m">
                <node concept="Xl_RD" id="2iHTHhfboBo" role="3uHU7B">
                  <property role="Xl_RC" value="Missing property " />
                </node>
                <node concept="37vLTw" id="2iHTHhfboBp" role="3uHU7w">
                  <ref role="3cqZAo" node="2iHTHhfbnEJ" resolve="role" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfbnF5" role="1B3o_S" />
      <node concept="3uibUv" id="2iHTHhfbnF6" role="3clF45">
        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
      </node>
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnF7" role="jymVt">
      <property role="TrG5h" value="named" />
      <node concept="37vLTG" id="2iHTHhfbnF8" role="3clF46">
        <property role="TrG5h" value="nodes" />
        <node concept="3uibUv" id="2iHTHhfbnF9" role="1tU5fm">
          <ref role="3uigEE" to="33ny:~List" resolve="List" />
          <node concept="3uibUv" id="2iHTHhfbnFa" role="11_B2D">
            <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
          </node>
        </node>
      </node>
      <node concept="37vLTG" id="2iHTHhfbnFb" role="3clF46">
        <property role="TrG5h" value="name" />
        <node concept="3uibUv" id="2iHTHhfbnFc" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnFd" role="3clF47">
        <node concept="1DcWWT" id="2iHTHhfbnFe" role="3cqZAp">
          <node concept="37vLTw" id="2iHTHhfbnFr" role="1DdaDG">
            <ref role="3cqZAo" node="2iHTHhfbnF8" resolve="nodes" />
          </node>
          <node concept="3cpWsn" id="2iHTHhfbnFo" role="1Duv9x">
            <property role="TrG5h" value="node" />
            <node concept="3uibUv" id="2iHTHhfbnFq" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfbnFn" role="2LFqv$">
            <node concept="3clFbJ" id="2iHTHhfbnFf" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfbplT" role="3clFbw">
                <node concept="37vLTw" id="2iHTHhfboBs" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnFb" resolve="name" />
                </node>
                <node concept="liA8E" id="2iHTHhfbplU" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                  <node concept="1rXfSq" id="2iHTHhfbplV" role="37wK5m">
                    <ref role="37wK5l" node="2iHTHhfbnEG" resolve="prop" />
                    <node concept="37vLTw" id="2iHTHhfbplW" role="37wK5m">
                      <ref role="3cqZAo" node="2iHTHhfbnFo" resolve="node" />
                    </node>
                    <node concept="Xl_RD" id="2iHTHhfbplX" role="37wK5m">
                      <property role="Xl_RC" value="name" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="2iHTHhfbnFm" role="3clFbx">
                <node concept="3cpWs6" id="2iHTHhfbnFk" role="3cqZAp">
                  <node concept="37vLTw" id="2iHTHhfbnFl" role="3cqZAk">
                    <ref role="3cqZAo" node="2iHTHhfbnFo" resolve="node" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="YS8fn" id="2iHTHhfbnFw" role="3cqZAp">
          <node concept="2ShNRf" id="2iHTHhfboB_" role="YScLw">
            <node concept="1pGfFk" id="2iHTHhfboKr" role="2ShVmc">
              <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
              <node concept="3cpWs3" id="2iHTHhfboKs" role="37wK5m">
                <node concept="Xl_RD" id="2iHTHhfboKt" role="3uHU7B">
                  <property role="Xl_RC" value="Missing node " />
                </node>
                <node concept="37vLTw" id="2iHTHhfboKu" role="3uHU7w">
                  <ref role="3cqZAo" node="2iHTHhfbnFb" resolve="name" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfbnFx" role="1B3o_S" />
      <node concept="3uibUv" id="2iHTHhfbnFy" role="3clF45">
        <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
      </node>
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnFz" role="jymVt">
      <property role="TrG5h" value="byId" />
      <node concept="37vLTG" id="2iHTHhfbnF$" role="3clF46">
        <property role="TrG5h" value="nodes" />
        <node concept="3uibUv" id="2iHTHhfbnF_" role="1tU5fm">
          <ref role="3uigEE" to="33ny:~List" resolve="List" />
          <node concept="3uibUv" id="2iHTHhfbnFA" role="11_B2D">
            <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
          </node>
        </node>
      </node>
      <node concept="37vLTG" id="2iHTHhfbnFB" role="3clF46">
        <property role="TrG5h" value="id" />
        <node concept="3uibUv" id="2iHTHhfbnFC" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnFD" role="3clF47">
        <node concept="1DcWWT" id="2iHTHhfbnFE" role="3cqZAp">
          <node concept="37vLTw" id="2iHTHhfbnFQ" role="1DdaDG">
            <ref role="3cqZAo" node="2iHTHhfbnF$" resolve="nodes" />
          </node>
          <node concept="3cpWsn" id="2iHTHhfbnFN" role="1Duv9x">
            <property role="TrG5h" value="node" />
            <node concept="3uibUv" id="2iHTHhfbnFP" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfbnFM" role="2LFqv$">
            <node concept="3clFbJ" id="2iHTHhfbnFF" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfbpmb" role="3clFbw">
                <node concept="37vLTw" id="2iHTHhfboKx" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnFB" resolve="id" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpmc" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                  <node concept="2OqwBi" id="2iHTHhfbrFb" role="37wK5m">
                    <node concept="2OqwBi" id="2iHTHhfbrcm" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfbqhp" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfbnFN" resolve="node" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfbrcn" role="2OqNvi">
                        <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbrFc" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="2iHTHhfbnFL" role="3clFbx">
                <node concept="3cpWs6" id="2iHTHhfbnFJ" role="3cqZAp">
                  <node concept="37vLTw" id="2iHTHhfbnFK" role="3cqZAk">
                    <ref role="3cqZAo" node="2iHTHhfbnFN" resolve="node" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="YS8fn" id="2iHTHhfbnFV" role="3cqZAp">
          <node concept="2ShNRf" id="2iHTHhfboK_" role="YScLw">
            <node concept="1pGfFk" id="2iHTHhfboTr" role="2ShVmc">
              <ref role="37wK5l" to="wyt6:~AssertionError.&lt;init&gt;(java.lang.Object)" resolve="AssertionError" />
              <node concept="3cpWs3" id="2iHTHhfboTs" role="37wK5m">
                <node concept="Xl_RD" id="2iHTHhfboTt" role="3uHU7B">
                  <property role="Xl_RC" value="Missing AST identity " />
                </node>
                <node concept="37vLTw" id="2iHTHhfboTu" role="3uHU7w">
                  <ref role="3cqZAo" node="2iHTHhfbnFB" resolve="id" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfbnFW" role="1B3o_S" />
      <node concept="3uibUv" id="2iHTHhfbnFX" role="3clF45">
        <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
      </node>
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnFY" role="jymVt">
      <property role="TrG5h" value="identities" />
      <node concept="37vLTG" id="2iHTHhfbnFZ" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfbnG0" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="37vLTG" id="2iHTHhfbnG1" role="3clF46">
        <property role="TrG5h" value="s" />
        <node concept="3uibUv" id="2iHTHhfbnG2" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnG3" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfbnG5" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnG4" role="3cpWs9">
            <property role="TrG5h" value="a" />
            <node concept="3uibUv" id="2iHTHhfbnG6" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="3uibUv" id="2iHTHhfbnG7" role="11_B2D">
                <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
              </node>
            </node>
            <node concept="1rXfSq" id="2iHTHhfbnG8" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
              <node concept="37vLTw" id="2iHTHhfbnG9" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfbnFZ" resolve="system" />
              </node>
              <node concept="Xl_RD" id="2iHTHhfbnGa" role="37wK5m">
                <property role="Xl_RC" value="attributes" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfbnGc" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnGb" role="3cpWs9">
            <property role="TrG5h" value="z" />
            <node concept="3uibUv" id="2iHTHhfbnGd" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="3uibUv" id="2iHTHhfbnGe" role="11_B2D">
                <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
              </node>
            </node>
            <node concept="1rXfSq" id="2iHTHhfbnGf" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
              <node concept="37vLTw" id="2iHTHhfbnGg" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfbnFZ" resolve="system" />
              </node>
              <node concept="Xl_RD" id="2iHTHhfbnGh" role="37wK5m">
                <property role="Xl_RC" value="zones" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfbnGj" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnGi" role="3cpWs9">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfbnGk" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="3uibUv" id="2iHTHhfbnGl" role="11_B2D">
                <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
              </node>
            </node>
            <node concept="1rXfSq" id="2iHTHhfbnGm" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
              <node concept="37vLTw" id="2iHTHhfbnGn" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfbnFZ" resolve="system" />
              </node>
              <node concept="Xl_RD" id="2iHTHhfbnGo" role="37wK5m">
                <property role="Xl_RC" value="rules" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnGp" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnGq" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfbqhJ" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbpmw" role="2Oq$k0">
                <node concept="37vLTw" id="2iHTHhfboTD" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnG1" resolve="s" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpmx" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqt" resolve="id" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfbqhK" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                <node concept="2OqwBi" id="2iHTHhfbrcC" role="37wK5m">
                  <node concept="2OqwBi" id="2iHTHhfbqhM" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbqhN" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnFZ" resolve="system" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbqhO" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbrcD" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnGv" role="37wK5m">
              <property role="Xl_RC" value="system identity" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnGw" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnGx" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfbnGy" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfbnGz" role="3uHU7B">
                <node concept="3clFbC" id="2iHTHhfbnG$" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfbqkj" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfbpn6" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfboU1" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfbnG1" resolve="s" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfbpn7" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSpVqD" resolve="attributes" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbqkk" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                    </node>
                  </node>
                  <node concept="2OqwBi" id="2iHTHhfbppq" role="3uHU7w">
                    <node concept="37vLTw" id="2iHTHhfboU5" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnG4" resolve="a" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbppr" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                    </node>
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfbnGC" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfbqmN" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfbppH" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfboUh" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfbnG1" resolve="s" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfbppI" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSpVqK" resolve="zones" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbqmO" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                    </node>
                  </node>
                  <node concept="2OqwBi" id="2iHTHhfbps1" role="3uHU7w">
                    <node concept="37vLTw" id="2iHTHhfboUl" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnGb" resolve="z" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbps2" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfbnGG" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfbqpj" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfbpsk" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfboUx" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnG1" resolve="s" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbpsl" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpVqR" resolve="rules" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbqpk" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                  </node>
                </node>
                <node concept="2OqwBi" id="2iHTHhfbpuC" role="3uHU7w">
                  <node concept="37vLTw" id="2iHTHhfboU_" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfbnGi" resolve="r" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfbpuD" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnGK" role="37wK5m">
              <property role="Xl_RC" value="snapshot declaration sizes" />
            </node>
          </node>
        </node>
        <node concept="1Dw8fO" id="2iHTHhfbnGL" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnGM" role="1Duv9x">
            <property role="TrG5h" value="i" />
            <node concept="10Oyi0" id="2iHTHhfbnGO" role="1tU5fm" />
            <node concept="3cmrfG" id="2iHTHhfbnGP" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
          <node concept="3eOVzh" id="2iHTHhfbnGQ" role="1Dwp0S">
            <node concept="37vLTw" id="2iHTHhfbnGR" role="3uHU7B">
              <ref role="3cqZAo" node="2iHTHhfbnGM" resolve="i" />
            </node>
            <node concept="2OqwBi" id="2iHTHhfbpwW" role="3uHU7w">
              <node concept="37vLTw" id="2iHTHhfboUD" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfbnG4" resolve="a" />
              </node>
              <node concept="liA8E" id="2iHTHhfbpwX" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
              </node>
            </node>
          </node>
          <node concept="3uNrnE" id="2iHTHhfbnGU" role="1Dwrff">
            <node concept="37vLTw" id="2iHTHhfbnGV" role="2$L3a6">
              <ref role="3cqZAo" node="2iHTHhfbnGM" resolve="i" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfbnHa" role="2LFqv$">
            <node concept="3clFbF" id="2iHTHhfbnGW" role="3cqZAp">
              <node concept="1rXfSq" id="2iHTHhfbnGX" role="3clFbG">
                <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
                <node concept="2OqwBi" id="2iHTHhfbrGe" role="37wK5m">
                  <node concept="2OqwBi" id="2iHTHhfbrdA" role="2Oq$k0">
                    <node concept="2OqwBi" id="2iHTHhfbqs3" role="2Oq$k0">
                      <node concept="2OqwBi" id="2iHTHhfbpxv" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHhfboV5" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfbnG1" resolve="s" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfbpxw" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpVqD" resolve="attributes" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbqs4" role="2OqNvi">
                        <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                        <node concept="37vLTw" id="2iHTHhfbqs5" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHhfbnGM" resolve="i" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbrdB" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSoZRw" resolve="id" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbrGf" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                    <node concept="2OqwBi" id="2iHTHhfbrGg" role="37wK5m">
                      <node concept="2OqwBi" id="2iHTHhfbrGh" role="2Oq$k0">
                        <node concept="2OqwBi" id="2iHTHhfbrGi" role="2Oq$k0">
                          <node concept="37vLTw" id="2iHTHhfbrGj" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHhfbnG4" resolve="a" />
                          </node>
                          <node concept="liA8E" id="2iHTHhfbrGk" role="2OqNvi">
                            <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                            <node concept="37vLTw" id="2iHTHhfbrGl" role="37wK5m">
                              <ref role="3cqZAo" node="2iHTHhfbnGM" resolve="i" />
                            </node>
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfbrGm" role="2OqNvi">
                          <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbrGn" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3cpWs3" id="2iHTHhfbnH7" role="37wK5m">
                  <node concept="Xl_RD" id="2iHTHhfbnH8" role="3uHU7B">
                    <property role="Xl_RC" value="attribute AST identity " />
                  </node>
                  <node concept="37vLTw" id="2iHTHhfbnH9" role="3uHU7w">
                    <ref role="3cqZAo" node="2iHTHhfbnGM" resolve="i" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1Dw8fO" id="2iHTHhfbnHb" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnHc" role="1Duv9x">
            <property role="TrG5h" value="i" />
            <node concept="10Oyi0" id="2iHTHhfbnHe" role="1tU5fm" />
            <node concept="3cmrfG" id="2iHTHhfbnHf" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
          <node concept="3eOVzh" id="2iHTHhfbnHg" role="1Dwp0S">
            <node concept="37vLTw" id="2iHTHhfbnHh" role="3uHU7B">
              <ref role="3cqZAo" node="2iHTHhfbnHc" resolve="i" />
            </node>
            <node concept="2OqwBi" id="2iHTHhfbpAo" role="3uHU7w">
              <node concept="37vLTw" id="2iHTHhfboVu" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfbnGb" resolve="z" />
              </node>
              <node concept="liA8E" id="2iHTHhfbpAp" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
              </node>
            </node>
          </node>
          <node concept="3uNrnE" id="2iHTHhfbnHk" role="1Dwrff">
            <node concept="37vLTw" id="2iHTHhfbnHl" role="2$L3a6">
              <ref role="3cqZAo" node="2iHTHhfbnHc" resolve="i" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfbnH$" role="2LFqv$">
            <node concept="3clFbF" id="2iHTHhfbnHm" role="3cqZAp">
              <node concept="1rXfSq" id="2iHTHhfbnHn" role="3clFbG">
                <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
                <node concept="2OqwBi" id="2iHTHhfbrHp" role="37wK5m">
                  <node concept="2OqwBi" id="2iHTHhfbrfY" role="2Oq$k0">
                    <node concept="2OqwBi" id="2iHTHhfbqwc" role="2Oq$k0">
                      <node concept="2OqwBi" id="2iHTHhfbpAV" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHhfboVU" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfbnG1" resolve="s" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfbpAW" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpVqK" resolve="zones" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbqwd" role="2OqNvi">
                        <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                        <node concept="37vLTw" id="2iHTHhfbqwe" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHhfbnHc" resolve="i" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbrfZ" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpn56" resolve="id" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbrHq" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                    <node concept="2OqwBi" id="2iHTHhfbrHr" role="37wK5m">
                      <node concept="2OqwBi" id="2iHTHhfbrHs" role="2Oq$k0">
                        <node concept="2OqwBi" id="2iHTHhfbrHt" role="2Oq$k0">
                          <node concept="37vLTw" id="2iHTHhfbrHu" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHhfbnGb" resolve="z" />
                          </node>
                          <node concept="liA8E" id="2iHTHhfbrHv" role="2OqNvi">
                            <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                            <node concept="37vLTw" id="2iHTHhfbrHw" role="37wK5m">
                              <ref role="3cqZAo" node="2iHTHhfbnHc" resolve="i" />
                            </node>
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfbrHx" role="2OqNvi">
                          <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbrHy" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3cpWs3" id="2iHTHhfbnHx" role="37wK5m">
                  <node concept="Xl_RD" id="2iHTHhfbnHy" role="3uHU7B">
                    <property role="Xl_RC" value="zone AST identity " />
                  </node>
                  <node concept="37vLTw" id="2iHTHhfbnHz" role="3uHU7w">
                    <ref role="3cqZAo" node="2iHTHhfbnHc" resolve="i" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1Dw8fO" id="2iHTHhfbnH_" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnHA" role="1Duv9x">
            <property role="TrG5h" value="i" />
            <node concept="10Oyi0" id="2iHTHhfbnHC" role="1tU5fm" />
            <node concept="3cmrfG" id="2iHTHhfbnHD" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
          <node concept="3eOVzh" id="2iHTHhfbnHE" role="1Dwp0S">
            <node concept="37vLTw" id="2iHTHhfbnHF" role="3uHU7B">
              <ref role="3cqZAo" node="2iHTHhfbnHA" resolve="i" />
            </node>
            <node concept="2OqwBi" id="2iHTHhfbpFO" role="3uHU7w">
              <node concept="37vLTw" id="2iHTHhfboWj" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfbnGi" resolve="r" />
              </node>
              <node concept="liA8E" id="2iHTHhfbpFP" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
              </node>
            </node>
          </node>
          <node concept="3uNrnE" id="2iHTHhfbnHI" role="1Dwrff">
            <node concept="37vLTw" id="2iHTHhfbnHJ" role="2$L3a6">
              <ref role="3cqZAo" node="2iHTHhfbnHA" resolve="i" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfbnHL" role="2LFqv$">
            <node concept="3clFbF" id="2iHTHhfbnHM" role="3cqZAp">
              <node concept="1rXfSq" id="2iHTHhfbnHN" role="3clFbG">
                <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
                <node concept="2OqwBi" id="2iHTHhfbrI$" role="37wK5m">
                  <node concept="2OqwBi" id="2iHTHhfbrim" role="2Oq$k0">
                    <node concept="2OqwBi" id="2iHTHhfbq$l" role="2Oq$k0">
                      <node concept="2OqwBi" id="2iHTHhfbpGn" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHhfboWJ" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfbnG1" resolve="s" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfbpGo" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpVqR" resolve="rules" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbq$m" role="2OqNvi">
                        <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                        <node concept="37vLTw" id="2iHTHhfbq$n" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHhfbnHA" resolve="i" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbrin" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbrI_" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                    <node concept="2OqwBi" id="2iHTHhfbrIA" role="37wK5m">
                      <node concept="2OqwBi" id="2iHTHhfbrIB" role="2Oq$k0">
                        <node concept="2OqwBi" id="2iHTHhfbrIC" role="2Oq$k0">
                          <node concept="37vLTw" id="2iHTHhfbrID" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHhfbnGi" resolve="r" />
                          </node>
                          <node concept="liA8E" id="2iHTHhfbrIE" role="2OqNvi">
                            <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                            <node concept="37vLTw" id="2iHTHhfbrIF" role="37wK5m">
                              <ref role="3cqZAo" node="2iHTHhfbnHA" resolve="i" />
                            </node>
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfbrIG" role="2OqNvi">
                          <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbrIH" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3cpWs3" id="2iHTHhfbnHX" role="37wK5m">
                  <node concept="Xl_RD" id="2iHTHhfbnHY" role="3uHU7B">
                    <property role="Xl_RC" value="rule AST identity " />
                  </node>
                  <node concept="37vLTw" id="2iHTHhfbnHZ" role="3uHU7w">
                    <ref role="3cqZAo" node="2iHTHhfbnHA" resolve="i" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHhfbnI0" role="3cqZAp">
              <node concept="1rXfSq" id="2iHTHhfbnI1" role="3clFbG">
                <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
                <node concept="2OqwBi" id="2iHTHhfbrJJ" role="37wK5m">
                  <node concept="2OqwBi" id="2iHTHhfbrkI" role="2Oq$k0">
                    <node concept="2OqwBi" id="2iHTHhfbqCu" role="2Oq$k0">
                      <node concept="2OqwBi" id="2iHTHhfbpJv" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHhfboXw" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfbnG1" resolve="s" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfbpJw" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpVqR" resolve="rules" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbqCv" role="2OqNvi">
                        <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                        <node concept="37vLTw" id="2iHTHhfbqCw" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHhfbnHA" resolve="i" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbrkJ" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpTrU" resolve="targetZoneId" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbrJK" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                    <node concept="2OqwBi" id="2iHTHhfbrJL" role="37wK5m">
                      <node concept="2OqwBi" id="2iHTHhfbrJM" role="2Oq$k0">
                        <node concept="1rXfSq" id="2iHTHhfbrJN" role="2Oq$k0">
                          <ref role="37wK5l" node="2iHTHhfbnEh" resolve="reference" />
                          <node concept="2OqwBi" id="2iHTHhfbrJO" role="37wK5m">
                            <node concept="37vLTw" id="2iHTHhfbrJP" role="2Oq$k0">
                              <ref role="3cqZAo" node="2iHTHhfbnGi" resolve="r" />
                            </node>
                            <node concept="liA8E" id="2iHTHhfbrJQ" role="2OqNvi">
                              <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                              <node concept="37vLTw" id="2iHTHhfbrJR" role="37wK5m">
                                <ref role="3cqZAo" node="2iHTHhfbnHA" resolve="i" />
                              </node>
                            </node>
                          </node>
                          <node concept="Xl_RD" id="2iHTHhfbrJS" role="37wK5m">
                            <property role="Xl_RC" value="target" />
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfbrJT" role="2OqNvi">
                          <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbrJU" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3cpWs3" id="2iHTHhfbnId" role="37wK5m">
                  <node concept="Xl_RD" id="2iHTHhfbnIe" role="3uHU7B">
                    <property role="Xl_RC" value="rule target AST identity " />
                  </node>
                  <node concept="37vLTw" id="2iHTHhfbnIf" role="3uHU7w">
                    <ref role="3cqZAo" node="2iHTHhfbnHA" resolve="i" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfbnIg" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfbnIh" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnIi" role="jymVt">
      <property role="TrG5h" value="analyze" />
      <node concept="37vLTG" id="2iHTHhfbnIj" role="3clF46">
        <property role="TrG5h" value="s" />
        <node concept="3uibUv" id="2iHTHhfbnIk" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
        </node>
      </node>
      <node concept="37vLTG" id="2iHTHhfbnIl" role="3clF46">
        <property role="TrG5h" value="budget" />
        <node concept="3uibUv" id="2iHTHhfbnIm" role="1tU5fm">
          <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnIn" role="3clF47">
        <node concept="3cpWs6" id="2iHTHhfbnIo" role="3cqZAp">
          <node concept="2YIFZM" id="2iHTHhfboYi" role="3cqZAk">
            <ref role="1Pybhc" to="qdam:GujVCSESvu" resolve="SortingReasoner" />
            <ref role="37wK5l" to="qdam:2sHQDGL2LTL" resolve="analyze" />
            <node concept="37vLTw" id="2iHTHhfboYj" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfbnIj" resolve="s" />
            </node>
            <node concept="2ShNRf" id="2iHTHhfbpKh" role="37wK5m">
              <node concept="1pGfFk" id="2iHTHhfbpKJ" role="2ShVmc">
                <ref role="37wK5l" to="qdam:GujVCSESw8" resolve="SortingReasoner.Options" />
                <node concept="37vLTw" id="2iHTHhfbpKK" role="37wK5m">
                  <ref role="3cqZAo" node="2iHTHhfbnIl" resolve="budget" />
                </node>
                <node concept="3cmrfG" id="2iHTHhfbpKL" role="37wK5m">
                  <property role="3cmrfH" value="10" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfbnIu" role="1B3o_S" />
      <node concept="3uibUv" id="2iHTHhfbnIv" role="3clF45">
        <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
      </node>
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnIw" role="jymVt">
      <property role="TrG5h" value="invariants" />
      <node concept="37vLTG" id="2iHTHhfbnIx" role="3clF46">
        <property role="TrG5h" value="r" />
        <node concept="3uibUv" id="2iHTHhfbnIy" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnIz" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfbnI$" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnI_" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfbqCQ" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbpL3" role="2Oq$k0">
                <node concept="37vLTw" id="2iHTHhfboYx" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnIx" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpL4" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfbqCR" role="2OqNvi">
                <ref role="37wK5l" to="xlxw:~BigInteger.equals(java.lang.Object)" resolve="equals" />
                <node concept="2OqwBi" id="2iHTHhfbrKD" role="37wK5m">
                  <node concept="2OqwBi" id="2iHTHhfbrnt" role="2Oq$k0">
                    <node concept="2OqwBi" id="2iHTHhfbqCU" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfbqCV" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfbnIx" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfbqCW" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbrnu" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.add(java.math.BigInteger)" resolve="add" />
                      <node concept="2OqwBi" id="2iHTHhfbrnv" role="37wK5m">
                        <node concept="37vLTw" id="2iHTHhfbrnw" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfbnIx" resolve="r" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfbrnx" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbrKE" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.add(java.math.BigInteger)" resolve="add" />
                    <node concept="2OqwBi" id="2iHTHhfbrKF" role="37wK5m">
                      <node concept="37vLTw" id="2iHTHhfbrKG" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfbnIx" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfbrKH" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnIH" role="37wK5m">
              <property role="Xl_RC" value="explored partition" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnII" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnIJ" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfbqDj" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbpM7" role="2Oq$k0">
                <node concept="37vLTw" id="2iHTHhfboZ9" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnIx" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpM8" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESE7" resolve="coveredAssignments" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfbqDk" role="2OqNvi">
                <ref role="37wK5l" to="xlxw:~BigInteger.equals(java.lang.Object)" resolve="equals" />
                <node concept="2OqwBi" id="2iHTHhfbrnM" role="37wK5m">
                  <node concept="2OqwBi" id="2iHTHhfbqDm" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbqDn" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnIx" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbqDo" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbrnN" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.add(java.math.BigInteger)" resolve="add" />
                    <node concept="2OqwBi" id="2iHTHhfbrnO" role="37wK5m">
                      <node concept="37vLTw" id="2iHTHhfbrnP" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfbnIx" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfbrnQ" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnIP" role="37wK5m">
              <property role="Xl_RC" value="covered partition" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnIQ" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnIR" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2dkUwp" id="2iHTHhfbnIS" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbqDG" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfbpMS" role="2Oq$k0">
                  <node concept="37vLTw" id="2iHTHhfboZ_" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfbnIx" resolve="r" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfbpMT" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                  </node>
                </node>
                <node concept="liA8E" id="2iHTHhfbqDH" role="2OqNvi">
                  <ref role="37wK5l" to="xlxw:~BigInteger.compareTo(java.math.BigInteger)" resolve="compareTo" />
                  <node concept="2OqwBi" id="2iHTHhfbqDI" role="37wK5m">
                    <node concept="37vLTw" id="2iHTHhfbqDJ" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnIx" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbqDK" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3cmrfG" id="2iHTHhfbnIW" role="3uHU7w">
                <property role="3cmrfH" value="0" />
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnIX" role="37wK5m">
              <property role="Xl_RC" value="explored &lt;= universe" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnIY" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnIZ" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfbqE1" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbpNm" role="2Oq$k0">
                <node concept="37vLTw" id="2iHTHhfboZP" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnIx" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpNn" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfbqE2" role="2OqNvi">
                <ref role="37wK5l" to="xlxw:~BigInteger.equals(java.lang.Object)" resolve="equals" />
                <node concept="2OqwBi" id="2iHTHhfbro7" role="37wK5m">
                  <node concept="2OqwBi" id="2iHTHhfbqE4" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbqE5" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnIx" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbqE6" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDz" resolve="snapshot" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbro8" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnJ4" role="37wK5m">
              <property role="Xl_RC" value="result universe" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfbnJ5" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfbnJ6" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnJ7" role="jymVt">
      <property role="TrG5h" value="matchedNames" />
      <node concept="37vLTG" id="2iHTHhfbnJ8" role="3clF46">
        <property role="TrG5h" value="w" />
        <node concept="3uibUv" id="2iHTHhfbnJ9" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSESyE" resolve="SortingReasoner.Witness" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnJa" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfbnJc" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnJb" role="3cpWs9">
            <property role="TrG5h" value="result" />
            <node concept="3uibUv" id="2iHTHhfbnJd" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~Set" resolve="Set" />
              <node concept="3uibUv" id="2iHTHhfbnJe" role="11_B2D">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
            <node concept="2ShNRf" id="2iHTHhfbp03" role="33vP2m">
              <node concept="1pGfFk" id="2iHTHhfbp07" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~LinkedHashSet.&lt;init&gt;()" resolve="LinkedHashSet" />
                <node concept="3uibUv" id="2iHTHhfbp08" role="1pMfVU">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="2iHTHhfbnJh" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHhfbpNO" role="1DdaDG">
            <node concept="37vLTw" id="2iHTHhfbp0b" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHhfbnJ8" resolve="w" />
            </node>
            <node concept="liA8E" id="2iHTHhfbpNP" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSESzx" resolve="matchedRules" />
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfbnJm" role="1Duv9x">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfbnJo" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfbnJl" role="2LFqv$">
            <node concept="3clFbF" id="2iHTHhfbnJi" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfbpPV" role="3clFbG">
                <node concept="37vLTw" id="2iHTHhfbp0f" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnJb" resolve="result" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpPW" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Set.add(java.lang.Object)" resolve="add" />
                  <node concept="2OqwBi" id="2iHTHhfbroi" role="37wK5m">
                    <node concept="37vLTw" id="2iHTHhfbqE9" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnJm" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbroj" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpTrI" resolve="name" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="2iHTHhfbnJq" role="3cqZAp">
          <node concept="37vLTw" id="2iHTHhfbnJr" role="3cqZAk">
            <ref role="3cqZAo" node="2iHTHhfbnJb" resolve="result" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfbnJs" role="1B3o_S" />
      <node concept="3uibUv" id="2iHTHhfbnJt" role="3clF45">
        <ref role="3uigEE" to="33ny:~Set" resolve="Set" />
        <node concept="3uibUv" id="2iHTHhfbnJu" role="11_B2D">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnJv" role="jymVt">
      <property role="TrG5h" value="targetNames" />
      <node concept="37vLTG" id="2iHTHhfbnJw" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfbnJx" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="37vLTG" id="2iHTHhfbnJy" role="3clF46">
        <property role="TrG5h" value="w" />
        <node concept="3uibUv" id="2iHTHhfbnJz" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSESyE" resolve="SortingReasoner.Witness" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnJ$" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfbnJA" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnJ_" role="3cpWs9">
            <property role="TrG5h" value="result" />
            <node concept="3uibUv" id="2iHTHhfbnJB" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~Set" resolve="Set" />
              <node concept="3uibUv" id="2iHTHhfbnJC" role="11_B2D">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
            <node concept="2ShNRf" id="2iHTHhfbp0i" role="33vP2m">
              <node concept="1pGfFk" id="2iHTHhfbp0m" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~LinkedHashSet.&lt;init&gt;()" resolve="LinkedHashSet" />
                <node concept="3uibUv" id="2iHTHhfbp0n" role="1pMfVU">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="2iHTHhfbnJF" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHhfbpQ7" role="1DdaDG">
            <node concept="37vLTw" id="2iHTHhfbp0q" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHhfbnJy" resolve="w" />
            </node>
            <node concept="liA8E" id="2iHTHhfbpQ8" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSESzx" resolve="matchedRules" />
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfbnJS" role="1Duv9x">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfbnJU" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfbnJR" role="2LFqv$">
            <node concept="3clFbF" id="2iHTHhfbnJG" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfbpSe" role="3clFbG">
                <node concept="37vLTw" id="2iHTHhfbp0u" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnJ_" resolve="result" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpSf" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Set.add(java.lang.Object)" resolve="add" />
                  <node concept="1rXfSq" id="2iHTHhfbpSg" role="37wK5m">
                    <ref role="37wK5l" node="2iHTHhfbnEG" resolve="prop" />
                    <node concept="1rXfSq" id="2iHTHhfbpSh" role="37wK5m">
                      <ref role="37wK5l" node="2iHTHhfbnEh" resolve="reference" />
                      <node concept="1rXfSq" id="2iHTHhfbpSi" role="37wK5m">
                        <ref role="37wK5l" node="2iHTHhfbnF7" resolve="named" />
                        <node concept="1rXfSq" id="2iHTHhfbpSj" role="37wK5m">
                          <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
                          <node concept="37vLTw" id="2iHTHhfbpSk" role="37wK5m">
                            <ref role="3cqZAo" node="2iHTHhfbnJw" resolve="system" />
                          </node>
                          <node concept="Xl_RD" id="2iHTHhfbpSl" role="37wK5m">
                            <property role="Xl_RC" value="rules" />
                          </node>
                        </node>
                        <node concept="2OqwBi" id="2iHTHhfbrot" role="37wK5m">
                          <node concept="37vLTw" id="2iHTHhfbqEd" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHhfbnJS" resolve="r" />
                          </node>
                          <node concept="liA8E" id="2iHTHhfbrou" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSpTrI" resolve="name" />
                          </node>
                        </node>
                      </node>
                      <node concept="Xl_RD" id="2iHTHhfbpSn" role="37wK5m">
                        <property role="Xl_RC" value="target" />
                      </node>
                    </node>
                    <node concept="Xl_RD" id="2iHTHhfbpSo" role="37wK5m">
                      <property role="Xl_RC" value="name" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="2iHTHhfbnJW" role="3cqZAp">
          <node concept="37vLTw" id="2iHTHhfbnJX" role="3cqZAk">
            <ref role="3cqZAo" node="2iHTHhfbnJ_" resolve="result" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfbnJY" role="1B3o_S" />
      <node concept="3uibUv" id="2iHTHhfbnJZ" role="3clF45">
        <ref role="3uigEE" to="33ny:~Set" resolve="Set" />
        <node concept="3uibUv" id="2iHTHhfbnK0" role="11_B2D">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnK1" role="jymVt">
      <property role="TrG5h" value="properties" />
      <node concept="37vLTG" id="2iHTHhfbnK2" role="3clF46">
        <property role="TrG5h" value="r" />
        <node concept="3uibUv" id="2iHTHhfbnK3" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
        </node>
      </node>
      <node concept="37vLTG" id="2iHTHhfbnK4" role="3clF46">
        <property role="TrG5h" value="c" />
        <node concept="3uibUv" id="2iHTHhfbnK5" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
        </node>
      </node>
      <node concept="37vLTG" id="2iHTHhfbnK6" role="3clF46">
        <property role="TrG5h" value="s" />
        <node concept="3uibUv" id="2iHTHhfbnK7" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
        </node>
      </node>
      <node concept="37vLTG" id="2iHTHhfbnK8" role="3clF46">
        <property role="TrG5h" value="d" />
        <node concept="3uibUv" id="2iHTHhfbnK9" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnKa" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfbnKb" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnKc" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="3clFbC" id="2iHTHhfbnKd" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbpSy" role="3uHU7B">
                <node concept="37vLTw" id="2iHTHhfbp0V" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnK2" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpSz" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESEy" resolve="coverage" />
                </node>
              </node>
              <node concept="37vLTw" id="2iHTHhfbnKf" role="3uHU7w">
                <ref role="3cqZAo" node="2iHTHhfbnK4" resolve="c" />
              </node>
            </node>
            <node concept="3cpWs3" id="2iHTHhfbnKg" role="37wK5m">
              <node concept="Xl_RD" id="2iHTHhfbnKh" role="3uHU7B">
                <property role="Xl_RC" value="coverage " />
              </node>
              <node concept="2OqwBi" id="2iHTHhfbpSH" role="3uHU7w">
                <node concept="37vLTw" id="2iHTHhfbp0Z" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnK2" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpSI" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESEy" resolve="coverage" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnKj" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnKk" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="3clFbC" id="2iHTHhfbnKl" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbpSS" role="3uHU7B">
                <node concept="37vLTw" id="2iHTHhfbp13" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnK2" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpST" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESEC" resolve="consistency" />
                </node>
              </node>
              <node concept="37vLTw" id="2iHTHhfbnKn" role="3uHU7w">
                <ref role="3cqZAo" node="2iHTHhfbnK6" resolve="s" />
              </node>
            </node>
            <node concept="3cpWs3" id="2iHTHhfbnKo" role="37wK5m">
              <node concept="Xl_RD" id="2iHTHhfbnKp" role="3uHU7B">
                <property role="Xl_RC" value="consistency " />
              </node>
              <node concept="2OqwBi" id="2iHTHhfbpT3" role="3uHU7w">
                <node concept="37vLTw" id="2iHTHhfbp17" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnK2" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpT4" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESEC" resolve="consistency" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnKr" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnKs" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="3clFbC" id="2iHTHhfbnKt" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbpTe" role="3uHU7B">
                <node concept="37vLTw" id="2iHTHhfbp1b" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnK2" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpTf" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESEI" resolve="totalDeterminism" />
                </node>
              </node>
              <node concept="37vLTw" id="2iHTHhfbnKv" role="3uHU7w">
                <ref role="3cqZAo" node="2iHTHhfbnK8" resolve="d" />
              </node>
            </node>
            <node concept="3cpWs3" id="2iHTHhfbnKw" role="37wK5m">
              <node concept="Xl_RD" id="2iHTHhfbnKx" role="3uHU7B">
                <property role="Xl_RC" value="determinism " />
              </node>
              <node concept="2OqwBi" id="2iHTHhfbpTp" role="3uHU7w">
                <node concept="37vLTw" id="2iHTHhfbp1f" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnK2" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpTq" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESEI" resolve="totalDeterminism" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfbnKz" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfbnK$" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnK_" role="jymVt">
      <property role="TrG5h" value="verifyR01" />
      <node concept="37vLTG" id="2iHTHhfbnKA" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfbnKB" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnKC" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfbnKE" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnKD" role="3cpWs9">
            <property role="TrG5h" value="s" />
            <node concept="3uibUv" id="2iHTHhfbnKF" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
            </node>
            <node concept="2YIFZM" id="2iHTHhfbp1j" role="33vP2m">
              <ref role="1Pybhc" to="m2vl:GujVCSrw0k" resolve="SortingSystemMpsAdapter" />
              <ref role="37wK5l" to="m2vl:GujVCSrw1a" resolve="adapt" />
              <node concept="37vLTw" id="2iHTHhfbp1k" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfbnKA" resolve="system" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfbnKJ" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnKI" role="3cpWs9">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfbnKK" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
            </node>
            <node concept="1rXfSq" id="2iHTHhfbnKL" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnIi" resolve="analyze" />
              <node concept="37vLTw" id="2iHTHhfbnKM" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfbnKD" resolve="s" />
              </node>
              <node concept="2OqwBi" id="2iHTHhfbpT_" role="37wK5m">
                <node concept="37vLTw" id="2iHTHhfbp1n" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnKD" resolve="s" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpTA" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnKO" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnKP" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnFY" resolve="identities" />
            <node concept="37vLTw" id="2iHTHhfbnKQ" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfbnKA" resolve="system" />
            </node>
            <node concept="37vLTw" id="2iHTHhfbnKR" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfbnKD" resolve="s" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnKS" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnKT" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfbnKU" role="37wK5m">
              <node concept="3clFbC" id="2iHTHhfbnKV" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfbqFp" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfbpTT" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbp1z" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnKI" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbpTU" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbqFq" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfbnKY" role="3uHU7w">
                  <property role="3cmrfH" value="120" />
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfbnKZ" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfbqG_" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfbpUd" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbp1J" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnKI" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbpUe" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbqGA" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfbnL2" role="3uHU7w">
                  <property role="3cmrfH" value="120" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnL3" role="37wK5m">
              <property role="Xl_RC" value="R01 universe and exploration" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnL4" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnL5" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfbnL6" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfbnL7" role="3uHU7B">
                <node concept="3clFbC" id="2iHTHhfbnL8" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfbqHL" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfbpUx" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfbp1V" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfbnKI" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfbpUy" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbqHM" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfbnLb" role="3uHU7w">
                    <property role="3cmrfH" value="119" />
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfbnLc" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfbqIX" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfbpUP" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfbp27" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfbnKI" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfbpUQ" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbqIY" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfbnLf" role="3uHU7w">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfbnLg" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfbqK9" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfbpV9" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbp2j" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnKI" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbpVa" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbqKa" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfbnLj" role="3uHU7w">
                  <property role="3cmrfH" value="1" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnLk" role="37wK5m">
              <property role="Xl_RC" value="R01 partition counts" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnLl" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnLm" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfbpVl" role="37wK5m">
              <node concept="37vLTw" id="2iHTHhfbp2n" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfbnKI" resolve="r" />
              </node>
              <node concept="liA8E" id="2iHTHhfbpVm" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESEd" resolve="isComplete" />
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnLo" role="37wK5m">
              <property role="Xl_RC" value="R01 complete" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnLp" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnLq" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnIw" resolve="invariants" />
            <node concept="37vLTw" id="2iHTHhfbnLr" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfbnKI" resolve="r" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnLs" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnLt" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnK1" resolve="properties" />
            <node concept="37vLTw" id="2iHTHhfbnLu" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfbnKI" resolve="r" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfbp2r" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfbp2u" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESv_" resolve="REFUTED" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfbp2x" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESv_" resolve="REFUTED" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfbnLz" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnLy" role="3cpWs9">
            <property role="TrG5h" value="w" />
            <node concept="3uibUv" id="2iHTHhfbnL$" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSESyE" resolve="SortingReasoner.Witness" />
            </node>
            <node concept="2OqwBi" id="2iHTHhfbqNC" role="33vP2m">
              <node concept="2OqwBi" id="2iHTHhfbpVD" role="2Oq$k0">
                <node concept="37vLTw" id="2iHTHhfbp2G" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnKI" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfbpVE" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESFW" resolve="conflictWitnesses" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfbqND" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                <node concept="3cmrfG" id="2iHTHhfbqNE" role="37wK5m">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnLC" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnLD" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="3clFbC" id="2iHTHhfbnLE" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbrrU" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfbqO6" role="2Oq$k0">
                  <node concept="2OqwBi" id="2iHTHhfbpW5" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbp30" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnLy" resolve="w" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbpW6" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESzr" resolve="assignment" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbqO7" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCS$GUU" resolve="value" />
                    <node concept="2OqwBi" id="2iHTHhfbqO8" role="37wK5m">
                      <node concept="2OqwBi" id="2iHTHhfbqO9" role="2Oq$k0">
                        <node concept="1rXfSq" id="2iHTHhfbqOa" role="2Oq$k0">
                          <ref role="37wK5l" node="2iHTHhfbnF7" resolve="named" />
                          <node concept="1rXfSq" id="2iHTHhfbqOb" role="37wK5m">
                            <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
                            <node concept="37vLTw" id="2iHTHhfbqOc" role="37wK5m">
                              <ref role="3cqZAo" node="2iHTHhfbnKA" resolve="system" />
                            </node>
                            <node concept="Xl_RD" id="2iHTHhfbqOd" role="37wK5m">
                              <property role="Xl_RC" value="attributes" />
                            </node>
                          </node>
                          <node concept="Xl_RD" id="2iHTHhfbqOe" role="37wK5m">
                            <property role="Xl_RC" value="weight" />
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfbqOf" role="2OqNvi">
                          <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbqOg" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="2iHTHhfbrrV" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCS$DF4" resolve="integerValue" />
                </node>
              </node>
              <node concept="1adDum" id="2iHTHhfbnLP" role="3uHU7w">
                <property role="1adDun" value="10L" />
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnLQ" role="37wK5m">
              <property role="Xl_RC" value="R01 weight=10" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnLR" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnLS" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="3fqX7Q" id="2iHTHhfbnLT" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbrvn" role="3fr31v">
                <node concept="2OqwBi" id="2iHTHhfbqOO" role="2Oq$k0">
                  <node concept="2OqwBi" id="2iHTHhfbpYe" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbp50" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnLy" resolve="w" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbpYf" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESzr" resolve="assignment" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbqOP" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCS$GUU" resolve="value" />
                    <node concept="2OqwBi" id="2iHTHhfbqOQ" role="37wK5m">
                      <node concept="2OqwBi" id="2iHTHhfbqOR" role="2Oq$k0">
                        <node concept="1rXfSq" id="2iHTHhfbqOS" role="2Oq$k0">
                          <ref role="37wK5l" node="2iHTHhfbnF7" resolve="named" />
                          <node concept="1rXfSq" id="2iHTHhfbqOT" role="37wK5m">
                            <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
                            <node concept="37vLTw" id="2iHTHhfbqOU" role="37wK5m">
                              <ref role="3cqZAo" node="2iHTHhfbnKA" resolve="system" />
                            </node>
                            <node concept="Xl_RD" id="2iHTHhfbqOV" role="37wK5m">
                              <property role="Xl_RC" value="attributes" />
                            </node>
                          </node>
                          <node concept="Xl_RD" id="2iHTHhfbqOW" role="37wK5m">
                            <property role="Xl_RC" value="fragile" />
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfbqOX" role="2OqNvi">
                          <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbqOY" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="2iHTHhfbrvo" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCS$DFd" resolve="booleanValue" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnM4" role="37wK5m">
              <property role="Xl_RC" value="R01 fragile=false" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnM5" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnM6" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfbp6W" role="37wK5m">
              <node concept="Xl_RD" id="2iHTHhfbnM8" role="2Oq$k0">
                <property role="Xl_RC" value="LOCAL" />
              </node>
              <node concept="liA8E" id="2iHTHhfbp6X" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                <node concept="2OqwBi" id="2iHTHhfbrVr" role="37wK5m">
                  <node concept="2OqwBi" id="2iHTHhfbrOh" role="2Oq$k0">
                    <node concept="2OqwBi" id="2iHTHhfbrxy" role="2Oq$k0">
                      <node concept="2OqwBi" id="2iHTHhfbqPD" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHhfbq0n" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfbnLy" resolve="w" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfbqPE" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSESzr" resolve="assignment" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbrxz" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCS$GUU" resolve="value" />
                        <node concept="2OqwBi" id="2iHTHhfbrx$" role="37wK5m">
                          <node concept="2OqwBi" id="2iHTHhfbrx_" role="2Oq$k0">
                            <node concept="1rXfSq" id="2iHTHhfbrxA" role="2Oq$k0">
                              <ref role="37wK5l" node="2iHTHhfbnF7" resolve="named" />
                              <node concept="1rXfSq" id="2iHTHhfbrxB" role="37wK5m">
                                <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
                                <node concept="37vLTw" id="2iHTHhfbrxC" role="37wK5m">
                                  <ref role="3cqZAo" node="2iHTHhfbnKA" resolve="system" />
                                </node>
                                <node concept="Xl_RD" id="2iHTHhfbrxD" role="37wK5m">
                                  <property role="Xl_RC" value="attributes" />
                                </node>
                              </node>
                              <node concept="Xl_RD" id="2iHTHhfbrxE" role="37wK5m">
                                <property role="Xl_RC" value="destination" />
                              </node>
                            </node>
                            <node concept="liA8E" id="2iHTHhfbrxF" role="2OqNvi">
                              <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                            </node>
                          </node>
                          <node concept="liA8E" id="2iHTHhfbrxG" role="2OqNvi">
                            <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbrOi" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCS$DFm" resolve="enumValue" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbrVs" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSoZO_" resolve="name" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnMk" role="37wK5m">
              <property role="Xl_RC" value="R01 destination=LOCAL" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnMl" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnMm" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfbp9N" role="37wK5m">
              <node concept="1rXfSq" id="2iHTHhfbnMo" role="2Oq$k0">
                <ref role="37wK5l" node="2iHTHhfbnJ7" resolve="matchedNames" />
                <node concept="37vLTw" id="2iHTHhfbnMp" role="37wK5m">
                  <ref role="3cqZAo" node="2iHTHhfbnLy" resolve="w" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfbp9O" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Set.equals(java.lang.Object)" resolve="equals" />
                <node concept="2ShNRf" id="2iHTHhfbq1H" role="37wK5m">
                  <node concept="1pGfFk" id="2iHTHhfbq2p" role="2ShVmc">
                    <property role="373rjd" value="true" />
                    <ref role="37wK5l" to="33ny:~LinkedHashSet.&lt;init&gt;(java.util.Collection)" resolve="LinkedHashSet" />
                    <node concept="2YIFZM" id="2iHTHhfbqR2" role="37wK5m">
                      <ref role="1Pybhc" to="33ny:~Arrays" resolve="Arrays" />
                      <ref role="37wK5l" to="33ny:~Arrays.asList(java.lang.Object...)" resolve="asList" />
                      <node concept="Xl_RD" id="2iHTHhfbqR3" role="37wK5m">
                        <property role="Xl_RC" value="R1" />
                      </node>
                      <node concept="Xl_RD" id="2iHTHhfbqR4" role="37wK5m">
                        <property role="Xl_RC" value="R2" />
                      </node>
                    </node>
                    <node concept="3uibUv" id="2iHTHhfbq2t" role="1pMfVU">
                      <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnMv" role="37wK5m">
              <property role="Xl_RC" value="R01 conflicting rules" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfbnMx" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnMw" role="3cpWs9">
            <property role="TrG5h" value="names" />
            <node concept="3uibUv" id="2iHTHhfbnMy" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~Set" resolve="Set" />
              <node concept="3uibUv" id="2iHTHhfbnMz" role="11_B2D">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
            <node concept="2ShNRf" id="2iHTHhfbp9U" role="33vP2m">
              <node concept="1pGfFk" id="2iHTHhfbp9Y" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~LinkedHashSet.&lt;init&gt;()" resolve="LinkedHashSet" />
                <node concept="3uibUv" id="2iHTHhfbp9Z" role="1pMfVU">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="2iHTHhfbnMA" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHhfbq2C" role="1DdaDG">
            <node concept="37vLTw" id="2iHTHhfbpa2" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHhfbnLy" resolve="w" />
            </node>
            <node concept="liA8E" id="2iHTHhfbq2D" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSESzC" resolve="destinationZoneIds" />
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfbnML" role="1Duv9x">
            <property role="TrG5h" value="id" />
            <node concept="3uibUv" id="2iHTHhfbnMN" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfbnMK" role="2LFqv$">
            <node concept="3clFbF" id="2iHTHhfbnMB" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfbq4J" role="3clFbG">
                <node concept="37vLTw" id="2iHTHhfbpa6" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnMw" resolve="names" />
                </node>
                <node concept="liA8E" id="2iHTHhfbq4K" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Set.add(java.lang.Object)" resolve="add" />
                  <node concept="1rXfSq" id="2iHTHhfbq4L" role="37wK5m">
                    <ref role="37wK5l" node="2iHTHhfbnEG" resolve="prop" />
                    <node concept="1rXfSq" id="2iHTHhfbq4M" role="37wK5m">
                      <ref role="37wK5l" node="2iHTHhfbnFz" resolve="byId" />
                      <node concept="1rXfSq" id="2iHTHhfbq4N" role="37wK5m">
                        <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
                        <node concept="37vLTw" id="2iHTHhfbq4O" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHhfbnKA" resolve="system" />
                        </node>
                        <node concept="Xl_RD" id="2iHTHhfbq4P" role="37wK5m">
                          <property role="Xl_RC" value="zones" />
                        </node>
                      </node>
                      <node concept="37vLTw" id="2iHTHhfbq4Q" role="37wK5m">
                        <ref role="3cqZAo" node="2iHTHhfbnML" resolve="id" />
                      </node>
                    </node>
                    <node concept="Xl_RD" id="2iHTHhfbq4R" role="37wK5m">
                      <property role="Xl_RC" value="name" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnMP" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnMQ" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfbnMR" role="37wK5m">
              <node concept="3clFbC" id="2iHTHhfbnMS" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfbqTC" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfbq5a" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbpa_" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnLy" resolve="w" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbq5b" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESzC" resolve="destinationZoneIds" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbqTD" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfbnMV" role="3uHU7w">
                  <property role="3cmrfH" value="2" />
                </node>
              </node>
              <node concept="2OqwBi" id="2iHTHhfbq7h" role="3uHU7w">
                <node concept="37vLTw" id="2iHTHhfbpaD" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnMw" resolve="names" />
                </node>
                <node concept="liA8E" id="2iHTHhfbq7i" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Set.equals(java.lang.Object)" resolve="equals" />
                  <node concept="1rXfSq" id="2iHTHhfbq7j" role="37wK5m">
                    <ref role="37wK5l" node="2iHTHhfbnJv" resolve="targetNames" />
                    <node concept="37vLTw" id="2iHTHhfbq7k" role="37wK5m">
                      <ref role="3cqZAo" node="2iHTHhfbnKA" resolve="system" />
                    </node>
                    <node concept="37vLTw" id="2iHTHhfbq7l" role="37wK5m">
                      <ref role="3cqZAo" node="2iHTHhfbnLy" resolve="w" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnN0" role="37wK5m">
              <property role="Xl_RC" value="R01 conflicting destinations match AST" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfbnN1" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfbnN2" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfbnN3" role="jymVt">
      <property role="TrG5h" value="verifyR02" />
      <node concept="37vLTG" id="2iHTHhfbnN4" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfbnN5" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfbnN6" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfbnN8" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnN7" role="3cpWs9">
            <property role="TrG5h" value="s" />
            <node concept="3uibUv" id="2iHTHhfbnN9" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
            </node>
            <node concept="2YIFZM" id="2iHTHhfbpaO" role="33vP2m">
              <ref role="1Pybhc" to="m2vl:GujVCSrw0k" resolve="SortingSystemMpsAdapter" />
              <ref role="37wK5l" to="m2vl:GujVCSrw1a" resolve="adapt" />
              <node concept="37vLTw" id="2iHTHhfbpaP" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfbnN4" resolve="system" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfbnNd" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnNc" role="3cpWs9">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfbnNe" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
            </node>
            <node concept="1rXfSq" id="2iHTHhfbnNf" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnIi" resolve="analyze" />
              <node concept="37vLTw" id="2iHTHhfbnNg" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfbnN7" resolve="s" />
              </node>
              <node concept="2OqwBi" id="2iHTHhfbq7w" role="37wK5m">
                <node concept="37vLTw" id="2iHTHhfbpaS" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnN7" resolve="s" />
                </node>
                <node concept="liA8E" id="2iHTHhfbq7x" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnNi" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnNj" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnFY" resolve="identities" />
            <node concept="37vLTw" id="2iHTHhfbnNk" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfbnN4" resolve="system" />
            </node>
            <node concept="37vLTw" id="2iHTHhfbnNl" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfbnN7" resolve="s" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnNm" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnNn" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfbnNo" role="37wK5m">
              <node concept="3clFbC" id="2iHTHhfbnNp" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfbqUO" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfbq7O" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbpb4" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnNc" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbq7P" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbqUP" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfbnNs" role="3uHU7w">
                  <property role="3cmrfH" value="120" />
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfbnNt" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfbqW0" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfbq88" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbpbg" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnNc" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbq89" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbqW1" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfbnNw" role="3uHU7w">
                  <property role="3cmrfH" value="120" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnNx" role="37wK5m">
              <property role="Xl_RC" value="R02 universe and exploration" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnNy" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnNz" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfbnN$" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfbnN_" role="3uHU7B">
                <node concept="3clFbC" id="2iHTHhfbnNA" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfbqXc" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfbq8s" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfbpbs" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfbnNc" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfbq8t" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbqXd" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfbnND" role="3uHU7w">
                    <property role="3cmrfH" value="110" />
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfbnNE" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfbqYo" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfbq8K" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfbpbC" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfbnNc" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfbq8L" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbqYp" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfbnNH" role="3uHU7w">
                    <property role="3cmrfH" value="10" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfbnNI" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfbqZ$" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfbq94" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbpbO" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnNc" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbq95" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbqZ_" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfbnNL" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnNM" role="37wK5m">
              <property role="Xl_RC" value="R02 partition counts" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnNN" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnNO" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfbq9g" role="37wK5m">
              <node concept="37vLTw" id="2iHTHhfbpbS" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfbnNc" resolve="r" />
              </node>
              <node concept="liA8E" id="2iHTHhfbq9h" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESEd" resolve="isComplete" />
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnNQ" role="37wK5m">
              <property role="Xl_RC" value="R02 complete" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnNR" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnNS" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnIw" resolve="invariants" />
            <node concept="37vLTw" id="2iHTHhfbnNT" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfbnNc" resolve="r" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnNU" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnNV" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnK1" resolve="properties" />
            <node concept="37vLTw" id="2iHTHhfbnNW" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfbnNc" resolve="r" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfbpbW" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESv_" resolve="REFUTED" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfbpbZ" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfbpc2" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESv_" resolve="REFUTED" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfbnO1" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfbnO0" role="3cpWs9">
            <property role="TrG5h" value="w" />
            <node concept="3uibUv" id="2iHTHhfbnO2" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSESyE" resolve="SortingReasoner.Witness" />
            </node>
            <node concept="2OqwBi" id="2iHTHhfbr33" role="33vP2m">
              <node concept="2OqwBi" id="2iHTHhfbq9$" role="2Oq$k0">
                <node concept="37vLTw" id="2iHTHhfbpcd" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfbnNc" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfbq9_" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESFP" resolve="uncoveredWitnesses" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfbr34" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                <node concept="3cmrfG" id="2iHTHhfbr35" role="37wK5m">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnO6" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnO7" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="3clFbC" id="2iHTHhfbnO8" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbr_8" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfbr3x" role="2Oq$k0">
                  <node concept="2OqwBi" id="2iHTHhfbqa0" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbpcx" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnO0" resolve="w" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbqa1" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESzr" resolve="assignment" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbr3y" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCS$GUU" resolve="value" />
                    <node concept="2OqwBi" id="2iHTHhfbr3z" role="37wK5m">
                      <node concept="2OqwBi" id="2iHTHhfbr3$" role="2Oq$k0">
                        <node concept="1rXfSq" id="2iHTHhfbr3_" role="2Oq$k0">
                          <ref role="37wK5l" node="2iHTHhfbnF7" resolve="named" />
                          <node concept="1rXfSq" id="2iHTHhfbr3A" role="37wK5m">
                            <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
                            <node concept="37vLTw" id="2iHTHhfbr3B" role="37wK5m">
                              <ref role="3cqZAo" node="2iHTHhfbnN4" resolve="system" />
                            </node>
                            <node concept="Xl_RD" id="2iHTHhfbr3C" role="37wK5m">
                              <property role="Xl_RC" value="attributes" />
                            </node>
                          </node>
                          <node concept="Xl_RD" id="2iHTHhfbr3D" role="37wK5m">
                            <property role="Xl_RC" value="weight" />
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfbr3E" role="2OqNvi">
                          <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbr3F" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="2iHTHhfbr_9" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCS$DF4" resolve="integerValue" />
                </node>
              </node>
              <node concept="1adDum" id="2iHTHhfbnOj" role="3uHU7w">
                <property role="1adDun" value="21L" />
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnOk" role="37wK5m">
              <property role="Xl_RC" value="R02 first uncovered weight=21" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnOl" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnOm" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="3fqX7Q" id="2iHTHhfbnOn" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbrC_" role="3fr31v">
                <node concept="2OqwBi" id="2iHTHhfbr4f" role="2Oq$k0">
                  <node concept="2OqwBi" id="2iHTHhfbqc9" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfbpex" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfbnO0" resolve="w" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfbqca" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESzr" resolve="assignment" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbr4g" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCS$GUU" resolve="value" />
                    <node concept="2OqwBi" id="2iHTHhfbr4h" role="37wK5m">
                      <node concept="2OqwBi" id="2iHTHhfbr4i" role="2Oq$k0">
                        <node concept="1rXfSq" id="2iHTHhfbr4j" role="2Oq$k0">
                          <ref role="37wK5l" node="2iHTHhfbnF7" resolve="named" />
                          <node concept="1rXfSq" id="2iHTHhfbr4k" role="37wK5m">
                            <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
                            <node concept="37vLTw" id="2iHTHhfbr4l" role="37wK5m">
                              <ref role="3cqZAo" node="2iHTHhfbnN4" resolve="system" />
                            </node>
                            <node concept="Xl_RD" id="2iHTHhfbr4m" role="37wK5m">
                              <property role="Xl_RC" value="attributes" />
                            </node>
                          </node>
                          <node concept="Xl_RD" id="2iHTHhfbr4n" role="37wK5m">
                            <property role="Xl_RC" value="fragile" />
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfbr4o" role="2OqNvi">
                          <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbr4p" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="2iHTHhfbrCA" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCS$DFd" resolve="booleanValue" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnOy" role="37wK5m">
              <property role="Xl_RC" value="R02 first uncovered fragile=false" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnOz" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnO$" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfbpgt" role="37wK5m">
              <node concept="Xl_RD" id="2iHTHhfbnOA" role="2Oq$k0">
                <property role="Xl_RC" value="INTERNATIONAL" />
              </node>
              <node concept="liA8E" id="2iHTHhfbpgu" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                <node concept="2OqwBi" id="2iHTHhfbrZ0" role="37wK5m">
                  <node concept="2OqwBi" id="2iHTHhfbrRQ" role="2Oq$k0">
                    <node concept="2OqwBi" id="2iHTHhfbrEK" role="2Oq$k0">
                      <node concept="2OqwBi" id="2iHTHhfbr54" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHhfbqei" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfbnO0" resolve="w" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfbr55" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSESzr" resolve="assignment" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfbrEL" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCS$GUU" resolve="value" />
                        <node concept="2OqwBi" id="2iHTHhfbrEM" role="37wK5m">
                          <node concept="2OqwBi" id="2iHTHhfbrEN" role="2Oq$k0">
                            <node concept="1rXfSq" id="2iHTHhfbrEO" role="2Oq$k0">
                              <ref role="37wK5l" node="2iHTHhfbnF7" resolve="named" />
                              <node concept="1rXfSq" id="2iHTHhfbrEP" role="37wK5m">
                                <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
                                <node concept="37vLTw" id="2iHTHhfbrEQ" role="37wK5m">
                                  <ref role="3cqZAo" node="2iHTHhfbnN4" resolve="system" />
                                </node>
                                <node concept="Xl_RD" id="2iHTHhfbrER" role="37wK5m">
                                  <property role="Xl_RC" value="attributes" />
                                </node>
                              </node>
                              <node concept="Xl_RD" id="2iHTHhfbrES" role="37wK5m">
                                <property role="Xl_RC" value="destination" />
                              </node>
                            </node>
                            <node concept="liA8E" id="2iHTHhfbrET" role="2OqNvi">
                              <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                            </node>
                          </node>
                          <node concept="liA8E" id="2iHTHhfbrEU" role="2OqNvi">
                            <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfbrRR" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCS$DFm" resolve="enumValue" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfbrZ1" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSoZO_" resolve="name" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnOM" role="37wK5m">
              <property role="Xl_RC" value="R02 first uncovered destination=INTERNATIONAL" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfbnON" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfbnOO" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfbnOP" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfbr8X" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfbqfU" role="2Oq$k0">
                  <node concept="37vLTw" id="2iHTHhfbpgW" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfbnO0" resolve="w" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfbqfV" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESzx" resolve="matchedRules" />
                  </node>
                </node>
                <node concept="liA8E" id="2iHTHhfbr8Y" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~List.isEmpty()" resolve="isEmpty" />
                </node>
              </node>
              <node concept="2OqwBi" id="2iHTHhfbrby" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfbqge" role="2Oq$k0">
                  <node concept="37vLTw" id="2iHTHhfbph8" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfbnO0" resolve="w" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfbqgf" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESzC" resolve="destinationZoneIds" />
                  </node>
                </node>
                <node concept="liA8E" id="2iHTHhfbrbz" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~List.isEmpty()" resolve="isEmpty" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfbnOU" role="37wK5m">
              <property role="Xl_RC" value="R02 uncovered witness has no matches or destination" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfbnOV" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfbnOW" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfclGn" role="jymVt">
      <property role="TrG5h" value="verifyDistributionCenter" />
      <node concept="37vLTG" id="2iHTHhfclGo" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfclGp" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfclGq" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfclGs" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfclGr" role="3cpWs9">
            <property role="TrG5h" value="s" />
            <node concept="3uibUv" id="2iHTHhfclGt" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
            </node>
            <node concept="2YIFZM" id="2iHTHhfcm0u" role="33vP2m">
              <ref role="1Pybhc" to="m2vl:GujVCSrw0k" resolve="SortingSystemMpsAdapter" />
              <ref role="37wK5l" to="m2vl:GujVCSrw1a" resolve="adapt" />
              <node concept="37vLTw" id="2iHTHhfcm0v" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfclGo" resolve="system" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfclGx" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfclGw" role="3cpWs9">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfclGy" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
            </node>
            <node concept="1rXfSq" id="2iHTHhfclGz" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnIi" resolve="analyze" />
              <node concept="37vLTw" id="2iHTHhfclG$" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfclGr" resolve="s" />
              </node>
              <node concept="2OqwBi" id="2iHTHhfcmgp" role="37wK5m">
                <node concept="37vLTw" id="2iHTHhfcm0y" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfclGr" resolve="s" />
                </node>
                <node concept="liA8E" id="2iHTHhfcmgq" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclGA" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclGB" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnFY" resolve="identities" />
            <node concept="37vLTw" id="2iHTHhfclGC" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclGo" resolve="system" />
            </node>
            <node concept="37vLTw" id="2iHTHhfclGD" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclGr" resolve="s" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclGE" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclGF" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnIw" resolve="invariants" />
            <node concept="37vLTw" id="2iHTHhfclGG" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclGw" resolve="r" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclGH" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclGI" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfclGJ" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfclGK" role="3uHU7B">
                <node concept="1Wc70l" id="2iHTHhfclGL" role="3uHU7B">
                  <node concept="3clFbC" id="2iHTHhfclGM" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfcmyv" role="3uHU7B">
                      <node concept="2OqwBi" id="2iHTHhfcmgH" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHhfcm0I" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfclGw" resolve="r" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfcmgI" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmyw" role="2OqNvi">
                        <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                      </node>
                    </node>
                    <node concept="3cmrfG" id="2iHTHhfclGP" role="3uHU7w">
                      <property role="3cmrfH" value="120" />
                    </node>
                  </node>
                  <node concept="3clFbC" id="2iHTHhfclGQ" role="3uHU7w">
                    <node concept="2OqwBi" id="2iHTHhfcmzv" role="3uHU7B">
                      <node concept="2OqwBi" id="2iHTHhfcmh1" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHhfcm0U" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfclGw" resolve="r" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfcmh2" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmzw" role="2OqNvi">
                        <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                      </node>
                    </node>
                    <node concept="3cmrfG" id="2iHTHhfclGT" role="3uHU7w">
                      <property role="3cmrfH" value="120" />
                    </node>
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfclGU" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfcm$v" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfcmhl" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfcm16" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfclGw" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmhm" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfcm$w" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfclGX" role="3uHU7w">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfclGY" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfcm_v" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfcmhD" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfcm1i" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfclGw" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmhE" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfcm_w" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfclH1" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfclH2" role="37wK5m">
              <property role="Xl_RC" value="DistributionCenter counts" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclH3" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclH4" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnK1" resolve="properties" />
            <node concept="37vLTw" id="2iHTHhfclH5" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclGw" resolve="r" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfcm1m" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfcm1p" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfcm1s" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="2iHTHhfclH9" role="3cqZAp">
          <node concept="2ShNRf" id="2iHTHhfclI9" role="1DdaDG">
            <node concept="3g6Rrh" id="2iHTHhfclI8" role="2ShVmc">
              <node concept="Xl_RD" id="2iHTHhfclI4" role="3g7hyw">
                <property role="Xl_RC" value="Standard" />
              </node>
              <node concept="Xl_RD" id="2iHTHhfclI5" role="3g7hyw">
                <property role="Xl_RC" value="Heavy" />
              </node>
              <node concept="Xl_RD" id="2iHTHhfclI6" role="3g7hyw">
                <property role="Xl_RC" value="Express" />
              </node>
              <node concept="Xl_RD" id="2iHTHhfclI7" role="3g7hyw">
                <property role="Xl_RC" value="Special" />
              </node>
              <node concept="3uibUv" id="2iHTHhfclI3" role="3g7fb8">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfclI0" role="1Duv9x">
            <property role="TrG5h" value="zoneName" />
            <node concept="3uibUv" id="2iHTHhfclI2" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfclHb" role="2LFqv$">
            <node concept="3cpWs8" id="2iHTHhfclHd" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHhfclHc" role="3cpWs9">
                <property role="TrG5h" value="expected" />
                <node concept="3cpWsb" id="2iHTHhfclHe" role="1tU5fm" />
                <node concept="3K4zz7" id="2iHTHhfclHu" role="33vP2m">
                  <node concept="2OqwBi" id="2iHTHhfcm1F" role="3K4Cdx">
                    <node concept="Xl_RD" id="2iHTHhfclHg" role="2Oq$k0">
                      <property role="Xl_RC" value="Standard" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfcm1G" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                      <node concept="37vLTw" id="2iHTHhfcm1H" role="37wK5m">
                        <ref role="3cqZAo" node="2iHTHhfclI0" resolve="zoneName" />
                      </node>
                    </node>
                  </node>
                  <node concept="1adDum" id="2iHTHhfclHi" role="3K4E3e">
                    <property role="1adDun" value="10L" />
                  </node>
                  <node concept="3K4zz7" id="2iHTHhfclHt" role="3K4GZi">
                    <node concept="2OqwBi" id="2iHTHhfcm1W" role="3K4Cdx">
                      <node concept="Xl_RD" id="2iHTHhfclHk" role="2Oq$k0">
                        <property role="Xl_RC" value="Heavy" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfcm1X" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                        <node concept="37vLTw" id="2iHTHhfcm1Y" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHhfclI0" resolve="zoneName" />
                        </node>
                      </node>
                    </node>
                    <node concept="1adDum" id="2iHTHhfclHm" role="3K4E3e">
                      <property role="1adDun" value="20L" />
                    </node>
                    <node concept="3K4zz7" id="2iHTHhfclHs" role="3K4GZi">
                      <node concept="2OqwBi" id="2iHTHhfcm2d" role="3K4Cdx">
                        <node concept="Xl_RD" id="2iHTHhfclHo" role="2Oq$k0">
                          <property role="Xl_RC" value="Express" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfcm2e" role="2OqNvi">
                          <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                          <node concept="37vLTw" id="2iHTHhfcm2f" role="37wK5m">
                            <ref role="3cqZAo" node="2iHTHhfclI0" resolve="zoneName" />
                          </node>
                        </node>
                      </node>
                      <node concept="1adDum" id="2iHTHhfclHq" role="3K4E3e">
                        <property role="1adDun" value="30L" />
                      </node>
                      <node concept="1adDum" id="2iHTHhfclHr" role="3K4GZi">
                        <property role="1adDun" value="60L" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="2iHTHhfclHw" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHhfclHv" role="3cpWs9">
                <property role="TrG5h" value="zoneId" />
                <node concept="3uibUv" id="2iHTHhfclHx" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
                <node concept="10Nm6u" id="2iHTHhfclHy" role="33vP2m" />
              </node>
            </node>
            <node concept="1DcWWT" id="2iHTHhfclHz" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfcmhP" role="1DdaDG">
                <node concept="37vLTw" id="2iHTHhfcm2i" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfclGr" resolve="s" />
                </node>
                <node concept="liA8E" id="2iHTHhfcmhQ" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqK" resolve="zones" />
                </node>
              </node>
              <node concept="3cpWsn" id="2iHTHhfclHH" role="1Duv9x">
                <property role="TrG5h" value="z" />
                <node concept="3uibUv" id="2iHTHhfclHJ" role="1tU5fm">
                  <ref role="3uigEE" to="qdam:GujVCSpn4d" resolve="ZoneSpec" />
                </node>
              </node>
              <node concept="3clFbS" id="2iHTHhfclHG" role="2LFqv$">
                <node concept="3clFbJ" id="2iHTHhfclH$" role="3cqZAp">
                  <node concept="2OqwBi" id="2iHTHhfcmi4" role="3clFbw">
                    <node concept="37vLTw" id="2iHTHhfcm2m" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfclI0" resolve="zoneName" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmi5" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                      <node concept="2OqwBi" id="2iHTHhfcnaf" role="37wK5m">
                        <node concept="37vLTw" id="2iHTHhfcm_z" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfclHH" resolve="z" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfcnag" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpn5c" resolve="name" />
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbS" id="2iHTHhfclHF" role="3clFbx">
                    <node concept="3clFbF" id="2iHTHhfclHB" role="3cqZAp">
                      <node concept="37vLTI" id="2iHTHhfclHC" role="3clFbG">
                        <node concept="37vLTw" id="2iHTHhfclHD" role="37vLTJ">
                          <ref role="3cqZAo" node="2iHTHhfclHv" resolve="zoneId" />
                        </node>
                        <node concept="2OqwBi" id="2iHTHhfcmig" role="37vLTx">
                          <node concept="37vLTw" id="2iHTHhfcm2r" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHhfclHH" resolve="z" />
                          </node>
                          <node concept="liA8E" id="2iHTHhfcmih" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSpn56" resolve="id" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHhfclHL" role="3cqZAp">
              <node concept="1rXfSq" id="2iHTHhfclHM" role="3clFbG">
                <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
                <node concept="1Wc70l" id="2iHTHhfclHN" role="37wK5m">
                  <node concept="3y3z36" id="2iHTHhfclHO" role="3uHU7B">
                    <node concept="37vLTw" id="2iHTHhfclHP" role="3uHU7B">
                      <ref role="3cqZAo" node="2iHTHhfclHv" resolve="zoneId" />
                    </node>
                    <node concept="10Nm6u" id="2iHTHhfclHQ" role="3uHU7w" />
                  </node>
                  <node concept="3clFbC" id="2iHTHhfclHR" role="3uHU7w">
                    <node concept="2OqwBi" id="2iHTHhfcnc4" role="3uHU7B">
                      <node concept="2OqwBi" id="2iHTHhfcmEv" role="2Oq$k0">
                        <node concept="2OqwBi" id="2iHTHhfcmiG" role="2Oq$k0">
                          <node concept="37vLTw" id="2iHTHhfcm2J" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHhfclGw" resolve="r" />
                          </node>
                          <node concept="liA8E" id="2iHTHhfcmiH" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESF7" resolve="zoneExclusiveCounts" />
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfcmEw" role="2OqNvi">
                          <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                          <node concept="37vLTw" id="2iHTHhfcmEx" role="37wK5m">
                            <ref role="3cqZAo" node="2iHTHhfclHv" resolve="zoneId" />
                          </node>
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfcnc5" role="2OqNvi">
                        <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                      </node>
                    </node>
                    <node concept="37vLTw" id="2iHTHhfclHW" role="3uHU7w">
                      <ref role="3cqZAo" node="2iHTHhfclHc" resolve="expected" />
                    </node>
                  </node>
                </node>
                <node concept="3cpWs3" id="2iHTHhfclHX" role="37wK5m">
                  <node concept="Xl_RD" id="2iHTHhfclHY" role="3uHU7B">
                    <property role="Xl_RC" value="DistributionCenter exclusive " />
                  </node>
                  <node concept="37vLTw" id="2iHTHhfclHZ" role="3uHU7w">
                    <ref role="3cqZAo" node="2iHTHhfclI0" resolve="zoneName" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfclIa" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfclIb" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfclIc" role="jymVt">
      <property role="TrG5h" value="verifyTestSystem" />
      <node concept="37vLTG" id="2iHTHhfclId" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfclIe" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfclIf" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfclIh" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfclIg" role="3cpWs9">
            <property role="TrG5h" value="s" />
            <node concept="3uibUv" id="2iHTHhfclIi" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
            </node>
            <node concept="2YIFZM" id="2iHTHhfcm2N" role="33vP2m">
              <ref role="1Pybhc" to="m2vl:GujVCSrw0k" resolve="SortingSystemMpsAdapter" />
              <ref role="37wK5l" to="m2vl:GujVCSrw1a" resolve="adapt" />
              <node concept="37vLTw" id="2iHTHhfcm2O" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfclId" resolve="system" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfclIm" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfclIl" role="3cpWs9">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfclIn" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
            </node>
            <node concept="1rXfSq" id="2iHTHhfclIo" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnIi" resolve="analyze" />
              <node concept="37vLTw" id="2iHTHhfclIp" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfclIg" resolve="s" />
              </node>
              <node concept="2OqwBi" id="2iHTHhfcmiS" role="37wK5m">
                <node concept="37vLTw" id="2iHTHhfcm2R" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfclIg" resolve="s" />
                </node>
                <node concept="liA8E" id="2iHTHhfcmiT" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclIr" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclIs" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnFY" resolve="identities" />
            <node concept="37vLTw" id="2iHTHhfclIt" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclId" resolve="system" />
            </node>
            <node concept="37vLTw" id="2iHTHhfclIu" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclIg" resolve="s" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclIv" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclIw" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnIw" resolve="invariants" />
            <node concept="37vLTw" id="2iHTHhfclIx" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclIl" resolve="r" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclIy" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclIz" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfclI$" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfclI_" role="3uHU7B">
                <node concept="1Wc70l" id="2iHTHhfclIA" role="3uHU7B">
                  <node concept="3clFbC" id="2iHTHhfclIB" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfcmFw" role="3uHU7B">
                      <node concept="2OqwBi" id="2iHTHhfcmjc" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHhfcm33" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfclIl" resolve="r" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfcmjd" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmFx" role="2OqNvi">
                        <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                      </node>
                    </node>
                    <node concept="3cmrfG" id="2iHTHhfclIE" role="3uHU7w">
                      <property role="3cmrfH" value="2" />
                    </node>
                  </node>
                  <node concept="3clFbC" id="2iHTHhfclIF" role="3uHU7w">
                    <node concept="2OqwBi" id="2iHTHhfcmGw" role="3uHU7B">
                      <node concept="2OqwBi" id="2iHTHhfcmjw" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHhfcm3f" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfclIl" resolve="r" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfcmjx" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmGx" role="2OqNvi">
                        <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                      </node>
                    </node>
                    <node concept="3cmrfG" id="2iHTHhfclII" role="3uHU7w">
                      <property role="3cmrfH" value="1" />
                    </node>
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfclIJ" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfcmHw" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfcmjO" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfcm3r" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfclIl" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmjP" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmHx" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfclIM" role="3uHU7w">
                    <property role="3cmrfH" value="1" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfclIN" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfcmIw" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfcmk8" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfcm3B" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfclIl" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmk9" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfcmIx" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfclIQ" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfclIR" role="37wK5m">
              <property role="Xl_RC" value="TestSystem counts" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclIS" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclIT" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnK1" resolve="properties" />
            <node concept="37vLTw" id="2iHTHhfclIU" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclIl" resolve="r" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfcm3F" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfcm3I" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESv_" resolve="REFUTED" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfcm3L" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESv_" resolve="REFUTED" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfclIZ" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfclIY" role="3cpWs9">
            <property role="TrG5h" value="w" />
            <node concept="3uibUv" id="2iHTHhfclJ0" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSESyE" resolve="SortingReasoner.Witness" />
            </node>
            <node concept="2OqwBi" id="2iHTHhfcmLN" role="33vP2m">
              <node concept="2OqwBi" id="2iHTHhfcmks" role="2Oq$k0">
                <node concept="37vLTw" id="2iHTHhfcm3W" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfclIl" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfcmkt" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESFW" resolve="conflictWitnesses" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfcmLO" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                <node concept="3cmrfG" id="2iHTHhfcmLP" role="37wK5m">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclJ4" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclJ5" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfcnfl" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfcmMh" role="2Oq$k0">
                <node concept="2OqwBi" id="2iHTHhfcmkS" role="2Oq$k0">
                  <node concept="37vLTw" id="2iHTHhfcm4g" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfclIY" resolve="w" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfcmkT" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESzr" resolve="assignment" />
                  </node>
                </node>
                <node concept="liA8E" id="2iHTHhfcmMi" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCS$GUU" resolve="value" />
                  <node concept="2OqwBi" id="2iHTHhfcmMj" role="37wK5m">
                    <node concept="2OqwBi" id="2iHTHhfcmMk" role="2Oq$k0">
                      <node concept="1rXfSq" id="2iHTHhfcmMl" role="2Oq$k0">
                        <ref role="37wK5l" node="2iHTHhfbnF7" resolve="named" />
                        <node concept="1rXfSq" id="2iHTHhfcmMm" role="37wK5m">
                          <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
                          <node concept="37vLTw" id="2iHTHhfcmMn" role="37wK5m">
                            <ref role="3cqZAo" node="2iHTHhfclId" resolve="system" />
                          </node>
                          <node concept="Xl_RD" id="2iHTHhfcmMo" role="37wK5m">
                            <property role="Xl_RC" value="attributes" />
                          </node>
                        </node>
                        <node concept="Xl_RD" id="2iHTHhfcmMp" role="37wK5m">
                          <property role="Xl_RC" value="fragile" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmMq" role="2OqNvi">
                        <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmMr" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfcnfm" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCS$DFd" resolve="booleanValue" />
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfclJg" role="37wK5m">
              <property role="Xl_RC" value="TestSystem fragile=true witness" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclJh" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclJi" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfcm7W" role="37wK5m">
              <node concept="1rXfSq" id="2iHTHhfclJk" role="2Oq$k0">
                <ref role="37wK5l" node="2iHTHhfbnJ7" resolve="matchedNames" />
                <node concept="37vLTw" id="2iHTHhfclJl" role="37wK5m">
                  <ref role="3cqZAo" node="2iHTHhfclIY" resolve="w" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfcm7X" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Set.equals(java.lang.Object)" resolve="equals" />
                <node concept="2ShNRf" id="2iHTHhfcmmf" role="37wK5m">
                  <node concept="1pGfFk" id="2iHTHhfcmmV" role="2ShVmc">
                    <property role="373rjd" value="true" />
                    <ref role="37wK5l" to="33ny:~LinkedHashSet.&lt;init&gt;(java.util.Collection)" resolve="LinkedHashSet" />
                    <node concept="2YIFZM" id="2iHTHhfcmMu" role="37wK5m">
                      <ref role="1Pybhc" to="33ny:~Arrays" resolve="Arrays" />
                      <ref role="37wK5l" to="33ny:~Arrays.asList(java.lang.Object...)" resolve="asList" />
                      <node concept="Xl_RD" id="2iHTHhfcmMv" role="37wK5m">
                        <property role="Xl_RC" value="R1" />
                      </node>
                      <node concept="Xl_RD" id="2iHTHhfcmMw" role="37wK5m">
                        <property role="Xl_RC" value="R2" />
                      </node>
                    </node>
                    <node concept="3uibUv" id="2iHTHhfcmmZ" role="1pMfVU">
                      <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfclJr" role="37wK5m">
              <property role="Xl_RC" value="TestSystem witness R1 and R2" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfclJt" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfclJs" role="3cpWs9">
            <property role="TrG5h" value="names" />
            <node concept="3uibUv" id="2iHTHhfclJu" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~Set" resolve="Set" />
              <node concept="3uibUv" id="2iHTHhfclJv" role="11_B2D">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
            <node concept="2ShNRf" id="2iHTHhfcm83" role="33vP2m">
              <node concept="1pGfFk" id="2iHTHhfcm87" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~LinkedHashSet.&lt;init&gt;()" resolve="LinkedHashSet" />
                <node concept="3uibUv" id="2iHTHhfcm88" role="1pMfVU">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="2iHTHhfclJy" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHhfcmna" role="1DdaDG">
            <node concept="37vLTw" id="2iHTHhfcm8b" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHhfclIY" resolve="w" />
            </node>
            <node concept="liA8E" id="2iHTHhfcmnb" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSESzC" resolve="destinationZoneIds" />
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfclJH" role="1Duv9x">
            <property role="TrG5h" value="id" />
            <node concept="3uibUv" id="2iHTHhfclJJ" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfclJG" role="2LFqv$">
            <node concept="3clFbF" id="2iHTHhfclJz" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfcmph" role="3clFbG">
                <node concept="37vLTw" id="2iHTHhfcm8f" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfclJs" resolve="names" />
                </node>
                <node concept="liA8E" id="2iHTHhfcmpi" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Set.add(java.lang.Object)" resolve="add" />
                  <node concept="1rXfSq" id="2iHTHhfcmpj" role="37wK5m">
                    <ref role="37wK5l" node="2iHTHhfbnEG" resolve="prop" />
                    <node concept="1rXfSq" id="2iHTHhfcmpk" role="37wK5m">
                      <ref role="37wK5l" node="2iHTHhfbnFz" resolve="byId" />
                      <node concept="1rXfSq" id="2iHTHhfcmpl" role="37wK5m">
                        <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
                        <node concept="37vLTw" id="2iHTHhfcmpm" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHhfclId" resolve="system" />
                        </node>
                        <node concept="Xl_RD" id="2iHTHhfcmpn" role="37wK5m">
                          <property role="Xl_RC" value="zones" />
                        </node>
                      </node>
                      <node concept="37vLTw" id="2iHTHhfcmpo" role="37wK5m">
                        <ref role="3cqZAo" node="2iHTHhfclJH" resolve="id" />
                      </node>
                    </node>
                    <node concept="Xl_RD" id="2iHTHhfcmpp" role="37wK5m">
                      <property role="Xl_RC" value="name" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclJL" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclJM" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfcmrv" role="37wK5m">
              <node concept="37vLTw" id="2iHTHhfcm8q" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfclJs" resolve="names" />
              </node>
              <node concept="liA8E" id="2iHTHhfcmrw" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Set.equals(java.lang.Object)" resolve="equals" />
                <node concept="2ShNRf" id="2iHTHhfcmMx" role="37wK5m">
                  <node concept="1pGfFk" id="2iHTHhfcmNd" role="2ShVmc">
                    <property role="373rjd" value="true" />
                    <ref role="37wK5l" to="33ny:~LinkedHashSet.&lt;init&gt;(java.util.Collection)" resolve="LinkedHashSet" />
                    <node concept="2YIFZM" id="2iHTHhfcnfp" role="37wK5m">
                      <ref role="1Pybhc" to="33ny:~Arrays" resolve="Arrays" />
                      <ref role="37wK5l" to="33ny:~Arrays.asList(java.lang.Object...)" resolve="asList" />
                      <node concept="Xl_RD" id="2iHTHhfcnfq" role="37wK5m">
                        <property role="Xl_RC" value="Special" />
                      </node>
                      <node concept="Xl_RD" id="2iHTHhfcnfr" role="37wK5m">
                        <property role="Xl_RC" value="Standard" />
                      </node>
                    </node>
                    <node concept="3uibUv" id="2iHTHhfcmNh" role="1pMfVU">
                      <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfclJT" role="37wK5m">
              <property role="Xl_RC" value="TestSystem witness targets Special and Standard" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclJU" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclJV" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfcmaY" role="37wK5m">
              <node concept="1rXfSq" id="2iHTHhfclJX" role="2Oq$k0">
                <ref role="37wK5l" node="2iHTHhfbnJv" resolve="targetNames" />
                <node concept="37vLTw" id="2iHTHhfclJY" role="37wK5m">
                  <ref role="3cqZAo" node="2iHTHhfclId" resolve="system" />
                </node>
                <node concept="37vLTw" id="2iHTHhfclJZ" role="37wK5m">
                  <ref role="3cqZAo" node="2iHTHhfclIY" resolve="w" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfcmaZ" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Set.equals(java.lang.Object)" resolve="equals" />
                <node concept="37vLTw" id="2iHTHhfcmb0" role="37wK5m">
                  <ref role="3cqZAo" node="2iHTHhfclJs" resolve="names" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfclK1" role="37wK5m">
              <property role="Xl_RC" value="TestSystem witness destinations correspond to AST targets" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfclK2" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfclK3" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfclK4" role="jymVt">
      <property role="TrG5h" value="verifyAttributeDemo" />
      <node concept="37vLTG" id="2iHTHhfclK5" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfclK6" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfclK7" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfclK9" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfclK8" role="3cpWs9">
            <property role="TrG5h" value="s" />
            <node concept="3uibUv" id="2iHTHhfclKa" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
            </node>
            <node concept="2YIFZM" id="2iHTHhfcmb3" role="33vP2m">
              <ref role="1Pybhc" to="m2vl:GujVCSrw0k" resolve="SortingSystemMpsAdapter" />
              <ref role="37wK5l" to="m2vl:GujVCSrw1a" resolve="adapt" />
              <node concept="37vLTw" id="2iHTHhfcmb4" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfclK5" resolve="system" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfclKe" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfclKd" role="3cpWs9">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfclKf" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
            </node>
            <node concept="1rXfSq" id="2iHTHhfclKg" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnIi" resolve="analyze" />
              <node concept="37vLTw" id="2iHTHhfclKh" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfclK8" resolve="s" />
              </node>
              <node concept="2OqwBi" id="2iHTHhfcmrK" role="37wK5m">
                <node concept="37vLTw" id="2iHTHhfcmb7" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfclK8" resolve="s" />
                </node>
                <node concept="liA8E" id="2iHTHhfcmrL" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclKj" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclKk" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnFY" resolve="identities" />
            <node concept="37vLTw" id="2iHTHhfclKl" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclK5" resolve="system" />
            </node>
            <node concept="37vLTw" id="2iHTHhfclKm" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclK8" resolve="s" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclKn" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclKo" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnIw" resolve="invariants" />
            <node concept="37vLTw" id="2iHTHhfclKp" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclKd" resolve="r" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclKq" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclKr" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfclKs" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfclKt" role="3uHU7B">
                <node concept="3clFbC" id="2iHTHhfclKu" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfcmOg" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfcms4" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfcmbj" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfclKd" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfcms5" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmOh" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfclKx" role="3uHU7w">
                    <property role="3cmrfH" value="360" />
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfclKy" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfcmPg" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfcmso" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfcmbv" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfclKd" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmsp" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmPh" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfclK_" role="3uHU7w">
                    <property role="3cmrfH" value="360" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfclKA" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfcmQg" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfcmsG" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfcmbF" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfclKd" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmsH" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfcmQh" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfclKD" role="3uHU7w">
                  <property role="3cmrfH" value="360" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfclKE" role="37wK5m">
              <property role="Xl_RC" value="AttributeDemo uncovered universe" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclKF" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclKG" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfclKH" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfclKI" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfcmT0" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfcmt0" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfcmbR" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfclK8" resolve="s" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmt1" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpVqR" resolve="rules" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfcmT1" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~List.isEmpty()" resolve="isEmpty" />
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfclKL" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfcmU0" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfcmtk" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfcmc3" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfclKd" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmtl" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmU1" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfclKO" role="3uHU7w">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfclKP" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfcmV0" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfcmtC" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfcmcf" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfclKd" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmtD" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfcmV1" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfclKS" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfclKT" role="37wK5m">
              <property role="Xl_RC" value="AttributeDemo has no rules, unique or conflict results" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclKU" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclKV" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnK1" resolve="properties" />
            <node concept="37vLTw" id="2iHTHhfclKW" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclKd" resolve="r" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfcmcj" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESv_" resolve="REFUTED" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfcmcm" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfcmcp" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESv_" resolve="REFUTED" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfclL0" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfclL1" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfclL2" role="jymVt">
      <property role="TrG5h" value="verifyExpressionDemo" />
      <node concept="37vLTG" id="2iHTHhfclL3" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfclL4" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfclL5" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfclL7" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfclL6" role="3cpWs9">
            <property role="TrG5h" value="s" />
            <node concept="3uibUv" id="2iHTHhfclL8" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
            </node>
            <node concept="2YIFZM" id="2iHTHhfcmcs" role="33vP2m">
              <ref role="1Pybhc" to="m2vl:GujVCSrw0k" resolve="SortingSystemMpsAdapter" />
              <ref role="37wK5l" to="m2vl:GujVCSrw1a" resolve="adapt" />
              <node concept="37vLTw" id="2iHTHhfcmct" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfclL3" resolve="system" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfclLc" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfclLb" role="3cpWs9">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfclLd" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
            </node>
            <node concept="1rXfSq" id="2iHTHhfclLe" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnIi" resolve="analyze" />
              <node concept="37vLTw" id="2iHTHhfclLf" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfclL6" resolve="s" />
              </node>
              <node concept="2OqwBi" id="2iHTHhfcmtO" role="37wK5m">
                <node concept="37vLTw" id="2iHTHhfcmcw" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfclL6" resolve="s" />
                </node>
                <node concept="liA8E" id="2iHTHhfcmtP" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclLh" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclLi" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnFY" resolve="identities" />
            <node concept="37vLTw" id="2iHTHhfclLj" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclL3" resolve="system" />
            </node>
            <node concept="37vLTw" id="2iHTHhfclLk" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclL6" resolve="s" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclLl" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclLm" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnIw" resolve="invariants" />
            <node concept="37vLTw" id="2iHTHhfclLn" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclLb" resolve="r" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclLo" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclLp" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfclLq" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfclLr" role="3uHU7B">
                <node concept="1Wc70l" id="2iHTHhfclLs" role="3uHU7B">
                  <node concept="1Wc70l" id="2iHTHhfclLt" role="3uHU7B">
                    <node concept="3clFbC" id="2iHTHhfclLu" role="3uHU7B">
                      <node concept="2OqwBi" id="2iHTHhfcmW0" role="3uHU7B">
                        <node concept="2OqwBi" id="2iHTHhfcmu8" role="2Oq$k0">
                          <node concept="37vLTw" id="2iHTHhfcmcG" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHhfclLb" resolve="r" />
                          </node>
                          <node concept="liA8E" id="2iHTHhfcmu9" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfcmW1" role="2OqNvi">
                          <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                        </node>
                      </node>
                      <node concept="3cmrfG" id="2iHTHhfclLx" role="3uHU7w">
                        <property role="3cmrfH" value="360" />
                      </node>
                    </node>
                    <node concept="3clFbC" id="2iHTHhfclLy" role="3uHU7w">
                      <node concept="2OqwBi" id="2iHTHhfcmX0" role="3uHU7B">
                        <node concept="2OqwBi" id="2iHTHhfcmus" role="2Oq$k0">
                          <node concept="37vLTw" id="2iHTHhfcmcS" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHhfclLb" resolve="r" />
                          </node>
                          <node concept="liA8E" id="2iHTHhfcmut" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfcmX1" role="2OqNvi">
                          <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                        </node>
                      </node>
                      <node concept="3cmrfG" id="2iHTHhfclL_" role="3uHU7w">
                        <property role="3cmrfH" value="360" />
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbC" id="2iHTHhfclLA" role="3uHU7w">
                    <node concept="2OqwBi" id="2iHTHhfcmY0" role="3uHU7B">
                      <node concept="2OqwBi" id="2iHTHhfcmuK" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHhfcmd4" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfclLb" resolve="r" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfcmuL" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmY1" role="2OqNvi">
                        <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                      </node>
                    </node>
                    <node concept="3cmrfG" id="2iHTHhfclLD" role="3uHU7w">
                      <property role="3cmrfH" value="64" />
                    </node>
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfclLE" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfcmZ0" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfcmv4" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfcmdg" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfclLb" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmv5" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmZ1" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfclLH" role="3uHU7w">
                    <property role="3cmrfH" value="296" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfclLI" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfcn00" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfcmvo" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfcmds" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfclLb" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmvp" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfcn01" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfclLL" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfclLM" role="37wK5m">
              <property role="Xl_RC" value="ExpressionDemo counts" />
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="2iHTHhfclLN" role="3cqZAp">
          <node concept="2ShNRf" id="2iHTHhfclMN" role="1DdaDG">
            <node concept="3g6Rrh" id="2iHTHhfclMM" role="2ShVmc">
              <node concept="Xl_RD" id="2iHTHhfclMI" role="3g7hyw">
                <property role="Xl_RC" value="R1" />
              </node>
              <node concept="Xl_RD" id="2iHTHhfclMJ" role="3g7hyw">
                <property role="Xl_RC" value="R2" />
              </node>
              <node concept="Xl_RD" id="2iHTHhfclMK" role="3g7hyw">
                <property role="Xl_RC" value="R3" />
              </node>
              <node concept="Xl_RD" id="2iHTHhfclML" role="3g7hyw">
                <property role="Xl_RC" value="R4" />
              </node>
              <node concept="3uibUv" id="2iHTHhfclMH" role="3g7fb8">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfclME" role="1Duv9x">
            <property role="TrG5h" value="ruleName" />
            <node concept="3uibUv" id="2iHTHhfclMG" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfclLP" role="2LFqv$">
            <node concept="3cpWs8" id="2iHTHhfclLR" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHhfclLQ" role="3cpWs9">
                <property role="TrG5h" value="expected" />
                <node concept="3cpWsb" id="2iHTHhfclLS" role="1tU5fm" />
                <node concept="3K4zz7" id="2iHTHhfclM8" role="33vP2m">
                  <node concept="2OqwBi" id="2iHTHhfcmdG" role="3K4Cdx">
                    <node concept="Xl_RD" id="2iHTHhfclLU" role="2Oq$k0">
                      <property role="Xl_RC" value="R1" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmdH" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                      <node concept="37vLTw" id="2iHTHhfcmdI" role="37wK5m">
                        <ref role="3cqZAo" node="2iHTHhfclME" resolve="ruleName" />
                      </node>
                    </node>
                  </node>
                  <node concept="1adDum" id="2iHTHhfclLW" role="3K4E3e">
                    <property role="1adDun" value="60L" />
                  </node>
                  <node concept="3K4zz7" id="2iHTHhfclM7" role="3K4GZi">
                    <node concept="2OqwBi" id="2iHTHhfcmdX" role="3K4Cdx">
                      <node concept="Xl_RD" id="2iHTHhfclLY" role="2Oq$k0">
                        <property role="Xl_RC" value="R2" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmdY" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                        <node concept="37vLTw" id="2iHTHhfcmdZ" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHhfclME" resolve="ruleName" />
                        </node>
                      </node>
                    </node>
                    <node concept="1adDum" id="2iHTHhfclM0" role="3K4E3e">
                      <property role="1adDun" value="120L" />
                    </node>
                    <node concept="3K4zz7" id="2iHTHhfclM6" role="3K4GZi">
                      <node concept="2OqwBi" id="2iHTHhfcmee" role="3K4Cdx">
                        <node concept="Xl_RD" id="2iHTHhfclM2" role="2Oq$k0">
                          <property role="Xl_RC" value="R3" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfcmef" role="2OqNvi">
                          <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                          <node concept="37vLTw" id="2iHTHhfcmeg" role="37wK5m">
                            <ref role="3cqZAo" node="2iHTHhfclME" resolve="ruleName" />
                          </node>
                        </node>
                      </node>
                      <node concept="1adDum" id="2iHTHhfclM4" role="3K4E3e">
                        <property role="1adDun" value="348L" />
                      </node>
                      <node concept="1adDum" id="2iHTHhfclM5" role="3K4GZi">
                        <property role="1adDun" value="244L" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="2iHTHhfclMa" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHhfclM9" role="3cpWs9">
                <property role="TrG5h" value="spec" />
                <node concept="3uibUv" id="2iHTHhfclMb" role="1tU5fm">
                  <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
                </node>
                <node concept="10Nm6u" id="2iHTHhfclMc" role="33vP2m" />
              </node>
            </node>
            <node concept="1DcWWT" id="2iHTHhfclMd" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfcmv$" role="1DdaDG">
                <node concept="37vLTw" id="2iHTHhfcmej" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfclL6" resolve="s" />
                </node>
                <node concept="liA8E" id="2iHTHhfcmv_" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqR" resolve="rules" />
                </node>
              </node>
              <node concept="3cpWsn" id="2iHTHhfclMn" role="1Duv9x">
                <property role="TrG5h" value="candidate" />
                <node concept="3uibUv" id="2iHTHhfclMp" role="1tU5fm">
                  <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
                </node>
              </node>
              <node concept="3clFbS" id="2iHTHhfclMm" role="2LFqv$">
                <node concept="3clFbJ" id="2iHTHhfclMe" role="3cqZAp">
                  <node concept="2OqwBi" id="2iHTHhfcmvN" role="3clFbw">
                    <node concept="37vLTw" id="2iHTHhfcmen" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfclME" resolve="ruleName" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmvO" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                      <node concept="2OqwBi" id="2iHTHhfcnf_" role="37wK5m">
                        <node concept="37vLTw" id="2iHTHhfcn04" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfclMn" resolve="candidate" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfcnfA" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpTrI" resolve="name" />
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbS" id="2iHTHhfclMl" role="3clFbx">
                    <node concept="3clFbF" id="2iHTHhfclMh" role="3cqZAp">
                      <node concept="37vLTI" id="2iHTHhfclMi" role="3clFbG">
                        <node concept="37vLTw" id="2iHTHhfclMj" role="37vLTJ">
                          <ref role="3cqZAo" node="2iHTHhfclM9" resolve="spec" />
                        </node>
                        <node concept="37vLTw" id="2iHTHhfclMk" role="37vLTx">
                          <ref role="3cqZAo" node="2iHTHhfclMn" resolve="candidate" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHhfclMr" role="3cqZAp">
              <node concept="1rXfSq" id="2iHTHhfclMs" role="3clFbG">
                <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
                <node concept="1Wc70l" id="2iHTHhfclMt" role="37wK5m">
                  <node concept="3y3z36" id="2iHTHhfclMu" role="3uHU7B">
                    <node concept="37vLTw" id="2iHTHhfclMv" role="3uHU7B">
                      <ref role="3cqZAo" node="2iHTHhfclM9" resolve="spec" />
                    </node>
                    <node concept="10Nm6u" id="2iHTHhfclMw" role="3uHU7w" />
                  </node>
                  <node concept="3clFbC" id="2iHTHhfclMx" role="3uHU7w">
                    <node concept="2OqwBi" id="2iHTHhfcnhz" role="3uHU7B">
                      <node concept="2OqwBi" id="2iHTHhfcn50" role="2Oq$k0">
                        <node concept="2OqwBi" id="2iHTHhfcmwg" role="2Oq$k0">
                          <node concept="37vLTw" id="2iHTHhfcmeG" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHhfclLb" resolve="r" />
                          </node>
                          <node concept="liA8E" id="2iHTHhfcmwh" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESEO" resolve="ruleMatchCounts" />
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfcn51" role="2OqNvi">
                          <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                          <node concept="2OqwBi" id="2iHTHhfcn52" role="37wK5m">
                            <node concept="37vLTw" id="2iHTHhfcn53" role="2Oq$k0">
                              <ref role="3cqZAo" node="2iHTHhfclM9" resolve="spec" />
                            </node>
                            <node concept="liA8E" id="2iHTHhfcn54" role="2OqNvi">
                              <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfcnh$" role="2OqNvi">
                        <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                      </node>
                    </node>
                    <node concept="37vLTw" id="2iHTHhfclMA" role="3uHU7w">
                      <ref role="3cqZAo" node="2iHTHhfclLQ" resolve="expected" />
                    </node>
                  </node>
                </node>
                <node concept="3cpWs3" id="2iHTHhfclMB" role="37wK5m">
                  <node concept="Xl_RD" id="2iHTHhfclMC" role="3uHU7B">
                    <property role="Xl_RC" value="ExpressionDemo activation " />
                  </node>
                  <node concept="37vLTw" id="2iHTHhfclMD" role="3uHU7w">
                    <ref role="3cqZAo" node="2iHTHhfclME" resolve="ruleName" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="2iHTHhfclMO" role="3cqZAp">
          <node concept="2ShNRf" id="2iHTHhfclNN" role="1DdaDG">
            <node concept="3g6Rrh" id="2iHTHhfclNM" role="2ShVmc">
              <node concept="Xl_RD" id="2iHTHhfclNI" role="3g7hyw">
                <property role="Xl_RC" value="Standard" />
              </node>
              <node concept="Xl_RD" id="2iHTHhfclNJ" role="3g7hyw">
                <property role="Xl_RC" value="Heavy" />
              </node>
              <node concept="Xl_RD" id="2iHTHhfclNK" role="3g7hyw">
                <property role="Xl_RC" value="Express" />
              </node>
              <node concept="Xl_RD" id="2iHTHhfclNL" role="3g7hyw">
                <property role="Xl_RC" value="Special" />
              </node>
              <node concept="3uibUv" id="2iHTHhfclNH" role="3g7fb8">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfclNE" role="1Duv9x">
            <property role="TrG5h" value="zoneName" />
            <node concept="3uibUv" id="2iHTHhfclNG" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfclMQ" role="2LFqv$">
            <node concept="3cpWs8" id="2iHTHhfclMS" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHhfclMR" role="3cpWs9">
                <property role="TrG5h" value="expected" />
                <node concept="3cpWsb" id="2iHTHhfclMT" role="1tU5fm" />
                <node concept="3K4zz7" id="2iHTHhfclN8" role="33vP2m">
                  <node concept="22lmx$" id="2iHTHhfclMU" role="3K4Cdx">
                    <node concept="2OqwBi" id="2iHTHhfcmf0" role="3uHU7B">
                      <node concept="Xl_RD" id="2iHTHhfclMW" role="2Oq$k0">
                        <property role="Xl_RC" value="Standard" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmf1" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                        <node concept="37vLTw" id="2iHTHhfcmf2" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHhfclNE" resolve="zoneName" />
                        </node>
                      </node>
                    </node>
                    <node concept="2OqwBi" id="2iHTHhfcmfh" role="3uHU7w">
                      <node concept="Xl_RD" id="2iHTHhfclMZ" role="2Oq$k0">
                        <property role="Xl_RC" value="Heavy" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmfi" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                        <node concept="37vLTw" id="2iHTHhfcmfj" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHhfclNE" resolve="zoneName" />
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="1adDum" id="2iHTHhfclN1" role="3K4E3e">
                    <property role="1adDun" value="0L" />
                  </node>
                  <node concept="3K4zz7" id="2iHTHhfclN7" role="3K4GZi">
                    <node concept="2OqwBi" id="2iHTHhfcmfy" role="3K4Cdx">
                      <node concept="Xl_RD" id="2iHTHhfclN3" role="2Oq$k0">
                        <property role="Xl_RC" value="Express" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfcmfz" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                        <node concept="37vLTw" id="2iHTHhfcmf$" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHhfclNE" resolve="zoneName" />
                        </node>
                      </node>
                    </node>
                    <node concept="1adDum" id="2iHTHhfclN5" role="3K4E3e">
                      <property role="1adDun" value="58L" />
                    </node>
                    <node concept="1adDum" id="2iHTHhfclN6" role="3K4GZi">
                      <property role="1adDun" value="6L" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="2iHTHhfclNa" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHhfclN9" role="3cpWs9">
                <property role="TrG5h" value="zoneId" />
                <node concept="3uibUv" id="2iHTHhfclNb" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
                <node concept="10Nm6u" id="2iHTHhfclNc" role="33vP2m" />
              </node>
            </node>
            <node concept="1DcWWT" id="2iHTHhfclNd" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfcmwC" role="1DdaDG">
                <node concept="37vLTw" id="2iHTHhfcmfB" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfclL6" resolve="s" />
                </node>
                <node concept="liA8E" id="2iHTHhfcmwD" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqK" resolve="zones" />
                </node>
              </node>
              <node concept="3cpWsn" id="2iHTHhfclNn" role="1Duv9x">
                <property role="TrG5h" value="z" />
                <node concept="3uibUv" id="2iHTHhfclNp" role="1tU5fm">
                  <ref role="3uigEE" to="qdam:GujVCSpn4d" resolve="ZoneSpec" />
                </node>
              </node>
              <node concept="3clFbS" id="2iHTHhfclNm" role="2LFqv$">
                <node concept="3clFbJ" id="2iHTHhfclNe" role="3cqZAp">
                  <node concept="2OqwBi" id="2iHTHhfcmwR" role="3clFbw">
                    <node concept="37vLTw" id="2iHTHhfcmfF" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfclNE" resolve="zoneName" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfcmwS" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                      <node concept="2OqwBi" id="2iHTHhfcnhI" role="37wK5m">
                        <node concept="37vLTw" id="2iHTHhfcn57" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfclNn" resolve="z" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfcnhJ" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpn5c" resolve="name" />
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbS" id="2iHTHhfclNl" role="3clFbx">
                    <node concept="3clFbF" id="2iHTHhfclNh" role="3cqZAp">
                      <node concept="37vLTI" id="2iHTHhfclNi" role="3clFbG">
                        <node concept="37vLTw" id="2iHTHhfclNj" role="37vLTJ">
                          <ref role="3cqZAo" node="2iHTHhfclN9" resolve="zoneId" />
                        </node>
                        <node concept="2OqwBi" id="2iHTHhfcmx3" role="37vLTx">
                          <node concept="37vLTw" id="2iHTHhfcmfK" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHhfclNn" resolve="z" />
                          </node>
                          <node concept="liA8E" id="2iHTHhfcmx4" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSpn56" resolve="id" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHhfclNr" role="3cqZAp">
              <node concept="1rXfSq" id="2iHTHhfclNs" role="3clFbG">
                <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
                <node concept="1Wc70l" id="2iHTHhfclNt" role="37wK5m">
                  <node concept="3y3z36" id="2iHTHhfclNu" role="3uHU7B">
                    <node concept="37vLTw" id="2iHTHhfclNv" role="3uHU7B">
                      <ref role="3cqZAo" node="2iHTHhfclN9" resolve="zoneId" />
                    </node>
                    <node concept="10Nm6u" id="2iHTHhfclNw" role="3uHU7w" />
                  </node>
                  <node concept="3clFbC" id="2iHTHhfclNx" role="3uHU7w">
                    <node concept="2OqwBi" id="2iHTHhfcnjz" role="3uHU7B">
                      <node concept="2OqwBi" id="2iHTHhfcna3" role="2Oq$k0">
                        <node concept="2OqwBi" id="2iHTHhfcmxv" role="2Oq$k0">
                          <node concept="37vLTw" id="2iHTHhfcmg4" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHhfclLb" resolve="r" />
                          </node>
                          <node concept="liA8E" id="2iHTHhfcmxw" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESF7" resolve="zoneExclusiveCounts" />
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfcna4" role="2OqNvi">
                          <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                          <node concept="37vLTw" id="2iHTHhfcna5" role="37wK5m">
                            <ref role="3cqZAo" node="2iHTHhfclN9" resolve="zoneId" />
                          </node>
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfcnj$" role="2OqNvi">
                        <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                      </node>
                    </node>
                    <node concept="37vLTw" id="2iHTHhfclNA" role="3uHU7w">
                      <ref role="3cqZAo" node="2iHTHhfclMR" resolve="expected" />
                    </node>
                  </node>
                </node>
                <node concept="3cpWs3" id="2iHTHhfclNB" role="37wK5m">
                  <node concept="Xl_RD" id="2iHTHhfclNC" role="3uHU7B">
                    <property role="Xl_RC" value="ExpressionDemo exclusive " />
                  </node>
                  <node concept="37vLTw" id="2iHTHhfclND" role="3uHU7w">
                    <ref role="3cqZAo" node="2iHTHhfclNE" resolve="zoneName" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfclNO" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfclNP" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnK1" resolve="properties" />
            <node concept="37vLTw" id="2iHTHhfclNQ" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfclLb" resolve="r" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfcmg8" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfcmgb" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESv_" resolve="REFUTED" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfcmge" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESv_" resolve="REFUTED" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfclNU" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfclNV" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfdvQV" role="jymVt">
      <property role="TrG5h" value="verifyPartialZero" />
      <node concept="37vLTG" id="2iHTHhfdvQW" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfdvQX" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfdvQY" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfdvR0" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfdvQZ" role="3cpWs9">
            <property role="TrG5h" value="s" />
            <node concept="3uibUv" id="2iHTHhfdvR1" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
            </node>
            <node concept="2YIFZM" id="2iHTHhfdvXO" role="33vP2m">
              <ref role="1Pybhc" to="m2vl:GujVCSrw0k" resolve="SortingSystemMpsAdapter" />
              <ref role="37wK5l" to="m2vl:GujVCSrw1a" resolve="adapt" />
              <node concept="37vLTw" id="2iHTHhfdvXP" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfdvQW" resolve="system" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfdvR5" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfdvR4" role="3cpWs9">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfdvR6" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
            </node>
            <node concept="1rXfSq" id="2iHTHhfdvR7" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnIi" resolve="analyze" />
              <node concept="37vLTw" id="2iHTHhfdvR8" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfdvQZ" resolve="s" />
              </node>
              <node concept="2OqwBi" id="2iHTHhfdw7i" role="37wK5m">
                <node concept="2OqwBi" id="2iHTHhfdw1H" role="2Oq$k0">
                  <node concept="37vLTw" id="2iHTHhfdvY0" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfdvQZ" resolve="s" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfdw1I" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                  </node>
                </node>
                <node concept="liA8E" id="2iHTHhfdw7j" role="2OqNvi">
                  <ref role="37wK5l" to="xlxw:~BigInteger.subtract(java.math.BigInteger)" resolve="subtract" />
                  <node concept="2OqwBi" id="2iHTHhfdw7k" role="37wK5m">
                    <node concept="37vLTw" id="2iHTHhfdw7l" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfdvQZ" resolve="s" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfdw7m" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvRc" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvRd" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnFY" resolve="identities" />
            <node concept="37vLTw" id="2iHTHhfdvRe" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfdvQW" resolve="system" />
            </node>
            <node concept="37vLTw" id="2iHTHhfdvRf" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfdvQZ" resolve="s" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvRg" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvRh" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnIw" resolve="invariants" />
            <node concept="37vLTw" id="2iHTHhfdvRi" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfdvR4" resolve="r" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvRj" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvRk" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfdvRl" role="37wK5m">
              <node concept="3clFbC" id="2iHTHhfdvRm" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfdw8c" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfdw2d" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfdvYg" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfdvR4" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfdw2e" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfdw8d" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfdvRp" role="3uHU7w">
                  <property role="3cmrfH" value="120" />
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfdvRq" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfdw93" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfdw2x" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfdvYs" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfdvR4" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfdw2y" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfdw94" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfdvRt" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfdvRu" role="37wK5m">
              <property role="Xl_RC" value="partial zero universe and explored" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvRv" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvRw" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfdvRx" role="37wK5m">
              <node concept="3fqX7Q" id="2iHTHhfdvRy" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfdw2H" role="3fr31v">
                  <node concept="37vLTw" id="2iHTHhfdvYw" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfdvR4" resolve="r" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfdw2I" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESEd" resolve="isComplete" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfdvR$" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfdw2T" role="3uHU7B">
                  <node concept="37vLTw" id="2iHTHhfdvY$" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfdvR4" resolve="r" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfdw2U" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESEl" resolve="completionReason" />
                  </node>
                </node>
                <node concept="Rm8GO" id="2iHTHhfdvYC" role="3uHU7w">
                  <ref role="1Px2BO" to="qdam:GujVCSESvC" resolve="SortingReasoner.CompletionReason" />
                  <ref role="Rm8GQ" to="qdam:GujVCSESvH" resolve="ASSIGNMENT_BUDGET" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfdvRB" role="37wK5m">
              <property role="Xl_RC" value="partial zero completion" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvRC" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvRD" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfdvRE" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfdvRF" role="3uHU7B">
                <node concept="3clFbC" id="2iHTHhfdvRG" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfdw9U" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfdw3d" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfdvYN" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfdvR4" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfdw3e" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfdw9V" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfdvRJ" role="3uHU7w">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfdvRK" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfdwaL" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfdw3x" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfdvYZ" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfdvR4" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfdw3y" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfdwaM" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfdvRN" role="3uHU7w">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfdvRO" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfdwbC" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfdw3P" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfdvZb" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfdvR4" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfdw3Q" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfdwbD" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfdvRR" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfdvRS" role="37wK5m">
              <property role="Xl_RC" value="partial zero counts" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvRT" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvRU" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnK1" resolve="properties" />
            <node concept="37vLTw" id="2iHTHhfdvRV" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfdvR4" resolve="r" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfdvZf" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvB" resolve="UNKNOWN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfdvZi" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvB" resolve="UNKNOWN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfdvZl" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvB" resolve="UNKNOWN" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfdvRZ" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfdvS0" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfdvS1" role="jymVt">
      <property role="TrG5h" value="verifyPartialTen" />
      <node concept="37vLTG" id="2iHTHhfdvS2" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfdvS3" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfdvS4" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfdvS6" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfdvS5" role="3cpWs9">
            <property role="TrG5h" value="s" />
            <node concept="3uibUv" id="2iHTHhfdvS7" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
            </node>
            <node concept="2YIFZM" id="2iHTHhfdvZo" role="33vP2m">
              <ref role="1Pybhc" to="m2vl:GujVCSrw0k" resolve="SortingSystemMpsAdapter" />
              <ref role="37wK5l" to="m2vl:GujVCSrw1a" resolve="adapt" />
              <node concept="37vLTw" id="2iHTHhfdvZp" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfdvS2" resolve="system" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfdvSb" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfdvSa" role="3cpWs9">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfdvSc" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
            </node>
            <node concept="1rXfSq" id="2iHTHhfdvSd" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnIi" resolve="analyze" />
              <node concept="37vLTw" id="2iHTHhfdvSe" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfdvS5" resolve="s" />
              </node>
              <node concept="2YIFZM" id="2iHTHhfdvZs" role="37wK5m">
                <ref role="1Pybhc" to="xlxw:~BigInteger" resolve="BigInteger" />
                <ref role="37wK5l" to="xlxw:~BigInteger.valueOf(long)" resolve="valueOf" />
                <node concept="3cmrfG" id="2iHTHhfdvZt" role="37wK5m">
                  <property role="3cmrfH" value="10" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvSh" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvSi" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnFY" resolve="identities" />
            <node concept="37vLTw" id="2iHTHhfdvSj" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfdvS2" resolve="system" />
            </node>
            <node concept="37vLTw" id="2iHTHhfdvSk" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfdvS5" resolve="s" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvSl" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvSm" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnIw" resolve="invariants" />
            <node concept="37vLTw" id="2iHTHhfdvSn" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfdvSa" resolve="r" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvSo" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvSp" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfdvSq" role="37wK5m">
              <node concept="3clFbC" id="2iHTHhfdvSr" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfdwcB" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfdw49" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfdvZC" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfdvSa" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfdw4a" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfdwcC" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfdvSu" role="3uHU7w">
                  <property role="3cmrfH" value="120" />
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfdvSv" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfdwdA" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfdw4t" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfdvZO" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfdvSa" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfdw4u" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfdwdB" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfdvSy" role="3uHU7w">
                  <property role="3cmrfH" value="10" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfdvSz" role="37wK5m">
              <property role="Xl_RC" value="partial ten universe and explored" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvS$" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvS_" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfdvSA" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfdvSB" role="3uHU7B">
                <node concept="3clFbC" id="2iHTHhfdvSC" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfdwe_" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfdw4L" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfdw00" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfdvSa" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfdw4M" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfdweA" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfdvSF" role="3uHU7w">
                    <property role="3cmrfH" value="10" />
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfdvSG" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfdwf$" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfdw55" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfdw0c" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfdvSa" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfdw56" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfdwf_" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfdvSJ" role="3uHU7w">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfdvSK" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfdwgz" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfdw5p" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfdw0o" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfdvSa" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfdw5q" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfdwg$" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfdvSN" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfdvSO" role="37wK5m">
              <property role="Xl_RC" value="partial ten counts" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvSP" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvSQ" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfdvSR" role="37wK5m">
              <node concept="3fqX7Q" id="2iHTHhfdvSS" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfdw5_" role="3fr31v">
                  <node concept="37vLTw" id="2iHTHhfdw0s" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfdvSa" resolve="r" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfdw5A" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESEd" resolve="isComplete" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfdvSU" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfdw5L" role="3uHU7B">
                  <node concept="37vLTw" id="2iHTHhfdw0w" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfdvSa" resolve="r" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfdw5M" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESEl" resolve="completionReason" />
                  </node>
                </node>
                <node concept="Rm8GO" id="2iHTHhfdw0$" role="3uHU7w">
                  <ref role="1Px2BO" to="qdam:GujVCSESvC" resolve="SortingReasoner.CompletionReason" />
                  <ref role="Rm8GQ" to="qdam:GujVCSESvH" resolve="ASSIGNMENT_BUDGET" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfdvSX" role="37wK5m">
              <property role="Xl_RC" value="partial ten completion" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvSY" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvSZ" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnK1" resolve="properties" />
            <node concept="37vLTw" id="2iHTHhfdvT0" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfdvSa" resolve="r" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfdw0B" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvB" resolve="UNKNOWN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfdw0E" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvB" resolve="UNKNOWN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfdw0H" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvB" resolve="UNKNOWN" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfdvT4" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfdvT5" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfdvT6" role="jymVt">
      <property role="TrG5h" value="verifyFullBudget" />
      <node concept="37vLTG" id="2iHTHhfdvT7" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfdvT8" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfdvT9" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfdvTb" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfdvTa" role="3cpWs9">
            <property role="TrG5h" value="s" />
            <node concept="3uibUv" id="2iHTHhfdvTc" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
            </node>
            <node concept="2YIFZM" id="2iHTHhfdw0K" role="33vP2m">
              <ref role="1Pybhc" to="m2vl:GujVCSrw0k" resolve="SortingSystemMpsAdapter" />
              <ref role="37wK5l" to="m2vl:GujVCSrw1a" resolve="adapt" />
              <node concept="37vLTw" id="2iHTHhfdw0L" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfdvT7" resolve="system" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfdvTg" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfdvTf" role="3cpWs9">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfdvTh" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
            </node>
            <node concept="1rXfSq" id="2iHTHhfdvTi" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnIi" resolve="analyze" />
              <node concept="37vLTw" id="2iHTHhfdvTj" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfdvTa" resolve="s" />
              </node>
              <node concept="2OqwBi" id="2iHTHhfdw5X" role="37wK5m">
                <node concept="37vLTw" id="2iHTHhfdw0O" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfdvTa" resolve="s" />
                </node>
                <node concept="liA8E" id="2iHTHhfdw5Y" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvTl" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvTm" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnFY" resolve="identities" />
            <node concept="37vLTw" id="2iHTHhfdvTn" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfdvT7" resolve="system" />
            </node>
            <node concept="37vLTw" id="2iHTHhfdvTo" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfdvTa" resolve="s" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvTp" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvTq" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnIw" resolve="invariants" />
            <node concept="37vLTw" id="2iHTHhfdvTr" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfdvTf" resolve="r" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvTs" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvTt" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfdvTu" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfdvTv" role="3uHU7B">
                <node concept="3clFbC" id="2iHTHhfdvTw" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfdwhz" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfdw6h" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfdw10" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfdvTf" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfdw6i" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfdwh$" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfdvTz" role="3uHU7w">
                    <property role="3cmrfH" value="120" />
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfdvT$" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfdwiz" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfdw6_" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfdw1c" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfdvTf" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfdw6A" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfdwi$" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfdvTB" role="3uHU7w">
                    <property role="3cmrfH" value="120" />
                  </node>
                </node>
              </node>
              <node concept="2OqwBi" id="2iHTHhfdw6L" role="3uHU7w">
                <node concept="37vLTw" id="2iHTHhfdw1g" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfdvTf" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfdw6M" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESEd" resolve="isComplete" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfdvTD" role="37wK5m">
              <property role="Xl_RC" value="budget equal to universe completes" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfdvTE" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfdvTF" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnK1" resolve="properties" />
            <node concept="37vLTw" id="2iHTHhfdvTG" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfdvTf" resolve="r" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfdw1k" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfdw1n" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfdw1q" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfdvTK" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfdvTL" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfeE16" role="jymVt">
      <property role="TrG5h" value="verifyEarlyConflict" />
      <node concept="37vLTG" id="2iHTHhfeE17" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfeE18" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfeE19" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfeE1b" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfeE1a" role="3cpWs9">
            <property role="TrG5h" value="s" />
            <node concept="3uibUv" id="2iHTHhfeE1c" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
            </node>
            <node concept="2YIFZM" id="2iHTHhfeEfa" role="33vP2m">
              <ref role="1Pybhc" to="m2vl:GujVCSrw0k" resolve="SortingSystemMpsAdapter" />
              <ref role="37wK5l" to="m2vl:GujVCSrw1a" resolve="adapt" />
              <node concept="37vLTw" id="2iHTHhfeEfb" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfeE17" resolve="system" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfeE1g" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfeE1f" role="3cpWs9">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfeE1h" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
            </node>
            <node concept="1rXfSq" id="2iHTHhfeE1i" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnIi" resolve="analyze" />
              <node concept="37vLTw" id="2iHTHhfeE1j" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfeE1a" resolve="s" />
              </node>
              <node concept="10M0yZ" id="2iHTHhfeEfe" role="37wK5m">
                <ref role="1PxDUh" to="xlxw:~BigInteger" resolve="BigInteger" />
                <ref role="3cqZAo" to="xlxw:~BigInteger.ONE" resolve="ONE" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE1l" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE1m" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnFY" resolve="identities" />
            <node concept="37vLTw" id="2iHTHhfeE1n" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfeE17" resolve="system" />
            </node>
            <node concept="37vLTw" id="2iHTHhfeE1o" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfeE1a" resolve="s" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE1p" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE1q" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnIw" resolve="invariants" />
            <node concept="37vLTw" id="2iHTHhfeE1r" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfeE1f" resolve="r" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE1s" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE1t" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfeE1u" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfeE1v" role="3uHU7B">
                <node concept="3clFbC" id="2iHTHhfeE1w" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfeEAp" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfeErh" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfeEfp" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfeE1a" resolve="s" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfeEri" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfeEAq" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfeE1z" role="3uHU7w">
                    <property role="3cmrfH" value="2" />
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfeE1$" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfeEBi" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfeEr_" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfeEf_" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfeE1f" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfeErA" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfeEBj" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfeE1B" role="3uHU7w">
                    <property role="3cmrfH" value="2" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfeE1C" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfeECb" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfeErT" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfeEfL" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfeE1f" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfeErU" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfeECc" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfeE1F" role="3uHU7w">
                  <property role="3cmrfH" value="1" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfeE1G" role="37wK5m">
              <property role="Xl_RC" value="early conflict universe and exploration" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE1H" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE1I" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfeE1J" role="37wK5m">
              <node concept="3fqX7Q" id="2iHTHhfeE1K" role="3uHU7B">
                <node concept="2OqwBi" id="2iHTHhfeEs5" role="3fr31v">
                  <node concept="37vLTw" id="2iHTHhfeEfP" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfeE1f" resolve="r" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfeEs6" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESEd" resolve="isComplete" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfeE1M" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfeEsh" role="3uHU7B">
                  <node concept="37vLTw" id="2iHTHhfeEfT" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfeE1f" resolve="r" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfeEsi" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESEl" resolve="completionReason" />
                  </node>
                </node>
                <node concept="Rm8GO" id="2iHTHhfeEfX" role="3uHU7w">
                  <ref role="1Px2BO" to="qdam:GujVCSESvC" resolve="SortingReasoner.CompletionReason" />
                  <ref role="Rm8GQ" to="qdam:GujVCSESvH" resolve="ASSIGNMENT_BUDGET" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfeE1P" role="37wK5m">
              <property role="Xl_RC" value="early conflict partial completion" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE1Q" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE1R" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfeE1S" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfeE1T" role="3uHU7B">
                <node concept="3clFbC" id="2iHTHhfeE1U" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfeED4" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfeEs_" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfeEg8" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfeE1f" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfeEsA" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfeED5" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfeE1X" role="3uHU7w">
                    <property role="3cmrfH" value="1" />
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfeE1Y" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfeEDX" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfeEsT" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfeEgk" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfeE1f" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfeEsU" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfeEDY" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfeE21" role="3uHU7w">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfeE22" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfeEEQ" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfeEtd" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfeEgw" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfeE1f" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfeEte" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfeEER" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfeE25" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfeE26" role="37wK5m">
              <property role="Xl_RC" value="early conflict counts" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE27" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE28" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnK1" resolve="properties" />
            <node concept="37vLTw" id="2iHTHhfeE29" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfeE1f" resolve="r" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfeEg$" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvB" resolve="UNKNOWN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfeEgB" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESv_" resolve="REFUTED" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfeEgE" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESv_" resolve="REFUTED" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfeE2e" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfeE2d" role="3cpWs9">
            <property role="TrG5h" value="w" />
            <node concept="3uibUv" id="2iHTHhfeE2f" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSESyE" resolve="SortingReasoner.Witness" />
            </node>
            <node concept="2OqwBi" id="2iHTHhfeEHZ" role="33vP2m">
              <node concept="2OqwBi" id="2iHTHhfeEtx" role="2Oq$k0">
                <node concept="37vLTw" id="2iHTHhfeEgP" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfeE1f" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfeEty" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESFW" resolve="conflictWitnesses" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfeEI0" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                <node concept="3cmrfG" id="2iHTHhfeEI1" role="37wK5m">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE2j" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE2k" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="3fqX7Q" id="2iHTHhfeE2l" role="37wK5m">
              <node concept="2OqwBi" id="2iHTHhfeFhw" role="3fr31v">
                <node concept="2OqwBi" id="2iHTHhfeEIt" role="2Oq$k0">
                  <node concept="2OqwBi" id="2iHTHhfeEtX" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfeEh9" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfeE2d" resolve="w" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfeEtY" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESzr" resolve="assignment" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfeEIu" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCS$GUU" resolve="value" />
                    <node concept="2OqwBi" id="2iHTHhfeEIv" role="37wK5m">
                      <node concept="2OqwBi" id="2iHTHhfeEIw" role="2Oq$k0">
                        <node concept="1rXfSq" id="2iHTHhfeEIx" role="2Oq$k0">
                          <ref role="37wK5l" node="2iHTHhfbnF7" resolve="named" />
                          <node concept="1rXfSq" id="2iHTHhfeEIy" role="37wK5m">
                            <ref role="37wK5l" node="2iHTHhfbnD$" resolve="children" />
                            <node concept="37vLTw" id="2iHTHhfeEIz" role="37wK5m">
                              <ref role="3cqZAo" node="2iHTHhfeE17" resolve="system" />
                            </node>
                            <node concept="Xl_RD" id="2iHTHhfeEI$" role="37wK5m">
                              <property role="Xl_RC" value="attributes" />
                            </node>
                          </node>
                          <node concept="Xl_RD" id="2iHTHhfeEI_" role="37wK5m">
                            <property role="Xl_RC" value="fragile" />
                          </node>
                        </node>
                        <node concept="liA8E" id="2iHTHhfeEIA" role="2OqNvi">
                          <ref role="37wK5l" to="mhbf:~SNode.getReference()" resolve="getReference" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfeEIB" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="2iHTHhfeFhx" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCS$DFd" resolve="booleanValue" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfeE2w" role="37wK5m">
              <property role="Xl_RC" value="early conflict first assignment fragile=false" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE2x" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE2y" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfeEkP" role="37wK5m">
              <node concept="1rXfSq" id="2iHTHhfeE2$" role="2Oq$k0">
                <ref role="37wK5l" node="2iHTHhfbnJ7" resolve="matchedNames" />
                <node concept="37vLTw" id="2iHTHhfeE2_" role="37wK5m">
                  <ref role="3cqZAo" node="2iHTHhfeE2d" resolve="w" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfeEkQ" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Set.equals(java.lang.Object)" resolve="equals" />
                <node concept="2ShNRf" id="2iHTHhfeEvk" role="37wK5m">
                  <node concept="1pGfFk" id="2iHTHhfeEw0" role="2ShVmc">
                    <property role="373rjd" value="true" />
                    <ref role="37wK5l" to="33ny:~LinkedHashSet.&lt;init&gt;(java.util.Collection)" resolve="LinkedHashSet" />
                    <node concept="2YIFZM" id="2iHTHhfeEIE" role="37wK5m">
                      <ref role="1Pybhc" to="33ny:~Arrays" resolve="Arrays" />
                      <ref role="37wK5l" to="33ny:~Arrays.asList(java.lang.Object...)" resolve="asList" />
                      <node concept="Xl_RD" id="2iHTHhfeEIF" role="37wK5m">
                        <property role="Xl_RC" value="R1" />
                      </node>
                      <node concept="Xl_RD" id="2iHTHhfeEIG" role="37wK5m">
                        <property role="Xl_RC" value="R2" />
                      </node>
                    </node>
                    <node concept="3uibUv" id="2iHTHhfeEw4" role="1pMfVU">
                      <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfeE2F" role="37wK5m">
              <property role="Xl_RC" value="early conflict matched R1 and R2" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE2G" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE2H" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfeEnp" role="37wK5m">
              <node concept="1rXfSq" id="2iHTHhfeE2J" role="2Oq$k0">
                <ref role="37wK5l" node="2iHTHhfbnJv" resolve="targetNames" />
                <node concept="37vLTw" id="2iHTHhfeE2K" role="37wK5m">
                  <ref role="3cqZAo" node="2iHTHhfeE17" resolve="system" />
                </node>
                <node concept="37vLTw" id="2iHTHhfeE2L" role="37wK5m">
                  <ref role="3cqZAo" node="2iHTHhfeE2d" resolve="w" />
                </node>
              </node>
              <node concept="liA8E" id="2iHTHhfeEnq" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~Set.equals(java.lang.Object)" resolve="equals" />
                <node concept="2ShNRf" id="2iHTHhfeEw5" role="37wK5m">
                  <node concept="1pGfFk" id="2iHTHhfeEwL" role="2ShVmc">
                    <property role="373rjd" value="true" />
                    <ref role="37wK5l" to="33ny:~LinkedHashSet.&lt;init&gt;(java.util.Collection)" resolve="LinkedHashSet" />
                    <node concept="2YIFZM" id="2iHTHhfeEIJ" role="37wK5m">
                      <ref role="1Pybhc" to="33ny:~Arrays" resolve="Arrays" />
                      <ref role="37wK5l" to="33ny:~Arrays.asList(java.lang.Object...)" resolve="asList" />
                      <node concept="Xl_RD" id="2iHTHhfeEIK" role="37wK5m">
                        <property role="Xl_RC" value="Special" />
                      </node>
                      <node concept="Xl_RD" id="2iHTHhfeEIL" role="37wK5m">
                        <property role="Xl_RC" value="Standard" />
                      </node>
                    </node>
                    <node concept="3uibUv" id="2iHTHhfeEwP" role="1pMfVU">
                      <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfeE2R" role="37wK5m">
              <property role="Xl_RC" value="early conflict witness destinations" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfeE2S" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfeE2T" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfeE2U" role="jymVt">
      <property role="TrG5h" value="verifySameDestination" />
      <node concept="37vLTG" id="2iHTHhfeE2V" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfeE2W" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfeE2X" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfeE2Z" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfeE2Y" role="3cpWs9">
            <property role="TrG5h" value="s" />
            <node concept="3uibUv" id="2iHTHhfeE30" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
            </node>
            <node concept="2YIFZM" id="2iHTHhfeEny" role="33vP2m">
              <ref role="1Pybhc" to="m2vl:GujVCSrw0k" resolve="SortingSystemMpsAdapter" />
              <ref role="37wK5l" to="m2vl:GujVCSrw1a" resolve="adapt" />
              <node concept="37vLTw" id="2iHTHhfeEnz" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfeE2V" resolve="system" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfeE34" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfeE33" role="3cpWs9">
            <property role="TrG5h" value="r" />
            <node concept="3uibUv" id="2iHTHhfeE35" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
            </node>
            <node concept="1rXfSq" id="2iHTHhfeE36" role="33vP2m">
              <ref role="37wK5l" node="2iHTHhfbnIi" resolve="analyze" />
              <node concept="37vLTw" id="2iHTHhfeE37" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfeE2Y" resolve="s" />
              </node>
              <node concept="2OqwBi" id="2iHTHhfeEx0" role="37wK5m">
                <node concept="37vLTw" id="2iHTHhfeEnA" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfeE2Y" resolve="s" />
                </node>
                <node concept="liA8E" id="2iHTHhfeEx1" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE39" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE3a" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnFY" resolve="identities" />
            <node concept="37vLTw" id="2iHTHhfeE3b" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfeE2V" resolve="system" />
            </node>
            <node concept="37vLTw" id="2iHTHhfeE3c" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfeE2Y" resolve="s" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE3d" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE3e" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnIw" resolve="invariants" />
            <node concept="37vLTw" id="2iHTHhfeE3f" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE3g" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE3h" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfeE3i" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfeE3j" role="3uHU7B">
                <node concept="3clFbC" id="2iHTHhfeE3k" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfeEJK" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfeExk" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfeEnM" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfeExl" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfeEJL" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfeE3n" role="3uHU7w">
                    <property role="3cmrfH" value="2" />
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfeE3o" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfeEKK" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfeExC" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfeEnY" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfeExD" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfeEKL" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfeE3r" role="3uHU7w">
                    <property role="3cmrfH" value="2" />
                  </node>
                </node>
              </node>
              <node concept="2OqwBi" id="2iHTHhfeExO" role="3uHU7w">
                <node concept="37vLTw" id="2iHTHhfeEo2" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHhfeExP" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESEd" resolve="isComplete" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfeE3t" role="37wK5m">
              <property role="Xl_RC" value="same-destination complete universe" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE3u" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE3v" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfeE3w" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfeE3x" role="3uHU7B">
                <node concept="3clFbC" id="2iHTHhfeE3y" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfeELK" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfeEy8" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfeEoe" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfeEy9" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfeELL" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfeE3_" role="3uHU7w">
                    <property role="3cmrfH" value="2" />
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfeE3A" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfeEMK" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfeEys" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfeEoq" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfeEyt" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfeEML" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfeE3D" role="3uHU7w">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfeE3E" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfeENK" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfeEyK" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHhfeEoA" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfeEyL" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfeENL" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfeE3H" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfeE3I" role="37wK5m">
              <property role="Xl_RC" value="same-destination classification by distinct destination" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE3J" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE3K" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnK1" resolve="properties" />
            <node concept="37vLTw" id="2iHTHhfeE3L" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfeEoE" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfeEoH" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
            <node concept="Rm8GO" id="2iHTHhfeEoK" role="37wK5m">
              <ref role="1Px2BO" to="qdam:GujVCSESvw" resolve="SortingReasoner.PropertyState" />
              <ref role="Rm8GQ" to="qdam:GujVCSESvz" resolve="PROVEN" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfeE3Q" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfeE3P" role="3cpWs9">
            <property role="TrG5h" value="first" />
            <node concept="3uibUv" id="2iHTHhfeE3R" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
            </node>
            <node concept="10Nm6u" id="2iHTHhfeE3S" role="33vP2m" />
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfeE3U" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfeE3T" role="3cpWs9">
            <property role="TrG5h" value="second" />
            <node concept="3uibUv" id="2iHTHhfeE3V" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
            </node>
            <node concept="10Nm6u" id="2iHTHhfeE3W" role="33vP2m" />
          </node>
        </node>
        <node concept="1DcWWT" id="2iHTHhfeE3X" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHhfeEyW" role="1DdaDG">
            <node concept="37vLTw" id="2iHTHhfeEoN" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHhfeE2Y" resolve="s" />
            </node>
            <node concept="liA8E" id="2iHTHhfeEyX" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSpVqR" resolve="rules" />
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfeE4i" role="1Duv9x">
            <property role="TrG5h" value="rule" />
            <node concept="3uibUv" id="2iHTHhfeE4k" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfeE3Z" role="2LFqv$">
            <node concept="3clFbJ" id="2iHTHhfeE40" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfeEp3" role="3clFbw">
                <node concept="Xl_RD" id="2iHTHhfeE42" role="2Oq$k0">
                  <property role="Xl_RC" value="R1" />
                </node>
                <node concept="liA8E" id="2iHTHhfeEp4" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                  <node concept="2OqwBi" id="2iHTHhfeENV" role="37wK5m">
                    <node concept="37vLTw" id="2iHTHhfeEz0" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfeE4i" resolve="rule" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfeENW" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpTrI" resolve="name" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="2iHTHhfeE48" role="3clFbx">
                <node concept="3clFbF" id="2iHTHhfeE44" role="3cqZAp">
                  <node concept="37vLTI" id="2iHTHhfeE45" role="3clFbG">
                    <node concept="37vLTw" id="2iHTHhfeE46" role="37vLTJ">
                      <ref role="3cqZAo" node="2iHTHhfeE3P" resolve="first" />
                    </node>
                    <node concept="37vLTw" id="2iHTHhfeE47" role="37vLTx">
                      <ref role="3cqZAo" node="2iHTHhfeE4i" resolve="rule" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="2iHTHhfeE49" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHhfeEpk" role="3clFbw">
                <node concept="Xl_RD" id="2iHTHhfeE4b" role="2Oq$k0">
                  <property role="Xl_RC" value="R2" />
                </node>
                <node concept="liA8E" id="2iHTHhfeEpl" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                  <node concept="2OqwBi" id="2iHTHhfeEO6" role="37wK5m">
                    <node concept="37vLTw" id="2iHTHhfeEz4" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHhfeE4i" resolve="rule" />
                    </node>
                    <node concept="liA8E" id="2iHTHhfeEO7" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpTrI" resolve="name" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="2iHTHhfeE4h" role="3clFbx">
                <node concept="3clFbF" id="2iHTHhfeE4d" role="3cqZAp">
                  <node concept="37vLTI" id="2iHTHhfeE4e" role="3clFbG">
                    <node concept="37vLTw" id="2iHTHhfeE4f" role="37vLTJ">
                      <ref role="3cqZAo" node="2iHTHhfeE3T" resolve="second" />
                    </node>
                    <node concept="37vLTw" id="2iHTHhfeE4g" role="37vLTx">
                      <ref role="3cqZAo" node="2iHTHhfeE4i" resolve="rule" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE4m" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE4n" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfeE4o" role="37wK5m">
              <node concept="1Wc70l" id="2iHTHhfeE4p" role="3uHU7B">
                <node concept="1Wc70l" id="2iHTHhfeE4q" role="3uHU7B">
                  <node concept="3y3z36" id="2iHTHhfeE4r" role="3uHU7B">
                    <node concept="37vLTw" id="2iHTHhfeE4s" role="3uHU7B">
                      <ref role="3cqZAo" node="2iHTHhfeE3P" resolve="first" />
                    </node>
                    <node concept="10Nm6u" id="2iHTHhfeE4t" role="3uHU7w" />
                  </node>
                  <node concept="3y3z36" id="2iHTHhfeE4u" role="3uHU7w">
                    <node concept="37vLTw" id="2iHTHhfeE4v" role="3uHU7B">
                      <ref role="3cqZAo" node="2iHTHhfeE3T" resolve="second" />
                    </node>
                    <node concept="10Nm6u" id="2iHTHhfeE4w" role="3uHU7w" />
                  </node>
                </node>
                <node concept="3clFbC" id="2iHTHhfeE4x" role="3uHU7w">
                  <node concept="2OqwBi" id="2iHTHhfeFju" role="3uHU7B">
                    <node concept="2OqwBi" id="2iHTHhfeET2" role="2Oq$k0">
                      <node concept="2OqwBi" id="2iHTHhfeEzw" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHhfeEpD" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfeEzx" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSESEO" resolve="ruleMatchCounts" />
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHhfeET3" role="2OqNvi">
                        <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                        <node concept="2OqwBi" id="2iHTHhfeET4" role="37wK5m">
                          <node concept="37vLTw" id="2iHTHhfeET5" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHhfeE3P" resolve="first" />
                          </node>
                          <node concept="liA8E" id="2iHTHhfeET6" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfeFjv" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHhfeE4A" role="3uHU7w">
                    <property role="3cmrfH" value="2" />
                  </node>
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfeE4B" role="3uHU7w">
                <node concept="2OqwBi" id="2iHTHhfeFls" role="3uHU7B">
                  <node concept="2OqwBi" id="2iHTHhfeEY1" role="2Oq$k0">
                    <node concept="2OqwBi" id="2iHTHhfeE$8" role="2Oq$k0">
                      <node concept="37vLTw" id="2iHTHhfeEq1" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
                      </node>
                      <node concept="liA8E" id="2iHTHhfeE$9" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESEO" resolve="ruleMatchCounts" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHhfeEY2" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                      <node concept="2OqwBi" id="2iHTHhfeEY3" role="37wK5m">
                        <node concept="37vLTw" id="2iHTHhfeEY4" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHhfeE3T" resolve="second" />
                        </node>
                        <node concept="liA8E" id="2iHTHhfeEY5" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHhfeFlt" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.longValue()" resolve="longValue" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfeE4G" role="3uHU7w">
                  <property role="3cmrfH" value="2" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfeE4H" role="37wK5m">
              <property role="Xl_RC" value="both same-destination rules match both assignments" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfeE4J" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfeE4I" role="3cpWs9">
            <property role="TrG5h" value="overlapPairs" />
            <node concept="10Oyi0" id="2iHTHhfeE4K" role="1tU5fm" />
            <node concept="3cmrfG" id="2iHTHhfeE4L" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfeE4N" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfeE4M" role="3cpWs9">
            <property role="TrG5h" value="conflictPairs" />
            <node concept="10Oyi0" id="2iHTHhfeE4O" role="1tU5fm" />
            <node concept="3cmrfG" id="2iHTHhfeE4P" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="2iHTHhfeE4Q" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHhfeF2T" role="1DdaDG">
            <node concept="2OqwBi" id="2iHTHhfeE$C" role="2Oq$k0">
              <node concept="37vLTw" id="2iHTHhfeEqh" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
              </node>
              <node concept="liA8E" id="2iHTHhfeE$D" role="2OqNvi">
                <ref role="37wK5l" to="qdam:2sHQDGL2ohr" resolve="overlapPairCounts" />
              </node>
            </node>
            <node concept="liA8E" id="2iHTHhfeF2U" role="2OqNvi">
              <ref role="37wK5l" to="33ny:~Map.values()" resolve="values" />
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfeE50" role="1Duv9x">
            <property role="TrG5h" value="count" />
            <node concept="3uibUv" id="2iHTHhfeE52" role="1tU5fm">
              <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfeE4Z" role="2LFqv$">
            <node concept="3clFbJ" id="2iHTHhfeE4R" role="3cqZAp">
              <node concept="3eOSWO" id="2iHTHhfeE4S" role="3clFbw">
                <node concept="2OqwBi" id="2iHTHhfeE$M" role="3uHU7B">
                  <node concept="37vLTw" id="2iHTHhfeEql" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfeE50" resolve="count" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfeE$N" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfeE4U" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
              <node concept="3clFbS" id="2iHTHhfeE4Y" role="3clFbx">
                <node concept="3clFbF" id="2iHTHhfeE4V" role="3cqZAp">
                  <node concept="3uNrnE" id="2iHTHhfeE4W" role="3clFbG">
                    <node concept="37vLTw" id="2iHTHhfeE4X" role="2$L3a6">
                      <ref role="3cqZAo" node="2iHTHhfeE4I" resolve="overlapPairs" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="2iHTHhfeE55" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHhfeF7I" role="1DdaDG">
            <node concept="2OqwBi" id="2iHTHhfeE_6" role="2Oq$k0">
              <node concept="37vLTw" id="2iHTHhfeEqx" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
              </node>
              <node concept="liA8E" id="2iHTHhfeE_7" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESFy" resolve="conflictPairCounts" />
              </node>
            </node>
            <node concept="liA8E" id="2iHTHhfeF7J" role="2OqNvi">
              <ref role="37wK5l" to="33ny:~Map.values()" resolve="values" />
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHhfeE5f" role="1Duv9x">
            <property role="TrG5h" value="count" />
            <node concept="3uibUv" id="2iHTHhfeE5h" role="1tU5fm">
              <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHhfeE5e" role="2LFqv$">
            <node concept="3clFbJ" id="2iHTHhfeE56" role="3cqZAp">
              <node concept="3eOSWO" id="2iHTHhfeE57" role="3clFbw">
                <node concept="2OqwBi" id="2iHTHhfeE_g" role="3uHU7B">
                  <node concept="37vLTw" id="2iHTHhfeEq_" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfeE5f" resolve="count" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfeE_h" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2iHTHhfeE59" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
              <node concept="3clFbS" id="2iHTHhfeE5d" role="3clFbx">
                <node concept="3clFbF" id="2iHTHhfeE5a" role="3cqZAp">
                  <node concept="3uNrnE" id="2iHTHhfeE5b" role="3clFbG">
                    <node concept="37vLTw" id="2iHTHhfeE5c" role="2$L3a6">
                      <ref role="3cqZAo" node="2iHTHhfeE4M" resolve="conflictPairs" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE5k" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE5l" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="1Wc70l" id="2iHTHhfeE5m" role="37wK5m">
              <node concept="3clFbC" id="2iHTHhfeE5n" role="3uHU7B">
                <node concept="37vLTw" id="2iHTHhfeE5o" role="3uHU7B">
                  <ref role="3cqZAo" node="2iHTHhfeE4I" resolve="overlapPairs" />
                </node>
                <node concept="3cmrfG" id="2iHTHhfeE5p" role="3uHU7w">
                  <property role="3cmrfH" value="1" />
                </node>
              </node>
              <node concept="3clFbC" id="2iHTHhfeE5q" role="3uHU7w">
                <node concept="37vLTw" id="2iHTHhfeE5r" role="3uHU7B">
                  <ref role="3cqZAo" node="2iHTHhfeE4M" resolve="conflictPairs" />
                </node>
                <node concept="3cmrfG" id="2iHTHhfeE5s" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="2iHTHhfeE5t" role="37wK5m">
              <property role="Xl_RC" value="overlap statistics count pair while conflict statistics remain zero" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHhfeE5v" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfeE5u" role="3cpWs9">
            <property role="TrG5h" value="witness" />
            <node concept="3uibUv" id="2iHTHhfeE5w" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSESyE" resolve="SortingReasoner.Witness" />
            </node>
            <node concept="3K4zz7" id="2iHTHhfeE5B" role="33vP2m">
              <node concept="2OqwBi" id="2iHTHhfeFb1" role="3K4Cdx">
                <node concept="2OqwBi" id="2iHTHhfeE_$" role="2Oq$k0">
                  <node concept="37vLTw" id="2iHTHhfeEqL" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfeE__" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESFW" resolve="conflictWitnesses" />
                  </node>
                </node>
                <node concept="liA8E" id="2iHTHhfeFb2" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~List.isEmpty()" resolve="isEmpty" />
                </node>
              </node>
              <node concept="10Nm6u" id="2iHTHhfeE5z" role="3K4E3e" />
              <node concept="2OqwBi" id="2iHTHhfeFek" role="3K4GZi">
                <node concept="2OqwBi" id="2iHTHhfeE_S" role="2Oq$k0">
                  <node concept="37vLTw" id="2iHTHhfeEqX" role="2Oq$k0">
                    <ref role="3cqZAo" node="2iHTHhfeE33" resolve="r" />
                  </node>
                  <node concept="liA8E" id="2iHTHhfeE_T" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESFW" resolve="conflictWitnesses" />
                  </node>
                </node>
                <node concept="liA8E" id="2iHTHhfeFel" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                  <node concept="3cmrfG" id="2iHTHhfeFem" role="37wK5m">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfeE5C" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfeE5D" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="3clFbC" id="2iHTHhfeE5E" role="37wK5m">
              <node concept="37vLTw" id="2iHTHhfeE5F" role="3uHU7B">
                <ref role="3cqZAo" node="2iHTHhfeE5u" resolve="witness" />
              </node>
              <node concept="10Nm6u" id="2iHTHhfeE5G" role="3uHU7w" />
            </node>
            <node concept="Xl_RD" id="2iHTHhfeE5H" role="37wK5m">
              <property role="Xl_RC" value="same-destination rules never yield conflict witness" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfeE5I" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfeE5J" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfg4ch" role="jymVt">
      <property role="TrG5h" value="rejected" />
      <node concept="37vLTG" id="2iHTHhfg4ci" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfg4cj" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="37vLTG" id="2iHTHhfg4ck" role="3clF46">
        <property role="TrG5h" value="diagnostic" />
        <node concept="3uibUv" id="2iHTHhfg4cl" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfg4cm" role="3clF47">
        <node concept="3cpWs8" id="2iHTHhfg4co" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHhfg4cn" role="3cpWs9">
            <property role="TrG5h" value="result" />
            <node concept="3uibUv" id="2iHTHhfg4cp" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="2YIFZM" id="2iHTHhfg4dS" role="33vP2m">
              <ref role="1Pybhc" to="m2vl:2sHQDGKZd0j" resolve="SortingSystemReasonerChecks" />
              <ref role="37wK5l" to="m2vl:2sHQDGKZd1B" resolve="verifyAll" />
              <node concept="37vLTw" id="2iHTHhfg4dT" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHhfg4ci" resolve="system" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfg4cs" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfg4ct" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfg4ei" role="37wK5m">
              <node concept="37vLTw" id="2iHTHhfg4dW" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfg4cn" resolve="result" />
              </node>
              <node concept="liA8E" id="2iHTHhfg4ej" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
                <node concept="Xl_RD" id="2iHTHhfg4ek" role="37wK5m">
                  <property role="Xl_RC" value="PASS rejected before reasoning" />
                </node>
              </node>
            </node>
            <node concept="3cpWs3" id="2iHTHhfg4cw" role="37wK5m">
              <node concept="Xl_RD" id="2iHTHhfg4cx" role="3uHU7B">
                <property role="Xl_RC" value="invalid AST rejected before reasoning: " />
              </node>
              <node concept="37vLTw" id="2iHTHhfg4cy" role="3uHU7w">
                <ref role="3cqZAo" node="2iHTHhfg4cn" resolve="result" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHhfg4cz" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfg4c$" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfbnDl" resolve="require" />
            <node concept="2OqwBi" id="2iHTHhfg4ez" role="37wK5m">
              <node concept="37vLTw" id="2iHTHhfg4e1" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHhfg4cn" resolve="result" />
              </node>
              <node concept="liA8E" id="2iHTHhfg4e$" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.contains(java.lang.CharSequence)" resolve="contains" />
                <node concept="37vLTw" id="2iHTHhfg4e_" role="37wK5m">
                  <ref role="3cqZAo" node="2iHTHhfg4ck" resolve="diagnostic" />
                </node>
              </node>
            </node>
            <node concept="3cpWs3" id="2iHTHhfg4cB" role="37wK5m">
              <node concept="3cpWs3" id="2iHTHhfg4cC" role="3uHU7B">
                <node concept="3cpWs3" id="2iHTHhfg4cD" role="3uHU7B">
                  <node concept="Xl_RD" id="2iHTHhfg4cE" role="3uHU7B">
                    <property role="Xl_RC" value="specific rejection diagnostic '" />
                  </node>
                  <node concept="37vLTw" id="2iHTHhfg4cF" role="3uHU7w">
                    <ref role="3cqZAo" node="2iHTHhfg4ck" resolve="diagnostic" />
                  </node>
                </node>
                <node concept="Xl_RD" id="2iHTHhfg4cG" role="3uHU7w">
                  <property role="Xl_RC" value="': " />
                </node>
              </node>
              <node concept="37vLTw" id="2iHTHhfg4cH" role="3uHU7w">
                <ref role="3cqZAo" node="2iHTHhfg4cn" resolve="result" />
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHhfg4cI" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfg4cJ" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfg4cK" role="jymVt">
      <property role="TrG5h" value="verifyInvalidDeclaration" />
      <node concept="37vLTG" id="2iHTHhfg4cL" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfg4cM" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfg4cN" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfg4cO" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfg4cP" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfg4ch" resolve="rejected" />
            <node concept="37vLTw" id="2iHTHhfg4cQ" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfg4cL" resolve="system" />
            </node>
            <node concept="Xl_RD" id="2iHTHhfg4cR" role="37wK5m">
              <property role="Xl_RC" value="minimum must be &lt;= maximum" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfg4cS" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfg4cT" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfg4cU" role="jymVt">
      <property role="TrG5h" value="verifyInvalidReference" />
      <node concept="37vLTG" id="2iHTHhfg4cV" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfg4cW" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfg4cX" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfg4cY" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfg4cZ" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfg4ch" resolve="rejected" />
            <node concept="37vLTw" id="2iHTHhfg4d0" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfg4cV" resolve="system" />
            </node>
            <node concept="Xl_RD" id="2iHTHhfg4d1" role="37wK5m">
              <property role="Xl_RC" value="targets a zone outside this system" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfg4d2" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfg4d3" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2iHTHhfg4d4" role="jymVt">
      <property role="TrG5h" value="verifyInvalidExpression" />
      <node concept="37vLTG" id="2iHTHhfg4d5" role="3clF46">
        <property role="TrG5h" value="system" />
        <node concept="3uibUv" id="2iHTHhfg4d6" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHhfg4d7" role="3clF47">
        <node concept="3clFbF" id="2iHTHhfg4d8" role="3cqZAp">
          <node concept="1rXfSq" id="2iHTHhfg4d9" role="3clFbG">
            <ref role="37wK5l" node="2iHTHhfg4ch" resolve="rejected" />
            <node concept="37vLTw" id="2iHTHhfg4da" role="37wK5m">
              <ref role="3cqZAo" node="2iHTHhfg4d5" resolve="system" />
            </node>
            <node concept="Xl_RD" id="2iHTHhfg4db" role="37wK5m">
              <property role="Xl_RC" value="condition must be boolean" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2iHTHhfg4dc" role="1B3o_S" />
      <node concept="3cqZAl" id="2iHTHhfg4dd" role="3clF45" />
    </node>
  </node>
</model>


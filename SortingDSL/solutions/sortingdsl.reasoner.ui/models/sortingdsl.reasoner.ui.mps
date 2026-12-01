<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:fedb5686-af14-4d4d-b467-b82f1b6f3fb7(sortingdsl.reasoner.ui)">
  <persistence version="9" />
  <languages>
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <use id="fd392034-7849-419d-9071-12563d152375" name="jetbrains.mps.baseLanguage.closures" version="0" />
  </languages>
  <imports>
    <import index="dxuu" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:javax.swing(JDK/)" />
    <import index="xlxw" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.math(JDK/)" />
    <import index="i5cy" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util.concurrent.atomic(JDK/)" />
    <import index="qdam" ref="r:88d6f39c-558b-4660-b737-338f24c3f0bd(sortingdsl.reasoner.core)" />
    <import index="33ny" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util(JDK/)" />
    <import index="hyam" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.awt.event(JDK/)" />
    <import index="5zyv" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util.concurrent(JDK/)" />
    <import index="z60i" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.awt(JDK/)" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
    <import index="m2vl" ref="r:fd0b591b-b6d8-4c61-bf58-a1e33ac59388(sortingdsl.reasoner.adapter)" />
    <import index="mhbf" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.model(MPS.OpenAPI/)" />
    <import index="r791" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:javax.swing.text(JDK/)" />
    <import index="c8ee" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:javax.swing.table(JDK/)" />
    <import index="c17a" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.language(MPS.OpenAPI/)" />
    <import index="1ctc" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.util.stream(JDK/)" />
    <import index="nvd4" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.repository(MPS.OpenAPI/)" />
    <import index="4nm9" ref="b00f36f0-49b7-456c-8405-740447ebb192/java:com.intellij.openapi.project(MPS.IDEA.Modules/)" />
    <import index="jkny" ref="498d89d2-c2e9-11e2-ad49-6cf049e62fe5/java:com.intellij.openapi.wm(MPS.IDEA/)" />
    <import index="lui2" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.module(MPS.OpenAPI/)" />
    <import index="zn9m" ref="498d89d2-c2e9-11e2-ad49-6cf049e62fe5/java:com.intellij.openapi.util(MPS.IDEA/)" />
    <import index="v23q" ref="498d89d2-c2e9-11e2-ad49-6cf049e62fe5/java:com.intellij.openapi(MPS.IDEA/)" />
    <import index="25x5" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.text(JDK/)" />
    <import index="gsia" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:javax.swing.event(JDK/)" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1080223426719" name="jetbrains.mps.baseLanguage.structure.OrExpression" flags="nn" index="22lmx$" />
      <concept id="1082485599095" name="jetbrains.mps.baseLanguage.structure.BlockStatement" flags="nn" index="9aQIb">
        <child id="1082485599096" name="statements" index="9aQI4" />
      </concept>
      <concept id="1215693861676" name="jetbrains.mps.baseLanguage.structure.BaseAssignmentExpression" flags="nn" index="d038R">
        <child id="1068498886297" name="rValue" index="37vLTx" />
        <child id="1068498886295" name="lValue" index="37vLTJ" />
      </concept>
      <concept id="1153417849900" name="jetbrains.mps.baseLanguage.structure.GreaterThanOrEqualsExpression" flags="nn" index="2d3UOw" />
      <concept id="1215695189714" name="jetbrains.mps.baseLanguage.structure.PlusAssignmentExpression" flags="nn" index="d57v9" />
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="8118189177080264853" name="jetbrains.mps.baseLanguage.structure.AlternativeType" flags="ig" index="nSUau">
        <child id="8118189177080264854" name="alternative" index="nSUat" />
      </concept>
      <concept id="1239709250944" name="jetbrains.mps.baseLanguage.structure.PrefixIncrementExpression" flags="nn" index="2$rviw" />
      <concept id="5279705229678483897" name="jetbrains.mps.baseLanguage.structure.FloatingPointFloatConstant" flags="nn" index="2$xPTn">
        <property id="5279705229678483899" name="value" index="2$xPTl" />
      </concept>
      <concept id="1076505808687" name="jetbrains.mps.baseLanguage.structure.WhileStatement" flags="nn" index="2$JKZl">
        <child id="1076505808688" name="condition" index="2$JKZa" />
      </concept>
      <concept id="1239714755177" name="jetbrains.mps.baseLanguage.structure.AbstractUnaryNumberOperation" flags="nn" index="2$Kvd9">
        <child id="1239714902950" name="expression" index="2$L3a6" />
      </concept>
      <concept id="1173175405605" name="jetbrains.mps.baseLanguage.structure.ArrayAccessExpression" flags="nn" index="AH0OO">
        <child id="1173175577737" name="index" index="AHEQo" />
        <child id="1173175590490" name="array" index="AHHXb" />
      </concept>
      <concept id="1188207840427" name="jetbrains.mps.baseLanguage.structure.AnnotationInstance" flags="nn" index="2AHcQZ">
        <reference id="1188208074048" name="annotation" index="2AI5Lk" />
      </concept>
      <concept id="1188208481402" name="jetbrains.mps.baseLanguage.structure.HasAnnotation" flags="ngI" index="2AJDlI">
        <child id="1188208488637" name="annotation" index="2AJF6D" />
      </concept>
      <concept id="1188220165133" name="jetbrains.mps.baseLanguage.structure.ArrayLiteral" flags="nn" index="2BsdOp">
        <child id="1188220173759" name="item" index="2BsfMF" />
      </concept>
      <concept id="1095950406618" name="jetbrains.mps.baseLanguage.structure.DivExpression" flags="nn" index="FJ1c_" />
      <concept id="1154032098014" name="jetbrains.mps.baseLanguage.structure.AbstractLoopStatement" flags="nn" index="2LF5Ji">
        <child id="1154032183016" name="body" index="2LFqv$" />
      </concept>
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1197029447546" name="jetbrains.mps.baseLanguage.structure.FieldReferenceOperation" flags="nn" index="2OwXpG">
        <reference id="1197029500499" name="fieldDeclaration" index="2Oxat5" />
      </concept>
      <concept id="1083260308424" name="jetbrains.mps.baseLanguage.structure.EnumConstantReference" flags="nn" index="Rm8GO">
        <reference id="1083260308426" name="enumConstantDeclaration" index="Rm8GQ" />
        <reference id="1144432896254" name="enumClass" index="1Px2BO" />
      </concept>
      <concept id="1145552977093" name="jetbrains.mps.baseLanguage.structure.GenericNewExpression" flags="nn" index="2ShNRf">
        <child id="1145553007750" name="creator" index="2ShVmc" />
      </concept>
      <concept id="1070475354124" name="jetbrains.mps.baseLanguage.structure.ThisExpression" flags="nn" index="Xjq3P" />
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="4952749571008284462" name="jetbrains.mps.baseLanguage.structure.CatchVariable" flags="ng" index="XOnhg" />
      <concept id="1182160077978" name="jetbrains.mps.baseLanguage.structure.AnonymousClassCreator" flags="nn" index="YeOm9">
        <child id="1182160096073" name="cls" index="YeSDq" />
      </concept>
      <concept id="1081236700938" name="jetbrains.mps.baseLanguage.structure.StaticMethodDeclaration" flags="ig" index="2YIFZL" />
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1164991038168" name="jetbrains.mps.baseLanguage.structure.ThrowStatement" flags="nn" index="YS8fn">
        <child id="1164991057263" name="throwable" index="YScLw" />
      </concept>
      <concept id="1081256982272" name="jetbrains.mps.baseLanguage.structure.InstanceOfExpression" flags="nn" index="2ZW3vV">
        <child id="1081256993305" name="classType" index="2ZW6by" />
        <child id="1081256993304" name="leftExpression" index="2ZW6bz" />
      </concept>
      <concept id="1070533707846" name="jetbrains.mps.baseLanguage.structure.StaticFieldReference" flags="nn" index="10M0yZ">
        <reference id="1144433057691" name="classifier" index="1PxDUh" />
      </concept>
      <concept id="1070534058343" name="jetbrains.mps.baseLanguage.structure.NullLiteral" flags="nn" index="10Nm6u" />
      <concept id="1070534370425" name="jetbrains.mps.baseLanguage.structure.IntegerType" flags="in" index="10Oyi0" />
      <concept id="1070534644030" name="jetbrains.mps.baseLanguage.structure.BooleanType" flags="in" index="10P_77" />
      <concept id="1070534760951" name="jetbrains.mps.baseLanguage.structure.ArrayType" flags="in" index="10Q1$e">
        <child id="1070534760952" name="componentType" index="10Q1$1" />
      </concept>
      <concept id="1070534934090" name="jetbrains.mps.baseLanguage.structure.CastExpression" flags="nn" index="10QFUN">
        <child id="1070534934091" name="type" index="10QFUM" />
        <child id="1070534934092" name="expression" index="10QFUP" />
      </concept>
      <concept id="1068390468200" name="jetbrains.mps.baseLanguage.structure.FieldDeclaration" flags="ig" index="312cEg">
        <property id="1240249534625" name="isVolatile" index="34CwA1" />
      </concept>
      <concept id="1068390468198" name="jetbrains.mps.baseLanguage.structure.ClassConcept" flags="ig" index="312cEu">
        <property id="1221565133444" name="isFinal" index="1EXbeo" />
      </concept>
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <property id="1176718929932" name="isFinal" index="3TUv4t" />
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1513279640923991009" name="jetbrains.mps.baseLanguage.structure.IGenericClassCreator" flags="ngI" index="366HgL">
        <property id="1513279640906337053" name="inferTypeParams" index="373rjd" />
      </concept>
      <concept id="1092119917967" name="jetbrains.mps.baseLanguage.structure.MulExpression" flags="nn" index="17qRlL" />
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
      <concept id="1068580123165" name="jetbrains.mps.baseLanguage.structure.InstanceMethodDeclaration" flags="ig" index="3clFb_" />
      <concept id="1068580123152" name="jetbrains.mps.baseLanguage.structure.EqualsExpression" flags="nn" index="3clFbC" />
      <concept id="1068580123155" name="jetbrains.mps.baseLanguage.structure.ExpressionStatement" flags="nn" index="3clFbF">
        <child id="1068580123156" name="expression" index="3clFbG" />
      </concept>
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1082485599094" name="ifFalseStatement" index="9aQIa" />
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068580123137" name="jetbrains.mps.baseLanguage.structure.BooleanConstant" flags="nn" index="3clFbT">
        <property id="1068580123138" name="value" index="3clFbU" />
      </concept>
      <concept id="1068580123140" name="jetbrains.mps.baseLanguage.structure.ConstructorDeclaration" flags="ig" index="3clFbW" />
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
      <concept id="1068581242869" name="jetbrains.mps.baseLanguage.structure.MinusExpression" flags="nn" index="3cpWsd" />
      <concept id="1068581242863" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclaration" flags="nr" index="3cpWsn" />
      <concept id="1068581517677" name="jetbrains.mps.baseLanguage.structure.VoidType" flags="in" index="3cqZAl" />
      <concept id="1079359253375" name="jetbrains.mps.baseLanguage.structure.ParenthesizedExpression" flags="nn" index="1eOMI4">
        <child id="1079359253376" name="expression" index="1eOMHV" />
      </concept>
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
      <concept id="1073063089578" name="jetbrains.mps.baseLanguage.structure.SuperMethodCall" flags="nn" index="3nyPlj" />
      <concept id="1212685548494" name="jetbrains.mps.baseLanguage.structure.ClassCreator" flags="nn" index="1pGfFk">
        <child id="1212687122400" name="typeParameter" index="1pMfVU" />
      </concept>
      <concept id="1107461130800" name="jetbrains.mps.baseLanguage.structure.Classifier" flags="ng" index="3pOWGL">
        <property id="2791683072064593257" name="packageName" index="2HnT6v" />
        <child id="5375687026011219971" name="member" index="jymVt" unordered="true" />
      </concept>
      <concept id="1171903607971" name="jetbrains.mps.baseLanguage.structure.WildCardType" flags="in" index="3qTvmN" />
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
      <concept id="3093926081414150598" name="jetbrains.mps.baseLanguage.structure.MultipleCatchClause" flags="ng" index="3uVAMA">
        <child id="8276990574895933173" name="catchBody" index="1zc67A" />
        <child id="8276990574895933172" name="throwable" index="1zc67B" />
      </concept>
      <concept id="8276990574909231788" name="jetbrains.mps.baseLanguage.structure.FinallyClause" flags="ng" index="1wplmZ">
        <child id="8276990574909234106" name="finallyBody" index="1wplMD" />
      </concept>
      <concept id="1073239437375" name="jetbrains.mps.baseLanguage.structure.NotEqualsExpression" flags="nn" index="3y3z36" />
      <concept id="1184950988562" name="jetbrains.mps.baseLanguage.structure.ArrayCreator" flags="nn" index="3$_iS1">
        <child id="1184951007469" name="componentType" index="3$_nBY" />
        <child id="1184952969026" name="dimensionExpression" index="3$GQph" />
      </concept>
      <concept id="1184952934362" name="jetbrains.mps.baseLanguage.structure.DimensionExpression" flags="nn" index="3$GHV9">
        <child id="1184953288404" name="expression" index="3$I4v7" />
      </concept>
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
      <concept id="5351203823916750322" name="jetbrains.mps.baseLanguage.structure.TryUniversalStatement" flags="nn" index="3J1_TO">
        <child id="8276990574886367510" name="catchClause" index="1zxBo5" />
        <child id="8276990574886367509" name="finallyClause" index="1zxBo6" />
        <child id="8276990574886367508" name="body" index="1zxBo7" />
      </concept>
      <concept id="1163668896201" name="jetbrains.mps.baseLanguage.structure.TernaryOperatorExpression" flags="nn" index="3K4zz7">
        <child id="1163668914799" name="condition" index="3K4Cdx" />
        <child id="1163668922816" name="ifTrue" index="3K4E3e" />
        <child id="1163668934364" name="ifFalse" index="3K4GZi" />
      </concept>
      <concept id="1208890769693" name="jetbrains.mps.baseLanguage.structure.ArrayLengthOperation" flags="nn" index="1Rwk04" />
      <concept id="1146644602865" name="jetbrains.mps.baseLanguage.structure.PublicVisibility" flags="nn" index="3Tm1VV" />
      <concept id="1146644623116" name="jetbrains.mps.baseLanguage.structure.PrivateVisibility" flags="nn" index="3Tm6S6" />
      <concept id="1080120340718" name="jetbrains.mps.baseLanguage.structure.AndExpression" flags="nn" index="1Wc70l" />
      <concept id="1200397529627" name="jetbrains.mps.baseLanguage.structure.CharConstant" flags="nn" index="1Xhbcc">
        <property id="1200397540847" name="charConstant" index="1XhdNS" />
      </concept>
      <concept id="1170345865475" name="jetbrains.mps.baseLanguage.structure.AnonymousClass" flags="ig" index="1Y3b0j">
        <reference id="1170346070688" name="classifier" index="1Y3XeK" />
      </concept>
    </language>
    <language id="fd392034-7849-419d-9071-12563d152375" name="jetbrains.mps.baseLanguage.closures">
      <concept id="1199569711397" name="jetbrains.mps.baseLanguage.closures.structure.ClosureLiteral" flags="nn" index="1bVj0M">
        <child id="1199569906740" name="parameter" index="1bW2Oz" />
        <child id="1199569916463" name="body" index="1bW5cS" />
      </concept>
      <concept id="8992394414545679616" name="jetbrains.mps.baseLanguage.closures.structure.ClosureVarType" flags="ig" index="3VYd8j" />
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="312cEu" id="2sHQDGLkfqu">
    <property role="TrG5h" value="SortingReasonerWindow" />
    <property role="1EXbeo" value="true" />
    <property role="2HnT6v" value="sortingdsl.reasoner.ui" />
    <node concept="3Tm1VV" id="2sHQDGLkfqv" role="1B3o_S" />
    <node concept="312cEg" id="2sHQDGLkfqw" role="jymVt">
      <property role="TrG5h" value="project" />
      <property role="3TUv4t" value="true" />
      <node concept="3uibUv" id="2sHQDGLkfqy" role="1tU5fm">
        <ref role="3uigEE" to="4nm9:~Project" resolve="Project" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLkfqz" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLkfq$" role="jymVt">
      <property role="TrG5h" value="selected" />
      <property role="3TUv4t" value="true" />
      <node concept="3uibUv" id="2sHQDGLkfqA" role="1tU5fm">
        <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLkfqB" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="4SLj1$OXCHY" role="jymVt">
      <property role="TrG5h" value="dialog" />
      <node concept="3uibUv" id="4SLj1$OXCI0" role="1tU5fm">
        <ref role="3uigEE" to="dxuu:~JFrame" resolve="JFrame" />
      </node>
      <node concept="3Tm6S6" id="4SLj1$OXCI1" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLkfqK" role="jymVt">
      <property role="TrG5h" value="cancelButton" />
      <node concept="3uibUv" id="2sHQDGLkfqM" role="1tU5fm">
        <ref role="3uigEE" to="dxuu:~JButton" resolve="JButton" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLkfqN" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLkfqO" role="jymVt">
      <property role="TrG5h" value="assignmentBudget" />
      <node concept="3uibUv" id="2sHQDGLkfqQ" role="1tU5fm">
        <ref role="3uigEE" to="dxuu:~JTextField" resolve="JTextField" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLkfqR" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLkfqS" role="jymVt">
      <property role="TrG5h" value="witnessLimit" />
      <node concept="3uibUv" id="2sHQDGLkfqU" role="1tU5fm">
        <ref role="3uigEE" to="dxuu:~JSpinner" resolve="JSpinner" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLkfqV" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLkfqW" role="jymVt">
      <property role="TrG5h" value="runStatus" />
      <node concept="3uibUv" id="2sHQDGLkfqY" role="1tU5fm">
        <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLkfqZ" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLkfr0" role="jymVt">
      <property role="TrG5h" value="snapshotNotice" />
      <node concept="3uibUv" id="2sHQDGLkfr2" role="1tU5fm">
        <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLkfr3" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLkfr8" role="jymVt">
      <property role="TrG5h" value="overviewPanel" />
      <node concept="3uibUv" id="2sHQDGLkfra" role="1tU5fm">
        <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLkfrb" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLkfrc" role="jymVt">
      <property role="TrG5h" value="simulationPanel" />
      <node concept="3uibUv" id="2sHQDGLkfre" role="1tU5fm">
        <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLkfrf" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLkfrk" role="jymVt">
      <property role="34CwA1" value="true" />
      <property role="TrG5h" value="runGeneration" />
      <node concept="3cpWsb" id="2sHQDGLkfrm" role="1tU5fm" />
      <node concept="3Tm6S6" id="2sHQDGLkfrn" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLkfro" role="jymVt">
      <property role="34CwA1" value="true" />
      <property role="TrG5h" value="closed" />
      <node concept="10P_77" id="2sHQDGLkfrq" role="1tU5fm" />
      <node concept="3Tm6S6" id="2sHQDGLkfrr" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLkfrs" role="jymVt">
      <property role="34CwA1" value="true" />
      <property role="TrG5h" value="cancellation" />
      <node concept="3uibUv" id="2sHQDGLkfru" role="1tU5fm">
        <ref role="3uigEE" to="i5cy:~AtomicBoolean" resolve="AtomicBoolean" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLkfrv" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLtGeQ" role="jymVt">
      <property role="34CwA1" value="true" />
      <property role="TrG5h" value="worker" />
      <node concept="3uibUv" id="2sHQDGLtGeS" role="1tU5fm">
        <ref role="3uigEE" to="wyt6:~Thread" resolve="Thread" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLtGeT" role="1B3o_S" />
    </node>
    <node concept="3clFbW" id="2sHQDGLsaap" role="jymVt">
      <node concept="3cqZAl" id="2sHQDGLsaaq" role="3clF45" />
      <node concept="37vLTG" id="2sHQDGLsaar" role="3clF46">
        <property role="TrG5h" value="project" />
        <node concept="3uibUv" id="2sHQDGLsaas" role="1tU5fm">
          <ref role="3uigEE" to="4nm9:~Project" resolve="Project" />
        </node>
      </node>
      <node concept="37vLTG" id="2sHQDGLsaat" role="3clF46">
        <property role="TrG5h" value="selected" />
        <node concept="3uibUv" id="2sHQDGLsaau" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="37vLTG" id="2sHQDGLsaav" role="3clF46">
        <property role="TrG5h" value="repository" />
        <node concept="3uibUv" id="2sHQDGLsaaw" role="1tU5fm">
          <ref role="3uigEE" to="lui2:~SRepository" resolve="SRepository" />
        </node>
      </node>
      <node concept="37vLTG" id="2sHQDGLsaax" role="3clF46">
        <property role="TrG5h" value="systemName" />
        <node concept="3uibUv" id="2sHQDGLsaay" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="3clFbS" id="2sHQDGLsaaz" role="3clF47">
        <node concept="3clFbF" id="2sHQDGLsaa$" role="3cqZAp">
          <node concept="37vLTI" id="2sHQDGLsaa_" role="3clFbG">
            <node concept="2OqwBi" id="2sHQDGLsaaA" role="37vLTJ">
              <node concept="Xjq3P" id="2sHQDGLsaaB" role="2Oq$k0" />
              <node concept="2OwXpG" id="2sHQDGLsaaC" role="2OqNvi">
                <ref role="2Oxat5" node="2sHQDGLkfqw" resolve="project" />
              </node>
            </node>
            <node concept="37vLTw" id="2sHQDGLsaaD" role="37vLTx">
              <ref role="3cqZAo" node="2sHQDGLsaar" resolve="project" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2sHQDGLsaaE" role="3cqZAp">
          <node concept="37vLTI" id="2sHQDGLsaaF" role="3clFbG">
            <node concept="2OqwBi" id="2sHQDGLsaaG" role="37vLTJ">
              <node concept="Xjq3P" id="2sHQDGLsaaH" role="2Oq$k0" />
              <node concept="2OwXpG" id="2sHQDGLsaaI" role="2OqNvi">
                <ref role="2Oxat5" node="2sHQDGLkfq$" resolve="selected" />
              </node>
            </node>
            <node concept="37vLTw" id="2sHQDGLsaaJ" role="37vLTx">
              <ref role="3cqZAo" node="2sHQDGLsaat" resolve="selected" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2sHQDGLsaaK" role="3cqZAp">
          <node concept="37vLTI" id="2sHQDGLsaaL" role="3clFbG">
            <node concept="2OqwBi" id="2sHQDGLsaaM" role="37vLTJ">
              <node concept="Xjq3P" id="2sHQDGLsaaN" role="2Oq$k0" />
              <node concept="2OwXpG" id="2sHQDGLsaaO" role="2OqNvi">
                <ref role="2Oxat5" node="2sHQDGLqM49" resolve="repository" />
              </node>
            </node>
            <node concept="37vLTw" id="2sHQDGLsaaP" role="37vLTx">
              <ref role="3cqZAo" node="2sHQDGLsaav" resolve="repository" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2sHQDGLsaaQ" role="3cqZAp">
          <node concept="37vLTI" id="2sHQDGLsaaR" role="3clFbG">
            <node concept="2OqwBi" id="2sHQDGLsaaS" role="37vLTJ">
              <node concept="Xjq3P" id="2sHQDGLsaaT" role="2Oq$k0" />
              <node concept="2OwXpG" id="2sHQDGLsaaU" role="2OqNvi">
                <ref role="2Oxat5" node="2sHQDGLqM4d" resolve="systemName" />
              </node>
            </node>
            <node concept="37vLTw" id="2sHQDGLsaaV" role="37vLTx">
              <ref role="3cqZAo" node="2sHQDGLsaax" resolve="systemName" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2sHQDGLsaaW" role="1B3o_S" />
    </node>
    <node concept="2YIFZL" id="4SLj1$P_pMH" role="jymVt">
      <property role="TrG5h" value="show" />
      <node concept="37vLTG" id="4SLj1$P_pMI" role="3clF46">
        <property role="TrG5h" value="project" />
        <property role="3TUv4t" value="true" />
        <node concept="3uibUv" id="4SLj1$P_pMJ" role="1tU5fm">
          <ref role="3uigEE" to="4nm9:~Project" resolve="Project" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$P_pMK" role="3clF46">
        <property role="TrG5h" value="selected" />
        <node concept="3uibUv" id="4SLj1$P_pML" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$P_pMM" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$P_pMO" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$P_pMN" role="3cpWs9">
            <property role="TrG5h" value="system" />
            <node concept="3uibUv" id="4SLj1$P_pMP" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="37vLTw" id="4SLj1$P_pMQ" role="33vP2m">
              <ref role="3cqZAo" node="4SLj1$P_pMK" resolve="selected" />
            </node>
          </node>
        </node>
        <node concept="2$JKZl" id="4SLj1$P_pN6" role="3cqZAp">
          <node concept="1Wc70l" id="4SLj1$P_pMR" role="2$JKZa">
            <node concept="3y3z36" id="4SLj1$P_pMS" role="3uHU7B">
              <node concept="37vLTw" id="4SLj1$P_pMT" role="3uHU7B">
                <ref role="3cqZAo" node="4SLj1$P_pMN" resolve="system" />
              </node>
              <node concept="10Nm6u" id="4SLj1$P_pMU" role="3uHU7w" />
            </node>
            <node concept="3fqX7Q" id="4SLj1$P_pMV" role="3uHU7w">
              <node concept="2OqwBi" id="4SLj1$P_pOX" role="3fr31v">
                <node concept="Xl_RD" id="4SLj1$P_pMX" role="2Oq$k0">
                  <property role="Xl_RC" value="SortingSystem" />
                </node>
                <node concept="liA8E" id="4SLj1$P_pOY" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                  <node concept="2OqwBi" id="4SLj1$P_pSH" role="37wK5m">
                    <node concept="2OqwBi" id="4SLj1$P_pRT" role="2Oq$k0">
                      <node concept="37vLTw" id="4SLj1$P_pQ8" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$P_pMN" resolve="system" />
                      </node>
                      <node concept="liA8E" id="4SLj1$P_pRU" role="2OqNvi">
                        <ref role="37wK5l" to="mhbf:~SNode.getConcept()" resolve="getConcept" />
                      </node>
                    </node>
                    <node concept="liA8E" id="4SLj1$P_pSI" role="2OqNvi">
                      <ref role="37wK5l" to="c17a:~SAbstractConcept.getName()" resolve="getName" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$P_pN1" role="2LFqv$">
            <node concept="3clFbF" id="4SLj1$P_pN2" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$P_pN3" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$P_pN4" role="37vLTJ">
                  <ref role="3cqZAo" node="4SLj1$P_pMN" resolve="system" />
                </node>
                <node concept="2OqwBi" id="4SLj1$P_pQk" role="37vLTx">
                  <node concept="37vLTw" id="4SLj1$P_pP3" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$P_pMN" resolve="system" />
                  </node>
                  <node concept="liA8E" id="4SLj1$P_pQl" role="2OqNvi">
                    <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$P_pN7" role="3cqZAp">
          <node concept="3clFbC" id="4SLj1$P_pN8" role="3clFbw">
            <node concept="37vLTw" id="4SLj1$P_pN9" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$P_pMN" resolve="system" />
            </node>
            <node concept="10Nm6u" id="4SLj1$P_pNa" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="4SLj1$P_pNc" role="3clFbx">
            <node concept="3clFbF" id="4SLj1$P_pNd" role="3cqZAp">
              <node concept="2YIFZM" id="4SLj1$P_pP7" role="3clFbG">
                <ref role="1Pybhc" to="dxuu:~SwingUtilities" resolve="SwingUtilities" />
                <ref role="37wK5l" to="dxuu:~SwingUtilities.invokeLater(java.lang.Runnable)" resolve="invokeLater" />
                <node concept="1bVj0M" id="4SLj1$P_pP8" role="37wK5m">
                  <node concept="3clFbS" id="4SLj1$P_pP9" role="1bW5cS">
                    <node concept="3clFbF" id="4SLj1$P_pPa" role="3cqZAp">
                      <node concept="2YIFZM" id="4SLj1$P_pQo" role="3clFbG">
                        <ref role="1Pybhc" to="dxuu:~JOptionPane" resolve="JOptionPane" />
                        <ref role="37wK5l" to="dxuu:~JOptionPane.showMessageDialog(java.awt.Component,java.lang.Object,java.lang.String,int)" resolve="showMessageDialog" />
                        <node concept="10Nm6u" id="4SLj1$P_pQp" role="37wK5m" />
                        <node concept="Xl_RD" id="4SLj1$P_pQq" role="37wK5m">
                          <property role="Xl_RC" value="El nodo seleccionado no pertenece a un sistema de clasificación." />
                        </node>
                        <node concept="Xl_RD" id="4SLj1$P_pQr" role="37wK5m">
                          <property role="Xl_RC" value="Analizar sistema de clasificación" />
                        </node>
                        <node concept="10M0yZ" id="4SLj1$P_pRX" role="37wK5m">
                          <ref role="1PxDUh" to="dxuu:~JOptionPane" resolve="JOptionPane" />
                          <ref role="3cqZAo" to="dxuu:~JOptionPane.ERROR_MESSAGE" resolve="ERROR_MESSAGE" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="4SLj1$P_pNn" role="3cqZAp" />
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$P_pNp" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$P_pNo" role="3cpWs9">
            <property role="TrG5h" value="model" />
            <node concept="3uibUv" id="4SLj1$P_pNq" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SModel" resolve="SModel" />
            </node>
            <node concept="2OqwBi" id="4SLj1$P_pQB" role="33vP2m">
              <node concept="37vLTw" id="4SLj1$P_pPi" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$P_pMN" resolve="system" />
              </node>
              <node concept="liA8E" id="4SLj1$P_pQC" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getModel()" resolve="getModel" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$P_pNs" role="3cqZAp">
          <node concept="3clFbC" id="4SLj1$P_pNt" role="3clFbw">
            <node concept="37vLTw" id="4SLj1$P_pNu" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$P_pNo" resolve="model" />
            </node>
            <node concept="10Nm6u" id="4SLj1$P_pNv" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="4SLj1$P_pNx" role="3clFbx">
            <node concept="3clFbF" id="4SLj1$P_pNy" role="3cqZAp">
              <node concept="2YIFZM" id="4SLj1$P_pPm" role="3clFbG">
                <ref role="1Pybhc" to="dxuu:~SwingUtilities" resolve="SwingUtilities" />
                <ref role="37wK5l" to="dxuu:~SwingUtilities.invokeLater(java.lang.Runnable)" resolve="invokeLater" />
                <node concept="1bVj0M" id="4SLj1$P_pPn" role="37wK5m">
                  <node concept="3clFbS" id="4SLj1$P_pPo" role="1bW5cS">
                    <node concept="3clFbF" id="4SLj1$P_pPp" role="3cqZAp">
                      <node concept="2YIFZM" id="4SLj1$P_pQF" role="3clFbG">
                        <ref role="1Pybhc" to="dxuu:~JOptionPane" resolve="JOptionPane" />
                        <ref role="37wK5l" to="dxuu:~JOptionPane.showMessageDialog(java.awt.Component,java.lang.Object,java.lang.String,int)" resolve="showMessageDialog" />
                        <node concept="10Nm6u" id="4SLj1$P_pQG" role="37wK5m" />
                        <node concept="Xl_RD" id="4SLj1$P_pQH" role="37wK5m">
                          <property role="Xl_RC" value="El sistema seleccionado ya no pertenece a un modelo abierto." />
                        </node>
                        <node concept="Xl_RD" id="4SLj1$P_pQI" role="37wK5m">
                          <property role="Xl_RC" value="Contexto no disponible" />
                        </node>
                        <node concept="10M0yZ" id="4SLj1$P_pS0" role="37wK5m">
                          <ref role="1PxDUh" to="dxuu:~JOptionPane" resolve="JOptionPane" />
                          <ref role="3cqZAo" to="dxuu:~JOptionPane.ERROR_MESSAGE" resolve="ERROR_MESSAGE" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="4SLj1$P_pNG" role="3cqZAp" />
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$P_pNI" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$P_pNH" role="3cpWs9">
            <property role="TrG5h" value="capturedRepository" />
            <node concept="3uibUv" id="4SLj1$P_pNJ" role="1tU5fm">
              <ref role="3uigEE" to="lui2:~SRepository" resolve="SRepository" />
            </node>
            <node concept="2OqwBi" id="4SLj1$P_pQU" role="33vP2m">
              <node concept="37vLTw" id="4SLj1$P_pPx" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$P_pNo" resolve="model" />
              </node>
              <node concept="liA8E" id="4SLj1$P_pQV" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SModel.getRepository()" resolve="getRepository" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$P_pNL" role="3cqZAp">
          <node concept="3clFbC" id="4SLj1$P_pNM" role="3clFbw">
            <node concept="37vLTw" id="4SLj1$P_pNN" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$P_pNH" resolve="capturedRepository" />
            </node>
            <node concept="10Nm6u" id="4SLj1$P_pNO" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="4SLj1$P_pNQ" role="3clFbx">
            <node concept="3clFbF" id="4SLj1$P_pNR" role="3cqZAp">
              <node concept="2YIFZM" id="4SLj1$P_pP_" role="3clFbG">
                <ref role="1Pybhc" to="dxuu:~SwingUtilities" resolve="SwingUtilities" />
                <ref role="37wK5l" to="dxuu:~SwingUtilities.invokeLater(java.lang.Runnable)" resolve="invokeLater" />
                <node concept="1bVj0M" id="4SLj1$P_pPA" role="37wK5m">
                  <node concept="3clFbS" id="4SLj1$P_pPB" role="1bW5cS">
                    <node concept="3clFbF" id="4SLj1$P_pPC" role="3cqZAp">
                      <node concept="2YIFZM" id="4SLj1$P_pQY" role="3clFbG">
                        <ref role="1Pybhc" to="dxuu:~JOptionPane" resolve="JOptionPane" />
                        <ref role="37wK5l" to="dxuu:~JOptionPane.showMessageDialog(java.awt.Component,java.lang.Object,java.lang.String,int)" resolve="showMessageDialog" />
                        <node concept="10Nm6u" id="4SLj1$P_pQZ" role="37wK5m" />
                        <node concept="Xl_RD" id="4SLj1$P_pR0" role="37wK5m">
                          <property role="Xl_RC" value="No hay un repositorio activo para el sistema seleccionado." />
                        </node>
                        <node concept="Xl_RD" id="4SLj1$P_pR1" role="37wK5m">
                          <property role="Xl_RC" value="Contexto no disponible" />
                        </node>
                        <node concept="10M0yZ" id="4SLj1$P_pS3" role="37wK5m">
                          <ref role="1PxDUh" to="dxuu:~JOptionPane" resolve="JOptionPane" />
                          <ref role="3cqZAo" to="dxuu:~JOptionPane.ERROR_MESSAGE" resolve="ERROR_MESSAGE" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="4SLj1$P_pO1" role="3cqZAp" />
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$P_pO3" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$P_pO2" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="capturedSystem" />
            <node concept="3uibUv" id="4SLj1$P_pO4" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="37vLTw" id="4SLj1$P_pO5" role="33vP2m">
              <ref role="3cqZAo" node="4SLj1$P_pMN" resolve="system" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$P_pO7" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$P_pO6" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="capturedName" />
            <node concept="3uibUv" id="4SLj1$P_pO8" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="2OqwBi" id="4SLj1$P_pRd" role="33vP2m">
              <node concept="37vLTw" id="4SLj1$P_pPK" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$P_pMN" resolve="system" />
              </node>
              <node concept="liA8E" id="4SLj1$P_pRe" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getName()" resolve="getName" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P_pOa" role="3cqZAp">
          <node concept="2YIFZM" id="4SLj1$P_pPO" role="3clFbG">
            <ref role="1Pybhc" to="dxuu:~SwingUtilities" resolve="SwingUtilities" />
            <ref role="37wK5l" to="dxuu:~SwingUtilities.invokeLater(java.lang.Runnable)" resolve="invokeLater" />
            <node concept="1bVj0M" id="4SLj1$P_pPP" role="37wK5m">
              <node concept="3clFbS" id="4SLj1$P_pPQ" role="1bW5cS">
                <node concept="3clFbF" id="4SLj1$P_pPR" role="3cqZAp">
                  <node concept="2OqwBi" id="4SLj1$P_pSn" role="3clFbG">
                    <node concept="2ShNRf" id="4SLj1$P_pRn" role="2Oq$k0">
                      <node concept="1pGfFk" id="4SLj1$P_pRy" role="2ShVmc">
                        <ref role="37wK5l" node="2sHQDGLsaap" resolve="SortingReasonerWindow" />
                        <node concept="37vLTw" id="4SLj1$P_pRz" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$P_pMI" resolve="project" />
                        </node>
                        <node concept="37vLTw" id="4SLj1$P_pR$" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$P_pO2" resolve="capturedSystem" />
                        </node>
                        <node concept="37vLTw" id="4SLj1$P_pR_" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$P_pNH" resolve="capturedRepository" />
                        </node>
                        <node concept="37vLTw" id="4SLj1$P_pRA" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$P_pO6" resolve="capturedName" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="4SLj1$P_pSo" role="2OqNvi">
                      <ref role="37wK5l" node="4SLj1$PsGA_" resolve="open" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="4SLj1$P_pOl" role="1B3o_S" />
      <node concept="3cqZAl" id="4SLj1$P_pOm" role="3clF45" />
    </node>
    <node concept="3clFb_" id="4SLj1$PsGA_" role="jymVt">
      <property role="TrG5h" value="open" />
      <node concept="3clFbS" id="4SLj1$PsGAA" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$PsGAC" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PsGAB" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="system" />
            <node concept="3uibUv" id="4SLj1$PsGAD" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="37vLTw" id="4SLj1$PsGAE" role="33vP2m">
              <ref role="3cqZAo" node="2sHQDGLkfq$" resolve="selected" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGAF" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGAG" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGAH" role="37vLTJ">
              <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsGKS" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$PsGX4" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JFrame.&lt;init&gt;(java.lang.String)" resolve="JFrame" />
                <node concept="3cpWs3" id="4SLj1$PsGX5" role="37wK5m">
                  <node concept="Xl_RD" id="4SLj1$PsGX6" role="3uHU7B">
                    <property role="Xl_RC" value="Analizar sistema de clasificación — " />
                  </node>
                  <node concept="37vLTw" id="4SLj1$PsGX7" role="3uHU7w">
                    <ref role="3cqZAo" node="2sHQDGLqM4d" resolve="systemName" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGAM" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsHZA" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGXa" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
            </node>
            <node concept="liA8E" id="4SLj1$PsHZB" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JFrame.setDefaultCloseOperation(int)" resolve="setDefaultCloseOperation" />
              <node concept="10M0yZ" id="4SLj1$PsITa" role="37wK5m">
                <ref role="1PxDUh" to="dxuu:~JFrame" resolve="JFrame" />
                <ref role="3cqZAo" to="dxuu:~WindowConstants.DISPOSE_ON_CLOSE" resolve="DISPOSE_ON_CLOSE" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGAP" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsHZY" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGXf" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
            </node>
            <node concept="liA8E" id="4SLj1$PsHZZ" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JFrame.setLayout(java.awt.LayoutManager)" resolve="setLayout" />
              <node concept="2ShNRf" id="4SLj1$PsITb" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$PsITn" role="2ShVmc">
                  <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                  <node concept="3cmrfG" id="4SLj1$PsITo" role="37wK5m">
                    <property role="3cmrfH" value="10" />
                  </node>
                  <node concept="3cmrfG" id="4SLj1$PsITp" role="37wK5m">
                    <property role="3cmrfH" value="10" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$PsGAV" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PsGAU" role="3cpWs9">
            <property role="TrG5h" value="top" />
            <node concept="3uibUv" id="4SLj1$PsGAW" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsGXk" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$PsGXI" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$PsI03" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$PsI06" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~GridBagLayout.&lt;init&gt;()" resolve="GridBagLayout" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGAZ" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsI0q" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGXM" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGAU" resolve="top" />
            </node>
            <node concept="liA8E" id="4SLj1$PsI0r" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="4SLj1$PsITs" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createEmptyBorder(int,int,int,int)" resolve="createEmptyBorder" />
                <node concept="3cmrfG" id="4SLj1$PsITt" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
                <node concept="3cmrfG" id="4SLj1$PsITu" role="37wK5m">
                  <property role="3cmrfH" value="14" />
                </node>
                <node concept="3cmrfG" id="4SLj1$PsITv" role="37wK5m">
                  <property role="3cmrfH" value="4" />
                </node>
                <node concept="3cmrfG" id="4SLj1$PsITw" role="37wK5m">
                  <property role="3cmrfH" value="14" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$PsGB7" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PsGB6" role="3cpWs9">
            <property role="TrG5h" value="c" />
            <node concept="3uibUv" id="4SLj1$PsGB8" role="1tU5fm">
              <ref role="3uigEE" to="z60i:~GridBagConstraints" resolve="GridBagConstraints" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsGXT" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$PsGXW" role="2ShVmc">
                <ref role="37wK5l" to="z60i:~GridBagConstraints.&lt;init&gt;()" resolve="GridBagConstraints" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGBa" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGBb" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsGY0" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsGXZ" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsGY1" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.insets" resolve="insets" />
              </node>
            </node>
            <node concept="2ShNRf" id="4SLj1$PsGY2" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$PsGYe" role="2ShVmc">
                <ref role="37wK5l" to="z60i:~Insets.&lt;init&gt;(int,int,int,int)" resolve="Insets" />
                <node concept="3cmrfG" id="4SLj1$PsGYf" role="37wK5m">
                  <property role="3cmrfH" value="3" />
                </node>
                <node concept="3cmrfG" id="4SLj1$PsGYg" role="37wK5m">
                  <property role="3cmrfH" value="5" />
                </node>
                <node concept="3cmrfG" id="4SLj1$PsGYh" role="37wK5m">
                  <property role="3cmrfH" value="3" />
                </node>
                <node concept="3cmrfG" id="4SLj1$PsGYi" role="37wK5m">
                  <property role="3cmrfH" value="5" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGBi" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGBj" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsGYm" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsGYl" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsGYn" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.anchor" resolve="anchor" />
              </node>
            </node>
            <node concept="10M0yZ" id="4SLj1$PsGYq" role="37vLTx">
              <ref role="1PxDUh" to="z60i:~GridBagConstraints" resolve="GridBagConstraints" />
              <ref role="3cqZAo" to="z60i:~GridBagConstraints.WEST" resolve="WEST" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGBm" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGBn" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsGYu" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsGYt" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsGYv" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridx" resolve="gridx" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGBp" role="37vLTx">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGBq" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGBr" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsGYz" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsGYy" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsGY$" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridy" resolve="gridy" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGBt" role="37vLTx">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGBu" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsI0V" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGYB" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGAU" resolve="top" />
            </node>
            <node concept="liA8E" id="4SLj1$PsI0W" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="2ShNRf" id="4SLj1$PsITx" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$PsJ5A" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                  <node concept="Xl_RD" id="4SLj1$PsJ5B" role="37wK5m">
                    <property role="Xl_RC" value="Sistema:" />
                  </node>
                </node>
              </node>
              <node concept="37vLTw" id="4SLj1$PsI0Z" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGBz" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGB$" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsGYJ" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsGYI" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsGYK" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridx" resolve="gridx" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGBA" role="37vLTx">
              <property role="3cmrfH" value="1" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGBB" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGBC" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsGYO" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsGYN" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsGYP" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.weightx" resolve="weightx" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGBE" role="37vLTx">
              <property role="3cmrfH" value="1" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGBF" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGBG" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsGYT" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsGYS" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsGYU" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.fill" resolve="fill" />
              </node>
            </node>
            <node concept="10M0yZ" id="4SLj1$PsGYX" role="37vLTx">
              <ref role="1PxDUh" to="z60i:~GridBagConstraints" resolve="GridBagConstraints" />
              <ref role="3cqZAo" to="z60i:~GridBagConstraints.HORIZONTAL" resolve="HORIZONTAL" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$PsGBK" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PsGBJ" role="3cpWs9">
            <property role="TrG5h" value="selectedSystem" />
            <node concept="3uibUv" id="4SLj1$PsGBL" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsGYY" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$PsGZo" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                <node concept="37vLTw" id="4SLj1$PsGZp" role="37wK5m">
                  <ref role="3cqZAo" node="2sHQDGLqM4d" resolve="systemName" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGBO" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsI1l" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGZs" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGBJ" resolve="selectedSystem" />
            </node>
            <node concept="liA8E" id="4SLj1$PsI1m" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setFont(java.awt.Font)" resolve="setFont" />
              <node concept="2OqwBi" id="4SLj1$PsK31" role="37wK5m">
                <node concept="2OqwBi" id="4SLj1$PsK0u" role="2Oq$k0">
                  <node concept="37vLTw" id="4SLj1$PsJ5M" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$PsGBJ" resolve="selectedSystem" />
                  </node>
                  <node concept="liA8E" id="4SLj1$PsK0v" role="2OqNvi">
                    <ref role="37wK5l" to="z60i:~Component.getFont()" resolve="getFont" />
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$PsK32" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Font.deriveFont(int)" resolve="deriveFont" />
                  <node concept="10M0yZ" id="4SLj1$PsK33" role="37wK5m">
                    <ref role="1PxDUh" to="z60i:~Font" resolve="Font" />
                    <ref role="3cqZAo" to="z60i:~Font.BOLD" resolve="BOLD" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGBT" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsI1O" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGZz" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGAU" resolve="top" />
            </node>
            <node concept="liA8E" id="4SLj1$PsI1P" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$PsI1Q" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PsGBJ" resolve="selectedSystem" />
              </node>
              <node concept="37vLTw" id="4SLj1$PsI1R" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGBX" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGBY" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsGZE" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsGZD" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsGZF" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridy" resolve="gridy" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGC0" role="37vLTx">
              <property role="3cmrfH" value="1" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGC1" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGC2" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsGZJ" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsGZI" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsGZK" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridx" resolve="gridx" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGC4" role="37vLTx">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGC5" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGC6" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsGZO" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsGZN" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsGZP" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.weightx" resolve="weightx" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGC8" role="37vLTx">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGC9" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGCa" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsGZT" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsGZS" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsGZU" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.fill" resolve="fill" />
              </node>
            </node>
            <node concept="10M0yZ" id="4SLj1$PsGZX" role="37vLTx">
              <ref role="1PxDUh" to="z60i:~GridBagConstraints" resolve="GridBagConstraints" />
              <ref role="3cqZAo" to="z60i:~GridBagConstraints.NONE" resolve="NONE" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGCd" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsI2i" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsH00" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGAU" resolve="top" />
            </node>
            <node concept="liA8E" id="4SLj1$PsI2j" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="2ShNRf" id="4SLj1$PsJ5R" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$PsJhW" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                  <node concept="Xl_RD" id="4SLj1$PsJhX" role="37wK5m">
                    <property role="Xl_RC" value="Cardinalidad del universo:" />
                  </node>
                </node>
              </node>
              <node concept="37vLTw" id="4SLj1$PsI2m" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGCi" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGCj" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsH08" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsH07" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsH09" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridx" resolve="gridx" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGCl" role="37vLTx">
              <property role="3cmrfH" value="1" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGCm" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGCn" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsH0d" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsH0c" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsH0e" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.weightx" resolve="weightx" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGCp" role="37vLTx">
              <property role="3cmrfH" value="1" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGCq" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGCr" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsH0i" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsH0h" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsH0j" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.fill" resolve="fill" />
              </node>
            </node>
            <node concept="10M0yZ" id="4SLj1$PsH0m" role="37vLTx">
              <ref role="1PxDUh" to="z60i:~GridBagConstraints" resolve="GridBagConstraints" />
              <ref role="3cqZAo" to="z60i:~GridBagConstraints.HORIZONTAL" resolve="HORIZONTAL" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGCu" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGCv" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGCw" role="37vLTJ">
              <ref role="3cqZAo" node="2sHQDGLkfr0" resolve="snapshotNotice" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsH0n" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$PsHcs" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                <node concept="Xl_RD" id="4SLj1$PsHct" role="37wK5m">
                  <property role="Xl_RC" value="Se calculará al capturar la instantánea." />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGCz" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsI2P" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHcw" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfr0" resolve="snapshotNotice" />
            </node>
            <node concept="liA8E" id="4SLj1$PsI2Q" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setToolTipText(java.lang.String)" resolve="setToolTipText" />
              <node concept="Xl_RD" id="4SLj1$PsI2R" role="37wK5m">
                <property role="Xl_RC" value="Los resultados corresponden a la instantánea capturada al iniciar el análisis." />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGCA" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsI3i" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHc_" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGAU" resolve="top" />
            </node>
            <node concept="liA8E" id="4SLj1$PsI3j" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$PsI3k" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLkfr0" resolve="snapshotNotice" />
              </node>
              <node concept="37vLTw" id="4SLj1$PsI3l" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$PsGCF" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PsGCE" role="3cpWs9">
            <property role="TrG5h" value="options" />
            <node concept="3uibUv" id="4SLj1$PsGCG" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsHcD" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$PsHd3" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$PsI3m" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$PsI3D" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~FlowLayout.&lt;init&gt;(int,int,int)" resolve="FlowLayout" />
                    <node concept="10M0yZ" id="4SLj1$PsJi0" role="37wK5m">
                      <ref role="1PxDUh" to="z60i:~FlowLayout" resolve="FlowLayout" />
                      <ref role="3cqZAo" to="z60i:~FlowLayout.LEFT" resolve="LEFT" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$PsI3F" role="37wK5m">
                      <property role="3cmrfH" value="6" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$PsI3G" role="37wK5m">
                      <property role="3cmrfH" value="0" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGCM" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsI40" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHda" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGCE" resolve="options" />
            </node>
            <node concept="liA8E" id="4SLj1$PsI41" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="4SLj1$PsJi3" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createTitledBorder(java.lang.String)" resolve="createTitledBorder" />
                <node concept="Xl_RD" id="4SLj1$PsJi4" role="37wK5m">
                  <property role="Xl_RC" value="Presupuestos" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGCQ" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsI4u" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHdg" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGCE" resolve="options" />
            </node>
            <node concept="liA8E" id="4SLj1$PsI4v" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="2ShNRf" id="4SLj1$PsJi5" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$PsJua" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                  <node concept="Xl_RD" id="4SLj1$PsJub" role="37wK5m">
                    <property role="Xl_RC" value="Máximo de asignaciones:" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGCU" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGCV" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGCW" role="37vLTJ">
              <ref role="3cqZAo" node="2sHQDGLkfqO" resolve="assignmentBudget" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsHdk" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$PsHjB" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JTextField.&lt;init&gt;(java.lang.String,int)" resolve="JTextField" />
                <node concept="Xl_RD" id="4SLj1$PsHjC" role="37wK5m">
                  <property role="Xl_RC" value="100000" />
                </node>
                <node concept="3cmrfG" id="4SLj1$PsHjD" role="37wK5m">
                  <property role="3cmrfH" value="9" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGD0" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsI58" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHjG" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfqO" resolve="assignmentBudget" />
            </node>
            <node concept="liA8E" id="4SLj1$PsI59" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setToolTipText(java.lang.String)" resolve="setToolTipText" />
              <node concept="Xl_RD" id="4SLj1$PsI5a" role="37wK5m">
                <property role="Xl_RC" value="Número entero no negativo." />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGD3" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsI5_" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHjL" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGCE" resolve="options" />
            </node>
            <node concept="liA8E" id="4SLj1$PsI5A" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$PsI5B" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLkfqO" resolve="assignmentBudget" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGD6" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsI62" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHjQ" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGCE" resolve="options" />
            </node>
            <node concept="liA8E" id="4SLj1$PsI63" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="2ShNRf" id="4SLj1$PsJuc" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$PsJEh" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                  <node concept="Xl_RD" id="4SLj1$PsJEi" role="37wK5m">
                    <property role="Xl_RC" value="Máximo de contraejemplos:" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGDa" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGDb" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGDc" role="37vLTJ">
              <ref role="3cqZAo" node="2sHQDGLkfqS" resolve="witnessLimit" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsHjU" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$PsHkc" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JSpinner.&lt;init&gt;(javax.swing.SpinnerModel)" resolve="JSpinner" />
                <node concept="2ShNRf" id="4SLj1$PsI66" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$PsIEg" role="2ShVmc">
                    <ref role="37wK5l" to="dxuu:~SpinnerNumberModel.&lt;init&gt;(int,int,int,int)" resolve="SpinnerNumberModel" />
                    <node concept="3cmrfG" id="4SLj1$PsIEh" role="37wK5m">
                      <property role="3cmrfH" value="20" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$PsIEi" role="37wK5m">
                      <property role="3cmrfH" value="0" />
                    </node>
                    <node concept="10M0yZ" id="4SLj1$PsJEl" role="37wK5m">
                      <ref role="1PxDUh" to="wyt6:~Integer" resolve="Integer" />
                      <ref role="3cqZAo" to="wyt6:~Integer.MAX_VALUE" resolve="MAX_VALUE" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$PsIEk" role="37wK5m">
                      <property role="3cmrfH" value="1" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGDj" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIEM" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHkk" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfqS" resolve="witnessLimit" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIEN" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setToolTipText(java.lang.String)" resolve="setToolTipText" />
              <node concept="Xl_RD" id="4SLj1$PsIEO" role="37wK5m">
                <property role="Xl_RC" value="Número entero no negativo; cero no almacena testigos." />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGDm" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIFf" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHkp" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGCE" resolve="options" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIFg" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$PsIFh" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLkfqS" resolve="witnessLimit" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGDp" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGDq" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsHkv" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsHku" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsHkw" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridx" resolve="gridx" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGDs" role="37vLTx">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGDt" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGDu" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsHk$" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsHkz" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsHk_" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridy" resolve="gridy" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGDw" role="37vLTx">
              <property role="3cmrfH" value="2" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGDx" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGDy" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsHkD" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsHkC" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsHkE" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridwidth" resolve="gridwidth" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGD$" role="37vLTx">
              <property role="3cmrfH" value="2" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGD_" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGDA" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsHkI" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsHkH" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsHkJ" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.weightx" resolve="weightx" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PsGDC" role="37vLTx">
              <property role="3cmrfH" value="1" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGDD" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGDE" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PsHkN" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$PsHkM" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$PsHkO" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.fill" resolve="fill" />
              </node>
            </node>
            <node concept="10M0yZ" id="4SLj1$PsHkR" role="37vLTx">
              <ref role="1PxDUh" to="z60i:~GridBagConstraints" resolve="GridBagConstraints" />
              <ref role="3cqZAo" to="z60i:~GridBagConstraints.HORIZONTAL" resolve="HORIZONTAL" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGDH" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIFG" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHkU" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGAU" resolve="top" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIFH" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$PsIFI" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PsGCE" resolve="options" />
              </node>
              <node concept="37vLTw" id="4SLj1$PsIFJ" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PsGB6" resolve="c" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGDL" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIGa" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHl0" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIGb" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$PsIGc" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PsGAU" resolve="top" />
              </node>
              <node concept="10M0yZ" id="4SLj1$PsJEo" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$PsGDQ" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PsGDP" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="tabs" />
            <node concept="3uibUv" id="4SLj1$PsGDR" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JTabbedPane" resolve="JTabbedPane" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsHl4" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$PsHlb" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JTabbedPane.&lt;init&gt;()" resolve="JTabbedPane" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGDT" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGDU" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGDV" role="37vLTJ">
              <ref role="3cqZAo" node="2sHQDGLkfr8" resolve="overviewPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsHlc" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$PsHlA" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$PsIGe" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$PsIGq" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                    <node concept="3cmrfG" id="4SLj1$PsIGr" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$PsIGs" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGE0" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIGX" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHlG" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfr8" resolve="overviewPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIGY" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="1rXfSq" id="4SLj1$PsIGZ" role="37wK5m">
                <ref role="37wK5l" node="4SLj1$P2ihs" resolve="stateHeader" />
              </node>
              <node concept="10M0yZ" id="4SLj1$PsJEr" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGE4" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIHx" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHlM" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfr8" resolve="overviewPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIHy" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="1rXfSq" id="4SLj1$PsIHz" role="37wK5m">
                <ref role="37wK5l" node="4SLj1$P2WNI" resolve="emptyText" />
                <node concept="Xl_RD" id="4SLj1$PsIH$" role="37wK5m">
                  <property role="Xl_RC" value="Ejecute un análisis para ver el resumen." />
                </node>
              </node>
              <node concept="10M0yZ" id="4SLj1$PsJEu" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGE9" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIHL" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHlT" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGDP" resolve="tabs" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIHM" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTabbedPane.addTab(java.lang.String,java.awt.Component)" resolve="addTab" />
              <node concept="Xl_RD" id="4SLj1$PsIHN" role="37wK5m">
                <property role="Xl_RC" value="Resumen" />
              </node>
              <node concept="37vLTw" id="4SLj1$PsIHO" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLkfr8" resolve="overviewPanel" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGEd" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsII0" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHlZ" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGDP" resolve="tabs" />
            </node>
            <node concept="liA8E" id="4SLj1$PsII1" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTabbedPane.addTab(java.lang.String,java.awt.Component)" resolve="addTab" />
              <node concept="Xl_RD" id="4SLj1$PsII2" role="37wK5m">
                <property role="Xl_RC" value="Contraejemplos" />
              </node>
              <node concept="1rXfSq" id="4SLj1$PsII3" role="37wK5m">
                <ref role="37wK5l" node="4SLj1$P2WNI" resolve="emptyText" />
                <node concept="Xl_RD" id="4SLj1$PsII4" role="37wK5m">
                  <property role="Xl_RC" value="Aún no se ha ejecutado ningún análisis." />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGEi" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIIg" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHm6" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGDP" resolve="tabs" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIIh" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTabbedPane.addTab(java.lang.String,java.awt.Component)" resolve="addTab" />
              <node concept="Xl_RD" id="4SLj1$PsIIi" role="37wK5m">
                <property role="Xl_RC" value="Reglas" />
              </node>
              <node concept="1rXfSq" id="4SLj1$PsIIj" role="37wK5m">
                <ref role="37wK5l" node="4SLj1$P2WNI" resolve="emptyText" />
                <node concept="Xl_RD" id="4SLj1$PsIIk" role="37wK5m">
                  <property role="Xl_RC" value="Aún no se ha ejecutado ningún análisis." />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGEn" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIIw" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHmd" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGDP" resolve="tabs" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIIx" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTabbedPane.addTab(java.lang.String,java.awt.Component)" resolve="addTab" />
              <node concept="Xl_RD" id="4SLj1$PsIIy" role="37wK5m">
                <property role="Xl_RC" value="Zonas" />
              </node>
              <node concept="1rXfSq" id="4SLj1$PsIIz" role="37wK5m">
                <ref role="37wK5l" node="4SLj1$P2WNI" resolve="emptyText" />
                <node concept="Xl_RD" id="4SLj1$PsII$" role="37wK5m">
                  <property role="Xl_RC" value="Aún no se ha ejecutado ningún análisis." />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGEs" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIIK" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHmk" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGDP" resolve="tabs" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIIL" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTabbedPane.addTab(java.lang.String,java.awt.Component)" resolve="addTab" />
              <node concept="Xl_RD" id="4SLj1$PsIIM" role="37wK5m">
                <property role="Xl_RC" value="Solapamientos" />
              </node>
              <node concept="1rXfSq" id="4SLj1$PsIIN" role="37wK5m">
                <ref role="37wK5l" node="4SLj1$P2WNI" resolve="emptyText" />
                <node concept="Xl_RD" id="4SLj1$PsIIO" role="37wK5m">
                  <property role="Xl_RC" value="Aún no se ha ejecutado ningún análisis." />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGEx" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGEy" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGEz" role="37vLTJ">
              <ref role="3cqZAo" node="2sHQDGLkfrc" resolve="simulationPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsHmp" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$PsHmN" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$PsIIP" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$PsIIS" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;()" resolve="BorderLayout" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGEA" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIJp" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHmR" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfrc" resolve="simulationPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIJq" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="1rXfSq" id="4SLj1$PsIJr" role="37wK5m">
                <ref role="37wK5l" node="4SLj1$P2WNI" resolve="emptyText" />
                <node concept="Xl_RD" id="4SLj1$PsIJs" role="37wK5m">
                  <property role="Xl_RC" value="Ejecute un análisis para capturar una instantánea y clasificar asignaciones individuales." />
                </node>
              </node>
              <node concept="10M0yZ" id="4SLj1$PsJEx" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGEF" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIJD" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHmY" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGDP" resolve="tabs" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIJE" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTabbedPane.addTab(java.lang.String,java.awt.Component)" resolve="addTab" />
              <node concept="Xl_RD" id="4SLj1$PsIJF" role="37wK5m">
                <property role="Xl_RC" value="Simulación" />
              </node>
              <node concept="2ShNRf" id="4SLj1$PsJEy" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$PsJYL" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
                  <node concept="37vLTw" id="4SLj1$PsJYM" role="37wK5m">
                    <ref role="3cqZAo" node="2sHQDGLkfrc" resolve="simulationPanel" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGEK" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIK8" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHn5" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIK9" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$PsIKa" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PsGDP" resolve="tabs" />
              </node>
              <node concept="10M0yZ" id="4SLj1$PsJYP" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$PsGEP" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PsGEO" role="3cpWs9">
            <property role="TrG5h" value="bottom" />
            <node concept="3uibUv" id="4SLj1$PsGEQ" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsHn9" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$PsHnz" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$PsIKc" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$PsIKo" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                    <node concept="3cmrfG" id="4SLj1$PsIKp" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$PsIKq" role="37wK5m">
                      <property role="3cmrfH" value="4" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGEV" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIKI" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHnD" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGEO" resolve="bottom" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIKJ" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="4SLj1$PsJYS" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createEmptyBorder(int,int,int,int)" resolve="createEmptyBorder" />
                <node concept="3cmrfG" id="4SLj1$PsJYT" role="37wK5m">
                  <property role="3cmrfH" value="4" />
                </node>
                <node concept="3cmrfG" id="4SLj1$PsJYU" role="37wK5m">
                  <property role="3cmrfH" value="14" />
                </node>
                <node concept="3cmrfG" id="4SLj1$PsJYV" role="37wK5m">
                  <property role="3cmrfH" value="10" />
                </node>
                <node concept="3cmrfG" id="4SLj1$PsJYW" role="37wK5m">
                  <property role="3cmrfH" value="14" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGF2" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGF3" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGF4" role="37vLTJ">
              <ref role="3cqZAo" node="2sHQDGLkfqW" resolve="runStatus" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsHnK" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$PsHzP" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                <node concept="Xl_RD" id="4SLj1$PsHzQ" role="37wK5m">
                  <property role="Xl_RC" value="Listo" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$PsGF8" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PsGF7" role="3cpWs9">
            <property role="TrG5h" value="buttons" />
            <node concept="3uibUv" id="4SLj1$PsGF9" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsHzR" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$PsH$h" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$PsIKP" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$PsIL8" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~FlowLayout.&lt;init&gt;(int,int,int)" resolve="FlowLayout" />
                    <node concept="10M0yZ" id="4SLj1$PsJYZ" role="37wK5m">
                      <ref role="1PxDUh" to="z60i:~FlowLayout" resolve="FlowLayout" />
                      <ref role="3cqZAo" to="z60i:~FlowLayout.RIGHT" resolve="RIGHT" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$PsILa" role="37wK5m">
                      <property role="3cmrfH" value="6" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$PsILb" role="37wK5m">
                      <property role="3cmrfH" value="0" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$PsGFg" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PsGFf" role="3cpWs9">
            <property role="TrG5h" value="analyzeButton" />
            <node concept="3uibUv" id="4SLj1$PsGFh" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JButton" resolve="JButton" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsH$m" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$PsHKo" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JButton.&lt;init&gt;(java.lang.String)" resolve="JButton" />
                <node concept="Xl_RD" id="4SLj1$PsHKp" role="37wK5m">
                  <property role="Xl_RC" value="Analizar" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGFk" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$PsGFl" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsGFm" role="37vLTJ">
              <ref role="3cqZAo" node="2sHQDGLkfqK" resolve="cancelButton" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PsHKq" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$PsHWs" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JButton.&lt;init&gt;(java.lang.String)" resolve="JButton" />
                <node concept="Xl_RD" id="4SLj1$PsHWt" role="37wK5m">
                  <property role="Xl_RC" value="Cancelar" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGFp" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsILD" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHWw" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfqK" resolve="cancelButton" />
            </node>
            <node concept="liA8E" id="4SLj1$PsILE" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~AbstractButton.setEnabled(boolean)" resolve="setEnabled" />
              <node concept="3clFbT" id="4SLj1$PsILF" role="37wK5m" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGFs" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIMf" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHW_" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGFf" resolve="analyzeButton" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIMg" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setToolTipText(java.lang.String)" resolve="setToolTipText" />
              <node concept="Xl_RD" id="4SLj1$PsIMh" role="37wK5m">
                <property role="Xl_RC" value="Capturar una instantánea válida e iniciar el análisis." />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGFv" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIMV" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHWE" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfqK" resolve="cancelButton" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIMW" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setToolTipText(java.lang.String)" resolve="setToolTipText" />
              <node concept="Xl_RD" id="4SLj1$PsIMX" role="37wK5m">
                <property role="Xl_RC" value="Solicitar cancelación cooperativa entre asignaciones." />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGFy" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsINo" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHWJ" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGF7" resolve="buttons" />
            </node>
            <node concept="liA8E" id="4SLj1$PsINp" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$PsINq" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PsGFf" resolve="analyzeButton" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGF_" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsINP" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHWO" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGF7" resolve="buttons" />
            </node>
            <node concept="liA8E" id="4SLj1$PsINQ" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$PsINR" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLkfqK" resolve="cancelButton" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGFC" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIOi" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHWT" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGEO" resolve="bottom" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIOj" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$PsIOk" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLkfqW" resolve="runStatus" />
              </node>
              <node concept="10M0yZ" id="4SLj1$PsJZ2" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGFG" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIOK" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHWZ" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGEO" resolve="bottom" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIOL" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$PsIOM" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PsGF7" resolve="buttons" />
              </node>
              <node concept="10M0yZ" id="4SLj1$PsJZ5" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.EAST" resolve="EAST" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGFK" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIPe" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHX5" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIPf" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$PsIPg" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PsGEO" resolve="bottom" />
              </node>
              <node concept="10M0yZ" id="4SLj1$PsJZ8" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.SOUTH" resolve="SOUTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGFO" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIP$" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHXb" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PsGFf" resolve="analyzeButton" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIP_" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~AbstractButton.addActionListener(java.awt.event.ActionListener)" resolve="addActionListener" />
              <node concept="1bVj0M" id="4SLj1$PsIPA" role="37wK5m">
                <node concept="37vLTG" id="4SLj1$PsIPB" role="1bW2Oz">
                  <property role="TrG5h" value="e" />
                  <node concept="3VYd8j" id="4SLj1$PsIPC" role="1tU5fm" />
                </node>
                <node concept="3clFbS" id="4SLj1$PsIPD" role="1bW5cS">
                  <node concept="3clFbF" id="4SLj1$PsIPE" role="3cqZAp">
                    <node concept="1rXfSq" id="4SLj1$PsIPF" role="3clFbG">
                      <ref role="37wK5l" node="4SLj1$PBwbd" resolve="startAnalysis" />
                      <node concept="37vLTw" id="4SLj1$PsIPG" role="37wK5m">
                        <ref role="3cqZAo" node="4SLj1$PsGAB" resolve="system" />
                      </node>
                      <node concept="37vLTw" id="4SLj1$PsIPH" role="37wK5m">
                        <ref role="3cqZAo" node="4SLj1$PsGDP" resolve="tabs" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGFY" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIQ6" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHXn" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfqK" resolve="cancelButton" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIQ7" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~AbstractButton.addActionListener(java.awt.event.ActionListener)" resolve="addActionListener" />
              <node concept="1bVj0M" id="4SLj1$PsIQ8" role="37wK5m">
                <node concept="37vLTG" id="4SLj1$PsIQ9" role="1bW2Oz">
                  <property role="TrG5h" value="e" />
                  <node concept="3VYd8j" id="4SLj1$PsIQa" role="1tU5fm" />
                </node>
                <node concept="3clFbS" id="4SLj1$PsIQb" role="1bW5cS">
                  <node concept="3clFbF" id="4SLj1$PsIQc" role="3cqZAp">
                    <node concept="1rXfSq" id="4SLj1$PsIQd" role="3clFbG">
                      <ref role="37wK5l" node="4SLj1$P3D2_" resolve="cancelAnalysis" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGG6" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIQ_" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHXx" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIQA" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Window.addWindowListener(java.awt.event.WindowListener)" resolve="addWindowListener" />
              <node concept="2ShNRf" id="4SLj1$PsIQB" role="37wK5m">
                <node concept="YeOm9" id="4SLj1$PsIQC" role="2ShVmc">
                  <node concept="1Y3b0j" id="4SLj1$PsIQD" role="YeSDq">
                    <ref role="1Y3XeK" to="hyam:~WindowAdapter" resolve="WindowAdapter" />
                    <ref role="37wK5l" to="hyam:~WindowAdapter.&lt;init&gt;()" resolve="WindowAdapter" />
                    <node concept="3clFb_" id="4SLj1$PsIQE" role="jymVt">
                      <property role="TrG5h" value="windowClosing" />
                      <node concept="37vLTG" id="4SLj1$PsIQF" role="3clF46">
                        <property role="TrG5h" value="e" />
                        <node concept="3uibUv" id="4SLj1$PsIQG" role="1tU5fm">
                          <ref role="3uigEE" to="hyam:~WindowEvent" resolve="WindowEvent" />
                        </node>
                      </node>
                      <node concept="3clFbS" id="4SLj1$PsIQH" role="3clF47">
                        <node concept="3clFbF" id="4SLj1$PsIQI" role="3cqZAp">
                          <node concept="37vLTI" id="4SLj1$PsIQJ" role="3clFbG">
                            <node concept="37vLTw" id="4SLj1$PsIQK" role="37vLTJ">
                              <ref role="3cqZAo" node="2sHQDGLkfro" resolve="closed" />
                            </node>
                            <node concept="3clFbT" id="4SLj1$PsIQL" role="37vLTx">
                              <property role="3clFbU" value="true" />
                            </node>
                          </node>
                        </node>
                        <node concept="3clFbF" id="4SLj1$PsIQM" role="3cqZAp">
                          <node concept="1rXfSq" id="4SLj1$PsIQN" role="3clFbG">
                            <ref role="37wK5l" node="4SLj1$P3D2_" resolve="cancelAnalysis" />
                          </node>
                        </node>
                      </node>
                      <node concept="3Tm1VV" id="4SLj1$PsIQO" role="1B3o_S" />
                      <node concept="3cqZAl" id="4SLj1$PsIQP" role="3clF45" />
                    </node>
                    <node concept="3clFb_" id="4SLj1$PsIQQ" role="jymVt">
                      <property role="TrG5h" value="windowClosed" />
                      <node concept="37vLTG" id="4SLj1$PsIQR" role="3clF46">
                        <property role="TrG5h" value="e" />
                        <node concept="3uibUv" id="4SLj1$PsIQS" role="1tU5fm">
                          <ref role="3uigEE" to="hyam:~WindowEvent" resolve="WindowEvent" />
                        </node>
                      </node>
                      <node concept="3clFbS" id="4SLj1$PsIQT" role="3clF47">
                        <node concept="3clFbF" id="4SLj1$PsIQU" role="3cqZAp">
                          <node concept="37vLTI" id="4SLj1$PsIQV" role="3clFbG">
                            <node concept="37vLTw" id="4SLj1$PsIQW" role="37vLTJ">
                              <ref role="3cqZAo" node="2sHQDGLkfro" resolve="closed" />
                            </node>
                            <node concept="3clFbT" id="4SLj1$PsIQX" role="37vLTx">
                              <property role="3clFbU" value="true" />
                            </node>
                          </node>
                        </node>
                        <node concept="3clFbF" id="4SLj1$PsIQY" role="3cqZAp">
                          <node concept="1rXfSq" id="4SLj1$PsIQZ" role="3clFbG">
                            <ref role="37wK5l" node="4SLj1$P3D2_" resolve="cancelAnalysis" />
                          </node>
                        </node>
                      </node>
                      <node concept="3Tm1VV" id="4SLj1$PsIR0" role="1B3o_S" />
                      <node concept="3cqZAl" id="4SLj1$PsIR1" role="3clF45" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$PsGGz" role="3cqZAp">
          <node concept="3y3z36" id="4SLj1$PsGG$" role="3clFbw">
            <node concept="37vLTw" id="4SLj1$PsGG_" role="3uHU7B">
              <ref role="3cqZAo" node="2sHQDGLkfqw" resolve="project" />
            </node>
            <node concept="10Nm6u" id="4SLj1$PsGGA" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="4SLj1$PsGGC" role="3clFbx">
            <node concept="3clFbF" id="4SLj1$PsGGD" role="3cqZAp">
              <node concept="2YIFZM" id="4SLj1$PsHY0" role="3clFbG">
                <ref role="1Pybhc" to="zn9m:~Disposer" resolve="Disposer" />
                <ref role="37wK5l" to="zn9m:~Disposer.register(com.intellij.openapi.Disposable,com.intellij.openapi.Disposable)" resolve="register" />
                <node concept="37vLTw" id="4SLj1$PsHY1" role="37wK5m">
                  <ref role="3cqZAo" node="2sHQDGLkfqw" resolve="project" />
                </node>
                <node concept="2ShNRf" id="4SLj1$PsHY2" role="37wK5m">
                  <node concept="YeOm9" id="4SLj1$PsHY3" role="2ShVmc">
                    <node concept="1Y3b0j" id="4SLj1$PsHY4" role="YeSDq">
                      <ref role="1Y3XeK" to="v23q:~Disposable" resolve="Disposable" />
                      <ref role="37wK5l" to="wyt6:~Object.&lt;init&gt;()" resolve="Object" />
                      <node concept="3clFb_" id="4SLj1$PsHY5" role="jymVt">
                        <property role="TrG5h" value="dispose" />
                        <node concept="3clFbS" id="4SLj1$PsHY6" role="3clF47">
                          <node concept="3clFbF" id="4SLj1$PsHY7" role="3cqZAp">
                            <node concept="37vLTI" id="4SLj1$PsHY8" role="3clFbG">
                              <node concept="37vLTw" id="4SLj1$PsHY9" role="37vLTJ">
                                <ref role="3cqZAo" node="2sHQDGLkfro" resolve="closed" />
                              </node>
                              <node concept="3clFbT" id="4SLj1$PsHYa" role="37vLTx">
                                <property role="3clFbU" value="true" />
                              </node>
                            </node>
                          </node>
                          <node concept="3cpWs8" id="4SLj1$PsHYb" role="3cqZAp">
                            <node concept="3cpWsn" id="4SLj1$PsHYc" role="3cpWs9">
                              <property role="TrG5h" value="pending" />
                              <node concept="3uibUv" id="4SLj1$PsHYd" role="1tU5fm">
                                <ref role="3uigEE" to="i5cy:~AtomicBoolean" resolve="AtomicBoolean" />
                              </node>
                              <node concept="37vLTw" id="4SLj1$PsHYe" role="33vP2m">
                                <ref role="3cqZAo" node="2sHQDGLkfrs" resolve="cancellation" />
                              </node>
                            </node>
                          </node>
                          <node concept="3clFbJ" id="4SLj1$PsHYf" role="3cqZAp">
                            <node concept="3y3z36" id="4SLj1$PsHYg" role="3clFbw">
                              <node concept="37vLTw" id="4SLj1$PsHYh" role="3uHU7B">
                                <ref role="3cqZAo" node="4SLj1$PsHYc" resolve="pending" />
                              </node>
                              <node concept="10Nm6u" id="4SLj1$PsHYi" role="3uHU7w" />
                            </node>
                            <node concept="3clFbS" id="4SLj1$PsHYj" role="3clFbx">
                              <node concept="3clFbF" id="4SLj1$PsHYk" role="3cqZAp">
                                <node concept="2OqwBi" id="4SLj1$PsJZi" role="3clFbG">
                                  <node concept="37vLTw" id="4SLj1$PsIR6" role="2Oq$k0">
                                    <ref role="3cqZAo" node="4SLj1$PsHYc" resolve="pending" />
                                  </node>
                                  <node concept="liA8E" id="4SLj1$PsJZj" role="2OqNvi">
                                    <ref role="37wK5l" to="i5cy:~AtomicBoolean.set(boolean)" resolve="set" />
                                    <node concept="3clFbT" id="4SLj1$PsJZk" role="37wK5m">
                                      <property role="3clFbU" value="true" />
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="3clFbF" id="4SLj1$PsHYn" role="3cqZAp">
                            <node concept="2YIFZM" id="4SLj1$PsIRd" role="3clFbG">
                              <ref role="1Pybhc" to="dxuu:~SwingUtilities" resolve="SwingUtilities" />
                              <ref role="37wK5l" to="dxuu:~SwingUtilities.invokeLater(java.lang.Runnable)" resolve="invokeLater" />
                              <node concept="1bVj0M" id="4SLj1$PsIRe" role="37wK5m">
                                <node concept="3clFbS" id="4SLj1$PsIRf" role="1bW5cS">
                                  <node concept="9aQIb" id="4SLj1$PsIRg" role="3cqZAp">
                                    <node concept="3clFbS" id="4SLj1$PsIRh" role="9aQI4">
                                      <node concept="3clFbJ" id="4SLj1$PsIRi" role="3cqZAp">
                                        <node concept="3y3z36" id="4SLj1$PsIRj" role="3clFbw">
                                          <node concept="37vLTw" id="4SLj1$PsIRk" role="3uHU7B">
                                            <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
                                          </node>
                                          <node concept="10Nm6u" id="4SLj1$PsIRl" role="3uHU7w" />
                                        </node>
                                        <node concept="3clFbS" id="4SLj1$PsIRm" role="3clFbx">
                                          <node concept="3clFbF" id="4SLj1$PsIRn" role="3cqZAp">
                                            <node concept="2OqwBi" id="4SLj1$PsK2w" role="3clFbG">
                                              <node concept="37vLTw" id="4SLj1$PsJZp" role="2Oq$k0">
                                                <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
                                              </node>
                                              <node concept="liA8E" id="4SLj1$PsK2x" role="2OqNvi">
                                                <ref role="37wK5l" to="z60i:~Window.dispose()" resolve="dispose" />
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                        </node>
                        <node concept="3Tm1VV" id="4SLj1$PsHY$" role="1B3o_S" />
                        <node concept="3cqZAl" id="4SLj1$PsHY_" role="3clF45" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$PsGHj" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PsGHi" role="3cpWs9">
            <property role="TrG5h" value="bounds" />
            <node concept="3uibUv" id="4SLj1$PsGHk" role="1tU5fm">
              <ref role="3uigEE" to="z60i:~Rectangle" resolve="Rectangle" />
            </node>
            <node concept="2OqwBi" id="4SLj1$PsIR_" role="33vP2m">
              <node concept="2YIFZM" id="4SLj1$PsHYK" role="2Oq$k0">
                <ref role="1Pybhc" to="z60i:~GraphicsEnvironment" resolve="GraphicsEnvironment" />
                <ref role="37wK5l" to="z60i:~GraphicsEnvironment.getLocalGraphicsEnvironment()" resolve="getLocalGraphicsEnvironment" />
              </node>
              <node concept="liA8E" id="4SLj1$PsIRA" role="2OqNvi">
                <ref role="37wK5l" to="z60i:~GraphicsEnvironment.getMaximumWindowBounds()" resolve="getMaximumWindowBounds" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$PsGHo" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PsGHn" role="3cpWs9">
            <property role="TrG5h" value="width" />
            <node concept="10Oyi0" id="4SLj1$PsGHp" role="1tU5fm" />
            <node concept="2YIFZM" id="4SLj1$PsHYN" role="33vP2m">
              <ref role="1Pybhc" to="wyt6:~Math" resolve="Math" />
              <ref role="37wK5l" to="wyt6:~Math.max(int,int)" resolve="max" />
              <node concept="3cmrfG" id="4SLj1$PsHYO" role="37wK5m">
                <property role="3cmrfH" value="240" />
              </node>
              <node concept="2YIFZM" id="4SLj1$PsIRD" role="37wK5m">
                <ref role="1Pybhc" to="wyt6:~Math" resolve="Math" />
                <ref role="37wK5l" to="wyt6:~Math.min(int,int)" resolve="min" />
                <node concept="3cmrfG" id="4SLj1$PsIRE" role="37wK5m">
                  <property role="3cmrfH" value="1040" />
                </node>
                <node concept="3cpWsd" id="4SLj1$PsIRF" role="37wK5m">
                  <node concept="2OqwBi" id="4SLj1$PsJZu" role="3uHU7B">
                    <node concept="37vLTw" id="4SLj1$PsJZt" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$PsGHi" resolve="bounds" />
                    </node>
                    <node concept="2OwXpG" id="4SLj1$PsJZv" role="2OqNvi">
                      <ref role="2Oxat5" to="z60i:~Rectangle.width" resolve="width" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="4SLj1$PsIRH" role="3uHU7w">
                    <property role="3cmrfH" value="24" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$PsGHy" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PsGHx" role="3cpWs9">
            <property role="TrG5h" value="height" />
            <node concept="10Oyi0" id="4SLj1$PsGHz" role="1tU5fm" />
            <node concept="2YIFZM" id="4SLj1$PsHYW" role="33vP2m">
              <ref role="1Pybhc" to="wyt6:~Math" resolve="Math" />
              <ref role="37wK5l" to="wyt6:~Math.max(int,int)" resolve="max" />
              <node concept="3cmrfG" id="4SLj1$PsHYX" role="37wK5m">
                <property role="3cmrfH" value="220" />
              </node>
              <node concept="2YIFZM" id="4SLj1$PsIRK" role="37wK5m">
                <ref role="1Pybhc" to="wyt6:~Math" resolve="Math" />
                <ref role="37wK5l" to="wyt6:~Math.min(int,int)" resolve="min" />
                <node concept="3cmrfG" id="4SLj1$PsIRL" role="37wK5m">
                  <property role="3cmrfH" value="760" />
                </node>
                <node concept="3cpWsd" id="4SLj1$PsIRM" role="37wK5m">
                  <node concept="2OqwBi" id="4SLj1$PsJZz" role="3uHU7B">
                    <node concept="37vLTw" id="4SLj1$PsJZy" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$PsGHi" resolve="bounds" />
                    </node>
                    <node concept="2OwXpG" id="4SLj1$PsJZ$" role="2OqNvi">
                      <ref role="2Oxat5" to="z60i:~Rectangle.height" resolve="height" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="4SLj1$PsIRO" role="3uHU7w">
                    <property role="3cmrfH" value="24" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGHF" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsISc" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHZ5" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
            </node>
            <node concept="liA8E" id="4SLj1$PsISd" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Window.setSize(java.awt.Dimension)" resolve="setSize" />
              <node concept="2ShNRf" id="4SLj1$PsJZ_" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$PsJZN" role="2ShVmc">
                  <ref role="37wK5l" to="z60i:~Dimension.&lt;init&gt;(int,int)" resolve="Dimension" />
                  <node concept="37vLTw" id="4SLj1$PsJZO" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$PsGHn" resolve="width" />
                  </node>
                  <node concept="37vLTw" id="4SLj1$PsJZP" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$PsGHx" resolve="height" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGHK" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsISF" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHZc" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
            </node>
            <node concept="liA8E" id="4SLj1$PsISG" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Window.setLocationRelativeTo(java.awt.Component)" resolve="setLocationRelativeTo" />
              <node concept="10Nm6u" id="4SLj1$PsISH" role="37wK5m" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PsGHN" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PsIT5" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PsHZh" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
            </node>
            <node concept="liA8E" id="4SLj1$PsIT6" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Window.setVisible(boolean)" resolve="setVisible" />
              <node concept="3clFbT" id="4SLj1$PsIT7" role="37wK5m">
                <property role="3clFbU" value="true" />
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PsGHQ" role="1B3o_S" />
      <node concept="3cqZAl" id="4SLj1$PsGHR" role="3clF45" />
    </node>
    <node concept="3clFb_" id="4SLj1$P2ihs" role="jymVt">
      <property role="TrG5h" value="stateHeader" />
      <node concept="3clFbS" id="4SLj1$P2iht" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$P2ihv" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$P2ihu" role="3cpWs9">
            <property role="TrG5h" value="p" />
            <node concept="3uibUv" id="4SLj1$P2ihw" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$P2iiZ" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$P2ijp" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$P2ike" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$P2ikx" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~FlowLayout.&lt;init&gt;(int,int,int)" resolve="FlowLayout" />
                    <node concept="10M0yZ" id="4SLj1$P2imo" role="37wK5m">
                      <ref role="1PxDUh" to="z60i:~FlowLayout" resolve="FlowLayout" />
                      <ref role="3cqZAo" to="z60i:~FlowLayout.LEFT" resolve="LEFT" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$P2ikz" role="37wK5m">
                      <property role="3cmrfH" value="18" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$P2ik$" role="37wK5m">
                      <property role="3cmrfH" value="4" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P2ihA" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$P2ikS" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$P2ijw" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$P2ihu" resolve="p" />
            </node>
            <node concept="liA8E" id="4SLj1$P2ikT" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="4SLj1$P2imr" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createEmptyBorder(int,int,int,int)" resolve="createEmptyBorder" />
                <node concept="3cmrfG" id="4SLj1$P2ims" role="37wK5m">
                  <property role="3cmrfH" value="8" />
                </node>
                <node concept="3cmrfG" id="4SLj1$P2imt" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
                <node concept="3cmrfG" id="4SLj1$P2imu" role="37wK5m">
                  <property role="3cmrfH" value="8" />
                </node>
                <node concept="3cmrfG" id="4SLj1$P2imv" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P2ihH" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$P2ihI" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$P2ihJ" role="37vLTJ">
              <ref role="3cqZAo" node="2sHQDGLDYip" resolve="coverageStatus" />
            </node>
            <node concept="2ShNRf" id="4SLj1$P2ijB" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$P2ijI" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;()" resolve="JLabel" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P2ihL" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$P2ihM" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$P2ihN" role="37vLTJ">
              <ref role="3cqZAo" node="2sHQDGLDYit" resolve="consistencyStatus" />
            </node>
            <node concept="2ShNRf" id="4SLj1$P2ijJ" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$P2ijQ" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;()" resolve="JLabel" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P2ihP" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$P2ihQ" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$P2ihR" role="37vLTJ">
              <ref role="3cqZAo" node="2sHQDGLDYix" resolve="determinismStatus" />
            </node>
            <node concept="2ShNRf" id="4SLj1$P2ijR" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$P2ijY" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;()" resolve="JLabel" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P2ihT" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$P2ihU" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$PdNTN" resolve="updatePropertyStatus" />
            <node concept="37vLTw" id="4SLj1$P2ihV" role="37wK5m">
              <ref role="3cqZAo" node="2sHQDGLDYip" resolve="coverageStatus" />
            </node>
            <node concept="Xl_RD" id="4SLj1$P2ihW" role="37wK5m">
              <property role="Xl_RC" value="Cobertura" />
            </node>
            <node concept="Xl_RD" id="4SLj1$P2ihX" role="37wK5m">
              <property role="Xl_RC" value="UNKNOWN" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P2ihY" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$P2ihZ" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$PdNTN" resolve="updatePropertyStatus" />
            <node concept="37vLTw" id="4SLj1$P2ii0" role="37wK5m">
              <ref role="3cqZAo" node="2sHQDGLDYit" resolve="consistencyStatus" />
            </node>
            <node concept="Xl_RD" id="4SLj1$P2ii1" role="37wK5m">
              <property role="Xl_RC" value="Consistencia" />
            </node>
            <node concept="Xl_RD" id="4SLj1$P2ii2" role="37wK5m">
              <property role="Xl_RC" value="UNKNOWN" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P2ii3" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$P2ii4" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$PdNTN" resolve="updatePropertyStatus" />
            <node concept="37vLTw" id="4SLj1$P2ii5" role="37wK5m">
              <ref role="3cqZAo" node="2sHQDGLDYix" resolve="determinismStatus" />
            </node>
            <node concept="Xl_RD" id="4SLj1$P2ii6" role="37wK5m">
              <property role="Xl_RC" value="Determinismo total" />
            </node>
            <node concept="Xl_RD" id="4SLj1$P2ii7" role="37wK5m">
              <property role="Xl_RC" value="UNKNOWN" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P2ii8" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$P2ilp" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$P2ik1" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$P2ihu" resolve="p" />
            </node>
            <node concept="liA8E" id="4SLj1$P2ilq" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$P2ilr" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLDYip" resolve="coverageStatus" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P2iib" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$P2ilQ" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$P2ik6" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$P2ihu" resolve="p" />
            </node>
            <node concept="liA8E" id="4SLj1$P2ilR" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$P2ilS" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLDYit" resolve="consistencyStatus" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P2iie" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$P2imj" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$P2ikb" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$P2ihu" resolve="p" />
            </node>
            <node concept="liA8E" id="4SLj1$P2imk" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$P2iml" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLDYix" resolve="determinismStatus" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$P2iih" role="3cqZAp">
          <node concept="37vLTw" id="4SLj1$P2iii" role="3cqZAk">
            <ref role="3cqZAo" node="4SLj1$P2ihu" resolve="p" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$P2iij" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$P2iik" role="3clF45">
        <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$P2WNI" role="jymVt">
      <property role="TrG5h" value="emptyText" />
      <node concept="37vLTG" id="4SLj1$P2WNJ" role="3clF46">
        <property role="TrG5h" value="message" />
        <node concept="3uibUv" id="4SLj1$P2WNK" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$P2WNL" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$P2WNN" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$P2WNM" role="3cpWs9">
            <property role="TrG5h" value="panel" />
            <node concept="3uibUv" id="4SLj1$P2WNO" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$P2WOd" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$P2WOB" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$P2X9L" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$P2X9O" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;()" resolve="BorderLayout" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$P2WNS" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$P2WNR" role="3cpWs9">
            <property role="TrG5h" value="label" />
            <node concept="3uibUv" id="4SLj1$P2WNT" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$P2WOD" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$P2WPg" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String,int)" resolve="JLabel" />
                <node concept="37vLTw" id="4SLj1$P2WPh" role="37wK5m">
                  <ref role="3cqZAo" node="4SLj1$P2WNJ" resolve="message" />
                </node>
                <node concept="10M0yZ" id="4SLj1$P2X9R" role="37wK5m">
                  <ref role="1PxDUh" to="dxuu:~JLabel" resolve="JLabel" />
                  <ref role="3cqZAo" to="dxuu:~SwingConstants.CENTER" resolve="CENTER" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P2WNX" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$P2Xad" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$P2WPl" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$P2WNR" resolve="label" />
            </node>
            <node concept="liA8E" id="4SLj1$P2Xae" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="4SLj1$P2XaO" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createEmptyBorder(int,int,int,int)" resolve="createEmptyBorder" />
                <node concept="3cmrfG" id="4SLj1$P2XaP" role="37wK5m">
                  <property role="3cmrfH" value="24" />
                </node>
                <node concept="3cmrfG" id="4SLj1$P2XaQ" role="37wK5m">
                  <property role="3cmrfH" value="16" />
                </node>
                <node concept="3cmrfG" id="4SLj1$P2XaR" role="37wK5m">
                  <property role="3cmrfH" value="24" />
                </node>
                <node concept="3cmrfG" id="4SLj1$P2XaS" role="37wK5m">
                  <property role="3cmrfH" value="16" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$P2WO4" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$P2XaI" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$P2WPu" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$P2WNM" resolve="panel" />
            </node>
            <node concept="liA8E" id="4SLj1$P2XaJ" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$P2XaK" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$P2WNR" resolve="label" />
              </node>
              <node concept="10M0yZ" id="4SLj1$P2XaV" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$P2WO8" role="3cqZAp">
          <node concept="2ShNRf" id="4SLj1$P2WPy" role="3cqZAk">
            <node concept="1pGfFk" id="4SLj1$P2X9J" role="2ShVmc">
              <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
              <node concept="37vLTw" id="4SLj1$P2X9K" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$P2WNM" resolve="panel" />
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$P2WOb" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$P2WOc" role="3clF45">
        <ref role="3uigEE" to="dxuu:~JScrollPane" resolve="JScrollPane" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$P3D2_" role="jymVt">
      <property role="TrG5h" value="cancelAnalysis" />
      <node concept="3clFbS" id="4SLj1$P3D2A" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$P3D2C" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$P3D2B" role="3cpWs9">
            <property role="TrG5h" value="flag" />
            <node concept="3uibUv" id="4SLj1$P3D2D" role="1tU5fm">
              <ref role="3uigEE" to="i5cy:~AtomicBoolean" resolve="AtomicBoolean" />
            </node>
            <node concept="37vLTw" id="4SLj1$P3D2E" role="33vP2m">
              <ref role="3cqZAo" node="2sHQDGLkfrs" resolve="cancellation" />
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$P3D2F" role="3cqZAp">
          <node concept="3y3z36" id="4SLj1$P3D2G" role="3clFbw">
            <node concept="37vLTw" id="4SLj1$P3D2H" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$P3D2B" resolve="flag" />
            </node>
            <node concept="10Nm6u" id="4SLj1$P3D2I" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="4SLj1$P3D2K" role="3clFbx">
            <node concept="3clFbF" id="4SLj1$P3D2L" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$P3D3m" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$P3D35" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$P3D2B" resolve="flag" />
                </node>
                <node concept="liA8E" id="4SLj1$P3D3n" role="2OqNvi">
                  <ref role="37wK5l" to="i5cy:~AtomicBoolean.set(boolean)" resolve="set" />
                  <node concept="3clFbT" id="4SLj1$P3D3o" role="37wK5m">
                    <property role="3clFbU" value="true" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="4SLj1$P3D2O" role="3cqZAp">
              <node concept="3y3z36" id="4SLj1$P3D2P" role="3clFbw">
                <node concept="37vLTw" id="4SLj1$P3D2Q" role="3uHU7B">
                  <ref role="3cqZAo" node="2sHQDGLkfqW" resolve="runStatus" />
                </node>
                <node concept="10Nm6u" id="4SLj1$P3D2R" role="3uHU7w" />
              </node>
              <node concept="3clFbS" id="4SLj1$P3D2T" role="3clFbx">
                <node concept="3clFbF" id="4SLj1$P3D2U" role="3cqZAp">
                  <node concept="2OqwBi" id="4SLj1$P3D3C" role="3clFbG">
                    <node concept="37vLTw" id="4SLj1$P3D3a" role="2Oq$k0">
                      <ref role="3cqZAo" node="2sHQDGLkfqW" resolve="runStatus" />
                    </node>
                    <node concept="liA8E" id="4SLj1$P3D3D" role="2OqNvi">
                      <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                      <node concept="Xl_RD" id="4SLj1$P3D3E" role="37wK5m">
                        <property role="Xl_RC" value="Cancelación solicitada; se detendrá entre asignaciones." />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$P3D2X" role="1B3o_S" />
      <node concept="3cqZAl" id="4SLj1$P3D2Y" role="3clF45" />
    </node>
    <node concept="3clFb_" id="4SLj1$PBwbd" role="jymVt">
      <property role="TrG5h" value="startAnalysis" />
      <node concept="37vLTG" id="4SLj1$PBwbe" role="3clF46">
        <property role="TrG5h" value="system" />
        <property role="3TUv4t" value="true" />
        <node concept="3uibUv" id="4SLj1$PBwbf" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$PBwbg" role="3clF46">
        <property role="TrG5h" value="tabs" />
        <property role="3TUv4t" value="true" />
        <node concept="3uibUv" id="4SLj1$PBwbh" role="1tU5fm">
          <ref role="3uigEE" to="dxuu:~JTabbedPane" resolve="JTabbedPane" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$Qo6_7" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$Qo6wn" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qo6wm" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="budget" />
            <node concept="3uibUv" id="4SLj1$Qo6wo" role="1tU5fm">
              <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qo6wq" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qo6wp" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="witnesses" />
            <node concept="10Oyi0" id="4SLj1$Qo6wr" role="1tU5fm" />
          </node>
        </node>
        <node concept="3J1_TO" id="4SLj1$Qo6xH" role="3cqZAp">
          <node concept="3uVAMA" id="4SLj1$Qo6xI" role="1zxBo5">
            <node concept="3clFbS" id="4SLj1$Qo6xp" role="1zc67A">
              <node concept="3cpWs8" id="4SLj1$Qo6xr" role="3cqZAp">
                <node concept="3cpWsn" id="4SLj1$Qo6xq" role="3cpWs9">
                  <property role="TrG5h" value="message" />
                  <node concept="3uibUv" id="4SLj1$Qo6xs" role="1tU5fm">
                    <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                  </node>
                  <node concept="1eOMI4" id="4SLj1$Qo6xz" role="33vP2m">
                    <node concept="3K4zz7" id="4SLj1$Qo6xy" role="1eOMHV">
                      <node concept="3clFbC" id="4SLj1$Qo6xt" role="3K4Cdx">
                        <node concept="2OqwBi" id="4SLj1$Qo7pE" role="3uHU7B">
                          <node concept="37vLTw" id="4SLj1$Qo6AE" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$Qo6xl" resolve="ex" />
                          </node>
                          <node concept="liA8E" id="4SLj1$Qo7pF" role="2OqNvi">
                            <ref role="37wK5l" to="wyt6:~Throwable.getMessage()" resolve="getMessage" />
                          </node>
                        </node>
                        <node concept="10Nm6u" id="4SLj1$Qo6xv" role="3uHU7w" />
                      </node>
                      <node concept="Xl_RD" id="4SLj1$Qo6xw" role="3K4E3e">
                        <property role="Xl_RC" value="Las opciones de análisis no son válidas." />
                      </node>
                      <node concept="2OqwBi" id="4SLj1$Qo7pU" role="3K4GZi">
                        <node concept="37vLTw" id="4SLj1$Qo6AI" role="2Oq$k0">
                          <ref role="3cqZAo" node="4SLj1$Qo6xl" resolve="ex" />
                        </node>
                        <node concept="liA8E" id="4SLj1$Qo7pV" role="2OqNvi">
                          <ref role="37wK5l" to="wyt6:~Throwable.getMessage()" resolve="getMessage" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbF" id="4SLj1$Qo6xA" role="3cqZAp">
                <node concept="2YIFZM" id="4SLj1$Qo6AM" role="3clFbG">
                  <ref role="1Pybhc" to="dxuu:~JOptionPane" resolve="JOptionPane" />
                  <ref role="37wK5l" to="dxuu:~JOptionPane.showMessageDialog(java.awt.Component,java.lang.Object,java.lang.String,int)" resolve="showMessageDialog" />
                  <node concept="37vLTw" id="4SLj1$Qo6AN" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
                  </node>
                  <node concept="37vLTw" id="4SLj1$Qo6AO" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$Qo6xq" resolve="message" />
                  </node>
                  <node concept="Xl_RD" id="4SLj1$Qo6AP" role="37wK5m">
                    <property role="Xl_RC" value="Opciones no válidas" />
                  </node>
                  <node concept="10M0yZ" id="4SLj1$Qo7pY" role="37wK5m">
                    <ref role="1PxDUh" to="dxuu:~JOptionPane" resolve="JOptionPane" />
                    <ref role="3cqZAo" to="dxuu:~JOptionPane.WARNING_MESSAGE" resolve="WARNING_MESSAGE" />
                  </node>
                </node>
              </node>
              <node concept="3cpWs6" id="4SLj1$Qo6xG" role="3cqZAp" />
            </node>
            <node concept="XOnhg" id="4SLj1$Qo6xl" role="1zc67B">
              <property role="TrG5h" value="ex" />
              <node concept="nSUau" id="4SLj1$Qo6xn" role="1tU5fm">
                <node concept="3uibUv" id="4SLj1$Qo6xm" role="nSUat">
                  <ref role="3uigEE" to="wyt6:~RuntimeException" resolve="RuntimeException" />
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$Qo6wt" role="1zxBo7">
            <node concept="3cpWs8" id="4SLj1$Qo6wv" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$Qo6wu" role="3cpWs9">
                <property role="TrG5h" value="raw" />
                <node concept="3uibUv" id="4SLj1$Qo6ww" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
                <node concept="2OqwBi" id="4SLj1$Qo7wH" role="33vP2m">
                  <node concept="2OqwBi" id="4SLj1$Qo7qu" role="2Oq$k0">
                    <node concept="37vLTw" id="4SLj1$Qo6B1" role="2Oq$k0">
                      <ref role="3cqZAo" node="2sHQDGLkfqO" resolve="assignmentBudget" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Qo7qv" role="2OqNvi">
                      <ref role="37wK5l" to="r791:~JTextComponent.getText()" resolve="getText" />
                    </node>
                  </node>
                  <node concept="liA8E" id="4SLj1$Qo7wI" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~String.trim()" resolve="trim" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="4SLj1$Qo6wz" role="3cqZAp">
              <node concept="22lmx$" id="4SLj1$Qo6w$" role="3clFbw">
                <node concept="3clFbC" id="4SLj1$Qo6w_" role="3uHU7B">
                  <node concept="2OqwBi" id="4SLj1$Qo7qI" role="3uHU7B">
                    <node concept="37vLTw" id="4SLj1$Qo6B5" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Qo6wu" resolve="raw" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Qo7qJ" role="2OqNvi">
                      <ref role="37wK5l" to="wyt6:~String.length()" resolve="length" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="4SLj1$Qo6wB" role="3uHU7w">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
                <node concept="3fqX7Q" id="4SLj1$Qo6wC" role="3uHU7w">
                  <node concept="1eOMI4" id="4SLj1$Qo6wF" role="3fr31v">
                    <node concept="2OqwBi" id="4SLj1$Qo7qY" role="1eOMHV">
                      <node concept="37vLTw" id="4SLj1$Qo6B9" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$Qo6wu" resolve="raw" />
                      </node>
                      <node concept="liA8E" id="4SLj1$Qo7qZ" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~String.matches(java.lang.String)" resolve="matches" />
                        <node concept="Xl_RD" id="4SLj1$Qo7r0" role="37wK5m">
                          <property role="Xl_RC" value="[0-9]+" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$Qo6wH" role="3clFbx">
                <node concept="YS8fn" id="4SLj1$Qo6wK" role="3cqZAp">
                  <node concept="2ShNRf" id="4SLj1$Qo6Bc" role="YScLw">
                    <node concept="1pGfFk" id="4SLj1$Qo6Hj" role="2ShVmc">
                      <ref role="37wK5l" to="wyt6:~IllegalArgumentException.&lt;init&gt;(java.lang.String)" resolve="IllegalArgumentException" />
                      <node concept="Xl_RD" id="4SLj1$Qo6Hk" role="37wK5m">
                        <property role="Xl_RC" value="El máximo de asignaciones debe ser un entero no negativo." />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$Qo6wL" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$Qo6wM" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$Qo6wN" role="37vLTJ">
                  <ref role="3cqZAo" node="4SLj1$Qo6wm" resolve="budget" />
                </node>
                <node concept="2ShNRf" id="4SLj1$Qo6Hl" role="37vLTx">
                  <node concept="1pGfFk" id="4SLj1$Qo6Tu" role="2ShVmc">
                    <ref role="37wK5l" to="xlxw:~BigInteger.&lt;init&gt;(java.lang.String)" resolve="BigInteger" />
                    <node concept="37vLTw" id="4SLj1$Qo6Tv" role="37wK5m">
                      <ref role="3cqZAo" node="4SLj1$Qo6wu" resolve="raw" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3J1_TO" id="4SLj1$Qo6x2" role="3cqZAp">
              <node concept="3uVAMA" id="4SLj1$Qo6x3" role="1zxBo5">
                <node concept="3clFbS" id="4SLj1$Qo6wY" role="1zc67A">
                  <node concept="YS8fn" id="4SLj1$Qo6x1" role="3cqZAp">
                    <node concept="2ShNRf" id="4SLj1$Qo6Tw" role="YScLw">
                      <node concept="1pGfFk" id="4SLj1$Qo6ZB" role="2ShVmc">
                        <ref role="37wK5l" to="wyt6:~IllegalArgumentException.&lt;init&gt;(java.lang.String)" resolve="IllegalArgumentException" />
                        <node concept="Xl_RD" id="4SLj1$Qo6ZC" role="37wK5m">
                          <property role="Xl_RC" value="El máximo de contraejemplos debe ser un entero válido." />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="XOnhg" id="4SLj1$Qo6wU" role="1zc67B">
                  <property role="TrG5h" value="ex" />
                  <node concept="nSUau" id="4SLj1$Qo6wW" role="1tU5fm">
                    <node concept="3uibUv" id="4SLj1$Qo6wV" role="nSUat">
                      <ref role="3uigEE" to="25x5:~ParseException" resolve="ParseException" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$Qo6wR" role="1zxBo7">
                <node concept="3clFbF" id="4SLj1$Qo6wS" role="3cqZAp">
                  <node concept="2OqwBi" id="4SLj1$Qo7ri" role="3clFbG">
                    <node concept="37vLTw" id="4SLj1$Qo6ZF" role="2Oq$k0">
                      <ref role="3cqZAo" node="2sHQDGLkfqS" resolve="witnessLimit" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Qo7rj" role="2OqNvi">
                      <ref role="37wK5l" to="dxuu:~JSpinner.commitEdit()" resolve="commitEdit" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$Qo6x4" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$Qo6x5" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$Qo6x6" role="37vLTJ">
                  <ref role="3cqZAo" node="4SLj1$Qo6wp" resolve="witnesses" />
                </node>
                <node concept="2OqwBi" id="4SLj1$Qo6ZR" role="37vLTx">
                  <node concept="1eOMI4" id="4SLj1$Qo6xb" role="2Oq$k0">
                    <node concept="10QFUN" id="4SLj1$Qo6x8" role="1eOMHV">
                      <node concept="2OqwBi" id="4SLj1$Qo7wZ" role="10QFUP">
                        <node concept="37vLTw" id="4SLj1$Qo7rm" role="2Oq$k0">
                          <ref role="3cqZAo" node="2sHQDGLkfqS" resolve="witnessLimit" />
                        </node>
                        <node concept="liA8E" id="4SLj1$Qo7x0" role="2OqNvi">
                          <ref role="37wK5l" to="dxuu:~JSpinner.getValue()" resolve="getValue" />
                        </node>
                      </node>
                      <node concept="3uibUv" id="4SLj1$Qo6xa" role="10QFUM">
                        <ref role="3uigEE" to="wyt6:~Number" resolve="Number" />
                      </node>
                    </node>
                  </node>
                  <node concept="liA8E" id="4SLj1$Qo6ZS" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~Number.intValue()" resolve="intValue" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="4SLj1$Qo6xc" role="3cqZAp">
              <node concept="3eOVzh" id="4SLj1$Qo6xd" role="3clFbw">
                <node concept="37vLTw" id="4SLj1$Qo6xe" role="3uHU7B">
                  <ref role="3cqZAo" node="4SLj1$Qo6wp" resolve="witnesses" />
                </node>
                <node concept="3cmrfG" id="4SLj1$Qo6xf" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$Qo6xh" role="3clFbx">
                <node concept="YS8fn" id="4SLj1$Qo6xk" role="3cqZAp">
                  <node concept="2ShNRf" id="4SLj1$Qo6ZT" role="YScLw">
                    <node concept="1pGfFk" id="4SLj1$Qo760" role="2ShVmc">
                      <ref role="37wK5l" to="wyt6:~IllegalArgumentException.&lt;init&gt;(java.lang.String)" resolve="IllegalArgumentException" />
                      <node concept="Xl_RD" id="4SLj1$Qo761" role="37wK5m">
                        <property role="Xl_RC" value="El máximo de contraejemplos debe ser cero o mayor." />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Qo6xJ" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Qo6xK" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$P3D2_" resolve="cancelAnalysis" />
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qo6xM" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qo6xL" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="generation" />
            <node concept="3cpWsb" id="4SLj1$Qo6xN" role="1tU5fm" />
            <node concept="2$rviw" id="4SLj1$Qo6xO" role="33vP2m">
              <node concept="37vLTw" id="4SLj1$Qo6xP" role="2$L3a6">
                <ref role="3cqZAo" node="2sHQDGLkfrk" resolve="runGeneration" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qo6xR" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qo6xQ" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="cancelled" />
            <node concept="3uibUv" id="4SLj1$Qo6xS" role="1tU5fm">
              <ref role="3uigEE" to="i5cy:~AtomicBoolean" resolve="AtomicBoolean" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Qo762" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$Qo76d" role="2ShVmc">
                <ref role="37wK5l" to="i5cy:~AtomicBoolean.&lt;init&gt;(boolean)" resolve="AtomicBoolean" />
                <node concept="3clFbT" id="4SLj1$Qo76e" role="37wK5m" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Qo6xV" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$Qo6xW" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Qo6xX" role="37vLTJ">
              <ref role="3cqZAo" node="2sHQDGLkfrs" resolve="cancellation" />
            </node>
            <node concept="37vLTw" id="4SLj1$Qo6xY" role="37vLTx">
              <ref role="3cqZAo" node="4SLj1$Qo6xQ" resolve="cancelled" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Qo6xZ" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Qo7rP" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Qo76h" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfqK" resolve="cancelButton" />
            </node>
            <node concept="liA8E" id="4SLj1$Qo7rQ" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~AbstractButton.setEnabled(boolean)" resolve="setEnabled" />
              <node concept="3clFbT" id="4SLj1$Qo7rR" role="37wK5m">
                <property role="3clFbU" value="true" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Qo6y2" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Qo7s7" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Qo76m" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfqW" resolve="runStatus" />
            </node>
            <node concept="liA8E" id="4SLj1$Qo7s8" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
              <node concept="Xl_RD" id="4SLj1$Qo7s9" role="37wK5m">
                <property role="Xl_RC" value="Capturando la instantánea…" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qo6y6" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qo6y5" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="repositoryRef" />
            <node concept="3uibUv" id="4SLj1$Qo6y7" role="1tU5fm">
              <ref role="3uigEE" to="lui2:~SRepository" resolve="SRepository" />
            </node>
            <node concept="37vLTw" id="4SLj1$Qo6y8" role="33vP2m">
              <ref role="3cqZAo" node="2sHQDGLqM49" resolve="repository" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Qo6y9" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$Qo6ya" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Qo6yb" role="37vLTJ">
              <ref role="3cqZAo" node="2sHQDGLtGeQ" resolve="worker" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Qo76p" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$Qo7mA" role="2ShVmc">
                <ref role="37wK5l" to="wyt6:~Thread.&lt;init&gt;(java.lang.Runnable,java.lang.String)" resolve="Thread" />
                <node concept="1bVj0M" id="4SLj1$Qo7mB" role="37wK5m">
                  <node concept="3clFbS" id="4SLj1$Qo7mC" role="1bW5cS">
                    <node concept="9aQIb" id="4SLj1$Qo7mD" role="3cqZAp">
                      <node concept="3clFbS" id="4SLj1$Qo7mE" role="9aQI4">
                        <node concept="3J1_TO" id="4SLj1$Qo7mF" role="3cqZAp">
                          <node concept="3uVAMA" id="4SLj1$Qo7mG" role="1zxBo5">
                            <node concept="3clFbS" id="4SLj1$Qo7mH" role="1zc67A">
                              <node concept="3cpWs8" id="4SLj1$Qo7mI" role="3cqZAp">
                                <node concept="3cpWsn" id="4SLj1$Qo7mJ" role="3cpWs9">
                                  <property role="3TUv4t" value="true" />
                                  <property role="TrG5h" value="failure" />
                                  <node concept="3uibUv" id="4SLj1$Qo7mK" role="1tU5fm">
                                    <ref role="3uigEE" to="wyt6:~Throwable" resolve="Throwable" />
                                  </node>
                                  <node concept="37vLTw" id="4SLj1$Qo7mL" role="33vP2m">
                                    <ref role="3cqZAo" node="4SLj1$Qo7ns" resolve="ex" />
                                  </node>
                                </node>
                              </node>
                              <node concept="3clFbF" id="4SLj1$Qo7mM" role="3cqZAp">
                                <node concept="2YIFZM" id="4SLj1$Qo7sc" role="3clFbG">
                                  <ref role="1Pybhc" to="dxuu:~SwingUtilities" resolve="SwingUtilities" />
                                  <ref role="37wK5l" to="dxuu:~SwingUtilities.invokeLater(java.lang.Runnable)" resolve="invokeLater" />
                                  <node concept="1bVj0M" id="4SLj1$Qo7sd" role="37wK5m">
                                    <node concept="3clFbS" id="4SLj1$Qo7se" role="1bW5cS">
                                      <node concept="9aQIb" id="4SLj1$Qo7sf" role="3cqZAp">
                                        <node concept="3clFbS" id="4SLj1$Qo7sg" role="9aQI4">
                                          <node concept="9aQIb" id="4SLj1$Qo7sh" role="3cqZAp">
                                            <node concept="3clFbS" id="4SLj1$Qo7si" role="9aQI4">
                                              <node concept="3clFbJ" id="4SLj1$Qo7sj" role="3cqZAp">
                                                <node concept="22lmx$" id="4SLj1$Qo7sk" role="3clFbw">
                                                  <node concept="37vLTw" id="4SLj1$Qo7sl" role="3uHU7B">
                                                    <ref role="3cqZAo" node="2sHQDGLkfro" resolve="closed" />
                                                  </node>
                                                  <node concept="3y3z36" id="4SLj1$Qo7sm" role="3uHU7w">
                                                    <node concept="37vLTw" id="4SLj1$Qo7sn" role="3uHU7B">
                                                      <ref role="3cqZAo" node="4SLj1$Qo6xL" resolve="generation" />
                                                    </node>
                                                    <node concept="37vLTw" id="4SLj1$Qo7so" role="3uHU7w">
                                                      <ref role="3cqZAo" node="2sHQDGLkfrk" resolve="runGeneration" />
                                                    </node>
                                                  </node>
                                                </node>
                                                <node concept="3clFbS" id="4SLj1$Qo7sp" role="3clFbx">
                                                  <node concept="3cpWs6" id="4SLj1$Qo7sq" role="3cqZAp" />
                                                </node>
                                              </node>
                                              <node concept="3clFbF" id="4SLj1$Qo7sr" role="3cqZAp">
                                                <node concept="2OqwBi" id="4SLj1$Qo7yA" role="3clFbG">
                                                  <node concept="37vLTw" id="4SLj1$Qo7x3" role="2Oq$k0">
                                                    <ref role="3cqZAo" node="2sHQDGLkfqW" resolve="runStatus" />
                                                  </node>
                                                  <node concept="liA8E" id="4SLj1$Qo7yB" role="2OqNvi">
                                                    <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                                    <node concept="Xl_RD" id="4SLj1$Qo7yC" role="37wK5m">
                                                      <property role="Xl_RC" value="El análisis no pudo completarse." />
                                                    </node>
                                                  </node>
                                                </node>
                                              </node>
                                              <node concept="3cpWs8" id="4SLj1$Qo7su" role="3cqZAp">
                                                <node concept="3cpWsn" id="4SLj1$Qo7sv" role="3cpWs9">
                                                  <property role="TrG5h" value="details" />
                                                  <node concept="3uibUv" id="4SLj1$Qo7sw" role="1tU5fm">
                                                    <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                                                  </node>
                                                  <node concept="1eOMI4" id="4SLj1$Qo7sz" role="33vP2m">
                                                    <node concept="3K4zz7" id="4SLj1$Qo7s$" role="1eOMHV">
                                                      <node concept="3clFbC" id="4SLj1$Qo7s_" role="3K4Cdx">
                                                        <node concept="2OqwBi" id="4SLj1$Qo7yM" role="3uHU7B">
                                                          <node concept="37vLTw" id="4SLj1$Qo7x8" role="2Oq$k0">
                                                            <ref role="3cqZAo" node="4SLj1$Qo7mJ" resolve="failure" />
                                                          </node>
                                                          <node concept="liA8E" id="4SLj1$Qo7yN" role="2OqNvi">
                                                            <ref role="37wK5l" to="wyt6:~Throwable.getMessage()" resolve="getMessage" />
                                                          </node>
                                                        </node>
                                                        <node concept="10Nm6u" id="4SLj1$Qo7sB" role="3uHU7w" />
                                                      </node>
                                                      <node concept="2OqwBi" id="4SLj1$Qo7yX" role="3K4E3e">
                                                        <node concept="37vLTw" id="4SLj1$Qo7xc" role="2Oq$k0">
                                                          <ref role="3cqZAo" node="4SLj1$Qo7mJ" resolve="failure" />
                                                        </node>
                                                        <node concept="liA8E" id="4SLj1$Qo7yY" role="2OqNvi">
                                                          <ref role="37wK5l" to="wyt6:~Throwable.toString()" resolve="toString" />
                                                        </node>
                                                      </node>
                                                      <node concept="2OqwBi" id="4SLj1$Qo7z8" role="3K4GZi">
                                                        <node concept="37vLTw" id="4SLj1$Qo7xg" role="2Oq$k0">
                                                          <ref role="3cqZAo" node="4SLj1$Qo7mJ" resolve="failure" />
                                                        </node>
                                                        <node concept="liA8E" id="4SLj1$Qo7z9" role="2OqNvi">
                                                          <ref role="37wK5l" to="wyt6:~Throwable.getMessage()" resolve="getMessage" />
                                                        </node>
                                                      </node>
                                                    </node>
                                                  </node>
                                                </node>
                                              </node>
                                              <node concept="3clFbF" id="4SLj1$Qo7sE" role="3cqZAp">
                                                <node concept="2YIFZM" id="4SLj1$Qo7xk" role="3clFbG">
                                                  <ref role="1Pybhc" to="dxuu:~JOptionPane" resolve="JOptionPane" />
                                                  <ref role="37wK5l" to="dxuu:~JOptionPane.showMessageDialog(java.awt.Component,java.lang.Object,java.lang.String,int)" resolve="showMessageDialog" />
                                                  <node concept="37vLTw" id="4SLj1$Qo7xl" role="37wK5m">
                                                    <ref role="3cqZAo" node="4SLj1$OXCHY" resolve="dialog" />
                                                  </node>
                                                  <node concept="3cpWs3" id="4SLj1$Qo7xm" role="37wK5m">
                                                    <node concept="Xl_RD" id="4SLj1$Qo7xn" role="3uHU7B">
                                                      <property role="Xl_RC" value="No se pudo capturar el modelo o analizarlo. Revise los diagnósticos del sistema.\n\n" />
                                                    </node>
                                                    <node concept="37vLTw" id="4SLj1$Qo7xo" role="3uHU7w">
                                                      <ref role="3cqZAo" node="4SLj1$Qo7sv" resolve="details" />
                                                    </node>
                                                  </node>
                                                  <node concept="Xl_RD" id="4SLj1$Qo7xp" role="37wK5m">
                                                    <property role="Xl_RC" value="Error al analizar el sistema" />
                                                  </node>
                                                  <node concept="10M0yZ" id="4SLj1$Qo7zc" role="37wK5m">
                                                    <ref role="1PxDUh" to="dxuu:~JOptionPane" resolve="JOptionPane" />
                                                    <ref role="3cqZAo" to="dxuu:~JOptionPane.ERROR_MESSAGE" resolve="ERROR_MESSAGE" />
                                                  </node>
                                                </node>
                                              </node>
                                              <node concept="3clFbF" id="4SLj1$Qo7sM" role="3cqZAp">
                                                <node concept="2OqwBi" id="4SLj1$Qo7zE" role="3clFbG">
                                                  <node concept="37vLTw" id="4SLj1$Qo7xt" role="2Oq$k0">
                                                    <ref role="3cqZAo" node="2sHQDGLkfqK" resolve="cancelButton" />
                                                  </node>
                                                  <node concept="liA8E" id="4SLj1$Qo7zF" role="2OqNvi">
                                                    <ref role="37wK5l" to="dxuu:~AbstractButton.setEnabled(boolean)" resolve="setEnabled" />
                                                    <node concept="3clFbT" id="4SLj1$Qo7zG" role="37wK5m" />
                                                  </node>
                                                </node>
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="XOnhg" id="4SLj1$Qo7ns" role="1zc67B">
                              <property role="TrG5h" value="ex" />
                              <node concept="nSUau" id="4SLj1$Qo7nt" role="1tU5fm">
                                <node concept="3uibUv" id="4SLj1$Qo7nu" role="nSUat">
                                  <ref role="3uigEE" to="wyt6:~Throwable" resolve="Throwable" />
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="1wplmZ" id="4SLj1$Qo7nv" role="1zxBo6">
                            <node concept="3clFbS" id="4SLj1$Qo7nw" role="1wplMD">
                              <node concept="3clFbJ" id="4SLj1$Qo7nx" role="3cqZAp">
                                <node concept="3clFbC" id="4SLj1$Qo7ny" role="3clFbw">
                                  <node concept="37vLTw" id="4SLj1$Qo7nz" role="3uHU7B">
                                    <ref role="3cqZAo" node="4SLj1$Qo6xL" resolve="generation" />
                                  </node>
                                  <node concept="37vLTw" id="4SLj1$Qo7n$" role="3uHU7w">
                                    <ref role="3cqZAo" node="2sHQDGLkfrk" resolve="runGeneration" />
                                  </node>
                                </node>
                                <node concept="3clFbS" id="4SLj1$Qo7n_" role="3clFbx">
                                  <node concept="3clFbF" id="4SLj1$Qo7nA" role="3cqZAp">
                                    <node concept="37vLTI" id="4SLj1$Qo7nB" role="3clFbG">
                                      <node concept="37vLTw" id="4SLj1$Qo7nC" role="37vLTJ">
                                        <ref role="3cqZAo" node="2sHQDGLtGeQ" resolve="worker" />
                                      </node>
                                      <node concept="10Nm6u" id="4SLj1$Qo7nD" role="37vLTx" />
                                    </node>
                                  </node>
                                  <node concept="3clFbF" id="4SLj1$Qo7nE" role="3cqZAp">
                                    <node concept="37vLTI" id="4SLj1$Qo7nF" role="3clFbG">
                                      <node concept="37vLTw" id="4SLj1$Qo7nG" role="37vLTJ">
                                        <ref role="3cqZAo" node="2sHQDGLkfrs" resolve="cancellation" />
                                      </node>
                                      <node concept="10Nm6u" id="4SLj1$Qo7nH" role="37vLTx" />
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="3clFbS" id="4SLj1$Qo7nI" role="1zxBo7">
                            <node concept="3cpWs8" id="4SLj1$Qo7nJ" role="3cqZAp">
                              <node concept="3cpWsn" id="4SLj1$Qo7nK" role="3cpWs9">
                                <property role="3TUv4t" value="true" />
                                <property role="TrG5h" value="holder" />
                                <node concept="10Q1$e" id="4SLj1$Qo7nL" role="1tU5fm">
                                  <node concept="3uibUv" id="4SLj1$Qo7nM" role="10Q1$1">
                                    <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
                                  </node>
                                </node>
                                <node concept="2ShNRf" id="4SLj1$Qo7nN" role="33vP2m">
                                  <node concept="3$_iS1" id="4SLj1$Qo7nO" role="2ShVmc">
                                    <node concept="3$GHV9" id="4SLj1$Qo7nP" role="3$GQph">
                                      <node concept="3cmrfG" id="4SLj1$Qo7nQ" role="3$I4v7">
                                        <property role="3cmrfH" value="1" />
                                      </node>
                                    </node>
                                    <node concept="3uibUv" id="4SLj1$Qo7nR" role="3$_nBY">
                                      <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3clFbF" id="4SLj1$Qo7nS" role="3cqZAp">
                              <node concept="2OqwBi" id="4SLj1$Qo7$3" role="3clFbG">
                                <node concept="2OqwBi" id="4SLj1$Qo7xM" role="2Oq$k0">
                                  <node concept="37vLTw" id="4SLj1$Qo7sZ" role="2Oq$k0">
                                    <ref role="3cqZAo" node="4SLj1$Qo6y5" resolve="repositoryRef" />
                                  </node>
                                  <node concept="liA8E" id="4SLj1$Qo7xN" role="2OqNvi">
                                    <ref role="37wK5l" to="lui2:~SRepository.getModelAccess()" resolve="getModelAccess" />
                                  </node>
                                </node>
                                <node concept="liA8E" id="4SLj1$Qo7$4" role="2OqNvi">
                                  <ref role="37wK5l" to="lui2:~ModelAccess.runReadAction(java.lang.Runnable)" resolve="runReadAction" />
                                  <node concept="1bVj0M" id="4SLj1$Qo7$5" role="37wK5m">
                                    <node concept="3clFbS" id="4SLj1$Qo7$6" role="1bW5cS">
                                      <node concept="3clFbF" id="4SLj1$Qo7$7" role="3cqZAp">
                                        <node concept="37vLTI" id="4SLj1$Qo7$8" role="3clFbG">
                                          <node concept="AH0OO" id="4SLj1$Qo7$9" role="37vLTJ">
                                            <node concept="37vLTw" id="4SLj1$Qo7$a" role="AHHXb">
                                              <ref role="3cqZAo" node="4SLj1$Qo7nK" resolve="holder" />
                                            </node>
                                            <node concept="3cmrfG" id="4SLj1$Qo7$b" role="AHEQo">
                                              <property role="3cmrfH" value="0" />
                                            </node>
                                          </node>
                                          <node concept="2YIFZM" id="4SLj1$Qo7$c" role="37vLTx">
                                            <ref role="1Pybhc" to="m2vl:GujVCSrw0k" resolve="SortingSystemMpsAdapter" />
                                            <ref role="37wK5l" to="m2vl:GujVCSrw1a" resolve="adapt" />
                                            <node concept="37vLTw" id="4SLj1$Qo7$d" role="37wK5m">
                                              <ref role="3cqZAo" node="4SLj1$PBwbe" resolve="system" />
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3cpWs8" id="4SLj1$Qo7o4" role="3cqZAp">
                              <node concept="3cpWsn" id="4SLj1$Qo7o5" role="3cpWs9">
                                <property role="3TUv4t" value="true" />
                                <property role="TrG5h" value="captured" />
                                <node concept="3uibUv" id="4SLj1$Qo7o6" role="1tU5fm">
                                  <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
                                </node>
                                <node concept="AH0OO" id="4SLj1$Qo7o7" role="33vP2m">
                                  <node concept="37vLTw" id="4SLj1$Qo7o8" role="AHHXb">
                                    <ref role="3cqZAo" node="4SLj1$Qo7nK" resolve="holder" />
                                  </node>
                                  <node concept="3cmrfG" id="4SLj1$Qo7o9" role="AHEQo">
                                    <property role="3cmrfH" value="0" />
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3clFbF" id="4SLj1$Qo7oa" role="3cqZAp">
                              <node concept="2YIFZM" id="4SLj1$Qo7t7" role="3clFbG">
                                <ref role="1Pybhc" to="dxuu:~SwingUtilities" resolve="SwingUtilities" />
                                <ref role="37wK5l" to="dxuu:~SwingUtilities.invokeLater(java.lang.Runnable)" resolve="invokeLater" />
                                <node concept="1bVj0M" id="4SLj1$Qo7t8" role="37wK5m">
                                  <node concept="3clFbS" id="4SLj1$Qo7t9" role="1bW5cS">
                                    <node concept="9aQIb" id="4SLj1$Qo7ta" role="3cqZAp">
                                      <node concept="3clFbS" id="4SLj1$Qo7tb" role="9aQI4">
                                        <node concept="3clFbJ" id="4SLj1$Qo7tc" role="3cqZAp">
                                          <node concept="1Wc70l" id="4SLj1$Qo7td" role="3clFbw">
                                            <node concept="3fqX7Q" id="4SLj1$Qo7te" role="3uHU7B">
                                              <node concept="37vLTw" id="4SLj1$Qo7tg" role="3fr31v">
                                                <ref role="3cqZAo" node="2sHQDGLkfro" resolve="closed" />
                                              </node>
                                            </node>
                                            <node concept="3clFbC" id="4SLj1$Qo7th" role="3uHU7w">
                                              <node concept="37vLTw" id="4SLj1$Qo7ti" role="3uHU7B">
                                                <ref role="3cqZAo" node="4SLj1$Qo6xL" resolve="generation" />
                                              </node>
                                              <node concept="37vLTw" id="4SLj1$Qo7tj" role="3uHU7w">
                                                <ref role="3cqZAo" node="2sHQDGLkfrk" resolve="runGeneration" />
                                              </node>
                                            </node>
                                          </node>
                                          <node concept="3clFbS" id="4SLj1$Qo7tk" role="3clFbx">
                                            <node concept="3clFbF" id="4SLj1$Qo7tl" role="3cqZAp">
                                              <node concept="2OqwBi" id="4SLj1$Qo7$v" role="3clFbG">
                                                <node concept="37vLTw" id="4SLj1$Qo7xQ" role="2Oq$k0">
                                                  <ref role="3cqZAo" node="2sHQDGLkfr0" resolve="snapshotNotice" />
                                                </node>
                                                <node concept="liA8E" id="4SLj1$Qo7$w" role="2OqNvi">
                                                  <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                                  <node concept="2OqwBi" id="4SLj1$Qo7BC" role="37wK5m">
                                                    <node concept="2OqwBi" id="4SLj1$Qo7Av" role="2Oq$k0">
                                                      <node concept="37vLTw" id="4SLj1$Qo7A3" role="2Oq$k0">
                                                        <ref role="3cqZAo" node="4SLj1$Qo7o5" resolve="captured" />
                                                      </node>
                                                      <node concept="liA8E" id="4SLj1$Qo7Aw" role="2OqNvi">
                                                        <ref role="37wK5l" to="qdam:GujVCSpVqY" resolve="universeCardinality" />
                                                      </node>
                                                    </node>
                                                    <node concept="liA8E" id="4SLj1$Qo7BD" role="2OqNvi">
                                                      <ref role="37wK5l" to="xlxw:~BigInteger.toString()" resolve="toString" />
                                                    </node>
                                                  </node>
                                                </node>
                                              </node>
                                            </node>
                                            <node concept="3clFbF" id="4SLj1$Qo7tp" role="3cqZAp">
                                              <node concept="2OqwBi" id="4SLj1$Qo7$M" role="3clFbG">
                                                <node concept="37vLTw" id="4SLj1$Qo7xW" role="2Oq$k0">
                                                  <ref role="3cqZAo" node="2sHQDGLkfqW" resolve="runStatus" />
                                                </node>
                                                <node concept="liA8E" id="4SLj1$Qo7$N" role="2OqNvi">
                                                  <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                                  <node concept="Xl_RD" id="4SLj1$Qo7$O" role="37wK5m">
                                                    <property role="Xl_RC" value="Instantánea capturada; analizando fuera del hilo gráfico…" />
                                                  </node>
                                                </node>
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3cpWs8" id="4SLj1$Qo7ow" role="3cqZAp">
                              <node concept="3cpWsn" id="4SLj1$Qo7ox" role="3cpWs9">
                                <property role="3TUv4t" value="true" />
                                <property role="TrG5h" value="options" />
                                <node concept="3uibUv" id="4SLj1$Qo7oy" role="1tU5fm">
                                  <ref role="3uigEE" to="qdam:GujVCSESvM" resolve="SortingReasoner.Options" />
                                </node>
                                <node concept="2ShNRf" id="4SLj1$Qo7ts" role="33vP2m">
                                  <node concept="1pGfFk" id="4SLj1$Qo7vc" role="2ShVmc">
                                    <ref role="37wK5l" to="qdam:2sHQDGL4F$g" resolve="SortingReasoner.Options" />
                                    <node concept="37vLTw" id="4SLj1$Qo7vd" role="37wK5m">
                                      <ref role="3cqZAo" node="4SLj1$Qo6wm" resolve="budget" />
                                    </node>
                                    <node concept="37vLTw" id="4SLj1$Qo7ve" role="37wK5m">
                                      <ref role="3cqZAo" node="4SLj1$Qo6wp" resolve="witnesses" />
                                    </node>
                                    <node concept="3clFbT" id="4SLj1$Qo7vf" role="37wK5m">
                                      <property role="3clFbU" value="true" />
                                    </node>
                                    <node concept="1bVj0M" id="4SLj1$Qo7vg" role="37wK5m">
                                      <node concept="3clFbS" id="4SLj1$Qo7vh" role="1bW5cS">
                                        <node concept="3clFbF" id="4SLj1$Qo7vi" role="3cqZAp">
                                          <node concept="2OqwBi" id="4SLj1$Qo7$Y" role="3clFbG">
                                            <node concept="37vLTw" id="4SLj1$Qo7y1" role="2Oq$k0">
                                              <ref role="3cqZAo" node="4SLj1$Qo6xQ" resolve="cancelled" />
                                            </node>
                                            <node concept="liA8E" id="4SLj1$Qo7$Z" role="2OqNvi">
                                              <ref role="37wK5l" to="i5cy:~AtomicBoolean.get()" resolve="get" />
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                    <node concept="1adDum" id="4SLj1$Qo7vk" role="37wK5m">
                                      <property role="1adDun" value="0L" />
                                    </node>
                                    <node concept="Rm8GO" id="4SLj1$Qo7y5" role="37wK5m">
                                      <ref role="1Px2BO" to="5zyv:~TimeUnit" resolve="TimeUnit" />
                                      <ref role="Rm8GQ" to="5zyv:~TimeUnit.MILLISECONDS" resolve="MILLISECONDS" />
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3cpWs8" id="4SLj1$Qo7oH" role="3cqZAp">
                              <node concept="3cpWsn" id="4SLj1$Qo7oI" role="3cpWs9">
                                <property role="3TUv4t" value="true" />
                                <property role="TrG5h" value="result" />
                                <node concept="3uibUv" id="4SLj1$Qo7oJ" role="1tU5fm">
                                  <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
                                </node>
                                <node concept="2YIFZM" id="4SLj1$Qo7vo" role="33vP2m">
                                  <ref role="1Pybhc" to="qdam:GujVCSESvu" resolve="SortingReasoner" />
                                  <ref role="37wK5l" to="qdam:2sHQDGL2LTL" resolve="analyze" />
                                  <node concept="37vLTw" id="4SLj1$Qo7vp" role="37wK5m">
                                    <ref role="3cqZAo" node="4SLj1$Qo7o5" resolve="captured" />
                                  </node>
                                  <node concept="37vLTw" id="4SLj1$Qo7vq" role="37wK5m">
                                    <ref role="3cqZAo" node="4SLj1$Qo7ox" resolve="options" />
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3clFbF" id="4SLj1$Qo7oN" role="3cqZAp">
                              <node concept="2YIFZM" id="4SLj1$Qo7vt" role="3clFbG">
                                <ref role="1Pybhc" to="dxuu:~SwingUtilities" resolve="SwingUtilities" />
                                <ref role="37wK5l" to="dxuu:~SwingUtilities.invokeLater(java.lang.Runnable)" resolve="invokeLater" />
                                <node concept="1bVj0M" id="4SLj1$Qo7vu" role="37wK5m">
                                  <node concept="3clFbS" id="4SLj1$Qo7vv" role="1bW5cS">
                                    <node concept="9aQIb" id="4SLj1$Qo7vw" role="3cqZAp">
                                      <node concept="3clFbS" id="4SLj1$Qo7vx" role="9aQI4">
                                        <node concept="3clFbJ" id="4SLj1$Qo7vy" role="3cqZAp">
                                          <node concept="22lmx$" id="4SLj1$Qo7vz" role="3clFbw">
                                            <node concept="37vLTw" id="4SLj1$Qo7v$" role="3uHU7B">
                                              <ref role="3cqZAo" node="2sHQDGLkfro" resolve="closed" />
                                            </node>
                                            <node concept="3y3z36" id="4SLj1$Qo7v_" role="3uHU7w">
                                              <node concept="37vLTw" id="4SLj1$Qo7vA" role="3uHU7B">
                                                <ref role="3cqZAo" node="4SLj1$Qo6xL" resolve="generation" />
                                              </node>
                                              <node concept="37vLTw" id="4SLj1$Qo7vB" role="3uHU7w">
                                                <ref role="3cqZAo" node="2sHQDGLkfrk" resolve="runGeneration" />
                                              </node>
                                            </node>
                                          </node>
                                          <node concept="3clFbS" id="4SLj1$Qo7vC" role="3clFbx">
                                            <node concept="3cpWs6" id="4SLj1$Qo7vD" role="3cqZAp" />
                                          </node>
                                        </node>
                                        <node concept="3clFbF" id="4SLj1$Qo7vE" role="3cqZAp">
                                          <node concept="1rXfSq" id="4SLj1$Qo7vF" role="3clFbG">
                                            <ref role="37wK5l" node="4SLj1$Pc38G" resolve="renderResult" />
                                            <node concept="37vLTw" id="4SLj1$Qo7vG" role="37wK5m">
                                              <ref role="3cqZAo" node="4SLj1$Qo7oI" resolve="result" />
                                            </node>
                                            <node concept="37vLTw" id="4SLj1$Qo7vH" role="37wK5m">
                                              <ref role="3cqZAo" node="4SLj1$PBwbg" resolve="tabs" />
                                            </node>
                                          </node>
                                        </node>
                                        <node concept="3clFbF" id="4SLj1$Qo7vI" role="3cqZAp">
                                          <node concept="2OqwBi" id="4SLj1$Qo7_f" role="3clFbG">
                                            <node concept="37vLTw" id="4SLj1$Qo7y8" role="2Oq$k0">
                                              <ref role="3cqZAo" node="2sHQDGLkfqW" resolve="runStatus" />
                                            </node>
                                            <node concept="liA8E" id="4SLj1$Qo7_g" role="2OqNvi">
                                              <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                              <node concept="3cpWs3" id="4SLj1$Qo7_h" role="37wK5m">
                                                <node concept="3cpWs3" id="4SLj1$Qo7_i" role="3uHU7B">
                                                  <node concept="3cpWs3" id="4SLj1$Qo7_j" role="3uHU7B">
                                                    <node concept="1rXfSq" id="4SLj1$Qo7_k" role="3uHU7B">
                                                      <ref role="37wK5l" node="4SLj1$P50mS" resolve="completionLabel" />
                                                      <node concept="2OqwBi" id="4SLj1$Qo7AF" role="37wK5m">
                                                        <node concept="37vLTw" id="4SLj1$Qo7A7" role="2Oq$k0">
                                                          <ref role="3cqZAo" node="4SLj1$Qo7oI" resolve="result" />
                                                        </node>
                                                        <node concept="liA8E" id="4SLj1$Qo7AG" role="2OqNvi">
                                                          <ref role="37wK5l" to="qdam:GujVCSESEl" resolve="completionReason" />
                                                        </node>
                                                      </node>
                                                    </node>
                                                    <node concept="Xl_RD" id="4SLj1$Qo7_m" role="3uHU7w">
                                                      <property role="Xl_RC" value=" — " />
                                                    </node>
                                                  </node>
                                                  <node concept="2OqwBi" id="4SLj1$Qo7AR" role="3uHU7w">
                                                    <node concept="37vLTw" id="4SLj1$Qo7Ab" role="2Oq$k0">
                                                      <ref role="3cqZAo" node="4SLj1$Qo7oI" resolve="result" />
                                                    </node>
                                                    <node concept="liA8E" id="4SLj1$Qo7AS" role="2OqNvi">
                                                      <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                                                    </node>
                                                  </node>
                                                </node>
                                                <node concept="Xl_RD" id="4SLj1$Qo7_o" role="3uHU7w">
                                                  <property role="Xl_RC" value=" asignaciones exploradas." />
                                                </node>
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                        <node concept="3clFbF" id="4SLj1$Qo7vS" role="3cqZAp">
                                          <node concept="1rXfSq" id="4SLj1$Qo7vT" role="3clFbG">
                                            <ref role="37wK5l" node="4SLj1$PmYCf" resolve="rebuildSimulation" />
                                            <node concept="37vLTw" id="4SLj1$Qo7vU" role="37wK5m">
                                              <ref role="3cqZAo" node="4SLj1$Qo7o5" resolve="captured" />
                                            </node>
                                          </node>
                                        </node>
                                        <node concept="3clFbF" id="4SLj1$Qo7vV" role="3cqZAp">
                                          <node concept="2OqwBi" id="4SLj1$Qo7_Q" role="3clFbG">
                                            <node concept="37vLTw" id="4SLj1$Qo7yk" role="2Oq$k0">
                                              <ref role="3cqZAo" node="2sHQDGLkfqK" resolve="cancelButton" />
                                            </node>
                                            <node concept="liA8E" id="4SLj1$Qo7_R" role="2OqNvi">
                                              <ref role="37wK5l" to="dxuu:~AbstractButton.setEnabled(boolean)" resolve="setEnabled" />
                                              <node concept="3clFbT" id="4SLj1$Qo7_S" role="37wK5m" />
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3cpWs3" id="4SLj1$Qo7pl" role="37wK5m">
                  <node concept="Xl_RD" id="4SLj1$Qo7pm" role="3uHU7B">
                    <property role="Xl_RC" value="SortingDSL-reasoner-" />
                  </node>
                  <node concept="37vLTw" id="4SLj1$Qo7pn" role="3uHU7w">
                    <ref role="3cqZAo" node="4SLj1$Qo6xL" resolve="generation" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Qo6_5" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Qo7wd" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Qo7pq" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLtGeQ" resolve="worker" />
            </node>
            <node concept="liA8E" id="4SLj1$Qo7we" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~Thread.start()" resolve="start" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PBwfN" role="1B3o_S" />
      <node concept="3cqZAl" id="4SLj1$PBwfO" role="3clF45" />
    </node>
    <node concept="3clFb_" id="4SLj1$Pc38G" role="jymVt">
      <property role="TrG5h" value="renderResult" />
      <node concept="37vLTG" id="4SLj1$Pc38H" role="3clF46">
        <property role="TrG5h" value="r" />
        <node concept="3uibUv" id="4SLj1$Pc38I" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$Pc38J" role="3clF46">
        <property role="TrG5h" value="tabs" />
        <node concept="3uibUv" id="4SLj1$Pc38K" role="1tU5fm">
          <ref role="3uigEE" to="dxuu:~JTabbedPane" resolve="JTabbedPane" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$Q4PL3" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$Q4PHm" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Q4PHl" role="3cpWs9">
            <property role="TrG5h" value="denominator" />
            <node concept="3uibUv" id="4SLj1$Q4PHn" role="1tU5fm">
              <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
            </node>
            <node concept="1eOMI4" id="4SLj1$Q4PHs" role="33vP2m">
              <node concept="3K4zz7" id="4SLj1$Q4PHr" role="1eOMHV">
                <node concept="2OqwBi" id="4SLj1$Q4Qyj" role="3K4Cdx">
                  <node concept="37vLTw" id="4SLj1$Q4POs" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                  </node>
                  <node concept="liA8E" id="4SLj1$Q4Qyk" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESEd" resolve="isComplete" />
                  </node>
                </node>
                <node concept="2OqwBi" id="4SLj1$Q4Qyu" role="3K4E3e">
                  <node concept="37vLTw" id="4SLj1$Q4POw" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                  </node>
                  <node concept="liA8E" id="4SLj1$Q4Qyv" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                  </node>
                </node>
                <node concept="2OqwBi" id="4SLj1$Q4QyD" role="3K4GZi">
                  <node concept="37vLTw" id="4SLj1$Q4PO$" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                  </node>
                  <node concept="liA8E" id="4SLj1$Q4QyE" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PHt" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4Qzc" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4POC" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfr8" resolve="overviewPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4Qzd" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.removeAll()" resolve="removeAll" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PHv" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4QzJ" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4POG" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfr8" resolve="overviewPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4QzK" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.setLayout(java.awt.LayoutManager)" resolve="setLayout" />
              <node concept="2ShNRf" id="4SLj1$Q4QIq" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$Q4QIA" role="2ShVmc">
                  <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                  <node concept="3cmrfG" id="4SLj1$Q4QIB" role="37wK5m">
                    <property role="3cmrfH" value="8" />
                  </node>
                  <node concept="3cmrfG" id="4SLj1$Q4QIC" role="37wK5m">
                    <property role="3cmrfH" value="8" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PH$" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4Q$k" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4PON" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfr8" resolve="overviewPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4Q$l" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="1rXfSq" id="4SLj1$Q4Q$m" role="37wK5m">
                <ref role="37wK5l" node="4SLj1$P2ihs" resolve="stateHeader" />
              </node>
              <node concept="10M0yZ" id="4SLj1$Q4QIF" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Q4PHD" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Q4PHC" role="3cpWs9">
            <property role="TrG5h" value="content" />
            <node concept="3uibUv" id="4SLj1$Q4PHE" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Q4POR" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$Q4PPh" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$Q4Q$o" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$Q4Q$$" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                    <node concept="3cmrfG" id="4SLj1$Q4Q$_" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$Q4Q$A" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PHJ" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4Q$U" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4PPn" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$Q4PHC" resolve="content" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4Q$V" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="4SLj1$Q4QII" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createEmptyBorder(int,int,int,int)" resolve="createEmptyBorder" />
                <node concept="3cmrfG" id="4SLj1$Q4QIJ" role="37wK5m">
                  <property role="3cmrfH" value="8" />
                </node>
                <node concept="3cmrfG" id="4SLj1$Q4QIK" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
                <node concept="3cmrfG" id="4SLj1$Q4QIL" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
                <node concept="3cmrfG" id="4SLj1$Q4QIM" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Q4PHR" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Q4PHQ" role="3cpWs9">
            <property role="TrG5h" value="metrics" />
            <node concept="3uibUv" id="4SLj1$Q4PHS" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Q4PPu" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$Q4PPS" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$Q4Q_1" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$Q4Q_x" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~GridLayout.&lt;init&gt;(int,int,int,int)" resolve="GridLayout" />
                    <node concept="3cmrfG" id="4SLj1$Q4Q_y" role="37wK5m">
                      <property role="3cmrfH" value="0" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$Q4Q_z" role="37wK5m">
                      <property role="3cmrfH" value="3" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$Q4Q_$" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$Q4Q__" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PHZ" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PI0" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$P6upL" resolve="addMetric" />
            <node concept="37vLTw" id="4SLj1$Q4PI1" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$Q4PHQ" resolve="metrics" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PI2" role="37wK5m">
              <property role="Xl_RC" value="Universo" />
            </node>
            <node concept="2OqwBi" id="4SLj1$Q4QJ5" role="37wK5m">
              <node concept="2OqwBi" id="4SLj1$Q4Q_R" role="2Oq$k0">
                <node concept="37vLTw" id="4SLj1$Q4PQ8" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                </node>
                <node concept="liA8E" id="4SLj1$Q4Q_S" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESDD" resolve="universeSize" />
                </node>
              </node>
              <node concept="liA8E" id="4SLj1$Q4QJ6" role="2OqNvi">
                <ref role="37wK5l" to="xlxw:~BigInteger.toString()" resolve="toString" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PI5" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PI6" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$P6upL" resolve="addMetric" />
            <node concept="37vLTw" id="4SLj1$Q4PI7" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$Q4PHQ" resolve="metrics" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PI8" role="37wK5m">
              <property role="Xl_RC" value="Asignaciones exploradas" />
            </node>
            <node concept="2OqwBi" id="4SLj1$Q4QJp" role="37wK5m">
              <node concept="2OqwBi" id="4SLj1$Q4QAa" role="2Oq$k0">
                <node concept="37vLTw" id="4SLj1$Q4PQk" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                </node>
                <node concept="liA8E" id="4SLj1$Q4QAb" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
                </node>
              </node>
              <node concept="liA8E" id="4SLj1$Q4QJq" role="2OqNvi">
                <ref role="37wK5l" to="xlxw:~BigInteger.toString()" resolve="toString" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PIb" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PIc" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$P6upL" resolve="addMetric" />
            <node concept="37vLTw" id="4SLj1$Q4PId" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$Q4PHQ" resolve="metrics" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PIe" role="37wK5m">
              <property role="Xl_RC" value="Asignaciones cubiertas" />
            </node>
            <node concept="3cpWs3" id="4SLj1$Q4PIf" role="37wK5m">
              <node concept="3cpWs3" id="4SLj1$Q4PIg" role="3uHU7B">
                <node concept="3cpWs3" id="4SLj1$Q4PIh" role="3uHU7B">
                  <node concept="2OqwBi" id="4SLj1$Q4QAl" role="3uHU7B">
                    <node concept="37vLTw" id="4SLj1$Q4PQo" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Q4QAm" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESE7" resolve="coveredAssignments" />
                    </node>
                  </node>
                  <node concept="Xl_RD" id="4SLj1$Q4PIj" role="3uHU7w">
                    <property role="Xl_RC" value=" (" />
                  </node>
                </node>
                <node concept="1rXfSq" id="4SLj1$Q4PIk" role="3uHU7w">
                  <ref role="37wK5l" node="4SLj1$P50mq" resolve="percentOf" />
                  <node concept="2OqwBi" id="4SLj1$Q4QAw" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$Q4PQs" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Q4QAx" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESE7" resolve="coveredAssignments" />
                    </node>
                  </node>
                  <node concept="37vLTw" id="4SLj1$Q4PIm" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$Q4PHl" resolve="denominator" />
                  </node>
                </node>
              </node>
              <node concept="Xl_RD" id="4SLj1$Q4PIn" role="3uHU7w">
                <property role="Xl_RC" value=")" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PIo" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PIp" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$P6upL" resolve="addMetric" />
            <node concept="37vLTw" id="4SLj1$Q4PIq" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$Q4PHQ" resolve="metrics" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PIr" role="37wK5m">
              <property role="Xl_RC" value="Clasificación única" />
            </node>
            <node concept="3cpWs3" id="4SLj1$Q4PIs" role="37wK5m">
              <node concept="3cpWs3" id="4SLj1$Q4PIt" role="3uHU7B">
                <node concept="3cpWs3" id="4SLj1$Q4PIu" role="3uHU7B">
                  <node concept="2OqwBi" id="4SLj1$Q4QAF" role="3uHU7B">
                    <node concept="37vLTw" id="4SLj1$Q4PQw" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Q4QAG" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                    </node>
                  </node>
                  <node concept="Xl_RD" id="4SLj1$Q4PIw" role="3uHU7w">
                    <property role="Xl_RC" value=" (" />
                  </node>
                </node>
                <node concept="1rXfSq" id="4SLj1$Q4PIx" role="3uHU7w">
                  <ref role="37wK5l" node="4SLj1$P50mq" resolve="percentOf" />
                  <node concept="2OqwBi" id="4SLj1$Q4QAQ" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$Q4PQ$" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Q4QAR" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDV" resolve="uniquelyClassifiedAssignments" />
                    </node>
                  </node>
                  <node concept="37vLTw" id="4SLj1$Q4PIz" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$Q4PHl" resolve="denominator" />
                  </node>
                </node>
              </node>
              <node concept="Xl_RD" id="4SLj1$Q4PI$" role="3uHU7w">
                <property role="Xl_RC" value=")" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PI_" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PIA" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$P6upL" resolve="addMetric" />
            <node concept="37vLTw" id="4SLj1$Q4PIB" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$Q4PHQ" resolve="metrics" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PIC" role="37wK5m">
              <property role="Xl_RC" value="Sin clasificar" />
            </node>
            <node concept="3cpWs3" id="4SLj1$Q4PID" role="37wK5m">
              <node concept="3cpWs3" id="4SLj1$Q4PIE" role="3uHU7B">
                <node concept="3cpWs3" id="4SLj1$Q4PIF" role="3uHU7B">
                  <node concept="2OqwBi" id="4SLj1$Q4QB1" role="3uHU7B">
                    <node concept="37vLTw" id="4SLj1$Q4PQC" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Q4QB2" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                    </node>
                  </node>
                  <node concept="Xl_RD" id="4SLj1$Q4PIH" role="3uHU7w">
                    <property role="Xl_RC" value=" (" />
                  </node>
                </node>
                <node concept="1rXfSq" id="4SLj1$Q4PII" role="3uHU7w">
                  <ref role="37wK5l" node="4SLj1$P50mq" resolve="percentOf" />
                  <node concept="2OqwBi" id="4SLj1$Q4QBc" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$Q4PQG" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Q4QBd" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                    </node>
                  </node>
                  <node concept="37vLTw" id="4SLj1$Q4PIK" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$Q4PHl" resolve="denominator" />
                  </node>
                </node>
              </node>
              <node concept="Xl_RD" id="4SLj1$Q4PIL" role="3uHU7w">
                <property role="Xl_RC" value=")" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PIM" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PIN" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$P6upL" resolve="addMetric" />
            <node concept="37vLTw" id="4SLj1$Q4PIO" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$Q4PHQ" resolve="metrics" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PIP" role="37wK5m">
              <property role="Xl_RC" value="Conflictos" />
            </node>
            <node concept="3cpWs3" id="4SLj1$Q4PIQ" role="37wK5m">
              <node concept="3cpWs3" id="4SLj1$Q4PIR" role="3uHU7B">
                <node concept="3cpWs3" id="4SLj1$Q4PIS" role="3uHU7B">
                  <node concept="2OqwBi" id="4SLj1$Q4QBn" role="3uHU7B">
                    <node concept="37vLTw" id="4SLj1$Q4PQK" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Q4QBo" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                    </node>
                  </node>
                  <node concept="Xl_RD" id="4SLj1$Q4PIU" role="3uHU7w">
                    <property role="Xl_RC" value=" (" />
                  </node>
                </node>
                <node concept="1rXfSq" id="4SLj1$Q4PIV" role="3uHU7w">
                  <ref role="37wK5l" node="4SLj1$P50mq" resolve="percentOf" />
                  <node concept="2OqwBi" id="4SLj1$Q4QBy" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$Q4PQO" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Q4QBz" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                    </node>
                  </node>
                  <node concept="37vLTw" id="4SLj1$Q4PIX" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$Q4PHl" resolve="denominator" />
                  </node>
                </node>
              </node>
              <node concept="Xl_RD" id="4SLj1$Q4PIY" role="3uHU7w">
                <property role="Xl_RC" value=")" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Q4PJ0" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Q4PIZ" role="3cpWs9">
            <property role="TrG5h" value="status" />
            <node concept="3uibUv" id="4SLj1$Q4PJ1" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="3K4zz7" id="4SLj1$Q4PJ8" role="33vP2m">
              <node concept="2OqwBi" id="4SLj1$Q4QBH" role="3K4Cdx">
                <node concept="37vLTw" id="4SLj1$Q4PQS" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                </node>
                <node concept="liA8E" id="4SLj1$Q4QBI" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESEd" resolve="isComplete" />
                </node>
              </node>
              <node concept="Xl_RD" id="4SLj1$Q4PJ3" role="3K4E3e">
                <property role="Xl_RC" value="Análisis completo" />
              </node>
              <node concept="3cpWs3" id="4SLj1$Q4PJ4" role="3K4GZi">
                <node concept="Xl_RD" id="4SLj1$Q4PJ5" role="3uHU7B">
                  <property role="Xl_RC" value="Análisis parcial — " />
                </node>
                <node concept="1rXfSq" id="4SLj1$Q4PJ6" role="3uHU7w">
                  <ref role="37wK5l" node="4SLj1$P50mS" resolve="completionLabel" />
                  <node concept="2OqwBi" id="4SLj1$Q4QBS" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$Q4PQW" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Q4QBT" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESEl" resolve="completionReason" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$Q4PJ9" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4QC3" role="3clFbw">
            <node concept="37vLTw" id="4SLj1$Q4PR0" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4QC4" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSESEr" resolve="statisticsArePartial" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$Q4PJc" role="3clFbx">
            <node concept="3clFbF" id="4SLj1$Q4PJd" role="3cqZAp">
              <node concept="d57v9" id="4SLj1$Q4PJe" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$Q4PJf" role="37vLTJ">
                  <ref role="3cqZAo" node="4SLj1$Q4PIZ" resolve="status" />
                </node>
                <node concept="Xl_RD" id="4SLj1$Q4PJg" role="37vLTx">
                  <property role="Xl_RC" value=" · Estadísticas parciales" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Q4PJi" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Q4PJh" role="3cpWs9">
            <property role="TrG5h" value="notes" />
            <node concept="3uibUv" id="4SLj1$Q4PJj" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Q4PR2" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$Q4PRs" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$Q4QC5" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$Q4QC_" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~GridLayout.&lt;init&gt;(int,int,int,int)" resolve="GridLayout" />
                    <node concept="3cmrfG" id="4SLj1$Q4QCA" role="37wK5m">
                      <property role="3cmrfH" value="0" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$Q4QCB" role="37wK5m">
                      <property role="3cmrfH" value="1" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$Q4QCC" role="37wK5m">
                      <property role="3cmrfH" value="0" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$Q4QCD" role="37wK5m">
                      <property role="3cmrfH" value="6" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Q4PJr" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Q4PJq" role="3cpWs9">
            <property role="TrG5h" value="statusLabel" />
            <node concept="3uibUv" id="4SLj1$Q4PJs" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Q4PRy" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$Q4PRU" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                <node concept="37vLTw" id="4SLj1$Q4PRV" role="37wK5m">
                  <ref role="3cqZAo" node="4SLj1$Q4PIZ" resolve="status" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PJv" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4QCZ" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4PRY" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$Q4PJq" resolve="statusLabel" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4QD0" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setFont(java.awt.Font)" resolve="setFont" />
              <node concept="2OqwBi" id="4SLj1$Q4RFa" role="37wK5m">
                <node concept="2OqwBi" id="4SLj1$Q4R$4" role="2Oq$k0">
                  <node concept="37vLTw" id="4SLj1$Q4QJ_" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$Q4PJq" resolve="statusLabel" />
                  </node>
                  <node concept="liA8E" id="4SLj1$Q4R$5" role="2OqNvi">
                    <ref role="37wK5l" to="z60i:~Component.getFont()" resolve="getFont" />
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$Q4RFb" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Font.deriveFont(int)" resolve="deriveFont" />
                  <node concept="10M0yZ" id="4SLj1$Q4RFc" role="37wK5m">
                    <ref role="1PxDUh" to="z60i:~Font" resolve="Font" />
                    <ref role="3cqZAo" to="z60i:~Font.BOLD" resolve="BOLD" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PJ$" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4QDu" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4PS5" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$Q4PJh" resolve="notes" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4QDv" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$Q4QDw" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$Q4PJq" resolve="statusLabel" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PJB" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4QDV" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4PSa" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$Q4PJh" resolve="notes" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4QDW" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="2ShNRf" id="4SLj1$Q4QJE" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$Q4R2G" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                  <node concept="1eOMI4" id="4SLj1$Q4R2H" role="37wK5m">
                    <node concept="3K4zz7" id="4SLj1$Q4R2I" role="1eOMHV">
                      <node concept="2OqwBi" id="4SLj1$Q4RFn" role="3K4Cdx">
                        <node concept="37vLTw" id="4SLj1$Q4R$8" role="2Oq$k0">
                          <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                        </node>
                        <node concept="liA8E" id="4SLj1$Q4RFo" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSESEd" resolve="isComplete" />
                        </node>
                      </node>
                      <node concept="3cpWs3" id="4SLj1$Q4R2K" role="3K4E3e">
                        <node concept="3cpWs3" id="4SLj1$Q4R2L" role="3uHU7B">
                          <node concept="Xl_RD" id="4SLj1$Q4R2M" role="3uHU7B">
                            <property role="Xl_RC" value="Denominador: universo completo (" />
                          </node>
                          <node concept="37vLTw" id="4SLj1$Q4R2N" role="3uHU7w">
                            <ref role="3cqZAo" node="4SLj1$Q4PHl" resolve="denominator" />
                          </node>
                        </node>
                        <node concept="Xl_RD" id="4SLj1$Q4R2O" role="3uHU7w">
                          <property role="Xl_RC" value=")." />
                        </node>
                      </node>
                      <node concept="3cpWs3" id="4SLj1$Q4R2P" role="3K4GZi">
                        <node concept="3cpWs3" id="4SLj1$Q4R2Q" role="3uHU7B">
                          <node concept="Xl_RD" id="4SLj1$Q4R2R" role="3uHU7B">
                            <property role="Xl_RC" value="Denominador: " />
                          </node>
                          <node concept="37vLTw" id="4SLj1$Q4R2S" role="3uHU7w">
                            <ref role="3cqZAo" node="4SLj1$Q4PHl" resolve="denominator" />
                          </node>
                        </node>
                        <node concept="Xl_RD" id="4SLj1$Q4R2T" role="3uHU7w">
                          <property role="Xl_RC" value=" asignaciones exploradas." />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PJR" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4QE_" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4PSs" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$Q4PJh" resolve="notes" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4QEA" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="2ShNRf" id="4SLj1$Q4R2U" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$Q4ReZ" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                  <node concept="Xl_RD" id="4SLj1$Q4Rf0" role="37wK5m">
                    <property role="Xl_RC" value="Los resultados corresponden a la instantánea capturada al iniciar este análisis." />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Q4PJW" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Q4PJV" role="3cpWs9">
            <property role="TrG5h" value="stack" />
            <node concept="3uibUv" id="4SLj1$Q4PJX" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Q4PSw" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$Q4PSU" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$Q4QED" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$Q4QEP" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                    <node concept="3cmrfG" id="4SLj1$Q4QEQ" role="37wK5m">
                      <property role="3cmrfH" value="0" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$Q4QER" role="37wK5m">
                      <property role="3cmrfH" value="12" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PK2" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4QFi" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4PT0" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$Q4PJV" resolve="stack" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4QFj" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$Q4QFk" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$Q4PHQ" resolve="metrics" />
              </node>
              <node concept="10M0yZ" id="4SLj1$Q4Rf3" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PK6" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4QFK" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4PT6" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$Q4PJV" resolve="stack" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4QFL" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$Q4QFM" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$Q4PJh" resolve="notes" />
              </node>
              <node concept="10M0yZ" id="4SLj1$Q4Rf6" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PKa" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4QGe" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4PTc" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$Q4PHC" resolve="content" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4QGf" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$Q4QGg" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$Q4PJV" resolve="stack" />
              </node>
              <node concept="10M0yZ" id="4SLj1$Q4Rf9" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PKe" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4QGM" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4PTi" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfr8" resolve="overviewPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4QGN" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="2ShNRf" id="4SLj1$Q4Rfa" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$Q4Rzn" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
                  <node concept="37vLTw" id="4SLj1$Q4Rzo" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$Q4PHC" resolve="content" />
                  </node>
                </node>
              </node>
              <node concept="10M0yZ" id="4SLj1$Q4Rzr" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PKj" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PKk" role="3clFbG">
            <ref role="37wK5l" node="2sHQDGLkfE6" resolve="replaceTab" />
            <node concept="37vLTw" id="4SLj1$Q4PKl" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$Pc38J" resolve="tabs" />
            </node>
            <node concept="3cmrfG" id="4SLj1$Q4PKm" role="37wK5m">
              <property role="3cmrfH" value="1" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PKn" role="37wK5m">
              <property role="Xl_RC" value="Contraejemplos" />
            </node>
            <node concept="1rXfSq" id="4SLj1$Q4PKo" role="37wK5m">
              <ref role="37wK5l" node="4SLj1$P7bWp" resolve="counterexamples" />
              <node concept="37vLTw" id="4SLj1$Q4PKp" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PKq" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PKr" role="3clFbG">
            <ref role="37wK5l" node="2sHQDGLkfE6" resolve="replaceTab" />
            <node concept="37vLTw" id="4SLj1$Q4PKs" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$Pc38J" resolve="tabs" />
            </node>
            <node concept="3cmrfG" id="4SLj1$Q4PKt" role="37wK5m">
              <property role="3cmrfH" value="2" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PKu" role="37wK5m">
              <property role="Xl_RC" value="Reglas" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Q4PTn" role="37wK5m">
              <node concept="1pGfFk" id="4SLj1$Q4QxN" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
                <node concept="1rXfSq" id="4SLj1$Q4QxO" role="37wK5m">
                  <ref role="37wK5l" node="4SLj1$P8Mr9" resolve="rulesTable" />
                  <node concept="37vLTw" id="4SLj1$Q4QxP" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PKy" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PKz" role="3clFbG">
            <ref role="37wK5l" node="2sHQDGLkfE6" resolve="replaceTab" />
            <node concept="37vLTw" id="4SLj1$Q4PK$" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$Pc38J" resolve="tabs" />
            </node>
            <node concept="3cmrfG" id="4SLj1$Q4PK_" role="37wK5m">
              <property role="3cmrfH" value="3" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PKA" role="37wK5m">
              <property role="Xl_RC" value="Zonas" />
            </node>
            <node concept="1rXfSq" id="4SLj1$Q4PKB" role="37wK5m">
              <ref role="37wK5l" node="2iHTHheZPXv" resolve="zonesSection" />
              <node concept="37vLTw" id="4SLj1$Q4PKC" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PKD" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PKE" role="3clFbG">
            <ref role="37wK5l" node="2sHQDGLkfE6" resolve="replaceTab" />
            <node concept="37vLTw" id="4SLj1$Q4PKF" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$Pc38J" resolve="tabs" />
            </node>
            <node concept="3cmrfG" id="4SLj1$Q4PKG" role="37wK5m">
              <property role="3cmrfH" value="4" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PKH" role="37wK5m">
              <property role="Xl_RC" value="Solapamientos" />
            </node>
            <node concept="1rXfSq" id="4SLj1$Q4PKI" role="37wK5m">
              <ref role="37wK5l" node="4SLj1$Pan1$" resolve="overlapView" />
              <node concept="37vLTw" id="4SLj1$Q4PKJ" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PKK" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PKL" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$PdNTN" resolve="updatePropertyStatus" />
            <node concept="37vLTw" id="4SLj1$Q4PKM" role="37wK5m">
              <ref role="3cqZAo" node="2sHQDGLDYip" resolve="coverageStatus" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PKN" role="37wK5m">
              <property role="Xl_RC" value="Cobertura" />
            </node>
            <node concept="2OqwBi" id="4SLj1$Q4QH0" role="37wK5m">
              <node concept="37vLTw" id="4SLj1$Q4QxS" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
              </node>
              <node concept="liA8E" id="4SLj1$Q4QH1" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESEy" resolve="coverage" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PKP" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PKQ" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$PdNTN" resolve="updatePropertyStatus" />
            <node concept="37vLTw" id="4SLj1$Q4PKR" role="37wK5m">
              <ref role="3cqZAo" node="2sHQDGLDYit" resolve="consistencyStatus" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PKS" role="37wK5m">
              <property role="Xl_RC" value="Consistencia" />
            </node>
            <node concept="2OqwBi" id="4SLj1$Q4QHb" role="37wK5m">
              <node concept="37vLTw" id="4SLj1$Q4QxW" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
              </node>
              <node concept="liA8E" id="4SLj1$Q4QHc" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESEC" resolve="consistency" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PKU" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Q4PKV" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$PdNTN" resolve="updatePropertyStatus" />
            <node concept="37vLTw" id="4SLj1$Q4PKW" role="37wK5m">
              <ref role="3cqZAo" node="2sHQDGLDYix" resolve="determinismStatus" />
            </node>
            <node concept="Xl_RD" id="4SLj1$Q4PKX" role="37wK5m">
              <property role="Xl_RC" value="Determinismo total" />
            </node>
            <node concept="2OqwBi" id="4SLj1$Q4QHm" role="37wK5m">
              <node concept="37vLTw" id="4SLj1$Q4Qy0" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$Pc38H" resolve="r" />
              </node>
              <node concept="liA8E" id="4SLj1$Q4QHn" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESEI" resolve="totalDeterminism" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PKZ" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4QHR" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4Qy4" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfr8" resolve="overviewPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4QHS" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.revalidate()" resolve="revalidate" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Q4PL1" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Q4QIo" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Q4Qy8" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfr8" resolve="overviewPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$Q4QIp" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Component.repaint()" resolve="repaint" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$Pc3cm" role="1B3o_S" />
      <node concept="3cqZAl" id="4SLj1$Pc3cn" role="3clF45" />
    </node>
    <node concept="3clFb_" id="2sHQDGLkfE6" role="jymVt">
      <property role="TrG5h" value="replaceTab" />
      <node concept="37vLTG" id="2sHQDGLkfE7" role="3clF46">
        <property role="TrG5h" value="tabs" />
        <node concept="3uibUv" id="2sHQDGLkfE8" role="1tU5fm">
          <ref role="3uigEE" to="dxuu:~JTabbedPane" resolve="JTabbedPane" />
        </node>
      </node>
      <node concept="37vLTG" id="2sHQDGLkfE9" role="3clF46">
        <property role="TrG5h" value="index" />
        <node concept="10Oyi0" id="2sHQDGLkfEa" role="1tU5fm" />
      </node>
      <node concept="37vLTG" id="2sHQDGLkfEb" role="3clF46">
        <property role="TrG5h" value="title" />
        <node concept="3uibUv" id="2sHQDGLkfEc" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="37vLTG" id="2sHQDGLkfEd" role="3clF46">
        <property role="TrG5h" value="component" />
        <node concept="3uibUv" id="2sHQDGLkfEe" role="1tU5fm">
          <ref role="3uigEE" to="z60i:~Component" resolve="Component" />
        </node>
      </node>
      <node concept="3clFbS" id="2sHQDGLkfEf" role="3clF47">
        <node concept="3clFbF" id="2sHQDGLkfEg" role="3cqZAp">
          <node concept="2OqwBi" id="2sHQDGLkhTJ" role="3clFbG">
            <node concept="37vLTw" id="2sHQDGLkgmU" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfE7" resolve="tabs" />
            </node>
            <node concept="liA8E" id="2sHQDGLkhTK" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTabbedPane.setComponentAt(int,java.awt.Component)" resolve="setComponentAt" />
              <node concept="37vLTw" id="2sHQDGLkhTL" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLkfE9" resolve="index" />
              </node>
              <node concept="37vLTw" id="2sHQDGLkhTM" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLkfEd" resolve="component" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2sHQDGLkfEk" role="3cqZAp">
          <node concept="2OqwBi" id="2sHQDGLkhTX" role="3clFbG">
            <node concept="37vLTw" id="2sHQDGLkgn0" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfE7" resolve="tabs" />
            </node>
            <node concept="liA8E" id="2sHQDGLkhTY" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTabbedPane.setTitleAt(int,java.lang.String)" resolve="setTitleAt" />
              <node concept="37vLTw" id="2sHQDGLkhTZ" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLkfE9" resolve="index" />
              </node>
              <node concept="37vLTw" id="2sHQDGLkhU0" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLkfEb" resolve="title" />
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2sHQDGLkfEo" role="1B3o_S" />
      <node concept="3cqZAl" id="2sHQDGLkfEp" role="3clF45" />
    </node>
    <node concept="3clFb_" id="4SLj1$P7bWp" role="jymVt">
      <property role="TrG5h" value="counterexamples" />
      <node concept="37vLTG" id="4SLj1$P7bWq" role="3clF46">
        <property role="TrG5h" value="r" />
        <node concept="3uibUv" id="4SLj1$P7bWr" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$QgYgp" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$QgYaX" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QgYaW" role="3cpWs9">
            <property role="TrG5h" value="columns" />
            <node concept="10Q1$e" id="4SLj1$QgYaZ" role="1tU5fm">
              <node concept="3uibUv" id="4SLj1$QgYaY" role="10Q1$1">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
            <node concept="2BsdOp" id="4SLj1$QgYb4" role="33vP2m">
              <node concept="Xl_RD" id="4SLj1$QgYb0" role="2BsfMF">
                <property role="Xl_RC" value="Tipo" />
              </node>
              <node concept="Xl_RD" id="4SLj1$QgYb1" role="2BsfMF">
                <property role="Xl_RC" value="Valores de atributos" />
              </node>
              <node concept="Xl_RD" id="4SLj1$QgYb2" role="2BsfMF">
                <property role="Xl_RC" value="Reglas satisfechas" />
              </node>
              <node concept="Xl_RD" id="4SLj1$QgYb3" role="2BsfMF">
                <property role="Xl_RC" value="Destinos alcanzados" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QgYb6" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QgYb5" role="3cpWs9">
            <property role="TrG5h" value="model" />
            <node concept="3uibUv" id="4SLj1$QgYb7" role="1tU5fm">
              <ref role="3uigEE" to="c8ee:~DefaultTableModel" resolve="DefaultTableModel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QgYb8" role="33vP2m">
              <node concept="YeOm9" id="4SLj1$QgYb9" role="2ShVmc">
                <node concept="1Y3b0j" id="4SLj1$QgYba" role="YeSDq">
                  <ref role="1Y3XeK" to="c8ee:~DefaultTableModel" resolve="DefaultTableModel" />
                  <ref role="37wK5l" to="c8ee:~DefaultTableModel.&lt;init&gt;(java.lang.Object[],int)" resolve="DefaultTableModel" />
                  <node concept="3clFb_" id="4SLj1$QgYbb" role="jymVt">
                    <property role="TrG5h" value="isCellEditable" />
                    <node concept="37vLTG" id="4SLj1$QgYbc" role="3clF46">
                      <property role="TrG5h" value="row" />
                      <node concept="10Oyi0" id="4SLj1$QgYbd" role="1tU5fm" />
                    </node>
                    <node concept="37vLTG" id="4SLj1$QgYbe" role="3clF46">
                      <property role="TrG5h" value="column" />
                      <node concept="10Oyi0" id="4SLj1$QgYbf" role="1tU5fm" />
                    </node>
                    <node concept="3clFbS" id="4SLj1$QgYbg" role="3clF47">
                      <node concept="3cpWs6" id="4SLj1$QgYbh" role="3cqZAp">
                        <node concept="3clFbT" id="4SLj1$QgYbi" role="3cqZAk" />
                      </node>
                    </node>
                    <node concept="3Tm1VV" id="4SLj1$QgYbj" role="1B3o_S" />
                    <node concept="10P_77" id="4SLj1$QgYbk" role="3clF45" />
                  </node>
                  <node concept="37vLTw" id="4SLj1$QgYbl" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$QgYaW" resolve="columns" />
                  </node>
                  <node concept="3cmrfG" id="4SLj1$QgYbm" role="37wK5m">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYbn" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$QgYbo" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$Pl1rZ" resolve="appendWitnessRows" />
            <node concept="37vLTw" id="4SLj1$QgYbp" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$QgYb5" resolve="model" />
            </node>
            <node concept="37vLTw" id="4SLj1$QgYbq" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
            </node>
            <node concept="Xl_RD" id="4SLj1$QgYbr" role="37wK5m">
              <property role="Xl_RC" value="Sin cobertura" />
            </node>
            <node concept="2OqwBi" id="4SLj1$QgZAZ" role="37wK5m">
              <node concept="37vLTw" id="4SLj1$QgYy_" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
              </node>
              <node concept="liA8E" id="4SLj1$QgZB0" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESFP" resolve="uncoveredWitnesses" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYbt" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$QgYbu" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$Pl1rZ" resolve="appendWitnessRows" />
            <node concept="37vLTw" id="4SLj1$QgYbv" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$QgYb5" resolve="model" />
            </node>
            <node concept="37vLTw" id="4SLj1$QgYbw" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
            </node>
            <node concept="Xl_RD" id="4SLj1$QgYbx" role="37wK5m">
              <property role="Xl_RC" value="Inconsistencia" />
            </node>
            <node concept="2OqwBi" id="4SLj1$QgZBa" role="37wK5m">
              <node concept="37vLTw" id="4SLj1$QgYyD" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
              </node>
              <node concept="liA8E" id="4SLj1$QgZBb" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESFW" resolve="conflictWitnesses" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QgYb$" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QgYbz" role="3cpWs9">
            <property role="TrG5h" value="allWitnesses" />
            <node concept="3uibUv" id="4SLj1$QgYb_" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="3uibUv" id="4SLj1$QgYbA" role="11_B2D">
                <ref role="3uigEE" to="qdam:GujVCSESyE" resolve="SortingReasoner.Witness" />
              </node>
            </node>
            <node concept="2ShNRf" id="4SLj1$QgYyF" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QgYyK" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~ArrayList.&lt;init&gt;()" resolve="ArrayList" />
                <node concept="3uibUv" id="4SLj1$QgYyL" role="1pMfVU">
                  <ref role="3uigEE" to="qdam:GujVCSESyE" resolve="SortingReasoner.Witness" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYbD" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QgZDu" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QgYyO" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QgYbz" resolve="allWitnesses" />
            </node>
            <node concept="liA8E" id="4SLj1$QgZDv" role="2OqNvi">
              <ref role="37wK5l" to="33ny:~List.addAll(java.util.Collection)" resolve="addAll" />
              <node concept="2OqwBi" id="4SLj1$Qh1ol" role="37wK5m">
                <node concept="37vLTw" id="4SLj1$QgZW0" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
                </node>
                <node concept="liA8E" id="4SLj1$Qh1om" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESFP" resolve="uncoveredWitnesses" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYbG" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QgZFN" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QgYyT" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QgYbz" resolve="allWitnesses" />
            </node>
            <node concept="liA8E" id="4SLj1$QgZFO" role="2OqNvi">
              <ref role="37wK5l" to="33ny:~List.addAll(java.util.Collection)" resolve="addAll" />
              <node concept="2OqwBi" id="4SLj1$Qh1ow" role="37wK5m">
                <node concept="37vLTw" id="4SLj1$QgZW4" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
                </node>
                <node concept="liA8E" id="4SLj1$Qh1ox" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESFW" resolve="conflictWitnesses" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QgYbK" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QgYbJ" role="3cpWs9">
            <property role="TrG5h" value="ids" />
            <node concept="3uibUv" id="4SLj1$QgYbL" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="10Q1$e" id="4SLj1$QgYbN" role="11_B2D">
                <node concept="3uibUv" id="4SLj1$QgYbM" role="10Q1$1">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
            </node>
            <node concept="2ShNRf" id="4SLj1$QgYyW" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QgYz1" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~ArrayList.&lt;init&gt;()" resolve="ArrayList" />
                <node concept="10Q1$e" id="4SLj1$QgYz2" role="1pMfVU">
                  <node concept="3uibUv" id="4SLj1$QgYz3" role="10Q1$1">
                    <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="4SLj1$QgYbR" role="3cqZAp">
          <node concept="37vLTw" id="4SLj1$QgYcK" role="1DdaDG">
            <ref role="3cqZAo" node="4SLj1$QgYbz" resolve="allWitnesses" />
          </node>
          <node concept="3cpWsn" id="4SLj1$QgYcH" role="1Duv9x">
            <property role="TrG5h" value="w" />
            <node concept="3uibUv" id="4SLj1$QgYcJ" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSESyE" resolve="SortingReasoner.Witness" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$QgYbT" role="2LFqv$">
            <node concept="3cpWs8" id="4SLj1$QgYbV" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$QgYbU" role="3cpWs9">
                <property role="TrG5h" value="attributeIds" />
                <node concept="3uibUv" id="4SLj1$QgYbW" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
                <node concept="Xl_RD" id="4SLj1$QgYbX" role="33vP2m">
                  <property role="Xl_RC" value="" />
                </node>
              </node>
            </node>
            <node concept="1DcWWT" id="4SLj1$QgYbY" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QgZWo" role="1DdaDG">
                <node concept="2OqwBi" id="4SLj1$QgZG7" role="2Oq$k0">
                  <node concept="37vLTw" id="4SLj1$QgYze" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QgZG8" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESDz" resolve="snapshot" />
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$QgZWp" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqD" resolve="attributes" />
                </node>
              </node>
              <node concept="3cpWsn" id="4SLj1$QgYca" role="1Duv9x">
                <property role="TrG5h" value="a" />
                <node concept="3uibUv" id="4SLj1$QgYcc" role="1tU5fm">
                  <ref role="3uigEE" to="qdam:GujVCSoZQo" resolve="AttributeDeclaration" />
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$QgYc9" role="2LFqv$">
                <node concept="3clFbF" id="4SLj1$QgYbZ" role="3cqZAp">
                  <node concept="d57v9" id="4SLj1$QgYc0" role="3clFbG">
                    <node concept="37vLTw" id="4SLj1$QgYc1" role="37vLTJ">
                      <ref role="3cqZAo" node="4SLj1$QgYbU" resolve="attributeIds" />
                    </node>
                    <node concept="3cpWs3" id="4SLj1$QgYc2" role="37vLTx">
                      <node concept="3cpWs3" id="4SLj1$QgYc3" role="3uHU7B">
                        <node concept="3cpWs3" id="4SLj1$QgYc4" role="3uHU7B">
                          <node concept="2OqwBi" id="4SLj1$QgZGi" role="3uHU7B">
                            <node concept="37vLTw" id="4SLj1$QgYzi" role="2Oq$k0">
                              <ref role="3cqZAo" node="4SLj1$QgYca" resolve="a" />
                            </node>
                            <node concept="liA8E" id="4SLj1$QgZGj" role="2OqNvi">
                              <ref role="37wK5l" to="qdam:GujVCSoZRA" resolve="name" />
                            </node>
                          </node>
                          <node concept="Xl_RD" id="4SLj1$QgYc6" role="3uHU7w">
                            <property role="Xl_RC" value=": " />
                          </node>
                        </node>
                        <node concept="2OqwBi" id="4SLj1$QgZGt" role="3uHU7w">
                          <node concept="37vLTw" id="4SLj1$QgYzm" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$QgYca" resolve="a" />
                          </node>
                          <node concept="liA8E" id="4SLj1$QgZGu" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSoZRw" resolve="id" />
                          </node>
                        </node>
                      </node>
                      <node concept="Xl_RD" id="4SLj1$QgYc8" role="3uHU7w">
                        <property role="Xl_RC" value="; " />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="4SLj1$QgYcg" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$QgYcf" role="3cpWs9">
                <property role="TrG5h" value="ruleIds" />
                <node concept="3uibUv" id="4SLj1$QgYch" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
                <node concept="Xl_RD" id="4SLj1$QgYci" role="33vP2m">
                  <property role="Xl_RC" value="" />
                </node>
              </node>
            </node>
            <node concept="1DcWWT" id="4SLj1$QgYcj" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QgZGC" role="1DdaDG">
                <node concept="37vLTw" id="4SLj1$QgYzq" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QgYcH" resolve="w" />
                </node>
                <node concept="liA8E" id="4SLj1$QgZGD" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESzx" resolve="matchedRules" />
                </node>
              </node>
              <node concept="3cpWsn" id="4SLj1$QgYcv" role="1Duv9x">
                <property role="TrG5h" value="rule" />
                <node concept="3uibUv" id="4SLj1$QgYcx" role="1tU5fm">
                  <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$QgYcu" role="2LFqv$">
                <node concept="3clFbF" id="4SLj1$QgYck" role="3cqZAp">
                  <node concept="d57v9" id="4SLj1$QgYcl" role="3clFbG">
                    <node concept="37vLTw" id="4SLj1$QgYcm" role="37vLTJ">
                      <ref role="3cqZAo" node="4SLj1$QgYcf" resolve="ruleIds" />
                    </node>
                    <node concept="3cpWs3" id="4SLj1$QgYcn" role="37vLTx">
                      <node concept="3cpWs3" id="4SLj1$QgYco" role="3uHU7B">
                        <node concept="3cpWs3" id="4SLj1$QgYcp" role="3uHU7B">
                          <node concept="2OqwBi" id="4SLj1$QgZGN" role="3uHU7B">
                            <node concept="37vLTw" id="4SLj1$QgYzu" role="2Oq$k0">
                              <ref role="3cqZAo" node="4SLj1$QgYcv" resolve="rule" />
                            </node>
                            <node concept="liA8E" id="4SLj1$QgZGO" role="2OqNvi">
                              <ref role="37wK5l" to="qdam:GujVCSpTrI" resolve="name" />
                            </node>
                          </node>
                          <node concept="Xl_RD" id="4SLj1$QgYcr" role="3uHU7w">
                            <property role="Xl_RC" value=": " />
                          </node>
                        </node>
                        <node concept="2OqwBi" id="4SLj1$QgZGY" role="3uHU7w">
                          <node concept="37vLTw" id="4SLj1$QgYzy" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$QgYcv" resolve="rule" />
                          </node>
                          <node concept="liA8E" id="4SLj1$QgZGZ" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                          </node>
                        </node>
                      </node>
                      <node concept="Xl_RD" id="4SLj1$QgYct" role="3uHU7w">
                        <property role="Xl_RC" value="; " />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QgYcz" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QgZJR" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QgYzA" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QgYbJ" resolve="ids" />
                </node>
                <node concept="liA8E" id="4SLj1$QgZJS" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~List.add(java.lang.Object)" resolve="add" />
                  <node concept="2ShNRf" id="4SLj1$QgZJT" role="37wK5m">
                    <node concept="3g6Rrh" id="4SLj1$QgZJU" role="2ShVmc">
                      <node concept="10Nm6u" id="4SLj1$QgZJV" role="3g7hyw" />
                      <node concept="37vLTw" id="4SLj1$QgZJW" role="3g7hyw">
                        <ref role="3cqZAo" node="4SLj1$QgYbU" resolve="attributeIds" />
                      </node>
                      <node concept="37vLTw" id="4SLj1$QgZJX" role="3g7hyw">
                        <ref role="3cqZAo" node="4SLj1$QgYcf" resolve="ruleIds" />
                      </node>
                      <node concept="2OqwBi" id="4SLj1$Qh1C9" role="3g7hyw">
                        <node concept="2OqwBi" id="4SLj1$Qh1oN" role="2Oq$k0">
                          <node concept="37vLTw" id="4SLj1$QgZW$" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$QgYcH" resolve="w" />
                          </node>
                          <node concept="liA8E" id="4SLj1$Qh1oO" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESzC" resolve="destinationZoneIds" />
                          </node>
                        </node>
                        <node concept="liA8E" id="4SLj1$Qh1Ca" role="2OqNvi">
                          <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                        </node>
                      </node>
                      <node concept="3uibUv" id="4SLj1$QgZK0" role="3g7fb8">
                        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QgYcM" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QgYcL" role="3cpWs9">
            <property role="TrG5h" value="table" />
            <node concept="3uibUv" id="4SLj1$QgYcN" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JTable" resolve="JTable" />
            </node>
            <node concept="1rXfSq" id="4SLj1$QgYcO" role="33vP2m">
              <ref role="37wK5l" node="4SLj1$PTI$N" resolve="readableTable" />
              <node concept="37vLTw" id="4SLj1$QgYcP" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QgYb5" resolve="model" />
              </node>
              <node concept="37vLTw" id="4SLj1$QgYcQ" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QgYbJ" resolve="ids" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYcR" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QgZKc" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QgYzM" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QgYcL" resolve="table" />
            </node>
            <node concept="liA8E" id="4SLj1$QgZKd" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTable.setRowHeight(int)" resolve="setRowHeight" />
              <node concept="3cmrfG" id="4SLj1$QgZKe" role="37wK5m">
                <property role="3cmrfH" value="32" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYcU" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QgZKq" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QgYzR" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QgYcL" resolve="table" />
            </node>
            <node concept="liA8E" id="4SLj1$QgZKr" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTable.setAutoResizeMode(int)" resolve="setAutoResizeMode" />
              <node concept="10M0yZ" id="4SLj1$QgZWC" role="37wK5m">
                <ref role="1PxDUh" to="dxuu:~JTable" resolve="JTable" />
                <ref role="3cqZAo" to="dxuu:~JTable.AUTO_RESIZE_OFF" resolve="AUTO_RESIZE_OFF" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYcX" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Qh1ru" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$QgZZg" role="2Oq$k0">
              <node concept="2OqwBi" id="4SLj1$QgZKS" role="2Oq$k0">
                <node concept="37vLTw" id="4SLj1$QgY$c" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QgYcL" resolve="table" />
                </node>
                <node concept="liA8E" id="4SLj1$QgZKT" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JTable.getColumnModel()" resolve="getColumnModel" />
                </node>
              </node>
              <node concept="liA8E" id="4SLj1$QgZZh" role="2OqNvi">
                <ref role="37wK5l" to="c8ee:~TableColumnModel.getColumn(int)" resolve="getColumn" />
                <node concept="3cmrfG" id="4SLj1$QgZZi" role="37wK5m">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="liA8E" id="4SLj1$Qh1rv" role="2OqNvi">
              <ref role="37wK5l" to="c8ee:~TableColumn.setPreferredWidth(int)" resolve="setPreferredWidth" />
              <node concept="3cmrfG" id="4SLj1$Qh1rw" role="37wK5m">
                <property role="3cmrfH" value="125" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYd3" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Qh1ua" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$Qh01U" role="2Oq$k0">
              <node concept="2OqwBi" id="4SLj1$QgZLl" role="2Oq$k0">
                <node concept="37vLTw" id="4SLj1$QgY$w" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QgYcL" resolve="table" />
                </node>
                <node concept="liA8E" id="4SLj1$QgZLm" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JTable.getColumnModel()" resolve="getColumnModel" />
                </node>
              </node>
              <node concept="liA8E" id="4SLj1$Qh01V" role="2OqNvi">
                <ref role="37wK5l" to="c8ee:~TableColumnModel.getColumn(int)" resolve="getColumn" />
                <node concept="3cmrfG" id="4SLj1$Qh01W" role="37wK5m">
                  <property role="3cmrfH" value="1" />
                </node>
              </node>
            </node>
            <node concept="liA8E" id="4SLj1$Qh1ub" role="2OqNvi">
              <ref role="37wK5l" to="c8ee:~TableColumn.setPreferredWidth(int)" resolve="setPreferredWidth" />
              <node concept="3cmrfG" id="4SLj1$Qh1uc" role="37wK5m">
                <property role="3cmrfH" value="300" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYd9" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Qh1wQ" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$Qh04$" role="2Oq$k0">
              <node concept="2OqwBi" id="4SLj1$QgZLM" role="2Oq$k0">
                <node concept="37vLTw" id="4SLj1$QgY$O" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QgYcL" resolve="table" />
                </node>
                <node concept="liA8E" id="4SLj1$QgZLN" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JTable.getColumnModel()" resolve="getColumnModel" />
                </node>
              </node>
              <node concept="liA8E" id="4SLj1$Qh04_" role="2OqNvi">
                <ref role="37wK5l" to="c8ee:~TableColumnModel.getColumn(int)" resolve="getColumn" />
                <node concept="3cmrfG" id="4SLj1$Qh04A" role="37wK5m">
                  <property role="3cmrfH" value="2" />
                </node>
              </node>
            </node>
            <node concept="liA8E" id="4SLj1$Qh1wR" role="2OqNvi">
              <ref role="37wK5l" to="c8ee:~TableColumn.setPreferredWidth(int)" resolve="setPreferredWidth" />
              <node concept="3cmrfG" id="4SLj1$Qh1wS" role="37wK5m">
                <property role="3cmrfH" value="260" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYdf" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Qh1zy" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$Qh07e" role="2Oq$k0">
              <node concept="2OqwBi" id="4SLj1$QgZMf" role="2Oq$k0">
                <node concept="37vLTw" id="4SLj1$QgY_8" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QgYcL" resolve="table" />
                </node>
                <node concept="liA8E" id="4SLj1$QgZMg" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JTable.getColumnModel()" resolve="getColumnModel" />
                </node>
              </node>
              <node concept="liA8E" id="4SLj1$Qh07f" role="2OqNvi">
                <ref role="37wK5l" to="c8ee:~TableColumnModel.getColumn(int)" resolve="getColumn" />
                <node concept="3cmrfG" id="4SLj1$Qh07g" role="37wK5m">
                  <property role="3cmrfH" value="3" />
                </node>
              </node>
            </node>
            <node concept="liA8E" id="4SLj1$Qh1zz" role="2OqNvi">
              <ref role="37wK5l" to="c8ee:~TableColumn.setPreferredWidth(int)" resolve="setPreferredWidth" />
              <node concept="3cmrfG" id="4SLj1$Qh1z$" role="37wK5m">
                <property role="3cmrfH" value="230" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYdl" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QgZMs" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QgY_c" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QgYcL" resolve="table" />
            </node>
            <node concept="liA8E" id="4SLj1$QgZMt" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTable.setFillsViewportHeight(boolean)" resolve="setFillsViewportHeight" />
              <node concept="3clFbT" id="4SLj1$QgZMu" role="37wK5m">
                <property role="3clFbU" value="true" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QgYdp" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QgYdo" role="3cpWs9">
            <property role="TrG5h" value="panel" />
            <node concept="3uibUv" id="4SLj1$QgYdq" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QgY_f" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QgY_D" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$QgZMv" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$QgZMF" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                    <node concept="3cmrfG" id="4SLj1$QgZMG" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$QgZMH" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYdv" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QgZN1" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QgY_J" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QgYdo" resolve="panel" />
            </node>
            <node concept="liA8E" id="4SLj1$QgZN2" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="4SLj1$Qh07j" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createEmptyBorder(int,int,int,int)" resolve="createEmptyBorder" />
                <node concept="3cmrfG" id="4SLj1$Qh07k" role="37wK5m">
                  <property role="3cmrfH" value="10" />
                </node>
                <node concept="3cmrfG" id="4SLj1$Qh07l" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
                <node concept="3cmrfG" id="4SLj1$Qh07m" role="37wK5m">
                  <property role="3cmrfH" value="10" />
                </node>
                <node concept="3cmrfG" id="4SLj1$Qh07n" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QgYdB" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QgYdA" role="3cpWs9">
            <property role="TrG5h" value="counts" />
            <node concept="3uibUv" id="4SLj1$QgYdC" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QgY_Q" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QgYAg" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$QgZN8" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$QgZNr" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~FlowLayout.&lt;init&gt;(int,int,int)" resolve="FlowLayout" />
                    <node concept="10M0yZ" id="4SLj1$Qh07q" role="37wK5m">
                      <ref role="1PxDUh" to="z60i:~FlowLayout" resolve="FlowLayout" />
                      <ref role="3cqZAo" to="z60i:~FlowLayout.LEFT" resolve="LEFT" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$QgZNt" role="37wK5m">
                      <property role="3cmrfH" value="16" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$QgZNu" role="37wK5m">
                      <property role="3cmrfH" value="4" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYdI" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QgZNT" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QgYAn" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QgYdA" resolve="counts" />
            </node>
            <node concept="liA8E" id="4SLj1$QgZNU" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="2ShNRf" id="4SLj1$Qh07r" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$Qh0pG" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                  <node concept="3cpWs3" id="4SLj1$Qh0pH" role="37wK5m">
                    <node concept="3cpWs3" id="4SLj1$Qh0pI" role="3uHU7B">
                      <node concept="3cpWs3" id="4SLj1$Qh0pJ" role="3uHU7B">
                        <node concept="Xl_RD" id="4SLj1$Qh0pK" role="3uHU7B">
                          <property role="Xl_RC" value="Casos sin cobertura: " />
                        </node>
                        <node concept="2OqwBi" id="4SLj1$Qh1Ck" role="3uHU7w">
                          <node concept="37vLTw" id="4SLj1$Qh1zB" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
                          </node>
                          <node concept="liA8E" id="4SLj1$Qh1Cl" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                          </node>
                        </node>
                      </node>
                      <node concept="Xl_RD" id="4SLj1$Qh0pM" role="3uHU7w">
                        <property role="Xl_RC" value=" · Testigos almacenados: " />
                      </node>
                    </node>
                    <node concept="2OqwBi" id="4SLj1$Qh1Gm" role="3uHU7w">
                      <node concept="2OqwBi" id="4SLj1$Qh1CB" role="2Oq$k0">
                        <node concept="37vLTw" id="4SLj1$Qh1zN" role="2Oq$k0">
                          <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
                        </node>
                        <node concept="liA8E" id="4SLj1$Qh1CC" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSESFP" resolve="uncoveredWitnesses" />
                        </node>
                      </node>
                      <node concept="liA8E" id="4SLj1$Qh1Gn" role="2OqNvi">
                        <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYdT" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QgZOu" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QgYA$" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QgYdA" resolve="counts" />
            </node>
            <node concept="liA8E" id="4SLj1$QgZOv" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="2ShNRf" id="4SLj1$Qh0pP" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$Qh0G6" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                  <node concept="3cpWs3" id="4SLj1$Qh0G7" role="37wK5m">
                    <node concept="3cpWs3" id="4SLj1$Qh0G8" role="3uHU7B">
                      <node concept="3cpWs3" id="4SLj1$Qh0G9" role="3uHU7B">
                        <node concept="Xl_RD" id="4SLj1$Qh0Ga" role="3uHU7B">
                          <property role="Xl_RC" value="Casos inconsistentes: " />
                        </node>
                        <node concept="2OqwBi" id="4SLj1$Qh1CM" role="3uHU7w">
                          <node concept="37vLTw" id="4SLj1$Qh1zR" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
                          </node>
                          <node concept="liA8E" id="4SLj1$Qh1CN" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                          </node>
                        </node>
                      </node>
                      <node concept="Xl_RD" id="4SLj1$Qh0Gc" role="3uHU7w">
                        <property role="Xl_RC" value=" · Testigos almacenados: " />
                      </node>
                    </node>
                    <node concept="2OqwBi" id="4SLj1$Qh1J0" role="3uHU7w">
                      <node concept="2OqwBi" id="4SLj1$Qh1D5" role="2Oq$k0">
                        <node concept="37vLTw" id="4SLj1$Qh1$3" role="2Oq$k0">
                          <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
                        </node>
                        <node concept="liA8E" id="4SLj1$Qh1D6" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSESFW" resolve="conflictWitnesses" />
                        </node>
                      </node>
                      <node concept="liA8E" id="4SLj1$Qh1J1" role="2OqNvi">
                        <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QgYe4" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QgZP3" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QgYAL" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QgYdo" resolve="panel" />
            </node>
            <node concept="liA8E" id="4SLj1$QgZP4" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$QgZP5" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QgYdA" resolve="counts" />
              </node>
              <node concept="10M0yZ" id="4SLj1$Qh0Gh" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$QgYe8" role="3cqZAp">
          <node concept="1Wc70l" id="4SLj1$QgYe9" role="3clFbw">
            <node concept="3clFbC" id="4SLj1$QgYea" role="3uHU7B">
              <node concept="2OqwBi" id="4SLj1$Qh0G$" role="3uHU7B">
                <node concept="2OqwBi" id="4SLj1$QgZPo" role="2Oq$k0">
                  <node concept="37vLTw" id="4SLj1$QgYAZ" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QgZPp" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$Qh0G_" role="2OqNvi">
                  <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                </node>
              </node>
              <node concept="3cmrfG" id="4SLj1$QgYed" role="3uHU7w">
                <property role="3cmrfH" value="0" />
              </node>
            </node>
            <node concept="3clFbC" id="4SLj1$QgYee" role="3uHU7w">
              <node concept="2OqwBi" id="4SLj1$Qh0GS" role="3uHU7B">
                <node concept="2OqwBi" id="4SLj1$QgZPF" role="2Oq$k0">
                  <node concept="37vLTw" id="4SLj1$QgYBb" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QgZPG" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$Qh0GT" role="2OqNvi">
                  <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                </node>
              </node>
              <node concept="3cmrfG" id="4SLj1$QgYeh" role="3uHU7w">
                <property role="3cmrfH" value="0" />
              </node>
            </node>
          </node>
          <node concept="9aQIb" id="4SLj1$QgYey" role="9aQIa">
            <node concept="3clFbS" id="4SLj1$QgYez" role="9aQI4">
              <node concept="3cpWs8" id="4SLj1$QgYe_" role="3cqZAp">
                <node concept="3cpWsn" id="4SLj1$QgYe$" role="3cpWs9">
                  <property role="TrG5h" value="witnessContent" />
                  <node concept="3uibUv" id="4SLj1$QgYeA" role="1tU5fm">
                    <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
                  </node>
                  <node concept="2ShNRf" id="4SLj1$QgYBd" role="33vP2m">
                    <node concept="1pGfFk" id="4SLj1$QgYBB" role="2ShVmc">
                      <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                      <node concept="2ShNRf" id="4SLj1$QgZPH" role="37wK5m">
                        <node concept="1pGfFk" id="4SLj1$QgZPT" role="2ShVmc">
                          <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                          <node concept="3cmrfG" id="4SLj1$QgZPU" role="37wK5m">
                            <property role="3cmrfH" value="6" />
                          </node>
                          <node concept="3cmrfG" id="4SLj1$QgZPV" role="37wK5m">
                            <property role="3cmrfH" value="6" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3cpWs8" id="4SLj1$QgYeG" role="3cqZAp">
                <node concept="3cpWsn" id="4SLj1$QgYeF" role="3cpWs9">
                  <property role="TrG5h" value="witnessScroll" />
                  <node concept="3uibUv" id="4SLj1$QgYeH" role="1tU5fm">
                    <ref role="3uigEE" to="dxuu:~JScrollPane" resolve="JScrollPane" />
                  </node>
                  <node concept="2ShNRf" id="4SLj1$QgYBF" role="33vP2m">
                    <node concept="1pGfFk" id="4SLj1$QgZfW" role="2ShVmc">
                      <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
                      <node concept="37vLTw" id="4SLj1$QgZfX" role="37wK5m">
                        <ref role="3cqZAo" node="4SLj1$QgYcL" resolve="table" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbF" id="4SLj1$QgYeK" role="3cqZAp">
                <node concept="2OqwBi" id="4SLj1$QgZQg" role="3clFbG">
                  <node concept="37vLTw" id="4SLj1$QgZg0" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QgYeF" resolve="witnessScroll" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QgZQh" role="2OqNvi">
                    <ref role="37wK5l" to="dxuu:~JComponent.setPreferredSize(java.awt.Dimension)" resolve="setPreferredSize" />
                    <node concept="2ShNRf" id="4SLj1$Qh0GU" role="37wK5m">
                      <node concept="1pGfFk" id="4SLj1$Qh0H7" role="2ShVmc">
                        <ref role="37wK5l" to="z60i:~Dimension.&lt;init&gt;(int,int)" resolve="Dimension" />
                        <node concept="3cmrfG" id="4SLj1$Qh0H8" role="37wK5m">
                          <property role="3cmrfH" value="850" />
                        </node>
                        <node concept="3cmrfG" id="4SLj1$Qh0H9" role="37wK5m">
                          <property role="3cmrfH" value="220" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbF" id="4SLj1$QgYeP" role="3cqZAp">
                <node concept="2OqwBi" id="4SLj1$QgZQJ" role="3clFbG">
                  <node concept="37vLTw" id="4SLj1$QgZg7" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QgYe$" resolve="witnessContent" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QgZQK" role="2OqNvi">
                    <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
                    <node concept="37vLTw" id="4SLj1$QgZQL" role="37wK5m">
                      <ref role="3cqZAo" node="4SLj1$QgYeF" resolve="witnessScroll" />
                    </node>
                    <node concept="10M0yZ" id="4SLj1$Qh0Hc" role="37wK5m">
                      <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                      <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3cpWs8" id="4SLj1$QgYeU" role="3cqZAp">
                <node concept="3cpWsn" id="4SLj1$QgYeT" role="3cpWs9">
                  <property role="TrG5h" value="detail" />
                  <node concept="3uibUv" id="4SLj1$QgYeV" role="1tU5fm">
                    <ref role="3uigEE" to="dxuu:~JTextArea" resolve="JTextArea" />
                  </node>
                  <node concept="2ShNRf" id="4SLj1$QgZgb" role="33vP2m">
                    <node concept="1pGfFk" id="4SLj1$QgZgv" role="2ShVmc">
                      <ref role="37wK5l" to="dxuu:~JTextArea.&lt;init&gt;(int,int)" resolve="JTextArea" />
                      <node concept="3cmrfG" id="4SLj1$QgZgw" role="37wK5m">
                        <property role="3cmrfH" value="7" />
                      </node>
                      <node concept="3cmrfG" id="4SLj1$QgZgx" role="37wK5m">
                        <property role="3cmrfH" value="40" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbF" id="4SLj1$QgYeZ" role="3cqZAp">
                <node concept="2OqwBi" id="4SLj1$QgZR1" role="3clFbG">
                  <node concept="37vLTw" id="4SLj1$QgZg$" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QgYeT" resolve="detail" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QgZR2" role="2OqNvi">
                    <ref role="37wK5l" to="r791:~JTextComponent.setEditable(boolean)" resolve="setEditable" />
                    <node concept="3clFbT" id="4SLj1$QgZR3" role="37wK5m" />
                  </node>
                </node>
              </node>
              <node concept="3clFbF" id="4SLj1$QgYf2" role="3cqZAp">
                <node concept="2OqwBi" id="4SLj1$QgZRe" role="3clFbG">
                  <node concept="37vLTw" id="4SLj1$QgZgD" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QgYeT" resolve="detail" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QgZRf" role="2OqNvi">
                    <ref role="37wK5l" to="dxuu:~JTextArea.setLineWrap(boolean)" resolve="setLineWrap" />
                    <node concept="3clFbT" id="4SLj1$QgZRg" role="37wK5m">
                      <property role="3clFbU" value="true" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbF" id="4SLj1$QgYf5" role="3cqZAp">
                <node concept="2OqwBi" id="4SLj1$QgZRr" role="3clFbG">
                  <node concept="37vLTw" id="4SLj1$QgZgI" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QgYeT" resolve="detail" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QgZRs" role="2OqNvi">
                    <ref role="37wK5l" to="dxuu:~JTextArea.setWrapStyleWord(boolean)" resolve="setWrapStyleWord" />
                    <node concept="3clFbT" id="4SLj1$QgZRt" role="37wK5m">
                      <property role="3clFbU" value="true" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbF" id="4SLj1$QgYf8" role="3cqZAp">
                <node concept="2OqwBi" id="4SLj1$QgZRE" role="3clFbG">
                  <node concept="37vLTw" id="4SLj1$QgZgN" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QgYeT" resolve="detail" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QgZRF" role="2OqNvi">
                    <ref role="37wK5l" to="dxuu:~JTextArea.setFont(java.awt.Font)" resolve="setFont" />
                    <node concept="2OqwBi" id="4SLj1$Qh1$B" role="37wK5m">
                      <node concept="2ShNRf" id="4SLj1$Qh0Hl" role="2Oq$k0">
                        <node concept="1pGfFk" id="4SLj1$Qh0Hs" role="2ShVmc">
                          <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;()" resolve="JLabel" />
                        </node>
                      </node>
                      <node concept="liA8E" id="4SLj1$Qh1$C" role="2OqNvi">
                        <ref role="37wK5l" to="z60i:~Component.getFont()" resolve="getFont" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbF" id="4SLj1$QgYfc" role="3cqZAp">
                <node concept="2OqwBi" id="4SLj1$QgZRW" role="3clFbG">
                  <node concept="37vLTw" id="4SLj1$QgZgT" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QgYeT" resolve="detail" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QgZRX" role="2OqNvi">
                    <ref role="37wK5l" to="r791:~JTextComponent.setText(java.lang.String)" resolve="setText" />
                    <node concept="Xl_RD" id="4SLj1$QgZRY" role="37wK5m">
                      <property role="Xl_RC" value="Seleccione un testigo para consultar sus valores completos." />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbF" id="4SLj1$QgYff" role="3cqZAp">
                <node concept="2OqwBi" id="4SLj1$Qh0JW" role="3clFbG">
                  <node concept="2OqwBi" id="4SLj1$QgZSi" role="2Oq$k0">
                    <node concept="37vLTw" id="4SLj1$QgZh6" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$QgYcL" resolve="table" />
                    </node>
                    <node concept="liA8E" id="4SLj1$QgZSj" role="2OqNvi">
                      <ref role="37wK5l" to="dxuu:~JTable.getSelectionModel()" resolve="getSelectionModel" />
                    </node>
                  </node>
                  <node concept="liA8E" id="4SLj1$Qh0JX" role="2OqNvi">
                    <ref role="37wK5l" to="dxuu:~ListSelectionModel.addListSelectionListener(javax.swing.event.ListSelectionListener)" resolve="addListSelectionListener" />
                    <node concept="1bVj0M" id="4SLj1$Qh0JY" role="37wK5m">
                      <node concept="37vLTG" id="4SLj1$Qh0JZ" role="1bW2Oz">
                        <property role="TrG5h" value="e" />
                        <node concept="3VYd8j" id="4SLj1$Qh0K0" role="1tU5fm" />
                      </node>
                      <node concept="3clFbS" id="4SLj1$Qh0K1" role="1bW5cS">
                        <node concept="9aQIb" id="4SLj1$Qh0K2" role="3cqZAp">
                          <node concept="3clFbS" id="4SLj1$Qh0K3" role="9aQI4">
                            <node concept="3cpWs8" id="4SLj1$Qh0K4" role="3cqZAp">
                              <node concept="3cpWsn" id="4SLj1$Qh0K5" role="3cpWs9">
                                <property role="TrG5h" value="selectedRow" />
                                <node concept="10Oyi0" id="4SLj1$Qh0K6" role="1tU5fm" />
                                <node concept="2OqwBi" id="4SLj1$Qh0K7" role="33vP2m">
                                  <node concept="37vLTw" id="4SLj1$Qh0K8" role="2Oq$k0">
                                    <ref role="3cqZAo" node="4SLj1$QgYcL" resolve="table" />
                                  </node>
                                  <node concept="liA8E" id="4SLj1$Qh0K9" role="2OqNvi">
                                    <ref role="37wK5l" to="dxuu:~JTable.getSelectedRow()" resolve="getSelectedRow" />
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3clFbJ" id="4SLj1$Qh0Ka" role="3cqZAp">
                              <node concept="3eOVzh" id="4SLj1$Qh0Kb" role="3clFbw">
                                <node concept="37vLTw" id="4SLj1$Qh0Kc" role="3uHU7B">
                                  <ref role="3cqZAo" node="4SLj1$Qh0K5" resolve="selectedRow" />
                                </node>
                                <node concept="3cmrfG" id="4SLj1$Qh0Kd" role="3uHU7w">
                                  <property role="3cmrfH" value="0" />
                                </node>
                              </node>
                              <node concept="3clFbS" id="4SLj1$Qh0Ke" role="3clFbx">
                                <node concept="3cpWs6" id="4SLj1$Qh0Kf" role="3cqZAp" />
                              </node>
                            </node>
                            <node concept="3cpWs8" id="4SLj1$Qh0Kg" role="3cqZAp">
                              <node concept="3cpWsn" id="4SLj1$Qh0Kh" role="3cpWs9">
                                <property role="TrG5h" value="i" />
                                <node concept="10Oyi0" id="4SLj1$Qh0Ki" role="1tU5fm" />
                                <node concept="2OqwBi" id="4SLj1$Qh0Kj" role="33vP2m">
                                  <node concept="37vLTw" id="4SLj1$Qh0Kk" role="2Oq$k0">
                                    <ref role="3cqZAo" node="4SLj1$QgYcL" resolve="table" />
                                  </node>
                                  <node concept="liA8E" id="4SLj1$Qh0Kl" role="2OqNvi">
                                    <ref role="37wK5l" to="dxuu:~JTable.convertRowIndexToModel(int)" resolve="convertRowIndexToModel" />
                                    <node concept="37vLTw" id="4SLj1$Qh0Km" role="37wK5m">
                                      <ref role="3cqZAo" node="4SLj1$Qh0K5" resolve="selectedRow" />
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3clFbF" id="4SLj1$Qh0Kn" role="3cqZAp">
                              <node concept="2OqwBi" id="4SLj1$Qh0Ko" role="3clFbG">
                                <node concept="37vLTw" id="4SLj1$Qh0Kp" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$QgYeT" resolve="detail" />
                                </node>
                                <node concept="liA8E" id="4SLj1$Qh0Kq" role="2OqNvi">
                                  <ref role="37wK5l" to="r791:~JTextComponent.setText(java.lang.String)" resolve="setText" />
                                  <node concept="3cpWs3" id="4SLj1$Qh0Kr" role="37wK5m">
                                    <node concept="3cpWs3" id="4SLj1$Qh0Ks" role="3uHU7B">
                                      <node concept="3cpWs3" id="4SLj1$Qh0Kt" role="3uHU7B">
                                        <node concept="3cpWs3" id="4SLj1$Qh0Ku" role="3uHU7B">
                                          <node concept="3cpWs3" id="4SLj1$Qh0Kv" role="3uHU7B">
                                            <node concept="Xl_RD" id="4SLj1$Qh0Kw" role="3uHU7B">
                                              <property role="Xl_RC" value="Atributos:\n" />
                                            </node>
                                            <node concept="2OqwBi" id="4SLj1$Qh1Dg" role="3uHU7w">
                                              <node concept="37vLTw" id="4SLj1$Qh1$F" role="2Oq$k0">
                                                <ref role="3cqZAo" node="4SLj1$QgYb5" resolve="model" />
                                              </node>
                                              <node concept="liA8E" id="4SLj1$Qh1Dh" role="2OqNvi">
                                                <ref role="37wK5l" to="c8ee:~DefaultTableModel.getValueAt(int,int)" resolve="getValueAt" />
                                                <node concept="37vLTw" id="4SLj1$Qh1Di" role="37wK5m">
                                                  <ref role="3cqZAo" node="4SLj1$Qh0Kh" resolve="i" />
                                                </node>
                                                <node concept="3cmrfG" id="4SLj1$Qh1Dj" role="37wK5m">
                                                  <property role="3cmrfH" value="1" />
                                                </node>
                                              </node>
                                            </node>
                                          </node>
                                          <node concept="Xl_RD" id="4SLj1$Qh0K$" role="3uHU7w">
                                            <property role="Xl_RC" value="\n\nReglas satisfechas: " />
                                          </node>
                                        </node>
                                        <node concept="2OqwBi" id="4SLj1$Qh1Dt" role="3uHU7w">
                                          <node concept="37vLTw" id="4SLj1$Qh1$L" role="2Oq$k0">
                                            <ref role="3cqZAo" node="4SLj1$QgYb5" resolve="model" />
                                          </node>
                                          <node concept="liA8E" id="4SLj1$Qh1Du" role="2OqNvi">
                                            <ref role="37wK5l" to="c8ee:~DefaultTableModel.getValueAt(int,int)" resolve="getValueAt" />
                                            <node concept="37vLTw" id="4SLj1$Qh1Dv" role="37wK5m">
                                              <ref role="3cqZAo" node="4SLj1$Qh0Kh" resolve="i" />
                                            </node>
                                            <node concept="3cmrfG" id="4SLj1$Qh1Dw" role="37wK5m">
                                              <property role="3cmrfH" value="2" />
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                      <node concept="Xl_RD" id="4SLj1$Qh0KC" role="3uHU7w">
                                        <property role="Xl_RC" value="\nDestinos: " />
                                      </node>
                                    </node>
                                    <node concept="2OqwBi" id="4SLj1$Qh1DE" role="3uHU7w">
                                      <node concept="37vLTw" id="4SLj1$Qh1$R" role="2Oq$k0">
                                        <ref role="3cqZAo" node="4SLj1$QgYb5" resolve="model" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$Qh1DF" role="2OqNvi">
                                        <ref role="37wK5l" to="c8ee:~DefaultTableModel.getValueAt(int,int)" resolve="getValueAt" />
                                        <node concept="37vLTw" id="4SLj1$Qh1DG" role="37wK5m">
                                          <ref role="3cqZAo" node="4SLj1$Qh0Kh" resolve="i" />
                                        </node>
                                        <node concept="3cmrfG" id="4SLj1$Qh1DH" role="37wK5m">
                                          <property role="3cmrfH" value="3" />
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3clFbF" id="4SLj1$Qh0KG" role="3cqZAp">
                              <node concept="2OqwBi" id="4SLj1$Qh0KH" role="3clFbG">
                                <node concept="37vLTw" id="4SLj1$Qh0KI" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$QgYeT" resolve="detail" />
                                </node>
                                <node concept="liA8E" id="4SLj1$Qh0KJ" role="2OqNvi">
                                  <ref role="37wK5l" to="r791:~JTextComponent.setCaretPosition(int)" resolve="setCaretPosition" />
                                  <node concept="3cmrfG" id="4SLj1$Qh0KK" role="37wK5m">
                                    <property role="3cmrfH" value="0" />
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbF" id="4SLj1$QgYfX" role="3cqZAp">
                <node concept="2OqwBi" id="4SLj1$QgZTV" role="3clFbG">
                  <node concept="37vLTw" id="4SLj1$QgZhH" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QgYe$" resolve="witnessContent" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QgZTW" role="2OqNvi">
                    <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
                    <node concept="2ShNRf" id="4SLj1$Qh0KL" role="37wK5m">
                      <node concept="1pGfFk" id="4SLj1$Qh1aE" role="2ShVmc">
                        <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
                        <node concept="37vLTw" id="4SLj1$Qh1aF" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$QgYeT" resolve="detail" />
                        </node>
                      </node>
                    </node>
                    <node concept="10M0yZ" id="4SLj1$Qh1aI" role="37wK5m">
                      <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                      <ref role="3cqZAo" to="z60i:~BorderLayout.SOUTH" resolve="SOUTH" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbF" id="4SLj1$QgYg2" role="3cqZAp">
                <node concept="2OqwBi" id="4SLj1$QgZUq" role="3clFbG">
                  <node concept="37vLTw" id="4SLj1$QgZhO" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QgYdo" resolve="panel" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QgZUr" role="2OqNvi">
                    <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
                    <node concept="37vLTw" id="4SLj1$QgZUs" role="37wK5m">
                      <ref role="3cqZAo" node="4SLj1$QgYe$" resolve="witnessContent" />
                    </node>
                    <node concept="10M0yZ" id="4SLj1$Qh1aL" role="37wK5m">
                      <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                      <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbJ" id="4SLj1$QgYg6" role="3cqZAp">
                <node concept="3eOVzh" id="4SLj1$QgYg7" role="3clFbw">
                  <node concept="2OqwBi" id="4SLj1$QgZUH" role="3uHU7B">
                    <node concept="2YIFZM" id="4SLj1$QgZi2" role="2Oq$k0">
                      <ref role="1Pybhc" to="xlxw:~BigInteger" resolve="BigInteger" />
                      <ref role="37wK5l" to="xlxw:~BigInteger.valueOf(long)" resolve="valueOf" />
                      <node concept="2OqwBi" id="4SLj1$Qh1_4" role="37wK5m">
                        <node concept="37vLTw" id="4SLj1$Qh1aO" role="2Oq$k0">
                          <ref role="3cqZAo" node="4SLj1$QgYb5" resolve="model" />
                        </node>
                        <node concept="liA8E" id="4SLj1$Qh1_5" role="2OqNvi">
                          <ref role="37wK5l" to="c8ee:~DefaultTableModel.getRowCount()" resolve="getRowCount" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="4SLj1$QgZUI" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.compareTo(java.math.BigInteger)" resolve="compareTo" />
                      <node concept="2OqwBi" id="4SLj1$Qh1_o" role="37wK5m">
                        <node concept="2OqwBi" id="4SLj1$Qh1b7" role="2Oq$k0">
                          <node concept="37vLTw" id="4SLj1$QgZUL" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
                          </node>
                          <node concept="liA8E" id="4SLj1$Qh1b8" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESDP" resolve="uncoveredAssignments" />
                          </node>
                        </node>
                        <node concept="liA8E" id="4SLj1$Qh1_p" role="2OqNvi">
                          <ref role="37wK5l" to="xlxw:~BigInteger.add(java.math.BigInteger)" resolve="add" />
                          <node concept="2OqwBi" id="4SLj1$Qh1_q" role="37wK5m">
                            <node concept="37vLTw" id="4SLj1$Qh1_r" role="2Oq$k0">
                              <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
                            </node>
                            <node concept="liA8E" id="4SLj1$Qh1_s" role="2OqNvi">
                              <ref role="37wK5l" to="qdam:GujVCSESE1" resolve="conflictingAssignments" />
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3cmrfG" id="4SLj1$QgYge" role="3uHU7w">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
                <node concept="3clFbS" id="4SLj1$QgYgg" role="3clFbx">
                  <node concept="3clFbF" id="4SLj1$QgYgh" role="3cqZAp">
                    <node concept="2OqwBi" id="4SLj1$QgZVe" role="3clFbG">
                      <node concept="37vLTw" id="4SLj1$QgZim" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$QgYdo" resolve="panel" />
                      </node>
                      <node concept="liA8E" id="4SLj1$QgZVf" role="2OqNvi">
                        <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
                        <node concept="2ShNRf" id="4SLj1$Qh1bk" role="37wK5m">
                          <node concept="1pGfFk" id="4SLj1$Qh1np" role="2ShVmc">
                            <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                            <node concept="Xl_RD" id="4SLj1$Qh1nq" role="37wK5m">
                              <property role="Xl_RC" value="Se detectaron más casos que testigos almacenados; el límite configurado restringe los testigos mostrados." />
                            </node>
                          </node>
                        </node>
                        <node concept="10M0yZ" id="4SLj1$Qh1nt" role="37wK5m">
                          <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                          <ref role="3cqZAo" to="z60i:~BorderLayout.SOUTH" resolve="SOUTH" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$QgYej" role="3clFbx">
            <node concept="3cpWs8" id="4SLj1$QgYel" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$QgYek" role="3cpWs9">
                <property role="TrG5h" value="message" />
                <node concept="3uibUv" id="4SLj1$QgYem" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
                <node concept="1eOMI4" id="4SLj1$QgYer" role="33vP2m">
                  <node concept="3K4zz7" id="4SLj1$QgYeq" role="1eOMHV">
                    <node concept="2OqwBi" id="4SLj1$QgZVs" role="3K4Cdx">
                      <node concept="37vLTw" id="4SLj1$QgZit" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$P7bWq" resolve="r" />
                      </node>
                      <node concept="liA8E" id="4SLj1$QgZVt" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESEd" resolve="isComplete" />
                      </node>
                    </node>
                    <node concept="Xl_RD" id="4SLj1$QgYeo" role="3K4E3e">
                      <property role="Xl_RC" value="Análisis completo: no se encontraron contraejemplos." />
                    </node>
                    <node concept="Xl_RD" id="4SLj1$QgYep" role="3K4GZi">
                      <property role="Xl_RC" value="Análisis parcial: no se encontraron contraejemplos en las asignaciones exploradas." />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QgYes" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QgZVS" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QgZix" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QgYdo" resolve="panel" />
                </node>
                <node concept="liA8E" id="4SLj1$QgZVT" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
                  <node concept="2ShNRf" id="4SLj1$Qh1nu" role="37wK5m">
                    <node concept="1pGfFk" id="4SLj1$Qh1o6" role="2ShVmc">
                      <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String,int)" resolve="JLabel" />
                      <node concept="37vLTw" id="4SLj1$Qh1o7" role="37wK5m">
                        <ref role="3cqZAo" node="4SLj1$QgYek" resolve="message" />
                      </node>
                      <node concept="10M0yZ" id="4SLj1$Qh1_v" role="37wK5m">
                        <ref role="1PxDUh" to="dxuu:~SwingConstants" resolve="SwingConstants" />
                        <ref role="3cqZAo" to="dxuu:~SwingConstants.CENTER" resolve="CENTER" />
                      </node>
                    </node>
                  </node>
                  <node concept="10M0yZ" id="4SLj1$Qh1ob" role="37wK5m">
                    <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                    <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$QgYgm" role="3cqZAp">
          <node concept="2ShNRf" id="4SLj1$QgZiB" role="3cqZAk">
            <node concept="1pGfFk" id="4SLj1$QgZAO" role="2ShVmc">
              <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
              <node concept="37vLTw" id="4SLj1$QgZAP" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QgYdo" resolve="panel" />
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$P7bZb" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$P7bZc" role="3clF45">
        <ref role="3uigEE" to="dxuu:~JScrollPane" resolve="JScrollPane" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$Pjlpk" role="jymVt">
      <property role="TrG5h" value="ruleNames" />
      <node concept="37vLTG" id="4SLj1$Pjlpl" role="3clF46">
        <property role="TrG5h" value="rules" />
        <node concept="3uibUv" id="4SLj1$Pjlpm" role="1tU5fm">
          <ref role="3uigEE" to="33ny:~List" resolve="List" />
          <node concept="3uibUv" id="4SLj1$Pjlpn" role="11_B2D">
            <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
          </node>
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$PUEPL" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$PUEPj" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PUEPi" role="3cpWs9">
            <property role="TrG5h" value="names" />
            <node concept="3uibUv" id="4SLj1$PUEPk" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="Xl_RD" id="4SLj1$PUEPl" role="33vP2m">
              <property role="Xl_RC" value="" />
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="4SLj1$PUEPm" role="3cqZAp">
          <node concept="37vLTw" id="4SLj1$PUEPE" role="1DdaDG">
            <ref role="3cqZAo" node="4SLj1$Pjlpl" resolve="rules" />
          </node>
          <node concept="3cpWsn" id="4SLj1$PUEPB" role="1Duv9x">
            <property role="TrG5h" value="rule" />
            <node concept="3uibUv" id="4SLj1$PUEPD" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$PUEPo" role="2LFqv$">
            <node concept="3clFbJ" id="4SLj1$PUEPp" role="3cqZAp">
              <node concept="3eOSWO" id="4SLj1$PUEPq" role="3clFbw">
                <node concept="2OqwBi" id="4SLj1$PUEQ8" role="3uHU7B">
                  <node concept="37vLTw" id="4SLj1$PUEPO" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$PUEPi" resolve="names" />
                  </node>
                  <node concept="liA8E" id="4SLj1$PUEQ9" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~String.length()" resolve="length" />
                  </node>
                </node>
                <node concept="3cmrfG" id="4SLj1$PUEPs" role="3uHU7w">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$PUEPu" role="3clFbx">
                <node concept="3clFbF" id="4SLj1$PUEPv" role="3cqZAp">
                  <node concept="d57v9" id="4SLj1$PUEPw" role="3clFbG">
                    <node concept="37vLTw" id="4SLj1$PUEPx" role="37vLTJ">
                      <ref role="3cqZAo" node="4SLj1$PUEPi" resolve="names" />
                    </node>
                    <node concept="Xl_RD" id="4SLj1$PUEPy" role="37vLTx">
                      <property role="Xl_RC" value=", " />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$PUEPz" role="3cqZAp">
              <node concept="d57v9" id="4SLj1$PUEP$" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$PUEP_" role="37vLTJ">
                  <ref role="3cqZAo" node="4SLj1$PUEPi" resolve="names" />
                </node>
                <node concept="2OqwBi" id="4SLj1$PUEQj" role="37vLTx">
                  <node concept="37vLTw" id="4SLj1$PUEPS" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$PUEPB" resolve="rule" />
                  </node>
                  <node concept="liA8E" id="4SLj1$PUEQk" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSpTrI" resolve="name" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$PUEPF" role="3cqZAp">
          <node concept="3cpWs3" id="4SLj1$PUEPG" role="3cqZAk">
            <node concept="3cpWs3" id="4SLj1$PUEPH" role="3uHU7B">
              <node concept="Xl_RD" id="4SLj1$PUEPI" role="3uHU7B">
                <property role="Xl_RC" value="[" />
              </node>
              <node concept="37vLTw" id="4SLj1$PUEPJ" role="3uHU7w">
                <ref role="3cqZAo" node="4SLj1$PUEPi" resolve="names" />
              </node>
            </node>
            <node concept="Xl_RD" id="4SLj1$PUEPK" role="3uHU7w">
              <property role="Xl_RC" value="]" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PjlpX" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$PjlpY" role="3clF45">
        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$PkarJ" role="jymVt">
      <property role="TrG5h" value="zoneNames" />
      <node concept="37vLTG" id="4SLj1$PkarK" role="3clF46">
        <property role="TrG5h" value="s" />
        <node concept="3uibUv" id="4SLj1$PkarL" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$PkarM" role="3clF46">
        <property role="TrG5h" value="ids" />
        <node concept="3uibUv" id="4SLj1$PkarN" role="1tU5fm">
          <ref role="3uigEE" to="33ny:~List" resolve="List" />
          <node concept="3uibUv" id="4SLj1$PkarO" role="11_B2D">
            <ref role="3uigEE" to="wyt6:~String" resolve="String" />
          </node>
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$PVyrJ" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$PVyqY" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PVyqX" role="3cpWs9">
            <property role="TrG5h" value="names" />
            <node concept="3uibUv" id="4SLj1$PVyqZ" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="Xl_RD" id="4SLj1$PVyr0" role="33vP2m">
              <property role="Xl_RC" value="" />
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$PVyr1" role="3cqZAp">
          <node concept="3y3z36" id="4SLj1$PVyr2" role="3clFbw">
            <node concept="37vLTw" id="4SLj1$PVyr3" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$PkarK" resolve="s" />
            </node>
            <node concept="10Nm6u" id="4SLj1$PVyr4" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="4SLj1$PVyr6" role="3clFbx">
            <node concept="1DcWWT" id="4SLj1$PVyr7" role="3cqZAp">
              <node concept="37vLTw" id="4SLj1$PVyrC" role="1DdaDG">
                <ref role="3cqZAo" node="4SLj1$PkarM" resolve="ids" />
              </node>
              <node concept="3cpWsn" id="4SLj1$PVyr_" role="1Duv9x">
                <property role="TrG5h" value="id" />
                <node concept="3uibUv" id="4SLj1$PVyrB" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$PVyr9" role="2LFqv$">
                <node concept="1DcWWT" id="4SLj1$PVyra" role="3cqZAp">
                  <node concept="2OqwBi" id="4SLj1$PVysp" role="1DdaDG">
                    <node concept="37vLTw" id="4SLj1$PVyrU" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$PkarK" resolve="s" />
                    </node>
                    <node concept="liA8E" id="4SLj1$PVysq" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpVqK" resolve="zones" />
                    </node>
                  </node>
                  <node concept="3cpWsn" id="4SLj1$PVyrx" role="1Duv9x">
                    <property role="TrG5h" value="z" />
                    <node concept="3uibUv" id="4SLj1$PVyrz" role="1tU5fm">
                      <ref role="3uigEE" to="qdam:GujVCSpn4d" resolve="ZoneSpec" />
                    </node>
                  </node>
                  <node concept="3clFbS" id="4SLj1$PVyrc" role="2LFqv$">
                    <node concept="3clFbJ" id="4SLj1$PVyrd" role="3cqZAp">
                      <node concept="2OqwBi" id="4SLj1$PVytv" role="3clFbw">
                        <node concept="2OqwBi" id="4SLj1$PVysG" role="2Oq$k0">
                          <node concept="37vLTw" id="4SLj1$PVys6" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$PVyrx" resolve="z" />
                          </node>
                          <node concept="liA8E" id="4SLj1$PVysH" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSpn56" resolve="id" />
                          </node>
                        </node>
                        <node concept="liA8E" id="4SLj1$PVytw" role="2OqNvi">
                          <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                          <node concept="37vLTw" id="4SLj1$PVytx" role="37wK5m">
                            <ref role="3cqZAo" node="4SLj1$PVyr_" resolve="id" />
                          </node>
                        </node>
                      </node>
                      <node concept="3clFbS" id="4SLj1$PVyri" role="3clFbx">
                        <node concept="3clFbJ" id="4SLj1$PVyrj" role="3cqZAp">
                          <node concept="3eOSWO" id="4SLj1$PVyrk" role="3clFbw">
                            <node concept="2OqwBi" id="4SLj1$PVysW" role="3uHU7B">
                              <node concept="37vLTw" id="4SLj1$PVysa" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$PVyqX" resolve="names" />
                              </node>
                              <node concept="liA8E" id="4SLj1$PVysX" role="2OqNvi">
                                <ref role="37wK5l" to="wyt6:~String.length()" resolve="length" />
                              </node>
                            </node>
                            <node concept="3cmrfG" id="4SLj1$PVyrm" role="3uHU7w">
                              <property role="3cmrfH" value="0" />
                            </node>
                          </node>
                          <node concept="3clFbS" id="4SLj1$PVyro" role="3clFbx">
                            <node concept="3clFbF" id="4SLj1$PVyrp" role="3cqZAp">
                              <node concept="d57v9" id="4SLj1$PVyrq" role="3clFbG">
                                <node concept="37vLTw" id="4SLj1$PVyrr" role="37vLTJ">
                                  <ref role="3cqZAo" node="4SLj1$PVyqX" resolve="names" />
                                </node>
                                <node concept="Xl_RD" id="4SLj1$PVyrs" role="37vLTx">
                                  <property role="Xl_RC" value=", " />
                                </node>
                              </node>
                            </node>
                          </node>
                        </node>
                        <node concept="3clFbF" id="4SLj1$PVyrt" role="3cqZAp">
                          <node concept="d57v9" id="4SLj1$PVyru" role="3clFbG">
                            <node concept="37vLTw" id="4SLj1$PVyrv" role="37vLTJ">
                              <ref role="3cqZAo" node="4SLj1$PVyqX" resolve="names" />
                            </node>
                            <node concept="2OqwBi" id="4SLj1$PVyt7" role="37vLTx">
                              <node concept="37vLTw" id="4SLj1$PVyse" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$PVyrx" resolve="z" />
                              </node>
                              <node concept="liA8E" id="4SLj1$PVyt8" role="2OqNvi">
                                <ref role="37wK5l" to="qdam:GujVCSpn5c" resolve="name" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$PVyrD" role="3cqZAp">
          <node concept="3cpWs3" id="4SLj1$PVyrE" role="3cqZAk">
            <node concept="3cpWs3" id="4SLj1$PVyrF" role="3uHU7B">
              <node concept="Xl_RD" id="4SLj1$PVyrG" role="3uHU7B">
                <property role="Xl_RC" value="[" />
              </node>
              <node concept="37vLTw" id="4SLj1$PVyrH" role="3uHU7w">
                <ref role="3cqZAo" node="4SLj1$PVyqX" resolve="names" />
              </node>
            </node>
            <node concept="Xl_RD" id="4SLj1$PVyrI" role="3uHU7w">
              <property role="Xl_RC" value="]" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PkasH" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$PkasI" role="3clF45">
        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$PgbWW" role="jymVt">
      <property role="TrG5h" value="format" />
      <node concept="37vLTG" id="4SLj1$PgbWX" role="3clF46">
        <property role="TrG5h" value="v" />
        <node concept="3uibUv" id="4SLj1$PgbWY" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCS$DDg" resolve="AssignedValue" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$PgbWZ" role="3clF47">
        <node concept="3clFbJ" id="4SLj1$PgbX0" role="3cqZAp">
          <node concept="3clFbC" id="4SLj1$PgbX1" role="3clFbw">
            <node concept="2OqwBi" id="4SLj1$PgbYa" role="3uHU7B">
              <node concept="37vLTw" id="4SLj1$PgbXx" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PgbWX" resolve="v" />
              </node>
              <node concept="liA8E" id="4SLj1$PgbYb" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCS$DEY" resolve="kind" />
              </node>
            </node>
            <node concept="10M0yZ" id="4SLj1$PgbX_" role="3uHU7w">
              <ref role="1PxDUh" to="qdam:GujVCS$DDg" resolve="AssignedValue" />
              <ref role="3cqZAo" to="qdam:GujVCS$DDi" resolve="INTEGER" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$PgbX7" role="3clFbx">
            <node concept="3cpWs6" id="4SLj1$PgbX4" role="3cqZAp">
              <node concept="2YIFZM" id="4SLj1$PgbXC" role="3cqZAk">
                <ref role="1Pybhc" to="wyt6:~Long" resolve="Long" />
                <ref role="37wK5l" to="wyt6:~Long.toString(long)" resolve="toString" />
                <node concept="2OqwBi" id="4SLj1$PgbZ2" role="37wK5m">
                  <node concept="37vLTw" id="4SLj1$PgbYe" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$PgbWX" resolve="v" />
                  </node>
                  <node concept="liA8E" id="4SLj1$PgbZ3" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCS$DF4" resolve="integerValue" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$PgbX8" role="3cqZAp">
          <node concept="3clFbC" id="4SLj1$PgbX9" role="3clFbw">
            <node concept="2OqwBi" id="4SLj1$PgbYp" role="3uHU7B">
              <node concept="37vLTw" id="4SLj1$PgbXG" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PgbWX" resolve="v" />
              </node>
              <node concept="liA8E" id="4SLj1$PgbYq" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCS$DEY" resolve="kind" />
              </node>
            </node>
            <node concept="10M0yZ" id="4SLj1$PgbXK" role="3uHU7w">
              <ref role="1PxDUh" to="qdam:GujVCS$DDg" resolve="AssignedValue" />
              <ref role="3cqZAo" to="qdam:GujVCS$DDm" resolve="BOOLEAN" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$PgbXh" role="3clFbx">
            <node concept="3cpWs6" id="4SLj1$PgbXc" role="3cqZAp">
              <node concept="3K4zz7" id="4SLj1$PgbXg" role="3cqZAk">
                <node concept="2OqwBi" id="4SLj1$PgbY$" role="3K4Cdx">
                  <node concept="37vLTw" id="4SLj1$PgbXN" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$PgbWX" resolve="v" />
                  </node>
                  <node concept="liA8E" id="4SLj1$PgbY_" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCS$DFd" resolve="booleanValue" />
                  </node>
                </node>
                <node concept="Xl_RD" id="4SLj1$PgbXe" role="3K4E3e">
                  <property role="Xl_RC" value="verdadero" />
                </node>
                <node concept="Xl_RD" id="4SLj1$PgbXf" role="3K4GZi">
                  <property role="Xl_RC" value="falso" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$PgbXi" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PgbZl" role="3cqZAk">
            <node concept="2OqwBi" id="4SLj1$PgbYR" role="2Oq$k0">
              <node concept="37vLTw" id="4SLj1$PgbXZ" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PgbWX" resolve="v" />
              </node>
              <node concept="liA8E" id="4SLj1$PgbYS" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCS$DFm" resolve="enumValue" />
              </node>
            </node>
            <node concept="liA8E" id="4SLj1$PgbZm" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSoZO_" resolve="name" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PgbXl" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$PgbXm" role="3clF45">
        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$P8Mr9" role="jymVt">
      <property role="TrG5h" value="rulesTable" />
      <node concept="37vLTG" id="4SLj1$P8Mra" role="3clF46">
        <property role="TrG5h" value="r" />
        <node concept="3uibUv" id="4SLj1$P8Mrb" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$QiajF" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$QiahS" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QiahR" role="3cpWs9">
            <property role="TrG5h" value="cols" />
            <node concept="10Q1$e" id="4SLj1$QiahU" role="1tU5fm">
              <node concept="3uibUv" id="4SLj1$QiahT" role="10Q1$1">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
            <node concept="2BsdOp" id="4SLj1$Qiai0" role="33vP2m">
              <node concept="Xl_RD" id="4SLj1$QiahV" role="2BsfMF">
                <property role="Xl_RC" value="Regla" />
              </node>
              <node concept="Xl_RD" id="4SLj1$QiahW" role="2BsfMF">
                <property role="Xl_RC" value="Destino" />
              </node>
              <node concept="Xl_RD" id="4SLj1$QiahX" role="2BsfMF">
                <property role="Xl_RC" value="Activaciones" />
              </node>
              <node concept="Xl_RD" id="4SLj1$QiahY" role="2BsfMF">
                <property role="Xl_RC" value="Satisfacible" />
              </node>
              <node concept="Xl_RD" id="4SLj1$QiahZ" role="2BsfMF">
                <property role="Xl_RC" value="Redundante" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qiai2" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qiai1" role="3cpWs9">
            <property role="TrG5h" value="model" />
            <node concept="3uibUv" id="4SLj1$Qiai3" role="1tU5fm">
              <ref role="3uigEE" to="c8ee:~DefaultTableModel" resolve="DefaultTableModel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Qiai4" role="33vP2m">
              <node concept="YeOm9" id="4SLj1$Qiai5" role="2ShVmc">
                <node concept="1Y3b0j" id="4SLj1$Qiai6" role="YeSDq">
                  <ref role="1Y3XeK" to="c8ee:~DefaultTableModel" resolve="DefaultTableModel" />
                  <ref role="37wK5l" to="c8ee:~DefaultTableModel.&lt;init&gt;(java.lang.Object[],int)" resolve="DefaultTableModel" />
                  <node concept="3clFb_" id="4SLj1$Qiai7" role="jymVt">
                    <property role="TrG5h" value="isCellEditable" />
                    <node concept="37vLTG" id="4SLj1$Qiai8" role="3clF46">
                      <property role="TrG5h" value="row" />
                      <node concept="10Oyi0" id="4SLj1$Qiai9" role="1tU5fm" />
                    </node>
                    <node concept="37vLTG" id="4SLj1$Qiaia" role="3clF46">
                      <property role="TrG5h" value="column" />
                      <node concept="10Oyi0" id="4SLj1$Qiaib" role="1tU5fm" />
                    </node>
                    <node concept="3clFbS" id="4SLj1$Qiaic" role="3clF47">
                      <node concept="3cpWs6" id="4SLj1$Qiaid" role="3cqZAp">
                        <node concept="3clFbT" id="4SLj1$Qiaie" role="3cqZAk" />
                      </node>
                    </node>
                    <node concept="3Tm1VV" id="4SLj1$Qiaif" role="1B3o_S" />
                    <node concept="10P_77" id="4SLj1$Qiaig" role="3clF45" />
                  </node>
                  <node concept="37vLTw" id="4SLj1$Qiaih" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$QiahR" resolve="cols" />
                  </node>
                  <node concept="3cmrfG" id="4SLj1$Qiaii" role="37wK5m">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qiaik" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qiaij" role="3cpWs9">
            <property role="TrG5h" value="ids" />
            <node concept="3uibUv" id="4SLj1$Qiail" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="10Q1$e" id="4SLj1$Qiain" role="11_B2D">
                <node concept="3uibUv" id="4SLj1$Qiaim" role="10Q1$1">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
            </node>
            <node concept="2ShNRf" id="4SLj1$Qia$t" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$Qia$y" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~ArrayList.&lt;init&gt;()" resolve="ArrayList" />
                <node concept="10Q1$e" id="4SLj1$Qia$z" role="1pMfVU">
                  <node concept="3uibUv" id="4SLj1$Qia$$" role="10Q1$1">
                    <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qiais" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qiair" role="3cpWs9">
            <property role="TrG5h" value="snapshot" />
            <node concept="3uibUv" id="4SLj1$Qiait" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
            </node>
            <node concept="2OqwBi" id="4SLj1$Qia_I" role="33vP2m">
              <node concept="37vLTw" id="4SLj1$Qia$B" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$P8Mra" resolve="r" />
              </node>
              <node concept="liA8E" id="4SLj1$Qia_J" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESDz" resolve="snapshot" />
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="4SLj1$Qiaiv" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Qia_U" role="1DdaDG">
            <node concept="37vLTw" id="4SLj1$Qia$F" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$Qiair" resolve="snapshot" />
            </node>
            <node concept="liA8E" id="4SLj1$Qia_V" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSpVqR" resolve="rules" />
            </node>
          </node>
          <node concept="3cpWsn" id="4SLj1$QiaiX" role="1Duv9x">
            <property role="TrG5h" value="rule" />
            <node concept="3uibUv" id="4SLj1$QiaiZ" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$Qiaix" role="2LFqv$">
            <node concept="3clFbF" id="4SLj1$Qiaiy" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QiaA5" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$Qia$J" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$Qiai1" resolve="model" />
                </node>
                <node concept="liA8E" id="4SLj1$QiaA6" role="2OqNvi">
                  <ref role="37wK5l" to="c8ee:~DefaultTableModel.addRow(java.lang.Object[])" resolve="addRow" />
                  <node concept="2ShNRf" id="4SLj1$QiaA7" role="37wK5m">
                    <node concept="3g6Rrh" id="4SLj1$QiaA8" role="2ShVmc">
                      <node concept="2OqwBi" id="4SLj1$QiaHD" role="3g7hyw">
                        <node concept="37vLTw" id="4SLj1$QiaDQ" role="2Oq$k0">
                          <ref role="3cqZAo" node="4SLj1$QiaiX" resolve="rule" />
                        </node>
                        <node concept="liA8E" id="4SLj1$QiaHE" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpTrI" resolve="name" />
                        </node>
                      </node>
                      <node concept="1rXfSq" id="4SLj1$QiaAa" role="3g7hyw">
                        <ref role="37wK5l" node="4SLj1$PRYUL" resolve="zoneName" />
                        <node concept="37vLTw" id="4SLj1$QiaAb" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$Qiair" resolve="snapshot" />
                        </node>
                        <node concept="2OqwBi" id="4SLj1$QiaHO" role="37wK5m">
                          <node concept="37vLTw" id="4SLj1$QiaDU" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$QiaiX" resolve="rule" />
                          </node>
                          <node concept="liA8E" id="4SLj1$QiaHP" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSpTrU" resolve="targetZoneId" />
                          </node>
                        </node>
                      </node>
                      <node concept="2OqwBi" id="4SLj1$QiaQ_" role="3g7hyw">
                        <node concept="2OqwBi" id="4SLj1$QiaI7" role="2Oq$k0">
                          <node concept="37vLTw" id="4SLj1$QiaE6" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$P8Mra" resolve="r" />
                          </node>
                          <node concept="liA8E" id="4SLj1$QiaI8" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESEO" resolve="ruleMatchCounts" />
                          </node>
                        </node>
                        <node concept="liA8E" id="4SLj1$QiaQA" role="2OqNvi">
                          <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                          <node concept="2OqwBi" id="4SLj1$QiaQB" role="37wK5m">
                            <node concept="37vLTw" id="4SLj1$QiaQC" role="2Oq$k0">
                              <ref role="3cqZAo" node="4SLj1$QiaiX" resolve="rule" />
                            </node>
                            <node concept="liA8E" id="4SLj1$QiaQD" role="2OqNvi">
                              <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="1rXfSq" id="4SLj1$QiaAg" role="3g7hyw">
                        <ref role="37wK5l" node="4SLj1$PRcJH" resolve="decisionLabel" />
                        <node concept="2OqwBi" id="4SLj1$QiaUR" role="37wK5m">
                          <node concept="2OqwBi" id="4SLj1$QiaI_" role="2Oq$k0">
                            <node concept="37vLTw" id="4SLj1$QiaEm" role="2Oq$k0">
                              <ref role="3cqZAo" node="4SLj1$P8Mra" resolve="r" />
                            </node>
                            <node concept="liA8E" id="4SLj1$QiaIA" role="2OqNvi">
                              <ref role="37wK5l" to="qdam:GujVCSESFi" resolve="ruleSatisfiability" />
                            </node>
                          </node>
                          <node concept="liA8E" id="4SLj1$QiaUS" role="2OqNvi">
                            <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                            <node concept="2OqwBi" id="4SLj1$QiaUT" role="37wK5m">
                              <node concept="37vLTw" id="4SLj1$QiaUU" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$QiaiX" resolve="rule" />
                              </node>
                              <node concept="liA8E" id="4SLj1$QiaUV" role="2OqNvi">
                                <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="1rXfSq" id="4SLj1$QiaAk" role="3g7hyw">
                        <ref role="37wK5l" node="4SLj1$PRcJH" resolve="decisionLabel" />
                        <node concept="2OqwBi" id="4SLj1$QiaZ9" role="37wK5m">
                          <node concept="2OqwBi" id="4SLj1$QiaJ3" role="2Oq$k0">
                            <node concept="37vLTw" id="4SLj1$QiaEA" role="2Oq$k0">
                              <ref role="3cqZAo" node="4SLj1$P8Mra" resolve="r" />
                            </node>
                            <node concept="liA8E" id="4SLj1$QiaJ4" role="2OqNvi">
                              <ref role="37wK5l" to="qdam:GujVCSESFq" resolve="ruleRedundancy" />
                            </node>
                          </node>
                          <node concept="liA8E" id="4SLj1$QiaZa" role="2OqNvi">
                            <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                            <node concept="2OqwBi" id="4SLj1$QiaZb" role="37wK5m">
                              <node concept="37vLTw" id="4SLj1$QiaZc" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$QiaiX" resolve="rule" />
                              </node>
                              <node concept="liA8E" id="4SLj1$QiaZd" role="2OqNvi">
                                <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3uibUv" id="4SLj1$QiaAo" role="3g7fb8">
                        <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QiaiQ" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QiaDg" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$Qia_5" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$Qiaij" resolve="ids" />
                </node>
                <node concept="liA8E" id="4SLj1$QiaDh" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~List.add(java.lang.Object)" resolve="add" />
                  <node concept="2ShNRf" id="4SLj1$QiaDi" role="37wK5m">
                    <node concept="3g6Rrh" id="4SLj1$QiaDj" role="2ShVmc">
                      <node concept="2OqwBi" id="4SLj1$QiaJp" role="3g7hyw">
                        <node concept="37vLTw" id="4SLj1$QiaEI" role="2Oq$k0">
                          <ref role="3cqZAo" node="4SLj1$QiaiX" resolve="rule" />
                        </node>
                        <node concept="liA8E" id="4SLj1$QiaJq" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                        </node>
                      </node>
                      <node concept="2OqwBi" id="4SLj1$QiaJ$" role="3g7hyw">
                        <node concept="37vLTw" id="4SLj1$QiaEM" role="2Oq$k0">
                          <ref role="3cqZAo" node="4SLj1$QiaiX" resolve="rule" />
                        </node>
                        <node concept="liA8E" id="4SLj1$QiaJ_" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpTrU" resolve="targetZoneId" />
                        </node>
                      </node>
                      <node concept="3uibUv" id="4SLj1$QiaDm" role="3g7fb8">
                        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qiaj2" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qiaj1" role="3cpWs9">
            <property role="TrG5h" value="table" />
            <node concept="3uibUv" id="4SLj1$Qiaj3" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JTable" resolve="JTable" />
            </node>
            <node concept="1rXfSq" id="4SLj1$Qiaj4" role="33vP2m">
              <ref role="37wK5l" node="4SLj1$PTI$N" resolve="readableTable" />
              <node concept="37vLTw" id="4SLj1$Qiaj5" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$Qiai1" resolve="model" />
              </node>
              <node concept="37vLTw" id="4SLj1$Qiaj6" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$Qiaij" resolve="ids" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Qiaj7" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$Qiaj8" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$PQpZB" resolve="alignRight" />
            <node concept="37vLTw" id="4SLj1$Qiaj9" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$Qiaj1" resolve="table" />
            </node>
            <node concept="3cmrfG" id="4SLj1$Qiaja" role="37wK5m">
              <property role="3cmrfH" value="2" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qiajc" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qiajb" role="3cpWs9">
            <property role="TrG5h" value="widths" />
            <node concept="10Q1$e" id="4SLj1$Qiaje" role="1tU5fm">
              <node concept="10Oyi0" id="4SLj1$Qiajd" role="10Q1$1" />
            </node>
            <node concept="2BsdOp" id="4SLj1$Qiajk" role="33vP2m">
              <node concept="3cmrfG" id="4SLj1$Qiajf" role="2BsfMF">
                <property role="3cmrfH" value="130" />
              </node>
              <node concept="3cmrfG" id="4SLj1$Qiajg" role="2BsfMF">
                <property role="3cmrfH" value="150" />
              </node>
              <node concept="3cmrfG" id="4SLj1$Qiajh" role="2BsfMF">
                <property role="3cmrfH" value="130" />
              </node>
              <node concept="3cmrfG" id="4SLj1$Qiaji" role="2BsfMF">
                <property role="3cmrfH" value="140" />
              </node>
              <node concept="3cmrfG" id="4SLj1$Qiajj" role="2BsfMF">
                <property role="3cmrfH" value="140" />
              </node>
            </node>
          </node>
        </node>
        <node concept="1Dw8fO" id="4SLj1$Qiajl" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qiajm" role="1Duv9x">
            <property role="TrG5h" value="i" />
            <node concept="10Oyi0" id="4SLj1$Qiajo" role="1tU5fm" />
            <node concept="3cmrfG" id="4SLj1$Qiajp" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
          <node concept="3eOVzh" id="4SLj1$Qiajq" role="1Dwp0S">
            <node concept="37vLTw" id="4SLj1$Qiajr" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$Qiajm" resolve="i" />
            </node>
            <node concept="2OqwBi" id="4SLj1$Qia_f" role="3uHU7w">
              <node concept="37vLTw" id="4SLj1$Qia_e" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$Qiajb" resolve="widths" />
              </node>
              <node concept="1Rwk04" id="4SLj1$Qib25" role="2OqNvi" />
            </node>
          </node>
          <node concept="3uNrnE" id="4SLj1$Qiaju" role="1Dwrff">
            <node concept="37vLTw" id="4SLj1$Qiajv" role="2$L3a6">
              <ref role="3cqZAo" node="4SLj1$Qiajm" resolve="i" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$QiajC" role="2LFqv$">
            <node concept="3clFbF" id="4SLj1$Qiajw" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QiaMk" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QiaHt" role="2Oq$k0">
                  <node concept="2OqwBi" id="4SLj1$QiaDM" role="2Oq$k0">
                    <node concept="37vLTw" id="4SLj1$Qia_z" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Qiaj1" resolve="table" />
                    </node>
                    <node concept="liA8E" id="4SLj1$QiaDN" role="2OqNvi">
                      <ref role="37wK5l" to="dxuu:~JTable.getColumnModel()" resolve="getColumnModel" />
                    </node>
                  </node>
                  <node concept="liA8E" id="4SLj1$QiaHu" role="2OqNvi">
                    <ref role="37wK5l" to="c8ee:~TableColumnModel.getColumn(int)" resolve="getColumn" />
                    <node concept="37vLTw" id="4SLj1$QiaHv" role="37wK5m">
                      <ref role="3cqZAo" node="4SLj1$Qiajm" resolve="i" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$QiaMl" role="2OqNvi">
                  <ref role="37wK5l" to="c8ee:~TableColumn.setPreferredWidth(int)" resolve="setPreferredWidth" />
                  <node concept="AH0OO" id="4SLj1$QiaMm" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$QiaMn" role="AHHXb">
                      <ref role="3cqZAo" node="4SLj1$Qiajb" resolve="widths" />
                    </node>
                    <node concept="37vLTw" id="4SLj1$QiaMo" role="AHEQo">
                      <ref role="3cqZAo" node="4SLj1$Qiajm" resolve="i" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$QiajD" role="3cqZAp">
          <node concept="37vLTw" id="4SLj1$QiajE" role="3cqZAk">
            <ref role="3cqZAo" node="4SLj1$Qiaj1" resolve="table" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$P8MtC" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$P8MtD" role="3clF45">
        <ref role="3uigEE" to="dxuu:~JTable" resolve="JTable" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$P9_0q" role="jymVt">
      <property role="TrG5h" value="zonesTable" />
      <node concept="37vLTG" id="4SLj1$P9_0r" role="3clF46">
        <property role="TrG5h" value="r" />
        <node concept="3uibUv" id="4SLj1$P9_0s" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$Qjhn_" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$Qjhlw" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qjhlv" role="3cpWs9">
            <property role="TrG5h" value="cols" />
            <node concept="10Q1$e" id="4SLj1$Qjhly" role="1tU5fm">
              <node concept="3uibUv" id="4SLj1$Qjhlx" role="10Q1$1">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
            <node concept="2BsdOp" id="4SLj1$QjhlC" role="33vP2m">
              <node concept="Xl_RD" id="4SLj1$Qjhlz" role="2BsfMF">
                <property role="Xl_RC" value="Zona" />
              </node>
              <node concept="Xl_RD" id="4SLj1$Qjhl$" role="2BsfMF">
                <property role="Xl_RC" value="Alcance" />
              </node>
              <node concept="Xl_RD" id="4SLj1$Qjhl_" role="2BsfMF">
                <property role="Xl_RC" value="% de alcance" />
              </node>
              <node concept="Xl_RD" id="4SLj1$QjhlA" role="2BsfMF">
                <property role="Xl_RC" value="Clasificación exclusiva" />
              </node>
              <node concept="Xl_RD" id="4SLj1$QjhlB" role="2BsfMF">
                <property role="Xl_RC" value="% exclusivo" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QjhlE" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QjhlD" role="3cpWs9">
            <property role="TrG5h" value="model" />
            <node concept="3uibUv" id="4SLj1$QjhlF" role="1tU5fm">
              <ref role="3uigEE" to="c8ee:~DefaultTableModel" resolve="DefaultTableModel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QjhlG" role="33vP2m">
              <node concept="YeOm9" id="4SLj1$QjhlH" role="2ShVmc">
                <node concept="1Y3b0j" id="4SLj1$QjhlI" role="YeSDq">
                  <ref role="1Y3XeK" to="c8ee:~DefaultTableModel" resolve="DefaultTableModel" />
                  <ref role="37wK5l" to="c8ee:~DefaultTableModel.&lt;init&gt;(java.lang.Object[],int)" resolve="DefaultTableModel" />
                  <node concept="3clFb_" id="4SLj1$QjhlJ" role="jymVt">
                    <property role="TrG5h" value="isCellEditable" />
                    <node concept="37vLTG" id="4SLj1$QjhlK" role="3clF46">
                      <property role="TrG5h" value="row" />
                      <node concept="10Oyi0" id="4SLj1$QjhlL" role="1tU5fm" />
                    </node>
                    <node concept="37vLTG" id="4SLj1$QjhlM" role="3clF46">
                      <property role="TrG5h" value="column" />
                      <node concept="10Oyi0" id="4SLj1$QjhlN" role="1tU5fm" />
                    </node>
                    <node concept="3clFbS" id="4SLj1$QjhlO" role="3clF47">
                      <node concept="3cpWs6" id="4SLj1$QjhlP" role="3cqZAp">
                        <node concept="3clFbT" id="4SLj1$QjhlQ" role="3cqZAk" />
                      </node>
                    </node>
                    <node concept="3Tm1VV" id="4SLj1$QjhlR" role="1B3o_S" />
                    <node concept="10P_77" id="4SLj1$QjhlS" role="3clF45" />
                  </node>
                  <node concept="37vLTw" id="4SLj1$QjhlT" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$Qjhlv" resolve="cols" />
                  </node>
                  <node concept="3cmrfG" id="4SLj1$QjhlU" role="37wK5m">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QjhlW" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QjhlV" role="3cpWs9">
            <property role="TrG5h" value="ids" />
            <node concept="3uibUv" id="4SLj1$QjhlX" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="10Q1$e" id="4SLj1$QjhlZ" role="11_B2D">
                <node concept="3uibUv" id="4SLj1$QjhlY" role="10Q1$1">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
            </node>
            <node concept="2ShNRf" id="4SLj1$QjhCf" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QjhCk" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~ArrayList.&lt;init&gt;()" resolve="ArrayList" />
                <node concept="10Q1$e" id="4SLj1$QjhCl" role="1pMfVU">
                  <node concept="3uibUv" id="4SLj1$QjhCm" role="10Q1$1">
                    <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qjhm4" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qjhm3" role="3cpWs9">
            <property role="TrG5h" value="denominator" />
            <node concept="3uibUv" id="4SLj1$Qjhm5" role="1tU5fm">
              <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
            </node>
            <node concept="2OqwBi" id="4SLj1$QjhE6" role="33vP2m">
              <node concept="37vLTw" id="4SLj1$QjhCp" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$P9_0r" resolve="r" />
              </node>
              <node concept="liA8E" id="4SLj1$QjhE7" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="4SLj1$Qjhm7" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QjhJq" role="1DdaDG">
            <node concept="2OqwBi" id="4SLj1$QjhEp" role="2Oq$k0">
              <node concept="37vLTw" id="4SLj1$QjhC_" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$P9_0r" resolve="r" />
              </node>
              <node concept="liA8E" id="4SLj1$QjhEq" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESDz" resolve="snapshot" />
              </node>
            </node>
            <node concept="liA8E" id="4SLj1$QjhJr" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSpVqK" resolve="zones" />
            </node>
          </node>
          <node concept="3cpWsn" id="4SLj1$QjhmE" role="1Duv9x">
            <property role="TrG5h" value="z" />
            <node concept="3uibUv" id="4SLj1$QjhmG" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpn4d" resolve="ZoneSpec" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$Qjhm9" role="2LFqv$">
            <node concept="3cpWs8" id="4SLj1$Qjhmb" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$Qjhma" role="3cpWs9">
                <property role="TrG5h" value="exclusive" />
                <node concept="3uibUv" id="4SLj1$Qjhmc" role="1tU5fm">
                  <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
                </node>
                <node concept="2OqwBi" id="4SLj1$QjhNC" role="33vP2m">
                  <node concept="2OqwBi" id="4SLj1$QjhEG" role="2Oq$k0">
                    <node concept="37vLTw" id="4SLj1$QjhCL" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$P9_0r" resolve="r" />
                    </node>
                    <node concept="liA8E" id="4SLj1$QjhEH" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESF7" resolve="zoneExclusiveCounts" />
                    </node>
                  </node>
                  <node concept="liA8E" id="4SLj1$QjhND" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                    <node concept="2OqwBi" id="4SLj1$QjhNE" role="37wK5m">
                      <node concept="37vLTw" id="4SLj1$QjhNF" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$QjhmE" resolve="z" />
                      </node>
                      <node concept="liA8E" id="4SLj1$QjhNG" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSpn56" resolve="id" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="4SLj1$Qjhmh" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$Qjhmg" role="3cpWs9">
                <property role="TrG5h" value="reached" />
                <node concept="3uibUv" id="4SLj1$Qjhmi" role="1tU5fm">
                  <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
                </node>
                <node concept="2OqwBi" id="4SLj1$QjhRT" role="33vP2m">
                  <node concept="2OqwBi" id="4SLj1$QjhFa" role="2Oq$k0">
                    <node concept="37vLTw" id="4SLj1$QjhD1" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$P9_0r" resolve="r" />
                    </node>
                    <node concept="liA8E" id="4SLj1$QjhFb" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESEW" resolve="zoneReachCounts" />
                    </node>
                  </node>
                  <node concept="liA8E" id="4SLj1$QjhRU" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                    <node concept="2OqwBi" id="4SLj1$QjhRV" role="37wK5m">
                      <node concept="37vLTw" id="4SLj1$QjhRW" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$QjhmE" resolve="z" />
                      </node>
                      <node concept="liA8E" id="4SLj1$QjhRX" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSpn56" resolve="id" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$Qjhmm" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QjhFw" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QjhD9" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QjhlD" resolve="model" />
                </node>
                <node concept="liA8E" id="4SLj1$QjhFx" role="2OqNvi">
                  <ref role="37wK5l" to="c8ee:~DefaultTableModel.addRow(java.lang.Object[])" resolve="addRow" />
                  <node concept="2ShNRf" id="4SLj1$QjhFy" role="37wK5m">
                    <node concept="3g6Rrh" id="4SLj1$QjhFz" role="2ShVmc">
                      <node concept="2OqwBi" id="4SLj1$QjhUV" role="3g7hyw">
                        <node concept="37vLTw" id="4SLj1$QjhS0" role="2Oq$k0">
                          <ref role="3cqZAo" node="4SLj1$QjhmE" resolve="z" />
                        </node>
                        <node concept="liA8E" id="4SLj1$QjhUW" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpn5c" resolve="name" />
                        </node>
                      </node>
                      <node concept="37vLTw" id="4SLj1$QjhF_" role="3g7hyw">
                        <ref role="3cqZAo" node="4SLj1$Qjhmg" resolve="reached" />
                      </node>
                      <node concept="1rXfSq" id="4SLj1$QjhFA" role="3g7hyw">
                        <ref role="37wK5l" node="4SLj1$P50mq" resolve="percentOf" />
                        <node concept="37vLTw" id="4SLj1$QjhFB" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$Qjhmg" resolve="reached" />
                        </node>
                        <node concept="37vLTw" id="4SLj1$QjhFC" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$Qjhm3" resolve="denominator" />
                        </node>
                      </node>
                      <node concept="37vLTw" id="4SLj1$QjhFD" role="3g7hyw">
                        <ref role="3cqZAo" node="4SLj1$Qjhma" resolve="exclusive" />
                      </node>
                      <node concept="1rXfSq" id="4SLj1$QjhFE" role="3g7hyw">
                        <ref role="37wK5l" node="4SLj1$P50mq" resolve="percentOf" />
                        <node concept="37vLTw" id="4SLj1$QjhFF" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$Qjhma" resolve="exclusive" />
                        </node>
                        <node concept="37vLTw" id="4SLj1$QjhFG" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$Qjhm3" resolve="denominator" />
                        </node>
                      </node>
                      <node concept="3uibUv" id="4SLj1$QjhFH" role="3g7fb8">
                        <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$Qjhm$" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QjhI_" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QjhDp" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QjhlV" resolve="ids" />
                </node>
                <node concept="liA8E" id="4SLj1$QjhIA" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~List.add(java.lang.Object)" resolve="add" />
                  <node concept="2ShNRf" id="4SLj1$QjhIB" role="37wK5m">
                    <node concept="3g6Rrh" id="4SLj1$QjhIC" role="2ShVmc">
                      <node concept="2OqwBi" id="4SLj1$QjhV6" role="3g7hyw">
                        <node concept="37vLTw" id="4SLj1$QjhS4" role="2Oq$k0">
                          <ref role="3cqZAo" node="4SLj1$QjhmE" resolve="z" />
                        </node>
                        <node concept="liA8E" id="4SLj1$QjhV7" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSpn56" resolve="id" />
                        </node>
                      </node>
                      <node concept="3uibUv" id="4SLj1$QjhIE" role="3g7fb8">
                        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QjhmK" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QjhmJ" role="3cpWs9">
            <property role="TrG5h" value="table" />
            <node concept="3uibUv" id="4SLj1$QjhmL" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JTable" resolve="JTable" />
            </node>
            <node concept="1rXfSq" id="4SLj1$QjhmM" role="33vP2m">
              <ref role="37wK5l" node="4SLj1$PTI$N" resolve="readableTable" />
              <node concept="37vLTw" id="4SLj1$QjhmN" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QjhlD" resolve="model" />
              </node>
              <node concept="37vLTw" id="4SLj1$QjhmO" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QjhlV" resolve="ids" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QjhmQ" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QjhmP" role="3cpWs9">
            <property role="TrG5h" value="widths" />
            <node concept="10Q1$e" id="4SLj1$QjhmS" role="1tU5fm">
              <node concept="10Oyi0" id="4SLj1$QjhmR" role="10Q1$1" />
            </node>
            <node concept="2BsdOp" id="4SLj1$QjhmY" role="33vP2m">
              <node concept="3cmrfG" id="4SLj1$QjhmT" role="2BsfMF">
                <property role="3cmrfH" value="150" />
              </node>
              <node concept="3cmrfG" id="4SLj1$QjhmU" role="2BsfMF">
                <property role="3cmrfH" value="105" />
              </node>
              <node concept="3cmrfG" id="4SLj1$QjhmV" role="2BsfMF">
                <property role="3cmrfH" value="130" />
              </node>
              <node concept="3cmrfG" id="4SLj1$QjhmW" role="2BsfMF">
                <property role="3cmrfH" value="185" />
              </node>
              <node concept="3cmrfG" id="4SLj1$QjhmX" role="2BsfMF">
                <property role="3cmrfH" value="125" />
              </node>
            </node>
          </node>
        </node>
        <node concept="1Dw8fO" id="4SLj1$QjhmZ" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qjhn0" role="1Duv9x">
            <property role="TrG5h" value="i" />
            <node concept="10Oyi0" id="4SLj1$Qjhn2" role="1tU5fm" />
            <node concept="3cmrfG" id="4SLj1$Qjhn3" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
          <node concept="3eOVzh" id="4SLj1$Qjhn4" role="1Dwp0S">
            <node concept="37vLTw" id="4SLj1$Qjhn5" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$Qjhn0" resolve="i" />
            </node>
            <node concept="2OqwBi" id="4SLj1$QjhDy" role="3uHU7w">
              <node concept="37vLTw" id="4SLj1$QjhDx" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$QjhmP" resolve="widths" />
              </node>
              <node concept="1Rwk04" id="4SLj1$Qji3D" role="2OqNvi" />
            </node>
          </node>
          <node concept="3uNrnE" id="4SLj1$Qjhn8" role="1Dwrff">
            <node concept="37vLTw" id="4SLj1$Qjhn9" role="2$L3a6">
              <ref role="3cqZAo" node="4SLj1$Qjhn0" resolve="i" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$Qjhni" role="2LFqv$">
            <node concept="3clFbF" id="4SLj1$Qjhna" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QjhXQ" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QjhUJ" role="2Oq$k0">
                  <node concept="2OqwBi" id="4SLj1$QjhJ6" role="2Oq$k0">
                    <node concept="37vLTw" id="4SLj1$QjhDQ" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$QjhmJ" resolve="table" />
                    </node>
                    <node concept="liA8E" id="4SLj1$QjhJ7" role="2OqNvi">
                      <ref role="37wK5l" to="dxuu:~JTable.getColumnModel()" resolve="getColumnModel" />
                    </node>
                  </node>
                  <node concept="liA8E" id="4SLj1$QjhUK" role="2OqNvi">
                    <ref role="37wK5l" to="c8ee:~TableColumnModel.getColumn(int)" resolve="getColumn" />
                    <node concept="37vLTw" id="4SLj1$QjhUL" role="37wK5m">
                      <ref role="3cqZAo" node="4SLj1$Qjhn0" resolve="i" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$QjhXR" role="2OqNvi">
                  <ref role="37wK5l" to="c8ee:~TableColumn.setPreferredWidth(int)" resolve="setPreferredWidth" />
                  <node concept="AH0OO" id="4SLj1$QjhXS" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$QjhXT" role="AHHXb">
                      <ref role="3cqZAo" node="4SLj1$QjhmP" resolve="widths" />
                    </node>
                    <node concept="37vLTw" id="4SLj1$QjhXU" role="AHEQo">
                      <ref role="3cqZAo" node="4SLj1$Qjhn0" resolve="i" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1Dw8fO" id="4SLj1$Qjhnj" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qjhnk" role="1Duv9x">
            <property role="TrG5h" value="i" />
            <node concept="10Oyi0" id="4SLj1$Qjhnm" role="1tU5fm" />
            <node concept="3cmrfG" id="4SLj1$Qjhnn" role="33vP2m">
              <property role="3cmrfH" value="1" />
            </node>
          </node>
          <node concept="3eOVzh" id="4SLj1$Qjhno" role="1Dwp0S">
            <node concept="37vLTw" id="4SLj1$Qjhnp" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$Qjhnk" resolve="i" />
            </node>
            <node concept="2OqwBi" id="4SLj1$QjhDV" role="3uHU7w">
              <node concept="37vLTw" id="4SLj1$QjhDU" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$QjhmP" resolve="widths" />
              </node>
              <node concept="1Rwk04" id="4SLj1$Qji3E" role="2OqNvi" />
            </node>
          </node>
          <node concept="3uNrnE" id="4SLj1$Qjhns" role="1Dwrff">
            <node concept="37vLTw" id="4SLj1$Qjhnt" role="2$L3a6">
              <ref role="3cqZAo" node="4SLj1$Qjhnk" resolve="i" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$Qjhny" role="2LFqv$">
            <node concept="3clFbF" id="4SLj1$Qjhnu" role="3cqZAp">
              <node concept="1rXfSq" id="4SLj1$Qjhnv" role="3clFbG">
                <ref role="37wK5l" node="4SLj1$PQpZB" resolve="alignRight" />
                <node concept="37vLTw" id="4SLj1$Qjhnw" role="37wK5m">
                  <ref role="3cqZAo" node="4SLj1$QjhmJ" resolve="table" />
                </node>
                <node concept="37vLTw" id="4SLj1$Qjhnx" role="37wK5m">
                  <ref role="3cqZAo" node="4SLj1$Qjhnk" resolve="i" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$Qjhnz" role="3cqZAp">
          <node concept="37vLTw" id="4SLj1$Qjhn$" role="3cqZAk">
            <ref role="3cqZAo" node="4SLj1$QjhmJ" resolve="table" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$P9_2n" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$P9_2o" role="3clF45">
        <ref role="3uigEE" to="dxuu:~JTable" resolve="JTable" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$Pan1$" role="jymVt">
      <property role="TrG5h" value="overlapView" />
      <node concept="37vLTG" id="4SLj1$Pan1_" role="3clF46">
        <property role="TrG5h" value="r" />
        <node concept="3uibUv" id="4SLj1$Pan1A" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$QlwJI" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$QlwG4" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QlwG3" role="3cpWs9">
            <property role="TrG5h" value="panel" />
            <node concept="3uibUv" id="4SLj1$QlwG5" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QlwNj" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QlwNH" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$Qlzm5" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$Qlzmh" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                    <node concept="3cmrfG" id="4SLj1$Qlzmi" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$Qlzmj" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QlwGa" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QlzmB" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QlwNN" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QlwG3" resolve="panel" />
            </node>
            <node concept="liA8E" id="4SLj1$QlzmC" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="4SLj1$QlzDF" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createEmptyBorder(int,int,int,int)" resolve="createEmptyBorder" />
                <node concept="3cmrfG" id="4SLj1$QlzDG" role="37wK5m">
                  <property role="3cmrfH" value="10" />
                </node>
                <node concept="3cmrfG" id="4SLj1$QlzDH" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
                <node concept="3cmrfG" id="4SLj1$QlzDI" role="37wK5m">
                  <property role="3cmrfH" value="10" />
                </node>
                <node concept="3cmrfG" id="4SLj1$QlzDJ" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QlwGi" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QlwGh" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="rules" />
            <node concept="3uibUv" id="4SLj1$QlwGj" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="3uibUv" id="4SLj1$QlwGk" role="11_B2D">
                <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
              </node>
            </node>
            <node concept="2OqwBi" id="4SLj1$QlzE2" role="33vP2m">
              <node concept="2OqwBi" id="4SLj1$QlzmZ" role="2Oq$k0">
                <node concept="37vLTw" id="4SLj1$QlwO4" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$Pan1_" resolve="r" />
                </node>
                <node concept="liA8E" id="4SLj1$Qlzn0" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESDz" resolve="snapshot" />
                </node>
              </node>
              <node concept="liA8E" id="4SLj1$QlzE3" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSpVqR" resolve="rules" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$QlwGn" role="3cqZAp">
          <node concept="3eOVzh" id="4SLj1$QlwGo" role="3clFbw">
            <node concept="2OqwBi" id="4SLj1$Qlzpj" role="3uHU7B">
              <node concept="37vLTw" id="4SLj1$QlwO8" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$QlwGh" resolve="rules" />
              </node>
              <node concept="liA8E" id="4SLj1$Qlzpk" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$QlwGq" role="3uHU7w">
              <property role="3cmrfH" value="2" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$QlwGs" role="3clFbx">
            <node concept="3clFbF" id="4SLj1$QlwGt" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QlzpJ" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QlwOc" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QlwG3" resolve="panel" />
                </node>
                <node concept="liA8E" id="4SLj1$QlzpK" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
                  <node concept="2ShNRf" id="4SLj1$QlzE4" role="37wK5m">
                    <node concept="1pGfFk" id="4SLj1$QlzQp" role="2ShVmc">
                      <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String,int)" resolve="JLabel" />
                      <node concept="Xl_RD" id="4SLj1$QlzQq" role="37wK5m">
                        <property role="Xl_RC" value="No hay suficientes reglas para comparar pares." />
                      </node>
                      <node concept="10M0yZ" id="4SLj1$Ql$kA" role="37wK5m">
                        <ref role="1PxDUh" to="dxuu:~SwingConstants" resolve="SwingConstants" />
                        <ref role="3cqZAo" to="dxuu:~SwingConstants.CENTER" resolve="CENTER" />
                      </node>
                    </node>
                  </node>
                  <node concept="10M0yZ" id="4SLj1$QlzQu" role="37wK5m">
                    <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                    <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="4SLj1$QlwGz" role="3cqZAp">
              <node concept="2ShNRf" id="4SLj1$QlwOi" role="3cqZAk">
                <node concept="1pGfFk" id="4SLj1$Qlx8v" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
                  <node concept="37vLTw" id="4SLj1$Qlx8w" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$QlwG3" resolve="panel" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$QlwGA" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QlzUG" role="3clFbw">
            <node concept="2OqwBi" id="4SLj1$Qlzq6" role="2Oq$k0">
              <node concept="37vLTw" id="4SLj1$Qlx8F" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$Pan1_" resolve="r" />
              </node>
              <node concept="liA8E" id="4SLj1$Qlzq7" role="2OqNvi">
                <ref role="37wK5l" to="qdam:2sHQDGL2ohr" resolve="overlapPairCounts" />
              </node>
            </node>
            <node concept="liA8E" id="4SLj1$QlzUH" role="2OqNvi">
              <ref role="37wK5l" to="33ny:~Map.isEmpty()" resolve="isEmpty" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$QlwGE" role="3clFbx">
            <node concept="3clFbF" id="4SLj1$QlwGF" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$Qlzqy" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$Qlx8J" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QlwG3" resolve="panel" />
                </node>
                <node concept="liA8E" id="4SLj1$Qlzqz" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
                  <node concept="2ShNRf" id="4SLj1$QlzUI" role="37wK5m">
                    <node concept="1pGfFk" id="4SLj1$Ql$73" role="2ShVmc">
                      <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String,int)" resolve="JLabel" />
                      <node concept="Xl_RD" id="4SLj1$Ql$74" role="37wK5m">
                        <property role="Xl_RC" value="La matriz de pares está desactivada para este análisis." />
                      </node>
                      <node concept="10M0yZ" id="4SLj1$Ql$kD" role="37wK5m">
                        <ref role="1PxDUh" to="dxuu:~SwingConstants" resolve="SwingConstants" />
                        <ref role="3cqZAo" to="dxuu:~SwingConstants.CENTER" resolve="CENTER" />
                      </node>
                    </node>
                  </node>
                  <node concept="10M0yZ" id="4SLj1$Ql$78" role="37wK5m">
                    <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                    <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs6" id="4SLj1$QlwGL" role="3cqZAp">
              <node concept="2ShNRf" id="4SLj1$Qlx8P" role="3cqZAk">
                <node concept="1pGfFk" id="4SLj1$Qlxt2" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
                  <node concept="37vLTw" id="4SLj1$Qlxt3" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$QlwG3" resolve="panel" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QlwGP" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QlwGO" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="mode" />
            <node concept="3uibUv" id="4SLj1$QlwGQ" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JComboBox" resolve="JComboBox" />
              <node concept="3uibUv" id="4SLj1$QlwGR" role="11_B2D">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
            </node>
            <node concept="2ShNRf" id="4SLj1$Qlxt4" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$Qlymg" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="dxuu:~JComboBox.&lt;init&gt;(java.lang.Object[])" resolve="JComboBox" />
                <node concept="2ShNRf" id="4SLj1$Qlymh" role="37wK5m">
                  <node concept="3g6Rrh" id="4SLj1$Qlymi" role="2ShVmc">
                    <node concept="Xl_RD" id="4SLj1$Qlymj" role="3g7hyw">
                      <property role="Xl_RC" value="Solapamientos entre condiciones" />
                    </node>
                    <node concept="Xl_RD" id="4SLj1$Qlymk" role="3g7hyw">
                      <property role="Xl_RC" value="Conflictos entre destinos" />
                    </node>
                    <node concept="3uibUv" id="4SLj1$Qlyml" role="3g7fb8">
                      <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="4SLj1$Qlymm" role="1pMfVU">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QlwH0" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QlwGZ" role="3cpWs9">
            <property role="TrG5h" value="controls" />
            <node concept="3uibUv" id="4SLj1$QlwH1" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Qlymn" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QlymL" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$QlzqC" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$QlzqV" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~FlowLayout.&lt;init&gt;(int)" resolve="FlowLayout" />
                    <node concept="10M0yZ" id="4SLj1$Ql$7b" role="37wK5m">
                      <ref role="1PxDUh" to="z60i:~FlowLayout" resolve="FlowLayout" />
                      <ref role="3cqZAo" to="z60i:~FlowLayout.LEFT" resolve="LEFT" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QlwH5" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Qlzrn" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QlymQ" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QlwGZ" resolve="controls" />
            </node>
            <node concept="liA8E" id="4SLj1$Qlzro" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$Qlzrp" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QlwGO" resolve="mode" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QlwH8" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QlzrO" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QlymV" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QlwGZ" resolve="controls" />
            </node>
            <node concept="liA8E" id="4SLj1$QlzrP" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="2ShNRf" id="4SLj1$Ql$7c" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$Ql$jx" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                  <node concept="3K4zz7" id="4SLj1$Ql$jy" role="37wK5m">
                    <node concept="2OqwBi" id="4SLj1$Ql$qg" role="3K4Cdx">
                      <node concept="37vLTw" id="4SLj1$Ql$kG" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$Pan1_" resolve="r" />
                      </node>
                      <node concept="liA8E" id="4SLj1$Ql$qh" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSESEr" resolve="statisticsArePartial" />
                      </node>
                    </node>
                    <node concept="Xl_RD" id="4SLj1$Ql$j$" role="3K4E3e">
                      <property role="Xl_RC" value="Conteos parciales" />
                    </node>
                    <node concept="Xl_RD" id="4SLj1$Ql$j_" role="3K4GZi">
                      <property role="Xl_RC" value="Análisis completo" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QlwHf" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Qlzsl" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Qlyn4" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QlwG3" resolve="panel" />
            </node>
            <node concept="liA8E" id="4SLj1$Qlzsm" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$Qlzsn" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QlwGZ" resolve="controls" />
              </node>
              <node concept="10M0yZ" id="4SLj1$Ql$jC" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QlwHk" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QlwHj" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="table" />
            <node concept="3uibUv" id="4SLj1$QlwHl" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JTable" resolve="JTable" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QlwHm" role="33vP2m">
              <node concept="YeOm9" id="4SLj1$QlwHn" role="2ShVmc">
                <node concept="1Y3b0j" id="4SLj1$QlwHo" role="YeSDq">
                  <ref role="1Y3XeK" to="dxuu:~JTable" resolve="JTable" />
                  <ref role="37wK5l" to="dxuu:~JTable.&lt;init&gt;(javax.swing.table.TableModel)" resolve="JTable" />
                  <node concept="3clFb_" id="4SLj1$QlwHp" role="jymVt">
                    <property role="TrG5h" value="getToolTipText" />
                    <node concept="2AHcQZ" id="4SLj1$QlwHq" role="2AJF6D">
                      <ref role="2AI5Lk" to="wyt6:~Override" resolve="Override" />
                    </node>
                    <node concept="37vLTG" id="4SLj1$QlwHr" role="3clF46">
                      <property role="TrG5h" value="e" />
                      <node concept="3uibUv" id="4SLj1$QlwHs" role="1tU5fm">
                        <ref role="3uigEE" to="hyam:~MouseEvent" resolve="MouseEvent" />
                      </node>
                    </node>
                    <node concept="3clFbS" id="4SLj1$QlwHt" role="3clF47">
                      <node concept="3cpWs8" id="4SLj1$QlwHv" role="3cqZAp">
                        <node concept="3cpWsn" id="4SLj1$QlwHu" role="3cpWs9">
                          <property role="TrG5h" value="row" />
                          <node concept="10Oyi0" id="4SLj1$QlwHw" role="1tU5fm" />
                          <node concept="1rXfSq" id="4SLj1$QlwHx" role="33vP2m">
                            <ref role="37wK5l" to="dxuu:~JTable.rowAtPoint(java.awt.Point)" resolve="rowAtPoint" />
                            <node concept="2OqwBi" id="4SLj1$Qlzsx" role="37wK5m">
                              <node concept="37vLTw" id="4SLj1$Qlync" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$QlwHr" resolve="e" />
                              </node>
                              <node concept="liA8E" id="4SLj1$Qlzsy" role="2OqNvi">
                                <ref role="37wK5l" to="hyam:~MouseEvent.getPoint()" resolve="getPoint" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3cpWs8" id="4SLj1$QlwH$" role="3cqZAp">
                        <node concept="3cpWsn" id="4SLj1$QlwHz" role="3cpWs9">
                          <property role="TrG5h" value="column" />
                          <node concept="10Oyi0" id="4SLj1$QlwH_" role="1tU5fm" />
                          <node concept="1rXfSq" id="4SLj1$QlwHA" role="33vP2m">
                            <ref role="37wK5l" to="dxuu:~JTable.columnAtPoint(java.awt.Point)" resolve="columnAtPoint" />
                            <node concept="2OqwBi" id="4SLj1$QlzsF" role="37wK5m">
                              <node concept="37vLTw" id="4SLj1$Qlyni" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$QlwHr" resolve="e" />
                              </node>
                              <node concept="liA8E" id="4SLj1$QlzsG" role="2OqNvi">
                                <ref role="37wK5l" to="hyam:~MouseEvent.getPoint()" resolve="getPoint" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3clFbJ" id="4SLj1$QlwHC" role="3cqZAp">
                        <node concept="22lmx$" id="4SLj1$QlwHD" role="3clFbw">
                          <node concept="3eOVzh" id="4SLj1$QlwHE" role="3uHU7B">
                            <node concept="37vLTw" id="4SLj1$QlwHF" role="3uHU7B">
                              <ref role="3cqZAo" node="4SLj1$QlwHu" resolve="row" />
                            </node>
                            <node concept="3cmrfG" id="4SLj1$QlwHG" role="3uHU7w">
                              <property role="3cmrfH" value="0" />
                            </node>
                          </node>
                          <node concept="3eOVzh" id="4SLj1$QlwHH" role="3uHU7w">
                            <node concept="37vLTw" id="4SLj1$QlwHI" role="3uHU7B">
                              <ref role="3cqZAo" node="4SLj1$QlwHz" resolve="column" />
                            </node>
                            <node concept="3cmrfG" id="4SLj1$QlwHJ" role="3uHU7w">
                              <property role="3cmrfH" value="0" />
                            </node>
                          </node>
                        </node>
                        <node concept="3clFbS" id="4SLj1$QlwHM" role="3clFbx">
                          <node concept="3cpWs6" id="4SLj1$QlwHK" role="3cqZAp">
                            <node concept="10Nm6u" id="4SLj1$QlwHL" role="3cqZAk" />
                          </node>
                        </node>
                      </node>
                      <node concept="3cpWs8" id="4SLj1$QlwHO" role="3cqZAp">
                        <node concept="3cpWsn" id="4SLj1$QlwHN" role="3cpWs9">
                          <property role="TrG5h" value="first" />
                          <node concept="3uibUv" id="4SLj1$QlwHP" role="1tU5fm">
                            <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
                          </node>
                          <node concept="2OqwBi" id="4SLj1$Qlzv3" role="33vP2m">
                            <node concept="37vLTw" id="4SLj1$Qlyno" role="2Oq$k0">
                              <ref role="3cqZAo" node="4SLj1$QlwGh" resolve="rules" />
                            </node>
                            <node concept="liA8E" id="4SLj1$Qlzv4" role="2OqNvi">
                              <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                              <node concept="1rXfSq" id="4SLj1$Qlzv5" role="37wK5m">
                                <ref role="37wK5l" to="dxuu:~JTable.convertRowIndexToModel(int)" resolve="convertRowIndexToModel" />
                                <node concept="37vLTw" id="4SLj1$Qlzv6" role="37wK5m">
                                  <ref role="3cqZAo" node="4SLj1$QlwHu" resolve="row" />
                                </node>
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3cpWs8" id="4SLj1$QlwHU" role="3cqZAp">
                        <node concept="3cpWsn" id="4SLj1$QlwHT" role="3cpWs9">
                          <property role="TrG5h" value="c" />
                          <node concept="10Oyi0" id="4SLj1$QlwHV" role="1tU5fm" />
                          <node concept="1rXfSq" id="4SLj1$QlwHW" role="33vP2m">
                            <ref role="37wK5l" to="dxuu:~JTable.convertColumnIndexToModel(int)" resolve="convertColumnIndexToModel" />
                            <node concept="37vLTw" id="4SLj1$QlwHX" role="37wK5m">
                              <ref role="3cqZAo" node="4SLj1$QlwHz" resolve="column" />
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3clFbJ" id="4SLj1$QlwHY" role="3cqZAp">
                        <node concept="3clFbC" id="4SLj1$QlwHZ" role="3clFbw">
                          <node concept="37vLTw" id="4SLj1$QlwI0" role="3uHU7B">
                            <ref role="3cqZAo" node="4SLj1$QlwHT" resolve="c" />
                          </node>
                          <node concept="3cmrfG" id="4SLj1$QlwI1" role="3uHU7w">
                            <property role="3cmrfH" value="0" />
                          </node>
                        </node>
                        <node concept="3clFbS" id="4SLj1$QlwI4" role="3clFbx">
                          <node concept="3cpWs6" id="4SLj1$QlwI2" role="3cqZAp">
                            <node concept="2OqwBi" id="4SLj1$Qlzvh" role="3cqZAk">
                              <node concept="37vLTw" id="4SLj1$Qlynw" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$QlwHN" resolve="first" />
                              </node>
                              <node concept="liA8E" id="4SLj1$Qlzvi" role="2OqNvi">
                                <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3cpWs8" id="4SLj1$QlwI6" role="3cqZAp">
                        <node concept="3cpWsn" id="4SLj1$QlwI5" role="3cpWs9">
                          <property role="TrG5h" value="second" />
                          <node concept="3uibUv" id="4SLj1$QlwI7" role="1tU5fm">
                            <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
                          </node>
                          <node concept="2OqwBi" id="4SLj1$QlzxD" role="33vP2m">
                            <node concept="37vLTw" id="4SLj1$QlynA" role="2Oq$k0">
                              <ref role="3cqZAo" node="4SLj1$QlwGh" resolve="rules" />
                            </node>
                            <node concept="liA8E" id="4SLj1$QlzxE" role="2OqNvi">
                              <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                              <node concept="3cpWsd" id="4SLj1$QlzxF" role="37wK5m">
                                <node concept="37vLTw" id="4SLj1$QlzxG" role="3uHU7B">
                                  <ref role="3cqZAo" node="4SLj1$QlwHT" resolve="c" />
                                </node>
                                <node concept="3cmrfG" id="4SLj1$QlzxH" role="3uHU7w">
                                  <property role="3cmrfH" value="1" />
                                </node>
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3cpWs6" id="4SLj1$QlwIc" role="3cqZAp">
                        <node concept="3cpWs3" id="4SLj1$QlwId" role="3cqZAk">
                          <node concept="3cpWs3" id="4SLj1$QlwIe" role="3uHU7B">
                            <node concept="3cpWs3" id="4SLj1$QlwIf" role="3uHU7B">
                              <node concept="3cpWs3" id="4SLj1$QlwIg" role="3uHU7B">
                                <node concept="3cpWs3" id="4SLj1$QlwIh" role="3uHU7B">
                                  <node concept="3cpWs3" id="4SLj1$QlwIi" role="3uHU7B">
                                    <node concept="3cpWs3" id="4SLj1$QlwIj" role="3uHU7B">
                                      <node concept="3cpWs3" id="4SLj1$QlwIk" role="3uHU7B">
                                        <node concept="2OqwBi" id="4SLj1$QlzxS" role="3uHU7B">
                                          <node concept="37vLTw" id="4SLj1$QlynJ" role="2Oq$k0">
                                            <ref role="3cqZAo" node="4SLj1$QlwHN" resolve="first" />
                                          </node>
                                          <node concept="liA8E" id="4SLj1$QlzxT" role="2OqNvi">
                                            <ref role="37wK5l" to="qdam:GujVCSpTrI" resolve="name" />
                                          </node>
                                        </node>
                                        <node concept="Xl_RD" id="4SLj1$QlwIm" role="3uHU7w">
                                          <property role="Xl_RC" value=" [" />
                                        </node>
                                      </node>
                                      <node concept="2OqwBi" id="4SLj1$Qlzy4" role="3uHU7w">
                                        <node concept="37vLTw" id="4SLj1$QlynP" role="2Oq$k0">
                                          <ref role="3cqZAo" node="4SLj1$QlwHN" resolve="first" />
                                        </node>
                                        <node concept="liA8E" id="4SLj1$Qlzy5" role="2OqNvi">
                                          <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                                        </node>
                                      </node>
                                    </node>
                                    <node concept="Xl_RD" id="4SLj1$QlwIo" role="3uHU7w">
                                      <property role="Xl_RC" value="] / " />
                                    </node>
                                  </node>
                                  <node concept="2OqwBi" id="4SLj1$Qlzyg" role="3uHU7w">
                                    <node concept="37vLTw" id="4SLj1$QlynV" role="2Oq$k0">
                                      <ref role="3cqZAo" node="4SLj1$QlwI5" resolve="second" />
                                    </node>
                                    <node concept="liA8E" id="4SLj1$Qlzyh" role="2OqNvi">
                                      <ref role="37wK5l" to="qdam:GujVCSpTrI" resolve="name" />
                                    </node>
                                  </node>
                                </node>
                                <node concept="Xl_RD" id="4SLj1$QlwIq" role="3uHU7w">
                                  <property role="Xl_RC" value=" [" />
                                </node>
                              </node>
                              <node concept="2OqwBi" id="4SLj1$Qlzys" role="3uHU7w">
                                <node concept="37vLTw" id="4SLj1$Qlyo1" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$QlwI5" resolve="second" />
                                </node>
                                <node concept="liA8E" id="4SLj1$Qlzyt" role="2OqNvi">
                                  <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                                </node>
                              </node>
                            </node>
                            <node concept="Xl_RD" id="4SLj1$QlwIs" role="3uHU7w">
                              <property role="Xl_RC" value="]: " />
                            </node>
                          </node>
                          <node concept="1rXfSq" id="4SLj1$QlwIt" role="3uHU7w">
                            <ref role="37wK5l" to="dxuu:~JTable.getValueAt(int,int)" resolve="getValueAt" />
                            <node concept="37vLTw" id="4SLj1$QlwIu" role="37wK5m">
                              <ref role="3cqZAo" node="4SLj1$QlwHu" resolve="row" />
                            </node>
                            <node concept="37vLTw" id="4SLj1$QlwIv" role="37wK5m">
                              <ref role="3cqZAo" node="4SLj1$QlwHz" resolve="column" />
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="3Tm1VV" id="4SLj1$QlwIw" role="1B3o_S" />
                    <node concept="3uibUv" id="4SLj1$QlwIx" role="3clF45">
                      <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                    </node>
                  </node>
                  <node concept="1rXfSq" id="4SLj1$QlwIy" role="37wK5m">
                    <ref role="37wK5l" node="4SLj1$PvBrS" resolve="overlapModel" />
                    <node concept="37vLTw" id="4SLj1$QlwIz" role="37wK5m">
                      <ref role="3cqZAo" node="4SLj1$Pan1_" resolve="r" />
                    </node>
                    <node concept="3clFbT" id="4SLj1$QlwI$" role="37wK5m" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QlwI_" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QlzyD" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Qlyo5" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QlwHj" resolve="table" />
            </node>
            <node concept="liA8E" id="4SLj1$QlzyE" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTable.setAutoResizeMode(int)" resolve="setAutoResizeMode" />
              <node concept="10M0yZ" id="4SLj1$Ql$jF" role="37wK5m">
                <ref role="1PxDUh" to="dxuu:~JTable" resolve="JTable" />
                <ref role="3cqZAo" to="dxuu:~JTable.AUTO_RESIZE_OFF" resolve="AUTO_RESIZE_OFF" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QlwIC" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QlzyR" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Qlyoa" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QlwHj" resolve="table" />
            </node>
            <node concept="liA8E" id="4SLj1$QlzyS" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTable.setRowHeight(int)" resolve="setRowHeight" />
              <node concept="2YIFZM" id="4SLj1$Ql$jI" role="37wK5m">
                <ref role="1Pybhc" to="wyt6:~Math" resolve="Math" />
                <ref role="37wK5l" to="wyt6:~Math.max(int,int)" resolve="max" />
                <node concept="3cmrfG" id="4SLj1$Ql$jJ" role="37wK5m">
                  <property role="3cmrfH" value="40" />
                </node>
                <node concept="2OqwBi" id="4SLj1$Ql$qt" role="37wK5m">
                  <node concept="37vLTw" id="4SLj1$Ql$kK" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QlwHj" resolve="table" />
                  </node>
                  <node concept="liA8E" id="4SLj1$Ql$qu" role="2OqNvi">
                    <ref role="37wK5l" to="dxuu:~JTable.getRowHeight()" resolve="getRowHeight" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QlwIH" role="3cqZAp">
          <node concept="1rXfSq" id="4SLj1$QlwII" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$PSMc9" resolve="configureMatrix" />
            <node concept="37vLTw" id="4SLj1$QlwIJ" role="37wK5m">
              <ref role="3cqZAo" node="4SLj1$QlwHj" resolve="table" />
            </node>
            <node concept="3clFbT" id="4SLj1$QlwIK" role="37wK5m" />
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QlwIM" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QlwIL" role="3cpWs9">
            <property role="TrG5h" value="scroll" />
            <node concept="3uibUv" id="4SLj1$QlwIN" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JScrollPane" resolve="JScrollPane" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Qlyof" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$Qlz0w" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
                <node concept="37vLTw" id="4SLj1$Qlz0x" role="37wK5m">
                  <ref role="3cqZAo" node="4SLj1$QlwHj" resolve="table" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QlwIQ" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Qlzzg" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Qlz0$" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QlwIL" resolve="scroll" />
            </node>
            <node concept="liA8E" id="4SLj1$Qlzzh" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setPreferredSize(java.awt.Dimension)" resolve="setPreferredSize" />
              <node concept="2ShNRf" id="4SLj1$Ql$jL" role="37wK5m">
                <node concept="1pGfFk" id="4SLj1$Ql$k4" role="2ShVmc">
                  <ref role="37wK5l" to="z60i:~Dimension.&lt;init&gt;(int,int)" resolve="Dimension" />
                  <node concept="2YIFZM" id="4SLj1$Ql$kO" role="37wK5m">
                    <ref role="1Pybhc" to="wyt6:~Math" resolve="Math" />
                    <ref role="37wK5l" to="wyt6:~Math.min(int,int)" resolve="min" />
                    <node concept="3cmrfG" id="4SLj1$Ql$kP" role="37wK5m">
                      <property role="3cmrfH" value="760" />
                    </node>
                    <node concept="3cpWs3" id="4SLj1$Ql$kQ" role="37wK5m">
                      <node concept="3cmrfG" id="4SLj1$Ql$kR" role="3uHU7B">
                        <property role="3cmrfH" value="100" />
                      </node>
                      <node concept="17qRlL" id="4SLj1$Ql$kS" role="3uHU7w">
                        <node concept="2OqwBi" id="4SLj1$Ql$sT" role="3uHU7B">
                          <node concept="37vLTw" id="4SLj1$Ql$qx" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$QlwGh" resolve="rules" />
                          </node>
                          <node concept="liA8E" id="4SLj1$Ql$sU" role="2OqNvi">
                            <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                          </node>
                        </node>
                        <node concept="3cmrfG" id="4SLj1$Ql$kU" role="3uHU7w">
                          <property role="3cmrfH" value="96" />
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="2YIFZM" id="4SLj1$Ql$kX" role="37wK5m">
                    <ref role="1Pybhc" to="wyt6:~Math" resolve="Math" />
                    <ref role="37wK5l" to="wyt6:~Math.min(int,int)" resolve="min" />
                    <node concept="3cmrfG" id="4SLj1$Ql$kY" role="37wK5m">
                      <property role="3cmrfH" value="440" />
                    </node>
                    <node concept="3cpWs3" id="4SLj1$Ql$kZ" role="37wK5m">
                      <node concept="3cmrfG" id="4SLj1$Ql$l0" role="3uHU7B">
                        <property role="3cmrfH" value="55" />
                      </node>
                      <node concept="17qRlL" id="4SLj1$Ql$l1" role="3uHU7w">
                        <node concept="2OqwBi" id="4SLj1$Ql$vd" role="3uHU7B">
                          <node concept="37vLTw" id="4SLj1$Ql$q_" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$QlwGh" resolve="rules" />
                          </node>
                          <node concept="liA8E" id="4SLj1$Ql$ve" role="2OqNvi">
                            <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                          </node>
                        </node>
                        <node concept="3cmrfG" id="4SLj1$Ql$l3" role="3uHU7w">
                          <property role="3cmrfH" value="40" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QlwJ8" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QlwJ7" role="3cpWs9">
            <property role="TrG5h" value="aligned" />
            <node concept="3uibUv" id="4SLj1$QlwJ9" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Qlz0P" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$Qlz1f" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$Qlzzx" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$Qlzz$" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;()" resolve="BorderLayout" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QlwJc" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QlzzZ" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Qlz1j" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QlwJ7" resolve="aligned" />
            </node>
            <node concept="liA8E" id="4SLj1$Qlz$0" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$Qlz$1" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QlwIL" resolve="scroll" />
              </node>
              <node concept="10M0yZ" id="4SLj1$Ql$kl" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QlwJg" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$Qlz$t" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Qlz1p" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QlwG3" resolve="panel" />
            </node>
            <node concept="liA8E" id="4SLj1$Qlz$u" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$Qlz$v" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QlwJ7" resolve="aligned" />
              </node>
              <node concept="10M0yZ" id="4SLj1$Ql$ko" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QlwJk" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QlzDi" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$Qlz1v" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QlwGO" resolve="mode" />
            </node>
            <node concept="liA8E" id="4SLj1$QlzDj" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComboBox.addActionListener(java.awt.event.ActionListener)" resolve="addActionListener" />
              <node concept="1bVj0M" id="4SLj1$QlzDk" role="37wK5m">
                <node concept="37vLTG" id="4SLj1$QlzDl" role="1bW2Oz">
                  <property role="TrG5h" value="e" />
                  <node concept="3VYd8j" id="4SLj1$QlzDm" role="1tU5fm" />
                </node>
                <node concept="3clFbS" id="4SLj1$QlzDn" role="1bW5cS">
                  <node concept="9aQIb" id="4SLj1$QlzDo" role="3cqZAp">
                    <node concept="3clFbS" id="4SLj1$QlzDp" role="9aQI4">
                      <node concept="3cpWs8" id="4SLj1$QlzDq" role="3cqZAp">
                        <node concept="3cpWsn" id="4SLj1$QlzDr" role="3cpWs9">
                          <property role="TrG5h" value="conflicts" />
                          <node concept="10P_77" id="4SLj1$QlzDs" role="1tU5fm" />
                          <node concept="3clFbC" id="4SLj1$QlzDt" role="33vP2m">
                            <node concept="2OqwBi" id="4SLj1$Ql$pP" role="3uHU7B">
                              <node concept="37vLTw" id="4SLj1$Ql$kr" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$QlwGO" resolve="mode" />
                              </node>
                              <node concept="liA8E" id="4SLj1$Ql$pQ" role="2OqNvi">
                                <ref role="37wK5l" to="dxuu:~JComboBox.getSelectedIndex()" resolve="getSelectedIndex" />
                              </node>
                            </node>
                            <node concept="3cmrfG" id="4SLj1$QlzDv" role="3uHU7w">
                              <property role="3cmrfH" value="1" />
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3clFbF" id="4SLj1$QlzDw" role="3cqZAp">
                        <node concept="2OqwBi" id="4SLj1$Ql$q2" role="3clFbG">
                          <node concept="37vLTw" id="4SLj1$Ql$kv" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$QlwHj" resolve="table" />
                          </node>
                          <node concept="liA8E" id="4SLj1$Ql$q3" role="2OqNvi">
                            <ref role="37wK5l" to="dxuu:~JTable.setModel(javax.swing.table.TableModel)" resolve="setModel" />
                            <node concept="1rXfSq" id="4SLj1$Ql$q4" role="37wK5m">
                              <ref role="37wK5l" node="4SLj1$PvBrS" resolve="overlapModel" />
                              <node concept="37vLTw" id="4SLj1$Ql$q5" role="37wK5m">
                                <ref role="3cqZAo" node="4SLj1$Pan1_" resolve="r" />
                              </node>
                              <node concept="37vLTw" id="4SLj1$Ql$q6" role="37wK5m">
                                <ref role="3cqZAo" node="4SLj1$QlzDr" resolve="conflicts" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3clFbF" id="4SLj1$QlzD_" role="3cqZAp">
                        <node concept="1rXfSq" id="4SLj1$QlzDA" role="3clFbG">
                          <ref role="37wK5l" node="4SLj1$PSMc9" resolve="configureMatrix" />
                          <node concept="37vLTw" id="4SLj1$QlzDB" role="37wK5m">
                            <ref role="3cqZAo" node="4SLj1$QlwHj" resolve="table" />
                          </node>
                          <node concept="37vLTw" id="4SLj1$QlzDC" role="37wK5m">
                            <ref role="3cqZAo" node="4SLj1$QlzDr" resolve="conflicts" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$QlwJF" role="3cqZAp">
          <node concept="2ShNRf" id="4SLj1$Qlz1Q" role="3cqZAk">
            <node concept="1pGfFk" id="4SLj1$Qlzm3" role="2ShVmc">
              <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
              <node concept="37vLTw" id="4SLj1$Qlzm4" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QlwG3" resolve="panel" />
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$Pan3j" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$Pan3k" role="3clF45">
        <ref role="3uigEE" to="dxuu:~JScrollPane" resolve="JScrollPane" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$PmYCf" role="jymVt">
      <property role="TrG5h" value="rebuildSimulation" />
      <node concept="37vLTG" id="4SLj1$PmYCg" role="3clF46">
        <property role="TrG5h" value="snapshot" />
        <property role="3TUv4t" value="true" />
        <node concept="3uibUv" id="4SLj1$PmYCh" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$QmOz2" role="3clF47">
        <node concept="3clFbF" id="4SLj1$QmOn2" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmRFb" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmOCr" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfrc" resolve="simulationPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$QmRFc" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.removeAll()" resolve="removeAll" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QmOn5" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QmOn4" role="3cpWs9">
            <property role="TrG5h" value="content" />
            <node concept="3uibUv" id="4SLj1$QmOn6" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QmOCt" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QmOCR" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$QmRFd" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$QmRFp" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                    <node concept="3cmrfG" id="4SLj1$QmRFq" role="37wK5m">
                      <property role="3cmrfH" value="10" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$QmRFr" role="37wK5m">
                      <property role="3cmrfH" value="10" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOnb" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmRFJ" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmOCX" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QmOn4" resolve="content" />
            </node>
            <node concept="liA8E" id="4SLj1$QmRFK" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="4SLj1$QmSbQ" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createEmptyBorder(int,int,int,int)" resolve="createEmptyBorder" />
                <node concept="3cmrfG" id="4SLj1$QmSbR" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
                <node concept="3cmrfG" id="4SLj1$QmSbS" role="37wK5m">
                  <property role="3cmrfH" value="14" />
                </node>
                <node concept="3cmrfG" id="4SLj1$QmSbT" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
                <node concept="3cmrfG" id="4SLj1$QmSbU" role="37wK5m">
                  <property role="3cmrfH" value="14" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QmOnj" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QmOni" role="3cpWs9">
            <property role="TrG5h" value="form" />
            <node concept="3uibUv" id="4SLj1$QmOnk" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QmOD4" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QmODu" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$QmRFQ" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$QmRFT" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~GridBagLayout.&lt;init&gt;()" resolve="GridBagLayout" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QmOno" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QmOnn" role="3cpWs9">
            <property role="TrG5h" value="c" />
            <node concept="3uibUv" id="4SLj1$QmOnp" role="1tU5fm">
              <ref role="3uigEE" to="z60i:~GridBagConstraints" resolve="GridBagConstraints" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QmODw" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QmODz" role="2ShVmc">
                <ref role="37wK5l" to="z60i:~GridBagConstraints.&lt;init&gt;()" resolve="GridBagConstraints" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOnr" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$QmOns" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$QmODB" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$QmODA" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$QmODC" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.insets" resolve="insets" />
              </node>
            </node>
            <node concept="2ShNRf" id="4SLj1$QmODD" role="37vLTx">
              <node concept="1pGfFk" id="4SLj1$QmODP" role="2ShVmc">
                <ref role="37wK5l" to="z60i:~Insets.&lt;init&gt;(int,int,int,int)" resolve="Insets" />
                <node concept="3cmrfG" id="4SLj1$QmODQ" role="37wK5m">
                  <property role="3cmrfH" value="5" />
                </node>
                <node concept="3cmrfG" id="4SLj1$QmODR" role="37wK5m">
                  <property role="3cmrfH" value="6" />
                </node>
                <node concept="3cmrfG" id="4SLj1$QmODS" role="37wK5m">
                  <property role="3cmrfH" value="5" />
                </node>
                <node concept="3cmrfG" id="4SLj1$QmODT" role="37wK5m">
                  <property role="3cmrfH" value="6" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOnz" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$QmOn$" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$QmODX" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$QmODW" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
              </node>
              <node concept="2OwXpG" id="4SLj1$QmODY" role="2OqNvi">
                <ref role="2Oxat5" to="z60i:~GridBagConstraints.anchor" resolve="anchor" />
              </node>
            </node>
            <node concept="10M0yZ" id="4SLj1$QmOE1" role="37vLTx">
              <ref role="1PxDUh" to="z60i:~GridBagConstraints" resolve="GridBagConstraints" />
              <ref role="3cqZAo" to="z60i:~GridBagConstraints.WEST" resolve="WEST" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QmOnC" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QmOnB" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="inputs" />
            <node concept="3uibUv" id="4SLj1$QmOnD" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~Map" resolve="Map" />
              <node concept="3uibUv" id="4SLj1$QmOnE" role="11_B2D">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
              <node concept="3uibUv" id="4SLj1$QmOnF" role="11_B2D">
                <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
              </node>
            </node>
            <node concept="2ShNRf" id="4SLj1$QmOE2" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QmOE6" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~LinkedHashMap.&lt;init&gt;()" resolve="LinkedHashMap" />
                <node concept="3uibUv" id="4SLj1$QmOE7" role="1pMfVU">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
                <node concept="3uibUv" id="4SLj1$QmOE8" role="1pMfVU">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QmOnK" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QmOnJ" role="3cpWs9">
            <property role="TrG5h" value="row" />
            <node concept="10Oyi0" id="4SLj1$QmOnL" role="1tU5fm" />
            <node concept="3cmrfG" id="4SLj1$QmOnM" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="4SLj1$QmOnN" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmRG3" role="1DdaDG">
            <node concept="37vLTw" id="4SLj1$QmOEb" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PmYCg" resolve="snapshot" />
            </node>
            <node concept="liA8E" id="4SLj1$QmRG4" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSpVqD" resolve="attributes" />
            </node>
          </node>
          <node concept="3cpWsn" id="4SLj1$QmOs9" role="1Duv9x">
            <property role="TrG5h" value="a" />
            <node concept="3uibUv" id="4SLj1$QmOsb" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSoZQo" resolve="AttributeDeclaration" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$QmOnP" role="2LFqv$">
            <node concept="3cpWs8" id="4SLj1$QmOnR" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$QmOnQ" role="3cpWs9">
                <property role="TrG5h" value="type" />
                <node concept="3uibUv" id="4SLj1$QmOnS" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="4SLj1$QmOnU" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$QmOnT" role="3cpWs9">
                <property role="TrG5h" value="domainText" />
                <node concept="3uibUv" id="4SLj1$QmOnV" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="4SLj1$QmOnX" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$QmOnW" role="3cpWs9">
                <property role="TrG5h" value="input" />
                <node concept="3uibUv" id="4SLj1$QmOnY" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="4SLj1$QmOnZ" role="3cqZAp">
              <node concept="2ZW3vV" id="4SLj1$QmOo2" role="3clFbw">
                <node concept="2OqwBi" id="4SLj1$QmRGe" role="2ZW6bz">
                  <node concept="37vLTw" id="4SLj1$QmOEf" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QmOs9" resolve="a" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QmRGf" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSoZRG" resolve="domain" />
                  </node>
                </node>
                <node concept="3uibUv" id="4SLj1$QmOo1" role="2ZW6by">
                  <ref role="3uigEE" to="qdam:GujVCSoXuZ" resolve="ClosedIntegerDomain" />
                </node>
              </node>
              <node concept="3clFbJ" id="4SLj1$QmOoD" role="9aQIa">
                <node concept="2ZW3vV" id="4SLj1$QmOoG" role="3clFbw">
                  <node concept="2OqwBi" id="4SLj1$QmRGp" role="2ZW6bz">
                    <node concept="37vLTw" id="4SLj1$QmOEj" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$QmOs9" resolve="a" />
                    </node>
                    <node concept="liA8E" id="4SLj1$QmRGq" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSoZRG" resolve="domain" />
                    </node>
                  </node>
                  <node concept="3uibUv" id="4SLj1$QmOoF" role="2ZW6by">
                    <ref role="3uigEE" to="qdam:GujVCSoYXj" resolve="BooleanDomain" />
                  </node>
                </node>
                <node concept="3clFbJ" id="4SLj1$QmOp1" role="9aQIa">
                  <node concept="2ZW3vV" id="4SLj1$QmOp4" role="3clFbw">
                    <node concept="2OqwBi" id="4SLj1$QmRG$" role="2ZW6bz">
                      <node concept="37vLTw" id="4SLj1$QmOEn" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$QmOs9" resolve="a" />
                      </node>
                      <node concept="liA8E" id="4SLj1$QmRG_" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSoZRG" resolve="domain" />
                      </node>
                    </node>
                    <node concept="3uibUv" id="4SLj1$QmOp3" role="2ZW6by">
                      <ref role="3uigEE" to="qdam:GujVCSoZOF" resolve="EnumDomain" />
                    </node>
                  </node>
                  <node concept="9aQIb" id="4SLj1$QmOqc" role="9aQIa">
                    <node concept="3clFbS" id="4SLj1$QmOqd" role="9aQI4">
                      <node concept="3clFbF" id="4SLj1$QmOqe" role="3cqZAp">
                        <node concept="37vLTI" id="4SLj1$QmOqf" role="3clFbG">
                          <node concept="37vLTw" id="4SLj1$QmOqg" role="37vLTJ">
                            <ref role="3cqZAo" node="4SLj1$QmOnQ" resolve="type" />
                          </node>
                          <node concept="Xl_RD" id="4SLj1$QmOqh" role="37vLTx">
                            <property role="Xl_RC" value="No compatible" />
                          </node>
                        </node>
                      </node>
                      <node concept="3clFbF" id="4SLj1$QmOqi" role="3cqZAp">
                        <node concept="37vLTI" id="4SLj1$QmOqj" role="3clFbG">
                          <node concept="37vLTw" id="4SLj1$QmOqk" role="37vLTJ">
                            <ref role="3cqZAo" node="4SLj1$QmOnT" resolve="domainText" />
                          </node>
                          <node concept="Xl_RD" id="4SLj1$QmOql" role="37vLTx">
                            <property role="Xl_RC" value="" />
                          </node>
                        </node>
                      </node>
                      <node concept="3clFbF" id="4SLj1$QmOqm" role="3cqZAp">
                        <node concept="37vLTI" id="4SLj1$QmOqn" role="3clFbG">
                          <node concept="37vLTw" id="4SLj1$QmOqo" role="37vLTJ">
                            <ref role="3cqZAo" node="4SLj1$QmOnW" resolve="input" />
                          </node>
                          <node concept="2ShNRf" id="4SLj1$QmOEp" role="37vLTx">
                            <node concept="1pGfFk" id="4SLj1$QmOQu" role="2ShVmc">
                              <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                              <node concept="Xl_RD" id="4SLj1$QmOQv" role="37wK5m">
                                <property role="Xl_RC" value="Dominio no compatible" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbS" id="4SLj1$QmOp6" role="3clFbx">
                    <node concept="3clFbF" id="4SLj1$QmOp7" role="3cqZAp">
                      <node concept="37vLTI" id="4SLj1$QmOp8" role="3clFbG">
                        <node concept="37vLTw" id="4SLj1$QmOp9" role="37vLTJ">
                          <ref role="3cqZAo" node="4SLj1$QmOnQ" resolve="type" />
                        </node>
                        <node concept="Xl_RD" id="4SLj1$QmOpa" role="37vLTx">
                          <property role="Xl_RC" value="Enumeración" />
                        </node>
                      </node>
                    </node>
                    <node concept="3cpWs8" id="4SLj1$QmOpc" role="3cqZAp">
                      <node concept="3cpWsn" id="4SLj1$QmOpb" role="3cpWs9">
                        <property role="TrG5h" value="values" />
                        <node concept="3uibUv" id="4SLj1$QmOpd" role="1tU5fm">
                          <ref role="3uigEE" to="33ny:~List" resolve="List" />
                          <node concept="3uibUv" id="4SLj1$QmOpe" role="11_B2D">
                            <ref role="3uigEE" to="qdam:GujVCSoZNF" resolve="EnumValueSpec" />
                          </node>
                        </node>
                        <node concept="2OqwBi" id="4SLj1$QmOQF" role="33vP2m">
                          <node concept="1eOMI4" id="4SLj1$QmOpj" role="2Oq$k0">
                            <node concept="10QFUN" id="4SLj1$QmOpg" role="1eOMHV">
                              <node concept="2OqwBi" id="4SLj1$QmSc4" role="10QFUP">
                                <node concept="37vLTw" id="4SLj1$QmRGC" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$QmOs9" resolve="a" />
                                </node>
                                <node concept="liA8E" id="4SLj1$QmSc5" role="2OqNvi">
                                  <ref role="37wK5l" to="qdam:GujVCSoZRG" resolve="domain" />
                                </node>
                              </node>
                              <node concept="3uibUv" id="4SLj1$QmOpi" role="10QFUM">
                                <ref role="3uigEE" to="qdam:GujVCSoZOF" resolve="EnumDomain" />
                              </node>
                            </node>
                          </node>
                          <node concept="liA8E" id="4SLj1$QmOQG" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSoZQa" resolve="values" />
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="3cpWs8" id="4SLj1$QmOpl" role="3cqZAp">
                      <node concept="3cpWsn" id="4SLj1$QmOpk" role="3cpWs9">
                        <property role="TrG5h" value="labels" />
                        <node concept="10Q1$e" id="4SLj1$QmOpn" role="1tU5fm">
                          <node concept="3uibUv" id="4SLj1$QmOpm" role="10Q1$1">
                            <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                          </node>
                        </node>
                        <node concept="2ShNRf" id="4SLj1$QmOps" role="33vP2m">
                          <node concept="3$_iS1" id="4SLj1$QmOpq" role="2ShVmc">
                            <node concept="3$GHV9" id="4SLj1$QmOpr" role="3$GQph">
                              <node concept="2OqwBi" id="4SLj1$QmRIW" role="3$I4v7">
                                <node concept="37vLTw" id="4SLj1$QmOQJ" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$QmOpb" resolve="values" />
                                </node>
                                <node concept="liA8E" id="4SLj1$QmRIX" role="2OqNvi">
                                  <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                                </node>
                              </node>
                            </node>
                            <node concept="3uibUv" id="4SLj1$QmOpo" role="3$_nBY">
                              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="3clFbF" id="4SLj1$QmOpt" role="3cqZAp">
                      <node concept="37vLTI" id="4SLj1$QmOpu" role="3clFbG">
                        <node concept="37vLTw" id="4SLj1$QmOpv" role="37vLTJ">
                          <ref role="3cqZAo" node="4SLj1$QmOnT" resolve="domainText" />
                        </node>
                        <node concept="Xl_RD" id="4SLj1$QmOpw" role="37vLTx">
                          <property role="Xl_RC" value="" />
                        </node>
                      </node>
                    </node>
                    <node concept="1Dw8fO" id="4SLj1$QmOpx" role="3cqZAp">
                      <node concept="3cpWsn" id="4SLj1$QmOpy" role="1Duv9x">
                        <property role="TrG5h" value="i" />
                        <node concept="10Oyi0" id="4SLj1$QmOp$" role="1tU5fm" />
                        <node concept="3cmrfG" id="4SLj1$QmOp_" role="33vP2m">
                          <property role="3cmrfH" value="0" />
                        </node>
                      </node>
                      <node concept="3eOVzh" id="4SLj1$QmOpA" role="1Dwp0S">
                        <node concept="37vLTw" id="4SLj1$QmOpB" role="3uHU7B">
                          <ref role="3cqZAo" node="4SLj1$QmOpy" resolve="i" />
                        </node>
                        <node concept="2OqwBi" id="4SLj1$QmRLg" role="3uHU7w">
                          <node concept="37vLTw" id="4SLj1$QmOQN" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$QmOpb" resolve="values" />
                          </node>
                          <node concept="liA8E" id="4SLj1$QmRLh" role="2OqNvi">
                            <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                          </node>
                        </node>
                      </node>
                      <node concept="3uNrnE" id="4SLj1$QmOpE" role="1Dwrff">
                        <node concept="37vLTw" id="4SLj1$QmOpF" role="2$L3a6">
                          <ref role="3cqZAo" node="4SLj1$QmOpy" resolve="i" />
                        </node>
                      </node>
                      <node concept="3clFbS" id="4SLj1$QmOpH" role="2LFqv$">
                        <node concept="3clFbF" id="4SLj1$QmOpI" role="3cqZAp">
                          <node concept="37vLTI" id="4SLj1$QmOpJ" role="3clFbG">
                            <node concept="AH0OO" id="4SLj1$QmOpK" role="37vLTJ">
                              <node concept="37vLTw" id="4SLj1$QmOpL" role="AHHXb">
                                <ref role="3cqZAo" node="4SLj1$QmOpk" resolve="labels" />
                              </node>
                              <node concept="37vLTw" id="4SLj1$QmOpM" role="AHEQo">
                                <ref role="3cqZAo" node="4SLj1$QmOpy" resolve="i" />
                              </node>
                            </node>
                            <node concept="2OqwBi" id="4SLj1$QmSd6" role="37vLTx">
                              <node concept="2OqwBi" id="4SLj1$QmRNG" role="2Oq$k0">
                                <node concept="37vLTw" id="4SLj1$QmOQZ" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$QmOpb" resolve="values" />
                                </node>
                                <node concept="liA8E" id="4SLj1$QmRNH" role="2OqNvi">
                                  <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                                  <node concept="37vLTw" id="4SLj1$QmRNI" role="37wK5m">
                                    <ref role="3cqZAo" node="4SLj1$QmOpy" resolve="i" />
                                  </node>
                                </node>
                              </node>
                              <node concept="liA8E" id="4SLj1$QmSd7" role="2OqNvi">
                                <ref role="37wK5l" to="qdam:GujVCSoZO_" resolve="name" />
                              </node>
                            </node>
                          </node>
                        </node>
                        <node concept="3clFbJ" id="4SLj1$QmOpQ" role="3cqZAp">
                          <node concept="3eOSWO" id="4SLj1$QmOpR" role="3clFbw">
                            <node concept="37vLTw" id="4SLj1$QmOpS" role="3uHU7B">
                              <ref role="3cqZAo" node="4SLj1$QmOpy" resolve="i" />
                            </node>
                            <node concept="3cmrfG" id="4SLj1$QmOpT" role="3uHU7w">
                              <property role="3cmrfH" value="0" />
                            </node>
                          </node>
                          <node concept="3clFbS" id="4SLj1$QmOpV" role="3clFbx">
                            <node concept="3clFbF" id="4SLj1$QmOpW" role="3cqZAp">
                              <node concept="d57v9" id="4SLj1$QmOpX" role="3clFbG">
                                <node concept="37vLTw" id="4SLj1$QmOpY" role="37vLTJ">
                                  <ref role="3cqZAo" node="4SLj1$QmOnT" resolve="domainText" />
                                </node>
                                <node concept="Xl_RD" id="4SLj1$QmOpZ" role="37vLTx">
                                  <property role="Xl_RC" value=", " />
                                </node>
                              </node>
                            </node>
                          </node>
                        </node>
                        <node concept="3clFbF" id="4SLj1$QmOq0" role="3cqZAp">
                          <node concept="d57v9" id="4SLj1$QmOq1" role="3clFbG">
                            <node concept="37vLTw" id="4SLj1$QmOq2" role="37vLTJ">
                              <ref role="3cqZAo" node="4SLj1$QmOnT" resolve="domainText" />
                            </node>
                            <node concept="AH0OO" id="4SLj1$QmOq3" role="37vLTx">
                              <node concept="37vLTw" id="4SLj1$QmOq4" role="AHHXb">
                                <ref role="3cqZAo" node="4SLj1$QmOpk" resolve="labels" />
                              </node>
                              <node concept="37vLTw" id="4SLj1$QmOq5" role="AHEQo">
                                <ref role="3cqZAo" node="4SLj1$QmOpy" resolve="i" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="3clFbF" id="4SLj1$QmOq6" role="3cqZAp">
                      <node concept="37vLTI" id="4SLj1$QmOq7" role="3clFbG">
                        <node concept="37vLTw" id="4SLj1$QmOq8" role="37vLTJ">
                          <ref role="3cqZAo" node="4SLj1$QmOnW" resolve="input" />
                        </node>
                        <node concept="2ShNRf" id="4SLj1$QmOR2" role="37vLTx">
                          <node concept="1pGfFk" id="4SLj1$QmPKd" role="2ShVmc">
                            <property role="373rjd" value="true" />
                            <ref role="37wK5l" to="dxuu:~JComboBox.&lt;init&gt;(java.lang.Object[])" resolve="JComboBox" />
                            <node concept="37vLTw" id="4SLj1$QmPKe" role="37wK5m">
                              <ref role="3cqZAo" node="4SLj1$QmOpk" resolve="labels" />
                            </node>
                            <node concept="3uibUv" id="4SLj1$QmPKf" role="1pMfVU">
                              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbS" id="4SLj1$QmOoI" role="3clFbx">
                  <node concept="3clFbF" id="4SLj1$QmOoJ" role="3cqZAp">
                    <node concept="37vLTI" id="4SLj1$QmOoK" role="3clFbG">
                      <node concept="37vLTw" id="4SLj1$QmOoL" role="37vLTJ">
                        <ref role="3cqZAo" node="4SLj1$QmOnQ" resolve="type" />
                      </node>
                      <node concept="Xl_RD" id="4SLj1$QmOoM" role="37vLTx">
                        <property role="Xl_RC" value="Booleano" />
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbF" id="4SLj1$QmOoN" role="3cqZAp">
                    <node concept="37vLTI" id="4SLj1$QmOoO" role="3clFbG">
                      <node concept="37vLTw" id="4SLj1$QmOoP" role="37vLTJ">
                        <ref role="3cqZAo" node="4SLj1$QmOnT" resolve="domainText" />
                      </node>
                      <node concept="Xl_RD" id="4SLj1$QmOoQ" role="37vLTx">
                        <property role="Xl_RC" value="verdadero / falso" />
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbF" id="4SLj1$QmOoR" role="3cqZAp">
                    <node concept="37vLTI" id="4SLj1$QmOoS" role="3clFbG">
                      <node concept="37vLTw" id="4SLj1$QmOoT" role="37vLTJ">
                        <ref role="3cqZAo" node="4SLj1$QmOnW" resolve="input" />
                      </node>
                      <node concept="2ShNRf" id="4SLj1$QmPKg" role="37vLTx">
                        <node concept="1pGfFk" id="4SLj1$QmQDs" role="2ShVmc">
                          <property role="373rjd" value="true" />
                          <ref role="37wK5l" to="dxuu:~JComboBox.&lt;init&gt;(java.lang.Object[])" resolve="JComboBox" />
                          <node concept="2ShNRf" id="4SLj1$QmQDt" role="37wK5m">
                            <node concept="3g6Rrh" id="4SLj1$QmQDu" role="2ShVmc">
                              <node concept="Xl_RD" id="4SLj1$QmQDv" role="3g7hyw">
                                <property role="Xl_RC" value="Falso" />
                              </node>
                              <node concept="Xl_RD" id="4SLj1$QmQDw" role="3g7hyw">
                                <property role="Xl_RC" value="Verdadero" />
                              </node>
                              <node concept="3uibUv" id="4SLj1$QmQDx" role="3g7fb8">
                                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                              </node>
                            </node>
                          </node>
                          <node concept="3uibUv" id="4SLj1$QmQDy" role="1pMfVU">
                            <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$QmOo4" role="3clFbx">
                <node concept="3cpWs8" id="4SLj1$QmOo6" role="3cqZAp">
                  <node concept="3cpWsn" id="4SLj1$QmOo5" role="3cpWs9">
                    <property role="TrG5h" value="d" />
                    <node concept="3uibUv" id="4SLj1$QmOo7" role="1tU5fm">
                      <ref role="3uigEE" to="qdam:GujVCSoXuZ" resolve="ClosedIntegerDomain" />
                    </node>
                    <node concept="10QFUN" id="4SLj1$QmOo8" role="33vP2m">
                      <node concept="2OqwBi" id="4SLj1$QmRNS" role="10QFUP">
                        <node concept="37vLTw" id="4SLj1$QmQD_" role="2Oq$k0">
                          <ref role="3cqZAo" node="4SLj1$QmOs9" resolve="a" />
                        </node>
                        <node concept="liA8E" id="4SLj1$QmRNT" role="2OqNvi">
                          <ref role="37wK5l" to="qdam:GujVCSoZRG" resolve="domain" />
                        </node>
                      </node>
                      <node concept="3uibUv" id="4SLj1$QmOoa" role="10QFUM">
                        <ref role="3uigEE" to="qdam:GujVCSoXuZ" resolve="ClosedIntegerDomain" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbF" id="4SLj1$QmOob" role="3cqZAp">
                  <node concept="37vLTI" id="4SLj1$QmOoc" role="3clFbG">
                    <node concept="37vLTw" id="4SLj1$QmOod" role="37vLTJ">
                      <ref role="3cqZAo" node="4SLj1$QmOnQ" resolve="type" />
                    </node>
                    <node concept="Xl_RD" id="4SLj1$QmOoe" role="37vLTx">
                      <property role="Xl_RC" value="Entero" />
                    </node>
                  </node>
                </node>
                <node concept="3clFbF" id="4SLj1$QmOof" role="3cqZAp">
                  <node concept="37vLTI" id="4SLj1$QmOog" role="3clFbG">
                    <node concept="37vLTw" id="4SLj1$QmOoh" role="37vLTJ">
                      <ref role="3cqZAo" node="4SLj1$QmOnT" resolve="domainText" />
                    </node>
                    <node concept="3cpWs3" id="4SLj1$QmOoi" role="37vLTx">
                      <node concept="3cpWs3" id="4SLj1$QmOoj" role="3uHU7B">
                        <node concept="3cpWs3" id="4SLj1$QmOok" role="3uHU7B">
                          <node concept="3cpWs3" id="4SLj1$QmOol" role="3uHU7B">
                            <node concept="Xl_RD" id="4SLj1$QmOom" role="3uHU7B">
                              <property role="Xl_RC" value="[" />
                            </node>
                            <node concept="2OqwBi" id="4SLj1$QmRO4" role="3uHU7w">
                              <node concept="37vLTw" id="4SLj1$QmQDD" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$QmOo5" resolve="d" />
                              </node>
                              <node concept="liA8E" id="4SLj1$QmRO5" role="2OqNvi">
                                <ref role="37wK5l" to="qdam:GujVCSoXv_" resolve="minimum" />
                              </node>
                            </node>
                          </node>
                          <node concept="Xl_RD" id="4SLj1$QmOoo" role="3uHU7w">
                            <property role="Xl_RC" value=", " />
                          </node>
                        </node>
                        <node concept="2OqwBi" id="4SLj1$QmROg" role="3uHU7w">
                          <node concept="37vLTw" id="4SLj1$QmQDH" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$QmOo5" resolve="d" />
                          </node>
                          <node concept="liA8E" id="4SLj1$QmROh" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSoXvF" resolve="maximum" />
                          </node>
                        </node>
                      </node>
                      <node concept="Xl_RD" id="4SLj1$QmOoq" role="3uHU7w">
                        <property role="Xl_RC" value="]" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbF" id="4SLj1$QmOor" role="3cqZAp">
                  <node concept="37vLTI" id="4SLj1$QmOos" role="3clFbG">
                    <node concept="37vLTw" id="4SLj1$QmOot" role="37vLTJ">
                      <ref role="3cqZAo" node="4SLj1$QmOnW" resolve="input" />
                    </node>
                    <node concept="2ShNRf" id="4SLj1$QmQDJ" role="37vLTx">
                      <node concept="1pGfFk" id="4SLj1$QmQE3" role="2ShVmc">
                        <ref role="37wK5l" to="dxuu:~JTextField.&lt;init&gt;(int)" resolve="JTextField" />
                        <node concept="3cmrfG" id="4SLj1$QmQE4" role="37wK5m">
                          <property role="3cmrfH" value="12" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbF" id="4SLj1$QmOow" role="3cqZAp">
                  <node concept="2OqwBi" id="4SLj1$QmQEA" role="3clFbG">
                    <node concept="1eOMI4" id="4SLj1$QmOo_" role="2Oq$k0">
                      <node concept="10QFUN" id="4SLj1$QmOoy" role="1eOMHV">
                        <node concept="37vLTw" id="4SLj1$QmOoz" role="10QFUP">
                          <ref role="3cqZAo" node="4SLj1$QmOnW" resolve="input" />
                        </node>
                        <node concept="3uibUv" id="4SLj1$QmOo$" role="10QFUM">
                          <ref role="3uigEE" to="dxuu:~JTextField" resolve="JTextField" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="4SLj1$QmQEB" role="2OqNvi">
                      <ref role="37wK5l" to="dxuu:~JComponent.setToolTipText(java.lang.String)" resolve="setToolTipText" />
                      <node concept="3cpWs3" id="4SLj1$QmQEC" role="37wK5m">
                        <node concept="Xl_RD" id="4SLj1$QmQED" role="3uHU7B">
                          <property role="Xl_RC" value="Intervalo válido: " />
                        </node>
                        <node concept="37vLTw" id="4SLj1$QmQEE" role="3uHU7w">
                          <ref role="3cqZAo" node="4SLj1$QmOnT" resolve="domainText" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOqr" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QmRS1" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QmQEH" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QmOnB" resolve="inputs" />
                </node>
                <node concept="liA8E" id="4SLj1$QmRS2" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Map.put(java.lang.Object,java.lang.Object)" resolve="put" />
                  <node concept="2OqwBi" id="4SLj1$QmTjz" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$QmSda" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$QmOs9" resolve="a" />
                    </node>
                    <node concept="liA8E" id="4SLj1$QmTj$" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSoZRw" resolve="id" />
                    </node>
                  </node>
                  <node concept="37vLTw" id="4SLj1$QmRS4" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$QmOnW" resolve="input" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOqv" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$QmOqw" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QmQEO" role="37vLTJ">
                  <node concept="37vLTw" id="4SLj1$QmQEN" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                  <node concept="2OwXpG" id="4SLj1$QmQEP" role="2OqNvi">
                    <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridy" resolve="gridy" />
                  </node>
                </node>
                <node concept="37vLTw" id="4SLj1$QmOqy" role="37vLTx">
                  <ref role="3cqZAo" node="4SLj1$QmOnJ" resolve="row" />
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOqz" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$QmOq$" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QmQET" role="37vLTJ">
                  <node concept="37vLTw" id="4SLj1$QmQES" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                  <node concept="2OwXpG" id="4SLj1$QmQEU" role="2OqNvi">
                    <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridx" resolve="gridx" />
                  </node>
                </node>
                <node concept="3cmrfG" id="4SLj1$QmOqA" role="37vLTx">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOqB" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$QmOqC" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QmQEY" role="37vLTJ">
                  <node concept="37vLTw" id="4SLj1$QmQEX" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                  <node concept="2OwXpG" id="4SLj1$QmQEZ" role="2OqNvi">
                    <ref role="2Oxat5" to="z60i:~GridBagConstraints.weightx" resolve="weightx" />
                  </node>
                </node>
                <node concept="3cmrfG" id="4SLj1$QmOqE" role="37vLTx">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOqF" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$QmOqG" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QmQF3" role="37vLTJ">
                  <node concept="37vLTw" id="4SLj1$QmQF2" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                  <node concept="2OwXpG" id="4SLj1$QmQF4" role="2OqNvi">
                    <ref role="2Oxat5" to="z60i:~GridBagConstraints.fill" resolve="fill" />
                  </node>
                </node>
                <node concept="10M0yZ" id="4SLj1$QmQF7" role="37vLTx">
                  <ref role="1PxDUh" to="z60i:~GridBagConstraints" resolve="GridBagConstraints" />
                  <ref role="3cqZAo" to="z60i:~GridBagConstraints.NONE" resolve="NONE" />
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="4SLj1$QmOqK" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$QmOqJ" role="3cpWs9">
                <property role="TrG5h" value="name" />
                <node concept="3uibUv" id="4SLj1$QmOqL" role="1tU5fm">
                  <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
                </node>
                <node concept="2ShNRf" id="4SLj1$QmQF8" role="33vP2m">
                  <node concept="1pGfFk" id="4SLj1$QmQFF" role="2ShVmc">
                    <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                    <node concept="2OqwBi" id="4SLj1$QmSdl" role="37wK5m">
                      <node concept="37vLTw" id="4SLj1$QmRS7" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$QmOs9" resolve="a" />
                      </node>
                      <node concept="liA8E" id="4SLj1$QmSdm" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSoZRA" resolve="name" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOqO" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QmRSu" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QmQFJ" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QmOqJ" resolve="name" />
                </node>
                <node concept="liA8E" id="4SLj1$QmRSv" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setFont(java.awt.Font)" resolve="setFont" />
                  <node concept="2OqwBi" id="4SLj1$QmTGo" role="37wK5m">
                    <node concept="2OqwBi" id="4SLj1$QmTkd" role="2Oq$k0">
                      <node concept="37vLTw" id="4SLj1$QmSdx" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$QmOqJ" resolve="name" />
                      </node>
                      <node concept="liA8E" id="4SLj1$QmTke" role="2OqNvi">
                        <ref role="37wK5l" to="z60i:~Component.getFont()" resolve="getFont" />
                      </node>
                    </node>
                    <node concept="liA8E" id="4SLj1$QmTGp" role="2OqNvi">
                      <ref role="37wK5l" to="z60i:~Font.deriveFont(int)" resolve="deriveFont" />
                      <node concept="10M0yZ" id="4SLj1$QmTGq" role="37wK5m">
                        <ref role="1PxDUh" to="z60i:~Font" resolve="Font" />
                        <ref role="3cqZAo" to="z60i:~Font.BOLD" resolve="BOLD" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOqT" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QmRSV" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QmQFQ" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QmOqJ" resolve="name" />
                </node>
                <node concept="liA8E" id="4SLj1$QmRSW" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setToolTipText(java.lang.String)" resolve="setToolTipText" />
                  <node concept="2OqwBi" id="4SLj1$QmTko" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$QmSdC" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$QmOs9" resolve="a" />
                    </node>
                    <node concept="liA8E" id="4SLj1$QmTkp" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSoZRw" resolve="id" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOqW" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QmRTo" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QmQFV" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QmOni" resolve="form" />
                </node>
                <node concept="liA8E" id="4SLj1$QmRTp" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
                  <node concept="37vLTw" id="4SLj1$QmRTq" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$QmOqJ" resolve="name" />
                  </node>
                  <node concept="37vLTw" id="4SLj1$QmRTr" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOr0" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$QmOr1" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QmQG2" role="37vLTJ">
                  <node concept="37vLTw" id="4SLj1$QmQG1" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                  <node concept="2OwXpG" id="4SLj1$QmQG3" role="2OqNvi">
                    <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridx" resolve="gridx" />
                  </node>
                </node>
                <node concept="3cmrfG" id="4SLj1$QmOr3" role="37vLTx">
                  <property role="3cmrfH" value="1" />
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOr4" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$QmOr5" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QmQG7" role="37vLTJ">
                  <node concept="37vLTw" id="4SLj1$QmQG6" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                  <node concept="2OwXpG" id="4SLj1$QmQG8" role="2OqNvi">
                    <ref role="2Oxat5" to="z60i:~GridBagConstraints.weightx" resolve="weightx" />
                  </node>
                </node>
                <node concept="3cmrfG" id="4SLj1$QmOr7" role="37vLTx">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOr8" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$QmOr9" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QmQGc" role="37vLTJ">
                  <node concept="37vLTw" id="4SLj1$QmQGb" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                  <node concept="2OwXpG" id="4SLj1$QmQGd" role="2OqNvi">
                    <ref role="2Oxat5" to="z60i:~GridBagConstraints.fill" resolve="fill" />
                  </node>
                </node>
                <node concept="10M0yZ" id="4SLj1$QmQGg" role="37vLTx">
                  <ref role="1PxDUh" to="z60i:~GridBagConstraints" resolve="GridBagConstraints" />
                  <ref role="3cqZAo" to="z60i:~GridBagConstraints.NONE" resolve="NONE" />
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOrc" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QmQGr" role="3clFbG">
                <node concept="1eOMI4" id="4SLj1$QmOrh" role="2Oq$k0">
                  <node concept="10QFUN" id="4SLj1$QmOre" role="1eOMHV">
                    <node concept="37vLTw" id="4SLj1$QmOrf" role="10QFUP">
                      <ref role="3cqZAo" node="4SLj1$QmOnW" resolve="input" />
                    </node>
                    <node concept="3uibUv" id="4SLj1$QmOrg" role="10QFUM">
                      <ref role="3uigEE" to="z60i:~Component" resolve="Component" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$QmQGs" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Component.setPreferredSize(java.awt.Dimension)" resolve="setPreferredSize" />
                  <node concept="2ShNRf" id="4SLj1$QmRTs" role="37wK5m">
                    <node concept="1pGfFk" id="4SLj1$QmRTD" role="2ShVmc">
                      <ref role="37wK5l" to="z60i:~Dimension.&lt;init&gt;(int,int)" resolve="Dimension" />
                      <node concept="3cmrfG" id="4SLj1$QmRTE" role="37wK5m">
                        <property role="3cmrfH" value="210" />
                      </node>
                      <node concept="2OqwBi" id="4SLj1$QmRTF" role="37wK5m">
                        <node concept="2OqwBi" id="4SLj1$QmSdO" role="2Oq$k0">
                          <node concept="1eOMI4" id="4SLj1$QmRTH" role="2Oq$k0">
                            <node concept="10QFUN" id="4SLj1$QmRTI" role="1eOMHV">
                              <node concept="37vLTw" id="4SLj1$QmRTJ" role="10QFUP">
                                <ref role="3cqZAo" node="4SLj1$QmOnW" resolve="input" />
                              </node>
                              <node concept="3uibUv" id="4SLj1$QmRTK" role="10QFUM">
                                <ref role="3uigEE" to="z60i:~Component" resolve="Component" />
                              </node>
                            </node>
                          </node>
                          <node concept="liA8E" id="4SLj1$QmSdP" role="2OqNvi">
                            <ref role="37wK5l" to="z60i:~Component.getPreferredSize()" resolve="getPreferredSize" />
                          </node>
                        </node>
                        <node concept="2OwXpG" id="4SLj1$QmRTL" role="2OqNvi">
                          <ref role="2Oxat5" to="z60i:~Dimension.height" resolve="height" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="4SLj1$QmOrr" role="3cqZAp">
              <node concept="2ZW3vV" id="4SLj1$QmOru" role="3clFbw">
                <node concept="37vLTw" id="4SLj1$QmOrs" role="2ZW6bz">
                  <ref role="3cqZAo" node="4SLj1$QmOnW" resolve="input" />
                </node>
                <node concept="3uibUv" id="4SLj1$QmOrt" role="2ZW6by">
                  <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$QmOrE" role="3clFbx">
                <node concept="3clFbF" id="4SLj1$QmOrv" role="3cqZAp">
                  <node concept="2OqwBi" id="4SLj1$QmQH4" role="3clFbG">
                    <node concept="1eOMI4" id="4SLj1$QmOr$" role="2Oq$k0">
                      <node concept="10QFUN" id="4SLj1$QmOrx" role="1eOMHV">
                        <node concept="37vLTw" id="4SLj1$QmOry" role="10QFUP">
                          <ref role="3cqZAo" node="4SLj1$QmOnW" resolve="input" />
                        </node>
                        <node concept="3uibUv" id="4SLj1$QmOrz" role="10QFUM">
                          <ref role="3uigEE" to="dxuu:~JComponent" resolve="JComponent" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="4SLj1$QmQH5" role="2OqNvi">
                      <ref role="37wK5l" to="dxuu:~JComponent.setToolTipText(java.lang.String)" resolve="setToolTipText" />
                      <node concept="3cpWs3" id="4SLj1$QmQH6" role="37wK5m">
                        <node concept="3cpWs3" id="4SLj1$QmQH7" role="3uHU7B">
                          <node concept="2OqwBi" id="4SLj1$QmSdZ" role="3uHU7B">
                            <node concept="37vLTw" id="4SLj1$QmRTW" role="2Oq$k0">
                              <ref role="3cqZAo" node="4SLj1$QmOs9" resolve="a" />
                            </node>
                            <node concept="liA8E" id="4SLj1$QmSe0" role="2OqNvi">
                              <ref role="37wK5l" to="qdam:GujVCSoZRw" resolve="id" />
                            </node>
                          </node>
                          <node concept="Xl_RD" id="4SLj1$QmQH9" role="3uHU7w">
                            <property role="Xl_RC" value=" — " />
                          </node>
                        </node>
                        <node concept="37vLTw" id="4SLj1$QmQHa" role="3uHU7w">
                          <ref role="3cqZAo" node="4SLj1$QmOnT" resolve="domainText" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOrF" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QmRUo" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QmQHd" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QmOni" resolve="form" />
                </node>
                <node concept="liA8E" id="4SLj1$QmRUp" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
                  <node concept="10QFUN" id="4SLj1$QmRUq" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$QmRUr" role="10QFUP">
                      <ref role="3cqZAo" node="4SLj1$QmOnW" resolve="input" />
                    </node>
                    <node concept="3uibUv" id="4SLj1$QmRUs" role="10QFUM">
                      <ref role="3uigEE" to="z60i:~Component" resolve="Component" />
                    </node>
                  </node>
                  <node concept="37vLTw" id="4SLj1$QmRUt" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOrL" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$QmOrM" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QmQHm" role="37vLTJ">
                  <node concept="37vLTw" id="4SLj1$QmQHl" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                  <node concept="2OwXpG" id="4SLj1$QmQHn" role="2OqNvi">
                    <ref role="2Oxat5" to="z60i:~GridBagConstraints.gridx" resolve="gridx" />
                  </node>
                </node>
                <node concept="3cmrfG" id="4SLj1$QmOrO" role="37vLTx">
                  <property role="3cmrfH" value="2" />
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOrP" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$QmOrQ" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QmQHr" role="37vLTJ">
                  <node concept="37vLTw" id="4SLj1$QmQHq" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                  <node concept="2OwXpG" id="4SLj1$QmQHs" role="2OqNvi">
                    <ref role="2Oxat5" to="z60i:~GridBagConstraints.weightx" resolve="weightx" />
                  </node>
                </node>
                <node concept="3cmrfG" id="4SLj1$QmOrS" role="37vLTx">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOrT" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$QmOrU" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QmQHw" role="37vLTJ">
                  <node concept="37vLTw" id="4SLj1$QmQHv" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                  <node concept="2OwXpG" id="4SLj1$QmQHx" role="2OqNvi">
                    <ref role="2Oxat5" to="z60i:~GridBagConstraints.fill" resolve="fill" />
                  </node>
                </node>
                <node concept="10M0yZ" id="4SLj1$QmQH$" role="37vLTx">
                  <ref role="1PxDUh" to="z60i:~GridBagConstraints" resolve="GridBagConstraints" />
                  <ref role="3cqZAo" to="z60i:~GridBagConstraints.NONE" resolve="NONE" />
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOrX" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QmRUS" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QmQHB" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$QmOni" resolve="form" />
                </node>
                <node concept="liA8E" id="4SLj1$QmRUT" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
                  <node concept="2ShNRf" id="4SLj1$QmSe1" role="37wK5m">
                    <node concept="1pGfFk" id="4SLj1$QmSx1" role="2ShVmc">
                      <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                      <node concept="3cpWs3" id="4SLj1$QmSx2" role="37wK5m">
                        <node concept="3cpWs3" id="4SLj1$QmSx3" role="3uHU7B">
                          <node concept="37vLTw" id="4SLj1$QmSx4" role="3uHU7B">
                            <ref role="3cqZAo" node="4SLj1$QmOnQ" resolve="type" />
                          </node>
                          <node concept="Xl_RD" id="4SLj1$QmSx5" role="3uHU7w">
                            <property role="Xl_RC" value=" · " />
                          </node>
                        </node>
                        <node concept="37vLTw" id="4SLj1$QmSx6" role="3uHU7w">
                          <ref role="3cqZAo" node="4SLj1$QmOnT" resolve="domainText" />
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="37vLTw" id="4SLj1$QmRV0" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$QmOnn" resolve="c" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$QmOs6" role="3cqZAp">
              <node concept="3uNrnE" id="4SLj1$QmOs7" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QmOs8" role="2$L3a6">
                  <ref role="3cqZAo" node="4SLj1$QmOnJ" resolve="row" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QmOse" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QmOsd" role="3cpWs9">
            <property role="TrG5h" value="classify" />
            <node concept="3uibUv" id="4SLj1$QmOsf" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JButton" resolve="JButton" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QmQHK" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QmQTM" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JButton.&lt;init&gt;(java.lang.String)" resolve="JButton" />
                <node concept="Xl_RD" id="4SLj1$QmQTN" role="37wK5m">
                  <property role="Xl_RC" value="Clasificar asignación" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOsi" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmRV$" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmQTQ" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QmOsd" resolve="classify" />
            </node>
            <node concept="liA8E" id="4SLj1$QmRV_" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setToolTipText(java.lang.String)" resolve="setToolTipText" />
              <node concept="Xl_RD" id="4SLj1$QmRVA" role="37wK5m">
                <property role="Xl_RC" value="Clasifica esta entrada sin recorrer el universo." />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QmOsm" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QmOsl" role="3cpWs9">
            <property role="TrG5h" value="output" />
            <node concept="3uibUv" id="4SLj1$QmOsn" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QmQTT" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QmQUj" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$QmRVB" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$QmRVN" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                    <node concept="3cmrfG" id="4SLj1$QmRVO" role="37wK5m">
                      <property role="3cmrfH" value="6" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$QmRVP" role="37wK5m">
                      <property role="3cmrfH" value="6" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOss" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmRW9" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmQUp" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QmOsl" resolve="output" />
            </node>
            <node concept="liA8E" id="4SLj1$QmRWa" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="4SLj1$QmSx9" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createTitledBorder(java.lang.String)" resolve="createTitledBorder" />
                <node concept="Xl_RD" id="4SLj1$QmSxa" role="37wK5m">
                  <property role="Xl_RC" value="Resultado de la clasificación" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QmOsx" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QmOsw" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="status" />
            <node concept="3uibUv" id="4SLj1$QmOsy" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QmQUt" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QmR6y" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                <node concept="Xl_RD" id="4SLj1$QmR6z" role="37wK5m">
                  <property role="Xl_RC" value="Introduzca los valores y pulse «Clasificar asignación»." />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QmOsA" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QmOs_" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="rules" />
            <node concept="3uibUv" id="4SLj1$QmOsB" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QmR6$" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QmRiD" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                <node concept="Xl_RD" id="4SLj1$QmRiE" role="37wK5m">
                  <property role="Xl_RC" value="Reglas satisfechas: —" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QmOsF" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QmOsE" role="3cpWs9">
            <property role="3TUv4t" value="true" />
            <property role="TrG5h" value="zones" />
            <node concept="3uibUv" id="4SLj1$QmOsG" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QmRiF" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QmRuK" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                <node concept="Xl_RD" id="4SLj1$QmRuL" role="37wK5m">
                  <property role="Xl_RC" value="Destinos distintos: —" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOsJ" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmRWB" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmRuO" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QmOsl" resolve="output" />
            </node>
            <node concept="liA8E" id="4SLj1$QmRWC" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$QmRWD" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QmOsw" resolve="status" />
              </node>
              <node concept="10M0yZ" id="4SLj1$QmSxd" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOsN" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmRX5" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmRuU" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QmOsl" resolve="output" />
            </node>
            <node concept="liA8E" id="4SLj1$QmRX6" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$QmRX7" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QmOs_" resolve="rules" />
              </node>
              <node concept="10M0yZ" id="4SLj1$QmSxg" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOsR" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmRXz" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmRv0" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QmOsl" resolve="output" />
            </node>
            <node concept="liA8E" id="4SLj1$QmRX$" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$QmRX_" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QmOsE" resolve="zones" />
              </node>
              <node concept="10M0yZ" id="4SLj1$QmSxj" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.SOUTH" resolve="SOUTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="4SLj1$QmOsV" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmRXK" role="1DdaDG">
            <node concept="37vLTw" id="4SLj1$QmRv6" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PmYCg" resolve="snapshot" />
            </node>
            <node concept="liA8E" id="4SLj1$QmRXL" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSpVqD" resolve="attributes" />
            </node>
          </node>
          <node concept="3cpWsn" id="4SLj1$QmOus" role="1Duv9x">
            <property role="TrG5h" value="a" />
            <node concept="3uibUv" id="4SLj1$QmOuu" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSoZQo" resolve="AttributeDeclaration" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$QmOsX" role="2LFqv$">
            <node concept="3cpWs8" id="4SLj1$QmOsZ" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$QmOsY" role="3cpWs9">
                <property role="TrG5h" value="input" />
                <node concept="3uibUv" id="4SLj1$QmOt0" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
                <node concept="2OqwBi" id="4SLj1$QmS1x" role="33vP2m">
                  <node concept="37vLTw" id="4SLj1$QmRva" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$QmOnB" resolve="inputs" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QmS1y" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                    <node concept="2OqwBi" id="4SLj1$QmTkz" role="37wK5m">
                      <node concept="37vLTw" id="4SLj1$QmSxm" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$QmOus" resolve="a" />
                      </node>
                      <node concept="liA8E" id="4SLj1$QmTk$" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSoZRw" resolve="id" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbJ" id="4SLj1$QmOt3" role="3cqZAp">
              <node concept="2ZW3vV" id="4SLj1$QmOt6" role="3clFbw">
                <node concept="37vLTw" id="4SLj1$QmOt4" role="2ZW6bz">
                  <ref role="3cqZAo" node="4SLj1$QmOsY" resolve="input" />
                </node>
                <node concept="3uibUv" id="4SLj1$QmOt5" role="2ZW6by">
                  <ref role="3uigEE" to="dxuu:~JComboBox" resolve="JComboBox" />
                </node>
              </node>
              <node concept="3clFbJ" id="4SLj1$QmOtz" role="9aQIa">
                <node concept="2ZW3vV" id="4SLj1$QmOtA" role="3clFbw">
                  <node concept="37vLTw" id="4SLj1$QmOt$" role="2ZW6bz">
                    <ref role="3cqZAo" node="4SLj1$QmOsY" resolve="input" />
                  </node>
                  <node concept="3uibUv" id="4SLj1$QmOt_" role="2ZW6by">
                    <ref role="3uigEE" to="dxuu:~JTextField" resolve="JTextField" />
                  </node>
                </node>
                <node concept="3clFbS" id="4SLj1$QmOtC" role="3clFbx">
                  <node concept="3clFbF" id="4SLj1$QmOtD" role="3cqZAp">
                    <node concept="2OqwBi" id="4SLj1$QmS1Y" role="3clFbG">
                      <node concept="2OqwBi" id="4SLj1$QmRvB" role="2Oq$k0">
                        <node concept="1eOMI4" id="4SLj1$QmOtJ" role="2Oq$k0">
                          <node concept="10QFUN" id="4SLj1$QmOtG" role="1eOMHV">
                            <node concept="37vLTw" id="4SLj1$QmOtH" role="10QFUP">
                              <ref role="3cqZAo" node="4SLj1$QmOsY" resolve="input" />
                            </node>
                            <node concept="3uibUv" id="4SLj1$QmOtI" role="10QFUM">
                              <ref role="3uigEE" to="dxuu:~JTextField" resolve="JTextField" />
                            </node>
                          </node>
                        </node>
                        <node concept="liA8E" id="4SLj1$QmRvC" role="2OqNvi">
                          <ref role="37wK5l" to="r791:~JTextComponent.getDocument()" resolve="getDocument" />
                        </node>
                      </node>
                      <node concept="liA8E" id="4SLj1$QmS1Z" role="2OqNvi">
                        <ref role="37wK5l" to="r791:~Document.addDocumentListener(javax.swing.event.DocumentListener)" resolve="addDocumentListener" />
                        <node concept="2ShNRf" id="4SLj1$QmS20" role="37wK5m">
                          <node concept="YeOm9" id="4SLj1$QmS21" role="2ShVmc">
                            <node concept="1Y3b0j" id="4SLj1$QmS22" role="YeSDq">
                              <ref role="1Y3XeK" to="gsia:~DocumentListener" resolve="DocumentListener" />
                              <ref role="37wK5l" to="wyt6:~Object.&lt;init&gt;()" resolve="Object" />
                              <node concept="3clFb_" id="4SLj1$QmS23" role="jymVt">
                                <property role="TrG5h" value="insertUpdate" />
                                <node concept="37vLTG" id="4SLj1$QmS24" role="3clF46">
                                  <property role="TrG5h" value="e" />
                                  <node concept="3uibUv" id="4SLj1$QmS25" role="1tU5fm">
                                    <ref role="3uigEE" to="gsia:~DocumentEvent" resolve="DocumentEvent" />
                                  </node>
                                </node>
                                <node concept="3clFbS" id="4SLj1$QmS26" role="3clF47">
                                  <node concept="3clFbF" id="4SLj1$QmS27" role="3cqZAp">
                                    <node concept="1rXfSq" id="4SLj1$QmS28" role="3clFbG">
                                      <ref role="37wK5l" node="4SLj1$QmS2r" resolve="invalidateResult" />
                                    </node>
                                  </node>
                                </node>
                                <node concept="3Tm1VV" id="4SLj1$QmS29" role="1B3o_S" />
                                <node concept="3cqZAl" id="4SLj1$QmS2a" role="3clF45" />
                              </node>
                              <node concept="3clFb_" id="4SLj1$QmS2b" role="jymVt">
                                <property role="TrG5h" value="removeUpdate" />
                                <node concept="37vLTG" id="4SLj1$QmS2c" role="3clF46">
                                  <property role="TrG5h" value="e" />
                                  <node concept="3uibUv" id="4SLj1$QmS2d" role="1tU5fm">
                                    <ref role="3uigEE" to="gsia:~DocumentEvent" resolve="DocumentEvent" />
                                  </node>
                                </node>
                                <node concept="3clFbS" id="4SLj1$QmS2e" role="3clF47">
                                  <node concept="3clFbF" id="4SLj1$QmS2f" role="3cqZAp">
                                    <node concept="1rXfSq" id="4SLj1$QmS2g" role="3clFbG">
                                      <ref role="37wK5l" node="4SLj1$QmS2r" resolve="invalidateResult" />
                                    </node>
                                  </node>
                                </node>
                                <node concept="3Tm1VV" id="4SLj1$QmS2h" role="1B3o_S" />
                                <node concept="3cqZAl" id="4SLj1$QmS2i" role="3clF45" />
                              </node>
                              <node concept="3clFb_" id="4SLj1$QmS2j" role="jymVt">
                                <property role="TrG5h" value="changedUpdate" />
                                <node concept="37vLTG" id="4SLj1$QmS2k" role="3clF46">
                                  <property role="TrG5h" value="e" />
                                  <node concept="3uibUv" id="4SLj1$QmS2l" role="1tU5fm">
                                    <ref role="3uigEE" to="gsia:~DocumentEvent" resolve="DocumentEvent" />
                                  </node>
                                </node>
                                <node concept="3clFbS" id="4SLj1$QmS2m" role="3clF47">
                                  <node concept="3clFbF" id="4SLj1$QmS2n" role="3cqZAp">
                                    <node concept="1rXfSq" id="4SLj1$QmS2o" role="3clFbG">
                                      <ref role="37wK5l" node="4SLj1$QmS2r" resolve="invalidateResult" />
                                    </node>
                                  </node>
                                </node>
                                <node concept="3Tm1VV" id="4SLj1$QmS2p" role="1B3o_S" />
                                <node concept="3cqZAl" id="4SLj1$QmS2q" role="3clF45" />
                              </node>
                              <node concept="3clFb_" id="4SLj1$QmS2r" role="jymVt">
                                <property role="TrG5h" value="invalidateResult" />
                                <node concept="3clFbS" id="4SLj1$QmS2s" role="3clF47">
                                  <node concept="3clFbF" id="4SLj1$QmS2t" role="3cqZAp">
                                    <node concept="2OqwBi" id="4SLj1$QmSxx" role="3clFbG">
                                      <node concept="37vLTw" id="4SLj1$QmS2v" role="2Oq$k0">
                                        <ref role="3cqZAo" node="4SLj1$QmOsw" resolve="status" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$QmSxy" role="2OqNvi">
                                        <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                        <node concept="Xl_RD" id="4SLj1$QmSxz" role="37wK5m">
                                          <property role="Xl_RC" value="La entrada cambió; vuelva a clasificar." />
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                  <node concept="3clFbF" id="4SLj1$QmS2x" role="3cqZAp">
                                    <node concept="2OqwBi" id="4SLj1$QmS$9" role="3clFbG">
                                      <node concept="37vLTw" id="4SLj1$QmS2z" role="2Oq$k0">
                                        <ref role="3cqZAo" node="4SLj1$QmOsw" resolve="status" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$QmS$a" role="2OqNvi">
                                        <ref role="37wK5l" to="dxuu:~JComponent.setForeground(java.awt.Color)" resolve="setForeground" />
                                        <node concept="2YIFZM" id="4SLj1$QmTkD" role="37wK5m">
                                          <ref role="1Pybhc" to="dxuu:~UIManager" resolve="UIManager" />
                                          <ref role="37wK5l" to="dxuu:~UIManager.getColor(java.lang.Object)" resolve="getColor" />
                                          <node concept="Xl_RD" id="4SLj1$QmTkE" role="37wK5m">
                                            <property role="Xl_RC" value="Label.foreground" />
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                  <node concept="3clFbF" id="4SLj1$QmS2A" role="3cqZAp">
                                    <node concept="2OqwBi" id="4SLj1$QmS$m" role="3clFbG">
                                      <node concept="37vLTw" id="4SLj1$QmS2C" role="2Oq$k0">
                                        <ref role="3cqZAo" node="4SLj1$QmOs_" resolve="rules" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$QmS$n" role="2OqNvi">
                                        <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                        <node concept="Xl_RD" id="4SLj1$QmS$o" role="37wK5m">
                                          <property role="Xl_RC" value="Reglas satisfechas: —" />
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                  <node concept="3clFbF" id="4SLj1$QmS2E" role="3cqZAp">
                                    <node concept="2OqwBi" id="4SLj1$QmS$y" role="3clFbG">
                                      <node concept="37vLTw" id="4SLj1$QmS2G" role="2Oq$k0">
                                        <ref role="3cqZAo" node="4SLj1$QmOsE" resolve="zones" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$QmS$z" role="2OqNvi">
                                        <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                        <node concept="Xl_RD" id="4SLj1$QmS$$" role="37wK5m">
                                          <property role="Xl_RC" value="Destinos distintos: —" />
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                </node>
                                <node concept="3Tm6S6" id="4SLj1$QmS2I" role="1B3o_S" />
                                <node concept="3cqZAl" id="4SLj1$QmS2J" role="3clF45" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$QmOt8" role="3clFbx">
                <node concept="3clFbF" id="4SLj1$QmOt9" role="3cqZAp">
                  <node concept="2OqwBi" id="4SLj1$QmR$Y" role="3clFbG">
                    <node concept="1eOMI4" id="4SLj1$QmOtf" role="2Oq$k0">
                      <node concept="10QFUN" id="4SLj1$QmOtb" role="1eOMHV">
                        <node concept="37vLTw" id="4SLj1$QmOtc" role="10QFUP">
                          <ref role="3cqZAo" node="4SLj1$QmOsY" resolve="input" />
                        </node>
                        <node concept="3uibUv" id="4SLj1$QmOtd" role="10QFUM">
                          <ref role="3uigEE" to="dxuu:~JComboBox" resolve="JComboBox" />
                          <node concept="3qTvmN" id="4SLj1$QmOte" role="11_B2D" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="4SLj1$QmR$Z" role="2OqNvi">
                      <ref role="37wK5l" to="dxuu:~JComboBox.addActionListener(java.awt.event.ActionListener)" resolve="addActionListener" />
                      <node concept="1bVj0M" id="4SLj1$QmR_0" role="37wK5m">
                        <node concept="37vLTG" id="4SLj1$QmR_1" role="1bW2Oz">
                          <property role="TrG5h" value="e" />
                          <node concept="3VYd8j" id="4SLj1$QmR_2" role="1tU5fm" />
                        </node>
                        <node concept="3clFbS" id="4SLj1$QmR_3" role="1bW5cS">
                          <node concept="9aQIb" id="4SLj1$QmR_4" role="3cqZAp">
                            <node concept="3clFbS" id="4SLj1$QmR_5" role="9aQI4">
                              <node concept="3clFbF" id="4SLj1$QmR_6" role="3cqZAp">
                                <node concept="2OqwBi" id="4SLj1$QmS$I" role="3clFbG">
                                  <node concept="37vLTw" id="4SLj1$QmS2U" role="2Oq$k0">
                                    <ref role="3cqZAo" node="4SLj1$QmOsw" resolve="status" />
                                  </node>
                                  <node concept="liA8E" id="4SLj1$QmS$J" role="2OqNvi">
                                    <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                    <node concept="Xl_RD" id="4SLj1$QmS$K" role="37wK5m">
                                      <property role="Xl_RC" value="La entrada cambió; vuelva a clasificar." />
                                    </node>
                                  </node>
                                </node>
                              </node>
                              <node concept="3clFbF" id="4SLj1$QmR_9" role="3cqZAp">
                                <node concept="2OqwBi" id="4SLj1$QmS_6" role="3clFbG">
                                  <node concept="37vLTw" id="4SLj1$QmS2Z" role="2Oq$k0">
                                    <ref role="3cqZAo" node="4SLj1$QmOsw" resolve="status" />
                                  </node>
                                  <node concept="liA8E" id="4SLj1$QmS_7" role="2OqNvi">
                                    <ref role="37wK5l" to="dxuu:~JComponent.setForeground(java.awt.Color)" resolve="setForeground" />
                                    <node concept="2YIFZM" id="4SLj1$QmTkH" role="37wK5m">
                                      <ref role="1Pybhc" to="dxuu:~UIManager" resolve="UIManager" />
                                      <ref role="37wK5l" to="dxuu:~UIManager.getColor(java.lang.Object)" resolve="getColor" />
                                      <node concept="Xl_RD" id="4SLj1$QmTkI" role="37wK5m">
                                        <property role="Xl_RC" value="Label.foreground" />
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                              <node concept="3clFbF" id="4SLj1$QmR_d" role="3cqZAp">
                                <node concept="2OqwBi" id="4SLj1$QmS_j" role="3clFbG">
                                  <node concept="37vLTw" id="4SLj1$QmS35" role="2Oq$k0">
                                    <ref role="3cqZAo" node="4SLj1$QmOs_" resolve="rules" />
                                  </node>
                                  <node concept="liA8E" id="4SLj1$QmS_k" role="2OqNvi">
                                    <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                    <node concept="Xl_RD" id="4SLj1$QmS_l" role="37wK5m">
                                      <property role="Xl_RC" value="Reglas satisfechas: —" />
                                    </node>
                                  </node>
                                </node>
                              </node>
                              <node concept="3clFbF" id="4SLj1$QmR_g" role="3cqZAp">
                                <node concept="2OqwBi" id="4SLj1$QmS_v" role="3clFbG">
                                  <node concept="37vLTw" id="4SLj1$QmS3a" role="2Oq$k0">
                                    <ref role="3cqZAo" node="4SLj1$QmOsE" resolve="zones" />
                                  </node>
                                  <node concept="liA8E" id="4SLj1$QmS_w" role="2OqNvi">
                                    <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                    <node concept="Xl_RD" id="4SLj1$QmS_x" role="37wK5m">
                                      <property role="Xl_RC" value="Destinos distintos: —" />
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOuw" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmS3v" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmR_l" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QmOsd" resolve="classify" />
            </node>
            <node concept="liA8E" id="4SLj1$QmS3w" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~AbstractButton.addActionListener(java.awt.event.ActionListener)" resolve="addActionListener" />
              <node concept="1bVj0M" id="4SLj1$QmS3x" role="37wK5m">
                <node concept="37vLTG" id="4SLj1$QmS3y" role="1bW2Oz">
                  <property role="TrG5h" value="e" />
                  <node concept="3VYd8j" id="4SLj1$QmS3z" role="1tU5fm" />
                </node>
                <node concept="3clFbS" id="4SLj1$QmS3$" role="1bW5cS">
                  <node concept="9aQIb" id="4SLj1$QmS3_" role="3cqZAp">
                    <node concept="3clFbS" id="4SLj1$QmS3A" role="9aQI4">
                      <node concept="3J1_TO" id="4SLj1$QmS3B" role="3cqZAp">
                        <node concept="3uVAMA" id="4SLj1$QmS3C" role="1zxBo5">
                          <node concept="3clFbS" id="4SLj1$QmS3D" role="1zc67A">
                            <node concept="3clFbF" id="4SLj1$QmS3E" role="3cqZAp">
                              <node concept="2OqwBi" id="4SLj1$QmTl4" role="3clFbG">
                                <node concept="37vLTw" id="4SLj1$QmS_$" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$QmOsw" resolve="status" />
                                </node>
                                <node concept="liA8E" id="4SLj1$QmTl5" role="2OqNvi">
                                  <ref role="37wK5l" to="dxuu:~JComponent.setForeground(java.awt.Color)" resolve="setForeground" />
                                  <node concept="1rXfSq" id="4SLj1$QmTl6" role="37wK5m">
                                    <ref role="37wK5l" node="2sHQDGLFgSt" resolve="statusColor" />
                                    <node concept="Xl_RD" id="4SLj1$QmTl7" role="37wK5m">
                                      <property role="Xl_RC" value="REFUTED" />
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3clFbF" id="4SLj1$QmS3I" role="3cqZAp">
                              <node concept="2OqwBi" id="4SLj1$QmTlh" role="3clFbG">
                                <node concept="37vLTw" id="4SLj1$QmS_E" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$QmOsw" resolve="status" />
                                </node>
                                <node concept="liA8E" id="4SLj1$QmTli" role="2OqNvi">
                                  <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                  <node concept="3cpWs3" id="4SLj1$QmTlj" role="37wK5m">
                                    <node concept="Xl_RD" id="4SLj1$QmTlk" role="3uHU7B">
                                      <property role="Xl_RC" value="Entrada no válida: " />
                                    </node>
                                    <node concept="1eOMI4" id="4SLj1$QmTlm" role="3uHU7w">
                                      <node concept="3K4zz7" id="4SLj1$QmTln" role="1eOMHV">
                                        <node concept="3clFbC" id="4SLj1$QmTlo" role="3K4Cdx">
                                          <node concept="2OqwBi" id="4SLj1$QmTTu" role="3uHU7B">
                                            <node concept="37vLTw" id="4SLj1$QmTGu" role="2Oq$k0">
                                              <ref role="3cqZAo" node="4SLj1$QmS40" resolve="ex" />
                                            </node>
                                            <node concept="liA8E" id="4SLj1$QmTTv" role="2OqNvi">
                                              <ref role="37wK5l" to="wyt6:~Throwable.getMessage()" resolve="getMessage" />
                                            </node>
                                          </node>
                                          <node concept="10Nm6u" id="4SLj1$QmTlq" role="3uHU7w" />
                                        </node>
                                        <node concept="Xl_RD" id="4SLj1$QmTlr" role="3K4E3e">
                                          <property role="Xl_RC" value="revise los valores." />
                                        </node>
                                        <node concept="2OqwBi" id="4SLj1$QmTTI" role="3K4GZi">
                                          <node concept="37vLTw" id="4SLj1$QmTGy" role="2Oq$k0">
                                            <ref role="3cqZAo" node="4SLj1$QmS40" resolve="ex" />
                                          </node>
                                          <node concept="liA8E" id="4SLj1$QmTTJ" role="2OqNvi">
                                            <ref role="37wK5l" to="wyt6:~Throwable.getMessage()" resolve="getMessage" />
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3clFbF" id="4SLj1$QmS3U" role="3cqZAp">
                              <node concept="2OqwBi" id="4SLj1$QmTlA" role="3clFbG">
                                <node concept="37vLTw" id="4SLj1$QmS_S" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$QmOs_" resolve="rules" />
                                </node>
                                <node concept="liA8E" id="4SLj1$QmTlB" role="2OqNvi">
                                  <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                  <node concept="Xl_RD" id="4SLj1$QmTlC" role="37wK5m">
                                    <property role="Xl_RC" value="Reglas satisfechas: —" />
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3clFbF" id="4SLj1$QmS3X" role="3cqZAp">
                              <node concept="2OqwBi" id="4SLj1$QmTlM" role="3clFbG">
                                <node concept="37vLTw" id="4SLj1$QmS_X" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$QmOsE" resolve="zones" />
                                </node>
                                <node concept="liA8E" id="4SLj1$QmTlN" role="2OqNvi">
                                  <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                  <node concept="Xl_RD" id="4SLj1$QmTlO" role="37wK5m">
                                    <property role="Xl_RC" value="Destinos distintos: —" />
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="XOnhg" id="4SLj1$QmS40" role="1zc67B">
                            <property role="TrG5h" value="ex" />
                            <node concept="nSUau" id="4SLj1$QmS41" role="1tU5fm">
                              <node concept="3uibUv" id="4SLj1$QmS42" role="nSUat">
                                <ref role="3uigEE" to="wyt6:~RuntimeException" resolve="RuntimeException" />
                              </node>
                            </node>
                          </node>
                        </node>
                        <node concept="3clFbS" id="4SLj1$QmS43" role="1zxBo7">
                          <node concept="3cpWs8" id="4SLj1$QmS44" role="3cqZAp">
                            <node concept="3cpWsn" id="4SLj1$QmS45" role="3cpWs9">
                              <property role="TrG5h" value="values" />
                              <node concept="3uibUv" id="4SLj1$QmS46" role="1tU5fm">
                                <ref role="3uigEE" to="33ny:~Map" resolve="Map" />
                                <node concept="3uibUv" id="4SLj1$QmS47" role="11_B2D">
                                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                                </node>
                                <node concept="3uibUv" id="4SLj1$QmS48" role="11_B2D">
                                  <ref role="3uigEE" to="qdam:GujVCS$DDg" resolve="AssignedValue" />
                                </node>
                              </node>
                              <node concept="2ShNRf" id="4SLj1$QmSA0" role="33vP2m">
                                <node concept="1pGfFk" id="4SLj1$QmSA4" role="2ShVmc">
                                  <property role="373rjd" value="true" />
                                  <ref role="37wK5l" to="33ny:~LinkedHashMap.&lt;init&gt;()" resolve="LinkedHashMap" />
                                  <node concept="3uibUv" id="4SLj1$QmSA5" role="1pMfVU">
                                    <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                                  </node>
                                  <node concept="3uibUv" id="4SLj1$QmSA6" role="1pMfVU">
                                    <ref role="3uigEE" to="qdam:GujVCS$DDg" resolve="AssignedValue" />
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="1DcWWT" id="4SLj1$QmS4c" role="3cqZAp">
                            <node concept="2OqwBi" id="4SLj1$QmTlY" role="1DdaDG">
                              <node concept="37vLTw" id="4SLj1$QmSA9" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$PmYCg" resolve="snapshot" />
                              </node>
                              <node concept="liA8E" id="4SLj1$QmTlZ" role="2OqNvi">
                                <ref role="37wK5l" to="qdam:GujVCSpVqD" resolve="attributes" />
                              </node>
                            </node>
                            <node concept="3cpWsn" id="4SLj1$QmS4e" role="1Duv9x">
                              <property role="TrG5h" value="a" />
                              <node concept="3uibUv" id="4SLj1$QmS4f" role="1tU5fm">
                                <ref role="3uigEE" to="qdam:GujVCSoZQo" resolve="AttributeDeclaration" />
                              </node>
                            </node>
                            <node concept="3clFbS" id="4SLj1$QmS4g" role="2LFqv$">
                              <node concept="3cpWs8" id="4SLj1$QmS4h" role="3cqZAp">
                                <node concept="3cpWsn" id="4SLj1$QmS4i" role="3cpWs9">
                                  <property role="TrG5h" value="input" />
                                  <node concept="3uibUv" id="4SLj1$QmS4j" role="1tU5fm">
                                    <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                                  </node>
                                  <node concept="2OqwBi" id="4SLj1$QmTpJ" role="33vP2m">
                                    <node concept="37vLTw" id="4SLj1$QmSAd" role="2Oq$k0">
                                      <ref role="3cqZAo" node="4SLj1$QmOnB" resolve="inputs" />
                                    </node>
                                    <node concept="liA8E" id="4SLj1$QmTpK" role="2OqNvi">
                                      <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                                      <node concept="2OqwBi" id="4SLj1$QmTTT" role="37wK5m">
                                        <node concept="37vLTw" id="4SLj1$QmTGA" role="2Oq$k0">
                                          <ref role="3cqZAo" node="4SLj1$QmS4e" resolve="a" />
                                        </node>
                                        <node concept="liA8E" id="4SLj1$QmTTU" role="2OqNvi">
                                          <ref role="37wK5l" to="qdam:GujVCSoZRw" resolve="id" />
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                              <node concept="3clFbJ" id="4SLj1$QmS4m" role="3cqZAp">
                                <node concept="2ZW3vV" id="4SLj1$QmS4n" role="3clFbw">
                                  <node concept="2OqwBi" id="4SLj1$QmTpV" role="2ZW6bz">
                                    <node concept="37vLTw" id="4SLj1$QmSAi" role="2Oq$k0">
                                      <ref role="3cqZAo" node="4SLj1$QmS4e" resolve="a" />
                                    </node>
                                    <node concept="liA8E" id="4SLj1$QmTpW" role="2OqNvi">
                                      <ref role="37wK5l" to="qdam:GujVCSoZRG" resolve="domain" />
                                    </node>
                                  </node>
                                  <node concept="3uibUv" id="4SLj1$QmS4p" role="2ZW6by">
                                    <ref role="3uigEE" to="qdam:GujVCSoXuZ" resolve="ClosedIntegerDomain" />
                                  </node>
                                </node>
                                <node concept="3clFbJ" id="4SLj1$QmS4q" role="9aQIa">
                                  <node concept="2ZW3vV" id="4SLj1$QmS4r" role="3clFbw">
                                    <node concept="2OqwBi" id="4SLj1$QmTq6" role="2ZW6bz">
                                      <node concept="37vLTw" id="4SLj1$QmSAm" role="2Oq$k0">
                                        <ref role="3cqZAo" node="4SLj1$QmS4e" resolve="a" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$QmTq7" role="2OqNvi">
                                        <ref role="37wK5l" to="qdam:GujVCSoZRG" resolve="domain" />
                                      </node>
                                    </node>
                                    <node concept="3uibUv" id="4SLj1$QmS4t" role="2ZW6by">
                                      <ref role="3uigEE" to="qdam:GujVCSoYXj" resolve="BooleanDomain" />
                                    </node>
                                  </node>
                                  <node concept="3clFbJ" id="4SLj1$QmS4u" role="9aQIa">
                                    <node concept="2ZW3vV" id="4SLj1$QmS4v" role="3clFbw">
                                      <node concept="2OqwBi" id="4SLj1$QmTqh" role="2ZW6bz">
                                        <node concept="37vLTw" id="4SLj1$QmSAq" role="2Oq$k0">
                                          <ref role="3cqZAo" node="4SLj1$QmS4e" resolve="a" />
                                        </node>
                                        <node concept="liA8E" id="4SLj1$QmTqi" role="2OqNvi">
                                          <ref role="37wK5l" to="qdam:GujVCSoZRG" resolve="domain" />
                                        </node>
                                      </node>
                                      <node concept="3uibUv" id="4SLj1$QmS4x" role="2ZW6by">
                                        <ref role="3uigEE" to="qdam:GujVCSoZOF" resolve="EnumDomain" />
                                      </node>
                                    </node>
                                    <node concept="3clFbS" id="4SLj1$QmS4y" role="3clFbx">
                                      <node concept="3cpWs8" id="4SLj1$QmS4z" role="3cqZAp">
                                        <node concept="3cpWsn" id="4SLj1$QmS4$" role="3cpWs9">
                                          <property role="TrG5h" value="selectedIndex" />
                                          <node concept="10Oyi0" id="4SLj1$QmS4_" role="1tU5fm" />
                                          <node concept="2OqwBi" id="4SLj1$QmSFk" role="33vP2m">
                                            <node concept="1eOMI4" id="4SLj1$QmS4B" role="2Oq$k0">
                                              <node concept="10QFUN" id="4SLj1$QmS4C" role="1eOMHV">
                                                <node concept="37vLTw" id="4SLj1$QmS4D" role="10QFUP">
                                                  <ref role="3cqZAo" node="4SLj1$QmS4i" resolve="input" />
                                                </node>
                                                <node concept="3uibUv" id="4SLj1$QmS4E" role="10QFUM">
                                                  <ref role="3uigEE" to="dxuu:~JComboBox" resolve="JComboBox" />
                                                  <node concept="3qTvmN" id="4SLj1$QmS4F" role="11_B2D" />
                                                </node>
                                              </node>
                                            </node>
                                            <node concept="liA8E" id="4SLj1$QmSFl" role="2OqNvi">
                                              <ref role="37wK5l" to="dxuu:~JComboBox.getSelectedIndex()" resolve="getSelectedIndex" />
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                      <node concept="3clFbJ" id="4SLj1$QmS4G" role="3cqZAp">
                                        <node concept="3eOVzh" id="4SLj1$QmS4H" role="3clFbw">
                                          <node concept="37vLTw" id="4SLj1$QmS4I" role="3uHU7B">
                                            <ref role="3cqZAo" node="4SLj1$QmS4$" resolve="selectedIndex" />
                                          </node>
                                          <node concept="3cmrfG" id="4SLj1$QmS4J" role="3uHU7w">
                                            <property role="3cmrfH" value="0" />
                                          </node>
                                        </node>
                                        <node concept="3clFbS" id="4SLj1$QmS4K" role="3clFbx">
                                          <node concept="YS8fn" id="4SLj1$QmS4L" role="3cqZAp">
                                            <node concept="2ShNRf" id="4SLj1$QmSFm" role="YScLw">
                                              <node concept="1pGfFk" id="4SLj1$QmSRx" role="2ShVmc">
                                                <ref role="37wK5l" to="wyt6:~IllegalArgumentException.&lt;init&gt;(java.lang.String)" resolve="IllegalArgumentException" />
                                                <node concept="3cpWs3" id="4SLj1$QmSRy" role="37wK5m">
                                                  <node concept="3cpWs3" id="4SLj1$QmSRz" role="3uHU7B">
                                                    <node concept="Xl_RD" id="4SLj1$QmSR$" role="3uHU7B">
                                                      <property role="Xl_RC" value="Seleccione un valor para «" />
                                                    </node>
                                                    <node concept="2OqwBi" id="4SLj1$QmTGL" role="3uHU7w">
                                                      <node concept="37vLTw" id="4SLj1$QmTql" role="2Oq$k0">
                                                        <ref role="3cqZAo" node="4SLj1$QmS4e" resolve="a" />
                                                      </node>
                                                      <node concept="liA8E" id="4SLj1$QmTGM" role="2OqNvi">
                                                        <ref role="37wK5l" to="qdam:GujVCSoZRA" resolve="name" />
                                                      </node>
                                                    </node>
                                                  </node>
                                                  <node concept="Xl_RD" id="4SLj1$QmSRA" role="3uHU7w">
                                                    <property role="Xl_RC" value="»." />
                                                  </node>
                                                </node>
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                      <node concept="3cpWs8" id="4SLj1$QmS4S" role="3cqZAp">
                                        <node concept="3cpWsn" id="4SLj1$QmS4T" role="3cpWs9">
                                          <property role="TrG5h" value="v" />
                                          <node concept="3uibUv" id="4SLj1$QmS4U" role="1tU5fm">
                                            <ref role="3uigEE" to="qdam:GujVCSoZNF" resolve="EnumValueSpec" />
                                          </node>
                                          <node concept="2OqwBi" id="4SLj1$QmTt2" role="33vP2m">
                                            <node concept="2OqwBi" id="4SLj1$QmSRU" role="2Oq$k0">
                                              <node concept="1eOMI4" id="4SLj1$QmS4X" role="2Oq$k0">
                                                <node concept="10QFUN" id="4SLj1$QmS4Y" role="1eOMHV">
                                                  <node concept="2OqwBi" id="4SLj1$QmTU4" role="10QFUP">
                                                    <node concept="37vLTw" id="4SLj1$QmTGP" role="2Oq$k0">
                                                      <ref role="3cqZAo" node="4SLj1$QmS4e" resolve="a" />
                                                    </node>
                                                    <node concept="liA8E" id="4SLj1$QmTU5" role="2OqNvi">
                                                      <ref role="37wK5l" to="qdam:GujVCSoZRG" resolve="domain" />
                                                    </node>
                                                  </node>
                                                  <node concept="3uibUv" id="4SLj1$QmS50" role="10QFUM">
                                                    <ref role="3uigEE" to="qdam:GujVCSoZOF" resolve="EnumDomain" />
                                                  </node>
                                                </node>
                                              </node>
                                              <node concept="liA8E" id="4SLj1$QmSRV" role="2OqNvi">
                                                <ref role="37wK5l" to="qdam:GujVCSoZQa" resolve="values" />
                                              </node>
                                            </node>
                                            <node concept="liA8E" id="4SLj1$QmTt3" role="2OqNvi">
                                              <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                                              <node concept="37vLTw" id="4SLj1$QmTt4" role="37wK5m">
                                                <ref role="3cqZAo" node="4SLj1$QmS4$" resolve="selectedIndex" />
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                      <node concept="3clFbF" id="4SLj1$QmS52" role="3cqZAp">
                                        <node concept="2OqwBi" id="4SLj1$QmTwO" role="3clFbG">
                                          <node concept="37vLTw" id="4SLj1$QmSRY" role="2Oq$k0">
                                            <ref role="3cqZAo" node="4SLj1$QmS45" resolve="values" />
                                          </node>
                                          <node concept="liA8E" id="4SLj1$QmTwP" role="2OqNvi">
                                            <ref role="37wK5l" to="33ny:~Map.put(java.lang.Object,java.lang.Object)" resolve="put" />
                                            <node concept="2OqwBi" id="4SLj1$QmTUf" role="37wK5m">
                                              <node concept="37vLTw" id="4SLj1$QmTGT" role="2Oq$k0">
                                                <ref role="3cqZAo" node="4SLj1$QmS4e" resolve="a" />
                                              </node>
                                              <node concept="liA8E" id="4SLj1$QmTUg" role="2OqNvi">
                                                <ref role="37wK5l" to="qdam:GujVCSoZRw" resolve="id" />
                                              </node>
                                            </node>
                                            <node concept="2YIFZM" id="4SLj1$QmTGX" role="37wK5m">
                                              <ref role="1Pybhc" to="qdam:GujVCS$DDg" resolve="AssignedValue" />
                                              <ref role="37wK5l" to="qdam:GujVCS$DEE" resolve="enumeration" />
                                              <node concept="37vLTw" id="4SLj1$QmTGY" role="37wK5m">
                                                <ref role="3cqZAo" node="4SLj1$QmS4T" resolve="v" />
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                  <node concept="3clFbS" id="4SLj1$QmS57" role="3clFbx">
                                    <node concept="3clFbF" id="4SLj1$QmS58" role="3cqZAp">
                                      <node concept="2OqwBi" id="4SLj1$QmT$C" role="3clFbG">
                                        <node concept="37vLTw" id="4SLj1$QmSS5" role="2Oq$k0">
                                          <ref role="3cqZAo" node="4SLj1$QmS45" resolve="values" />
                                        </node>
                                        <node concept="liA8E" id="4SLj1$QmT$D" role="2OqNvi">
                                          <ref role="37wK5l" to="33ny:~Map.put(java.lang.Object,java.lang.Object)" resolve="put" />
                                          <node concept="2OqwBi" id="4SLj1$QmTUq" role="37wK5m">
                                            <node concept="37vLTw" id="4SLj1$QmTH1" role="2Oq$k0">
                                              <ref role="3cqZAo" node="4SLj1$QmS4e" resolve="a" />
                                            </node>
                                            <node concept="liA8E" id="4SLj1$QmTUr" role="2OqNvi">
                                              <ref role="37wK5l" to="qdam:GujVCSoZRw" resolve="id" />
                                            </node>
                                          </node>
                                          <node concept="2YIFZM" id="4SLj1$QmTH5" role="37wK5m">
                                            <ref role="1Pybhc" to="qdam:GujVCS$DDg" resolve="AssignedValue" />
                                            <ref role="37wK5l" to="qdam:GujVCS$DEu" resolve="bool" />
                                            <node concept="3clFbC" id="4SLj1$QmTH6" role="37wK5m">
                                              <node concept="2OqwBi" id="4SLj1$QmTZk" role="3uHU7B">
                                                <node concept="1eOMI4" id="4SLj1$QmTH8" role="2Oq$k0">
                                                  <node concept="10QFUN" id="4SLj1$QmTH9" role="1eOMHV">
                                                    <node concept="37vLTw" id="4SLj1$QmTHa" role="10QFUP">
                                                      <ref role="3cqZAo" node="4SLj1$QmS4i" resolve="input" />
                                                    </node>
                                                    <node concept="3uibUv" id="4SLj1$QmTHb" role="10QFUM">
                                                      <ref role="3uigEE" to="dxuu:~JComboBox" resolve="JComboBox" />
                                                      <node concept="3qTvmN" id="4SLj1$QmTHc" role="11_B2D" />
                                                    </node>
                                                  </node>
                                                </node>
                                                <node concept="liA8E" id="4SLj1$QmTZl" role="2OqNvi">
                                                  <ref role="37wK5l" to="dxuu:~JComboBox.getSelectedIndex()" resolve="getSelectedIndex" />
                                                </node>
                                              </node>
                                              <node concept="3cmrfG" id="4SLj1$QmTHd" role="3uHU7w">
                                                <property role="3cmrfH" value="1" />
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                </node>
                                <node concept="3clFbS" id="4SLj1$QmS5k" role="3clFbx">
                                  <node concept="3cpWs8" id="4SLj1$QmS5l" role="3cqZAp">
                                    <node concept="3cpWsn" id="4SLj1$QmS5m" role="3cpWs9">
                                      <property role="TrG5h" value="value" />
                                      <node concept="3cpWsb" id="4SLj1$QmS5n" role="1tU5fm" />
                                    </node>
                                  </node>
                                  <node concept="3J1_TO" id="4SLj1$QmS5o" role="3cqZAp">
                                    <node concept="3uVAMA" id="4SLj1$QmS5p" role="1zxBo5">
                                      <node concept="3clFbS" id="4SLj1$QmS5q" role="1zc67A">
                                        <node concept="YS8fn" id="4SLj1$QmS5r" role="3cqZAp">
                                          <node concept="2ShNRf" id="4SLj1$QmSSh" role="YScLw">
                                            <node concept="1pGfFk" id="4SLj1$QmT4s" role="2ShVmc">
                                              <ref role="37wK5l" to="wyt6:~IllegalArgumentException.&lt;init&gt;(java.lang.String)" resolve="IllegalArgumentException" />
                                              <node concept="3cpWs3" id="4SLj1$QmT4t" role="37wK5m">
                                                <node concept="3cpWs3" id="4SLj1$QmT4u" role="3uHU7B">
                                                  <node concept="Xl_RD" id="4SLj1$QmT4v" role="3uHU7B">
                                                    <property role="Xl_RC" value="El atributo «" />
                                                  </node>
                                                  <node concept="2OqwBi" id="4SLj1$QmTHn" role="3uHU7w">
                                                    <node concept="37vLTw" id="4SLj1$QmT$Q" role="2Oq$k0">
                                                      <ref role="3cqZAo" node="4SLj1$QmS4e" resolve="a" />
                                                    </node>
                                                    <node concept="liA8E" id="4SLj1$QmTHo" role="2OqNvi">
                                                      <ref role="37wK5l" to="qdam:GujVCSoZRA" resolve="name" />
                                                    </node>
                                                  </node>
                                                </node>
                                                <node concept="Xl_RD" id="4SLj1$QmT4x" role="3uHU7w">
                                                  <property role="Xl_RC" value="» debe contener un entero válido." />
                                                </node>
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                      <node concept="XOnhg" id="4SLj1$QmS5y" role="1zc67B">
                                        <property role="TrG5h" value="ex" />
                                        <node concept="nSUau" id="4SLj1$QmS5z" role="1tU5fm">
                                          <node concept="3uibUv" id="4SLj1$QmS5$" role="nSUat">
                                            <ref role="3uigEE" to="wyt6:~NumberFormatException" resolve="NumberFormatException" />
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                    <node concept="3clFbS" id="4SLj1$QmS5_" role="1zxBo7">
                                      <node concept="3clFbF" id="4SLj1$QmS5A" role="3cqZAp">
                                        <node concept="37vLTI" id="4SLj1$QmS5B" role="3clFbG">
                                          <node concept="37vLTw" id="4SLj1$QmS5C" role="37vLTJ">
                                            <ref role="3cqZAo" node="4SLj1$QmS5m" resolve="value" />
                                          </node>
                                          <node concept="2YIFZM" id="4SLj1$QmT4$" role="37vLTx">
                                            <ref role="1Pybhc" to="wyt6:~Long" resolve="Long" />
                                            <ref role="37wK5l" to="wyt6:~Long.parseLong(java.lang.String)" resolve="parseLong" />
                                            <node concept="2OqwBi" id="4SLj1$QmTJc" role="37wK5m">
                                              <node concept="2OqwBi" id="4SLj1$QmT_i" role="2Oq$k0">
                                                <node concept="1eOMI4" id="4SLj1$QmT4B" role="2Oq$k0">
                                                  <node concept="10QFUN" id="4SLj1$QmT4C" role="1eOMHV">
                                                    <node concept="37vLTw" id="4SLj1$QmT4D" role="10QFUP">
                                                      <ref role="3cqZAo" node="4SLj1$QmS4i" resolve="input" />
                                                    </node>
                                                    <node concept="3uibUv" id="4SLj1$QmT4E" role="10QFUM">
                                                      <ref role="3uigEE" to="dxuu:~JTextField" resolve="JTextField" />
                                                    </node>
                                                  </node>
                                                </node>
                                                <node concept="liA8E" id="4SLj1$QmT_j" role="2OqNvi">
                                                  <ref role="37wK5l" to="r791:~JTextComponent.getText()" resolve="getText" />
                                                </node>
                                              </node>
                                              <node concept="liA8E" id="4SLj1$QmTJd" role="2OqNvi">
                                                <ref role="37wK5l" to="wyt6:~String.trim()" resolve="trim" />
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                  <node concept="3cpWs8" id="4SLj1$QmS5K" role="3cqZAp">
                                    <node concept="3cpWsn" id="4SLj1$QmS5L" role="3cpWs9">
                                      <property role="TrG5h" value="d" />
                                      <node concept="3uibUv" id="4SLj1$QmS5M" role="1tU5fm">
                                        <ref role="3uigEE" to="qdam:GujVCSoXuZ" resolve="ClosedIntegerDomain" />
                                      </node>
                                      <node concept="10QFUN" id="4SLj1$QmS5N" role="33vP2m">
                                        <node concept="2OqwBi" id="4SLj1$QmT_t" role="10QFUP">
                                          <node concept="37vLTw" id="4SLj1$QmT4H" role="2Oq$k0">
                                            <ref role="3cqZAo" node="4SLj1$QmS4e" resolve="a" />
                                          </node>
                                          <node concept="liA8E" id="4SLj1$QmT_u" role="2OqNvi">
                                            <ref role="37wK5l" to="qdam:GujVCSoZRG" resolve="domain" />
                                          </node>
                                        </node>
                                        <node concept="3uibUv" id="4SLj1$QmS5P" role="10QFUM">
                                          <ref role="3uigEE" to="qdam:GujVCSoXuZ" resolve="ClosedIntegerDomain" />
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                  <node concept="3clFbJ" id="4SLj1$QmS5Q" role="3cqZAp">
                                    <node concept="3fqX7Q" id="4SLj1$QmS5R" role="3clFbw">
                                      <node concept="1eOMI4" id="4SLj1$QmS5S" role="3fr31v">
                                        <node concept="2OqwBi" id="4SLj1$QmT_D" role="1eOMHV">
                                          <node concept="37vLTw" id="4SLj1$QmT4L" role="2Oq$k0">
                                            <ref role="3cqZAo" node="4SLj1$QmS5L" resolve="d" />
                                          </node>
                                          <node concept="liA8E" id="4SLj1$QmT_E" role="2OqNvi">
                                            <ref role="37wK5l" to="qdam:GujVCSoXvX" resolve="contains" />
                                            <node concept="37vLTw" id="4SLj1$QmT_F" role="37wK5m">
                                              <ref role="3cqZAo" node="4SLj1$QmS5m" resolve="value" />
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                    <node concept="3clFbS" id="4SLj1$QmS5V" role="3clFbx">
                                      <node concept="YS8fn" id="4SLj1$QmS5W" role="3cqZAp">
                                        <node concept="2ShNRf" id="4SLj1$QmT4O" role="YScLw">
                                          <node concept="1pGfFk" id="4SLj1$QmThv" role="2ShVmc">
                                            <ref role="37wK5l" to="wyt6:~IllegalArgumentException.&lt;init&gt;(java.lang.String)" resolve="IllegalArgumentException" />
                                            <node concept="3cpWs3" id="4SLj1$QmThw" role="37wK5m">
                                              <node concept="3cpWs3" id="4SLj1$QmThx" role="3uHU7B">
                                                <node concept="3cpWs3" id="4SLj1$QmThy" role="3uHU7B">
                                                  <node concept="3cpWs3" id="4SLj1$QmThz" role="3uHU7B">
                                                    <node concept="3cpWs3" id="4SLj1$QmTh$" role="3uHU7B">
                                                      <node concept="3cpWs3" id="4SLj1$QmTh_" role="3uHU7B">
                                                        <node concept="Xl_RD" id="4SLj1$QmThA" role="3uHU7B">
                                                          <property role="Xl_RC" value="El atributo «" />
                                                        </node>
                                                        <node concept="2OqwBi" id="4SLj1$QmTJn" role="3uHU7w">
                                                          <node concept="37vLTw" id="4SLj1$QmT_I" role="2Oq$k0">
                                                            <ref role="3cqZAo" node="4SLj1$QmS4e" resolve="a" />
                                                          </node>
                                                          <node concept="liA8E" id="4SLj1$QmTJo" role="2OqNvi">
                                                            <ref role="37wK5l" to="qdam:GujVCSoZRA" resolve="name" />
                                                          </node>
                                                        </node>
                                                      </node>
                                                      <node concept="Xl_RD" id="4SLj1$QmThC" role="3uHU7w">
                                                        <property role="Xl_RC" value="» debe estar entre " />
                                                      </node>
                                                    </node>
                                                    <node concept="2OqwBi" id="4SLj1$QmTJz" role="3uHU7w">
                                                      <node concept="37vLTw" id="4SLj1$QmT_M" role="2Oq$k0">
                                                        <ref role="3cqZAo" node="4SLj1$QmS5L" resolve="d" />
                                                      </node>
                                                      <node concept="liA8E" id="4SLj1$QmTJ$" role="2OqNvi">
                                                        <ref role="37wK5l" to="qdam:GujVCSoXv_" resolve="minimum" />
                                                      </node>
                                                    </node>
                                                  </node>
                                                  <node concept="Xl_RD" id="4SLj1$QmThE" role="3uHU7w">
                                                    <property role="Xl_RC" value=" y " />
                                                  </node>
                                                </node>
                                                <node concept="2OqwBi" id="4SLj1$QmTJJ" role="3uHU7w">
                                                  <node concept="37vLTw" id="4SLj1$QmT_Q" role="2Oq$k0">
                                                    <ref role="3cqZAo" node="4SLj1$QmS5L" resolve="d" />
                                                  </node>
                                                  <node concept="liA8E" id="4SLj1$QmTJK" role="2OqNvi">
                                                    <ref role="37wK5l" to="qdam:GujVCSoXvF" resolve="maximum" />
                                                  </node>
                                                </node>
                                              </node>
                                              <node concept="Xl_RD" id="4SLj1$QmThG" role="3uHU7w">
                                                <property role="Xl_RC" value="." />
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                  <node concept="3clFbF" id="4SLj1$QmS6b" role="3cqZAp">
                                    <node concept="2OqwBi" id="4SLj1$QmTDB" role="3clFbG">
                                      <node concept="37vLTw" id="4SLj1$QmThJ" role="2Oq$k0">
                                        <ref role="3cqZAo" node="4SLj1$QmS45" resolve="values" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$QmTDC" role="2OqNvi">
                                        <ref role="37wK5l" to="33ny:~Map.put(java.lang.Object,java.lang.Object)" resolve="put" />
                                        <node concept="2OqwBi" id="4SLj1$QmTZv" role="37wK5m">
                                          <node concept="37vLTw" id="4SLj1$QmTJN" role="2Oq$k0">
                                            <ref role="3cqZAo" node="4SLj1$QmS4e" resolve="a" />
                                          </node>
                                          <node concept="liA8E" id="4SLj1$QmTZw" role="2OqNvi">
                                            <ref role="37wK5l" to="qdam:GujVCSoZRw" resolve="id" />
                                          </node>
                                        </node>
                                        <node concept="2YIFZM" id="4SLj1$QmTJR" role="37wK5m">
                                          <ref role="1Pybhc" to="qdam:GujVCS$DDg" resolve="AssignedValue" />
                                          <ref role="37wK5l" to="qdam:GujVCS$DEi" resolve="integer" />
                                          <node concept="37vLTw" id="4SLj1$QmTJS" role="37wK5m">
                                            <ref role="3cqZAo" node="4SLj1$QmS5m" resolve="value" />
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="3cpWs8" id="4SLj1$QmS6g" role="3cqZAp">
                            <node concept="3cpWsn" id="4SLj1$QmS6h" role="3cpWs9">
                              <property role="TrG5h" value="assignment" />
                              <node concept="3uibUv" id="4SLj1$QmS6i" role="1tU5fm">
                                <ref role="3uigEE" to="qdam:GujVCS$GQL" resolve="Assignment" />
                              </node>
                              <node concept="2ShNRf" id="4SLj1$QmThO" role="33vP2m">
                                <node concept="1pGfFk" id="4SLj1$QmThZ" role="2ShVmc">
                                  <ref role="37wK5l" to="qdam:GujVCSCf$B" resolve="Assignment" />
                                  <node concept="37vLTw" id="4SLj1$QmTi0" role="37wK5m">
                                    <ref role="3cqZAo" node="4SLj1$PmYCg" resolve="snapshot" />
                                  </node>
                                  <node concept="37vLTw" id="4SLj1$QmTi1" role="37wK5m">
                                    <ref role="3cqZAo" node="4SLj1$QmS45" resolve="values" />
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="3cpWs8" id="4SLj1$QmS6m" role="3cqZAp">
                            <node concept="3cpWsn" id="4SLj1$QmS6n" role="3cpWs9">
                              <property role="TrG5h" value="result" />
                              <node concept="3uibUv" id="4SLj1$QmS6o" role="1tU5fm">
                                <ref role="3uigEE" to="qdam:GujVCS_8N1" resolve="ClassificationResult" />
                              </node>
                              <node concept="2YIFZM" id="4SLj1$QmTi4" role="33vP2m">
                                <ref role="1Pybhc" to="qdam:GujVCS_kLl" resolve="AssignmentClassifier" />
                                <ref role="37wK5l" to="qdam:GujVCS_kLr" resolve="classify" />
                                <node concept="37vLTw" id="4SLj1$QmTi5" role="37wK5m">
                                  <ref role="3cqZAo" node="4SLj1$PmYCg" resolve="snapshot" />
                                </node>
                                <node concept="37vLTw" id="4SLj1$QmTi6" role="37wK5m">
                                  <ref role="3cqZAo" node="4SLj1$QmS6h" resolve="assignment" />
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="3cpWs8" id="4SLj1$QmS6s" role="3cqZAp">
                            <node concept="3cpWsn" id="4SLj1$QmS6t" role="3cpWs9">
                              <property role="TrG5h" value="kind" />
                              <node concept="3uibUv" id="4SLj1$QmS6u" role="1tU5fm">
                                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                              </node>
                              <node concept="1eOMI4" id="4SLj1$QmS6v" role="33vP2m">
                                <node concept="3K4zz7" id="4SLj1$QmS6w" role="1eOMHV">
                                  <node concept="2OqwBi" id="4SLj1$QmTOh" role="3K4Cdx">
                                    <node concept="2OqwBi" id="4SLj1$QmTDY" role="2Oq$k0">
                                      <node concept="37vLTw" id="4SLj1$QmTih" role="2Oq$k0">
                                        <ref role="3cqZAo" node="4SLj1$QmS6n" resolve="result" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$QmTDZ" role="2OqNvi">
                                        <ref role="37wK5l" to="qdam:GujVCS_8O3" resolve="destinationZoneIds" />
                                      </node>
                                    </node>
                                    <node concept="liA8E" id="4SLj1$QmTOi" role="2OqNvi">
                                      <ref role="37wK5l" to="33ny:~List.isEmpty()" resolve="isEmpty" />
                                    </node>
                                  </node>
                                  <node concept="Xl_RD" id="4SLj1$QmS6z" role="3K4E3e">
                                    <property role="Xl_RC" value="Sin cobertura" />
                                  </node>
                                  <node concept="1eOMI4" id="4SLj1$QmS6_" role="3K4GZi">
                                    <node concept="3K4zz7" id="4SLj1$QmS6A" role="1eOMHV">
                                      <node concept="3clFbC" id="4SLj1$QmS6B" role="3K4Cdx">
                                        <node concept="2OqwBi" id="4SLj1$QmTSF" role="3uHU7B">
                                          <node concept="2OqwBi" id="4SLj1$QmTEi" role="2Oq$k0">
                                            <node concept="37vLTw" id="4SLj1$QmTit" role="2Oq$k0">
                                              <ref role="3cqZAo" node="4SLj1$QmS6n" resolve="result" />
                                            </node>
                                            <node concept="liA8E" id="4SLj1$QmTEj" role="2OqNvi">
                                              <ref role="37wK5l" to="qdam:GujVCS_8O3" resolve="destinationZoneIds" />
                                            </node>
                                          </node>
                                          <node concept="liA8E" id="4SLj1$QmTSG" role="2OqNvi">
                                            <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                                          </node>
                                        </node>
                                        <node concept="3cmrfG" id="4SLj1$QmS6E" role="3uHU7w">
                                          <property role="3cmrfH" value="1" />
                                        </node>
                                      </node>
                                      <node concept="Xl_RD" id="4SLj1$QmS6F" role="3K4E3e">
                                        <property role="Xl_RC" value="Clasificación única" />
                                      </node>
                                      <node concept="Xl_RD" id="4SLj1$QmS6G" role="3K4GZi">
                                        <property role="Xl_RC" value="Conflicto entre destinos" />
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="3clFbF" id="4SLj1$QmS6H" role="3cqZAp">
                            <node concept="2OqwBi" id="4SLj1$QmTEt" role="3clFbG">
                              <node concept="37vLTw" id="4SLj1$QmTix" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$QmOsw" resolve="status" />
                              </node>
                              <node concept="liA8E" id="4SLj1$QmTEu" role="2OqNvi">
                                <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                <node concept="37vLTw" id="4SLj1$QmTEv" role="37wK5m">
                                  <ref role="3cqZAo" node="4SLj1$QmS6t" resolve="kind" />
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="3clFbF" id="4SLj1$QmS6K" role="3cqZAp">
                            <node concept="2OqwBi" id="4SLj1$QmTEP" role="3clFbG">
                              <node concept="37vLTw" id="4SLj1$QmTiA" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$QmOsw" resolve="status" />
                              </node>
                              <node concept="liA8E" id="4SLj1$QmTEQ" role="2OqNvi">
                                <ref role="37wK5l" to="dxuu:~JComponent.setForeground(java.awt.Color)" resolve="setForeground" />
                                <node concept="1rXfSq" id="4SLj1$QmTER" role="37wK5m">
                                  <ref role="37wK5l" node="2sHQDGLFgSt" resolve="statusColor" />
                                  <node concept="3K4zz7" id="4SLj1$QmTES" role="37wK5m">
                                    <node concept="3clFbC" id="4SLj1$QmTET" role="3K4Cdx">
                                      <node concept="2OqwBi" id="4SLj1$QmU5f" role="3uHU7B">
                                        <node concept="2OqwBi" id="4SLj1$QmTZN" role="2Oq$k0">
                                          <node concept="37vLTw" id="4SLj1$QmTSR" role="2Oq$k0">
                                            <ref role="3cqZAo" node="4SLj1$QmS6n" resolve="result" />
                                          </node>
                                          <node concept="liA8E" id="4SLj1$QmTZO" role="2OqNvi">
                                            <ref role="37wK5l" to="qdam:GujVCS_8O3" resolve="destinationZoneIds" />
                                          </node>
                                        </node>
                                        <node concept="liA8E" id="4SLj1$QmU5g" role="2OqNvi">
                                          <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                                        </node>
                                      </node>
                                      <node concept="3cmrfG" id="4SLj1$QmTEW" role="3uHU7w">
                                        <property role="3cmrfH" value="1" />
                                      </node>
                                    </node>
                                    <node concept="Xl_RD" id="4SLj1$QmTEX" role="3K4E3e">
                                      <property role="Xl_RC" value="PROVEN" />
                                    </node>
                                    <node concept="Xl_RD" id="4SLj1$QmTEY" role="3K4GZi">
                                      <property role="Xl_RC" value="REFUTED" />
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="3clFbF" id="4SLj1$QmS6U" role="3cqZAp">
                            <node concept="2OqwBi" id="4SLj1$QmTFk" role="3clFbG">
                              <node concept="37vLTw" id="4SLj1$QmTiM" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$QmOsw" resolve="status" />
                              </node>
                              <node concept="liA8E" id="4SLj1$QmTFl" role="2OqNvi">
                                <ref role="37wK5l" to="dxuu:~JComponent.setFont(java.awt.Font)" resolve="setFont" />
                                <node concept="2OqwBi" id="4SLj1$QmU5H" role="37wK5m">
                                  <node concept="2OqwBi" id="4SLj1$QmU0t" role="2Oq$k0">
                                    <node concept="37vLTw" id="4SLj1$QmTT3" role="2Oq$k0">
                                      <ref role="3cqZAo" node="4SLj1$QmOsw" resolve="status" />
                                    </node>
                                    <node concept="liA8E" id="4SLj1$QmU0u" role="2OqNvi">
                                      <ref role="37wK5l" to="z60i:~Component.getFont()" resolve="getFont" />
                                    </node>
                                  </node>
                                  <node concept="liA8E" id="4SLj1$QmU5I" role="2OqNvi">
                                    <ref role="37wK5l" to="z60i:~Font.deriveFont(int)" resolve="deriveFont" />
                                    <node concept="10M0yZ" id="4SLj1$QmU5J" role="37wK5m">
                                      <ref role="1PxDUh" to="z60i:~Font" resolve="Font" />
                                      <ref role="3cqZAo" to="z60i:~Font.BOLD" resolve="BOLD" />
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="3clFbF" id="4SLj1$QmS6Z" role="3cqZAp">
                            <node concept="2OqwBi" id="4SLj1$QmTFy" role="3clFbG">
                              <node concept="37vLTw" id="4SLj1$QmTiT" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$QmOs_" resolve="rules" />
                              </node>
                              <node concept="liA8E" id="4SLj1$QmTFz" role="2OqNvi">
                                <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                <node concept="3cpWs3" id="4SLj1$QmTF$" role="37wK5m">
                                  <node concept="Xl_RD" id="4SLj1$QmTF_" role="3uHU7B">
                                    <property role="Xl_RC" value="Reglas satisfechas: " />
                                  </node>
                                  <node concept="1rXfSq" id="4SLj1$QmTFA" role="3uHU7w">
                                    <ref role="37wK5l" node="4SLj1$Pjlpk" resolve="ruleNames" />
                                    <node concept="2OqwBi" id="4SLj1$QmU0D" role="37wK5m">
                                      <node concept="37vLTw" id="4SLj1$QmTTa" role="2Oq$k0">
                                        <ref role="3cqZAo" node="4SLj1$QmS6n" resolve="result" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$QmU0E" role="2OqNvi">
                                        <ref role="37wK5l" to="qdam:GujVCS_8NW" resolve="matchedRules" />
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="3clFbF" id="4SLj1$QmS75" role="3cqZAp">
                            <node concept="2OqwBi" id="4SLj1$QmTFL" role="3clFbG">
                              <node concept="37vLTw" id="4SLj1$QmTj1" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$QmOsE" resolve="zones" />
                              </node>
                              <node concept="liA8E" id="4SLj1$QmTFM" role="2OqNvi">
                                <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
                                <node concept="3cpWs3" id="4SLj1$QmTFN" role="37wK5m">
                                  <node concept="Xl_RD" id="4SLj1$QmTFO" role="3uHU7B">
                                    <property role="Xl_RC" value="Destinos distintos: " />
                                  </node>
                                  <node concept="1rXfSq" id="4SLj1$QmTFP" role="3uHU7w">
                                    <ref role="37wK5l" node="4SLj1$PkarJ" resolve="zoneNames" />
                                    <node concept="37vLTw" id="4SLj1$QmTFQ" role="37wK5m">
                                      <ref role="3cqZAo" node="4SLj1$PmYCg" resolve="snapshot" />
                                    </node>
                                    <node concept="2OqwBi" id="4SLj1$QmU0P" role="37wK5m">
                                      <node concept="37vLTw" id="4SLj1$QmTTe" role="2Oq$k0">
                                        <ref role="3cqZAo" node="4SLj1$QmS6n" resolve="result" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$QmU0Q" role="2OqNvi">
                                        <ref role="37wK5l" to="qdam:GujVCS_8O3" resolve="destinationZoneIds" />
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QmOyp" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QmOyo" role="3cpWs9">
            <property role="TrG5h" value="actions" />
            <node concept="3uibUv" id="4SLj1$QmOyq" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QmRD2" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QmRDs" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$QmS7c" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$QmS7v" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~FlowLayout.&lt;init&gt;(int,int,int)" resolve="FlowLayout" />
                    <node concept="10M0yZ" id="4SLj1$QmTja" role="37wK5m">
                      <ref role="1PxDUh" to="z60i:~FlowLayout" resolve="FlowLayout" />
                      <ref role="3cqZAo" to="z60i:~FlowLayout.LEFT" resolve="LEFT" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$QmS7x" role="37wK5m">
                      <property role="3cmrfH" value="6" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$QmS7y" role="37wK5m">
                      <property role="3cmrfH" value="4" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOyw" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmS7X" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmRDz" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QmOyo" resolve="actions" />
            </node>
            <node concept="liA8E" id="4SLj1$QmS7Y" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$QmS7Z" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QmOsd" resolve="classify" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$QmOy$" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$QmOyz" role="3cpWs9">
            <property role="TrG5h" value="compactForm" />
            <node concept="3uibUv" id="4SLj1$QmOy_" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$QmRDA" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QmRE0" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$QmS80" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$QmS8j" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~FlowLayout.&lt;init&gt;(int,int,int)" resolve="FlowLayout" />
                    <node concept="10M0yZ" id="4SLj1$QmTjd" role="37wK5m">
                      <ref role="1PxDUh" to="z60i:~FlowLayout" resolve="FlowLayout" />
                      <ref role="3cqZAo" to="z60i:~FlowLayout.LEFT" resolve="LEFT" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$QmS8l" role="37wK5m">
                      <property role="3cmrfH" value="0" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$QmS8m" role="37wK5m">
                      <property role="3cmrfH" value="0" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOyF" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmS8L" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmRE7" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QmOyz" resolve="compactForm" />
            </node>
            <node concept="liA8E" id="4SLj1$QmS8M" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$QmS8N" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QmOni" resolve="form" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOyI" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmS9e" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmREc" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QmOn4" resolve="content" />
            </node>
            <node concept="liA8E" id="4SLj1$QmS9f" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$QmS9g" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QmOyz" resolve="compactForm" />
              </node>
              <node concept="10M0yZ" id="4SLj1$QmTjg" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOyM" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmS9G" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmREi" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QmOn4" resolve="content" />
            </node>
            <node concept="liA8E" id="4SLj1$QmS9H" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$QmS9I" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QmOyo" resolve="actions" />
              </node>
              <node concept="10M0yZ" id="4SLj1$QmTjj" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOyQ" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmSaa" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmREo" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$QmOn4" resolve="content" />
            </node>
            <node concept="liA8E" id="4SLj1$QmSab" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$QmSac" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QmOsl" resolve="output" />
              </node>
              <node concept="10M0yZ" id="4SLj1$QmTjm" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.SOUTH" resolve="SOUTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOyU" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmSaI" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmREu" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfrc" resolve="simulationPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$QmSaJ" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$QmSaK" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$QmOn4" resolve="content" />
              </node>
              <node concept="10M0yZ" id="4SLj1$QmTjp" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOyY" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmSbh" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmRE$" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfrc" resolve="simulationPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$QmSbi" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.revalidate()" resolve="revalidate" />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$QmOz0" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QmSbM" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$QmREC" role="2Oq$k0">
              <ref role="3cqZAo" node="2sHQDGLkfrc" resolve="simulationPanel" />
            </node>
            <node concept="liA8E" id="4SLj1$QmSbN" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Component.repaint()" resolve="repaint" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PmYMI" role="1B3o_S" />
      <node concept="3cqZAl" id="4SLj1$PmYMJ" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2sHQDGLoM0O" role="jymVt">
      <property role="TrG5h" value="isApplicable" />
      <node concept="37vLTG" id="2sHQDGLoM0P" role="3clF46">
        <property role="TrG5h" value="node" />
        <node concept="3uibUv" id="2sHQDGLoM0Q" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2sHQDGLoM0R" role="3clF47">
        <node concept="3cpWs8" id="2sHQDGLoM0T" role="3cqZAp">
          <node concept="3cpWsn" id="2sHQDGLoM0S" role="3cpWs9">
            <property role="TrG5h" value="current" />
            <node concept="3uibUv" id="2sHQDGLoM0U" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="37vLTw" id="2sHQDGLoM0V" role="33vP2m">
              <ref role="3cqZAo" node="2sHQDGLoM0P" resolve="node" />
            </node>
          </node>
        </node>
        <node concept="2$JKZl" id="2sHQDGLoM1d" role="3cqZAp">
          <node concept="3y3z36" id="2sHQDGLoM0W" role="2$JKZa">
            <node concept="37vLTw" id="2sHQDGLoM0X" role="3uHU7B">
              <ref role="3cqZAo" node="2sHQDGLoM0S" resolve="current" />
            </node>
            <node concept="10Nm6u" id="2sHQDGLoM0Y" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="2sHQDGLoM10" role="2LFqv$">
            <node concept="3clFbJ" id="2sHQDGLoM11" role="3cqZAp">
              <node concept="2OqwBi" id="2sHQDGLoM22" role="3clFbw">
                <node concept="Xl_RD" id="2sHQDGLoM13" role="2Oq$k0">
                  <property role="Xl_RC" value="SortingSystem" />
                </node>
                <node concept="liA8E" id="2sHQDGLoM23" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                  <node concept="2OqwBi" id="2sHQDGLoM3a" role="37wK5m">
                    <node concept="2OqwBi" id="2sHQDGLoM2O" role="2Oq$k0">
                      <node concept="37vLTw" id="2sHQDGLoM2k" role="2Oq$k0">
                        <ref role="3cqZAo" node="2sHQDGLoM0S" resolve="current" />
                      </node>
                      <node concept="liA8E" id="2sHQDGLoM2P" role="2OqNvi">
                        <ref role="37wK5l" to="mhbf:~SNode.getConcept()" resolve="getConcept" />
                      </node>
                    </node>
                    <node concept="liA8E" id="2sHQDGLoM3b" role="2OqNvi">
                      <ref role="37wK5l" to="c17a:~SAbstractConcept.getName()" resolve="getName" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="2sHQDGLoM18" role="3clFbx">
                <node concept="3cpWs6" id="2sHQDGLoM16" role="3cqZAp">
                  <node concept="3clFbT" id="2sHQDGLoM17" role="3cqZAk">
                    <property role="3clFbU" value="true" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2sHQDGLoM19" role="3cqZAp">
              <node concept="37vLTI" id="2sHQDGLoM1a" role="3clFbG">
                <node concept="37vLTw" id="2sHQDGLoM1b" role="37vLTJ">
                  <ref role="3cqZAo" node="2sHQDGLoM0S" resolve="current" />
                </node>
                <node concept="2OqwBi" id="2sHQDGLoM2w" role="37vLTx">
                  <node concept="37vLTw" id="2sHQDGLoM28" role="2Oq$k0">
                    <ref role="3cqZAo" node="2sHQDGLoM0S" resolve="current" />
                  </node>
                  <node concept="liA8E" id="2sHQDGLoM2x" role="2OqNvi">
                    <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="2sHQDGLoM1e" role="3cqZAp">
          <node concept="3clFbT" id="2sHQDGLoM1f" role="3cqZAk" />
        </node>
      </node>
      <node concept="3Tm1VV" id="2sHQDGLoM1g" role="1B3o_S" />
      <node concept="10P_77" id="2sHQDGLoM1h" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="2sHQDGLoM1i" role="jymVt">
      <property role="TrG5h" value="show" />
      <node concept="37vLTG" id="2sHQDGLoM1j" role="3clF46">
        <property role="TrG5h" value="node" />
        <node concept="3uibUv" id="2sHQDGLoM1k" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="2sHQDGLoM1l" role="3clF47">
        <node concept="3clFbF" id="2sHQDGLoM1m" role="3cqZAp">
          <node concept="1rXfSq" id="2sHQDGLoM1n" role="3clFbG">
            <ref role="37wK5l" node="4SLj1$P_pMH" resolve="show" />
            <node concept="10Nm6u" id="2sHQDGLoM1o" role="37wK5m" />
            <node concept="37vLTw" id="2sHQDGLoM1p" role="37wK5m">
              <ref role="3cqZAo" node="2sHQDGLoM1j" resolve="node" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="2sHQDGLoM1q" role="1B3o_S" />
      <node concept="3cqZAl" id="2sHQDGLoM1r" role="3clF45" />
    </node>
    <node concept="312cEg" id="2sHQDGLqM49" role="jymVt">
      <property role="TrG5h" value="repository" />
      <property role="3TUv4t" value="true" />
      <node concept="3uibUv" id="2sHQDGLqM4b" role="1tU5fm">
        <ref role="3uigEE" to="lui2:~SRepository" resolve="SRepository" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLqM4c" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLqM4d" role="jymVt">
      <property role="TrG5h" value="systemName" />
      <property role="3TUv4t" value="true" />
      <node concept="3uibUv" id="2sHQDGLqM4f" role="1tU5fm">
        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLqM4g" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLDYip" role="jymVt">
      <property role="TrG5h" value="coverageStatus" />
      <node concept="3uibUv" id="2sHQDGLDYir" role="1tU5fm">
        <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLDYis" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLDYit" role="jymVt">
      <property role="TrG5h" value="consistencyStatus" />
      <node concept="3uibUv" id="2sHQDGLDYiv" role="1tU5fm">
        <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLDYiw" role="1B3o_S" />
    </node>
    <node concept="312cEg" id="2sHQDGLDYix" role="jymVt">
      <property role="TrG5h" value="determinismStatus" />
      <node concept="3uibUv" id="2sHQDGLDYiz" role="1tU5fm">
        <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
      </node>
      <node concept="3Tm6S6" id="2sHQDGLDYi$" role="1B3o_S" />
    </node>
    <node concept="3clFb_" id="2sHQDGLFgSt" role="jymVt">
      <property role="TrG5h" value="statusColor" />
      <node concept="37vLTG" id="2sHQDGLFgSu" role="3clF46">
        <property role="TrG5h" value="status" />
        <node concept="3uibUv" id="2sHQDGLFgSv" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="3clFbS" id="2sHQDGLFgSw" role="3clF47">
        <node concept="3cpWs8" id="2sHQDGLFgSy" role="3cqZAp">
          <node concept="3cpWsn" id="2sHQDGLFgSx" role="3cpWs9">
            <property role="TrG5h" value="background" />
            <node concept="3uibUv" id="2sHQDGLFgSz" role="1tU5fm">
              <ref role="3uigEE" to="z60i:~Color" resolve="Color" />
            </node>
            <node concept="2YIFZM" id="2sHQDGLFgTS" role="33vP2m">
              <ref role="1Pybhc" to="dxuu:~UIManager" resolve="UIManager" />
              <ref role="37wK5l" to="dxuu:~UIManager.getColor(java.lang.Object)" resolve="getColor" />
              <node concept="Xl_RD" id="2sHQDGLFgTT" role="37wK5m">
                <property role="Xl_RC" value="Panel.background" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2sHQDGLFgSB" role="3cqZAp">
          <node concept="3cpWsn" id="2sHQDGLFgSA" role="3cpWs9">
            <property role="TrG5h" value="dark" />
            <node concept="10P_77" id="2sHQDGLFgSC" role="1tU5fm" />
            <node concept="1Wc70l" id="2sHQDGLFgSD" role="33vP2m">
              <node concept="3y3z36" id="2sHQDGLFgSE" role="3uHU7B">
                <node concept="37vLTw" id="2sHQDGLFgSF" role="3uHU7B">
                  <ref role="3cqZAo" node="2sHQDGLFgSx" resolve="background" />
                </node>
                <node concept="10Nm6u" id="2sHQDGLFgSG" role="3uHU7w" />
              </node>
              <node concept="3eOVzh" id="2sHQDGLFgSH" role="3uHU7w">
                <node concept="FJ1c_" id="2sHQDGLFgSI" role="3uHU7B">
                  <node concept="1eOMI4" id="2sHQDGLFgSO" role="3uHU7B">
                    <node concept="3cpWs3" id="2sHQDGLFgSJ" role="1eOMHV">
                      <node concept="3cpWs3" id="2sHQDGLFgSK" role="3uHU7B">
                        <node concept="2OqwBi" id="2sHQDGLFiJp" role="3uHU7B">
                          <node concept="37vLTw" id="2sHQDGLFgTW" role="2Oq$k0">
                            <ref role="3cqZAo" node="2sHQDGLFgSx" resolve="background" />
                          </node>
                          <node concept="liA8E" id="2sHQDGLFiJq" role="2OqNvi">
                            <ref role="37wK5l" to="z60i:~Color.getRed()" resolve="getRed" />
                          </node>
                        </node>
                        <node concept="2OqwBi" id="2sHQDGLFiJ$" role="3uHU7w">
                          <node concept="37vLTw" id="2sHQDGLFgU0" role="2Oq$k0">
                            <ref role="3cqZAo" node="2sHQDGLFgSx" resolve="background" />
                          </node>
                          <node concept="liA8E" id="2sHQDGLFiJ_" role="2OqNvi">
                            <ref role="37wK5l" to="z60i:~Color.getGreen()" resolve="getGreen" />
                          </node>
                        </node>
                      </node>
                      <node concept="2OqwBi" id="2sHQDGLFiJJ" role="3uHU7w">
                        <node concept="37vLTw" id="2sHQDGLFgU4" role="2Oq$k0">
                          <ref role="3cqZAo" node="2sHQDGLFgSx" resolve="background" />
                        </node>
                        <node concept="liA8E" id="2sHQDGLFiJK" role="2OqNvi">
                          <ref role="37wK5l" to="z60i:~Color.getBlue()" resolve="getBlue" />
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2sHQDGLFgSP" role="3uHU7w">
                    <property role="3cmrfH" value="3" />
                  </node>
                </node>
                <node concept="3cmrfG" id="2sHQDGLFgSQ" role="3uHU7w">
                  <property role="3cmrfH" value="128" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="2sHQDGLFgSR" role="3cqZAp">
          <node concept="2OqwBi" id="2sHQDGLFgUk" role="3clFbw">
            <node concept="Xl_RD" id="2sHQDGLFgST" role="2Oq$k0">
              <property role="Xl_RC" value="PROVEN" />
            </node>
            <node concept="liA8E" id="2sHQDGLFgUl" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
              <node concept="37vLTw" id="2sHQDGLFgUm" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLFgSu" resolve="status" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="2sHQDGLFgSW" role="3clFbx">
            <node concept="3cpWs6" id="2sHQDGLFgSX" role="3cqZAp">
              <node concept="3K4zz7" id="2sHQDGLFgT7" role="3cqZAk">
                <node concept="37vLTw" id="2sHQDGLFgSY" role="3K4Cdx">
                  <ref role="3cqZAo" node="2sHQDGLFgSA" resolve="dark" />
                </node>
                <node concept="2ShNRf" id="2sHQDGLFgUn" role="3K4E3e">
                  <node concept="1pGfFk" id="2sHQDGLFhdJ" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~Color.&lt;init&gt;(int,int,int)" resolve="Color" />
                    <node concept="3cmrfG" id="2sHQDGLFhdK" role="37wK5m">
                      <property role="3cmrfH" value="110" />
                    </node>
                    <node concept="3cmrfG" id="2sHQDGLFhdL" role="37wK5m">
                      <property role="3cmrfH" value="205" />
                    </node>
                    <node concept="3cmrfG" id="2sHQDGLFhdM" role="37wK5m">
                      <property role="3cmrfH" value="145" />
                    </node>
                  </node>
                </node>
                <node concept="2ShNRf" id="2sHQDGLFhdN" role="3K4GZi">
                  <node concept="1pGfFk" id="2sHQDGLFhxb" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~Color.&lt;init&gt;(int,int,int)" resolve="Color" />
                    <node concept="3cmrfG" id="2sHQDGLFhxc" role="37wK5m">
                      <property role="3cmrfH" value="25" />
                    </node>
                    <node concept="3cmrfG" id="2sHQDGLFhxd" role="37wK5m">
                      <property role="3cmrfH" value="120" />
                    </node>
                    <node concept="3cmrfG" id="2sHQDGLFhxe" role="37wK5m">
                      <property role="3cmrfH" value="65" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="2sHQDGLFgT8" role="3cqZAp">
          <node concept="2OqwBi" id="2sHQDGLFhxt" role="3clFbw">
            <node concept="Xl_RD" id="2sHQDGLFgTa" role="2Oq$k0">
              <property role="Xl_RC" value="REFUTED" />
            </node>
            <node concept="liA8E" id="2sHQDGLFhxu" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
              <node concept="37vLTw" id="2sHQDGLFhxv" role="37wK5m">
                <ref role="3cqZAo" node="2sHQDGLFgSu" resolve="status" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="2sHQDGLFgTd" role="3clFbx">
            <node concept="3cpWs6" id="2sHQDGLFgTe" role="3cqZAp">
              <node concept="3K4zz7" id="2sHQDGLFgTo" role="3cqZAk">
                <node concept="37vLTw" id="2sHQDGLFgTf" role="3K4Cdx">
                  <ref role="3cqZAo" node="2sHQDGLFgSA" resolve="dark" />
                </node>
                <node concept="2ShNRf" id="2sHQDGLFhxw" role="3K4E3e">
                  <node concept="1pGfFk" id="2sHQDGLFhOS" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~Color.&lt;init&gt;(int,int,int)" resolve="Color" />
                    <node concept="3cmrfG" id="2sHQDGLFhOT" role="37wK5m">
                      <property role="3cmrfH" value="255" />
                    </node>
                    <node concept="3cmrfG" id="2sHQDGLFhOU" role="37wK5m">
                      <property role="3cmrfH" value="125" />
                    </node>
                    <node concept="3cmrfG" id="2sHQDGLFhOV" role="37wK5m">
                      <property role="3cmrfH" value="130" />
                    </node>
                  </node>
                </node>
                <node concept="2ShNRf" id="2sHQDGLFhOW" role="3K4GZi">
                  <node concept="1pGfFk" id="2sHQDGLFi8k" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~Color.&lt;init&gt;(int,int,int)" resolve="Color" />
                    <node concept="3cmrfG" id="2sHQDGLFi8l" role="37wK5m">
                      <property role="3cmrfH" value="175" />
                    </node>
                    <node concept="3cmrfG" id="2sHQDGLFi8m" role="37wK5m">
                      <property role="3cmrfH" value="45" />
                    </node>
                    <node concept="3cmrfG" id="2sHQDGLFi8n" role="37wK5m">
                      <property role="3cmrfH" value="45" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="2sHQDGLFgTp" role="3cqZAp">
          <node concept="3K4zz7" id="2sHQDGLFgTz" role="3cqZAk">
            <node concept="37vLTw" id="2sHQDGLFgTq" role="3K4Cdx">
              <ref role="3cqZAo" node="2sHQDGLFgSA" resolve="dark" />
            </node>
            <node concept="2ShNRf" id="2sHQDGLFi8o" role="3K4E3e">
              <node concept="1pGfFk" id="2sHQDGLFirK" role="2ShVmc">
                <ref role="37wK5l" to="z60i:~Color.&lt;init&gt;(int,int,int)" resolve="Color" />
                <node concept="3cmrfG" id="2sHQDGLFirL" role="37wK5m">
                  <property role="3cmrfH" value="190" />
                </node>
                <node concept="3cmrfG" id="2sHQDGLFirM" role="37wK5m">
                  <property role="3cmrfH" value="190" />
                </node>
                <node concept="3cmrfG" id="2sHQDGLFirN" role="37wK5m">
                  <property role="3cmrfH" value="190" />
                </node>
              </node>
            </node>
            <node concept="2ShNRf" id="2sHQDGLFirO" role="3K4GZi">
              <node concept="1pGfFk" id="2sHQDGLFiJc" role="2ShVmc">
                <ref role="37wK5l" to="z60i:~Color.&lt;init&gt;(int,int,int)" resolve="Color" />
                <node concept="3cmrfG" id="2sHQDGLFiJd" role="37wK5m">
                  <property role="3cmrfH" value="90" />
                </node>
                <node concept="3cmrfG" id="2sHQDGLFiJe" role="37wK5m">
                  <property role="3cmrfH" value="90" />
                </node>
                <node concept="3cmrfG" id="2sHQDGLFiJf" role="37wK5m">
                  <property role="3cmrfH" value="90" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2sHQDGLFgT$" role="1B3o_S" />
      <node concept="3uibUv" id="2sHQDGLFgT_" role="3clF45">
        <ref role="3uigEE" to="z60i:~Color" resolve="Color" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$PdNTN" role="jymVt">
      <property role="TrG5h" value="updatePropertyStatus" />
      <node concept="37vLTG" id="4SLj1$PdNTO" role="3clF46">
        <property role="TrG5h" value="label" />
        <node concept="3uibUv" id="4SLj1$PdNTP" role="1tU5fm">
          <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$PdNTQ" role="3clF46">
        <property role="TrG5h" value="title" />
        <node concept="3uibUv" id="4SLj1$PdNTR" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$PdNTS" role="3clF46">
        <property role="TrG5h" value="value" />
        <node concept="3uibUv" id="4SLj1$PdNTT" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$PdNTU" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$PdNTW" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PdNTV" role="3cpWs9">
            <property role="TrG5h" value="status" />
            <node concept="3uibUv" id="4SLj1$PdNTX" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="2YIFZM" id="4SLj1$PdNUK" role="33vP2m">
              <ref role="1Pybhc" to="wyt6:~String" resolve="String" />
              <ref role="37wK5l" to="wyt6:~String.valueOf(java.lang.Object)" resolve="valueOf" />
              <node concept="37vLTw" id="4SLj1$PdNUL" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PdNTS" resolve="value" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PdNU0" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PdNVk" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PdNUO" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PdNTO" resolve="label" />
            </node>
            <node concept="liA8E" id="4SLj1$PdNVl" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JLabel.setText(java.lang.String)" resolve="setText" />
              <node concept="3cpWs3" id="4SLj1$PdNVm" role="37wK5m">
                <node concept="3cpWs3" id="4SLj1$PdNVn" role="3uHU7B">
                  <node concept="37vLTw" id="4SLj1$PdNVo" role="3uHU7B">
                    <ref role="3cqZAo" node="4SLj1$PdNTQ" resolve="title" />
                  </node>
                  <node concept="Xl_RD" id="4SLj1$PdNVp" role="3uHU7w">
                    <property role="Xl_RC" value=": " />
                  </node>
                </node>
                <node concept="1rXfSq" id="4SLj1$PdNVq" role="3uHU7w">
                  <ref role="37wK5l" node="4SLj1$P50nx" resolve="propertyLabel" />
                  <node concept="37vLTw" id="4SLj1$PdNVr" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$PdNTV" resolve="status" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PdNU8" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PdNVN" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PdNUY" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PdNTO" resolve="label" />
            </node>
            <node concept="liA8E" id="4SLj1$PdNVO" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setToolTipText(java.lang.String)" resolve="setToolTipText" />
              <node concept="3cpWs3" id="4SLj1$PdNVP" role="37wK5m">
                <node concept="3cpWs3" id="4SLj1$PdNVQ" role="3uHU7B">
                  <node concept="37vLTw" id="4SLj1$PdNVR" role="3uHU7B">
                    <ref role="3cqZAo" node="4SLj1$PdNTQ" resolve="title" />
                  </node>
                  <node concept="Xl_RD" id="4SLj1$PdNVS" role="3uHU7w">
                    <property role="Xl_RC" value=" — " />
                  </node>
                </node>
                <node concept="1rXfSq" id="4SLj1$PdNVT" role="3uHU7w">
                  <ref role="37wK5l" node="4SLj1$P50nx" resolve="propertyLabel" />
                  <node concept="37vLTw" id="4SLj1$PdNVU" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$PdNTV" resolve="status" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PdNUg" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PdNWf" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PdNV8" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PdNTO" resolve="label" />
            </node>
            <node concept="liA8E" id="4SLj1$PdNWg" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setForeground(java.awt.Color)" resolve="setForeground" />
              <node concept="1rXfSq" id="4SLj1$PdNWh" role="37wK5m">
                <ref role="37wK5l" node="2sHQDGLFgSt" resolve="statusColor" />
                <node concept="37vLTw" id="4SLj1$PdNWi" role="37wK5m">
                  <ref role="3cqZAo" node="4SLj1$PdNTV" resolve="status" />
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PdNUk" role="1B3o_S" />
      <node concept="3cqZAl" id="4SLj1$PdNUl" role="3clF45" />
    </node>
    <node concept="3clFb_" id="4SLj1$P50mq" role="jymVt">
      <property role="TrG5h" value="percentOf" />
      <node concept="37vLTG" id="4SLj1$P50mr" role="3clF46">
        <property role="TrG5h" value="value" />
        <node concept="3uibUv" id="4SLj1$P50ms" role="1tU5fm">
          <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$P50mt" role="3clF46">
        <property role="TrG5h" value="denominator" />
        <node concept="3uibUv" id="4SLj1$P50mu" role="1tU5fm">
          <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$PWpzz" role="3clF47">
        <node concept="3clFbJ" id="4SLj1$PWpza" role="3cqZAp">
          <node concept="3clFbC" id="4SLj1$PWpzb" role="3clFbw">
            <node concept="2OqwBi" id="4SLj1$PWqSy" role="3uHU7B">
              <node concept="37vLTw" id="4SLj1$PWp$6" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$P50mt" resolve="denominator" />
              </node>
              <node concept="liA8E" id="4SLj1$PWqSz" role="2OqNvi">
                <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
              </node>
            </node>
            <node concept="3cmrfG" id="4SLj1$PWpzd" role="3uHU7w">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$PWpzf" role="3clFbx">
            <node concept="3cpWs6" id="4SLj1$PWpzg" role="3cqZAp">
              <node concept="Xl_RD" id="4SLj1$PWpzh" role="3cqZAk">
                <property role="Xl_RC" value="0,0 %" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$PWpzi" role="3cqZAp">
          <node concept="3cpWs3" id="4SLj1$PWpzj" role="3cqZAk">
            <node concept="2OqwBi" id="4SLj1$PWqWC" role="3uHU7B">
              <node concept="2OqwBi" id="4SLj1$PWqVl" role="2Oq$k0">
                <node concept="2OqwBi" id="4SLj1$PWqU3" role="2Oq$k0">
                  <node concept="2OqwBi" id="4SLj1$PWqT8" role="2Oq$k0">
                    <node concept="2ShNRf" id="4SLj1$PWp$C" role="2Oq$k0">
                      <node concept="1pGfFk" id="4SLj1$PWpQM" role="2ShVmc">
                        <ref role="37wK5l" to="xlxw:~BigDecimal.&lt;init&gt;(java.math.BigInteger)" resolve="BigDecimal" />
                        <node concept="37vLTw" id="4SLj1$PWpQN" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$P50mr" resolve="value" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="4SLj1$PWqT9" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigDecimal.multiply(java.math.BigDecimal)" resolve="multiply" />
                      <node concept="2ShNRf" id="4SLj1$PWqTa" role="37wK5m">
                        <node concept="1pGfFk" id="4SLj1$PWqTb" role="2ShVmc">
                          <ref role="37wK5l" to="xlxw:~BigDecimal.&lt;init&gt;(java.lang.String)" resolve="BigDecimal" />
                          <node concept="Xl_RD" id="4SLj1$PWqTc" role="37wK5m">
                            <property role="Xl_RC" value="100" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="liA8E" id="4SLj1$PWqU4" role="2OqNvi">
                    <ref role="37wK5l" to="xlxw:~BigDecimal.divide(java.math.BigDecimal,int,java.math.RoundingMode)" resolve="divide" />
                    <node concept="2ShNRf" id="4SLj1$PWqU5" role="37wK5m">
                      <node concept="1pGfFk" id="4SLj1$PWqU6" role="2ShVmc">
                        <ref role="37wK5l" to="xlxw:~BigDecimal.&lt;init&gt;(java.math.BigInteger)" resolve="BigDecimal" />
                        <node concept="37vLTw" id="4SLj1$PWqU7" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$P50mt" resolve="denominator" />
                        </node>
                      </node>
                    </node>
                    <node concept="3cmrfG" id="4SLj1$PWqU8" role="37wK5m">
                      <property role="3cmrfH" value="1" />
                    </node>
                    <node concept="Rm8GO" id="4SLj1$PWqU9" role="37wK5m">
                      <ref role="1Px2BO" to="xlxw:~RoundingMode" resolve="RoundingMode" />
                      <ref role="Rm8GQ" to="xlxw:~RoundingMode.HALF_UP" resolve="HALF_UP" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$PWqVm" role="2OqNvi">
                  <ref role="37wK5l" to="xlxw:~BigDecimal.toPlainString()" resolve="toPlainString" />
                </node>
              </node>
              <node concept="liA8E" id="4SLj1$PWqWD" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.replace(char,char)" resolve="replace" />
                <node concept="1Xhbcc" id="4SLj1$PWqWE" role="37wK5m">
                  <property role="1XhdNS" value="." />
                </node>
                <node concept="1Xhbcc" id="4SLj1$PWqWF" role="37wK5m">
                  <property role="1XhdNS" value="," />
                </node>
              </node>
            </node>
            <node concept="Xl_RD" id="4SLj1$PWpzy" role="3uHU7w">
              <property role="Xl_RC" value=" %" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$P50mQ" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$P50mR" role="3clF45">
        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$P50mS" role="jymVt">
      <property role="TrG5h" value="completionLabel" />
      <node concept="37vLTG" id="4SLj1$P50mT" role="3clF46">
        <property role="TrG5h" value="reason" />
        <node concept="3uibUv" id="4SLj1$P50mU" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSESvC" resolve="SortingReasoner.CompletionReason" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$P50mV" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$P50mX" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$P50mW" role="3cpWs9">
            <property role="TrG5h" value="value" />
            <node concept="3uibUv" id="4SLj1$P50mY" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="2YIFZM" id="4SLj1$P51Hk" role="33vP2m">
              <ref role="1Pybhc" to="wyt6:~String" resolve="String" />
              <ref role="37wK5l" to="wyt6:~String.valueOf(java.lang.Object)" resolve="valueOf" />
              <node concept="37vLTw" id="4SLj1$P51Hl" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$P50mT" resolve="reason" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$P50n1" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$P51H$" role="3clFbw">
            <node concept="Xl_RD" id="4SLj1$P50n3" role="2Oq$k0">
              <property role="Xl_RC" value="COMPLETE" />
            </node>
            <node concept="liA8E" id="4SLj1$P51H_" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
              <node concept="37vLTw" id="4SLj1$P51HA" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$P50mW" resolve="value" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$P50n7" role="3clFbx">
            <node concept="3cpWs6" id="4SLj1$P50n5" role="3cqZAp">
              <node concept="Xl_RD" id="4SLj1$P50n6" role="3cqZAk">
                <property role="Xl_RC" value="Completo" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$P50n8" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$P51HP" role="3clFbw">
            <node concept="Xl_RD" id="4SLj1$P50na" role="2Oq$k0">
              <property role="Xl_RC" value="ASSIGNMENT_BUDGET" />
            </node>
            <node concept="liA8E" id="4SLj1$P51HQ" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
              <node concept="37vLTw" id="4SLj1$P51HR" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$P50mW" resolve="value" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$P50ne" role="3clFbx">
            <node concept="3cpWs6" id="4SLj1$P50nc" role="3cqZAp">
              <node concept="Xl_RD" id="4SLj1$P50nd" role="3cqZAk">
                <property role="Xl_RC" value="Límite de asignaciones alcanzado" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$P50nf" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$P51I6" role="3clFbw">
            <node concept="Xl_RD" id="4SLj1$P50nh" role="2Oq$k0">
              <property role="Xl_RC" value="CANCELLED" />
            </node>
            <node concept="liA8E" id="4SLj1$P51I7" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
              <node concept="37vLTw" id="4SLj1$P51I8" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$P50mW" resolve="value" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$P50nl" role="3clFbx">
            <node concept="3cpWs6" id="4SLj1$P50nj" role="3cqZAp">
              <node concept="Xl_RD" id="4SLj1$P50nk" role="3cqZAk">
                <property role="Xl_RC" value="Cancelado" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$P50nm" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$P51In" role="3clFbw">
            <node concept="Xl_RD" id="4SLj1$P50no" role="2Oq$k0">
              <property role="Xl_RC" value="TIME_LIMIT" />
            </node>
            <node concept="liA8E" id="4SLj1$P51Io" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
              <node concept="37vLTw" id="4SLj1$P51Ip" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$P50mW" resolve="value" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$P50ns" role="3clFbx">
            <node concept="3cpWs6" id="4SLj1$P50nq" role="3cqZAp">
              <node concept="Xl_RD" id="4SLj1$P50nr" role="3cqZAk">
                <property role="Xl_RC" value="Límite de tiempo alcanzado" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$P50nt" role="3cqZAp">
          <node concept="37vLTw" id="4SLj1$P50nu" role="3cqZAk">
            <ref role="3cqZAo" node="4SLj1$P50mW" resolve="value" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$P50nv" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$P50nw" role="3clF45">
        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$P50nx" role="jymVt">
      <property role="TrG5h" value="propertyLabel" />
      <node concept="37vLTG" id="4SLj1$P50ny" role="3clF46">
        <property role="TrG5h" value="value" />
        <node concept="3uibUv" id="4SLj1$P50nz" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$P50n$" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$P50nA" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$P50n_" role="3cpWs9">
            <property role="TrG5h" value="state" />
            <node concept="3uibUv" id="4SLj1$P50nB" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="2YIFZM" id="4SLj1$P51Is" role="33vP2m">
              <ref role="1Pybhc" to="wyt6:~String" resolve="String" />
              <ref role="37wK5l" to="wyt6:~String.valueOf(java.lang.Object)" resolve="valueOf" />
              <node concept="37vLTw" id="4SLj1$P51It" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$P50ny" resolve="value" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$P50nE" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$P51IG" role="3clFbw">
            <node concept="Xl_RD" id="4SLj1$P50nG" role="2Oq$k0">
              <property role="Xl_RC" value="PROVEN" />
            </node>
            <node concept="liA8E" id="4SLj1$P51IH" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
              <node concept="37vLTw" id="4SLj1$P51II" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$P50n_" resolve="state" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$P50nK" role="3clFbx">
            <node concept="3cpWs6" id="4SLj1$P50nI" role="3cqZAp">
              <node concept="Xl_RD" id="4SLj1$P50nJ" role="3cqZAk">
                <property role="Xl_RC" value="Demostrada" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$P50nL" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$P51IX" role="3clFbw">
            <node concept="Xl_RD" id="4SLj1$P50nN" role="2Oq$k0">
              <property role="Xl_RC" value="REFUTED" />
            </node>
            <node concept="liA8E" id="4SLj1$P51IY" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
              <node concept="37vLTw" id="4SLj1$P51IZ" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$P50n_" resolve="state" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$P50nR" role="3clFbx">
            <node concept="3cpWs6" id="4SLj1$P50nP" role="3cqZAp">
              <node concept="Xl_RD" id="4SLj1$P50nQ" role="3cqZAk">
                <property role="Xl_RC" value="Refutada" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$P50nS" role="3cqZAp">
          <node concept="Xl_RD" id="4SLj1$P50nT" role="3cqZAk">
            <property role="Xl_RC" value="Indeterminada" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$P50nU" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$P50nV" role="3clF45">
        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$P6upL" role="jymVt">
      <property role="TrG5h" value="addMetric" />
      <node concept="37vLTG" id="4SLj1$P6upM" role="3clF46">
        <property role="TrG5h" value="panel" />
        <node concept="3uibUv" id="4SLj1$P6upN" role="1tU5fm">
          <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$P6upO" role="3clF46">
        <property role="TrG5h" value="title" />
        <node concept="3uibUv" id="4SLj1$P6upP" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$P6upQ" role="3clF46">
        <property role="TrG5h" value="value" />
        <node concept="3uibUv" id="4SLj1$P6upR" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$POKxD" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$POKwl" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$POKwk" role="3cpWs9">
            <property role="TrG5h" value="card" />
            <node concept="3uibUv" id="4SLj1$POKwm" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$POKxU" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$POKyk" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="4SLj1$POK$g" role="37wK5m">
                  <node concept="1pGfFk" id="4SLj1$POK$s" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                    <node concept="3cmrfG" id="4SLj1$POK$t" role="37wK5m">
                      <property role="3cmrfH" value="4" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$POK$u" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$POKws" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$POKwr" role="3cpWs9">
            <property role="TrG5h" value="border" />
            <node concept="3uibUv" id="4SLj1$POKwt" role="1tU5fm">
              <ref role="3uigEE" to="z60i:~Color" resolve="Color" />
            </node>
            <node concept="2YIFZM" id="4SLj1$POKyq" role="33vP2m">
              <ref role="1Pybhc" to="dxuu:~UIManager" resolve="UIManager" />
              <ref role="37wK5l" to="dxuu:~UIManager.getColor(java.lang.Object)" resolve="getColor" />
              <node concept="Xl_RD" id="4SLj1$POKyr" role="37wK5m">
                <property role="Xl_RC" value="Component.borderColor" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$POKww" role="3cqZAp">
          <node concept="3clFbC" id="4SLj1$POKwx" role="3clFbw">
            <node concept="37vLTw" id="4SLj1$POKwy" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$POKwr" resolve="border" />
            </node>
            <node concept="10Nm6u" id="4SLj1$POKwz" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="4SLj1$POKw_" role="3clFbx">
            <node concept="3clFbF" id="4SLj1$POKwA" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$POKwB" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$POKwC" role="37vLTJ">
                  <ref role="3cqZAo" node="4SLj1$POKwr" resolve="border" />
                </node>
                <node concept="2YIFZM" id="4SLj1$POKyu" role="37vLTx">
                  <ref role="1Pybhc" to="dxuu:~UIManager" resolve="UIManager" />
                  <ref role="37wK5l" to="dxuu:~UIManager.getColor(java.lang.Object)" resolve="getColor" />
                  <node concept="Xl_RD" id="4SLj1$POKyv" role="37wK5m">
                    <property role="Xl_RC" value="Panel.foreground" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$POKwF" role="3cqZAp">
          <node concept="3clFbC" id="4SLj1$POKwG" role="3clFbw">
            <node concept="37vLTw" id="4SLj1$POKwH" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$POKwr" resolve="border" />
            </node>
            <node concept="10Nm6u" id="4SLj1$POKwI" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="4SLj1$POKwK" role="3clFbx">
            <node concept="3clFbF" id="4SLj1$POKwL" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$POKwM" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$POKwN" role="37vLTJ">
                  <ref role="3cqZAo" node="4SLj1$POKwr" resolve="border" />
                </node>
                <node concept="2OqwBi" id="4SLj1$POK_1" role="37vLTx">
                  <node concept="2ShNRf" id="4SLj1$POKyC" role="2Oq$k0">
                    <node concept="1pGfFk" id="4SLj1$POKyJ" role="2ShVmc">
                      <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;()" resolve="JLabel" />
                    </node>
                  </node>
                  <node concept="liA8E" id="4SLj1$POK_2" role="2OqNvi">
                    <ref role="37wK5l" to="z60i:~Component.getForeground()" resolve="getForeground" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$POKwQ" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$POK_m" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$POKyM" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$POKwk" resolve="card" />
            </node>
            <node concept="liA8E" id="4SLj1$POK_n" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="4SLj1$POKBH" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createCompoundBorder(javax.swing.border.Border,javax.swing.border.Border)" resolve="createCompoundBorder" />
                <node concept="2YIFZM" id="4SLj1$POKCc" role="37wK5m">
                  <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                  <ref role="37wK5l" to="dxuu:~BorderFactory.createLineBorder(java.awt.Color)" resolve="createLineBorder" />
                  <node concept="37vLTw" id="4SLj1$POKCd" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$POKwr" resolve="border" />
                  </node>
                </node>
                <node concept="2YIFZM" id="4SLj1$POKCg" role="37wK5m">
                  <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                  <ref role="37wK5l" to="dxuu:~BorderFactory.createEmptyBorder(int,int,int,int)" resolve="createEmptyBorder" />
                  <node concept="3cmrfG" id="4SLj1$POKCh" role="37wK5m">
                    <property role="3cmrfH" value="10" />
                  </node>
                  <node concept="3cmrfG" id="4SLj1$POKCi" role="37wK5m">
                    <property role="3cmrfH" value="12" />
                  </node>
                  <node concept="3cmrfG" id="4SLj1$POKCj" role="37wK5m">
                    <property role="3cmrfH" value="10" />
                  </node>
                  <node concept="3cmrfG" id="4SLj1$POKCk" role="37wK5m">
                    <property role="3cmrfH" value="12" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$POKx1" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$POKx0" role="3cpWs9">
            <property role="TrG5h" value="caption" />
            <node concept="3uibUv" id="4SLj1$POKx2" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$POKyW" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$POKzj" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                <node concept="37vLTw" id="4SLj1$POKzk" role="37wK5m">
                  <ref role="3cqZAo" node="4SLj1$P6upO" resolve="title" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$POKx6" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$POKx5" role="3cpWs9">
            <property role="TrG5h" value="foreground" />
            <node concept="3uibUv" id="4SLj1$POKx7" role="1tU5fm">
              <ref role="3uigEE" to="z60i:~Color" resolve="Color" />
            </node>
            <node concept="2YIFZM" id="4SLj1$POKzn" role="33vP2m">
              <ref role="1Pybhc" to="dxuu:~UIManager" resolve="UIManager" />
              <ref role="37wK5l" to="dxuu:~UIManager.getColor(java.lang.Object)" resolve="getColor" />
              <node concept="Xl_RD" id="4SLj1$POKzo" role="37wK5m">
                <property role="Xl_RC" value="Label.foreground" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$POKxa" role="3cqZAp">
          <node concept="3y3z36" id="4SLj1$POKxb" role="3clFbw">
            <node concept="37vLTw" id="4SLj1$POKxc" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$POKx5" resolve="foreground" />
            </node>
            <node concept="10Nm6u" id="4SLj1$POKxd" role="3uHU7w" />
          </node>
          <node concept="3clFbS" id="4SLj1$POKxf" role="3clFbx">
            <node concept="3clFbF" id="4SLj1$POKxg" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$POK_P" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$POKzr" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$POKx0" resolve="caption" />
                </node>
                <node concept="liA8E" id="4SLj1$POK_Q" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setForeground(java.awt.Color)" resolve="setForeground" />
                  <node concept="37vLTw" id="4SLj1$POK_R" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$POKx5" resolve="foreground" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$POKxk" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$POKxj" role="3cpWs9">
            <property role="TrG5h" value="number" />
            <node concept="3uibUv" id="4SLj1$POKxl" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$POKzu" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$POKzP" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                <node concept="37vLTw" id="4SLj1$POKzQ" role="37wK5m">
                  <ref role="3cqZAo" node="4SLj1$P6upQ" resolve="value" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$POKxo" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$POKAd" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$POKzT" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$POKxj" resolve="number" />
            </node>
            <node concept="liA8E" id="4SLj1$POKAe" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setFont(java.awt.Font)" resolve="setFont" />
              <node concept="2OqwBi" id="4SLj1$POKDr" role="37wK5m">
                <node concept="2OqwBi" id="4SLj1$POKCX" role="2Oq$k0">
                  <node concept="37vLTw" id="4SLj1$POKBZ" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$POKxj" resolve="number" />
                  </node>
                  <node concept="liA8E" id="4SLj1$POKCY" role="2OqNvi">
                    <ref role="37wK5l" to="z60i:~Component.getFont()" resolve="getFont" />
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$POKDs" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Font.deriveFont(int,float)" resolve="deriveFont" />
                  <node concept="10M0yZ" id="4SLj1$POKDt" role="37wK5m">
                    <ref role="1PxDUh" to="z60i:~Font" resolve="Font" />
                    <ref role="3cqZAo" to="z60i:~Font.BOLD" resolve="BOLD" />
                  </node>
                  <node concept="2$xPTn" id="4SLj1$POKDv" role="37wK5m">
                    <property role="2$xPTl" value="22.0f" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$POKxu" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$POKAH" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$POK$1" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$POKwk" resolve="card" />
            </node>
            <node concept="liA8E" id="4SLj1$POKAI" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$POKAJ" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$POKx0" resolve="caption" />
              </node>
              <node concept="10M0yZ" id="4SLj1$POKC6" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$POKxy" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$POKBb" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$POK$7" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$POKwk" resolve="card" />
            </node>
            <node concept="liA8E" id="4SLj1$POKBc" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$POKBd" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$POKxj" resolve="number" />
              </node>
              <node concept="10M0yZ" id="4SLj1$POKC9" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$POKxA" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$POKBC" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$POK$d" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$P6upM" resolve="panel" />
            </node>
            <node concept="liA8E" id="4SLj1$POKBD" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="37vLTw" id="4SLj1$POKBE" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$POKwk" resolve="card" />
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$P6uqS" role="1B3o_S" />
      <node concept="3cqZAl" id="4SLj1$P6uqT" role="3clF45" />
    </node>
    <node concept="3clFb_" id="4SLj1$Pl1rZ" role="jymVt">
      <property role="TrG5h" value="appendWitnessRows" />
      <node concept="37vLTG" id="4SLj1$Pl1s0" role="3clF46">
        <property role="TrG5h" value="model" />
        <node concept="3uibUv" id="4SLj1$Pl1s1" role="1tU5fm">
          <ref role="3uigEE" to="c8ee:~DefaultTableModel" resolve="DefaultTableModel" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$Pl1s2" role="3clF46">
        <property role="TrG5h" value="r" />
        <node concept="3uibUv" id="4SLj1$Pl1s3" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$Pl1s4" role="3clF46">
        <property role="TrG5h" value="kind" />
        <node concept="3uibUv" id="4SLj1$Pl1s5" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$Pl1s6" role="3clF46">
        <property role="TrG5h" value="witnesses" />
        <node concept="3uibUv" id="4SLj1$Pl1s7" role="1tU5fm">
          <ref role="3uigEE" to="33ny:~List" resolve="List" />
          <node concept="3uibUv" id="4SLj1$Pl1s8" role="11_B2D">
            <ref role="3uigEE" to="qdam:GujVCSESyE" resolve="SortingReasoner.Witness" />
          </node>
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$PXj0I" role="3clF47">
        <node concept="1DcWWT" id="4SLj1$PXiZU" role="3cqZAp">
          <node concept="37vLTw" id="4SLj1$PXj0H" role="1DdaDG">
            <ref role="3cqZAo" node="4SLj1$Pl1s6" resolve="witnesses" />
          </node>
          <node concept="3cpWsn" id="4SLj1$PXj0E" role="1Duv9x">
            <property role="TrG5h" value="w" />
            <node concept="3uibUv" id="4SLj1$PXj0G" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSESyE" resolve="SortingReasoner.Witness" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$PXiZW" role="2LFqv$">
            <node concept="3cpWs8" id="4SLj1$PXiZY" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$PXiZX" role="3cpWs9">
                <property role="TrG5h" value="values" />
                <node concept="3uibUv" id="4SLj1$PXiZZ" role="1tU5fm">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
                <node concept="Xl_RD" id="4SLj1$PXj00" role="33vP2m">
                  <property role="Xl_RC" value="" />
                </node>
              </node>
            </node>
            <node concept="1DcWWT" id="4SLj1$PXj01" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$PXj3V" role="1DdaDG">
                <node concept="2OqwBi" id="4SLj1$PXj2q" role="2Oq$k0">
                  <node concept="37vLTw" id="4SLj1$PXj1x" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$Pl1s2" resolve="r" />
                  </node>
                  <node concept="liA8E" id="4SLj1$PXj2r" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSESDz" resolve="snapshot" />
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$PXj3W" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSpVqD" resolve="attributes" />
                </node>
              </node>
              <node concept="3cpWsn" id="4SLj1$PXj0p" role="1Duv9x">
                <property role="TrG5h" value="a" />
                <node concept="3uibUv" id="4SLj1$PXj0r" role="1tU5fm">
                  <ref role="3uigEE" to="qdam:GujVCSoZQo" resolve="AttributeDeclaration" />
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$PXj03" role="2LFqv$">
                <node concept="3clFbJ" id="4SLj1$PXj04" role="3cqZAp">
                  <node concept="3eOSWO" id="4SLj1$PXj05" role="3clFbw">
                    <node concept="2OqwBi" id="4SLj1$PXj2E" role="3uHU7B">
                      <node concept="37vLTw" id="4SLj1$PXj1_" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$PXiZX" resolve="values" />
                      </node>
                      <node concept="liA8E" id="4SLj1$PXj2F" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~String.length()" resolve="length" />
                      </node>
                    </node>
                    <node concept="3cmrfG" id="4SLj1$PXj07" role="3uHU7w">
                      <property role="3cmrfH" value="0" />
                    </node>
                  </node>
                  <node concept="3clFbS" id="4SLj1$PXj09" role="3clFbx">
                    <node concept="3clFbF" id="4SLj1$PXj0a" role="3cqZAp">
                      <node concept="d57v9" id="4SLj1$PXj0b" role="3clFbG">
                        <node concept="37vLTw" id="4SLj1$PXj0c" role="37vLTJ">
                          <ref role="3cqZAo" node="4SLj1$PXiZX" resolve="values" />
                        </node>
                        <node concept="Xl_RD" id="4SLj1$PXj0d" role="37vLTx">
                          <property role="Xl_RC" value="\n" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="3clFbF" id="4SLj1$PXj0e" role="3cqZAp">
                  <node concept="d57v9" id="4SLj1$PXj0f" role="3clFbG">
                    <node concept="37vLTw" id="4SLj1$PXj0g" role="37vLTJ">
                      <ref role="3cqZAo" node="4SLj1$PXiZX" resolve="values" />
                    </node>
                    <node concept="3cpWs3" id="4SLj1$PXj0h" role="37vLTx">
                      <node concept="3cpWs3" id="4SLj1$PXj0i" role="3uHU7B">
                        <node concept="2OqwBi" id="4SLj1$PXj2P" role="3uHU7B">
                          <node concept="37vLTw" id="4SLj1$PXj1D" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$PXj0p" resolve="a" />
                          </node>
                          <node concept="liA8E" id="4SLj1$PXj2Q" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSoZRA" resolve="name" />
                          </node>
                        </node>
                        <node concept="Xl_RD" id="4SLj1$PXj0k" role="3uHU7w">
                          <property role="Xl_RC" value=" = " />
                        </node>
                      </node>
                      <node concept="1rXfSq" id="4SLj1$PXj0l" role="3uHU7w">
                        <ref role="37wK5l" node="4SLj1$PgbWW" resolve="format" />
                        <node concept="2OqwBi" id="4SLj1$PXj4f" role="37wK5m">
                          <node concept="2OqwBi" id="4SLj1$PXj38" role="2Oq$k0">
                            <node concept="37vLTw" id="4SLj1$PXj1P" role="2Oq$k0">
                              <ref role="3cqZAo" node="4SLj1$PXj0E" resolve="w" />
                            </node>
                            <node concept="liA8E" id="4SLj1$PXj39" role="2OqNvi">
                              <ref role="37wK5l" to="qdam:GujVCSESzr" resolve="assignment" />
                            </node>
                          </node>
                          <node concept="liA8E" id="4SLj1$PXj4g" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCS$GUU" resolve="value" />
                            <node concept="2OqwBi" id="4SLj1$PXj4h" role="37wK5m">
                              <node concept="37vLTw" id="4SLj1$PXj4i" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$PXj0p" resolve="a" />
                              </node>
                              <node concept="liA8E" id="4SLj1$PXj4j" role="2OqNvi">
                                <ref role="37wK5l" to="qdam:GujVCSoZRw" resolve="id" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$PXj0u" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$PXj3t" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$PXj1X" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$Pl1s0" resolve="model" />
                </node>
                <node concept="liA8E" id="4SLj1$PXj3u" role="2OqNvi">
                  <ref role="37wK5l" to="c8ee:~DefaultTableModel.addRow(java.lang.Object[])" resolve="addRow" />
                  <node concept="2ShNRf" id="4SLj1$PXj3v" role="37wK5m">
                    <node concept="3g6Rrh" id="4SLj1$PXj3w" role="2ShVmc">
                      <node concept="37vLTw" id="4SLj1$PXj3x" role="3g7hyw">
                        <ref role="3cqZAo" node="4SLj1$Pl1s4" resolve="kind" />
                      </node>
                      <node concept="37vLTw" id="4SLj1$PXj3y" role="3g7hyw">
                        <ref role="3cqZAo" node="4SLj1$PXiZX" resolve="values" />
                      </node>
                      <node concept="1rXfSq" id="4SLj1$PXj3z" role="3g7hyw">
                        <ref role="37wK5l" node="4SLj1$Pjlpk" resolve="ruleNames" />
                        <node concept="2OqwBi" id="4SLj1$PXj4D" role="37wK5m">
                          <node concept="37vLTw" id="4SLj1$PXj4m" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$PXj0E" resolve="w" />
                          </node>
                          <node concept="liA8E" id="4SLj1$PXj4E" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESzx" resolve="matchedRules" />
                          </node>
                        </node>
                      </node>
                      <node concept="1rXfSq" id="4SLj1$PXj3_" role="3g7hyw">
                        <ref role="37wK5l" node="4SLj1$PkarJ" resolve="zoneNames" />
                        <node concept="2OqwBi" id="4SLj1$PXj4O" role="37wK5m">
                          <node concept="37vLTw" id="4SLj1$PXj4q" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$Pl1s2" resolve="r" />
                          </node>
                          <node concept="liA8E" id="4SLj1$PXj4P" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESDz" resolve="snapshot" />
                          </node>
                        </node>
                        <node concept="2OqwBi" id="4SLj1$PXj4Z" role="37wK5m">
                          <node concept="37vLTw" id="4SLj1$PXj4u" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$PXj0E" resolve="w" />
                          </node>
                          <node concept="liA8E" id="4SLj1$PXj50" role="2OqNvi">
                            <ref role="37wK5l" to="qdam:GujVCSESzC" resolve="destinationZoneIds" />
                          </node>
                        </node>
                      </node>
                      <node concept="3uibUv" id="4SLj1$PXj3C" role="3g7fb8">
                        <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$Pl1t3" role="1B3o_S" />
      <node concept="3cqZAl" id="4SLj1$Pl1t4" role="3clF45" />
    </node>
    <node concept="3clFb_" id="4SLj1$PvBrS" role="jymVt">
      <property role="TrG5h" value="overlapModel" />
      <node concept="37vLTG" id="4SLj1$PvBrT" role="3clF46">
        <property role="TrG5h" value="r" />
        <node concept="3uibUv" id="4SLj1$PvBrU" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$PvBrV" role="3clF46">
        <property role="TrG5h" value="conflicts" />
        <node concept="10P_77" id="4SLj1$PvBrW" role="1tU5fm" />
      </node>
      <node concept="3clFbS" id="4SLj1$Qkob9" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$Qko8c" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qko8b" role="3cpWs9">
            <property role="TrG5h" value="rules" />
            <node concept="3uibUv" id="4SLj1$Qko8d" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~List" resolve="List" />
              <node concept="3uibUv" id="4SLj1$Qko8e" role="11_B2D">
                <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
              </node>
            </node>
            <node concept="2OqwBi" id="4SLj1$Qkp5Q" role="33vP2m">
              <node concept="2OqwBi" id="4SLj1$Qkomf" role="2Oq$k0">
                <node concept="37vLTw" id="4SLj1$Qkojz" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$PvBrT" resolve="r" />
                </node>
                <node concept="liA8E" id="4SLj1$Qkomg" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESDz" resolve="snapshot" />
                </node>
              </node>
              <node concept="liA8E" id="4SLj1$Qkp5R" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSpVqR" resolve="rules" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qko8i" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qko8h" role="3cpWs9">
            <property role="TrG5h" value="headers" />
            <node concept="10Q1$e" id="4SLj1$Qko8k" role="1tU5fm">
              <node concept="3uibUv" id="4SLj1$Qko8j" role="10Q1$1">
                <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
              </node>
            </node>
            <node concept="2ShNRf" id="4SLj1$Qko8r" role="33vP2m">
              <node concept="3$_iS1" id="4SLj1$Qko8p" role="2ShVmc">
                <node concept="3$GHV9" id="4SLj1$Qko8q" role="3$GQph">
                  <node concept="3cpWs3" id="4SLj1$Qko8m" role="3$I4v7">
                    <node concept="2OqwBi" id="4SLj1$Qkooz" role="3uHU7B">
                      <node concept="37vLTw" id="4SLj1$QkojB" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$Qko8b" resolve="rules" />
                      </node>
                      <node concept="liA8E" id="4SLj1$Qkoo$" role="2OqNvi">
                        <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                      </node>
                    </node>
                    <node concept="3cmrfG" id="4SLj1$Qko8o" role="3uHU7w">
                      <property role="3cmrfH" value="1" />
                    </node>
                  </node>
                </node>
                <node concept="3uibUv" id="4SLj1$Qko8l" role="3$_nBY">
                  <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$Qko8s" role="3cqZAp">
          <node concept="37vLTI" id="4SLj1$Qko8t" role="3clFbG">
            <node concept="AH0OO" id="4SLj1$Qko8u" role="37vLTJ">
              <node concept="37vLTw" id="4SLj1$Qko8v" role="AHHXb">
                <ref role="3cqZAo" node="4SLj1$Qko8h" resolve="headers" />
              </node>
              <node concept="3cmrfG" id="4SLj1$Qko8w" role="AHEQo">
                <property role="3cmrfH" value="0" />
              </node>
            </node>
            <node concept="Xl_RD" id="4SLj1$Qko8x" role="37vLTx">
              <property role="Xl_RC" value="Regla" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qko8z" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qko8y" role="3cpWs9">
            <property role="TrG5h" value="index" />
            <node concept="3uibUv" id="4SLj1$Qko8$" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~Map" resolve="Map" />
              <node concept="3uibUv" id="4SLj1$Qko8_" role="11_B2D">
                <ref role="3uigEE" to="wyt6:~String" resolve="String" />
              </node>
              <node concept="3uibUv" id="4SLj1$Qko8A" role="11_B2D">
                <ref role="3uigEE" to="33ny:~Map" resolve="Map" />
                <node concept="3uibUv" id="4SLj1$Qko8B" role="11_B2D">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
                <node concept="3uibUv" id="4SLj1$Qko8C" role="11_B2D">
                  <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
                </node>
              </node>
            </node>
            <node concept="2ShNRf" id="4SLj1$QkojD" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$QkojH" role="2ShVmc">
                <property role="373rjd" value="true" />
                <ref role="37wK5l" to="33ny:~HashMap.&lt;init&gt;()" resolve="HashMap" />
                <node concept="3uibUv" id="4SLj1$QkojI" role="1pMfVU">
                  <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                </node>
                <node concept="3uibUv" id="4SLj1$QkojJ" role="1pMfVU">
                  <ref role="3uigEE" to="33ny:~Map" resolve="Map" />
                  <node concept="3uibUv" id="4SLj1$QkojK" role="11_B2D">
                    <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                  </node>
                  <node concept="3uibUv" id="4SLj1$QkojL" role="11_B2D">
                    <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1Dw8fO" id="4SLj1$Qko8I" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qko8J" role="1Duv9x">
            <property role="TrG5h" value="i" />
            <node concept="10Oyi0" id="4SLj1$Qko8L" role="1tU5fm" />
            <node concept="3cmrfG" id="4SLj1$Qko8M" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
          <node concept="3eOVzh" id="4SLj1$Qko8N" role="1Dwp0S">
            <node concept="37vLTw" id="4SLj1$Qko8O" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$Qko8J" resolve="i" />
            </node>
            <node concept="2OqwBi" id="4SLj1$QkoqR" role="3uHU7w">
              <node concept="37vLTw" id="4SLj1$QkojO" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$Qko8b" resolve="rules" />
              </node>
              <node concept="liA8E" id="4SLj1$QkoqS" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
              </node>
            </node>
          </node>
          <node concept="3uNrnE" id="4SLj1$Qko8R" role="1Dwrff">
            <node concept="37vLTw" id="4SLj1$Qko8S" role="2$L3a6">
              <ref role="3cqZAo" node="4SLj1$Qko8J" resolve="i" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$Qko8U" role="2LFqv$">
            <node concept="3clFbF" id="4SLj1$Qko8V" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$Qko8W" role="3clFbG">
                <node concept="AH0OO" id="4SLj1$Qko8X" role="37vLTJ">
                  <node concept="37vLTw" id="4SLj1$Qko8Y" role="AHHXb">
                    <ref role="3cqZAo" node="4SLj1$Qko8h" resolve="headers" />
                  </node>
                  <node concept="3cpWs3" id="4SLj1$Qko8Z" role="AHEQo">
                    <node concept="37vLTw" id="4SLj1$Qko90" role="3uHU7B">
                      <ref role="3cqZAo" node="4SLj1$Qko8J" resolve="i" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$Qko91" role="3uHU7w">
                      <property role="3cmrfH" value="1" />
                    </node>
                  </node>
                </node>
                <node concept="2OqwBi" id="4SLj1$Qkp6r" role="37vLTx">
                  <node concept="2OqwBi" id="4SLj1$Qkotj" role="2Oq$k0">
                    <node concept="37vLTw" id="4SLj1$Qkok0" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Qko8b" resolve="rules" />
                    </node>
                    <node concept="liA8E" id="4SLj1$Qkotk" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                      <node concept="37vLTw" id="4SLj1$Qkotl" role="37wK5m">
                        <ref role="3cqZAo" node="4SLj1$Qko8J" resolve="i" />
                      </node>
                    </node>
                  </node>
                  <node concept="liA8E" id="4SLj1$Qkp6s" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSpTrI" resolve="name" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$Qko95" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$Qkoyp" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$Qkok5" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$Qko8y" resolve="index" />
                </node>
                <node concept="liA8E" id="4SLj1$Qkoyq" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Map.put(java.lang.Object,java.lang.Object)" resolve="put" />
                  <node concept="2OqwBi" id="4SLj1$Qkptu" role="37wK5m">
                    <node concept="2OqwBi" id="4SLj1$Qkpr3" role="2Oq$k0">
                      <node concept="37vLTw" id="4SLj1$Qkp6B" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$Qko8b" resolve="rules" />
                      </node>
                      <node concept="liA8E" id="4SLj1$Qkpr4" role="2OqNvi">
                        <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                        <node concept="37vLTw" id="4SLj1$Qkpr5" role="37wK5m">
                          <ref role="3cqZAo" node="4SLj1$Qko8J" resolve="i" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="4SLj1$Qkptv" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                    </node>
                  </node>
                  <node concept="2ShNRf" id="4SLj1$Qkp6E" role="37wK5m">
                    <node concept="1pGfFk" id="4SLj1$Qkp6I" role="2ShVmc">
                      <property role="373rjd" value="true" />
                      <ref role="37wK5l" to="33ny:~HashMap.&lt;init&gt;()" resolve="HashMap" />
                      <node concept="3uibUv" id="4SLj1$Qkp6J" role="1pMfVU">
                        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                      </node>
                      <node concept="3uibUv" id="4SLj1$Qkp6K" role="1pMfVU">
                        <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qko9e" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qko9d" role="3cpWs9">
            <property role="TrG5h" value="counts" />
            <node concept="3uibUv" id="4SLj1$Qko9f" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~Map" resolve="Map" />
              <node concept="3uibUv" id="4SLj1$Qko9g" role="11_B2D">
                <ref role="3uigEE" to="qdam:GujVCSESzM" resolve="SortingReasoner.RulePair" />
              </node>
              <node concept="3uibUv" id="4SLj1$Qko9h" role="11_B2D">
                <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
              </node>
            </node>
            <node concept="3K4zz7" id="4SLj1$Qko9l" role="33vP2m">
              <node concept="37vLTw" id="4SLj1$Qko9i" role="3K4Cdx">
                <ref role="3cqZAo" node="4SLj1$PvBrV" resolve="conflicts" />
              </node>
              <node concept="2OqwBi" id="4SLj1$QkoyE" role="3K4E3e">
                <node concept="37vLTw" id="4SLj1$Qkokf" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$PvBrT" resolve="r" />
                </node>
                <node concept="liA8E" id="4SLj1$QkoyF" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESFy" resolve="conflictPairCounts" />
                </node>
              </node>
              <node concept="2OqwBi" id="4SLj1$QkoyP" role="3K4GZi">
                <node concept="37vLTw" id="4SLj1$Qkokj" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$PvBrT" resolve="r" />
                </node>
                <node concept="liA8E" id="4SLj1$QkoyQ" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:2sHQDGL2ohr" resolve="overlapPairCounts" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="4SLj1$Qko9m" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$QkoAA" role="1DdaDG">
            <node concept="37vLTw" id="4SLj1$Qkokn" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$Qko9d" resolve="counts" />
            </node>
            <node concept="liA8E" id="4SLj1$QkoAB" role="2OqNvi">
              <ref role="37wK5l" to="33ny:~Map.entrySet()" resolve="entrySet" />
            </node>
          </node>
          <node concept="3cpWsn" id="4SLj1$Qko9D" role="1Duv9x">
            <property role="TrG5h" value="entry" />
            <node concept="3uibUv" id="4SLj1$Qko9F" role="1tU5fm">
              <ref role="3uigEE" to="33ny:~Map$Entry" resolve="Map.Entry" />
              <node concept="3uibUv" id="4SLj1$Qko9G" role="11_B2D">
                <ref role="3uigEE" to="qdam:GujVCSESzM" resolve="SortingReasoner.RulePair" />
              </node>
              <node concept="3uibUv" id="4SLj1$Qko9H" role="11_B2D">
                <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$Qko9o" role="2LFqv$">
            <node concept="3cpWs8" id="4SLj1$Qko9q" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$Qko9p" role="3cpWs9">
                <property role="TrG5h" value="pair" />
                <node concept="3uibUv" id="4SLj1$Qko9r" role="1tU5fm">
                  <ref role="3uigEE" to="qdam:GujVCSESzM" resolve="SortingReasoner.RulePair" />
                </node>
                <node concept="2OqwBi" id="4SLj1$QkoBy" role="33vP2m">
                  <node concept="37vLTw" id="4SLj1$Qkokr" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$Qko9D" resolve="entry" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QkoBz" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Map$Entry.getKey()" resolve="getKey" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$Qko9t" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$QkpcA" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QkoGJ" role="2Oq$k0">
                  <node concept="37vLTw" id="4SLj1$QkokB" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$Qko8y" resolve="index" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QkoGK" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                    <node concept="2OqwBi" id="4SLj1$QkptE" role="37wK5m">
                      <node concept="37vLTw" id="4SLj1$Qkpr8" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$Qko9p" resolve="pair" />
                      </node>
                      <node concept="liA8E" id="4SLj1$QkptF" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSES$g" resolve="firstRuleId" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$QkpcB" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Map.put(java.lang.Object,java.lang.Object)" resolve="put" />
                  <node concept="2OqwBi" id="4SLj1$QkpcC" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$QkpcD" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Qko9p" resolve="pair" />
                    </node>
                    <node concept="liA8E" id="4SLj1$QkpcE" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSES$m" resolve="secondRuleId" />
                    </node>
                  </node>
                  <node concept="2OqwBi" id="4SLj1$QkpcF" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$QkpcG" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Qko9D" resolve="entry" />
                    </node>
                    <node concept="liA8E" id="4SLj1$QkpcH" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~Map$Entry.getValue()" resolve="getValue" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$Qko9z" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$Qkpiz" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$QkoN5" role="2Oq$k0">
                  <node concept="37vLTw" id="4SLj1$QkokW" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$Qko8y" resolve="index" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QkoN6" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                    <node concept="2OqwBi" id="4SLj1$QkptQ" role="37wK5m">
                      <node concept="37vLTw" id="4SLj1$Qkprc" role="2Oq$k0">
                        <ref role="3cqZAo" node="4SLj1$Qko9p" resolve="pair" />
                      </node>
                      <node concept="liA8E" id="4SLj1$QkptR" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSES$m" resolve="secondRuleId" />
                      </node>
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$Qkpi$" role="2OqNvi">
                  <ref role="37wK5l" to="33ny:~Map.put(java.lang.Object,java.lang.Object)" resolve="put" />
                  <node concept="2OqwBi" id="4SLj1$Qkpi_" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$QkpiA" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Qko9p" resolve="pair" />
                    </node>
                    <node concept="liA8E" id="4SLj1$QkpiB" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSES$g" resolve="firstRuleId" />
                    </node>
                  </node>
                  <node concept="2OqwBi" id="4SLj1$QkpiC" role="37wK5m">
                    <node concept="37vLTw" id="4SLj1$QkpiD" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$Qko9D" resolve="entry" />
                    </node>
                    <node concept="liA8E" id="4SLj1$QkpiE" role="2OqNvi">
                      <ref role="37wK5l" to="33ny:~Map$Entry.getValue()" resolve="getValue" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="4SLj1$Qko9K" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qko9J" role="3cpWs9">
            <property role="TrG5h" value="model" />
            <node concept="3uibUv" id="4SLj1$Qko9L" role="1tU5fm">
              <ref role="3uigEE" to="c8ee:~DefaultTableModel" resolve="DefaultTableModel" />
            </node>
            <node concept="2ShNRf" id="4SLj1$Qko9M" role="33vP2m">
              <node concept="YeOm9" id="4SLj1$Qko9N" role="2ShVmc">
                <node concept="1Y3b0j" id="4SLj1$Qko9O" role="YeSDq">
                  <ref role="1Y3XeK" to="c8ee:~DefaultTableModel" resolve="DefaultTableModel" />
                  <ref role="37wK5l" to="c8ee:~DefaultTableModel.&lt;init&gt;(java.lang.Object[],int)" resolve="DefaultTableModel" />
                  <node concept="3clFb_" id="4SLj1$Qko9P" role="jymVt">
                    <property role="TrG5h" value="isCellEditable" />
                    <node concept="37vLTG" id="4SLj1$Qko9Q" role="3clF46">
                      <property role="TrG5h" value="row" />
                      <node concept="10Oyi0" id="4SLj1$Qko9R" role="1tU5fm" />
                    </node>
                    <node concept="37vLTG" id="4SLj1$Qko9S" role="3clF46">
                      <property role="TrG5h" value="column" />
                      <node concept="10Oyi0" id="4SLj1$Qko9T" role="1tU5fm" />
                    </node>
                    <node concept="3clFbS" id="4SLj1$Qko9U" role="3clF47">
                      <node concept="3cpWs6" id="4SLj1$Qko9V" role="3cqZAp">
                        <node concept="3clFbT" id="4SLj1$Qko9W" role="3cqZAk" />
                      </node>
                    </node>
                    <node concept="3Tm1VV" id="4SLj1$Qko9X" role="1B3o_S" />
                    <node concept="10P_77" id="4SLj1$Qko9Y" role="3clF45" />
                  </node>
                  <node concept="37vLTw" id="4SLj1$Qko9Z" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$Qko8h" resolve="headers" />
                  </node>
                  <node concept="3cmrfG" id="4SLj1$Qkoa0" role="37wK5m">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1Dw8fO" id="4SLj1$Qkoa1" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$Qkoa2" role="1Duv9x">
            <property role="TrG5h" value="row" />
            <node concept="10Oyi0" id="4SLj1$Qkoa4" role="1tU5fm" />
            <node concept="3cmrfG" id="4SLj1$Qkoa5" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
          <node concept="3eOVzh" id="4SLj1$Qkoa6" role="1Dwp0S">
            <node concept="37vLTw" id="4SLj1$Qkoa7" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$Qkoa2" resolve="row" />
            </node>
            <node concept="2OqwBi" id="4SLj1$QkoQy" role="3uHU7w">
              <node concept="37vLTw" id="4SLj1$Qkol9" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$Qko8b" resolve="rules" />
              </node>
              <node concept="liA8E" id="4SLj1$QkoQz" role="2OqNvi">
                <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
              </node>
            </node>
          </node>
          <node concept="3uNrnE" id="4SLj1$Qkoaa" role="1Dwrff">
            <node concept="37vLTw" id="4SLj1$Qkoab" role="2$L3a6">
              <ref role="3cqZAo" node="4SLj1$Qkoa2" resolve="row" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$Qkoad" role="2LFqv$">
            <node concept="3cpWs8" id="4SLj1$Qkoaf" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$Qkoae" role="3cpWs9">
                <property role="TrG5h" value="values" />
                <node concept="10Q1$e" id="4SLj1$Qkoah" role="1tU5fm">
                  <node concept="3uibUv" id="4SLj1$Qkoag" role="10Q1$1">
                    <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                  </node>
                </node>
                <node concept="2ShNRf" id="4SLj1$Qkoao" role="33vP2m">
                  <node concept="3$_iS1" id="4SLj1$Qkoam" role="2ShVmc">
                    <node concept="3$GHV9" id="4SLj1$Qkoan" role="3$GQph">
                      <node concept="3cpWs3" id="4SLj1$Qkoaj" role="3$I4v7">
                        <node concept="2OqwBi" id="4SLj1$QkoSQ" role="3uHU7B">
                          <node concept="37vLTw" id="4SLj1$Qkold" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$Qko8b" resolve="rules" />
                          </node>
                          <node concept="liA8E" id="4SLj1$QkoSR" role="2OqNvi">
                            <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                          </node>
                        </node>
                        <node concept="3cmrfG" id="4SLj1$Qkoal" role="3uHU7w">
                          <property role="3cmrfH" value="1" />
                        </node>
                      </node>
                    </node>
                    <node concept="3uibUv" id="4SLj1$Qkoai" role="3$_nBY">
                      <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="4SLj1$Qkoaq" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$Qkoap" role="3cpWs9">
                <property role="TrG5h" value="first" />
                <node concept="3uibUv" id="4SLj1$Qkoar" role="1tU5fm">
                  <ref role="3uigEE" to="qdam:GujVCSpTqd" resolve="RuleSpec" />
                </node>
                <node concept="2OqwBi" id="4SLj1$QkoVa" role="33vP2m">
                  <node concept="37vLTw" id="4SLj1$Qkolh" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$Qko8b" resolve="rules" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QkoVb" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                    <node concept="37vLTw" id="4SLj1$QkoVc" role="37wK5m">
                      <ref role="3cqZAo" node="4SLj1$Qkoa2" resolve="row" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$Qkoau" role="3cqZAp">
              <node concept="37vLTI" id="4SLj1$Qkoav" role="3clFbG">
                <node concept="AH0OO" id="4SLj1$Qkoaw" role="37vLTJ">
                  <node concept="37vLTw" id="4SLj1$Qkoax" role="AHHXb">
                    <ref role="3cqZAo" node="4SLj1$Qkoae" resolve="values" />
                  </node>
                  <node concept="3cmrfG" id="4SLj1$Qkoay" role="AHEQo">
                    <property role="3cmrfH" value="0" />
                  </node>
                </node>
                <node concept="2OqwBi" id="4SLj1$QkoVn" role="37vLTx">
                  <node concept="37vLTw" id="4SLj1$Qkolm" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$Qkoap" resolve="first" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QkoVo" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSpTrI" resolve="name" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="1Dw8fO" id="4SLj1$Qkoa$" role="3cqZAp">
              <node concept="3cpWsn" id="4SLj1$Qkoa_" role="1Duv9x">
                <property role="TrG5h" value="col" />
                <node concept="10Oyi0" id="4SLj1$QkoaB" role="1tU5fm" />
                <node concept="3cmrfG" id="4SLj1$QkoaC" role="33vP2m">
                  <property role="3cmrfH" value="0" />
                </node>
              </node>
              <node concept="3eOVzh" id="4SLj1$QkoaD" role="1Dwp0S">
                <node concept="37vLTw" id="4SLj1$QkoaE" role="3uHU7B">
                  <ref role="3cqZAo" node="4SLj1$Qkoa_" resolve="col" />
                </node>
                <node concept="2OqwBi" id="4SLj1$QkoXF" role="3uHU7w">
                  <node concept="37vLTw" id="4SLj1$Qkolq" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$Qko8b" resolve="rules" />
                  </node>
                  <node concept="liA8E" id="4SLj1$QkoXG" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                  </node>
                </node>
              </node>
              <node concept="3uNrnE" id="4SLj1$QkoaH" role="1Dwrff">
                <node concept="37vLTw" id="4SLj1$QkoaI" role="2$L3a6">
                  <ref role="3cqZAo" node="4SLj1$Qkoa_" resolve="col" />
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$QkoaK" role="2LFqv$">
                <node concept="3clFbF" id="4SLj1$QkoaL" role="3cqZAp">
                  <node concept="37vLTI" id="4SLj1$QkoaM" role="3clFbG">
                    <node concept="AH0OO" id="4SLj1$QkoaN" role="37vLTJ">
                      <node concept="37vLTw" id="4SLj1$QkoaO" role="AHHXb">
                        <ref role="3cqZAo" node="4SLj1$Qkoae" resolve="values" />
                      </node>
                      <node concept="3cpWs3" id="4SLj1$QkoaP" role="AHEQo">
                        <node concept="37vLTw" id="4SLj1$QkoaQ" role="3uHU7B">
                          <ref role="3cqZAo" node="4SLj1$Qkoa_" resolve="col" />
                        </node>
                        <node concept="3cmrfG" id="4SLj1$QkoaR" role="3uHU7w">
                          <property role="3cmrfH" value="1" />
                        </node>
                      </node>
                    </node>
                    <node concept="3K4zz7" id="4SLj1$Qkob3" role="37vLTx">
                      <node concept="3clFbC" id="4SLj1$QkoaS" role="3K4Cdx">
                        <node concept="37vLTw" id="4SLj1$QkoaT" role="3uHU7B">
                          <ref role="3cqZAo" node="4SLj1$Qkoa2" resolve="row" />
                        </node>
                        <node concept="37vLTw" id="4SLj1$QkoaU" role="3uHU7w">
                          <ref role="3cqZAo" node="4SLj1$Qkoa_" resolve="col" />
                        </node>
                      </node>
                      <node concept="Xl_RD" id="4SLj1$QkoaV" role="3K4E3e">
                        <property role="Xl_RC" value="—" />
                      </node>
                      <node concept="2OqwBi" id="4SLj1$Qkpow" role="3K4GZi">
                        <node concept="2OqwBi" id="4SLj1$Qkp2S" role="2Oq$k0">
                          <node concept="37vLTw" id="4SLj1$QkolA" role="2Oq$k0">
                            <ref role="3cqZAo" node="4SLj1$Qko8y" resolve="index" />
                          </node>
                          <node concept="liA8E" id="4SLj1$Qkp2T" role="2OqNvi">
                            <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                            <node concept="2OqwBi" id="4SLj1$Qkpu2" role="37wK5m">
                              <node concept="37vLTw" id="4SLj1$Qkprg" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$Qkoap" resolve="first" />
                              </node>
                              <node concept="liA8E" id="4SLj1$Qkpu3" role="2OqNvi">
                                <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                              </node>
                            </node>
                          </node>
                        </node>
                        <node concept="liA8E" id="4SLj1$Qkpox" role="2OqNvi">
                          <ref role="37wK5l" to="33ny:~Map.getOrDefault(java.lang.Object,java.lang.Object)" resolve="getOrDefault" />
                          <node concept="2OqwBi" id="4SLj1$Qkpsn" role="37wK5m">
                            <node concept="2OqwBi" id="4SLj1$Qkpoz" role="2Oq$k0">
                              <node concept="37vLTw" id="4SLj1$Qkpo$" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$Qko8b" resolve="rules" />
                              </node>
                              <node concept="liA8E" id="4SLj1$Qkpo_" role="2OqNvi">
                                <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                                <node concept="37vLTw" id="4SLj1$QkpoA" role="37wK5m">
                                  <ref role="3cqZAo" node="4SLj1$Qkoa_" resolve="col" />
                                </node>
                              </node>
                            </node>
                            <node concept="liA8E" id="4SLj1$Qkpso" role="2OqNvi">
                              <ref role="37wK5l" to="qdam:GujVCSpTrC" resolve="id" />
                            </node>
                          </node>
                          <node concept="10M0yZ" id="4SLj1$QkpoB" role="37wK5m">
                            <ref role="1PxDUh" to="xlxw:~BigInteger" resolve="BigInteger" />
                            <ref role="3cqZAo" to="xlxw:~BigInteger.ZERO" resolve="ZERO" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$Qkob4" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$Qkp5x" role="3clFbG">
                <node concept="37vLTw" id="4SLj1$QkolV" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$Qko9J" resolve="model" />
                </node>
                <node concept="liA8E" id="4SLj1$Qkp5y" role="2OqNvi">
                  <ref role="37wK5l" to="c8ee:~DefaultTableModel.addRow(java.lang.Object[])" resolve="addRow" />
                  <node concept="37vLTw" id="4SLj1$Qkp5z" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$Qkoae" resolve="values" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$Qkob7" role="3cqZAp">
          <node concept="37vLTw" id="4SLj1$Qkob8" role="3cqZAk">
            <ref role="3cqZAo" node="4SLj1$Qko9J" resolve="model" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PvBuM" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$PvBuN" role="3clF45">
        <ref role="3uigEE" to="c8ee:~DefaultTableModel" resolve="DefaultTableModel" />
      </node>
    </node>
    <node concept="3clFb_" id="2iHTHheZPXv" role="jymVt">
      <property role="TrG5h" value="zonesSection" />
      <node concept="37vLTG" id="2iHTHheZPXw" role="3clF46">
        <property role="TrG5h" value="r" />
        <node concept="3uibUv" id="2iHTHheZPXx" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSES_4" resolve="SortingReasoner.Result" />
        </node>
      </node>
      <node concept="3clFbS" id="2iHTHheZPXy" role="3clF47">
        <node concept="3cpWs8" id="2iHTHheZPX$" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHheZPXz" role="3cpWs9">
            <property role="TrG5h" value="panel" />
            <node concept="3uibUv" id="2iHTHheZPX_" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="2iHTHheZRpW" role="33vP2m">
              <node concept="1pGfFk" id="2iHTHheZRqm" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="2iHTHheZS_q" role="37wK5m">
                  <node concept="1pGfFk" id="2iHTHheZS_A" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                    <node concept="3cmrfG" id="2iHTHheZS_B" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                    <node concept="3cmrfG" id="2iHTHheZS_C" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHheZPXE" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHheZS_W" role="3clFbG">
            <node concept="37vLTw" id="2iHTHheZRqs" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHheZPXz" resolve="panel" />
            </node>
            <node concept="liA8E" id="2iHTHheZS_X" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="2iHTHheZSPD" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createEmptyBorder(int,int,int,int)" resolve="createEmptyBorder" />
                <node concept="3cmrfG" id="2iHTHheZSPE" role="37wK5m">
                  <property role="3cmrfH" value="10" />
                </node>
                <node concept="3cmrfG" id="2iHTHheZSPF" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
                <node concept="3cmrfG" id="2iHTHheZSPG" role="37wK5m">
                  <property role="3cmrfH" value="10" />
                </node>
                <node concept="3cmrfG" id="2iHTHheZSPH" role="37wK5m">
                  <property role="3cmrfH" value="12" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHheZPXM" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHheZPXL" role="3cpWs9">
            <property role="TrG5h" value="denominator" />
            <node concept="3uibUv" id="2iHTHheZPXN" role="1tU5fm">
              <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
            </node>
            <node concept="2OqwBi" id="2iHTHheZSAc" role="33vP2m">
              <node concept="37vLTw" id="2iHTHheZRq_" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHheZPXw" resolve="r" />
              </node>
              <node concept="liA8E" id="2iHTHheZSAd" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESDJ" resolve="exploredAssignments" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHheZPXQ" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHheZPXP" role="3cpWs9">
            <property role="TrG5h" value="note" />
            <node concept="3uibUv" id="2iHTHheZPXR" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="Xl_RD" id="2iHTHheZPXS" role="33vP2m">
              <property role="Xl_RC" value="La tabla superior refleja el alcance por zona; esta gráfica muestra la clasificación exclusiva." />
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHheZPXT" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHheZSAC" role="3clFbG">
            <node concept="37vLTw" id="2iHTHheZRqD" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHheZPXz" resolve="panel" />
            </node>
            <node concept="liA8E" id="2iHTHheZSAD" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="2ShNRf" id="2iHTHheZSPI" role="37wK5m">
                <node concept="1pGfFk" id="2iHTHheZSQ6" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                  <node concept="37vLTw" id="2iHTHheZSQ7" role="37wK5m">
                    <ref role="3cqZAo" node="2iHTHheZPXP" resolve="note" />
                  </node>
                </node>
              </node>
              <node concept="10M0yZ" id="2iHTHheZSQa" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHheZPXZ" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHheZPXY" role="3cpWs9">
            <property role="TrG5h" value="stack" />
            <node concept="3uibUv" id="2iHTHheZPY0" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="2iHTHheZRqI" role="33vP2m">
              <node concept="1pGfFk" id="2iHTHheZRr8" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="2iHTHheZSAH" role="37wK5m">
                  <node concept="1pGfFk" id="2iHTHheZSAT" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                    <node concept="3cmrfG" id="2iHTHheZSAU" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                    <node concept="3cmrfG" id="2iHTHheZSAV" role="37wK5m">
                      <property role="3cmrfH" value="12" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHheZPY6" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHheZPY5" role="3cpWs9">
            <property role="TrG5h" value="table" />
            <node concept="3uibUv" id="2iHTHheZPY7" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JTable" resolve="JTable" />
            </node>
            <node concept="1rXfSq" id="2iHTHheZPY8" role="33vP2m">
              <ref role="37wK5l" node="4SLj1$P9_0q" resolve="zonesTable" />
              <node concept="37vLTw" id="2iHTHheZPY9" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHheZPXw" resolve="r" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHheZPYb" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHheZPYa" role="3cpWs9">
            <property role="TrG5h" value="scroll" />
            <node concept="3uibUv" id="2iHTHheZPYc" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JScrollPane" resolve="JScrollPane" />
            </node>
            <node concept="2ShNRf" id="2iHTHheZRrc" role="33vP2m">
              <node concept="1pGfFk" id="2iHTHheZS3t" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
                <node concept="37vLTw" id="2iHTHheZS3u" role="37wK5m">
                  <ref role="3cqZAo" node="2iHTHheZPY5" resolve="table" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHheZPYf" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHheZSBg" role="3clFbG">
            <node concept="37vLTw" id="2iHTHheZS3x" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHheZPYa" resolve="scroll" />
            </node>
            <node concept="liA8E" id="2iHTHheZSBh" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setPreferredSize(java.awt.Dimension)" resolve="setPreferredSize" />
              <node concept="2ShNRf" id="2iHTHheZSQb" role="37wK5m">
                <node concept="1pGfFk" id="2iHTHheZSQo" role="2ShVmc">
                  <ref role="37wK5l" to="z60i:~Dimension.&lt;init&gt;(int,int)" resolve="Dimension" />
                  <node concept="3cmrfG" id="2iHTHheZSQp" role="37wK5m">
                    <property role="3cmrfH" value="740" />
                  </node>
                  <node concept="2YIFZM" id="2iHTHheZTzP" role="37wK5m">
                    <ref role="1Pybhc" to="wyt6:~Math" resolve="Math" />
                    <ref role="37wK5l" to="wyt6:~Math.min(int,int)" resolve="min" />
                    <node concept="3cmrfG" id="2iHTHheZTzQ" role="37wK5m">
                      <property role="3cmrfH" value="260" />
                    </node>
                    <node concept="3cpWs3" id="2iHTHheZTzR" role="37wK5m">
                      <node concept="3cmrfG" id="2iHTHheZTzS" role="3uHU7B">
                        <property role="3cmrfH" value="34" />
                      </node>
                      <node concept="17qRlL" id="2iHTHheZTzT" role="3uHU7w">
                        <node concept="2OqwBi" id="2iHTHheZTBv" role="3uHU7B">
                          <node concept="37vLTw" id="2iHTHheZTAv" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHheZPY5" resolve="table" />
                          </node>
                          <node concept="liA8E" id="2iHTHheZTBw" role="2OqNvi">
                            <ref role="37wK5l" to="dxuu:~JTable.getRowHeight()" resolve="getRowHeight" />
                          </node>
                        </node>
                        <node concept="2YIFZM" id="2iHTHheZTAz" role="3uHU7w">
                          <ref role="1Pybhc" to="wyt6:~Math" resolve="Math" />
                          <ref role="37wK5l" to="wyt6:~Math.max(int,int)" resolve="max" />
                          <node concept="3cmrfG" id="2iHTHheZTA$" role="37wK5m">
                            <property role="3cmrfH" value="1" />
                          </node>
                          <node concept="2OqwBi" id="2iHTHheZTBK" role="37wK5m">
                            <node concept="37vLTw" id="2iHTHheZTBz" role="2Oq$k0">
                              <ref role="3cqZAo" node="2iHTHheZPY5" resolve="table" />
                            </node>
                            <node concept="liA8E" id="2iHTHheZTBL" role="2OqNvi">
                              <ref role="37wK5l" to="dxuu:~JTable.getRowCount()" resolve="getRowCount" />
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHheZPYs" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHheZSBR" role="3clFbG">
            <node concept="37vLTw" id="2iHTHheZS3K" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHheZPXY" resolve="stack" />
            </node>
            <node concept="liA8E" id="2iHTHheZSBS" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="2iHTHheZSBT" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHheZPYa" resolve="scroll" />
              </node>
              <node concept="10M0yZ" id="2iHTHheZSQ_" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHheZPYx" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHheZPYw" role="3cpWs9">
            <property role="TrG5h" value="chart" />
            <node concept="3uibUv" id="2iHTHheZPYy" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="2iHTHheZS3O" role="33vP2m">
              <node concept="1pGfFk" id="2iHTHheZS3U" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;()" resolve="JPanel" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHheZPY$" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHheZSCm" role="3clFbG">
            <node concept="37vLTw" id="2iHTHheZS3X" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHheZPYw" resolve="chart" />
            </node>
            <node concept="liA8E" id="2iHTHheZSCn" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.setLayout(java.awt.LayoutManager)" resolve="setLayout" />
              <node concept="2ShNRf" id="2iHTHheZSQA" role="37wK5m">
                <node concept="1pGfFk" id="2iHTHheZSSX" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~BoxLayout.&lt;init&gt;(java.awt.Container,int)" resolve="BoxLayout" />
                  <node concept="37vLTw" id="2iHTHheZSSY" role="37wK5m">
                    <ref role="3cqZAo" node="2iHTHheZPYw" resolve="chart" />
                  </node>
                  <node concept="10M0yZ" id="2iHTHheZT$0" role="37wK5m">
                    <ref role="1PxDUh" to="dxuu:~BoxLayout" resolve="BoxLayout" />
                    <ref role="3cqZAo" to="dxuu:~BoxLayout.Y_AXIS" resolve="Y_AXIS" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHheZPYD" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHheZSCI" role="3clFbG">
            <node concept="37vLTw" id="2iHTHheZS44" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHheZPYw" resolve="chart" />
            </node>
            <node concept="liA8E" id="2iHTHheZSCJ" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
              <node concept="2YIFZM" id="2iHTHheZST2" role="37wK5m">
                <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                <ref role="37wK5l" to="dxuu:~BorderFactory.createTitledBorder(java.lang.String)" resolve="createTitledBorder" />
                <node concept="Xl_RD" id="2iHTHheZST3" role="37wK5m">
                  <property role="Xl_RC" value="Distribución exclusiva por zona" />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="1DcWWT" id="2iHTHheZPYH" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHheZSTk" role="1DdaDG">
            <node concept="2OqwBi" id="2iHTHheZSD3" role="2Oq$k0">
              <node concept="37vLTw" id="2iHTHheZS4i" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHheZPXw" resolve="r" />
              </node>
              <node concept="liA8E" id="2iHTHheZSD4" role="2OqNvi">
                <ref role="37wK5l" to="qdam:GujVCSESDz" resolve="snapshot" />
              </node>
            </node>
            <node concept="liA8E" id="2iHTHheZSTl" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSpVqK" resolve="zones" />
            </node>
          </node>
          <node concept="3cpWsn" id="2iHTHheZQ0U" role="1Duv9x">
            <property role="TrG5h" value="zone" />
            <node concept="3uibUv" id="2iHTHheZQ0W" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpn4d" resolve="ZoneSpec" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHheZPYJ" role="2LFqv$">
            <node concept="3cpWs8" id="2iHTHheZPYL" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHheZPYK" role="3cpWs9">
                <property role="TrG5h" value="count" />
                <node concept="3uibUv" id="2iHTHheZPYM" role="1tU5fm">
                  <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
                </node>
                <node concept="2OqwBi" id="2iHTHheZSXk" role="33vP2m">
                  <node concept="2OqwBi" id="2iHTHheZSDm" role="2Oq$k0">
                    <node concept="37vLTw" id="2iHTHheZS4u" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHheZPXw" resolve="r" />
                    </node>
                    <node concept="liA8E" id="2iHTHheZSDn" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSESF7" resolve="zoneExclusiveCounts" />
                    </node>
                  </node>
                  <node concept="liA8E" id="2iHTHheZSXl" role="2OqNvi">
                    <ref role="37wK5l" to="33ny:~Map.get(java.lang.Object)" resolve="get" />
                    <node concept="2OqwBi" id="2iHTHheZSXm" role="37wK5m">
                      <node concept="37vLTw" id="2iHTHheZSXn" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHheZQ0U" resolve="zone" />
                      </node>
                      <node concept="liA8E" id="2iHTHheZSXo" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSpn56" resolve="id" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="2iHTHheZPYR" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHheZPYQ" role="3cpWs9">
                <property role="TrG5h" value="scaled" />
                <node concept="10Oyi0" id="2iHTHheZPYS" role="1tU5fm" />
                <node concept="3K4zz7" id="2iHTHheZPZ3" role="33vP2m">
                  <node concept="3clFbC" id="2iHTHheZPYT" role="3K4Cdx">
                    <node concept="2OqwBi" id="2iHTHheZSDG" role="3uHU7B">
                      <node concept="37vLTw" id="2iHTHheZS4A" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHheZPXL" resolve="denominator" />
                      </node>
                      <node concept="liA8E" id="2iHTHheZSDH" role="2OqNvi">
                        <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                      </node>
                    </node>
                    <node concept="3cmrfG" id="2iHTHheZPYV" role="3uHU7w">
                      <property role="3cmrfH" value="0" />
                    </node>
                  </node>
                  <node concept="3cmrfG" id="2iHTHheZPYW" role="3K4E3e">
                    <property role="3cmrfH" value="0" />
                  </node>
                  <node concept="2OqwBi" id="2iHTHheZT_W" role="3K4GZi">
                    <node concept="2OqwBi" id="2iHTHheZSXU" role="2Oq$k0">
                      <node concept="2OqwBi" id="2iHTHheZSE7" role="2Oq$k0">
                        <node concept="37vLTw" id="2iHTHheZS4U" role="2Oq$k0">
                          <ref role="3cqZAo" node="2iHTHheZPYK" resolve="count" />
                        </node>
                        <node concept="liA8E" id="2iHTHheZSE8" role="2OqNvi">
                          <ref role="37wK5l" to="xlxw:~BigInteger.multiply(java.math.BigInteger)" resolve="multiply" />
                          <node concept="2YIFZM" id="2iHTHheZTAC" role="37wK5m">
                            <ref role="1Pybhc" to="xlxw:~BigInteger" resolve="BigInteger" />
                            <ref role="37wK5l" to="xlxw:~BigInteger.valueOf(long)" resolve="valueOf" />
                            <node concept="3cmrfG" id="2iHTHheZTAD" role="37wK5m">
                              <property role="3cmrfH" value="10000" />
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="liA8E" id="2iHTHheZSXV" role="2OqNvi">
                        <ref role="37wK5l" to="xlxw:~BigInteger.divide(java.math.BigInteger)" resolve="divide" />
                        <node concept="37vLTw" id="2iHTHheZSXW" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHheZPXL" resolve="denominator" />
                        </node>
                      </node>
                    </node>
                    <node concept="liA8E" id="2iHTHheZT_X" role="2OqNvi">
                      <ref role="37wK5l" to="xlxw:~BigInteger.intValueExact()" resolve="intValueExact" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="2iHTHheZPZ5" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHheZPZ4" role="3cpWs9">
                <property role="TrG5h" value="line" />
                <node concept="3uibUv" id="2iHTHheZPZ6" role="1tU5fm">
                  <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
                </node>
                <node concept="2ShNRf" id="2iHTHheZS4Y" role="33vP2m">
                  <node concept="1pGfFk" id="2iHTHheZS54" role="2ShVmc">
                    <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;()" resolve="JPanel" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZPZ8" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSEA" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZS57" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPZ4" resolve="line" />
                </node>
                <node concept="liA8E" id="2iHTHheZSEB" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.setLayout(java.awt.LayoutManager)" resolve="setLayout" />
                  <node concept="2ShNRf" id="2iHTHheZSXX" role="37wK5m">
                    <node concept="1pGfFk" id="2iHTHheZT0k" role="2ShVmc">
                      <ref role="37wK5l" to="dxuu:~BoxLayout.&lt;init&gt;(java.awt.Container,int)" resolve="BoxLayout" />
                      <node concept="37vLTw" id="2iHTHheZT0l" role="37wK5m">
                        <ref role="3cqZAo" node="2iHTHheZPZ4" resolve="line" />
                      </node>
                      <node concept="10M0yZ" id="2iHTHheZTA0" role="37wK5m">
                        <ref role="1PxDUh" to="dxuu:~BoxLayout" resolve="BoxLayout" />
                        <ref role="3cqZAo" to="dxuu:~BoxLayout.Y_AXIS" resolve="Y_AXIS" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZPZd" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSEY" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZS5e" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPZ4" resolve="line" />
                </node>
                <node concept="liA8E" id="2iHTHheZSEZ" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setBorder(javax.swing.border.Border)" resolve="setBorder" />
                  <node concept="2YIFZM" id="2iHTHheZT0p" role="37wK5m">
                    <ref role="1Pybhc" to="dxuu:~BorderFactory" resolve="BorderFactory" />
                    <ref role="37wK5l" to="dxuu:~BorderFactory.createEmptyBorder(int,int,int,int)" resolve="createEmptyBorder" />
                    <node concept="3cmrfG" id="2iHTHheZT0q" role="37wK5m">
                      <property role="3cmrfH" value="5" />
                    </node>
                    <node concept="3cmrfG" id="2iHTHheZT0r" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                    <node concept="3cmrfG" id="2iHTHheZT0s" role="37wK5m">
                      <property role="3cmrfH" value="5" />
                    </node>
                    <node concept="3cmrfG" id="2iHTHheZT0t" role="37wK5m">
                      <property role="3cmrfH" value="8" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZPZk" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSFo" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZS5n" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPZ4" resolve="line" />
                </node>
                <node concept="liA8E" id="2iHTHheZSFp" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setAlignmentX(float)" resolve="setAlignmentX" />
                  <node concept="10M0yZ" id="2iHTHheZT0w" role="37wK5m">
                    <ref role="1PxDUh" to="z60i:~Component" resolve="Component" />
                    <ref role="3cqZAo" to="z60i:~Component.LEFT_ALIGNMENT" resolve="LEFT_ALIGNMENT" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="2iHTHheZPZo" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHheZPZn" role="3cpWs9">
                <property role="TrG5h" value="labels" />
                <node concept="3uibUv" id="2iHTHheZPZp" role="1tU5fm">
                  <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
                </node>
                <node concept="2ShNRf" id="2iHTHheZS5q" role="33vP2m">
                  <node concept="1pGfFk" id="2iHTHheZS5O" role="2ShVmc">
                    <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                    <node concept="2ShNRf" id="2iHTHheZSFr" role="37wK5m">
                      <node concept="1pGfFk" id="2iHTHheZSFB" role="2ShVmc">
                        <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;(int,int)" resolve="BorderLayout" />
                        <node concept="3cmrfG" id="2iHTHheZSFC" role="37wK5m">
                          <property role="3cmrfH" value="10" />
                        </node>
                        <node concept="3cmrfG" id="2iHTHheZSFD" role="37wK5m">
                          <property role="3cmrfH" value="0" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="2iHTHheZPZv" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHheZPZu" role="3cpWs9">
                <property role="TrG5h" value="name" />
                <node concept="3uibUv" id="2iHTHheZPZw" role="1tU5fm">
                  <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
                </node>
                <node concept="2ShNRf" id="2iHTHheZS5S" role="33vP2m">
                  <node concept="1pGfFk" id="2iHTHheZS6r" role="2ShVmc">
                    <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                    <node concept="2OqwBi" id="2iHTHheZT0E" role="37wK5m">
                      <node concept="37vLTw" id="2iHTHheZSFG" role="2Oq$k0">
                        <ref role="3cqZAo" node="2iHTHheZQ0U" resolve="zone" />
                      </node>
                      <node concept="liA8E" id="2iHTHheZT0F" role="2OqNvi">
                        <ref role="37wK5l" to="qdam:GujVCSpn5c" resolve="name" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZPZz" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSG6" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZS6v" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPZu" resolve="name" />
                </node>
                <node concept="liA8E" id="2iHTHheZSG7" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setToolTipText(java.lang.String)" resolve="setToolTipText" />
                  <node concept="2OqwBi" id="2iHTHheZTAa" role="37wK5m">
                    <node concept="37vLTw" id="2iHTHheZT0I" role="2Oq$k0">
                      <ref role="3cqZAo" node="2iHTHheZQ0U" resolve="zone" />
                    </node>
                    <node concept="liA8E" id="2iHTHheZTAb" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpn56" resolve="id" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="2iHTHheZPZB" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHheZPZA" role="3cpWs9">
                <property role="TrG5h" value="values" />
                <node concept="3uibUv" id="2iHTHheZPZC" role="1tU5fm">
                  <ref role="3uigEE" to="dxuu:~JLabel" resolve="JLabel" />
                </node>
                <node concept="2ShNRf" id="2iHTHheZS6y" role="33vP2m">
                  <node concept="1pGfFk" id="2iHTHheZSxS" role="2ShVmc">
                    <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String,int)" resolve="JLabel" />
                    <node concept="3cpWs3" id="2iHTHheZSxT" role="37wK5m">
                      <node concept="3cpWs3" id="2iHTHheZSxU" role="3uHU7B">
                        <node concept="37vLTw" id="2iHTHheZSxV" role="3uHU7B">
                          <ref role="3cqZAo" node="2iHTHheZPYK" resolve="count" />
                        </node>
                        <node concept="Xl_RD" id="2iHTHheZSxW" role="3uHU7w">
                          <property role="Xl_RC" value=" asignaciones · " />
                        </node>
                      </node>
                      <node concept="1rXfSq" id="2iHTHheZSxX" role="3uHU7w">
                        <ref role="37wK5l" node="4SLj1$P50mq" resolve="percentOf" />
                        <node concept="37vLTw" id="2iHTHheZSxY" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHheZPYK" resolve="count" />
                        </node>
                        <node concept="37vLTw" id="2iHTHheZSxZ" role="37wK5m">
                          <ref role="3cqZAo" node="2iHTHheZPXL" resolve="denominator" />
                        </node>
                      </node>
                    </node>
                    <node concept="10M0yZ" id="2iHTHheZSGb" role="37wK5m">
                      <ref role="1PxDUh" to="dxuu:~SwingConstants" resolve="SwingConstants" />
                      <ref role="3cqZAo" to="dxuu:~SwingConstants.RIGHT" resolve="RIGHT" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZPZM" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSGA" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSy3" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPZn" resolve="labels" />
                </node>
                <node concept="liA8E" id="2iHTHheZSGB" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
                  <node concept="37vLTw" id="2iHTHheZSGC" role="37wK5m">
                    <ref role="3cqZAo" node="2iHTHheZPZu" resolve="name" />
                  </node>
                  <node concept="10M0yZ" id="2iHTHheZT0M" role="37wK5m">
                    <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                    <ref role="3cqZAo" to="z60i:~BorderLayout.WEST" resolve="WEST" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZPZQ" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSH4" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSy9" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPZn" resolve="labels" />
                </node>
                <node concept="liA8E" id="2iHTHheZSH5" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
                  <node concept="37vLTw" id="2iHTHheZSH6" role="37wK5m">
                    <ref role="3cqZAo" node="2iHTHheZPZA" resolve="values" />
                  </node>
                  <node concept="10M0yZ" id="2iHTHheZT0P" role="37wK5m">
                    <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                    <ref role="3cqZAo" to="z60i:~BorderLayout.EAST" resolve="EAST" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZPZU" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSHr" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSyf" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPZn" resolve="labels" />
                </node>
                <node concept="liA8E" id="2iHTHheZSHs" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setAlignmentX(float)" resolve="setAlignmentX" />
                  <node concept="10M0yZ" id="2iHTHheZT0S" role="37wK5m">
                    <ref role="1PxDUh" to="z60i:~Component" resolve="Component" />
                    <ref role="3cqZAo" to="z60i:~Component.LEFT_ALIGNMENT" resolve="LEFT_ALIGNMENT" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZPZX" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSHL" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSyk" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPZn" resolve="labels" />
                </node>
                <node concept="liA8E" id="2iHTHheZSHM" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setMaximumSize(java.awt.Dimension)" resolve="setMaximumSize" />
                  <node concept="2ShNRf" id="2iHTHheZT0T" role="37wK5m">
                    <node concept="1pGfFk" id="2iHTHheZT1c" role="2ShVmc">
                      <ref role="37wK5l" to="z60i:~Dimension.&lt;init&gt;(int,int)" resolve="Dimension" />
                      <node concept="10M0yZ" id="2iHTHheZTAe" role="37wK5m">
                        <ref role="1PxDUh" to="wyt6:~Integer" resolve="Integer" />
                        <ref role="3cqZAo" to="wyt6:~Integer.MAX_VALUE" resolve="MAX_VALUE" />
                      </node>
                      <node concept="2OqwBi" id="2iHTHheZT1e" role="37wK5m">
                        <node concept="2OqwBi" id="2iHTHheZTAX" role="2Oq$k0">
                          <node concept="37vLTw" id="2iHTHheZTAh" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHheZPZn" resolve="labels" />
                          </node>
                          <node concept="liA8E" id="2iHTHheZTAY" role="2OqNvi">
                            <ref role="37wK5l" to="dxuu:~JComponent.getPreferredSize()" resolve="getPreferredSize" />
                          </node>
                        </node>
                        <node concept="2OwXpG" id="2iHTHheZT1g" role="2OqNvi">
                          <ref role="2Oxat5" to="z60i:~Dimension.height" resolve="height" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3cpWs8" id="2iHTHheZQ05" role="3cqZAp">
              <node concept="3cpWsn" id="2iHTHheZQ04" role="3cpWs9">
                <property role="TrG5h" value="bar" />
                <node concept="3uibUv" id="2iHTHheZQ06" role="1tU5fm">
                  <ref role="3uigEE" to="dxuu:~JProgressBar" resolve="JProgressBar" />
                </node>
                <node concept="2ShNRf" id="2iHTHheZSyz" role="33vP2m">
                  <node concept="1pGfFk" id="2iHTHheZSz4" role="2ShVmc">
                    <ref role="37wK5l" to="dxuu:~JProgressBar.&lt;init&gt;(int,int)" resolve="JProgressBar" />
                    <node concept="3cmrfG" id="2iHTHheZSz5" role="37wK5m">
                      <property role="3cmrfH" value="0" />
                    </node>
                    <node concept="3cmrfG" id="2iHTHheZSz6" role="37wK5m">
                      <property role="3cmrfH" value="10000" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZQ0a" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSIc" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSz9" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZQ04" resolve="bar" />
                </node>
                <node concept="liA8E" id="2iHTHheZSId" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JProgressBar.setValue(int)" resolve="setValue" />
                  <node concept="37vLTw" id="2iHTHheZSIe" role="37wK5m">
                    <ref role="3cqZAo" node="2iHTHheZPYQ" resolve="scaled" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZQ0d" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSIo" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSze" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZQ04" resolve="bar" />
                </node>
                <node concept="liA8E" id="2iHTHheZSIp" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JProgressBar.setStringPainted(boolean)" resolve="setStringPainted" />
                  <node concept="3clFbT" id="2iHTHheZSIq" role="37wK5m" />
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZQ0g" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSIK" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSzj" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZQ04" resolve="bar" />
                </node>
                <node concept="liA8E" id="2iHTHheZSIL" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setPreferredSize(java.awt.Dimension)" resolve="setPreferredSize" />
                  <node concept="2ShNRf" id="2iHTHheZT1p" role="37wK5m">
                    <node concept="1pGfFk" id="2iHTHheZT1A" role="2ShVmc">
                      <ref role="37wK5l" to="z60i:~Dimension.&lt;init&gt;(int,int)" resolve="Dimension" />
                      <node concept="3cmrfG" id="2iHTHheZT1B" role="37wK5m">
                        <property role="3cmrfH" value="300" />
                      </node>
                      <node concept="3cmrfG" id="2iHTHheZT1C" role="37wK5m">
                        <property role="3cmrfH" value="20" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZQ0l" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSJa" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSzq" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZQ04" resolve="bar" />
                </node>
                <node concept="liA8E" id="2iHTHheZSJb" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setMinimumSize(java.awt.Dimension)" resolve="setMinimumSize" />
                  <node concept="2ShNRf" id="2iHTHheZT1D" role="37wK5m">
                    <node concept="1pGfFk" id="2iHTHheZT1Q" role="2ShVmc">
                      <ref role="37wK5l" to="z60i:~Dimension.&lt;init&gt;(int,int)" resolve="Dimension" />
                      <node concept="3cmrfG" id="2iHTHheZT1R" role="37wK5m">
                        <property role="3cmrfH" value="0" />
                      </node>
                      <node concept="3cmrfG" id="2iHTHheZT1S" role="37wK5m">
                        <property role="3cmrfH" value="20" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZQ0q" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSJ$" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSzx" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZQ04" resolve="bar" />
                </node>
                <node concept="liA8E" id="2iHTHheZSJ_" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setMaximumSize(java.awt.Dimension)" resolve="setMaximumSize" />
                  <node concept="2ShNRf" id="2iHTHheZT1T" role="37wK5m">
                    <node concept="1pGfFk" id="2iHTHheZT2c" role="2ShVmc">
                      <ref role="37wK5l" to="z60i:~Dimension.&lt;init&gt;(int,int)" resolve="Dimension" />
                      <node concept="10M0yZ" id="2iHTHheZTAl" role="37wK5m">
                        <ref role="1PxDUh" to="wyt6:~Integer" resolve="Integer" />
                        <ref role="3cqZAo" to="wyt6:~Integer.MAX_VALUE" resolve="MAX_VALUE" />
                      </node>
                      <node concept="3cmrfG" id="2iHTHheZT2e" role="37wK5m">
                        <property role="3cmrfH" value="20" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZQ0v" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSJY" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSzC" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZQ04" resolve="bar" />
                </node>
                <node concept="liA8E" id="2iHTHheZSJZ" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setAlignmentX(float)" resolve="setAlignmentX" />
                  <node concept="10M0yZ" id="2iHTHheZT2h" role="37wK5m">
                    <ref role="1PxDUh" to="z60i:~Component" resolve="Component" />
                    <ref role="3cqZAo" to="z60i:~Component.LEFT_ALIGNMENT" resolve="LEFT_ALIGNMENT" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZQ0y" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSKr" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSzH" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPZ4" resolve="line" />
                </node>
                <node concept="liA8E" id="2iHTHheZSKs" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
                  <node concept="37vLTw" id="2iHTHheZSKt" role="37wK5m">
                    <ref role="3cqZAo" node="2iHTHheZPZn" resolve="labels" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZQ0_" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSKS" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSzM" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPZ4" resolve="line" />
                </node>
                <node concept="liA8E" id="2iHTHheZSKT" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
                  <node concept="2YIFZM" id="2iHTHheZT2k" role="37wK5m">
                    <ref role="1Pybhc" to="dxuu:~Box" resolve="Box" />
                    <ref role="37wK5l" to="dxuu:~Box.createVerticalStrut(int)" resolve="createVerticalStrut" />
                    <node concept="3cmrfG" id="2iHTHheZT2l" role="37wK5m">
                      <property role="3cmrfH" value="4" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZQ0D" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSLm" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSzS" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPZ4" resolve="line" />
                </node>
                <node concept="liA8E" id="2iHTHheZSLn" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
                  <node concept="37vLTw" id="2iHTHheZSLo" role="37wK5m">
                    <ref role="3cqZAo" node="2iHTHheZQ04" resolve="bar" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZQ0G" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSLG" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZSzX" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPZ4" resolve="line" />
                </node>
                <node concept="liA8E" id="2iHTHheZSLH" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JComponent.setMaximumSize(java.awt.Dimension)" resolve="setMaximumSize" />
                  <node concept="2ShNRf" id="2iHTHheZT2m" role="37wK5m">
                    <node concept="1pGfFk" id="2iHTHheZT2D" role="2ShVmc">
                      <ref role="37wK5l" to="z60i:~Dimension.&lt;init&gt;(int,int)" resolve="Dimension" />
                      <node concept="10M0yZ" id="2iHTHheZTAo" role="37wK5m">
                        <ref role="1PxDUh" to="wyt6:~Integer" resolve="Integer" />
                        <ref role="3cqZAo" to="wyt6:~Integer.MAX_VALUE" resolve="MAX_VALUE" />
                      </node>
                      <node concept="2OqwBi" id="2iHTHheZT2F" role="37wK5m">
                        <node concept="2OqwBi" id="2iHTHheZTBi" role="2Oq$k0">
                          <node concept="37vLTw" id="2iHTHheZTAr" role="2Oq$k0">
                            <ref role="3cqZAo" node="2iHTHheZPZ4" resolve="line" />
                          </node>
                          <node concept="liA8E" id="2iHTHheZTBj" role="2OqNvi">
                            <ref role="37wK5l" to="dxuu:~JComponent.getPreferredSize()" resolve="getPreferredSize" />
                          </node>
                        </node>
                        <node concept="2OwXpG" id="2iHTHheZT2H" role="2OqNvi">
                          <ref role="2Oxat5" to="z60i:~Dimension.height" resolve="height" />
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZQ0N" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSMl" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZS$e" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPYw" resolve="chart" />
                </node>
                <node concept="liA8E" id="2iHTHheZSMm" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
                  <node concept="37vLTw" id="2iHTHheZSMn" role="37wK5m">
                    <ref role="3cqZAo" node="2iHTHheZPZ4" resolve="line" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="2iHTHheZQ0Q" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSMM" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZS$j" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPYw" resolve="chart" />
                </node>
                <node concept="liA8E" id="2iHTHheZSMN" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
                  <node concept="2YIFZM" id="2iHTHheZT2S" role="37wK5m">
                    <ref role="1Pybhc" to="dxuu:~Box" resolve="Box" />
                    <ref role="37wK5l" to="dxuu:~Box.createVerticalStrut(int)" resolve="createVerticalStrut" />
                    <node concept="3cmrfG" id="2iHTHheZT2T" role="37wK5m">
                      <property role="3cmrfH" value="3" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="2iHTHheZQ0Z" role="3cqZAp">
          <node concept="3clFbC" id="2iHTHheZQ10" role="3clFbw">
            <node concept="2OqwBi" id="2iHTHheZSMZ" role="3uHU7B">
              <node concept="37vLTw" id="2iHTHheZS$p" role="2Oq$k0">
                <ref role="3cqZAo" node="2iHTHheZPXL" resolve="denominator" />
              </node>
              <node concept="liA8E" id="2iHTHheZSN0" role="2OqNvi">
                <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
              </node>
            </node>
            <node concept="3cmrfG" id="2iHTHheZQ12" role="3uHU7w">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
          <node concept="3clFbS" id="2iHTHheZQ14" role="3clFbx">
            <node concept="3clFbF" id="2iHTHheZQ15" role="3cqZAp">
              <node concept="2OqwBi" id="2iHTHheZSNr" role="3clFbG">
                <node concept="37vLTw" id="2iHTHheZS$t" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPYw" resolve="chart" />
                </node>
                <node concept="liA8E" id="2iHTHheZSNs" role="2OqNvi">
                  <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
                  <node concept="2ShNRf" id="2iHTHheZT2U" role="37wK5m">
                    <node concept="1pGfFk" id="2iHTHheZTeZ" role="2ShVmc">
                      <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                      <node concept="Xl_RD" id="2iHTHheZTf0" role="37wK5m">
                        <property role="Xl_RC" value="Sin asignaciones exploradas." />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHheZQ1a" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHheZQ19" role="3cpWs9">
            <property role="TrG5h" value="denominatorLabel" />
            <node concept="3uibUv" id="2iHTHheZQ1b" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="3K4zz7" id="2iHTHheZQ1n" role="33vP2m">
              <node concept="2OqwBi" id="2iHTHheZSNC" role="3K4Cdx">
                <node concept="37vLTw" id="2iHTHheZS$z" role="2Oq$k0">
                  <ref role="3cqZAo" node="2iHTHheZPXw" resolve="r" />
                </node>
                <node concept="liA8E" id="2iHTHheZSND" role="2OqNvi">
                  <ref role="37wK5l" to="qdam:GujVCSESEd" resolve="isComplete" />
                </node>
              </node>
              <node concept="3cpWs3" id="2iHTHheZQ1d" role="3K4E3e">
                <node concept="3cpWs3" id="2iHTHheZQ1e" role="3uHU7B">
                  <node concept="Xl_RD" id="2iHTHheZQ1f" role="3uHU7B">
                    <property role="Xl_RC" value="Denominador efectivo: universo completo (" />
                  </node>
                  <node concept="37vLTw" id="2iHTHheZQ1g" role="3uHU7w">
                    <ref role="3cqZAo" node="2iHTHheZPXL" resolve="denominator" />
                  </node>
                </node>
                <node concept="Xl_RD" id="2iHTHheZQ1h" role="3uHU7w">
                  <property role="Xl_RC" value=" asignaciones)." />
                </node>
              </node>
              <node concept="3cpWs3" id="2iHTHheZQ1i" role="3K4GZi">
                <node concept="3cpWs3" id="2iHTHheZQ1j" role="3uHU7B">
                  <node concept="Xl_RD" id="2iHTHheZQ1k" role="3uHU7B">
                    <property role="Xl_RC" value="Denominador efectivo: " />
                  </node>
                  <node concept="37vLTw" id="2iHTHheZQ1l" role="3uHU7w">
                    <ref role="3cqZAo" node="2iHTHheZPXL" resolve="denominator" />
                  </node>
                </node>
                <node concept="Xl_RD" id="2iHTHheZQ1m" role="3uHU7w">
                  <property role="Xl_RC" value=" asignaciones exploradas (análisis parcial)." />
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHheZQ1o" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHheZSO4" role="3clFbG">
            <node concept="37vLTw" id="2iHTHheZS$B" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHheZPYw" resolve="chart" />
            </node>
            <node concept="liA8E" id="2iHTHheZSO5" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component)" resolve="add" />
              <node concept="2ShNRf" id="2iHTHheZTf1" role="37wK5m">
                <node concept="1pGfFk" id="2iHTHheZTfp" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JLabel.&lt;init&gt;(java.lang.String)" resolve="JLabel" />
                  <node concept="37vLTw" id="2iHTHheZTfq" role="37wK5m">
                    <ref role="3cqZAo" node="2iHTHheZQ19" resolve="denominatorLabel" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHheZQ1s" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHheZSOy" role="3clFbG">
            <node concept="37vLTw" id="2iHTHheZS$H" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHheZPXY" resolve="stack" />
            </node>
            <node concept="liA8E" id="2iHTHheZSOz" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="2iHTHheZSO$" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHheZPYw" resolve="chart" />
              </node>
              <node concept="10M0yZ" id="2iHTHheZTft" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="2iHTHheZQ1x" role="3cqZAp">
          <node concept="3cpWsn" id="2iHTHheZQ1w" role="3cpWs9">
            <property role="TrG5h" value="aligned" />
            <node concept="3uibUv" id="2iHTHheZQ1y" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
            </node>
            <node concept="2ShNRf" id="2iHTHheZS$L" role="33vP2m">
              <node concept="1pGfFk" id="2iHTHheZS_b" role="2ShVmc">
                <ref role="37wK5l" to="dxuu:~JPanel.&lt;init&gt;(java.awt.LayoutManager)" resolve="JPanel" />
                <node concept="2ShNRf" id="2iHTHheZSOA" role="37wK5m">
                  <node concept="1pGfFk" id="2iHTHheZSOD" role="2ShVmc">
                    <ref role="37wK5l" to="z60i:~BorderLayout.&lt;init&gt;()" resolve="BorderLayout" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHheZQ1_" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHheZSP4" role="3clFbG">
            <node concept="37vLTw" id="2iHTHheZS_f" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHheZQ1w" resolve="aligned" />
            </node>
            <node concept="liA8E" id="2iHTHheZSP5" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="37vLTw" id="2iHTHheZSP6" role="37wK5m">
                <ref role="3cqZAo" node="2iHTHheZPXY" resolve="stack" />
              </node>
              <node concept="10M0yZ" id="2iHTHheZTfw" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.NORTH" resolve="NORTH" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="2iHTHheZQ1D" role="3cqZAp">
          <node concept="2OqwBi" id="2iHTHheZSPy" role="3clFbG">
            <node concept="37vLTw" id="2iHTHheZS_l" role="2Oq$k0">
              <ref role="3cqZAo" node="2iHTHheZPXz" resolve="panel" />
            </node>
            <node concept="liA8E" id="2iHTHheZSPz" role="2OqNvi">
              <ref role="37wK5l" to="z60i:~Container.add(java.awt.Component,java.lang.Object)" resolve="add" />
              <node concept="2ShNRf" id="2iHTHheZTfx" role="37wK5m">
                <node concept="1pGfFk" id="2iHTHheZTzI" role="2ShVmc">
                  <ref role="37wK5l" to="dxuu:~JScrollPane.&lt;init&gt;(java.awt.Component)" resolve="JScrollPane" />
                  <node concept="37vLTw" id="2iHTHheZTzJ" role="37wK5m">
                    <ref role="3cqZAo" node="2iHTHheZQ1w" resolve="aligned" />
                  </node>
                </node>
              </node>
              <node concept="10M0yZ" id="2iHTHheZTzM" role="37wK5m">
                <ref role="1PxDUh" to="z60i:~BorderLayout" resolve="BorderLayout" />
                <ref role="3cqZAo" to="z60i:~BorderLayout.CENTER" resolve="CENTER" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="2iHTHheZQ1I" role="3cqZAp">
          <node concept="37vLTw" id="2iHTHheZQ1J" role="3cqZAk">
            <ref role="3cqZAo" node="2iHTHheZPXz" resolve="panel" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="2iHTHheZQ1K" role="1B3o_S" />
      <node concept="3uibUv" id="2iHTHheZQ1L" role="3clF45">
        <ref role="3uigEE" to="dxuu:~JPanel" resolve="JPanel" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$PTI$N" role="jymVt">
      <property role="TrG5h" value="readableTable" />
      <node concept="37vLTG" id="4SLj1$PTI$O" role="3clF46">
        <property role="TrG5h" value="model" />
        <node concept="3uibUv" id="4SLj1$PTI$P" role="1tU5fm">
          <ref role="3uigEE" to="c8ee:~DefaultTableModel" resolve="DefaultTableModel" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$PTI$Q" role="3clF46">
        <property role="TrG5h" value="ids" />
        <property role="3TUv4t" value="true" />
        <node concept="3uibUv" id="4SLj1$PTI$R" role="1tU5fm">
          <ref role="3uigEE" to="33ny:~List" resolve="List" />
          <node concept="10Q1$e" id="4SLj1$PTI$T" role="11_B2D">
            <node concept="3uibUv" id="4SLj1$PTI$S" role="10Q1$1">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$PTI$U" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$PTI$W" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PTI$V" role="3cpWs9">
            <property role="TrG5h" value="table" />
            <node concept="3uibUv" id="4SLj1$PTI$X" role="1tU5fm">
              <ref role="3uigEE" to="dxuu:~JTable" resolve="JTable" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PTI$Y" role="33vP2m">
              <node concept="YeOm9" id="4SLj1$PTI$Z" role="2ShVmc">
                <node concept="1Y3b0j" id="4SLj1$PTI_0" role="YeSDq">
                  <ref role="1Y3XeK" to="dxuu:~JTable" resolve="JTable" />
                  <ref role="37wK5l" to="dxuu:~JTable.&lt;init&gt;(javax.swing.table.TableModel)" resolve="JTable" />
                  <node concept="3clFb_" id="4SLj1$PTI_1" role="jymVt">
                    <property role="TrG5h" value="getScrollableTracksViewportWidth" />
                    <node concept="2AHcQZ" id="4SLj1$PTI_2" role="2AJF6D">
                      <ref role="2AI5Lk" to="wyt6:~Override" resolve="Override" />
                    </node>
                    <node concept="3clFbS" id="4SLj1$PTI_3" role="3clF47">
                      <node concept="3cpWs6" id="4SLj1$PTI_4" role="3cqZAp">
                        <node concept="1Wc70l" id="4SLj1$PTI_5" role="3cqZAk">
                          <node concept="3y3z36" id="4SLj1$PTI_6" role="3uHU7B">
                            <node concept="1rXfSq" id="4SLj1$PTI_7" role="3uHU7B">
                              <ref role="37wK5l" to="z60i:~Component.getParent()" resolve="getParent" />
                            </node>
                            <node concept="10Nm6u" id="4SLj1$PTI_8" role="3uHU7w" />
                          </node>
                          <node concept="2d3UOw" id="4SLj1$PTI_9" role="3uHU7w">
                            <node concept="2OqwBi" id="4SLj1$PTIIA" role="3uHU7B">
                              <node concept="1rXfSq" id="4SLj1$PTI_b" role="2Oq$k0">
                                <ref role="37wK5l" to="z60i:~Component.getParent()" resolve="getParent" />
                              </node>
                              <node concept="liA8E" id="4SLj1$PTIIB" role="2OqNvi">
                                <ref role="37wK5l" to="z60i:~Component.getWidth()" resolve="getWidth" />
                              </node>
                            </node>
                            <node concept="2OqwBi" id="4SLj1$PTI_c" role="3uHU7w">
                              <node concept="1rXfSq" id="4SLj1$PTI_d" role="2Oq$k0">
                                <ref role="37wK5l" to="dxuu:~JComponent.getPreferredSize()" resolve="getPreferredSize" />
                              </node>
                              <node concept="2OwXpG" id="4SLj1$PTI_e" role="2OqNvi">
                                <ref role="2Oxat5" to="z60i:~Dimension.width" resolve="width" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="3Tm1VV" id="4SLj1$PTI_f" role="1B3o_S" />
                    <node concept="10P_77" id="4SLj1$PTI_g" role="3clF45" />
                  </node>
                  <node concept="3clFb_" id="4SLj1$PTI_h" role="jymVt">
                    <property role="TrG5h" value="getToolTipText" />
                    <node concept="2AHcQZ" id="4SLj1$PTI_i" role="2AJF6D">
                      <ref role="2AI5Lk" to="wyt6:~Override" resolve="Override" />
                    </node>
                    <node concept="37vLTG" id="4SLj1$PTI_j" role="3clF46">
                      <property role="TrG5h" value="e" />
                      <node concept="3uibUv" id="4SLj1$PTI_k" role="1tU5fm">
                        <ref role="3uigEE" to="hyam:~MouseEvent" resolve="MouseEvent" />
                      </node>
                    </node>
                    <node concept="3clFbS" id="4SLj1$PTI_l" role="3clF47">
                      <node concept="3cpWs8" id="4SLj1$PTI_n" role="3cqZAp">
                        <node concept="3cpWsn" id="4SLj1$PTI_m" role="3cpWs9">
                          <property role="TrG5h" value="row" />
                          <node concept="10Oyi0" id="4SLj1$PTI_o" role="1tU5fm" />
                          <node concept="1rXfSq" id="4SLj1$PTI_p" role="33vP2m">
                            <ref role="37wK5l" to="dxuu:~JTable.rowAtPoint(java.awt.Point)" resolve="rowAtPoint" />
                            <node concept="2OqwBi" id="4SLj1$PTIKo" role="37wK5m">
                              <node concept="37vLTw" id="4SLj1$PTIIG" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$PTI_j" resolve="e" />
                              </node>
                              <node concept="liA8E" id="4SLj1$PTIKp" role="2OqNvi">
                                <ref role="37wK5l" to="hyam:~MouseEvent.getPoint()" resolve="getPoint" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3cpWs8" id="4SLj1$PTI_s" role="3cqZAp">
                        <node concept="3cpWsn" id="4SLj1$PTI_r" role="3cpWs9">
                          <property role="TrG5h" value="col" />
                          <node concept="10Oyi0" id="4SLj1$PTI_t" role="1tU5fm" />
                          <node concept="1rXfSq" id="4SLj1$PTI_u" role="33vP2m">
                            <ref role="37wK5l" to="dxuu:~JTable.columnAtPoint(java.awt.Point)" resolve="columnAtPoint" />
                            <node concept="2OqwBi" id="4SLj1$PTIKy" role="37wK5m">
                              <node concept="37vLTw" id="4SLj1$PTIIM" role="2Oq$k0">
                                <ref role="3cqZAo" node="4SLj1$PTI_j" resolve="e" />
                              </node>
                              <node concept="liA8E" id="4SLj1$PTIKz" role="2OqNvi">
                                <ref role="37wK5l" to="hyam:~MouseEvent.getPoint()" resolve="getPoint" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3clFbJ" id="4SLj1$PTI_w" role="3cqZAp">
                        <node concept="22lmx$" id="4SLj1$PTI_x" role="3clFbw">
                          <node concept="3eOVzh" id="4SLj1$PTI_y" role="3uHU7B">
                            <node concept="37vLTw" id="4SLj1$PTI_z" role="3uHU7B">
                              <ref role="3cqZAo" node="4SLj1$PTI_m" resolve="row" />
                            </node>
                            <node concept="3cmrfG" id="4SLj1$PTI_$" role="3uHU7w">
                              <property role="3cmrfH" value="0" />
                            </node>
                          </node>
                          <node concept="3eOVzh" id="4SLj1$PTI__" role="3uHU7w">
                            <node concept="37vLTw" id="4SLj1$PTI_A" role="3uHU7B">
                              <ref role="3cqZAo" node="4SLj1$PTI_r" resolve="col" />
                            </node>
                            <node concept="3cmrfG" id="4SLj1$PTI_B" role="3uHU7w">
                              <property role="3cmrfH" value="0" />
                            </node>
                          </node>
                        </node>
                        <node concept="3clFbS" id="4SLj1$PTI_E" role="3clFbx">
                          <node concept="3cpWs6" id="4SLj1$PTI_C" role="3cqZAp">
                            <node concept="10Nm6u" id="4SLj1$PTI_D" role="3cqZAk" />
                          </node>
                        </node>
                      </node>
                      <node concept="3cpWs8" id="4SLj1$PTI_G" role="3cqZAp">
                        <node concept="3cpWsn" id="4SLj1$PTI_F" role="3cpWs9">
                          <property role="TrG5h" value="mr" />
                          <node concept="10Oyi0" id="4SLj1$PTI_H" role="1tU5fm" />
                          <node concept="1rXfSq" id="4SLj1$PTI_I" role="33vP2m">
                            <ref role="37wK5l" to="dxuu:~JTable.convertRowIndexToModel(int)" resolve="convertRowIndexToModel" />
                            <node concept="37vLTw" id="4SLj1$PTI_J" role="37wK5m">
                              <ref role="3cqZAo" node="4SLj1$PTI_m" resolve="row" />
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3cpWs8" id="4SLj1$PTI_L" role="3cqZAp">
                        <node concept="3cpWsn" id="4SLj1$PTI_K" role="3cpWs9">
                          <property role="TrG5h" value="mc" />
                          <node concept="10Oyi0" id="4SLj1$PTI_M" role="1tU5fm" />
                          <node concept="1rXfSq" id="4SLj1$PTI_N" role="33vP2m">
                            <ref role="37wK5l" to="dxuu:~JTable.convertColumnIndexToModel(int)" resolve="convertColumnIndexToModel" />
                            <node concept="37vLTw" id="4SLj1$PTI_O" role="37wK5m">
                              <ref role="3cqZAo" node="4SLj1$PTI_r" resolve="col" />
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3clFbJ" id="4SLj1$PTI_P" role="3cqZAp">
                        <node concept="1Wc70l" id="4SLj1$PTI_Q" role="3clFbw">
                          <node concept="1Wc70l" id="4SLj1$PTI_R" role="3uHU7B">
                            <node concept="3eOVzh" id="4SLj1$PTI_S" role="3uHU7B">
                              <node concept="37vLTw" id="4SLj1$PTI_T" role="3uHU7B">
                                <ref role="3cqZAo" node="4SLj1$PTI_F" resolve="mr" />
                              </node>
                              <node concept="2OqwBi" id="4SLj1$PTINu" role="3uHU7w">
                                <node concept="37vLTw" id="4SLj1$PTIIS" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$PTI$Q" resolve="ids" />
                                </node>
                                <node concept="liA8E" id="4SLj1$PTINv" role="2OqNvi">
                                  <ref role="37wK5l" to="33ny:~List.size()" resolve="size" />
                                </node>
                              </node>
                            </node>
                            <node concept="3eOVzh" id="4SLj1$PTI_V" role="3uHU7w">
                              <node concept="37vLTw" id="4SLj1$PTI_W" role="3uHU7B">
                                <ref role="3cqZAo" node="4SLj1$PTI_K" resolve="mc" />
                              </node>
                              <node concept="2OqwBi" id="4SLj1$PTI_X" role="3uHU7w">
                                <node concept="2OqwBi" id="4SLj1$PTIQq" role="2Oq$k0">
                                  <node concept="37vLTw" id="4SLj1$PTIIY" role="2Oq$k0">
                                    <ref role="3cqZAo" node="4SLj1$PTI$Q" resolve="ids" />
                                  </node>
                                  <node concept="liA8E" id="4SLj1$PTIQr" role="2OqNvi">
                                    <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                                    <node concept="37vLTw" id="4SLj1$PTIQs" role="37wK5m">
                                      <ref role="3cqZAo" node="4SLj1$PTI_F" resolve="mr" />
                                    </node>
                                  </node>
                                </node>
                                <node concept="1Rwk04" id="4SLj1$PTK6c" role="2OqNvi" />
                              </node>
                            </node>
                          </node>
                          <node concept="3y3z36" id="4SLj1$PTIA1" role="3uHU7w">
                            <node concept="AH0OO" id="4SLj1$PTIA2" role="3uHU7B">
                              <node concept="2OqwBi" id="4SLj1$PTITn" role="AHHXb">
                                <node concept="37vLTw" id="4SLj1$PTIJ5" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$PTI$Q" resolve="ids" />
                                </node>
                                <node concept="liA8E" id="4SLj1$PTITo" role="2OqNvi">
                                  <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                                  <node concept="37vLTw" id="4SLj1$PTITp" role="37wK5m">
                                    <ref role="3cqZAo" node="4SLj1$PTI_F" resolve="mr" />
                                  </node>
                                </node>
                              </node>
                              <node concept="37vLTw" id="4SLj1$PTIA5" role="AHEQo">
                                <ref role="3cqZAo" node="4SLj1$PTI_K" resolve="mc" />
                              </node>
                            </node>
                            <node concept="10Nm6u" id="4SLj1$PTIA6" role="3uHU7w" />
                          </node>
                        </node>
                        <node concept="3clFbS" id="4SLj1$PTIAc" role="3clFbx">
                          <node concept="3cpWs6" id="4SLj1$PTIA7" role="3cqZAp">
                            <node concept="AH0OO" id="4SLj1$PTIA8" role="3cqZAk">
                              <node concept="2OqwBi" id="4SLj1$PTIWk" role="AHHXb">
                                <node concept="37vLTw" id="4SLj1$PTIJc" role="2Oq$k0">
                                  <ref role="3cqZAo" node="4SLj1$PTI$Q" resolve="ids" />
                                </node>
                                <node concept="liA8E" id="4SLj1$PTIWl" role="2OqNvi">
                                  <ref role="37wK5l" to="33ny:~List.get(int)" resolve="get" />
                                  <node concept="37vLTw" id="4SLj1$PTIWm" role="37wK5m">
                                    <ref role="3cqZAo" node="4SLj1$PTI_F" resolve="mr" />
                                  </node>
                                </node>
                              </node>
                              <node concept="37vLTw" id="4SLj1$PTIAb" role="AHEQo">
                                <ref role="3cqZAo" node="4SLj1$PTI_K" resolve="mc" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3cpWs8" id="4SLj1$PTIAe" role="3cqZAp">
                        <node concept="3cpWsn" id="4SLj1$PTIAd" role="3cpWs9">
                          <property role="TrG5h" value="value" />
                          <node concept="3uibUv" id="4SLj1$PTIAf" role="1tU5fm">
                            <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                          </node>
                          <node concept="2OqwBi" id="4SLj1$PTIJD" role="33vP2m">
                            <node concept="1rXfSq" id="4SLj1$PTIAh" role="2Oq$k0">
                              <ref role="37wK5l" to="dxuu:~JTable.getModel()" resolve="getModel" />
                            </node>
                            <node concept="liA8E" id="4SLj1$PTIJE" role="2OqNvi">
                              <ref role="37wK5l" to="c8ee:~TableModel.getValueAt(int,int)" resolve="getValueAt" />
                              <node concept="37vLTw" id="4SLj1$PTIJF" role="37wK5m">
                                <ref role="3cqZAo" node="4SLj1$PTI_F" resolve="mr" />
                              </node>
                              <node concept="37vLTw" id="4SLj1$PTIJG" role="37wK5m">
                                <ref role="3cqZAo" node="4SLj1$PTI_K" resolve="mc" />
                              </node>
                            </node>
                          </node>
                        </node>
                      </node>
                      <node concept="3cpWs6" id="4SLj1$PTIAk" role="3cqZAp">
                        <node concept="3K4zz7" id="4SLj1$PTIAq" role="3cqZAk">
                          <node concept="3clFbC" id="4SLj1$PTIAl" role="3K4Cdx">
                            <node concept="37vLTw" id="4SLj1$PTIAm" role="3uHU7B">
                              <ref role="3cqZAo" node="4SLj1$PTIAd" resolve="value" />
                            </node>
                            <node concept="10Nm6u" id="4SLj1$PTIAn" role="3uHU7w" />
                          </node>
                          <node concept="10Nm6u" id="4SLj1$PTIAo" role="3K4E3e" />
                          <node concept="2OqwBi" id="4SLj1$PTIWO" role="3K4GZi">
                            <node concept="37vLTw" id="4SLj1$PTIJL" role="2Oq$k0">
                              <ref role="3cqZAo" node="4SLj1$PTIAd" resolve="value" />
                            </node>
                            <node concept="liA8E" id="4SLj1$PTIWP" role="2OqNvi">
                              <ref role="37wK5l" to="wyt6:~Object.toString()" resolve="toString" />
                            </node>
                          </node>
                        </node>
                      </node>
                    </node>
                    <node concept="3Tm1VV" id="4SLj1$PTIAr" role="1B3o_S" />
                    <node concept="3uibUv" id="4SLj1$PTIAs" role="3clF45">
                      <ref role="3uigEE" to="wyt6:~String" resolve="String" />
                    </node>
                  </node>
                  <node concept="37vLTw" id="4SLj1$PTIAt" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$PTI$O" resolve="model" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PTIAu" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PTIX1" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PTIJP" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PTI$V" resolve="table" />
            </node>
            <node concept="liA8E" id="4SLj1$PTIX2" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTable.setFillsViewportHeight(boolean)" resolve="setFillsViewportHeight" />
              <node concept="3clFbT" id="4SLj1$PTIX3" role="37wK5m">
                <property role="3clFbU" value="true" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PTIAx" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PTIXf" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PTIJU" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PTI$V" resolve="table" />
            </node>
            <node concept="liA8E" id="4SLj1$PTIXg" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTable.setRowHeight(int)" resolve="setRowHeight" />
              <node concept="2YIFZM" id="4SLj1$PTIXT" role="37wK5m">
                <ref role="1Pybhc" to="wyt6:~Math" resolve="Math" />
                <ref role="37wK5l" to="wyt6:~Math.max(int,int)" resolve="max" />
                <node concept="3cmrfG" id="4SLj1$PTIXU" role="37wK5m">
                  <property role="3cmrfH" value="32" />
                </node>
                <node concept="2OqwBi" id="4SLj1$PTIYI" role="37wK5m">
                  <node concept="37vLTw" id="4SLj1$PTIYx" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$PTI$V" resolve="table" />
                  </node>
                  <node concept="liA8E" id="4SLj1$PTIYJ" role="2OqNvi">
                    <ref role="37wK5l" to="dxuu:~JTable.getRowHeight()" resolve="getRowHeight" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PTIAA" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PTIXv" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PTIK1" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PTI$V" resolve="table" />
            </node>
            <node concept="liA8E" id="4SLj1$PTIXw" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JTable.setAutoResizeMode(int)" resolve="setAutoResizeMode" />
              <node concept="10M0yZ" id="4SLj1$PTIXY" role="37wK5m">
                <ref role="1PxDUh" to="dxuu:~JTable" resolve="JTable" />
                <ref role="3cqZAo" to="dxuu:~JTable.AUTO_RESIZE_SUBSEQUENT_COLUMNS" resolve="AUTO_RESIZE_SUBSEQUENT_COLUMNS" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PTIAD" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PTIYs" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PTIXP" role="2Oq$k0">
              <node concept="37vLTw" id="4SLj1$PTIKe" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PTI$V" resolve="table" />
              </node>
              <node concept="liA8E" id="4SLj1$PTIXQ" role="2OqNvi">
                <ref role="37wK5l" to="dxuu:~JTable.getTableHeader()" resolve="getTableHeader" />
              </node>
            </node>
            <node concept="liA8E" id="4SLj1$PTIYt" role="2OqNvi">
              <ref role="37wK5l" to="c8ee:~JTableHeader.setReorderingAllowed(boolean)" resolve="setReorderingAllowed" />
              <node concept="3clFbT" id="4SLj1$PTIYu" role="37wK5m" />
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$PTIAH" role="3cqZAp">
          <node concept="37vLTw" id="4SLj1$PTIAI" role="3cqZAk">
            <ref role="3cqZAo" node="4SLj1$PTI$V" resolve="table" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PTIAJ" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$PTIAK" role="3clF45">
        <ref role="3uigEE" to="dxuu:~JTable" resolve="JTable" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$PQpZB" role="jymVt">
      <property role="TrG5h" value="alignRight" />
      <node concept="37vLTG" id="4SLj1$PQpZC" role="3clF46">
        <property role="TrG5h" value="table" />
        <node concept="3uibUv" id="4SLj1$PQpZD" role="1tU5fm">
          <ref role="3uigEE" to="dxuu:~JTable" resolve="JTable" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$PQpZE" role="3clF46">
        <property role="TrG5h" value="column" />
        <node concept="10Oyi0" id="4SLj1$PQpZF" role="1tU5fm" />
      </node>
      <node concept="3clFbS" id="4SLj1$PQpZG" role="3clF47">
        <node concept="3cpWs8" id="4SLj1$PQpZI" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PQpZH" role="3cpWs9">
            <property role="TrG5h" value="renderer" />
            <node concept="3uibUv" id="4SLj1$PQpZJ" role="1tU5fm">
              <ref role="3uigEE" to="c8ee:~DefaultTableCellRenderer" resolve="DefaultTableCellRenderer" />
            </node>
            <node concept="2ShNRf" id="4SLj1$PQq0c" role="33vP2m">
              <node concept="1pGfFk" id="4SLj1$PQq0k" role="2ShVmc">
                <ref role="37wK5l" to="c8ee:~DefaultTableCellRenderer.&lt;init&gt;()" resolve="DefaultTableCellRenderer" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PQpZL" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PQq0V" role="3clFbG">
            <node concept="37vLTw" id="4SLj1$PQq0n" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PQpZH" resolve="renderer" />
            </node>
            <node concept="liA8E" id="4SLj1$PQq0W" role="2OqNvi">
              <ref role="37wK5l" to="dxuu:~JLabel.setHorizontalAlignment(int)" resolve="setHorizontalAlignment" />
              <node concept="10M0yZ" id="4SLj1$PQq1s" role="37wK5m">
                <ref role="1PxDUh" to="dxuu:~SwingConstants" resolve="SwingConstants" />
                <ref role="3cqZAo" to="dxuu:~SwingConstants.RIGHT" resolve="RIGHT" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbF" id="4SLj1$PQpZO" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PQq2m" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PQq1R" role="2Oq$k0">
              <node concept="2OqwBi" id="4SLj1$PQq1o" role="2Oq$k0">
                <node concept="37vLTw" id="4SLj1$PQq0G" role="2Oq$k0">
                  <ref role="3cqZAo" node="4SLj1$PQpZC" resolve="table" />
                </node>
                <node concept="liA8E" id="4SLj1$PQq1p" role="2OqNvi">
                  <ref role="37wK5l" to="dxuu:~JTable.getColumnModel()" resolve="getColumnModel" />
                </node>
              </node>
              <node concept="liA8E" id="4SLj1$PQq1S" role="2OqNvi">
                <ref role="37wK5l" to="c8ee:~TableColumnModel.getColumn(int)" resolve="getColumn" />
                <node concept="37vLTw" id="4SLj1$PQq1T" role="37wK5m">
                  <ref role="3cqZAo" node="4SLj1$PQpZE" resolve="column" />
                </node>
              </node>
            </node>
            <node concept="liA8E" id="4SLj1$PQq2n" role="2OqNvi">
              <ref role="37wK5l" to="c8ee:~TableColumn.setCellRenderer(javax.swing.table.TableCellRenderer)" resolve="setCellRenderer" />
              <node concept="37vLTw" id="4SLj1$PQq2o" role="37wK5m">
                <ref role="3cqZAo" node="4SLj1$PQpZH" resolve="renderer" />
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PQpZU" role="1B3o_S" />
      <node concept="3cqZAl" id="4SLj1$PQpZV" role="3clF45" />
    </node>
    <node concept="3clFb_" id="4SLj1$PRcJH" role="jymVt">
      <property role="TrG5h" value="decisionLabel" />
      <node concept="37vLTG" id="4SLj1$PRcJI" role="3clF46">
        <property role="TrG5h" value="state" />
        <node concept="3uibUv" id="4SLj1$PRcJJ" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$PRcJK" role="3clF47">
        <node concept="3clFbJ" id="4SLj1$PRcJL" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PRcMQ" role="3clFbw">
            <node concept="Xl_RD" id="4SLj1$PRcJN" role="2Oq$k0">
              <property role="Xl_RC" value="PROVEN" />
            </node>
            <node concept="liA8E" id="4SLj1$PRcMR" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
              <node concept="2YIFZM" id="4SLj1$PRcNe" role="37wK5m">
                <ref role="1Pybhc" to="wyt6:~String" resolve="String" />
                <ref role="37wK5l" to="wyt6:~String.valueOf(java.lang.Object)" resolve="valueOf" />
                <node concept="37vLTw" id="4SLj1$PRcNf" role="37wK5m">
                  <ref role="3cqZAo" node="4SLj1$PRcJI" resolve="state" />
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$PRcJS" role="3clFbx">
            <node concept="3cpWs6" id="4SLj1$PRcJQ" role="3cqZAp">
              <node concept="Xl_RD" id="4SLj1$PRcJR" role="3cqZAk">
                <property role="Xl_RC" value="Sí" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="4SLj1$PRcJT" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PRcN8" role="3clFbw">
            <node concept="Xl_RD" id="4SLj1$PRcJV" role="2Oq$k0">
              <property role="Xl_RC" value="REFUTED" />
            </node>
            <node concept="liA8E" id="4SLj1$PRcN9" role="2OqNvi">
              <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
              <node concept="2YIFZM" id="4SLj1$PRcNi" role="37wK5m">
                <ref role="1Pybhc" to="wyt6:~String" resolve="String" />
                <ref role="37wK5l" to="wyt6:~String.valueOf(java.lang.Object)" resolve="valueOf" />
                <node concept="37vLTw" id="4SLj1$PRcNj" role="37wK5m">
                  <ref role="3cqZAo" node="4SLj1$PRcJI" resolve="state" />
                </node>
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$PRcK0" role="3clFbx">
            <node concept="3cpWs6" id="4SLj1$PRcJY" role="3cqZAp">
              <node concept="Xl_RD" id="4SLj1$PRcJZ" role="3cqZAk">
                <property role="Xl_RC" value="No" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$PRcK1" role="3cqZAp">
          <node concept="Xl_RD" id="4SLj1$PRcK2" role="3cqZAk">
            <property role="Xl_RC" value="Indeterminada" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PRcK3" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$PRcK4" role="3clF45">
        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$PRYUL" role="jymVt">
      <property role="TrG5h" value="zoneName" />
      <node concept="37vLTG" id="4SLj1$PRYUM" role="3clF46">
        <property role="TrG5h" value="snapshot" />
        <node concept="3uibUv" id="4SLj1$PRYUN" role="1tU5fm">
          <ref role="3uigEE" to="qdam:GujVCSpVbR" resolve="SortingSystemSnapshot" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$PRYUO" role="3clF46">
        <property role="TrG5h" value="id" />
        <node concept="3uibUv" id="4SLj1$PRYUP" role="1tU5fm">
          <ref role="3uigEE" to="wyt6:~String" resolve="String" />
        </node>
      </node>
      <node concept="3clFbS" id="4SLj1$PRYUQ" role="3clF47">
        <node concept="1DcWWT" id="4SLj1$PRYUR" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PRYVH" role="1DdaDG">
            <node concept="37vLTw" id="4SLj1$PRYVi" role="2Oq$k0">
              <ref role="3cqZAo" node="4SLj1$PRYUM" resolve="snapshot" />
            </node>
            <node concept="liA8E" id="4SLj1$PRYVI" role="2OqNvi">
              <ref role="37wK5l" to="qdam:GujVCSpVqK" resolve="zones" />
            </node>
          </node>
          <node concept="3cpWsn" id="4SLj1$PRYV0" role="1Duv9x">
            <property role="TrG5h" value="zone" />
            <node concept="3uibUv" id="4SLj1$PRYV2" role="1tU5fm">
              <ref role="3uigEE" to="qdam:GujVCSpn4d" resolve="ZoneSpec" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$PRYUZ" role="2LFqv$">
            <node concept="3clFbJ" id="4SLj1$PRYUS" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$PRYWz" role="3clFbw">
                <node concept="2OqwBi" id="4SLj1$PRYW0" role="2Oq$k0">
                  <node concept="37vLTw" id="4SLj1$PRYVu" role="2Oq$k0">
                    <ref role="3cqZAo" node="4SLj1$PRYV0" resolve="zone" />
                  </node>
                  <node concept="liA8E" id="4SLj1$PRYW1" role="2OqNvi">
                    <ref role="37wK5l" to="qdam:GujVCSpn56" resolve="id" />
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$PRYW$" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                  <node concept="37vLTw" id="4SLj1$PRYW_" role="37wK5m">
                    <ref role="3cqZAo" node="4SLj1$PRYUO" resolve="id" />
                  </node>
                </node>
              </node>
              <node concept="3clFbS" id="4SLj1$PRYUY" role="3clFbx">
                <node concept="3cpWs6" id="4SLj1$PRYUW" role="3cqZAp">
                  <node concept="2OqwBi" id="4SLj1$PRYWb" role="3cqZAk">
                    <node concept="37vLTw" id="4SLj1$PRYVy" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$PRYV0" resolve="zone" />
                    </node>
                    <node concept="liA8E" id="4SLj1$PRYWc" role="2OqNvi">
                      <ref role="37wK5l" to="qdam:GujVCSpn5c" resolve="name" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="4SLj1$PRYV4" role="3cqZAp">
          <node concept="Xl_RD" id="4SLj1$PRYV5" role="3cqZAk">
            <property role="Xl_RC" value="Zona no disponible" />
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PRYV6" role="1B3o_S" />
      <node concept="3uibUv" id="4SLj1$PRYV7" role="3clF45">
        <ref role="3uigEE" to="wyt6:~String" resolve="String" />
      </node>
    </node>
    <node concept="3clFb_" id="4SLj1$PSMc9" role="jymVt">
      <property role="TrG5h" value="configureMatrix" />
      <node concept="37vLTG" id="4SLj1$PSMca" role="3clF46">
        <property role="TrG5h" value="table" />
        <node concept="3uibUv" id="4SLj1$PSMcb" role="1tU5fm">
          <ref role="3uigEE" to="dxuu:~JTable" resolve="JTable" />
        </node>
      </node>
      <node concept="37vLTG" id="4SLj1$PSMcc" role="3clF46">
        <property role="TrG5h" value="conflicts" />
        <property role="3TUv4t" value="true" />
        <node concept="10P_77" id="4SLj1$PSMcd" role="1tU5fm" />
      </node>
      <node concept="3clFbS" id="4SLj1$PSMce" role="3clF47">
        <node concept="3clFbF" id="4SLj1$PSMcf" role="3cqZAp">
          <node concept="2OqwBi" id="4SLj1$PSNdn" role="3clFbG">
            <node concept="2OqwBi" id="4SLj1$PSMpc" role="2Oq$k0">
              <node concept="37vLTw" id="4SLj1$PSMlv" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PSMca" resolve="table" />
              </node>
              <node concept="liA8E" id="4SLj1$PSMpd" role="2OqNvi">
                <ref role="37wK5l" to="dxuu:~JTable.getTableHeader()" resolve="getTableHeader" />
              </node>
            </node>
            <node concept="liA8E" id="4SLj1$PSNdo" role="2OqNvi">
              <ref role="37wK5l" to="c8ee:~JTableHeader.setReorderingAllowed(boolean)" resolve="setReorderingAllowed" />
              <node concept="3clFbT" id="4SLj1$PSNdp" role="37wK5m" />
            </node>
          </node>
        </node>
        <node concept="1Dw8fO" id="4SLj1$PSMcj" role="3cqZAp">
          <node concept="3cpWsn" id="4SLj1$PSMck" role="1Duv9x">
            <property role="TrG5h" value="i" />
            <node concept="10Oyi0" id="4SLj1$PSMcm" role="1tU5fm" />
            <node concept="3cmrfG" id="4SLj1$PSMcn" role="33vP2m">
              <property role="3cmrfH" value="0" />
            </node>
          </node>
          <node concept="3eOVzh" id="4SLj1$PSMco" role="1Dwp0S">
            <node concept="37vLTw" id="4SLj1$PSMcp" role="3uHU7B">
              <ref role="3cqZAo" node="4SLj1$PSMck" resolve="i" />
            </node>
            <node concept="2OqwBi" id="4SLj1$PSMpo" role="3uHU7w">
              <node concept="37vLTw" id="4SLj1$PSMlz" role="2Oq$k0">
                <ref role="3cqZAo" node="4SLj1$PSMca" resolve="table" />
              </node>
              <node concept="liA8E" id="4SLj1$PSMpp" role="2OqNvi">
                <ref role="37wK5l" to="dxuu:~JTable.getColumnCount()" resolve="getColumnCount" />
              </node>
            </node>
          </node>
          <node concept="3uNrnE" id="4SLj1$PSMcs" role="1Dwrff">
            <node concept="37vLTw" id="4SLj1$PSMct" role="2$L3a6">
              <ref role="3cqZAo" node="4SLj1$PSMck" resolve="i" />
            </node>
          </node>
          <node concept="3clFbS" id="4SLj1$PSMcv" role="2LFqv$">
            <node concept="3clFbF" id="4SLj1$PSMcw" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$PSNnX" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$PSNdO" role="2Oq$k0">
                  <node concept="2OqwBi" id="4SLj1$PSMpO" role="2Oq$k0">
                    <node concept="37vLTw" id="4SLj1$PSMlR" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$PSMca" resolve="table" />
                    </node>
                    <node concept="liA8E" id="4SLj1$PSMpP" role="2OqNvi">
                      <ref role="37wK5l" to="dxuu:~JTable.getColumnModel()" resolve="getColumnModel" />
                    </node>
                  </node>
                  <node concept="liA8E" id="4SLj1$PSNdP" role="2OqNvi">
                    <ref role="37wK5l" to="c8ee:~TableColumnModel.getColumn(int)" resolve="getColumn" />
                    <node concept="37vLTw" id="4SLj1$PSNdQ" role="37wK5m">
                      <ref role="3cqZAo" node="4SLj1$PSMck" resolve="i" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$PSNnY" role="2OqNvi">
                  <ref role="37wK5l" to="c8ee:~TableColumn.setPreferredWidth(int)" resolve="setPreferredWidth" />
                  <node concept="3K4zz7" id="4SLj1$PSNnZ" role="37wK5m">
                    <node concept="3clFbC" id="4SLj1$PSNo0" role="3K4Cdx">
                      <node concept="37vLTw" id="4SLj1$PSNo1" role="3uHU7B">
                        <ref role="3cqZAo" node="4SLj1$PSMck" resolve="i" />
                      </node>
                      <node concept="3cmrfG" id="4SLj1$PSNo2" role="3uHU7w">
                        <property role="3cmrfH" value="0" />
                      </node>
                    </node>
                    <node concept="3cmrfG" id="4SLj1$PSNo3" role="3K4E3e">
                      <property role="3cmrfH" value="140" />
                    </node>
                    <node concept="3cmrfG" id="4SLj1$PSNo4" role="3K4GZi">
                      <property role="3cmrfH" value="96" />
                    </node>
                  </node>
                </node>
              </node>
            </node>
            <node concept="3clFbF" id="4SLj1$PSMcF" role="3cqZAp">
              <node concept="2OqwBi" id="4SLj1$PSNo$" role="3clFbG">
                <node concept="2OqwBi" id="4SLj1$PSNeh" role="2Oq$k0">
                  <node concept="2OqwBi" id="4SLj1$PSMqg" role="2Oq$k0">
                    <node concept="37vLTw" id="4SLj1$PSMmb" role="2Oq$k0">
                      <ref role="3cqZAo" node="4SLj1$PSMca" resolve="table" />
                    </node>
                    <node concept="liA8E" id="4SLj1$PSMqh" role="2OqNvi">
                      <ref role="37wK5l" to="dxuu:~JTable.getColumnModel()" resolve="getColumnModel" />
                    </node>
                  </node>
                  <node concept="liA8E" id="4SLj1$PSNei" role="2OqNvi">
                    <ref role="37wK5l" to="c8ee:~TableColumnModel.getColumn(int)" resolve="getColumn" />
                    <node concept="37vLTw" id="4SLj1$PSNej" role="37wK5m">
                      <ref role="3cqZAo" node="4SLj1$PSMck" resolve="i" />
                    </node>
                  </node>
                </node>
                <node concept="liA8E" id="4SLj1$PSNo_" role="2OqNvi">
                  <ref role="37wK5l" to="c8ee:~TableColumn.setCellRenderer(javax.swing.table.TableCellRenderer)" resolve="setCellRenderer" />
                  <node concept="2ShNRf" id="4SLj1$PSNoA" role="37wK5m">
                    <node concept="YeOm9" id="4SLj1$PSNoB" role="2ShVmc">
                      <node concept="1Y3b0j" id="4SLj1$PSNoC" role="YeSDq">
                        <ref role="1Y3XeK" to="c8ee:~DefaultTableCellRenderer" resolve="DefaultTableCellRenderer" />
                        <ref role="37wK5l" to="c8ee:~DefaultTableCellRenderer.&lt;init&gt;()" resolve="DefaultTableCellRenderer" />
                        <node concept="3clFb_" id="4SLj1$PSNoD" role="jymVt">
                          <property role="TrG5h" value="getTableCellRendererComponent" />
                          <node concept="2AHcQZ" id="4SLj1$PSNoE" role="2AJF6D">
                            <ref role="2AI5Lk" to="wyt6:~Override" resolve="Override" />
                          </node>
                          <node concept="37vLTG" id="4SLj1$PSNoF" role="3clF46">
                            <property role="TrG5h" value="t" />
                            <node concept="3uibUv" id="4SLj1$PSNoG" role="1tU5fm">
                              <ref role="3uigEE" to="dxuu:~JTable" resolve="JTable" />
                            </node>
                          </node>
                          <node concept="37vLTG" id="4SLj1$PSNoH" role="3clF46">
                            <property role="TrG5h" value="value" />
                            <node concept="3uibUv" id="4SLj1$PSNoI" role="1tU5fm">
                              <ref role="3uigEE" to="wyt6:~Object" resolve="Object" />
                            </node>
                          </node>
                          <node concept="37vLTG" id="4SLj1$PSNoJ" role="3clF46">
                            <property role="TrG5h" value="selected" />
                            <node concept="10P_77" id="4SLj1$PSNoK" role="1tU5fm" />
                          </node>
                          <node concept="37vLTG" id="4SLj1$PSNoL" role="3clF46">
                            <property role="TrG5h" value="focus" />
                            <node concept="10P_77" id="4SLj1$PSNoM" role="1tU5fm" />
                          </node>
                          <node concept="37vLTG" id="4SLj1$PSNoN" role="3clF46">
                            <property role="TrG5h" value="row" />
                            <node concept="10Oyi0" id="4SLj1$PSNoO" role="1tU5fm" />
                          </node>
                          <node concept="37vLTG" id="4SLj1$PSNoP" role="3clF46">
                            <property role="TrG5h" value="column" />
                            <node concept="10Oyi0" id="4SLj1$PSNoQ" role="1tU5fm" />
                          </node>
                          <node concept="3clFbS" id="4SLj1$PSNoR" role="3clF47">
                            <node concept="3clFbF" id="4SLj1$PSNoS" role="3cqZAp">
                              <node concept="3nyPlj" id="4SLj1$PSNoT" role="3clFbG">
                                <ref role="37wK5l" to="c8ee:~DefaultTableCellRenderer.getTableCellRendererComponent(javax.swing.JTable,java.lang.Object,boolean,boolean,int,int)" resolve="getTableCellRendererComponent" />
                                <node concept="37vLTw" id="4SLj1$PSNoU" role="37wK5m">
                                  <ref role="3cqZAo" node="4SLj1$PSNoF" resolve="t" />
                                </node>
                                <node concept="37vLTw" id="4SLj1$PSNoV" role="37wK5m">
                                  <ref role="3cqZAo" node="4SLj1$PSNoH" resolve="value" />
                                </node>
                                <node concept="37vLTw" id="4SLj1$PSNoW" role="37wK5m">
                                  <ref role="3cqZAo" node="4SLj1$PSNoJ" resolve="selected" />
                                </node>
                                <node concept="37vLTw" id="4SLj1$PSNoX" role="37wK5m">
                                  <ref role="3cqZAo" node="4SLj1$PSNoL" resolve="focus" />
                                </node>
                                <node concept="37vLTw" id="4SLj1$PSNoY" role="37wK5m">
                                  <ref role="3cqZAo" node="4SLj1$PSNoN" resolve="row" />
                                </node>
                                <node concept="37vLTw" id="4SLj1$PSNoZ" role="37wK5m">
                                  <ref role="3cqZAo" node="4SLj1$PSNoP" resolve="column" />
                                </node>
                              </node>
                            </node>
                            <node concept="3clFbF" id="4SLj1$PSNp0" role="3cqZAp">
                              <node concept="1rXfSq" id="4SLj1$PSNp1" role="3clFbG">
                                <ref role="37wK5l" to="dxuu:~JLabel.setHorizontalAlignment(int)" resolve="setHorizontalAlignment" />
                                <node concept="3K4zz7" id="4SLj1$PSNp2" role="37wK5m">
                                  <node concept="3clFbC" id="4SLj1$PSNp3" role="3K4Cdx">
                                    <node concept="37vLTw" id="4SLj1$PSNp4" role="3uHU7B">
                                      <ref role="3cqZAo" node="4SLj1$PSNoP" resolve="column" />
                                    </node>
                                    <node concept="3cmrfG" id="4SLj1$PSNp5" role="3uHU7w">
                                      <property role="3cmrfH" value="0" />
                                    </node>
                                  </node>
                                  <node concept="10M0yZ" id="4SLj1$PSNp6" role="3K4E3e">
                                    <ref role="1PxDUh" to="dxuu:~SwingConstants" resolve="SwingConstants" />
                                    <ref role="3cqZAo" to="dxuu:~SwingConstants.LEFT" resolve="LEFT" />
                                  </node>
                                  <node concept="10M0yZ" id="4SLj1$PSNp7" role="3K4GZi">
                                    <ref role="1PxDUh" to="dxuu:~SwingConstants" resolve="SwingConstants" />
                                    <ref role="3cqZAo" to="dxuu:~SwingConstants.CENTER" resolve="CENTER" />
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3clFbF" id="4SLj1$PSNp8" role="3cqZAp">
                              <node concept="1rXfSq" id="4SLj1$PSNp9" role="3clFbG">
                                <ref role="37wK5l" to="dxuu:~JComponent.setFont(java.awt.Font)" resolve="setFont" />
                                <node concept="2OqwBi" id="4SLj1$PSNpa" role="37wK5m">
                                  <node concept="37vLTw" id="4SLj1$PSNpb" role="2Oq$k0">
                                    <ref role="3cqZAo" node="4SLj1$PSNoF" resolve="t" />
                                  </node>
                                  <node concept="liA8E" id="4SLj1$PSNpc" role="2OqNvi">
                                    <ref role="37wK5l" to="z60i:~Component.getFont()" resolve="getFont" />
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3clFbJ" id="4SLj1$PSNpd" role="3cqZAp">
                              <node concept="3fqX7Q" id="4SLj1$PSNpe" role="3clFbw">
                                <node concept="37vLTw" id="4SLj1$PSNpf" role="3fr31v">
                                  <ref role="3cqZAo" node="4SLj1$PSNoJ" resolve="selected" />
                                </node>
                              </node>
                              <node concept="3clFbS" id="4SLj1$PSNpg" role="3clFbx">
                                <node concept="3clFbF" id="4SLj1$PSNph" role="3cqZAp">
                                  <node concept="1rXfSq" id="4SLj1$PSNpi" role="3clFbG">
                                    <ref role="37wK5l" to="c8ee:~DefaultTableCellRenderer.setForeground(java.awt.Color)" resolve="setForeground" />
                                    <node concept="2OqwBi" id="4SLj1$PSNpj" role="37wK5m">
                                      <node concept="37vLTw" id="4SLj1$PSNpk" role="2Oq$k0">
                                        <ref role="3cqZAo" node="4SLj1$PSNoF" resolve="t" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$PSNpl" role="2OqNvi">
                                        <ref role="37wK5l" to="z60i:~Component.getForeground()" resolve="getForeground" />
                                      </node>
                                    </node>
                                  </node>
                                </node>
                                <node concept="3clFbF" id="4SLj1$PSNpm" role="3cqZAp">
                                  <node concept="1rXfSq" id="4SLj1$PSNpn" role="3clFbG">
                                    <ref role="37wK5l" to="c8ee:~DefaultTableCellRenderer.setBackground(java.awt.Color)" resolve="setBackground" />
                                    <node concept="2OqwBi" id="4SLj1$PSNpo" role="37wK5m">
                                      <node concept="37vLTw" id="4SLj1$PSNpp" role="2Oq$k0">
                                        <ref role="3cqZAo" node="4SLj1$PSNoF" resolve="t" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$PSNpq" role="2OqNvi">
                                        <ref role="37wK5l" to="z60i:~Component.getBackground()" resolve="getBackground" />
                                      </node>
                                    </node>
                                  </node>
                                </node>
                                <node concept="3clFbJ" id="4SLj1$PSNpr" role="3cqZAp">
                                  <node concept="1Wc70l" id="4SLj1$PSNps" role="3clFbw">
                                    <node concept="2ZW3vV" id="4SLj1$PSNpt" role="3uHU7B">
                                      <node concept="37vLTw" id="4SLj1$PSNpu" role="2ZW6bz">
                                        <ref role="3cqZAo" node="4SLj1$PSNoH" resolve="value" />
                                      </node>
                                      <node concept="3uibUv" id="4SLj1$PSNpv" role="2ZW6by">
                                        <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
                                      </node>
                                    </node>
                                    <node concept="3eOSWO" id="4SLj1$PSNpw" role="3uHU7w">
                                      <node concept="2OqwBi" id="4SLj1$PSNpx" role="3uHU7B">
                                        <node concept="1eOMI4" id="4SLj1$PSNpy" role="2Oq$k0">
                                          <node concept="10QFUN" id="4SLj1$PSNpz" role="1eOMHV">
                                            <node concept="37vLTw" id="4SLj1$PSNp$" role="10QFUP">
                                              <ref role="3cqZAo" node="4SLj1$PSNoH" resolve="value" />
                                            </node>
                                            <node concept="3uibUv" id="4SLj1$PSNp_" role="10QFUM">
                                              <ref role="3uigEE" to="xlxw:~BigInteger" resolve="BigInteger" />
                                            </node>
                                          </node>
                                        </node>
                                        <node concept="liA8E" id="4SLj1$PSNpA" role="2OqNvi">
                                          <ref role="37wK5l" to="xlxw:~BigInteger.signum()" resolve="signum" />
                                        </node>
                                      </node>
                                      <node concept="3cmrfG" id="4SLj1$PSNpB" role="3uHU7w">
                                        <property role="3cmrfH" value="0" />
                                      </node>
                                    </node>
                                  </node>
                                  <node concept="3clFbJ" id="4SLj1$PSNpC" role="9aQIa">
                                    <node concept="2OqwBi" id="4SLj1$PSNpD" role="3clFbw">
                                      <node concept="Xl_RD" id="4SLj1$PSNpE" role="2Oq$k0">
                                        <property role="Xl_RC" value="—" />
                                      </node>
                                      <node concept="liA8E" id="4SLj1$PSNpF" role="2OqNvi">
                                        <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                                        <node concept="37vLTw" id="4SLj1$PSNpG" role="37wK5m">
                                          <ref role="3cqZAo" node="4SLj1$PSNoH" resolve="value" />
                                        </node>
                                      </node>
                                    </node>
                                    <node concept="3clFbS" id="4SLj1$PSNpH" role="3clFbx">
                                      <node concept="3clFbF" id="4SLj1$PSNpI" role="3cqZAp">
                                        <node concept="1rXfSq" id="4SLj1$PSNpJ" role="3clFbG">
                                          <ref role="37wK5l" to="c8ee:~DefaultTableCellRenderer.setBackground(java.awt.Color)" resolve="setBackground" />
                                          <node concept="2OqwBi" id="4SLj1$PSNpK" role="37wK5m">
                                            <node concept="2OqwBi" id="4SLj1$PSNpL" role="2Oq$k0">
                                              <node concept="37vLTw" id="4SLj1$PSNpM" role="2Oq$k0">
                                                <ref role="3cqZAo" node="4SLj1$PSNoF" resolve="t" />
                                              </node>
                                              <node concept="liA8E" id="4SLj1$PSNpN" role="2OqNvi">
                                                <ref role="37wK5l" to="dxuu:~JTable.getTableHeader()" resolve="getTableHeader" />
                                              </node>
                                            </node>
                                            <node concept="liA8E" id="4SLj1$PSNpO" role="2OqNvi">
                                              <ref role="37wK5l" to="z60i:~Component.getBackground()" resolve="getBackground" />
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                  <node concept="3clFbS" id="4SLj1$PSNpP" role="3clFbx">
                                    <node concept="3cpWs8" id="4SLj1$PSNpQ" role="3cqZAp">
                                      <node concept="3cpWsn" id="4SLj1$PSNpR" role="3cpWs9">
                                        <property role="TrG5h" value="accent" />
                                        <node concept="3uibUv" id="4SLj1$PSNpS" role="1tU5fm">
                                          <ref role="3uigEE" to="z60i:~Color" resolve="Color" />
                                        </node>
                                        <node concept="3K4zz7" id="4SLj1$PSNpT" role="33vP2m">
                                          <node concept="37vLTw" id="4SLj1$PSNpU" role="3K4Cdx">
                                            <ref role="3cqZAo" node="4SLj1$PSMcc" resolve="conflicts" />
                                          </node>
                                          <node concept="1rXfSq" id="4SLj1$PSNpV" role="3K4E3e">
                                            <ref role="37wK5l" node="2sHQDGLFgSt" resolve="statusColor" />
                                            <node concept="Xl_RD" id="4SLj1$PSNpW" role="37wK5m">
                                              <property role="Xl_RC" value="REFUTED" />
                                            </node>
                                          </node>
                                          <node concept="2YIFZM" id="4SLj1$PSNpX" role="3K4GZi">
                                            <ref role="1Pybhc" to="dxuu:~UIManager" resolve="UIManager" />
                                            <ref role="37wK5l" to="dxuu:~UIManager.getColor(java.lang.Object)" resolve="getColor" />
                                            <node concept="Xl_RD" id="4SLj1$PSNpY" role="37wK5m">
                                              <property role="Xl_RC" value="Table.selectionBackground" />
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                    <node concept="3clFbJ" id="4SLj1$PSNpZ" role="3cqZAp">
                                      <node concept="3clFbC" id="4SLj1$PSNq0" role="3clFbw">
                                        <node concept="37vLTw" id="4SLj1$PSNq1" role="3uHU7B">
                                          <ref role="3cqZAo" node="4SLj1$PSNpR" resolve="accent" />
                                        </node>
                                        <node concept="10Nm6u" id="4SLj1$PSNq2" role="3uHU7w" />
                                      </node>
                                      <node concept="3clFbS" id="4SLj1$PSNq3" role="3clFbx">
                                        <node concept="3clFbF" id="4SLj1$PSNq4" role="3cqZAp">
                                          <node concept="37vLTI" id="4SLj1$PSNq5" role="3clFbG">
                                            <node concept="37vLTw" id="4SLj1$PSNq6" role="37vLTJ">
                                              <ref role="3cqZAo" node="4SLj1$PSNpR" resolve="accent" />
                                            </node>
                                            <node concept="1rXfSq" id="4SLj1$PSNq7" role="37vLTx">
                                              <ref role="37wK5l" node="2sHQDGLFgSt" resolve="statusColor" />
                                              <node concept="Xl_RD" id="4SLj1$PSNq8" role="37wK5m">
                                                <property role="Xl_RC" value="PROVEN" />
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                    <node concept="3cpWs8" id="4SLj1$PSNq9" role="3cqZAp">
                                      <node concept="3cpWsn" id="4SLj1$PSNqa" role="3cpWs9">
                                        <property role="TrG5h" value="bg" />
                                        <node concept="3uibUv" id="4SLj1$PSNqb" role="1tU5fm">
                                          <ref role="3uigEE" to="z60i:~Color" resolve="Color" />
                                        </node>
                                        <node concept="2OqwBi" id="4SLj1$PSNqc" role="33vP2m">
                                          <node concept="37vLTw" id="4SLj1$PSNqd" role="2Oq$k0">
                                            <ref role="3cqZAo" node="4SLj1$PSNoF" resolve="t" />
                                          </node>
                                          <node concept="liA8E" id="4SLj1$PSNqe" role="2OqNvi">
                                            <ref role="37wK5l" to="z60i:~Component.getBackground()" resolve="getBackground" />
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                    <node concept="3clFbF" id="4SLj1$PSNqf" role="3cqZAp">
                                      <node concept="1rXfSq" id="4SLj1$PSNqg" role="3clFbG">
                                        <ref role="37wK5l" to="c8ee:~DefaultTableCellRenderer.setBackground(java.awt.Color)" resolve="setBackground" />
                                        <node concept="2ShNRf" id="4SLj1$PSNqh" role="37wK5m">
                                          <node concept="1pGfFk" id="4SLj1$PSNqi" role="2ShVmc">
                                            <ref role="37wK5l" to="z60i:~Color.&lt;init&gt;(int,int,int)" resolve="Color" />
                                            <node concept="FJ1c_" id="4SLj1$PSNqj" role="37wK5m">
                                              <node concept="1eOMI4" id="4SLj1$PSNqk" role="3uHU7B">
                                                <node concept="3cpWs3" id="4SLj1$PSNql" role="1eOMHV">
                                                  <node concept="17qRlL" id="4SLj1$PSNqm" role="3uHU7B">
                                                    <node concept="2OqwBi" id="4SLj1$PSNqn" role="3uHU7B">
                                                      <node concept="37vLTw" id="4SLj1$PSNqo" role="2Oq$k0">
                                                        <ref role="3cqZAo" node="4SLj1$PSNqa" resolve="bg" />
                                                      </node>
                                                      <node concept="liA8E" id="4SLj1$PSNqp" role="2OqNvi">
                                                        <ref role="37wK5l" to="z60i:~Color.getRed()" resolve="getRed" />
                                                      </node>
                                                    </node>
                                                    <node concept="3cmrfG" id="4SLj1$PSNqq" role="3uHU7w">
                                                      <property role="3cmrfH" value="3" />
                                                    </node>
                                                  </node>
                                                  <node concept="2OqwBi" id="4SLj1$PSNqr" role="3uHU7w">
                                                    <node concept="37vLTw" id="4SLj1$PSNqs" role="2Oq$k0">
                                                      <ref role="3cqZAo" node="4SLj1$PSNpR" resolve="accent" />
                                                    </node>
                                                    <node concept="liA8E" id="4SLj1$PSNqt" role="2OqNvi">
                                                      <ref role="37wK5l" to="z60i:~Color.getRed()" resolve="getRed" />
                                                    </node>
                                                  </node>
                                                </node>
                                              </node>
                                              <node concept="3cmrfG" id="4SLj1$PSNqu" role="3uHU7w">
                                                <property role="3cmrfH" value="4" />
                                              </node>
                                            </node>
                                            <node concept="FJ1c_" id="4SLj1$PSNqv" role="37wK5m">
                                              <node concept="1eOMI4" id="4SLj1$PSNqw" role="3uHU7B">
                                                <node concept="3cpWs3" id="4SLj1$PSNqx" role="1eOMHV">
                                                  <node concept="17qRlL" id="4SLj1$PSNqy" role="3uHU7B">
                                                    <node concept="2OqwBi" id="4SLj1$PSNqz" role="3uHU7B">
                                                      <node concept="37vLTw" id="4SLj1$PSNq$" role="2Oq$k0">
                                                        <ref role="3cqZAo" node="4SLj1$PSNqa" resolve="bg" />
                                                      </node>
                                                      <node concept="liA8E" id="4SLj1$PSNq_" role="2OqNvi">
                                                        <ref role="37wK5l" to="z60i:~Color.getGreen()" resolve="getGreen" />
                                                      </node>
                                                    </node>
                                                    <node concept="3cmrfG" id="4SLj1$PSNqA" role="3uHU7w">
                                                      <property role="3cmrfH" value="3" />
                                                    </node>
                                                  </node>
                                                  <node concept="2OqwBi" id="4SLj1$PSNqB" role="3uHU7w">
                                                    <node concept="37vLTw" id="4SLj1$PSNqC" role="2Oq$k0">
                                                      <ref role="3cqZAo" node="4SLj1$PSNpR" resolve="accent" />
                                                    </node>
                                                    <node concept="liA8E" id="4SLj1$PSNqD" role="2OqNvi">
                                                      <ref role="37wK5l" to="z60i:~Color.getGreen()" resolve="getGreen" />
                                                    </node>
                                                  </node>
                                                </node>
                                              </node>
                                              <node concept="3cmrfG" id="4SLj1$PSNqE" role="3uHU7w">
                                                <property role="3cmrfH" value="4" />
                                              </node>
                                            </node>
                                            <node concept="FJ1c_" id="4SLj1$PSNqF" role="37wK5m">
                                              <node concept="1eOMI4" id="4SLj1$PSNqG" role="3uHU7B">
                                                <node concept="3cpWs3" id="4SLj1$PSNqH" role="1eOMHV">
                                                  <node concept="17qRlL" id="4SLj1$PSNqI" role="3uHU7B">
                                                    <node concept="2OqwBi" id="4SLj1$PSNqJ" role="3uHU7B">
                                                      <node concept="37vLTw" id="4SLj1$PSNqK" role="2Oq$k0">
                                                        <ref role="3cqZAo" node="4SLj1$PSNqa" resolve="bg" />
                                                      </node>
                                                      <node concept="liA8E" id="4SLj1$PSNqL" role="2OqNvi">
                                                        <ref role="37wK5l" to="z60i:~Color.getBlue()" resolve="getBlue" />
                                                      </node>
                                                    </node>
                                                    <node concept="3cmrfG" id="4SLj1$PSNqM" role="3uHU7w">
                                                      <property role="3cmrfH" value="3" />
                                                    </node>
                                                  </node>
                                                  <node concept="2OqwBi" id="4SLj1$PSNqN" role="3uHU7w">
                                                    <node concept="37vLTw" id="4SLj1$PSNqO" role="2Oq$k0">
                                                      <ref role="3cqZAo" node="4SLj1$PSNpR" resolve="accent" />
                                                    </node>
                                                    <node concept="liA8E" id="4SLj1$PSNqP" role="2OqNvi">
                                                      <ref role="37wK5l" to="z60i:~Color.getBlue()" resolve="getBlue" />
                                                    </node>
                                                  </node>
                                                </node>
                                              </node>
                                              <node concept="3cmrfG" id="4SLj1$PSNqQ" role="3uHU7w">
                                                <property role="3cmrfH" value="4" />
                                              </node>
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                    <node concept="3clFbF" id="4SLj1$PSNqR" role="3cqZAp">
                                      <node concept="1rXfSq" id="4SLj1$PSNqS" role="3clFbG">
                                        <ref role="37wK5l" to="dxuu:~JComponent.setFont(java.awt.Font)" resolve="setFont" />
                                        <node concept="2OqwBi" id="4SLj1$PSNqT" role="37wK5m">
                                          <node concept="2OqwBi" id="4SLj1$PSNqU" role="2Oq$k0">
                                            <node concept="37vLTw" id="4SLj1$PSNqV" role="2Oq$k0">
                                              <ref role="3cqZAo" node="4SLj1$PSNoF" resolve="t" />
                                            </node>
                                            <node concept="liA8E" id="4SLj1$PSNqW" role="2OqNvi">
                                              <ref role="37wK5l" to="z60i:~Component.getFont()" resolve="getFont" />
                                            </node>
                                          </node>
                                          <node concept="liA8E" id="4SLj1$PSNqX" role="2OqNvi">
                                            <ref role="37wK5l" to="z60i:~Font.deriveFont(int)" resolve="deriveFont" />
                                            <node concept="10M0yZ" id="4SLj1$PSNqY" role="37wK5m">
                                              <ref role="1PxDUh" to="z60i:~Font" resolve="Font" />
                                              <ref role="3cqZAo" to="z60i:~Font.BOLD" resolve="BOLD" />
                                            </node>
                                          </node>
                                        </node>
                                      </node>
                                    </node>
                                  </node>
                                </node>
                              </node>
                            </node>
                            <node concept="3cpWs6" id="4SLj1$PSNqZ" role="3cqZAp">
                              <node concept="Xjq3P" id="4SLj1$PSNr0" role="3cqZAk" />
                            </node>
                          </node>
                          <node concept="3Tm1VV" id="4SLj1$PSNr1" role="1B3o_S" />
                          <node concept="3uibUv" id="4SLj1$PSNr2" role="3clF45">
                            <ref role="3uigEE" to="z60i:~Component" resolve="Component" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm6S6" id="4SLj1$PSMeN" role="1B3o_S" />
      <node concept="3cqZAl" id="4SLj1$PSMeO" role="3clF45" />
    </node>
  </node>
</model>


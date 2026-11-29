<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:3b1eac7d-db85-4734-b383-757df1f48ec1(sortingdsl.typesystem)">
  <persistence version="9" />
  <languages>
    <use id="7a5dda62-9140-4668-ab76-d5ed1746f2b2" name="jetbrains.mps.lang.typesystem" version="5" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <use id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel" version="19" />
    <devkit ref="00000000-0000-4000-0000-1de82b3a4936(jetbrains.mps.devkit.aspect.typesystem)" />
  </languages>
  <imports>
    <import index="s7x" ref="r:4e977bc6-b449-41a3-9d94-2b3a50da8882(sortingdsl.structure)" />
    <import index="mhbf" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.model(MPS.OpenAPI/)" />
    <import index="c17a" ref="8865b7a8-5271-43d3-884c-6fd1d9cfdd34/java:org.jetbrains.mps.openapi.language(MPS.OpenAPI/)" />
    <import index="wyt6" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1080223426719" name="jetbrains.mps.baseLanguage.structure.OrExpression" flags="nn" index="22lmx$" />
      <concept id="1082485599095" name="jetbrains.mps.baseLanguage.structure.BlockStatement" flags="nn" index="9aQIb">
        <child id="1082485599096" name="statements" index="9aQI4" />
      </concept>
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="1154032098014" name="jetbrains.mps.baseLanguage.structure.AbstractLoopStatement" flags="nn" index="2LF5Ji">
        <child id="1154032183016" name="body" index="2LFqv$" />
      </concept>
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1081236700938" name="jetbrains.mps.baseLanguage.structure.StaticMethodDeclaration" flags="ig" index="2YIFZL" />
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1070534058343" name="jetbrains.mps.baseLanguage.structure.NullLiteral" flags="nn" index="10Nm6u" />
      <concept id="1070534644030" name="jetbrains.mps.baseLanguage.structure.BooleanType" flags="in" index="10P_77" />
      <concept id="1068390468198" name="jetbrains.mps.baseLanguage.structure.ClassConcept" flags="ig" index="312cEu" />
      <concept id="1068431474542" name="jetbrains.mps.baseLanguage.structure.VariableDeclaration" flags="ng" index="33uBYm">
        <child id="1068431790190" name="initializer" index="33vP2m" />
      </concept>
      <concept id="1068498886296" name="jetbrains.mps.baseLanguage.structure.VariableReference" flags="nn" index="37vLTw">
        <reference id="1068581517664" name="variableDeclaration" index="3cqZAo" />
      </concept>
      <concept id="1068498886292" name="jetbrains.mps.baseLanguage.structure.ParameterDeclaration" flags="ir" index="37vLTG" />
      <concept id="4972933694980447171" name="jetbrains.mps.baseLanguage.structure.BaseVariableDeclaration" flags="ng" index="19Szcq">
        <child id="5680397130376446158" name="type" index="1tU5fm" />
      </concept>
      <concept id="1068580123132" name="jetbrains.mps.baseLanguage.structure.BaseMethodDeclaration" flags="ng" index="3clF44">
        <child id="1068580123133" name="returnType" index="3clF45" />
        <child id="1068580123134" name="parameter" index="3clF46" />
        <child id="1068580123135" name="body" index="3clF47" />
      </concept>
      <concept id="1068580123152" name="jetbrains.mps.baseLanguage.structure.EqualsExpression" flags="nn" index="3clFbC" />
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
      <concept id="1068581242878" name="jetbrains.mps.baseLanguage.structure.ReturnStatement" flags="nn" index="3cpWs6">
        <child id="1068581517676" name="expression" index="3cqZAk" />
      </concept>
      <concept id="1068581242864" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclarationStatement" flags="nn" index="3cpWs8">
        <child id="1068581242865" name="localVariableDeclaration" index="3cpWs9" />
      </concept>
      <concept id="1068581242863" name="jetbrains.mps.baseLanguage.structure.LocalVariableDeclaration" flags="nr" index="3cpWsn" />
      <concept id="1081506762703" name="jetbrains.mps.baseLanguage.structure.GreaterThanExpression" flags="nn" index="3eOSWO" />
      <concept id="1081516740877" name="jetbrains.mps.baseLanguage.structure.NotExpression" flags="nn" index="3fqX7Q">
        <child id="1081516765348" name="expression" index="3fr31v" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1107461130800" name="jetbrains.mps.baseLanguage.structure.Classifier" flags="ng" index="3pOWGL">
        <child id="5375687026011219971" name="member" index="jymVt" unordered="true" />
      </concept>
      <concept id="1107535904670" name="jetbrains.mps.baseLanguage.structure.ClassifierType" flags="in" index="3uibUv">
        <reference id="1107535924139" name="classifier" index="3uigEE" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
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
      <concept id="1146644602865" name="jetbrains.mps.baseLanguage.structure.PublicVisibility" flags="nn" index="3Tm1VV" />
      <concept id="1080120340718" name="jetbrains.mps.baseLanguage.structure.AndExpression" flags="nn" index="1Wc70l" />
    </language>
    <language id="7a5dda62-9140-4668-ab76-d5ed1746f2b2" name="jetbrains.mps.lang.typesystem">
      <concept id="1175517767210" name="jetbrains.mps.lang.typesystem.structure.ReportErrorStatement" flags="nn" index="2MkqsV">
        <child id="1175517851849" name="errorString" index="2MkJ7o" />
      </concept>
      <concept id="1195213580585" name="jetbrains.mps.lang.typesystem.structure.AbstractCheckingRule" flags="ig" index="18hYwZ">
        <child id="1195213635060" name="body" index="18ibNy" />
      </concept>
      <concept id="1195214364922" name="jetbrains.mps.lang.typesystem.structure.NonTypesystemRule" flags="ig" index="18kY7G" />
      <concept id="3937244445246642777" name="jetbrains.mps.lang.typesystem.structure.AbstractReportStatement" flags="ng" index="1urrMJ">
        <child id="3937244445246642781" name="nodeToReport" index="1urrMF" />
      </concept>
      <concept id="1174642788531" name="jetbrains.mps.lang.typesystem.structure.ConceptReference" flags="ig" index="1YaCAy">
        <reference id="1174642800329" name="concept" index="1YaFvo" />
      </concept>
      <concept id="1174648085619" name="jetbrains.mps.lang.typesystem.structure.AbstractRule" flags="ng" index="1YuPPy">
        <child id="1174648101952" name="applicableNode" index="1YuTPh" />
      </concept>
      <concept id="1174650418652" name="jetbrains.mps.lang.typesystem.structure.ApplicableNodeReference" flags="nn" index="1YBJjd">
        <reference id="1174650432090" name="applicableNode" index="1YBMHb" />
      </concept>
    </language>
    <language id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel">
      <concept id="4705942098322609812" name="jetbrains.mps.lang.smodel.structure.EnumMember_IsOperation" flags="ng" index="21noJN">
        <child id="4705942098322609813" name="member" index="21noJM" />
      </concept>
      <concept id="4705942098322467729" name="jetbrains.mps.lang.smodel.structure.EnumMemberReference" flags="ng" index="21nZrQ">
        <reference id="4705942098322467736" name="decl" index="21nZrZ" />
      </concept>
      <concept id="1204851882688" name="jetbrains.mps.lang.smodel.structure.LinkRefQualifier" flags="ng" index="26LbJo">
        <reference id="1204851882689" name="link" index="26LbJp" />
      </concept>
      <concept id="3609773094169249792" name="jetbrains.mps.lang.smodel.structure.Node_GetReferenceOperation" flags="nn" index="37Cfm0">
        <child id="3609773094169252180" name="linkQualifier" index="37CeNk" />
      </concept>
      <concept id="5168775467716640652" name="jetbrains.mps.lang.smodel.structure.OperationParm_LinkQualifier" flags="ng" index="1aIX9F">
        <child id="5168775467716640653" name="linkQualifier" index="1aIX9E" />
      </concept>
      <concept id="1138056022639" name="jetbrains.mps.lang.smodel.structure.SPropertyAccess" flags="nn" index="3TrcHB">
        <reference id="1138056395725" name="property" index="3TsBF5" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="18kY7G" id="6AhciV5SHk1">
    <property role="TrG5h" value="CheckIntegerRange" />
    <node concept="1YaCAy" id="6AhciV5SHk2" role="1YuTPh">
      <property role="TrG5h" value="attribute" />
      <ref role="1YaFvo" to="s7x:4ReOe_jBXSM" resolve="IntegerAttribute" />
    </node>
    <node concept="3clFbS" id="6AhciV5SHk5" role="18ibNy">
      <node concept="3clFbJ" id="6AhciV5SHk6" role="3cqZAp">
        <node concept="3eOSWO" id="6AhciV5SHk7" role="3clFbw">
          <node concept="2OqwBi" id="6AhciV5SHk8" role="3uHU7B">
            <node concept="1YBJjd" id="6AhciV5SHk9" role="2Oq$k0">
              <ref role="1YBMHb" node="6AhciV5SHk2" resolve="attribute" />
            </node>
            <node concept="3TrcHB" id="6AhciV5SHka" role="2OqNvi">
              <ref role="3TsBF5" to="s7x:4ReOe_jBXSP" resolve="min" />
            </node>
          </node>
          <node concept="2OqwBi" id="6AhciV5SHkb" role="3uHU7w">
            <node concept="1YBJjd" id="6AhciV5SHkc" role="2Oq$k0">
              <ref role="1YBMHb" node="6AhciV5SHk2" resolve="attribute" />
            </node>
            <node concept="3TrcHB" id="6AhciV5SHkd" role="2OqNvi">
              <ref role="3TsBF5" to="s7x:4ReOe_jBXSQ" resolve="max" />
            </node>
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5SHke" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5SHkf" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5SHkg" role="2MkJ7o">
              <property role="Xl_RC" value="Integer minimum must not exceed maximum" />
            </node>
            <node concept="1YBJjd" id="6AhciV5SHkh" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5SHk2" resolve="attribute" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="312cEu" id="6AhciV5U00m">
    <property role="TrG5h" value="NameChecks" />
    <node concept="3Tm1VV" id="6AhciV5U00n" role="1B3o_S" />
    <node concept="2YIFZL" id="6AhciV5U00o" role="jymVt">
      <property role="TrG5h" value="missing" />
      <node concept="37vLTG" id="6AhciV5U00p" role="3clF46">
        <property role="TrG5h" value="node" />
        <node concept="3uibUv" id="6AhciV5U00q" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="6AhciV5U00r" role="3clF47">
        <node concept="3cpWs8" id="6AhciV5U00t" role="3cqZAp">
          <node concept="3cpWsn" id="6AhciV5U00s" role="3cpWs9">
            <property role="TrG5h" value="name" />
            <node concept="3uibUv" id="6AhciV5U00u" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="2OqwBi" id="6AhciV5U03P" role="33vP2m">
              <node concept="37vLTw" id="6AhciV5U02u" role="2Oq$k0">
                <ref role="3cqZAo" node="6AhciV5U00p" resolve="node" />
              </node>
              <node concept="liA8E" id="6AhciV5U03Q" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getName()" resolve="getName" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="6AhciV5U00w" role="3cqZAp">
          <node concept="22lmx$" id="6AhciV5U00x" role="3cqZAk">
            <node concept="3clFbC" id="6AhciV5U00y" role="3uHU7B">
              <node concept="37vLTw" id="6AhciV5U00z" role="3uHU7B">
                <ref role="3cqZAo" node="6AhciV5U00s" resolve="name" />
              </node>
              <node concept="10Nm6u" id="6AhciV5U00$" role="3uHU7w" />
            </node>
            <node concept="2OqwBi" id="6AhciV5U045" role="3uHU7w">
              <node concept="37vLTw" id="6AhciV5U02y" role="2Oq$k0">
                <ref role="3cqZAo" node="6AhciV5U00s" resolve="name" />
              </node>
              <node concept="liA8E" id="6AhciV5U046" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.isEmpty()" resolve="isEmpty" />
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="6AhciV5U00A" role="1B3o_S" />
      <node concept="10P_77" id="6AhciV5U00B" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="6AhciV5U00C" role="jymVt">
      <property role="TrG5h" value="malformed" />
      <node concept="37vLTG" id="6AhciV5U00D" role="3clF46">
        <property role="TrG5h" value="node" />
        <node concept="3uibUv" id="6AhciV5U00E" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="6AhciV5U00F" role="3clF47">
        <node concept="3cpWs8" id="6AhciV5U00H" role="3cqZAp">
          <node concept="3cpWsn" id="6AhciV5U00G" role="3cpWs9">
            <property role="TrG5h" value="name" />
            <node concept="3uibUv" id="6AhciV5U00I" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="2OqwBi" id="6AhciV5U04g" role="33vP2m">
              <node concept="37vLTw" id="6AhciV5U02A" role="2Oq$k0">
                <ref role="3cqZAo" node="6AhciV5U00D" resolve="node" />
              </node>
              <node concept="liA8E" id="6AhciV5U04h" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getName()" resolve="getName" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="6AhciV5U00K" role="3cqZAp">
          <node concept="1Wc70l" id="6AhciV5U00L" role="3cqZAk">
            <node concept="1Wc70l" id="6AhciV5U00M" role="3uHU7B">
              <node concept="3y3z36" id="6AhciV5U00N" role="3uHU7B">
                <node concept="37vLTw" id="6AhciV5U00O" role="3uHU7B">
                  <ref role="3cqZAo" node="6AhciV5U00G" resolve="name" />
                </node>
                <node concept="10Nm6u" id="6AhciV5U00P" role="3uHU7w" />
              </node>
              <node concept="3fqX7Q" id="6AhciV5U00Q" role="3uHU7w">
                <node concept="2OqwBi" id="6AhciV5U04w" role="3fr31v">
                  <node concept="37vLTw" id="6AhciV5U02E" role="2Oq$k0">
                    <ref role="3cqZAo" node="6AhciV5U00G" resolve="name" />
                  </node>
                  <node concept="liA8E" id="6AhciV5U04x" role="2OqNvi">
                    <ref role="37wK5l" to="wyt6:~String.isEmpty()" resolve="isEmpty" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="3fqX7Q" id="6AhciV5U00S" role="3uHU7w">
              <node concept="2OqwBi" id="6AhciV5U04K" role="3fr31v">
                <node concept="37vLTw" id="6AhciV5U02I" role="2Oq$k0">
                  <ref role="3cqZAo" node="6AhciV5U00G" resolve="name" />
                </node>
                <node concept="liA8E" id="6AhciV5U04L" role="2OqNvi">
                  <ref role="37wK5l" to="wyt6:~String.matches(java.lang.String)" resolve="matches" />
                  <node concept="Xl_RD" id="6AhciV5U04M" role="37wK5m">
                    <property role="Xl_RC" value="[A-Za-z_][A-Za-z0-9_]*" />
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
      </node>
      <node concept="3Tm1VV" id="6AhciV5U00V" role="1B3o_S" />
      <node concept="10P_77" id="6AhciV5U00W" role="3clF45" />
    </node>
    <node concept="2YIFZL" id="6AhciV5U00X" role="jymVt">
      <property role="TrG5h" value="duplicate" />
      <node concept="37vLTG" id="6AhciV5U00Y" role="3clF46">
        <property role="TrG5h" value="node" />
        <node concept="3uibUv" id="6AhciV5U00Z" role="1tU5fm">
          <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
        </node>
      </node>
      <node concept="3clFbS" id="6AhciV5Ul4a" role="3clF47">
        <node concept="3cpWs8" id="6AhciV5Ul2Z" role="3cqZAp">
          <node concept="3cpWsn" id="6AhciV5Ul2Y" role="3cpWs9">
            <property role="TrG5h" value="name" />
            <node concept="3uibUv" id="6AhciV5Ul30" role="1tU5fm">
              <ref role="3uigEE" to="wyt6:~String" resolve="String" />
            </node>
            <node concept="2OqwBi" id="6AhciV5Ul5f" role="33vP2m">
              <node concept="37vLTw" id="6AhciV5Ul4l" role="2Oq$k0">
                <ref role="3cqZAo" node="6AhciV5U00Y" resolve="node" />
              </node>
              <node concept="liA8E" id="6AhciV5Ul5g" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getName()" resolve="getName" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="6AhciV5Ul32" role="3cqZAp">
          <node concept="22lmx$" id="6AhciV5Ul33" role="3clFbw">
            <node concept="3clFbC" id="6AhciV5Ul34" role="3uHU7B">
              <node concept="37vLTw" id="6AhciV5Ul35" role="3uHU7B">
                <ref role="3cqZAo" node="6AhciV5Ul2Y" resolve="name" />
              </node>
              <node concept="10Nm6u" id="6AhciV5Ul36" role="3uHU7w" />
            </node>
            <node concept="2OqwBi" id="6AhciV5Ul5v" role="3uHU7w">
              <node concept="37vLTw" id="6AhciV5Ul4p" role="2Oq$k0">
                <ref role="3cqZAo" node="6AhciV5Ul2Y" resolve="name" />
              </node>
              <node concept="liA8E" id="6AhciV5Ul5w" role="2OqNvi">
                <ref role="37wK5l" to="wyt6:~String.isEmpty()" resolve="isEmpty" />
              </node>
            </node>
          </node>
          <node concept="3clFbS" id="6AhciV5Ul3a" role="3clFbx">
            <node concept="3cpWs6" id="6AhciV5Ul38" role="3cqZAp">
              <node concept="3clFbT" id="6AhciV5Ul39" role="3cqZAk" />
            </node>
          </node>
        </node>
        <node concept="3cpWs8" id="6AhciV5Ul3c" role="3cqZAp">
          <node concept="3cpWsn" id="6AhciV5Ul3b" role="3cpWs9">
            <property role="TrG5h" value="parent" />
            <node concept="3uibUv" id="6AhciV5Ul3d" role="1tU5fm">
              <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
            </node>
            <node concept="2OqwBi" id="6AhciV5Ul5E" role="33vP2m">
              <node concept="37vLTw" id="6AhciV5Ul4t" role="2Oq$k0">
                <ref role="3cqZAo" node="6AhciV5U00Y" resolve="node" />
              </node>
              <node concept="liA8E" id="6AhciV5Ul5F" role="2OqNvi">
                <ref role="37wK5l" to="mhbf:~SNode.getParent()" resolve="getParent" />
              </node>
            </node>
          </node>
        </node>
        <node concept="3clFbJ" id="6AhciV5Ul3f" role="3cqZAp">
          <node concept="3y3z36" id="6AhciV5Ul3g" role="3clFbw">
            <node concept="37vLTw" id="6AhciV5Ul3h" role="3uHU7B">
              <ref role="3cqZAo" node="6AhciV5Ul3b" resolve="parent" />
            </node>
            <node concept="10Nm6u" id="6AhciV5Ul3i" role="3uHU7w" />
          </node>
          <node concept="9aQIb" id="6AhciV5Ul3B" role="9aQIa">
            <node concept="3clFbS" id="6AhciV5Ul3C" role="9aQI4">
              <node concept="3cpWs8" id="6AhciV5Ul3E" role="3cqZAp">
                <node concept="3cpWsn" id="6AhciV5Ul3D" role="3cpWs9">
                  <property role="TrG5h" value="model" />
                  <node concept="3uibUv" id="6AhciV5Ul3F" role="1tU5fm">
                    <ref role="3uigEE" to="mhbf:~SModel" resolve="SModel" />
                  </node>
                  <node concept="2OqwBi" id="6AhciV5Ul5P" role="33vP2m">
                    <node concept="37vLTw" id="6AhciV5Ul4x" role="2Oq$k0">
                      <ref role="3cqZAo" node="6AhciV5U00Y" resolve="node" />
                    </node>
                    <node concept="liA8E" id="6AhciV5Ul5Q" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getModel()" resolve="getModel" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3clFbJ" id="6AhciV5Ul3H" role="3cqZAp">
                <node concept="3y3z36" id="6AhciV5Ul3I" role="3clFbw">
                  <node concept="37vLTw" id="6AhciV5Ul3J" role="3uHU7B">
                    <ref role="3cqZAo" node="6AhciV5Ul3D" resolve="model" />
                  </node>
                  <node concept="10Nm6u" id="6AhciV5Ul3K" role="3uHU7w" />
                </node>
                <node concept="3clFbS" id="6AhciV5Ul3M" role="3clFbx">
                  <node concept="1DcWWT" id="6AhciV5Ul3N" role="3cqZAp">
                    <node concept="2OqwBi" id="6AhciV5Ul61" role="1DdaDG">
                      <node concept="37vLTw" id="6AhciV5Ul4_" role="2Oq$k0">
                        <ref role="3cqZAo" node="6AhciV5Ul3D" resolve="model" />
                      </node>
                      <node concept="liA8E" id="6AhciV5Ul62" role="2OqNvi">
                        <ref role="37wK5l" to="mhbf:~SModel.getRootNodes()" resolve="getRootNodes" />
                      </node>
                    </node>
                    <node concept="3cpWsn" id="6AhciV5Ul44" role="1Duv9x">
                      <property role="TrG5h" value="other" />
                      <node concept="3uibUv" id="6AhciV5Ul46" role="1tU5fm">
                        <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
                      </node>
                    </node>
                    <node concept="3clFbS" id="6AhciV5Ul3P" role="2LFqv$">
                      <node concept="3clFbJ" id="6AhciV5Ul3Q" role="3cqZAp">
                        <node concept="1Wc70l" id="6AhciV5Ul3R" role="3clFbw">
                          <node concept="1Wc70l" id="6AhciV5Ul3S" role="3uHU7B">
                            <node concept="3y3z36" id="6AhciV5Ul3T" role="3uHU7B">
                              <node concept="37vLTw" id="6AhciV5Ul3U" role="3uHU7B">
                                <ref role="3cqZAo" node="6AhciV5Ul44" resolve="other" />
                              </node>
                              <node concept="37vLTw" id="6AhciV5Ul3V" role="3uHU7w">
                                <ref role="3cqZAo" node="6AhciV5U00Y" resolve="node" />
                              </node>
                            </node>
                            <node concept="2OqwBi" id="6AhciV5Ul7x" role="3uHU7w">
                              <node concept="2OqwBi" id="6AhciV5Ul6k" role="2Oq$k0">
                                <node concept="37vLTw" id="6AhciV5Ul4L" role="2Oq$k0">
                                  <ref role="3cqZAo" node="6AhciV5Ul44" resolve="other" />
                                </node>
                                <node concept="liA8E" id="6AhciV5Ul6l" role="2OqNvi">
                                  <ref role="37wK5l" to="mhbf:~SNode.getConcept()" resolve="getConcept" />
                                </node>
                              </node>
                              <node concept="liA8E" id="6AhciV5Ul7y" role="2OqNvi">
                                <ref role="37wK5l" to="wyt6:~Object.equals(java.lang.Object)" resolve="equals" />
                                <node concept="2OqwBi" id="6AhciV5Ul7z" role="37wK5m">
                                  <node concept="37vLTw" id="6AhciV5Ul7$" role="2Oq$k0">
                                    <ref role="3cqZAo" node="6AhciV5U00Y" resolve="node" />
                                  </node>
                                  <node concept="liA8E" id="6AhciV5Ul7_" role="2OqNvi">
                                    <ref role="37wK5l" to="mhbf:~SNode.getConcept()" resolve="getConcept" />
                                  </node>
                                </node>
                              </node>
                            </node>
                          </node>
                          <node concept="2OqwBi" id="6AhciV5Ul6J" role="3uHU7w">
                            <node concept="37vLTw" id="6AhciV5Ul4T" role="2Oq$k0">
                              <ref role="3cqZAo" node="6AhciV5Ul2Y" resolve="name" />
                            </node>
                            <node concept="liA8E" id="6AhciV5Ul6K" role="2OqNvi">
                              <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                              <node concept="2OqwBi" id="6AhciV5Ul7V" role="37wK5m">
                                <node concept="37vLTw" id="6AhciV5Ul7C" role="2Oq$k0">
                                  <ref role="3cqZAo" node="6AhciV5Ul44" resolve="other" />
                                </node>
                                <node concept="liA8E" id="6AhciV5Ul7W" role="2OqNvi">
                                  <ref role="37wK5l" to="mhbf:~SNode.getName()" resolve="getName" />
                                </node>
                              </node>
                            </node>
                          </node>
                        </node>
                        <node concept="3clFbS" id="6AhciV5Ul43" role="3clFbx">
                          <node concept="3cpWs6" id="6AhciV5Ul41" role="3cqZAp">
                            <node concept="3clFbT" id="6AhciV5Ul42" role="3cqZAk">
                              <property role="3clFbU" value="true" />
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
          <node concept="3clFbS" id="6AhciV5Ul3k" role="3clFbx">
            <node concept="1DcWWT" id="6AhciV5Ul3l" role="3cqZAp">
              <node concept="2OqwBi" id="6AhciV5Ul6W" role="1DdaDG">
                <node concept="37vLTw" id="6AhciV5Ul4Y" role="2Oq$k0">
                  <ref role="3cqZAo" node="6AhciV5Ul3b" resolve="parent" />
                </node>
                <node concept="liA8E" id="6AhciV5Ul6X" role="2OqNvi">
                  <ref role="37wK5l" to="mhbf:~SNode.getChildren(org.jetbrains.mps.openapi.language.SContainmentLink)" resolve="getChildren" />
                  <node concept="2OqwBi" id="6AhciV5Ul86" role="37wK5m">
                    <node concept="37vLTw" id="6AhciV5Ul7G" role="2Oq$k0">
                      <ref role="3cqZAo" node="6AhciV5U00Y" resolve="node" />
                    </node>
                    <node concept="liA8E" id="6AhciV5Ul87" role="2OqNvi">
                      <ref role="37wK5l" to="mhbf:~SNode.getContainmentLink()" resolve="getContainmentLink" />
                    </node>
                  </node>
                </node>
              </node>
              <node concept="3cpWsn" id="6AhciV5Ul3y" role="1Duv9x">
                <property role="TrG5h" value="sibling" />
                <node concept="3uibUv" id="6AhciV5Ul3$" role="1tU5fm">
                  <ref role="3uigEE" to="mhbf:~SNode" resolve="SNode" />
                </node>
              </node>
              <node concept="3clFbS" id="6AhciV5Ul3n" role="2LFqv$">
                <node concept="3clFbJ" id="6AhciV5Ul3o" role="3cqZAp">
                  <node concept="1Wc70l" id="6AhciV5Ul3p" role="3clFbw">
                    <node concept="3y3z36" id="6AhciV5Ul3q" role="3uHU7B">
                      <node concept="37vLTw" id="6AhciV5Ul3r" role="3uHU7B">
                        <ref role="3cqZAo" node="6AhciV5Ul3y" resolve="sibling" />
                      </node>
                      <node concept="37vLTw" id="6AhciV5Ul3s" role="3uHU7w">
                        <ref role="3cqZAo" node="6AhciV5U00Y" resolve="node" />
                      </node>
                    </node>
                    <node concept="2OqwBi" id="6AhciV5Ul7d" role="3uHU7w">
                      <node concept="37vLTw" id="6AhciV5Ul53" role="2Oq$k0">
                        <ref role="3cqZAo" node="6AhciV5Ul2Y" resolve="name" />
                      </node>
                      <node concept="liA8E" id="6AhciV5Ul7e" role="2OqNvi">
                        <ref role="37wK5l" to="wyt6:~String.equals(java.lang.Object)" resolve="equals" />
                        <node concept="2OqwBi" id="6AhciV5Ul8h" role="37wK5m">
                          <node concept="37vLTw" id="6AhciV5Ul7K" role="2Oq$k0">
                            <ref role="3cqZAo" node="6AhciV5Ul3y" resolve="sibling" />
                          </node>
                          <node concept="liA8E" id="6AhciV5Ul8i" role="2OqNvi">
                            <ref role="37wK5l" to="mhbf:~SNode.getName()" resolve="getName" />
                          </node>
                        </node>
                      </node>
                    </node>
                  </node>
                  <node concept="3clFbS" id="6AhciV5Ul3x" role="3clFbx">
                    <node concept="3cpWs6" id="6AhciV5Ul3v" role="3cqZAp">
                      <node concept="3clFbT" id="6AhciV5Ul3w" role="3cqZAk">
                        <property role="3clFbU" value="true" />
                      </node>
                    </node>
                  </node>
                </node>
              </node>
            </node>
          </node>
        </node>
        <node concept="3cpWs6" id="6AhciV5Ul48" role="3cqZAp">
          <node concept="3clFbT" id="6AhciV5Ul49" role="3cqZAk" />
        </node>
      </node>
      <node concept="3Tm1VV" id="6AhciV5U028" role="1B3o_S" />
      <node concept="10P_77" id="6AhciV5U029" role="3clF45" />
    </node>
  </node>
  <node concept="18kY7G" id="6AhciV5U1_u">
    <property role="TrG5h" value="CheckSystemName" />
    <node concept="1YaCAy" id="6AhciV5U1_v" role="1YuTPh">
      <property role="TrG5h" value="declaration" />
      <ref role="1YaFvo" to="s7x:4ReOe_jzW71" resolve="SortingSystem" />
    </node>
    <node concept="3clFbS" id="6AhciV5U1_E" role="18ibNy">
      <node concept="3clFbJ" id="6AhciV5U1_F" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1_G" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00o" resolve="missing" />
          <node concept="1YBJjd" id="6AhciV5U1_H" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1_v" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1_I" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1_J" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1_K" role="2MkJ7o">
              <property role="Xl_RC" value="Name is required" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1_L" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1_v" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="6AhciV5U1_M" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1_N" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00C" resolve="malformed" />
          <node concept="1YBJjd" id="6AhciV5U1_O" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1_v" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1_P" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1_Q" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1_R" role="2MkJ7o">
              <property role="Xl_RC" value="Name must match [A-Za-z_][A-Za-z0-9_]*" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1_S" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1_v" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="6AhciV5U1_T" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1_U" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00X" resolve="duplicate" />
          <node concept="1YBJjd" id="6AhciV5U1_V" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1_v" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1_W" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1_X" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1_Y" role="2MkJ7o">
              <property role="Xl_RC" value="Duplicate name in this scope" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1_Z" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1_v" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="6AhciV5U1_w">
    <property role="TrG5h" value="CheckAttributeName" />
    <node concept="1YaCAy" id="6AhciV5U1_x" role="1YuTPh">
      <property role="TrG5h" value="declaration" />
      <ref role="1YaFvo" to="s7x:4ReOe_jzW72" resolve="Attribute" />
    </node>
    <node concept="3clFbS" id="6AhciV5U1F1" role="18ibNy">
      <node concept="3clFbJ" id="6AhciV5U1F2" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1F3" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00o" resolve="missing" />
          <node concept="1YBJjd" id="6AhciV5U1F4" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1_x" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1F5" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1F6" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1F7" role="2MkJ7o">
              <property role="Xl_RC" value="Name is required" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1F8" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1_x" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="6AhciV5U1F9" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1Fa" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00C" resolve="malformed" />
          <node concept="1YBJjd" id="6AhciV5U1Fb" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1_x" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1Fc" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1Fd" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1Fe" role="2MkJ7o">
              <property role="Xl_RC" value="Name must match [A-Za-z_][A-Za-z0-9_]*" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1Ff" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1_x" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="6AhciV5U1Fg" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1Fh" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00X" resolve="duplicate" />
          <node concept="1YBJjd" id="6AhciV5U1Fi" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1_x" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1Fj" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1Fk" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1Fl" role="2MkJ7o">
              <property role="Xl_RC" value="Duplicate name in this scope" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1Fm" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1_x" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="6AhciV5U1_y">
    <property role="TrG5h" value="CheckZoneName" />
    <node concept="1YaCAy" id="6AhciV5U1_z" role="1YuTPh">
      <property role="TrG5h" value="declaration" />
      <ref role="1YaFvo" to="s7x:4ReOe_jzW74" resolve="SortingZone" />
    </node>
    <node concept="3clFbS" id="6AhciV5U1Fv" role="18ibNy">
      <node concept="3clFbJ" id="6AhciV5U1Fw" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1Fx" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00o" resolve="missing" />
          <node concept="1YBJjd" id="6AhciV5U1Fy" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1_z" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1Fz" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1F$" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1F_" role="2MkJ7o">
              <property role="Xl_RC" value="Name is required" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1FA" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1_z" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="6AhciV5U1FB" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1FC" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00C" resolve="malformed" />
          <node concept="1YBJjd" id="6AhciV5U1FD" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1_z" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1FE" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1FF" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1FG" role="2MkJ7o">
              <property role="Xl_RC" value="Name must match [A-Za-z_][A-Za-z0-9_]*" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1FH" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1_z" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="6AhciV5U1FI" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1FJ" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00X" resolve="duplicate" />
          <node concept="1YBJjd" id="6AhciV5U1FK" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1_z" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1FL" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1FM" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1FN" role="2MkJ7o">
              <property role="Xl_RC" value="Duplicate name in this scope" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1FO" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1_z" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="6AhciV5U1_$">
    <property role="TrG5h" value="CheckRuleName" />
    <node concept="1YaCAy" id="6AhciV5U1__" role="1YuTPh">
      <property role="TrG5h" value="declaration" />
      <ref role="1YaFvo" to="s7x:4ReOe_jzW75" resolve="ClassificationRule" />
    </node>
    <node concept="3clFbS" id="6AhciV5U1FX" role="18ibNy">
      <node concept="3clFbJ" id="6AhciV5U1FY" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1FZ" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00o" resolve="missing" />
          <node concept="1YBJjd" id="6AhciV5U1G0" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1__" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1G1" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1G2" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1G3" role="2MkJ7o">
              <property role="Xl_RC" value="Name is required" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1G4" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1__" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="6AhciV5U1G5" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1G6" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00C" resolve="malformed" />
          <node concept="1YBJjd" id="6AhciV5U1G7" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1__" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1G8" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1G9" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1Ga" role="2MkJ7o">
              <property role="Xl_RC" value="Name must match [A-Za-z_][A-Za-z0-9_]*" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1Gb" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1__" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="6AhciV5U1Gc" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1Gd" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00X" resolve="duplicate" />
          <node concept="1YBJjd" id="6AhciV5U1Ge" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1__" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1Gf" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1Gg" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1Gh" role="2MkJ7o">
              <property role="Xl_RC" value="Duplicate name in this scope" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1Gi" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1__" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="6AhciV5U1_A">
    <property role="TrG5h" value="CheckEnumValueName" />
    <node concept="1YaCAy" id="6AhciV5U1_B" role="1YuTPh">
      <property role="TrG5h" value="declaration" />
      <ref role="1YaFvo" to="s7x:4ReOe_jBXSO" resolve="EnumValue" />
    </node>
    <node concept="3clFbS" id="6AhciV5U1Gr" role="18ibNy">
      <node concept="3clFbJ" id="6AhciV5U1Gs" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1Gt" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00o" resolve="missing" />
          <node concept="1YBJjd" id="6AhciV5U1Gu" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1_B" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1Gv" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1Gw" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1Gx" role="2MkJ7o">
              <property role="Xl_RC" value="Name is required" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1Gy" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1_B" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="6AhciV5U1Gz" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1G$" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00C" resolve="malformed" />
          <node concept="1YBJjd" id="6AhciV5U1G_" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1_B" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1GA" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1GB" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1GC" role="2MkJ7o">
              <property role="Xl_RC" value="Name must match [A-Za-z_][A-Za-z0-9_]*" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1GD" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1_B" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="6AhciV5U1GE" role="3cqZAp">
        <node concept="2YIFZM" id="6AhciV5U1GF" role="3clFbw">
          <ref role="1Pybhc" node="6AhciV5U00m" resolve="NameChecks" />
          <ref role="37wK5l" node="6AhciV5U00X" resolve="duplicate" />
          <node concept="1YBJjd" id="6AhciV5U1GG" role="37wK5m">
            <ref role="1YBMHb" node="6AhciV5U1_B" resolve="declaration" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5U1GH" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5U1GI" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5U1GJ" role="2MkJ7o">
              <property role="Xl_RC" value="Duplicate name in this scope" />
            </node>
            <node concept="1YBJjd" id="6AhciV5U1GK" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5U1_B" resolve="declaration" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="6AhciV5WOHz">
    <property role="TrG5h" value="CheckEnumLiteralValue" />
    <node concept="1YaCAy" id="6AhciV5WOH$" role="1YuTPh">
      <property role="TrG5h" value="literal" />
      <ref role="1YaFvo" to="s7x:4ReOe_jzW78" resolve="Literal" />
    </node>
    <node concept="3clFbS" id="6AhciV5WOH_" role="18ibNy">
      <node concept="3clFbJ" id="6AhciV5WOHA" role="3cqZAp">
        <node concept="1Wc70l" id="6AhciV5WOHW" role="3clFbw">
          <node concept="2OqwBi" id="6AhciV5WOHX" role="3uHU7B">
            <node concept="2OqwBi" id="6AhciV5WOHY" role="2Oq$k0">
              <node concept="1YBJjd" id="6AhciV5WOHZ" role="2Oq$k0">
                <ref role="1YBMHb" node="6AhciV5WOH$" resolve="literal" />
              </node>
              <node concept="3TrcHB" id="6AhciV5WOI0" role="2OqNvi">
                <ref role="3TsBF5" to="s7x:4ReOe_jzW7j" resolve="kind" />
              </node>
            </node>
            <node concept="21noJN" id="6AhciV5WOI1" role="2OqNvi">
              <node concept="21nZrQ" id="6AhciV5WOI2" role="21noJM">
                <ref role="21nZrZ" to="s7x:4ReOe_jzW6Y" resolve="ENUM" />
              </node>
            </node>
          </node>
          <node concept="3clFbC" id="6AhciV5WOI3" role="3uHU7w">
            <node concept="2OqwBi" id="6AhciV5WOI4" role="3uHU7B">
              <node concept="1YBJjd" id="6AhciV5WOI5" role="2Oq$k0">
                <ref role="1YBMHb" node="6AhciV5WOH$" resolve="literal" />
              </node>
              <node concept="37Cfm0" id="6AhciV5WOI6" role="2OqNvi">
                <node concept="1aIX9F" id="6AhciV5WOI7" role="37CeNk">
                  <node concept="26LbJo" id="6AhciV5WOI8" role="1aIX9E">
                    <ref role="26LbJp" to="s7x:4ReOe_jCz$n" resolve="enumValue" />
                  </node>
                </node>
              </node>
            </node>
            <node concept="10Nm6u" id="6AhciV5WOI9" role="3uHU7w" />
          </node>
        </node>
        <node concept="3clFbS" id="6AhciV5WOHI" role="3clFbx">
          <node concept="2MkqsV" id="6AhciV5WOHJ" role="3cqZAp">
            <node concept="Xl_RD" id="6AhciV5WOHK" role="2MkJ7o">
              <property role="Xl_RC" value="Enum literal requires a value" />
            </node>
            <node concept="1YBJjd" id="6AhciV5WOHL" role="1urrMF">
              <ref role="1YBMHb" node="6AhciV5WOH$" resolve="literal" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>


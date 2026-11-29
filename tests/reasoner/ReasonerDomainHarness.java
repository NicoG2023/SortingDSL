import java.math.*; import java.util.*; import sortingdsl.reasoner.*; import sortingdsl.reasoner.core.*;
public class ReasonerDomainHarness {
 static int pass=0,fail=0;
 static void test(String n,Runnable r){try{r.run();System.out.println("PASS "+n);pass++;}catch(Throwable t){System.out.println("FAIL "+n+": "+t);fail++;}}
 static void yes(boolean b){if(!b)throw new AssertionError("condition false");}
 static void rejects(Runnable r){try{r.run();throw new AssertionError("did not reject");}catch(IllegalArgumentException expected){}}
 public static void main(String[] z){
  test("ClosedIntegerDomain assignable",()->yes(new ClosedIntegerDomain(1,2) instanceof DomainSpec));
  test("integer [1..30]",()->yes(new ClosedIntegerDomain(1,30).cardinality().equals(BigInteger.valueOf(30))));
  test("integer [-10..10]",()->yes(new ClosedIntegerDomain(-10,10).cardinality().equals(BigInteger.valueOf(21))));
  test("integer singleton",()->yes(new ClosedIntegerDomain(5,5).cardinality().equals(BigInteger.ONE)));
  test("full long interval",()->yes(new ClosedIntegerDomain(Long.MIN_VALUE,Long.MAX_VALUE).cardinality().equals(new BigInteger("18446744073709551616"))));
  test("inverted interval rejected",()->rejects(()->new ClosedIntegerDomain(3,2)));
  test("boolean cardinality",()->yes(new BooleanDomain().cardinality().equals(BigInteger.TWO)));
  EnumValueSpec a=new EnumValueSpec("E1","v1","Same"), b=new EnumValueSpec("E1","v2","Other"), twin=new EnumValueSpec("E1","v1","Renamed"), homonym=new EnumValueSpec("E2","v1","Same");
  test("enum cardinality three",()->yes(new EnumDomain("E1",Arrays.asList(a,b,new EnumValueSpec("E1","v3","Third"))).cardinality().equals(BigInteger.valueOf(3))));
  test("empty enum rejected",()->rejects(()->new EnumDomain("E1",Collections.emptyList())));
  test("duplicate enum ids rejected",()->rejects(()->new EnumDomain("E1",Arrays.asList(a,a))));
  test("duplicate names rejected",()->rejects(()->new EnumDomain("E1",Arrays.asList(a,new EnumValueSpec("E1","v9","Same")))));
  test("case-sensitive names accepted",()->yes(new EnumDomain("E1",Arrays.asList(a,new EnumValueSpec("E1","v9","same"))).cardinality().intValue()==2));
  test("same owner and value id semantic equality",()->yes(a.equals(twin)&&a.hashCode()==twin.hashCode()));
  test("homonyms across declarations distinct",()->yes(!a.equals(homonym)));
  test("owner identity retained",()->yes(a.declarationId().equals("E1")&&homonym.declarationId().equals("E2")));
  List<EnumValueSpec> src=new ArrayList<>(Arrays.asList(a,b)); EnumDomain e=new EnumDomain("E1",src);
  test("defensive list copy",()->{src.clear();yes(e.values().size()==2);});
  test("exposed list immutable",()->{try{e.values().clear();throw new AssertionError("mutable");}catch(UnsupportedOperationException ok){}});
  AttributeDeclaration ad=new AttributeDeclaration("A1","weight",e);
  test("attribute values retained",()->yes(ad.id().equals("A1")&&ad.name().equals("weight")&&ad.domain()==e));
  test("attribute empty id rejected",()->rejects(()->new AttributeDeclaration(" ","x",e)));
  test("attribute empty name rejected",()->rejects(()->new AttributeDeclaration("A"," ",e)));
  test("attribute null domain rejected",()->rejects(()->new AttributeDeclaration("A","x",null)));
  System.out.println("TOTAL="+(pass+fail)+" PASSED="+pass+" FAILED="+fail); if(fail>0)System.exit(1);
 }
}

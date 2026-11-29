import java.math.BigInteger;
import java.util.*;
import sortingdsl.reasoner.*;
import sortingdsl.reasoner.core.*;

public class SortingSystemSnapshotHarness {
  static int pass=0, fail=0;
  static void test(String name, Runnable body) { try { body.run(); System.out.println("PASS " + name); pass++; } catch (Throwable t) { System.out.println("FAIL " + name + ": " + t); fail++; } }
  static void yes(boolean condition) { if (!condition) throw new AssertionError("condition false"); }
  static void rejects(Runnable body) { try { body.run(); throw new AssertionError("did not reject"); } catch (IllegalArgumentException expected) {} }
  static void immutable(Runnable body) { try { body.run(); throw new AssertionError("was mutable"); } catch (UnsupportedOperationException expected) {} }
  static EnumValueSpec v(String id, String name, String owner) { return new EnumValueSpec(owner,id,name); }
  static AttributeDeclaration integer(String id, String name, long min, long max) { return new AttributeDeclaration(id,name,new ClosedIntegerDomain(min,max)); }
  static AttributeDeclaration bool(String id, String name) { return new AttributeDeclaration(id,name,new BooleanDomain()); }
  static AttributeDeclaration en(String id, String name, EnumValueSpec... values) { return new AttributeDeclaration(id,name,new EnumDomain(id,Arrays.asList(values))); }
  static SortingSystemSnapshot system(List<AttributeDeclaration> attrs, List<ZoneSpec> zones, List<RuleSpec> rules) { return new SortingSystemSnapshot("system-id","Demo",attrs,zones,rules); }
  static ZoneSpec zone(String id, String name) { return new ZoneSpec(id,name); }
  static RuleSpec rule(String id, Expression e, String zone) { return new RuleSpec(id,"Rule_"+id,e,zone); }
  public static void main(String[] args) {
    test("all comparison operators represented", () -> {
      Expression x=Expression.attribute("weight");
      yes(Expression.compare(ComparisonOperator.EQ,x,Expression.integer(1)).comparisonOperator()==ComparisonOperator.EQ);
      yes(Expression.compare(ComparisonOperator.NE,x,Expression.integer(1)).comparisonOperator()==ComparisonOperator.NE);
      yes(Expression.compare(ComparisonOperator.GT,x,Expression.integer(1)).comparisonOperator()==ComparisonOperator.GT);
      yes(Expression.compare(ComparisonOperator.GE,x,Expression.integer(1)).comparisonOperator()==ComparisonOperator.GE);
      yes(Expression.compare(ComparisonOperator.LT,x,Expression.integer(1)).comparisonOperator()==ComparisonOperator.LT);
      yes(Expression.compare(ComparisonOperator.LE,x,Expression.integer(1)).comparisonOperator()==ComparisonOperator.LE);
    });
    test("AND and OR represented", () -> { Expression t=Expression.bool(true), f=Expression.bool(false); yes(Expression.logical(LogicalOperator.AND,t,f).logicalOperator()==LogicalOperator.AND); yes(Expression.logical(LogicalOperator.OR,t,f).logicalOperator()==LogicalOperator.OR); });
    test("integer boolean enum literals represented", () -> { EnumValueSpec e=v("V","LOCAL","dest"); yes(Expression.integer(7).integerValue()==7); yes(Expression.bool(false).booleanValue()==false); yes(Expression.enumLiteral(e).enumValue()==e); });
    test("recursive expression tree preserved", () -> { Expression inner=Expression.logical(LogicalOperator.OR,Expression.compare(ComparisonOperator.GT,Expression.attribute("weight"),Expression.integer(10)),Expression.attribute("fragile")); Expression outer=Expression.not(inner); yes(outer.kind()==Expression.Kind.NOT && outer.operand()==inner && outer.operand().left().left().attributeId().equals("weight")); });
    test("attribute references preserve stable ids", () -> yes(Expression.attribute("attr-stable-42").attributeId().equals("attr-stable-42")));
    test("expression has no mutable collection exposure", () -> { Expression e=Expression.logical(LogicalOperator.AND,Expression.bool(true),Expression.bool(false)); yes(e.left().booleanValue()); yes(e.right().booleanValue()==false); });
    test("DistributionCenter universe is 120", () -> { SortingSystemSnapshot s=system(Arrays.asList(integer("w","weight",1,30),en("d","destination",v("local","LOCAL","d"),v("intl","INTERNATIONAL","d")),bool("f","fragile")),Arrays.asList(zone("z","Standard")),Collections.emptyList()); yes(s.universeCardinality().equals(BigInteger.valueOf(120))); });
    test("AttributeDemo-like universe is 360", () -> { SortingSystemSnapshot s=system(Arrays.asList(integer("w","weight",1,30),en("d","destination",v("a","A","d"),v("b","B","d"),v("c","C","d"),v("d1","D","d"),v("e","E","d"),v("f","F","d")),bool("frag","fragile")),Arrays.asList(zone("z","Standard")),Collections.emptyList()); yes(s.universeCardinality().equals(BigInteger.valueOf(360))); });
    test("universe cardinality exceeds Long.MAX_VALUE exactly", () -> { SortingSystemSnapshot s=system(Arrays.asList(integer("huge","huge",Long.MIN_VALUE,Long.MAX_VALUE)),Arrays.asList(zone("z","Only")),Collections.emptyList()); yes(s.universeCardinality().equals(new BigInteger("18446744073709551616"))); yes(s.universeCardinality().compareTo(BigInteger.valueOf(Long.MAX_VALUE))>0); });
    test("system without rules accepted", () -> { SortingSystemSnapshot s=system(Arrays.asList(bool("b","enabled")),Arrays.asList(zone("z","Only")),Collections.emptyList()); yes(s.rules().isEmpty()); });
    test("declaration order retained and defensive copies made", () -> { List<AttributeDeclaration> attrs=new ArrayList<>(Arrays.asList(integer("a","first",0,1),bool("b","second"))); List<ZoneSpec> zones=new ArrayList<>(Arrays.asList(zone("z1","One"),zone("z2","Two"))); SortingSystemSnapshot s=system(attrs,zones,new ArrayList<RuleSpec>()); attrs.clear(); zones.clear(); yes(s.attributes().get(0).name().equals("first") && s.attributes().get(1).name().equals("second")); yes(s.zones().get(0).name().equals("One") && s.zones().get(1).name().equals("Two")); });
    test("snapshot collections are immutable", () -> { SortingSystemSnapshot s=system(Arrays.asList(bool("b","enabled")),Arrays.asList(zone("z","Only")),Collections.emptyList()); immutable(() -> s.attributes().clear()); immutable(() -> s.zones().clear()); immutable(() -> s.rules().clear()); });
    test("nested enum literal retains nominal declared value", () -> { EnumValueSpec local=v("local","LOCAL","dest"); SortingSystemSnapshot s=system(Arrays.asList(en("dest","destination",local)),Arrays.asList(zone("z","Only")),Arrays.asList(rule("r",Expression.compare(ComparisonOperator.EQ,Expression.attribute("dest"),Expression.enumLiteral(local)),"z"))); yes(s.rules().get(0).condition().right().enumValue()==local); });
    test("valid ordered comparison and out-of-domain literal accepted", () -> { SortingSystemSnapshot s=system(Arrays.asList(integer("w","weight",1,30)),Arrays.asList(zone("z","Only")),Arrays.asList(rule("r",Expression.compare(ComparisonOperator.GT,Expression.attribute("w"),Expression.integer(999)),"z"))); yes(s.rules().size()==1); });
    test("missing attribute reference rejected", () -> rejects(() -> system(Arrays.asList(bool("b","enabled")),Arrays.asList(zone("z","Only")),Arrays.asList(rule("r",Expression.attribute("missing"),"z")))));
    test("missing zone reference rejected", () -> rejects(() -> system(Arrays.asList(bool("b","enabled")),Arrays.asList(zone("z","Only")),Arrays.asList(rule("r",Expression.bool(true),"missing")))));
    test("enum literal from foreign declaration rejected", () -> { EnumValueSpec foreign=v("x","SAME","other"); rejects(() -> system(Arrays.asList(en("dest","destination",v("y","SAME","dest"))),Arrays.asList(zone("z","Only")),Arrays.asList(rule("r",Expression.compare(ComparisonOperator.EQ,Expression.attribute("dest"),Expression.enumLiteral(foreign)),"z")))); });
    test("enum literal value not in declaration rejected", () -> { EnumValueSpec absent=v("absent","A","dest"); rejects(() -> system(Arrays.asList(en("dest","destination",v("present","A","dest"))),Arrays.asList(zone("z","Only")),Arrays.asList(rule("r",Expression.compare(ComparisonOperator.EQ,Expression.attribute("dest"),Expression.enumLiteral(absent)),"z")))); });
    test("nominal enum mismatch rejected despite matching labels", () -> { EnumValueSpec a=v("a","SAME","first"), b=v("b","SAME","second"); rejects(() -> system(Arrays.asList(en("first","one",a),en("second","two",b)),Arrays.asList(zone("z","Only")),Arrays.asList(rule("r",Expression.compare(ComparisonOperator.EQ,Expression.attribute("first"),Expression.attribute("second")),"z")))); });
    test("integer and boolean comparison rejected", () -> rejects(() -> system(Arrays.asList(integer("w","weight",1,4),bool("b","flag")),Arrays.asList(zone("z","Only")),Arrays.asList(rule("r",Expression.compare(ComparisonOperator.EQ,Expression.attribute("w"),Expression.attribute("b")),"z")))));
    test("ordering enum rejected", () -> { EnumValueSpec a=v("a","A","e"); rejects(() -> system(Arrays.asList(en("e","choice",a)),Arrays.asList(zone("z","Only")),Arrays.asList(rule("r",Expression.compare(ComparisonOperator.LT,Expression.attribute("e"),Expression.enumLiteral(a)),"z")))); });
    test("logical nonboolean operand rejected", () -> rejects(() -> system(Arrays.asList(integer("w","weight",0,4)),Arrays.asList(zone("z","Only")),Arrays.asList(rule("r",Expression.logical(LogicalOperator.AND,Expression.attribute("w"),Expression.bool(true)),"z")))));
    test("NOT nonboolean operand rejected", () -> rejects(() -> system(Arrays.asList(integer("w","weight",0,4)),Arrays.asList(zone("z","Only")),Arrays.asList(rule("r",Expression.not(Expression.attribute("w")),"z")))));
    test("nonboolean rule condition rejected", () -> rejects(() -> system(Arrays.asList(integer("w","weight",0,4)),Arrays.asList(zone("z","Only")),Arrays.asList(rule("r",Expression.attribute("w"),"z")))));
    test("invalid names rejected", () -> rejects(() -> system(Arrays.asList(bool("b","two words")),Arrays.asList(zone("z","Only")),Collections.emptyList())));
    test("duplicate names within attribute scope rejected", () -> rejects(() -> system(Arrays.asList(bool("a","same"),integer("b","same",1,2)),Arrays.asList(zone("z","same")),Collections.emptyList())));
    test("duplicate identifiers rejected across system", () -> rejects(() -> system(Arrays.asList(bool("same","flag")),Arrays.asList(zone("same","Zone")),Collections.emptyList())));
    test("same name allowed across separate categories", () -> { SortingSystemSnapshot s=system(Arrays.asList(bool("b","Shared")),Arrays.asList(zone("z","Shared")),Arrays.asList(new RuleSpec("r","Shared",Expression.bool(true),"z"))); yes(s.attributes().get(0).name().equals(s.zones().get(0).name()) && s.zones().get(0).name().equals(s.rules().get(0).name())); });
    test("zone names unique within their scope", () -> rejects(() -> system(Arrays.asList(bool("b","flag")),Arrays.asList(zone("z1","same"),zone("z2","same")),Collections.emptyList())));
    test("rule names unique within their scope", () -> rejects(() -> system(Arrays.asList(bool("b","flag")),Arrays.asList(zone("z","Only")),Arrays.asList(new RuleSpec("r1","same",Expression.bool(true),"z"),new RuleSpec("r2","same",Expression.bool(false),"z")))));
    test("duplicate enum names rejected by domain contract", () -> rejects(() -> new EnumDomain("e",Arrays.asList(v("1","SAME","e"),v("2","SAME","e")))));
    System.out.println("TOTAL="+(pass+fail)+" PASSED="+pass+" FAILED="+fail);
    if(fail>0) System.exit(1);
  }
}

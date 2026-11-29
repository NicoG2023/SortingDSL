import java.util.*;
import java.math.BigInteger;
import sortingdsl.reasoner.*;
import sortingdsl.reasoner.core.*;

public class ReasonerIncrement42Harness {
  static int passed=0, failed=0;
  static void test(String name, Runnable body) { try { body.run(); System.out.println("PASS "+name); passed++; } catch(Throwable t) { System.out.println("FAIL "+name+": "+t); failed++; } }
  static void yes(boolean b) { if(!b) throw new AssertionError("condition false"); }
  static void eq(Object a,Object b) { if(!Objects.equals(a,b)) throw new AssertionError("expected "+b+", got "+a); }
  static void rejects(Runnable r) { try { r.run(); throw new AssertionError("did not reject"); } catch(IllegalArgumentException expected) {} }
  static void immutable(Runnable r) { try { r.run(); throw new AssertionError("was mutable"); } catch(UnsupportedOperationException expected) {} }
  static EnumValueSpec ev(String owner,String id,String name) { return new EnumValueSpec(owner,id,name); }
  static AttributeDeclaration integer(String id,long min,long max) { return new AttributeDeclaration(id,id,new ClosedIntegerDomain(min,max)); }
  static AttributeDeclaration bool(String id) { return new AttributeDeclaration(id,id,new BooleanDomain()); }
  static AttributeDeclaration en(String id,EnumValueSpec... vs) { return new AttributeDeclaration(id,id,new EnumDomain(id,Arrays.asList(vs))); }
  static ZoneSpec zone(String id) { return new ZoneSpec(id,id); }
  static RuleSpec rule(String id,Expression e,String z) { return new RuleSpec(id,id,e,z); }
  static SortingSystemSnapshot system(String id,List<AttributeDeclaration> as,List<ZoneSpec> zs,List<RuleSpec> rs) { return new SortingSystemSnapshot(id,id,as,zs,rs); }
  static Assignment assignment(SortingSystemSnapshot s,Object... pairs) {
    Map<String,AssignedValue> m=new LinkedHashMap<>();
    for(int i=0;i<pairs.length;i+=2) m.put((String)pairs[i],(AssignedValue)pairs[i+1]);
    return new Assignment(s,m);
  }
  static String sig(Assignment a,List<AttributeDeclaration> attrs) {
    StringBuilder b=new StringBuilder();
    for(AttributeDeclaration d:attrs) { AssignedValue v=a.value(d.id()); if(v.kind()==AssignedValue.INTEGER)b.append(v.integerValue()); else if(v.kind()==AssignedValue.BOOLEAN)b.append(v.booleanValue()); else b.append(v.enumValue().id()); b.append('|'); }
    return b.toString();
  }
  static SortingSystemSnapshot base() {
    EnumValueSpec local=ev("dest","local","LOCAL"), intl=ev("dest","intl","INTERNATIONAL");
    return system("base",Arrays.asList(integer("weight",1,30),bool("fragile"),en("dest",local,intl)),Arrays.asList(zone("z")),Collections.emptyList());
  }
  static Assignment baseAssignment(SortingSystemSnapshot s,long w,boolean f,EnumValueSpec dest) { return assignment(s,"weight",AssignedValue.integer(w),"fragile",AssignedValue.bool(f),"dest",AssignedValue.enumeration(dest)); }
  static SortingSystemSnapshot distributionCenter() {
    EnumValueSpec local=ev("destination","local","LOCAL"), intl=ev("destination","intl","INTERNATIONAL");
    List<AttributeDeclaration> as=Arrays.asList(integer("weight",1,30),bool("fragile"),en("destination",local,intl));
    List<ZoneSpec> zs=Arrays.asList(zone("Standard"),zone("Heavy"),zone("Express"),zone("Special"));
    Expression w=Expression.attribute("weight"), d=Expression.attribute("destination"), f=Expression.attribute("fragile");
    Expression notFragile=Expression.not(f);
    List<RuleSpec> rs=Arrays.asList(
      rule("R1",Expression.logical(LogicalOperator.AND,Expression.logical(LogicalOperator.AND,Expression.compare(ComparisonOperator.LE,w,Expression.integer(10)),Expression.compare(ComparisonOperator.EQ,d,Expression.enumLiteral(local))),notFragile),"Standard"),
      rule("R2",Expression.logical(LogicalOperator.AND,Expression.logical(LogicalOperator.AND,Expression.compare(ComparisonOperator.GT,w,Expression.integer(10)),Expression.compare(ComparisonOperator.EQ,d,Expression.enumLiteral(local))),notFragile),"Heavy"),
      rule("R3",Expression.logical(LogicalOperator.AND,Expression.compare(ComparisonOperator.EQ,d,Expression.enumLiteral(intl)),notFragile),"Express"),
      rule("R4",f,"Special"));
    return system("distribution",as,zs,rs);
  }
  public static void main(String[] args) {
    EnumValueSpec local=ev("dest","local","LOCAL"), intl=ev("dest","intl","INTERNATIONAL");
    SortingSystemSnapshot s=base();
    test("valid complete assignment",()->yes(baseAssignment(s,8,false,local).values().size()==3));
    test("missing assignment attribute rejected",()->rejects(()->assignment(s,"weight",AssignedValue.integer(8),"fragile",AssignedValue.bool(false))));
    test("unknown assignment attribute rejected",()->rejects(()->assignment(s,"weight",AssignedValue.integer(8),"fragile",AssignedValue.bool(false),"dest",AssignedValue.enumeration(local),"x",AssignedValue.bool(true))));
    test("unknown ID replacing required attribute rejected",()->rejects(()->assignment(s,"weight",AssignedValue.integer(8),"fragile",AssignedValue.bool(false),"rogue",AssignedValue.enumeration(local))));
    test("incompatible assignment type rejected",()->rejects(()->assignment(s,"weight",AssignedValue.bool(true),"fragile",AssignedValue.bool(false),"dest",AssignedValue.enumeration(local))));
    test("integer outside declared domain rejected",()->rejects(()->assignment(s,"weight",AssignedValue.integer(31),"fragile",AssignedValue.bool(false),"dest",AssignedValue.enumeration(local))));
    test("foreign enum declaration rejected",()->rejects(()->assignment(s,"weight",AssignedValue.integer(8),"fragile",AssignedValue.bool(false),"dest",AssignedValue.enumeration(ev("other","local","LOCAL")))));
    test("enum value not in domain rejected",()->rejects(()->assignment(s,"weight",AssignedValue.integer(8),"fragile",AssignedValue.bool(false),"dest",AssignedValue.enumeration(ev("dest","missing","LOCAL")))));
    test("assignment takes defensive copy and exposes immutable map",()->{Map<String,AssignedValue> m=new LinkedHashMap<>();m.put("weight",AssignedValue.integer(8));m.put("fragile",AssignedValue.bool(false));m.put("dest",AssignedValue.enumeration(local));Assignment a=new Assignment(s,m);m.clear();eq(a.values().size(),3);immutable(()->a.values().clear());});
    test("enum value semantic equality uses declaration and value ids",()->yes(AssignedValue.enumeration(local).equals(AssignedValue.enumeration(ev("dest","local","renamed")))&&!AssignedValue.enumeration(local).equals(AssignedValue.enumeration(ev("other","local","LOCAL")))));

    test("unit domain enumerates once",()->{SortingSystemSnapshot q=system("u",Arrays.asList(integer("x",4,4)),Arrays.asList(zone("z")),Collections.emptyList());Iterator<Assignment> it=new DomainEnumerator(q).iterator();eq(it.next().value("x").integerValue(),4L);yes(!it.hasNext());});
    test("negative interval ascends",()->{SortingSystemSnapshot q=system("n",Arrays.asList(integer("x",-2,1)),Arrays.asList(zone("z")),Collections.emptyList());List<Long> got=new ArrayList<>();for(Assignment a:new DomainEnumerator(q))got.add(a.value("x").integerValue());eq(got,Arrays.asList(-2L,-1L,0L,1L));});
    test("mixed product order count and no duplicates",()->{SortingSystemSnapshot q=system("mix",Arrays.asList(integer("i",-1,0),bool("b"),en("e",ev("e","vA","A"),ev("e","vB","B"))),Arrays.asList(zone("z")),Collections.emptyList());List<String> got=new ArrayList<>();for(Assignment a:new DomainEnumerator(q))got.add(sig(a,q.attributes()));eq(got.size(),8);eq(new HashSet<>(got).size(),8);eq(got,Arrays.asList("-1|false|vA|","-1|false|vB|","-1|true|vA|","-1|true|vB|","0|false|vA|","0|false|vB|","0|true|vA|","0|true|vB|"));});
    test("boolean domain order false then true",()->{SortingSystemSnapshot q=system("boolsys",Arrays.asList(bool("b")),Arrays.asList(zone("z")),Collections.emptyList());Iterator<Assignment> it=new DomainEnumerator(q).iterator();yes(!it.next().value("b").booleanValue());yes(it.next().value("b").booleanValue());yes(!it.hasNext());});
    test("independent iterators and immutable prior assignments",()->{SortingSystemSnapshot q=system("ind",Arrays.asList(integer("x",1,2)),Arrays.asList(zone("z")),Collections.emptyList());DomainEnumerator e=new DomainEnumerator(q);Iterator<Assignment>a=e.iterator(),b=e.iterator();Assignment first=a.next();eq(a.next().value("x").integerValue(),2L);eq(first.value("x").integerValue(),1L);eq(b.next().value("x").integerValue(),1L);});
    test("iterator exhaustion and next rejection",()->{SortingSystemSnapshot q=system("end",Arrays.asList(bool("b")),Arrays.asList(zone("z")),Collections.emptyList());Iterator<Assignment> it=new DomainEnumerator(q).iterator();it.next();it.next();yes(!it.hasNext());try{it.next();throw new AssertionError("next after end");}catch(NoSuchElementException expected){}});
    test("integer maximum boundary does not overflow",()->{SortingSystemSnapshot q=system("edge",Arrays.asList(integer("x",Long.MAX_VALUE-1,Long.MAX_VALUE)),Arrays.asList(zone("z")),Collections.emptyList());Iterator<Assignment> it=new DomainEnumerator(q).iterator();eq(it.next().value("x").integerValue(),Long.MAX_VALUE-1);eq(it.next().value("x").integerValue(),Long.MAX_VALUE);yes(!it.hasNext());});
    test("first tuples work when product cardinality exceeds long",()->{SortingSystemSnapshot q=system("big",Arrays.asList(integer("a",Long.MIN_VALUE,Long.MAX_VALUE),integer("b",Long.MIN_VALUE,Long.MAX_VALUE)),Arrays.asList(zone("z")),Collections.emptyList());yes(q.universeCardinality().compareTo(BigInteger.valueOf(Long.MAX_VALUE))>0);Iterator<Assignment>it=new DomainEnumerator(q).iterator();eq(it.next().value("b").integerValue(),Long.MIN_VALUE);eq(it.next().value("b").integerValue(),Long.MIN_VALUE+1);});

    Assignment mid=assignment(s,"weight",AssignedValue.integer(5),"fragile",AssignedValue.bool(false),"dest",AssignedValue.enumeration(local));
    test("all integer comparison operators true and false",()->{long[][] truePairs={{5,5},{5,4},{6,5},{5,5},{4,5},{5,5}};long[][] falsePairs={{5,4},{5,5},{5,5},{4,5},{5,5},{6,5}};ComparisonOperator[] ops=ComparisonOperator.values();for(int i=0;i<ops.length;i++){yes(ExpressionEvaluator.evaluateBoolean(s,Expression.compare(ops[i],Expression.integer(truePairs[i][0]),Expression.integer(truePairs[i][1])),mid));yes(!ExpressionEvaluator.evaluateBoolean(s,Expression.compare(ops[i],Expression.integer(falsePairs[i][0]),Expression.integer(falsePairs[i][1])),mid));}});
    test("attribute refs and integer literals evaluate",()->{eq(ExpressionEvaluator.evaluate(s,Expression.attribute("weight"),mid).integerValue(),5L);eq(ExpressionEvaluator.evaluate(s,Expression.integer(99),mid).integerValue(),99L);});
    test("boolean and enum literals evaluate nominally",()->{yes(!ExpressionEvaluator.evaluate(s,Expression.bool(false),mid).booleanValue());yes(ExpressionEvaluator.evaluate(s,Expression.enumLiteral(local),mid).enumValue().id().equals("local"));});
    test("AND OR NOT nested expression evaluation",()->{Expression nested=Expression.not(Expression.logical(LogicalOperator.AND,Expression.bool(false),Expression.logical(LogicalOperator.OR,Expression.bool(false),Expression.bool(false))));yes(ExpressionEvaluator.evaluateBoolean(s,nested,mid));yes(ExpressionEvaluator.evaluateBoolean(s,Expression.logical(LogicalOperator.OR,Expression.bool(true),Expression.attribute("unknown")),mid));yes(!ExpressionEvaluator.evaluateBoolean(s,Expression.logical(LogicalOperator.AND,Expression.bool(false),Expression.attribute("unknown")),mid));});
    test("short circuit skips unreachable invalid attribute",()->{yes(ExpressionEvaluator.evaluateBoolean(s,Expression.logical(LogicalOperator.AND,Expression.bool(false),Expression.attribute("not-in-assignment")),mid)==false);yes(ExpressionEvaluator.evaluateBoolean(s,Expression.logical(LogicalOperator.OR,Expression.bool(true),Expression.attribute("not-in-assignment")),mid));});
    test("extreme integer comparisons avoid subtraction overflow",()->{Expression lo=Expression.integer(Long.MIN_VALUE),hi=Expression.integer(Long.MAX_VALUE);yes(ExpressionEvaluator.evaluateBoolean(s,Expression.compare(ComparisonOperator.LT,lo,hi),mid));yes(ExpressionEvaluator.evaluateBoolean(s,Expression.compare(ComparisonOperator.GT,hi,lo),mid));yes(!ExpressionEvaluator.evaluateBoolean(s,Expression.compare(ComparisonOperator.GE,lo,hi),mid));});
    test("out of domain integer literal stays evaluable",()->{yes(ExpressionEvaluator.evaluateBoolean(s,Expression.compare(ComparisonOperator.LT,Expression.attribute("weight"),Expression.integer(Long.MAX_VALUE)),mid));});
    test("enum equality is nominal by declaration and value identity",()->{yes(ExpressionEvaluator.evaluateBoolean(s,Expression.compare(ComparisonOperator.EQ,Expression.enumLiteral(local),Expression.enumLiteral(ev("dest","local","renamed"))),mid));yes(!ExpressionEvaluator.evaluateBoolean(s,Expression.compare(ComparisonOperator.EQ,Expression.enumLiteral(local),Expression.enumLiteral(ev("other","local","LOCAL"))),mid));});

    test("no matched rule yields no zones",()->{SortingSystemSnapshot q=system("none",Arrays.asList(bool("b")),Arrays.asList(zone("z")),Arrays.asList(rule("r",Expression.attribute("b"),"z")));ClassificationResult r=AssignmentClassifier.classify(q,assignment(q,"b",AssignedValue.bool(false)));yes(r.matchedRules().isEmpty()&&r.destinationZoneIds().isEmpty());});
    test("one matched rule",()->{SortingSystemSnapshot q=system("one",Arrays.asList(bool("b")),Arrays.asList(zone("z")),Arrays.asList(rule("r",Expression.attribute("b"),"z")));ClassificationResult r=AssignmentClassifier.classify(q,assignment(q,"b",AssignedValue.bool(true)));eq(r.matchedRules().size(),1);eq(r.destinationZoneIds(),Arrays.asList("z"));});
    test("multiple matched rules same zone deduplicated",()->{SortingSystemSnapshot q=system("same",Arrays.asList(bool("b")),Arrays.asList(zone("z")),Arrays.asList(rule("r1",Expression.bool(true),"z"),rule("r2",Expression.attribute("b"),"z")));ClassificationResult r=AssignmentClassifier.classify(q,assignment(q,"b",AssignedValue.bool(true)));eq(r.matchedRules().size(),2);eq(r.matchedRules().get(0).id(),"r1");eq(r.matchedRules().get(1).id(),"r2");eq(r.destinationZoneIds(),Arrays.asList("z"));});
    test("multiple destinations preserve deterministic first-seen order",()->{SortingSystemSnapshot q=system("diff",Arrays.asList(bool("flag")),Arrays.asList(zone("a"),zone("b")),Arrays.asList(rule("r1",Expression.bool(true),"b"),rule("r2",Expression.bool(true),"a"),rule("r3",Expression.bool(true),"b")));ClassificationResult r=AssignmentClassifier.classify(q,assignment(q,"flag",AssignedValue.bool(true)));eq(r.destinationZoneIds(),Arrays.asList("b","a"));eq(r.matchedRules().size(),3);});
    test("zero-rule system classifies empty",()->{SortingSystemSnapshot q=system("zero",Arrays.asList(bool("b")),Arrays.asList(zone("z")),Collections.emptyList());ClassificationResult r=AssignmentClassifier.classify(q,assignment(q,"b",AssignedValue.bool(false)));yes(r.matchedRules().isEmpty()&&r.destinationZoneIds().isEmpty());});
    test("classification result is insulated from input mutations",()->{List<RuleSpec> rs=new ArrayList<>(Arrays.asList(rule("r",Expression.bool(true),"z")));List<String> zs=new ArrayList<>(Arrays.asList("z"));ClassificationResult r=new ClassificationResult(rs,zs);rs.clear();zs.clear();eq(r.matchedRules().size(),1);eq(r.destinationZoneIds(),Arrays.asList("z"));immutable(()->r.matchedRules().clear());immutable(()->r.destinationZoneIds().clear());});
    test("classify rejects assignment from another snapshot",()->{SortingSystemSnapshot q=system("other",Arrays.asList(bool("b")),Arrays.asList(zone("z")),Collections.emptyList());rejects(()->AssignmentClassifier.classify(q,assignment(system("different",Arrays.asList(bool("b")),Arrays.asList(zone("z")),Collections.emptyList()),"b",AssignedValue.bool(false))));});

    test("TestSystem equivalent classifies both boolean rules without priority",()->{SortingSystemSnapshot ts=system("testSystem",Arrays.asList(bool("fragile")),Arrays.asList(zone("Standard"),zone("Special")),Arrays.asList(rule("R1",Expression.attribute("fragile"),"Special"),rule("R2",Expression.bool(true),"Standard")));ClassificationResult plain=AssignmentClassifier.classify(ts,assignment(ts,"fragile",AssignedValue.bool(false)));eq(plain.destinationZoneIds(),Arrays.asList("Standard"));ClassificationResult fragile=AssignmentClassifier.classify(ts,assignment(ts,"fragile",AssignedValue.bool(true)));eq(fragile.matchedRules().size(),2);eq(fragile.destinationZoneIds(),Arrays.asList("Special","Standard"));});
    test("DistributionCenter expected classifications from confirmed fixture rules",()->{SortingSystemSnapshot dc=distributionCenter();EnumValueSpec dLocal=ev("destination","local","LOCAL"),dIntl=ev("destination","intl","INTERNATIONAL");String[][] cases={{"Standard","8","false","LOCAL"},{"Heavy","15","false","LOCAL"},{"Express","8","false","INTERNATIONAL"},{"Special","8","true","LOCAL"},{"Special","15","true","INTERNATIONAL"}};for(String[] c:cases){EnumValueSpec dest=c[3].equals("LOCAL")?dLocal:dIntl;Assignment a=assignment(dc,"weight",AssignedValue.integer(Long.parseLong(c[1])),"fragile",AssignedValue.bool(Boolean.parseBoolean(c[2])),"destination",AssignedValue.enumeration(dest));ClassificationResult r=AssignmentClassifier.classify(dc,a);eq(r.destinationZoneIds(),Arrays.asList(c[0]));}});
    System.out.println("TOTAL="+(passed+failed)+" PASSED="+passed+" FAILED="+failed);
    if(failed>0)System.exit(1);
  }
}

import AustrianLawLean.BKUVG.Beitraege
import AustrianLawLean.ASVG.Angehoerige123

/-!
# Beamten-Kranken- und Unfallversicherung: Mitversicherte Angehörige und Zusatzbeitrag (§ 56, § 20b B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 56 (`NOR40275120`), § 20b (`NOR40275116`). Eine kundgemachte künftige Fassung gibt es nicht (Liste zum 1. Jänner 2030 abgefragt).

Zitate:
* **§ 56 Abs 1 Satz 1:** „Angehörige haben Anspruch auf die Leistungen, wenn sie ihren gewöhnlichen Aufenthalt im Inland haben und weder nach den Vorschriften dieses Bundesgesetzes noch nach anderer gesetzlicher
  Vorschrift krankenversichert sind und für sie auch seitens einer Krankenfürsorgeeinrichtung eines öffentlich-rechtlichen Dienstgebers Krankenfürsorge nicht vorgesehen ist.“
* **§ 56 Abs 2 Z 1, 2, 5, 6:** „der/die Ehegatte/Ehegattin oder eingetragene Partner/Partnerin;“ „die Kinder und die Wahlkinder;“ „die Stiefkinder und Enkel, wenn sie mit dem Versicherten ständig in Hausgemeinschaft leben;“
  „die Pflegekinder, wenn sie vom Versicherten unentgeltlich verpflegt werden oder das Pflegeverhältnis auf einer behördlichen Bewilligung beruht.“
* **§ 56 Abs 3:** „Kinder und Enkel (Abs. 2 Z. 2 bis 6) gelten als Angehörige bis zur Vollendung des 18. Lebensjahres. Nach diesem Zeitpunkt gelten sie als Angehörige, wenn und solange sie 1. sich in einer Schul- oder
  Berufsausbildung befinden, die ihre Arbeitskraft überwiegend beansprucht, längstens bis zur Vollendung des 27. Lebensjahres; […] 2. seit der Vollendung des 18. Lebensjahres oder seit dem Ablauf des in Z. 1 genannten Zeitraumes
  a) infolge Krankheit oder Gebrechens erwerbsunfähig sind oder b) erwerbslos sind; 3. an einem Programm der Europäischen Union zur Förderung der Mobilität junger Menschen teilnehmen, längstens bis zur Vollendung des 27. Lebensjahres.
  Die Angehörigeneigenschaft bleibt in den Fällen der Z 2 lit. b längstens für die Dauer von 24 Monaten ab den in Z 2 genannten Zeitpunkten gewahrt.“
* **§ 56 Abs 6 Satz 1:** „Als Angehörige/r gilt jeweils auch eine Person aus dem Kreis der Eltern, Wahl-, Stief- und Pflegeeltern, der Kinder, Wahl-, Stief- und Pflegekinder, der Enkel oder der Geschwister des/der Versicherten oder eine mit dem/der
  Versicherten nicht verwandte Person, die seit mindestens zehn Monaten mit ihm/ihr in Hausgemeinschaft lebt und a) sich der Erziehung eines oder mehrerer im gemeinsamen Haushalt lebender Kinder nach Abs. 3 erster Satz widmet, oder b) seit dieser
  Zeit unentgeltlich den Haushalt führt, wenn ein/e im gemeinsamen Haushalt lebende/r arbeitsfähige/r Ehegatte/Ehegattin oder eingetragene/r Partner/in nicht vorhanden ist.“
* **§ 56 Abs 8:** „Als Angehörige gelten auch die Eltern (Wahl-, Stief- und Pflegeeltern) des (der) Versicherten, wenn sie mit ihm (ihr) in Hausgemeinschaft leben und von ihm (ihr) ganz oder überwiegend erhalten werden.“
* **§ 20b Abs 1:** „Für Angehörige (§ 56) ist ein Zusatzbeitrag im Ausmaß von 3,4% der für den Versicherten (die Versicherte) heranzuziehenden Beitragsgrundlage (des Ruhegenusses bzw. der Pension) zu leisten. Der Zusatzbeitrag entfällt zur
  Gänze auf den (die) Versicherte(n).“
* **§ 20b Abs 3:** „Kein Zusatzbeitrag nach Abs. 1 ist einzuheben 1. für Personen nach § 56 Abs. 2 Z 2 bis 6 sowie Abs. 3 und 6a; 2. wenn und solange sich der (die) Angehörige der Erziehung eines oder mehrerer im gemeinsamen Haushalt lebender Kinder nach
  § 56 Abs. 3 erster Satz widmet oder durch mindestens vier Jahre hindurch der Kindererziehung gewidmet hat; 3. wenn und solange der (die) Angehörige Anspruch auf Pflegegeld zumindest in Höhe der Stufe 3 nach § 5 des Bundespflegegeldgesetzes oder nach
  den Bestimmungen der Landespflegegeldgesetze hat.“

* **§ 56 Abs 4:** „auch dann als Angehörige, wenn sie sich im Ausland in einer Schul- oder Berufsausbildung befinden; dies gilt auch bei nur vorübergehendem Aufenthalt im Inland.“
* **§ 56 Abs 10:** „gilt nicht als Angehöriger, wenn sie im Ausland eine Erwerbstätigkeit ausübt, die, würde sie im Inland ausgeübt werden, nach den Bestimmungen dieses oder eines anderen Bundesgesetzes die Versicherungspflicht in der Krankenversicherung begründet, oder eine Pension auf Grund dieser Erwerbstätigkeit bezieht;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-KUVG §56" --gericht Justiz` (3 Treffer; beim VwGH 0 Treffer).
* **OGH RS0086022 (ECLI:AT:OGH0002:1990:RS0086022):** »Das B-KUVG räumt den Angehörigen eines Versicherten durchgehend einen eigenen Anspruch auf Leistungen der Krankenversicherung ein.« Das Modell prüft deshalb die
  Voraussetzungen in der Person des Angehörigen (`anspruch`), nicht beim Versicherten.
* **OGH RS0134061 (10 ObS 3/22x):** betrifft den Vorrang des Anspruchs des Angehörigen bei Konkurrenz mit einem eigenständigen Sachleistungsanspruch in einem anderen Mitgliedstaat (Unionsrecht); nicht modelliert.

## Befunde

* **Ein Kind in Ausbildung im Ausland bleibt Angehöriger (`bkuvg_ausbildung_im_ausland`):** § 56 Abs 4 hebt das Aufenthaltserfordernis in den Altersgrenzen des Abs 3 Z 1 auf.
* **Die Ausnahmen des Abs 9 und 10 gehen dem Anspruch vor (`bkuvg_ausschluesse_gehen_vor`).**
* **Die Eigenschaft als Angehöriger hängt am eigenen Krankenschutz (`eigener_schutz_geht_vor`):** Wer anderweitig krankenversichert ist, hat nach § 56 Abs 1 keinen Anspruch als Angehöriger.
* **Kinder bei der Ausbildung: 27 ist die Grenze (`ausbildung_endet_mit_27`):** Wer das 18. Lebensjahr vollendet hat, gilt in der Ausbildung nur bis zur Vollendung des 27. Lebensjahres als Angehöriger; anderen Gründen (Erwerbsunfähigkeit) setzt das Gesetz keine Altersgrenze.
* **Kinder zahlen keinen Zusatzbeitrag (`kinder_nie_zusatzbeitrag`):** § 20b Abs 3 Z 1 nimmt Kinder, Stiefkinder, Enkel und Pflegekinder aus. Die Ehegattin oder der Ehegatte zahlt 3,4 %, wenn weder Kindererziehung noch Pflegegeld ab Stufe 3 vorliegt (`ehegatte_zahlt_ohne_befreiung`, `befreiung_erziehung_oder_pflegegeld`).
* **Der Zusatzbeitrag wächst mit dem Bezug, aber nicht über die Höchstbeitragsgrundlage hinaus (`zusatzbeitrag_monoton`, `zusatzbeitrag_ueber_hoechstgrundlage_gleich`).**

Als „ausgewiesen“ gekennzeichnete Befunde entfalten nur die Definition (`decide` oder Umformung der Definition); sie sind keine zusätzliche Aussage über das Gesetz. Die Beispiele rechnen Zahlen vor.

**Annahmen und Lesarten:**
* Die Ausbildungsvoraussetzungen des § 56 Abs 3 Z 1 samt Studienförderungsbedingung (Familienbeihilfe oder ernsthaftes, zielstrebiges Studium) sind ein einziger Parameter (`ausbildungAnerkannt`).
* Abs 9 gilt für Ehegatten und Personen nach Abs 6 bis 8 (nicht für Kinder), Abs 10 für alle Angehörigen.
* Die pflegende Person (Abs 6a) erfüllt neben den dortigen Voraussetzungen die des Abs 1.
* „Längstens für die Dauer von 24 Monaten“ (Abs 3 letzter Satz) liest das Modell so: Die Angehörigeneigenschaft Erwerbsloser besteht, solange weniger als 24 Monate seit dem Zeitpunkt nach Z 2 vergangen sind (`monateSeit`).
* Die Beitragsgrundlage des Zusatzbeitrags nimmt das Modell als monatlichen Bezug des Versicherten, gedeckelt nach § 19 Abs 6; die Rundung auf Cent ist kaufmännisch (Lesart; § 20b Abs 2 verweist auf die Vorschriften der Pflichtversicherung).
* Bei Abs 6 prüft das Modell die zehn Monate Hausgemeinschaft und die beiden Alternativen (Erziehung oder Haushaltsführung); dass nur eine einzige Person Angehörige nach Abs 6 sein kann, ist Parameter (`einzigePersonNachAbs6`).

## Nicht modelliert

* Welche Berufsgruppen unter Abs 9 lit a bis f fallen: Eingabe `abs9Ausschluss` (Verweise auf § 5 Abs 1 und § 4 Abs 2 Z 2 GSVG und das FSVG).
* Fortdauer des Anspruchs nach dem Ende der Versicherung (§ 55), Eintreibung des Zusatzbeitrags (§ 20b Abs 2), Verzicht bei sozialer Schutzbedürftigkeit (§ 20b Abs 4).

## Mutationsprüfung

132 gültige Mutanten, 130 getötet. Zwei Überlebende vertauschen die Glieder eines Oder
(`aufenthaltAnzunehmen`, `hausgemeinschaftBesteht`) und sind gleichbedeutend; die Mutanten in `zusatzbeitrag` tötet das Beispiel mit 30 000,00 Euro Bezug.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56, 20b B-KUVG (Angehörige, Zusatzbeitrag der Ehegatten) | `bkuvg_ausschluesse_gehen_vor`, `bkuvg_ausbildung_im_ausland`, `eigener_schutz_geht_vor`, `ausbildung_endet_mit_27`, `kinder_nie_zusatzbeitrag`, `ehegatte_zahlt_ohne_befreiung`, `befreiung_erziehung_oder_pflegegeld`, `zusatzbeitrag_monoton`

namespace AustrianLawLean.BKUVG.Angehoerige

open AustrianLawLean.BKUVG.Beitraege
open AustrianLawLean.Grundlagen.Wertung

/-- Das Verhältnis zum Versicherten nach § 56 Abs 2, 6 und 8 (soweit modelliert). -/
inductive Verhaeltnis where
  /-- Ehegatte oder eingetragener Partner (§ 56 Abs 2 Z 1). -/
  | ehegatte
  /-- Kind oder Wahlkind (§ 56 Abs 2 Z 2). -/
  | kind
  /-- Stiefkind oder Enkel, nur bei ständiger Hausgemeinschaft (§ 56 Abs 2 Z 5). -/
  | stiefkindOderEnkel
  /-- Pflegekind, nur bei unentgeltlicher Verpflegung oder behördlicher Bewilligung (§ 56 Abs 2 Z 6). -/
  | pflegekind
  /-- Eine Person nach § 56 Abs 6 (Verwandte oder Nichtverwandte mit mindestens zehn Monaten Hausgemeinschaft). -/
  | personNachAbs6
  /-- Eltern, Wahl-, Stief- oder Pflegeeltern, mit Hausgemeinschaft und überwiegender Erhaltung (§ 56 Abs 8). -/
  | elternNachAbs8
  /-- Früherer Ehegatte oder eingetragener Partner, dem als Folge von Nichtigerklärung, Aufhebung, Scheidung oder Auflösung Unterhalt zu leisten ist (§ 56 Abs 7). -/
  | frueherEhegatte (unterhaltZuLeisten : Bool)
  /-- Pflegende Person (§ 56 Abs 6a): Verhältnis, Pflegegeldstufe, ganz überwiegende Beanspruchung, nicht erwerbsmäßig, häuslich. -/
  | pflegendeNachAbs6a (verhaeltnis : ASVG.Angehoerige123.Pflegeverhaeltnis) (stufe : Nat) (ganzUeberwiegend nichtErwerbsmaessig haeuslich : Bool)
  deriving DecidableEq, Repr

/-- Sachverhalt eines möglichen Angehörigen (Eingabe des Aufrufers). -/
structure Sachverhalt where
  /-- Verhältnis zum Versicherten. -/
  verhaeltnis : Verhaeltnis
  /-- Vollendete Lebensjahre des Angehörigen. -/
  alter : Nat := 0
  /-- Gewöhnlicher Aufenthalt im Inland (§ 56 Abs 1; die Fiktion des Satzes 2 für Auslandsaufenthalte im Dienstauftrag ist Parameter des Aufrufers). -/
  aufenthaltInland : Bool := true
  /-- Der Angehörige ist nach diesem oder einem anderen Gesetz krankenversichert oder hat Krankenfürsorge einer Einrichtung eines öffentlich-rechtlichen Dienstgebers (§ 56 Abs 1). -/
  eigenerKrankenschutz : Bool := false
  /-- Ständige Hausgemeinschaft mit dem Versicherten (Abs 2 Z 5, Abs 8; für Abs 6 siehe `hausgemeinschaftMonate`). -/
  hausgemeinschaft : Bool := false
  /-- Pflegekind: unentgeltlich verpflegt oder behördliche Bewilligung (Abs 2 Z 6). -/
  pflegekindVoraussetzung : Bool := false
  /-- Eltern: ganz oder überwiegend vom Versicherten erhalten (Abs 8). -/
  ueberwiegendErhalten : Bool := false
  /-- Monate der Hausgemeinschaft mit dem Versicherten (Abs 6). -/
  hausgemeinschaftMonate : Nat := 0
  /-- Abs 6 lit a: widmet sich der Erziehung von im gemeinsamen Haushalt lebenden Kindern unter 18. -/
  erziehung : Bool := false
  /-- Abs 6 lit b: führt seit Beginn der Hausgemeinschaft unentgeltlich den Haushalt, ohne dass ein arbeitsfähiger Ehegatte im Haushalt lebt. -/
  haushaltsfuehrung : Bool := false
  /-- Abs 6 letzter Satz: Angehörige aus diesen Gründen kann nur eine einzige Person sein. -/
  einzigePersonNachAbs6 : Bool := true
  /-- Abs 3 Z 1 samt Studienförderungsbedingung: Schul- oder Berufsausbildung, die die Arbeitskraft überwiegend beansprucht. -/
  ausbildungAnerkannt : Bool := false
  /-- Abs 3 Z 2 lit a: seit dem 18. Lebensjahr oder dem Ablauf des Zeitraums nach Z 1 infolge Krankheit oder Gebrechens erwerbsunfähig. -/
  erwerbsunfaehig : Bool := false
  /-- Abs 3 Z 2 lit b: erwerbslos. -/
  erwerbslos : Bool := false
  /-- Monate seit dem Zeitpunkt nach Abs 3 Z 2 (Vollendung des 18. Lebensjahres oder Ende der Ausbildung), für die 24-Monate-Grenze der Erwerbslosigkeit. -/
  monateSeit : Nat := 0
  /-- Abs 3 Z 3: Teilnahme an einem Programm der Europäischen Union zur Förderung der Mobilität junger Menschen. -/
  euMobilitaet : Bool := false
  /-- Abs 4: Kind oder Enkel befindet sich im Ausland in einer Schul- oder Berufsausbildung. -/
  ausbildungImAusland : Bool
  /-- Abs 9: Die Person gehört zu einer der dort genannten Gruppen (lit a bis f). -/
  abs9Ausschluss : Wertung
  /-- Abs 10: Erwerbstätigkeit im Ausland, die im Inland versicherungspflichtig wäre, Pension daraus oder dasselbe bei einer internationalen Organisation. -/
  auslandsErwerbAbs10 : Wertung

/-- Gründe, aus denen jemand kein Angehöriger mit Anspruch ist. -/
inductive Grund where
  /-- Kein gewöhnlicher Aufenthalt im Inland (§ 56 Abs 1). -/
  | aufenthaltAusland
  /-- Eigener Krankenschutz oder Krankenfürsorge (§ 56 Abs 1). -/
  | eigenerKrankenschutz
  /-- Altersgrenze des Abs 3 überschritten und kein Verlängerungsgrund erfüllt. -/
  | altersgrenze
  /-- Eine Voraussetzung des Verhältnisses nach Abs 2, 6, 6a, 7 oder 8 fehlt (Hausgemeinschaft, Verpflegung, Erhaltung, zehn Monate, Unterhalt, Pflege). -/
  | voraussetzungFehlt
  /-- Gehört zu einer Gruppe nach Abs 9. -/
  | ausschlussAbs9
  /-- Erwerbstätigkeit oder Pension im Ausland nach Abs 10. -/
  | ausschlussAbs10
  deriving DecidableEq, Repr

/-- Ergebnis: Angehöriger mit Anspruch oder nicht, mit dem Grund. -/
inductive Ergebnis where
  /-- Die Person gilt als Angehöriger mit Anspruch nach § 56 (soweit modelliert). -/
  | angehoeriger
  /-- Die Person ist nicht anspruchsberechtigt; der Grund ist genannt. -/
  | keinAngehoeriger (grund : Grund)
  /-- Ob Abs 9 oder 10 ausschließt, ist nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 56 Abs 3: Kinder und Enkel gelten bis zur Vollendung des 18. Lebensjahres als Angehörige; danach in der Ausbildung bis zur Vollendung des 27. Lebensjahres, bei Erwerbsunfähigkeit
    ohne Altersgrenze, bei Erwerbslosigkeit während 24 Monaten und bei Teilnahme an einem EU-Mobilitätsprogramm bis zur Vollendung des 27. Lebensjahres. -/
def kindAltersregel (s : Sachverhalt) : Bool :=
  decide (s.alter < 18) ||
  (decide (s.alter < 27) && (s.ausbildungAnerkannt || s.euMobilitaet)) ||
  s.erwerbsunfaehig ||
  (s.erwerbslos && decide (s.monateSeit < 24))

/-- Gilt § 56 Abs 4: Kind oder Enkel in Ausbildung im Ausland innerhalb der Altersgrenze des Abs 3 Z 1. -/
def auslandsausbildungGilt (s : Sachverhalt) : Bool :=
  (s.verhaeltnis == .kind || s.verhaeltnis == .stiefkindOderEnkel || s.verhaeltnis == .pflegekind) &&
  s.ausbildungImAusland && s.ausbildungAnerkannt && decide (s.alter < 27)

/-- Die Prüfung nach Abs 1 bis 3, 4, 6, 6a, 7 und 8 ohne die Ausschlüsse der Abs 9 und 10. -/
def grundanspruch (s : Sachverhalt) : Ergebnis :=
  if s.aufenthaltInland = false && !auslandsausbildungGilt s then .keinAngehoeriger .aufenthaltAusland
  else if s.eigenerKrankenschutz = true then .keinAngehoeriger .eigenerKrankenschutz
  else match s.verhaeltnis with
    | .ehegatte => .angehoeriger
    | .kind => if kindAltersregel s then .angehoeriger else .keinAngehoeriger .altersgrenze
    | .stiefkindOderEnkel =>
        if s.hausgemeinschaft = false then .keinAngehoeriger .voraussetzungFehlt
        else if kindAltersregel s then .angehoeriger else .keinAngehoeriger .altersgrenze
    | .pflegekind =>
        if s.pflegekindVoraussetzung = false then .keinAngehoeriger .voraussetzungFehlt
        else if kindAltersregel s then .angehoeriger else .keinAngehoeriger .altersgrenze
    | .personNachAbs6 =>
        if decide (10 ≤ s.hausgemeinschaftMonate) && (s.erziehung || s.haushaltsfuehrung) && s.einzigePersonNachAbs6 then .angehoeriger
        else .keinAngehoeriger .voraussetzungFehlt
    | .elternNachAbs8 =>
        if s.hausgemeinschaft && s.ueberwiegendErhalten then .angehoeriger else .keinAngehoeriger .voraussetzungFehlt
    | .frueherEhegatte u => if u then .angehoeriger else .keinAngehoeriger .voraussetzungFehlt
    | .pflegendeNachAbs6a v st g n h =>
        if ASVG.Angehoerige123.pflegend v st (.ofBool g) (.ofBool n) (.ofBool h) = .ja then .angehoeriger else .keinAngehoeriger .voraussetzungFehlt

/-- Für welche Verhältnisse Abs 9 gilt (Abs 2 Z 1 und Abs 6 bis 8). -/
def abs9Anwendbar : Verhaeltnis → Bool
  | .kind => false
  | .stiefkindOderEnkel => false
  | .pflegekind => false
  | _ => true

/-- § 56 Abs 1 bis 4 und 6 bis 10: Hat die Person Anspruch als Angehöriger? Fest stehende Mängel gehen vor; dann die Ausschlüsse der Abs 9 (nur Ehegatten und Abs 6 bis 8) und 10; ist ein Ausschluss
    nicht geklärt, ist das Ergebnis offen. Den Übergangsschutz früherer Angehöriger (§§ 174, 217, 221 und Übergangsartikel) rechnet `BKUVG.UebergangAngehoerige.anspruchMitSchutz`.
    @key p56/abs1/satz1
    @key p56/abs2/satz1
    @key p56/abs2/z1
    @key p56/abs2/z2
    @key p56/abs2/z5
    @key p56/abs2/z6
    @key p56/abs3/satz1
    @key p56/abs3/satz2
    @key p56/abs3/z1/satz1
    @key p56/abs3/z2/satz1
    @key p56/abs3/z2/lita
    @key p56/abs3/z2/litb
    @key p56/abs3/z3
    @key p56/abs3/s1
    @key p56/abs4
    @key p56/abs6/satz1
    @key p56/abs6/lita
    @key p56/abs6/litb
    @key p56/abs6/s1/satz1
    @key p56/abs6/s1/satz3
    @key p56/abs6a/satz1
    @key p56/abs6a/satz2
    @key p56/abs7
    @key p56/abs8
    @key p56/abs9/satz1
    @key p56/abs10
    @nicht-modelliert p56/abs3/z1/lita: Familienbeihilfe bei Studienförderungseinrichtungen, Teil der Eingabe „Ausbildung anerkannt“
    @nicht-modelliert p56/abs3/z1/litb: ordentliches ernsthaftes Studium, Teil der Eingabe „Ausbildung anerkannt“
    @nicht-modelliert p56/abs9/lita: Berufsgruppe nach § 5 Abs 1 GSVG, Teil der Eingabe „Ausschluss Abs 9“
    @nicht-modelliert p56/abs9/litb: Gruppe nach § 4 Abs 2 Z 2 GSVG, Teil der Eingabe „Ausschluss Abs 9“
    @nicht-modelliert p56/abs9/litc: freiberuflich Selbständige nach dem FSVG, Teil der Eingabe „Ausschluss Abs 9“
    @nicht-modelliert p56/abs9/litd: Pension nach dem FSVG, Teil der Eingabe „Ausschluss Abs 9“
    @nicht-modelliert p56/abs9/lite: Notarversorgung, Teil der Eingabe „Ausschluss Abs 9“
    @nicht-modelliert p56/abs9/litf/satz1: Versorgungsleistung einer gesetzlichen Berufsvertretung, Teil der Eingabe „Ausschluss Abs 9“
    @nicht-modelliert p56/abs9/litf/satz2: besondere Pensionsleistungen nach dem FSVG als Versorgung, Teil der Eingabe „Ausschluss Abs 9“ -/
def anspruch (s : Sachverhalt) : Ergebnis :=
  match grundanspruch s with
  | .angehoeriger =>
    let a9 : Wertung := if abs9Anwendbar s.verhaeltnis then s.abs9Ausschluss else .nein
    if a9 = .ja then .keinAngehoeriger .ausschlussAbs9
    else if s.auslandsErwerbAbs10 = .ja then .keinAngehoeriger .ausschlussAbs10
    else if a9 = .offen || s.auslandsErwerbAbs10 = .offen then .offen
    else .angehoeriger
  | e => e

/-- § 56 Abs 1 Satz 2: Der gewöhnliche Aufenthalt im Inland gilt auch bei Aufenthalt im Ausland im Zusammenhang mit einem Dienstauftrag des Versicherten oder an dessen Wohnsitz im Grenzort.
    @key p56/abs1/satz2
    @key p56/abs1/z1
    @key p56/abs1/z2 -/
def aufenthaltAnzunehmen (inland dienstauftragImAusland grenzortWohnsitzDesVersicherten : Wertung) : Wertung :=
  Wertung.oder inland (Wertung.oder dienstauftragImAusland grenzortWohnsitzDesVersicherten)

/-- § 56 Abs 2 Schlussteil: Die ständige Hausgemeinschaft besteht fort bei vorübergehendem Aufenthalt, Ausbildung, Heilbehandlung oder Obsorge eines Dritten auf Kosten des Versicherten oder auf Anordnung.
    @key p56/abs2/s1 -/
def hausgemeinschaftBesteht (lebtImHaushalt voruebergehendOderAusbildungOderHeilbehandlung obsorgeDritter : Wertung) : Wertung :=
  ASVG.Angehoerige123.hausgemeinschaft lebtImHaushalt voruebergehendOderAusbildungOderHeilbehandlung obsorgeDritter

/-- § 56 Abs 2a: Stiefkinder sind die nicht von der Person abstammenden leiblichen Kinder des Ehegatten oder Partners; die Stiefkindschaft bleibt nach Auflösung der Ehe.
    @key p56/abs2a/satz1
    @key p56/abs2a/satz2 -/
def istStiefkind (leiblichesKindDesPartners abstammtVonVersicherten : Bool) : Bool := ASVG.Angehoerige123.stiefkind leiblichesKindDesPartners abstammtVonVersicherten

/-- § 56 Abs 5: Bei mehreren Krankenversicherungen werden die Leistungen nur einmal gewährt; zuständig ist der zuerst in Anspruch genommene Träger.
    @key p56/abs5/satz1
    @key p56/abs5/satz2 -/
def leistungspflichtig {α : Type} (inanspruchnahmen : List α) : Option α := ASVG.Angehoerige123.leistungspflichtig inanspruchnahmen

/-- § 56 Abs 6 letzter Teil: Die Angehörigeneigenschaft bleibt gewahrt, wenn die Person nicht mehr in der Lage ist, sich der Erziehung oder dem Haushalt zu widmen. Das Ergebnis ist die Eingabe
    `erziehung` oder `haushaltsfuehrung` der Prüfung.
    @key p56/abs6/s1/satz2 -/
def abs6Merkmal (widmet hatGewidmetUndNichtMehrInDerLage : Bool) : Bool := widmet || hatGewidmetUndNichtMehrInDerLage

/-- § 56 Abs 2 Z 6 und Abs 11: Pflegekind: unentgeltlich verpflegt oder behördlich bewilligt, oder gepflegt und erzogen, bis zum dritten Grad verwandt oder verschwägert und ständig in Hausgemeinschaft.
    @key p56/abs11/satz1
    @key p56/abs11/z1
    @key p56/abs11/z2 -/
def pflegekindVoraussetzungErfuellt (unentgeltlichVerpflegt behoerdlicheBewilligung gepflegtUndErzogen dritterGrad hausgemeinschaft : Bool) : Bool :=
  unentgeltlichVerpflegt || behoerdlicheBewilligung || (gepflegtUndErzogen && dritterGrad && hausgemeinschaft)

/-- Befund (ausgewiesen: entfaltet die Definition; OGH RS0086022 in Verbindung mit § 56 Abs 1): Wer anderweitig krankenversichert ist (und im Inland lebt), hat keinen Anspruch als Angehöriger, gleich in welchem Verhältnis. -/
theorem eigener_schutz_geht_vor (s : Sachverhalt) (h1 : s.aufenthaltInland = true) (h2 : s.eigenerKrankenschutz = true) :
    anspruch s = .keinAngehoeriger .eigenerKrankenschutz := by
  simp [anspruch, grundanspruch, h1, h2]

/-- Befund (ausgewiesen: entfaltet die Definition): Wer als Kind das 18. Lebensjahr vollendet hat, gilt in der Ausbildung nur bis zur Vollendung des 27. Lebensjahres als Angehöriger: Mit 27 Jahren und ohne anderen Grund
    (nicht erwerbsunfähig, nicht erwerbslos, kein EU-Programm) ist die Angehörigeneigenschaft weg. -/
theorem ausbildung_endet_mit_27 (s : Sachverhalt) (hv : s.verhaeltnis = .kind) (ha : 27 ≤ s.alter) (hi : s.aufenthaltInland = true)
    (hk : s.eigenerKrankenschutz = false) (he : s.erwerbsunfaehig = false) (hl : s.erwerbslos = false) :
    anspruch s = .keinAngehoeriger .altersgrenze := by
  have : kindAltersregel s = false := by
    unfold kindAltersregel
    have h1 : ¬ s.alter < 18 := by omega
    have h2 : ¬ s.alter < 27 := by omega
    simp [h1, h2, he, hl]
  simp [anspruch, grundanspruch, hv, hi, hk, this]

/-- Befund (ausgewiesen: entfaltet die Definition): Ein Kind unter 18 Jahren mit Aufenthalt im Inland und ohne eigenen Krankenschutz hat stets Anspruch (Nicht-Leerheit der Altersregel). -/
theorem kind_unter_18 (s : Sachverhalt) (hv : s.verhaeltnis = .kind) (ha : s.alter < 18) (hi : s.aufenthaltInland = true)
    (hk : s.eigenerKrankenschutz = false) (h10 : s.auslandsErwerbAbs10 = .nein) : anspruch s = .angehoeriger := by
  have : kindAltersregel s = true := by simp [kindAltersregel, ha]
  simp [anspruch, grundanspruch, abs9Anwendbar, hv, hi, hk, this, h10]

/-- § 20b Abs 3: Ist für diesen Angehörigen ein Zusatzbeitrag einzuheben? Nicht bei Kindern, Stiefkindern, Enkeln, Pflegekindern und pflegenden Personen nach § 56 Abs 6a (Z 1), nicht solange der Angehörige sich der Erziehung
    von Kindern im gemeinsamen Haushalt widmet oder dies vier Jahre lang getan hat (`erziehung`, Z 2), nicht bei Anspruch auf Pflegegeld ab Stufe 3 (Z 3). -/
def zusatzbeitragPflichtig (v : Verhaeltnis) (erziehung : Bool) (pflegegeldStufe : Nat) : Bool :=
  !(v == .kind || v == .stiefkindOderEnkel || v == .pflegekind || (match v with | .pflegendeNachAbs6a .. => true | _ => false)) && !erziehung && decide (pflegegeldStufe < 3)

/-- § 20b Abs 1: Der Zusatzbeitrag in Cent, 3,4 % der Beitragsgrundlage des Versicherten (Bezug je Beitragszeitraum, gedeckelt nach § 19 Abs 6), kaufmännisch gerundet (Lesart). -/
def zusatzbeitrag (hbgTag bezug : Nat) : Nat := rundeKaufm (beitragsgrundlage hbgTag beitragszeitraumTage bezug * 3400) 100000

/-- Befund (ausgewiesen: entfaltet die Definition): Für Kinder, Stiefkinder, Enkel und Pflegekinder ist nie ein Zusatzbeitrag einzuheben (§ 20b Abs 3 Z 1). -/
theorem kinder_nie_zusatzbeitrag (v : Verhaeltnis) (h : v = .kind ∨ v = .stiefkindOderEnkel ∨ v = .pflegekind) (e : Bool) (st : Nat) :
    zusatzbeitragPflichtig v e st = false := by
  rcases h with h | h | h <;> simp [zusatzbeitragPflichtig, h]

/-- Befund (Nicht-Leerheit): Ehegatte ohne Kindererziehung und ohne Pflegegeld zahlt den Zusatzbeitrag. -/
theorem ehegatte_zahlt_ohne_befreiung : zusatzbeitragPflichtig .ehegatte false 0 = true ∧ zusatzbeitragPflichtig .ehegatte false 2 = true := by
  decide

/-- Befund (ausgewiesen: entfaltet die Definition): Kindererziehung oder Pflegegeld ab Stufe 3 befreien auch den Ehegatten und die Eltern. -/
theorem befreiung_erziehung_oder_pflegegeld (v : Verhaeltnis) :
    zusatzbeitragPflichtig v true 0 = false ∧ zusatzbeitragPflichtig v false 3 = false := by
  constructor <;> simp [zusatzbeitragPflichtig]

/-- Befund: Der Zusatzbeitrag ist monoton im Bezug des Versicherten. -/
theorem zusatzbeitrag_monoton (hbgTag b b' : Nat) (h : b ≤ b') : zusatzbeitrag hbgTag b ≤ zusatzbeitrag hbgTag b' := by
  unfold zusatzbeitrag beitragsgrundlage rundeKaufm
  have : min b (hbgTag * beitragszeitraumTage) ≤ min b' (hbgTag * beitragszeitraumTage) := by omega
  have h2 := Nat.mul_le_mul_right 3400 this
  omega

/-- Befund: Über der Höchstbeitragsgrundlage steigt der Zusatzbeitrag nicht mehr. -/
theorem zusatzbeitrag_ueber_hoechstgrundlage_gleich (hbgTag b b' : Nat) (h : hbgTag * beitragszeitraumTage ≤ b) (h' : hbgTag * beitragszeitraumTage ≤ b') :
    zusatzbeitrag hbgTag b = zusatzbeitrag hbgTag b' := by
  unfold zusatzbeitrag beitragsgrundlage
  have e1 : min b (hbgTag * beitragszeitraumTage) = hbgTag * beitragszeitraumTage := by omega
  have e2 : min b' (hbgTag * beitragszeitraumTage) = hbgTag * beitragszeitraumTage := by omega
  rw [e1, e2]

/-! ## Beispiele (jeder Ausgang) -/

/-- Beispiele: Ehegatte angehörig; Kind (17) angehörig; Kind (20, in Ausbildung) angehörig; Kind (27, in Ausbildung) nicht (Altersgrenze); Stiefkind ohne Hausgemeinschaft nicht
    (Voraussetzung fehlt); Ehegatte mit eigenem Krankenschutz nicht; Ehegatte im Ausland nicht; Person nach Abs 6 mit neun Monaten nicht, mit zehn Monaten und Erziehung angehörig. -/
theorem anspruch_beispiele :
    anspruch { verhaeltnis := .ehegatte, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .angehoeriger ∧
    anspruch { verhaeltnis := .kind, alter := 17, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .angehoeriger ∧
    anspruch { verhaeltnis := .kind, alter := 20, ausbildungAnerkannt := true, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .angehoeriger ∧
    anspruch { verhaeltnis := .kind, alter := 27, ausbildungAnerkannt := true, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .keinAngehoeriger .altersgrenze ∧
    anspruch { verhaeltnis := .stiefkindOderEnkel, alter := 10, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .keinAngehoeriger .voraussetzungFehlt ∧
    anspruch { verhaeltnis := .ehegatte, eigenerKrankenschutz := true, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .keinAngehoeriger .eigenerKrankenschutz ∧
    anspruch { verhaeltnis := .ehegatte, aufenthaltInland := false, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .keinAngehoeriger .aufenthaltAusland ∧
    anspruch { verhaeltnis := .personNachAbs6, hausgemeinschaftMonate := 9, erziehung := true, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .keinAngehoeriger .voraussetzungFehlt ∧
    anspruch { verhaeltnis := .personNachAbs6, hausgemeinschaftMonate := 10, erziehung := true, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .angehoeriger := by
  decide

/-- Beispiel (Erwerbslosigkeit, 24 Monate): Ein Kind von 19 Jahren, erwerbslos, 23 Monate nach dem Zeitpunkt, gilt noch als Angehöriger; nach 24 Monaten nicht mehr (Lesart zur Dauer). -/
theorem erwerbslos_24_monate :
    anspruch { verhaeltnis := .kind, alter := 20, erwerbslos := true, monateSeit := 23, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .angehoeriger ∧
    anspruch { verhaeltnis := .kind, alter := 20, erwerbslos := true, monateSeit := 24, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein } = .keinAngehoeriger .altersgrenze := by
  decide

private def basis (v : Verhaeltnis) : Sachverhalt := { verhaeltnis := v, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein }

/-- Ein Kind in Ausbildung im Ausland bleibt Angehöriger, aber nur bis 27; ohne Ausbildung oder für Ehegatten hilft der Auslandsaufenthalt nichts. -/
theorem bkuvg_ausbildung_im_ausland :
    anspruch { basis .kind with alter := 26, aufenthaltInland := false, ausbildungAnerkannt := true, ausbildungImAusland := true } = .angehoeriger ∧
    anspruch { basis .kind with alter := 27, aufenthaltInland := false, ausbildungAnerkannt := true, ausbildungImAusland := true } = .keinAngehoeriger .aufenthaltAusland ∧
    anspruch { basis .kind with alter := 20, aufenthaltInland := false, ausbildungAnerkannt := true } = .keinAngehoeriger .aufenthaltAusland ∧
    anspruch { basis .ehegatte with aufenthaltInland := false, ausbildungAnerkannt := true, ausbildungImAusland := true } = .keinAngehoeriger .aufenthaltAusland := by decide

/-- Die Ausschlüsse nach Abs 9 und 10 gehen vor; Abs 9 trifft Kinder nicht. -/
theorem bkuvg_ausschluesse_gehen_vor :
    anspruch { basis .ehegatte with abs9Ausschluss := .ja } = .keinAngehoeriger .ausschlussAbs9 ∧
    anspruch { basis .ehegatte with abs9Ausschluss := .offen } = .offen ∧
    anspruch { basis .kind with alter := 5, abs9Ausschluss := .ja } = .angehoeriger ∧
    anspruch { basis .kind with alter := 5, auslandsErwerbAbs10 := .ja } = .keinAngehoeriger .ausschlussAbs10 ∧
    anspruch { basis .ehegatte with auslandsErwerbAbs10 := .offen } = .offen ∧
    anspruch { basis .ehegatte with abs9Ausschluss := .offen, auslandsErwerbAbs10 := .ja } = .keinAngehoeriger .ausschlussAbs10 := by decide

theorem bkuvg_weitere_angehoerige_beispiele :
    anspruch (basis (.frueherEhegatte true)) = .angehoeriger ∧ anspruch (basis (.frueherEhegatte false)) = .keinAngehoeriger .voraussetzungFehlt ∧
    anspruch (basis (.pflegendeNachAbs6a .verwandt 3 true true true)) = .angehoeriger ∧
    anspruch (basis (.pflegendeNachAbs6a .verwandt 2 true true true)) = .keinAngehoeriger .voraussetzungFehlt ∧
    anspruch (basis (.pflegendeNachAbs6a .andere 5 true true true)) = .keinAngehoeriger .voraussetzungFehlt ∧
    zusatzbeitragPflichtig (.pflegendeNachAbs6a .verwandt 3 true true true) false 0 = false ∧ zusatzbeitragPflichtig (.frueherEhegatte true) false 0 = true ∧
    aufenthaltAnzunehmen .nein .ja .nein = .ja ∧ aufenthaltAnzunehmen .nein .nein .ja = .ja ∧ aufenthaltAnzunehmen .nein .nein .nein = .nein ∧
    hausgemeinschaftBesteht .nein .ja .nein = .ja ∧ hausgemeinschaftBesteht .nein .nein .nein = .nein ∧
    istStiefkind true false = true ∧ istStiefkind true true = false ∧ leistungspflichtig [2, 1] = some 2 ∧
    abs6Merkmal false true = true ∧ abs6Merkmal false false = false ∧
    pflegekindVoraussetzungErfuellt false false true true true = true ∧ pflegekindVoraussetzungErfuellt false false true false true = false ∧
    pflegekindVoraussetzungErfuellt true false false false false = true ∧ pflegekindVoraussetzungErfuellt false true false false false = true := by decide

/-- Beispiel (Zusatzbeitrag): Bei einem Bezug von 4 000 Euro (400 000 Cent) kostet der Zusatzbeitrag 13 600 Cent (3,4 %); über der Höchstbeitragsgrundlage 6 930 Euro (2026) sind es 23 562 Cent
    (693 000 Cent mal 3,4 %). -/
theorem zusatzbeitrag_beispiele :
    zusatzbeitrag ASVG.Beitragsgrundlage.hbgTag2026 400000 = 13600 ∧
    zusatzbeitrag ASVG.Beitragsgrundlage.hbgTag2026 1000000 = 23562 := by
  decide

/-- Stiefkinder, Pflegekinder und Eltern: jede Voraussetzung zählt, der Auslandsaufenthalt in Ausbildung schadet nur den anderen, und Abs 9 trifft Stief- und Pflegekinder nicht. -/
theorem bkuvg_stief_pflege_eltern :
    anspruch { basis .stiefkindOderEnkel with hausgemeinschaft := true, alter := 20, ausbildungAnerkannt := true } = .angehoeriger ∧
    anspruch { basis .stiefkindOderEnkel with hausgemeinschaft := true, alter := 27, ausbildungAnerkannt := true } = .keinAngehoeriger .altersgrenze ∧
    anspruch { basis .stiefkindOderEnkel with alter := 10, hausgemeinschaft := false } = .keinAngehoeriger .voraussetzungFehlt ∧
    anspruch { basis .pflegekind with pflegekindVoraussetzung := true, alter := 10 } = .angehoeriger ∧
    anspruch { basis .pflegekind with pflegekindVoraussetzung := true, alter := 30 } = .keinAngehoeriger .altersgrenze ∧
    anspruch { basis .pflegekind with alter := 10, pflegekindVoraussetzung := false } = .keinAngehoeriger .voraussetzungFehlt ∧
    anspruch { basis .elternNachAbs8 with hausgemeinschaft := true, ueberwiegendErhalten := true } = .angehoeriger ∧
    anspruch { basis .elternNachAbs8 with hausgemeinschaft := true, ueberwiegendErhalten := false } = .keinAngehoeriger .voraussetzungFehlt ∧
    anspruch { basis .elternNachAbs8 with hausgemeinschaft := false, ueberwiegendErhalten := true } = .keinAngehoeriger .voraussetzungFehlt ∧
    anspruch { basis .stiefkindOderEnkel with hausgemeinschaft := true, alter := 22, aufenthaltInland := false, ausbildungAnerkannt := true, ausbildungImAusland := true } = .angehoeriger ∧
    anspruch { basis .pflegekind with pflegekindVoraussetzung := true, alter := 22, aufenthaltInland := false, ausbildungAnerkannt := true, ausbildungImAusland := true } = .angehoeriger ∧
    anspruch { basis .personNachAbs6 with alter := 22, aufenthaltInland := false, ausbildungAnerkannt := true, ausbildungImAusland := true } = .keinAngehoeriger .aufenthaltAusland ∧
    anspruch { basis .stiefkindOderEnkel with hausgemeinschaft := true, alter := 10, abs9Ausschluss := .ja } = .angehoeriger ∧
    anspruch { basis .pflegekind with pflegekindVoraussetzung := true, alter := 10, abs9Ausschluss := .ja } = .angehoeriger ∧
    zusatzbeitrag 100000 3000000 = 102000 := by decide

end AustrianLawLean.BKUVG.Angehoerige

import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.ABGB.Geschaeftsfaehigkeit
import AustrianLawLean.ABGB.Name

/-!
# Annahme an Kindesstatt: Voraussetzungen, Zustimmung, Anhörung (§§ 191 bis 196 ABGB)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. ABGB § 191 (`NOR40192993`), § 192
(`NOR40192994`), § 193 (`NOR40168299`), § 194 (`NOR40192995`), § 195 (`NOR40192968`), § 196
(`NOR40193043`). Mit `--datum 2028-01-01` abgefragt: dieselben Dokumentnummern, keine bekannte künftige
Fassung.

Zitate:
* **§ 191 Abs 1 ABGB:** „Eine Person kann ein Kind an Kindesstatt annehmen, wenn sie entscheidungsfähig
  ist. Sie kann dabei nicht vertreten werden. Durch die Annahme an Kindesstatt wird die Wahlkindschaft
  begründet.“
* **§ 191 Abs 2 ABGB:** „Ehegatten dürfen in der Regel nur gemeinsam annehmen. Ausnahmen sind zulässig,
  wenn das leibliche Kind des anderen Ehegatten angenommen werden soll, wenn ein Ehegatte nicht annehmen
  kann, weil er die gesetzlichen Voraussetzungen hinsichtlich der Entscheidungsfähigkeit oder des Alters
  nicht erfüllt, wenn sein Aufenthalt seit mindestens einem Jahr unbekannt ist, wenn die Ehegatten seit
  mindestens drei Jahren die eheliche Gemeinschaft aufgegeben haben oder wenn ähnliche und besonders
  gewichtige Gründe die Annahme durch nur einen der Ehegatten rechtfertigen.“
* **§ 191 Abs 3 ABGB:** „Personen, denen die Sorge für das Vermögen des anzunehmenden Wahlkindes durch
  gerichtliche Verfügung anvertraut ist, können dieses so lange nicht annehmen, als sie nicht von dieser
  Pflicht entbunden sind.“
* **§ 192 Abs 1 ABGB:** „Die Annahme an Kindesstatt kommt durch schriftlichen Vertrag zwischen dem
  Annehmenden und dem Wahlkind und durch gerichtliche Bewilligung auf Antrag eines Vertragsteiles
  zustande. Sie wird im Fall ihrer Bewilligung mit dem Zeitpunkt der vertraglichen Willenseinigung
  wirksam.“
* **§ 192 Abs 2 ABGB:** „Ein entscheidungsfähiges Wahlkind schließt den Vertrag selbst ab. Im Zweifel
  wird das Vorliegen der Entscheidungsfähigkeit bei mündigen Minderjährigen auch in Angelegenheiten der
  Annahme an Kindesstatt vermutet.“
* **§ 192 Abs 3 ABGB:** „Ist eine Person nicht entscheidungsfähig, so kann ihr gesetzlicher Vertreter
  für sie den Vertrag abschließen. Verweigert der gesetzliche Vertreter die Einwilligung, so hat das
  Gericht sie auf Antrag des Annehmenden oder des Wahlkindes zu ersetzen, wenn keine gerechtfertigten
  Gründe für die Weigerung vorliegen.“
* **§ 193 ABGB:** „(1) Die Wahleltern müssen das fünfundzwanzigste Lebensjahr vollendet haben. (2)
  Wahlvater und Wahlmutter müssen älter als das Wahlkind sein.“
* **§ 194 Abs 1 ABGB:** „Die Annahme eines minderjährigen Kindes ist zu bewilligen, wenn sie dessen Wohl
  dient und eine dem Verhältnis zwischen leiblichen Eltern und Kindern entsprechende Beziehung besteht
  oder hergestellt werden soll. Ist das Wahlkind volljährig, so ist die Annahme nur zu bewilligen, wenn
  die Antragsteller nachweisen, dass bereits ein enges, der Beziehung zwischen leiblichen Eltern und
  Kindern entsprechendes Verhältnis vorliegt, insbesondere wenn Wahlkind und Annehmender während fünf
  Jahren entweder in häuslicher Gemeinschaft gelebt oder einander in einer vergleichbar engen Gemeinschaft
  Beistand geleistet haben.“
* **§ 194 Abs 2 ABGB:** „Die Bewilligung ist, außer bei Fehlen der Voraussetzungen des Abs. 1, zu
  versagen, wenn ein überwiegendes Anliegen eines leiblichen Kindes des Annehmenden entgegensteht,
  insbesondere dessen Unterhalt oder Erziehung gefährdet wäre; im übrigen sind wirtschaftliche Belange
  nicht zu beachten, außer der Annehmende handelt in der ausschließlichen oder überwiegenden Absicht, ein
  leibliches Kind zu schädigen.“
* **§ 195 Abs 1 ABGB:** „Die Bewilligung darf nur erteilt werden, wenn folgende Personen der Annahme
  zustimmen: 1. die Eltern des minderjährigen Wahlkindes; 2. der Ehegatte oder der eingetragene Partner
  des Annehmenden; 3. der Ehegatte oder der eingetragene Partner des Wahlkindes; 4. das nicht
  entscheidungsfähige volljährige Wahlkind; 5. der gesetzliche Vertreter des minderjährigen Wahlkindes.“
* **§ 195 Abs 2 ABGB:** „Das Zustimmungsrecht nach Abs. 1 entfällt, wenn die zustimmungsberechtigte
  Person als gesetzlicher Vertreter des Wahlkindes den Annahmevertrag geschlossen hat, wenn eine der in
  Abs. 1 Z 1 bis 4 genannten Personen zu einer Äußerung nicht nur vorübergehend unfähig ist oder wenn der
  Aufenthalt einer der in Abs. 1 Z 1 bis 3 genannten Personen seit mindestens sechs Monaten unbekannt ist.“
* **§ 195 Abs 3 ABGB:** „Das Gericht hat die verweigerte Zustimmung einer der in Abs. 1 Z 1 bis 3 und 5
  genannten Personen auf Antrag eines Vertragsteiles zu ersetzen, wenn keine gerechtfertigten Gründe für
  die Weigerung vorliegen.“
* **§ 196 Abs 1 ABGB:** „Ein Recht auf Anhörung haben: 1. das nicht entscheidungsfähige minderjährige
  Wahlkind; 2. die Eltern des volljährigen Wahlkindes; 3. die Pflegeeltern oder der Leiter des Heimes, in
  dem sich das Wahlkind befindet; 4. der Kinder- und Jugendhilfeträger.“
* **§ 196 Abs 2 ABGB:** „Das Anhörungsrecht des in Abs. 1 genannten Wahlkindes entfällt, wenn es zu einer
  Äußerung nicht nur vorübergehend unfähig ist oder durch die Anhörung dessen Wohl gefährdet wäre. Das
  Anhörungsrecht eines sonstigen im Abs. 1 genannten Berechtigten entfällt, wenn er als gesetzlicher
  Vertreter des Wahlkindes den Annahmevertrag geschlossen hat; ferner, wenn er nicht oder nur mit
  unverhältnismäßigen Schwierigkeiten gehört werden könnte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §193"`, `"§194"`, `"§195"`, `"§199"` beim OGH (Justiz). Die meisten
Treffer betreffen frühere Fassungen (§§ 180, 180a, 181 ABGB aF), die Rechtsstellung von Vormund und
Pflegschaft oder die Exekution (RS0003741 zu einer Betriebsliegenschaft) und passen nicht zum heutigen
Wortlaut der Bestimmungen. Einzig einschlägig:
* **OGH RS0108316** (`ECLI:AT:OGH0002:1997:RS0108316`, §§ 191 bis 195), im Wortlaut: „Die
  Untauglichkeitsgründe der §§ 191 bis 195 ABGB sind im Sachwalterschaftsverfahren analog anzuwenden“.
  Das betrifft die Auswahl eines Sachwalters, nicht die Annahme an Kindesstatt; das Modul setzt es nicht
  um und führt es nur als Quelle an.
Zur gemeinsamen Annahme durch eingetragene Partner und Lebensgefährten siehe „Spannungen“ (VfGH
G119-120/2014 und G247/2021). Zum maßgeblichen Zeitpunkt (Issue #36; Abfrage der Rechtssätze zu ABGB
§ 180a am 6. Dezember 2026 und Nachlesen der Entscheidungen im RIS):
* **OGH RS0048768** (3 Ob 509/91, zu § 180a ABGB aF), Beisatz T6 aus **6 Ob 297/05b** vom 16. 2. 2006:
  „Die Voraussetzungen für die Bewilligung einer beantragten Adoption sind nach der Sachlage und
  Rechtslage zum Zeitpunkt der Beschlussfassung erster Instanz zu beurteilen und vom Rechtsmittelgericht
  zu überprüfen.“
* **OGH 2 Ob 201/06g** vom 21. 9. 2006 (zur Volljährigkeit des Wahlkindes, die nach der Antragstellung
  eintrat): „Eine nur auf den Zeitpunkt des Vertragsabschlusses abstellende und daher während des
  Bewilligungsverfahrens eintretende Umstände außer Acht lassende Beurteilung der gesetzlich geforderten
  Voraussetzungen für eine Adoption kommt nicht in Betracht, soferne nicht der ausdrücklich geregelte
  spezielle Fall des Todes des Annehmenden nach Abschluss des Adoptionsvertrages (§ 179a Satz 3 ABGB)
  eintritt“ (Ausnahme, hier nicht modelliert); „nur der Zeitpunkt der gerichtlichen Beschlussfassung
  maßgeblich ist (RIS-Justiz RS0048768 […])“. Der Kern von RS0048768 betrifft die Eltern-Kind-Beziehung
  nach § 180a Abs 1 aF; 6 Ob 297/05b (T6) betrifft die Rechtslage (Übergangsbestimmungen FamErbRÄG 2004),
  2 Ob 201/06g (T7) die Volljährigkeit des Wahlkindes.
  Beide Entscheidungen ergingen zu § 180a ABGB in der Fassung vor dem 2. Erwachsenenschutz-Gesetz; die
  Zweiaktigkeit (Vertrag und Bewilligung, jetzt § 192 Abs 1) ist gleich geblieben (RS0048726, zuletzt
  8 Ob 2/24p, nennt auch § 192 idF 2. ErwSchG). Die Übertragung auf das Mindestalter des § 193 ist
  **Anwendung** der allgemeinen Aussage zu den „gesetzlich geforderten Voraussetzungen“; eine
  Entscheidung ausdrücklich zu § 193 gibt es nicht gefunden.
Sonst keine Rechtsprechung zu den Voraussetzungen der Adoption selbst gefunden; das Modell setzt den
Wortlaut um.

## Spannungen

### Gemeinsame Annahme durch Lebensgefährten: Der VfGH liest § 191 Abs 2 ohne Beschränkung auf Ehegatten, § 200 Abs 1 Z 3 sagt weiter „verheiratet“
**Art:** Höchstgericht

**Wortlaut:** § 191 Abs 2 ABGB: „Ehegatten dürfen in der Regel nur gemeinsam annehmen.“ (`NOR40192993`); § 200 Abs 1 Z 3 ABGB: Widerruf, „wenn das Wahlkind durch mehr als eine Person angenommen worden ist, außer die Annehmenden sind im Zeitpunkt der Bewilligung miteinander verheiratet gewesen“ (`NOR40192997`).

**Rechtsprechung:** VfGH G247/2021, 6. 12. 2021, Pkt 2.5.4: „Der angefochtene §191 Abs2 ABGB enthält – anders als die vom Verfassungsgerichtshof im Verfahren VfSlg 19.942/2014 insofern aufgehobene Vorgängerbestimmung – keine Beschränkung der gemeinsamen Adoption auf Ehegatten.“ Pkt 2.6: „Da die angefochtene Bestimmung somit dahin auszulegen ist, dass sie einer Adoption durch Lebensgefährten – bei Vorliegen der allgemeinen Voraussetzungen – nicht entgegensteht, ist der vorliegende Antrag auf Aufhebung des §191 Abs2 ABGB abzuweisen.“ Zu § 200 Abs 1 Z 3 sagt das Erkenntnis nichts; die Bestimmung kommt nur in der Äußerung der Bundesregierung vor (zum fehlenden untrennbaren Zusammenhang). Eine OGH-Entscheidung zur gemeinsamen Annahme durch Lebensgefährten nach diesem Erkenntnis fand sich nicht (RIS-Volltextsuche, 5. 12. 2026). Der VfGH hatte schon in G119-120/2014 (11. 12. 2014, Pkt 3.3, zur Antragslegitimation, also kein Spruch) bemerkt, Z 3 „verlöre jedoch bei einer allfälligen Aufhebung der zulässigerweise angefochtenen Bestimmungen durch den Verfassungsgerichtshof in Bezug auf eingetragene Partner von vorneherein ihren Anwendungsbereich“.

**Modell:** § 191 Abs 2 folgt dem VfGH: Lebensgefährten und eingetragene Partner sind kein Hindernis (`Paarbeziehung.lebensgefaehrten`, `Paarbeziehung.eingetragenePartner`). Zwei Annehmende ohne jede Paarbeziehung (`keine`) meldet das Modell als Hindernis `mehrereOhnePaarbeziehung`; das ist eine Lesart (der VfGH spricht nur von Personen in Lebensgemeinschaft). Für den Widerruf nach § 200 Abs 1 Z 3 folgt `AdoptionEnde.widerrufsgruende` ebenfalls einer Lesart: Z 3 trifft nur noch Annehmende ohne Paarbeziehung; eine Entscheidung dazu gibt es nicht. Nach dem reinen Wortlaut wäre auch die Annahme durch Lebensgefährten widerrufbar (`AdoptionEnde.widerrufsgruendeWortlaut`). Der Unterschied am Beispiel: `AdoptionEnde.lebensgefaehrten_wortlaut_ne_lesart`.

## Altersberechnung (Konvention)

Das Alter wird mit `Grundlagen.vollendetAmAnfang` bestimmt: Ein Lebensjahr gilt zivilrechtlich mit dem
**Beginn** des Geburtstags als vollendet (§ 903 Satz 1 ABGB, § 902 Abs 2 ABGB, siehe
`Grundlagen/Lebensalter.lean`). Stichtag der Voraussetzungen (Alter nach § 193, Minderjährigkeit des
Wahlkindes nach § 194) ist der Tag der gerichtlichen Beschlussfassung erster Instanz: Nach OGH 2 Ob 201/06g
und 6 Ob 297/05b (RS0048768, siehe Rechtsprechung) sind die Bewilligungsvoraussetzungen nach den
Verhältnissen zu diesem Zeitpunkt zu beurteilen, nicht nach denen beim Vertragsabschluss. Die Annahme
wirkt im Fall der Bewilligung auf den Tag der vertraglichen Willenseinigung zurück (§ 192 Abs 1 Satz 2);
das ändert den Stichtag der Voraussetzungen nicht. Wer den Vertrag abschließt, richtet sich dagegen nach
dem Vertragstag (`Wahlkind.schliesst`).

## Befunde

* **Wer annimmt, muss Jahre und Lebenstage voraushaben (`unter_25_nie_bewilligbar`,
  `nicht_aelter_nie_bewilligbar`):** Mit 25 (nach dem Beginn des 25. Geburtstags) ist die erste Hürde
  genommen, aber der Annehmende muss auch strikt früher geboren sein als das Wahlkind.
* **Ein späterer Stichtag macht nie jünger (`spaeter_nie_zu_jung`).**
* **Ehegatten nur gemeinsam (`einzelner_ehegatte_braucht_ausnahme`):** Ein verheirateter Annehmender
  ohne Ausnahme nach § 191 Abs 2 ist nicht bewilligbar, auch wenn sonst alles stimmt.
* **Zustimmung fehlt oder ist ersetzbar (`verweigerung_ohne_grund_ersetzbar`,
  `volljaehriges_wahlkind_nicht_ersetzbar`):** Verweigert ein Elternteil die Zustimmung ohne
  gerechtfertigte Gründe, kann das Gericht sie ersetzen (§ 195 Abs 3). Das nicht entscheidungsfähige
  volljährige Wahlkind (Z 4) steht nicht in Abs 3: Dessen Zustimmung ist nicht ersetzbar.
* **Zustimmungsrecht entfällt, wenn die Person den Vertrag als gesetzlicher Vertreter selbst geschlossen
  hat (`vertrag_als_vertreter_entfaellt`).** Wer für ein unmündiges Wahlkind den Vertrag schließt, stimmt
  damit schon zu.

**Annahmen:** Wertungen sind Parameter (Wohl des Kindes, Beziehung, enges Verhältnis, überwiegendes
Anliegen eines leiblichen Kindes, gerechtfertigte Gründe der Weigerung). `Hindernis` ist eine Liste der
Gründe, nie ein bloßes „nein“; die Bewilligung selbst bleibt dem Gericht (Ermessensfragen: „zu
bewilligen“ heißt hier nur: kein Hindernis im Modell).

## Nicht modelliert

* Das Verfahren (AußStrG, Antrag, Rechtsmittel), die Bewilligung selbst, der Tod des Annehmenden nach
  dem Vertrag (§ 192 Abs 1 Satz 3), Genehmigungsfreiheit der Vertretungshandlungen (§ 192 Abs 4).
* Die Rechtsfolgen der Anhörung (§ 196): Das Modell sagt nur, wer ein Recht auf Anhörung hat, nicht,
  was eine unterbliebene Anhörung bewirkt.
* Gemeinsame Annahme durch eingetragene Partner und Lebensgefährten: siehe `## Spannungen`. Das Modell
  kennt die Beziehung der beiden Annehmenden als `Paarbeziehung`; ob zwei Personen ohne jede Paarbeziehung
  gemeinsam annehmen können, ist nicht entschieden (Lesart, siehe unten).
* Die Liste `zustimmungen` füllt der Aufrufer mit den im Einzelfall zustimmungsberechtigten Personen; das
  Modell leitet nicht ab, wer nach § 195 Abs 1 zustimmen müsste. Eine leere Liste heißt: keine
  Zustimmung erforderlich, nicht: Zustimmung liegt vor.
* Die Wahlkindschaft von Nachkommen des Wahlkindes (§ 197 Abs 1: minderjährige Nachkommen im Zeitpunkt
  der Annahme) und alle Wirkungen: siehe `AdoptionWirkung` und `AdoptionEnde`.
* Ausländische Adoptionen, Anerkennung und Haager Adoptionsübereinkommen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Adoption

open AustrianLawLean.Grundlagen

/-! ## Die Beteiligten -/

/-- Eine annehmende Person (§ 191 Abs 1, § 193 Abs 1 ABGB). -/
structure Annehmender where
  /-- Geburtsdatum (für § 193). -/
  geburt : Datum
  /-- § 191 Abs 1 Satz 1: entscheidungsfähig. -/
  entscheidungsfaehig : Bool := true
  /-- § 191 Abs 3: Ihr ist die Sorge für das Vermögen des Wahlkindes durch gerichtliche Verfügung
      anvertraut und sie ist (noch) nicht davon entbunden (samt Rechnungslegung). -/
  vermoegenssorgeOffen : Bool := false
  deriving DecidableEq, Repr

/-- § 193 Abs 1 ABGB: Die Wahleltern müssen das 25. Lebensjahr vollendet haben (Konvention siehe Kopf:
    Beginn des Geburtstags). -/
def Annehmender.mindestalter (a : Annehmender) (stichtag : Datum) : Bool :=
  Datum.vollendetAmAnfang a.geburt stichtag 25

/-- § 193 Abs 2 ABGB: Wahlvater und Wahlmutter müssen älter als das Wahlkind sein: strikt früher
    geboren (ein Tag Unterschied genügt dem Wortlaut). -/
def Annehmender.aelterAls (a : Annehmender) (kindGeburt : Datum) : Bool :=
  Datum.lt a.geburt kindGeburt

/-- Ausnahmen von der gemeinsamen Annahme durch Ehegatten (§ 191 Abs 2 Satz 2 ABGB). -/
structure Ausnahme where
  /-- Das leibliche Kind des anderen Ehegatten soll angenommen werden (Stiefkindadoption). -/
  leiblichesKindDesAnderen : Bool := false
  /-- Der andere Ehegatte kann nicht annehmen, weil er die Voraussetzungen der Entscheidungsfähigkeit
      oder des Alters nicht erfüllt. -/
  anderer_nicht_imstande : Bool := false
  /-- Monate, seit denen der Aufenthalt des anderen Ehegatten unbekannt ist (mindestens ein Jahr). -/
  aufenthaltUnbekanntMonate : Nat := 0
  /-- Monate, seit denen die Ehegatten die eheliche Gemeinschaft aufgegeben haben (mindestens drei
      Jahre). -/
  gemeinschaftAufgegebenMonate : Nat := 0
  /-- Ähnliche und besonders gewichtige Gründe: Wertung des Gerichts, Parameter. -/
  aehnlicheGruende : Bool := false
  deriving DecidableEq, Repr

/-- § 191 Abs 2 Satz 2 ABGB: Liegt eine der fünf Ausnahmen vor? -/
def Ausnahme.vorliegt (a : Ausnahme) : Bool :=
  a.leiblichesKindDesAnderen || a.anderer_nicht_imstande ||
    decide (12 ≤ a.aufenthaltUnbekanntMonate) || decide (36 ≤ a.gemeinschaftAufgegebenMonate) ||
    a.aehnlicheGruende

/-- Familienstand des (ersten) Annehmenden. -/
inductive Ehe where
  /-- Nicht verheiratet. -/
  | ledig
  /-- Verheiratet; die Ausnahmen sind für die Einzelannahme zu prüfen. -/
  | verheiratet (ausnahme : Ausnahme)
  deriving DecidableEq, Repr

/-- Die Beziehung zweier gemeinsam Annehmender zueinander (§ 191 Abs 2, § 200 Abs 1 Z 3). -/
inductive Paarbeziehung where
  /-- Miteinander verheiratet. -/
  | verheiratet
  /-- Eingetragene Partner (VfGH G119-120/2014: das Verbot ist aufgehoben). -/
  | eingetragenePartner
  /-- Lebensgefährten (VfGH G247/2021, Pkt 2.5.4 und 2.6: § 191 Abs 2 steht der Annahme nicht entgegen). -/
  | lebensgefaehrten
  /-- Keine Paarbeziehung. Entschieden ist der Fall nicht; Lesart: wie früher ein Hindernis. -/
  | keine
  deriving DecidableEq, Repr

/-- Der Antrag auf Annahme: ein Annehmender oder zwei gemeinsam Annehmende. -/
structure Antrag where
  erster : Annehmender
  /-- Ein zweiter Annehmender (gemeinsame Annahme). -/
  zweiter : Option Annehmender := none
  /-- Beziehung der beiden Annehmenden (nur für `zweiter = some _`). Verheiratete, eingetragene Partner und
      Lebensgefährten sind kein Hindernis; ohne Paarbeziehung meldet das Modell ein Hindernis (Lesart),
      siehe „Spannungen“. -/
  beziehung : Paarbeziehung := .verheiratet
  /-- Familienstand des ersten Annehmenden, wenn er allein annimmt (§ 191 Abs 2). -/
  ehe : Ehe := .ledig
  deriving DecidableEq, Repr

/-- Das Wahlkind. -/
structure Wahlkind where
  geburt : Datum
  /-- Ergebnis einer Prüfung der Entscheidungsfähigkeit, die die gesetzliche Vermutung ersetzt (zum
      Beispiel bei einem unmündigen oder einem volljährigen Wahlkind ohne Entscheidungsfähigkeit). -/
  entscheidungsfaehigFestgestellt : Option Bool := none
  deriving DecidableEq, Repr

/-- Vollendete Lebensjahre des Wahlkindes am Stichtag (§ 903 Satz 1 ABGB). -/
def Wahlkind.alter (w : Wahlkind) (stichtag : Datum) : Nat := Datum.lebensalter w.geburt stichtag

/-- § 21 Abs 2 ABGB: minderjährig (siehe `Geschaeftsfaehigkeit.minderjaehrig`). -/
def Wahlkind.minderjaehrig (w : Wahlkind) (stichtag : Datum) : Bool :=
  Geschaeftsfaehigkeit.minderjaehrig (w.alter stichtag)

/-- § 192 Abs 2 Satz 2 ABGB: Entscheidungsfähigkeit; bei mündigen Minderjährigen im Zweifel vermutet
    (dieselbe Regel wie `Name.entscheidungsfaehig`, § 156 Abs 2 Satz 2). Volljährige gelten als
    entscheidungsfähig, solange nichts anderes festgestellt ist (§ 865 Abs 1 Satz 2). -/
def Wahlkind.entscheidungsfaehig (w : Wahlkind) (stichtag : Datum) : Bool :=
  ABGB.Name.entscheidungsfaehig (!Geschaeftsfaehigkeit.unmuendig (w.alter stichtag))
    w.entscheidungsfaehigFestgestellt

/-- Wer den Annahmevertrag für das Wahlkind schließt. -/
inductive Vertragsschluss where
  /-- § 192 Abs 2 Satz 1: Das entscheidungsfähige Wahlkind schließt selbst. -/
  | wahlkindSelbst
  /-- § 192 Abs 3 Satz 1: Der gesetzliche Vertreter schließt für das nicht entscheidungsfähige Kind. -/
  | gesetzlicherVertreter
  deriving DecidableEq, Repr

/-- § 192 Abs 2 und 3 ABGB: Wer schließt den Vertrag für das Wahlkind? Der Annehmende kann nicht
    vertreten werden (§ 191 Abs 1 Satz 2), deshalb gibt es nur für das Wahlkind eine Vertretung. -/
def Wahlkind.schliesst (w : Wahlkind) (stichtag : Datum) : Vertragsschluss :=
  if w.entscheidungsfaehig stichtag then .wahlkindSelbst else .gesetzlicherVertreter

/-- Einwilligung des gesetzlichen Vertreters zum Vertrag (§ 192 Abs 3 Satz 2). -/
inductive Einwilligung where
  | erteilt
  /-- Verweigert ohne gerechtfertigte Gründe: das Gericht hat sie auf Antrag zu ersetzen. -/
  | ersetzbar
  /-- Verweigert aus gerechtfertigten Gründen: keine Ersetzung. -/
  | verweigertGerechtfertigt
  deriving DecidableEq, Repr

/-- § 192 Abs 3 Satz 2 ABGB. -/
def einwilligungVertreter (erteilt weigerungGerechtfertigt : Bool) : Einwilligung :=
  if erteilt then .erteilt else if weigerungGerechtfertigt then .verweigertGerechtfertigt else .ersetzbar

/-! ## Zustimmung (§ 195) -/

/-- Wer zustimmen muss (§ 195 Abs 1 Z 1 bis 5). -/
inductive ZArt where
  /-- Z 1: die Eltern des minderjährigen Wahlkindes (jeder Elternteil). -/
  | eltern
  /-- Z 2: Ehegatte oder eingetragener Partner des Annehmenden. -/
  | ehegatteAnnehmender
  /-- Z 3: Ehegatte oder eingetragener Partner des Wahlkindes. -/
  | ehegatteWahlkind
  /-- Z 4: das nicht entscheidungsfähige volljährige Wahlkind. -/
  | wahlkindVolljaehrig
  /-- Z 5: der gesetzliche Vertreter des minderjährigen Wahlkindes. -/
  | gesetzlicherVertreter
  deriving DecidableEq, Repr

/-- § 195 Abs 3: Die Zustimmung kann ersetzt werden bei Z 1 bis 3 und 5 (nicht bei Z 4). -/
def ZArt.ersetzbar : ZArt → Bool
  | .wahlkindVolljaehrig => false
  | _ => true

/-- § 195 Abs 2, zweiter Fall: Z 1 bis 4 (nicht der gesetzliche Vertreter). -/
def ZArt.aeusserungRelevant : ZArt → Bool
  | .gesetzlicherVertreter => false
  | _ => true

/-- § 195 Abs 2, dritter Fall: Z 1 bis 3. -/
def ZArt.aufenthaltRelevant : ZArt → Bool
  | .eltern => true
  | .ehegatteAnnehmender => true
  | .ehegatteWahlkind => true
  | _ => false

/-- Eine zustimmungsberechtigte Person und ihre Lage. -/
structure Zustimmungsberechtigter where
  art : ZArt
  /-- Sie hat der Annahme zugestimmt. -/
  zugestimmt : Bool := false
  /-- Sie hat als gesetzlicher Vertreter des Wahlkindes den Annahmevertrag geschlossen (Abs 2). -/
  vertragAlsVertreterGeschlossen : Bool := false
  /-- Sie ist zu einer Äußerung nicht nur vorübergehend unfähig (Abs 2). -/
  aeusserungDauerhaftUnfaehig : Bool := false
  /-- Monate, seit denen ihr Aufenthalt unbekannt ist (Abs 2: mindestens sechs). -/
  aufenthaltUnbekanntMonate : Nat := 0
  /-- Ob die Weigerung gerechtfertigt ist (Abs 3): Wertung, Parameter. -/
  weigerungGerechtfertigt : Bool := false
  /-- Das Gericht hat die verweigerte Zustimmung auf Antrag ersetzt (Abs 3). -/
  gerichtlichErsetzt : Bool := false
  deriving DecidableEq, Repr

/-- Stand der Zustimmung einer Person. -/
inductive Stand where
  /-- Die Person hat zugestimmt. -/
  | erteilt
  /-- Das Gericht hat die Zustimmung ersetzt (§ 195 Abs 3). -/
  | ersetzt
  /-- Das Zustimmungsrecht entfällt (§ 195 Abs 2). -/
  | entfallen
  /-- Nicht erteilt, aber ohne gerechtfertigten Grund verweigert: Ersetzung durch das Gericht auf
      Antrag eines Vertragsteils möglich (§ 195 Abs 3), bisher nicht erfolgt. -/
  | ersetzbar
  /-- Nicht erteilt und nicht ersetzbar (gerechtfertigte Weigerung oder Z 4). -/
  | fehlt
  deriving DecidableEq, Repr

/-- § 195 Abs 1 bis 3 ABGB. -/
def Zustimmungsberechtigter.stand (z : Zustimmungsberechtigter) : Stand :=
  if z.zugestimmt then .erteilt
  else if z.vertragAlsVertreterGeschlossen then .entfallen
  else if z.art.aeusserungRelevant && z.aeusserungDauerhaftUnfaehig then .entfallen
  else if z.art.aufenthaltRelevant && decide (6 ≤ z.aufenthaltUnbekanntMonate) then .entfallen
  else if z.art.ersetzbar then
    (if z.gerichtlichErsetzt then .ersetzt
     else if z.weigerungGerechtfertigt then .fehlt else .ersetzbar)
  else .fehlt

/-- Reicht der Stand für die Bewilligung (§ 195 Abs 1: „nur erteilt werden, wenn … zustimmen“)? -/
def Stand.genuegt : Stand → Bool
  | .erteilt => true
  | .ersetzt => true
  | .entfallen => true
  | .ersetzbar => false
  | .fehlt => false

/-! ## Anhörung (§ 196) -/

/-- Wer ein Recht auf Anhörung hat (§ 196 Abs 1 Z 1 bis 4). -/
inductive AnhoerungsArt where
  | wahlkind
  | elternVolljaehrigesWahlkind
  | pflegeelternOderHeimleiter
  | jugendhilfetraeger
  deriving DecidableEq, Repr

/-- Angaben zum Entfallen des Anhörungsrechts (§ 196 Abs 2). -/
structure Anhoerung where
  art : AnhoerungsArt
  /-- Nur Wahlkind: nicht nur vorübergehend zu einer Äußerung unfähig. -/
  aeusserungUnfaehig : Bool := false
  /-- Nur Wahlkind: Die Anhörung würde sein Wohl gefährden. -/
  wohlGefaehrdet : Bool := false
  /-- Sonstige: Sie hat als gesetzlicher Vertreter den Vertrag geschlossen. -/
  vertragAlsVertreterGeschlossen : Bool := false
  /-- Sonstige: Sie könnte nicht oder nur mit unverhältnismäßigen Schwierigkeiten gehört werden. -/
  unverhaeltnismaessigeSchwierigkeiten : Bool := false
  deriving DecidableEq, Repr

/-- § 196 Abs 2 ABGB: Besteht das Anhörungsrecht (noch)? -/
def Anhoerung.recht (a : Anhoerung) : Bool :=
  match a.art with
  | .wahlkind => !(a.aeusserungUnfaehig || a.wohlGefaehrdet)
  | _ => !(a.vertragAlsVertreterGeschlossen || a.unverhaeltnismaessigeSchwierigkeiten)

/-- § 196 Abs 1 ABGB: Welche Anhörungsberechtigten gibt es bei diesem Wahlkind? Z 1 nur beim nicht
    entscheidungsfähigen minderjährigen, Z 2 nur beim volljährigen Wahlkind; Z 3 und 4 immer. -/
def anhoerungsArten (w : Wahlkind) (stichtag : Datum) : List AnhoerungsArt :=
  (if w.minderjaehrig stichtag && !w.entscheidungsfaehig stichtag then [AnhoerungsArt.wahlkind] else []) ++
  (if !w.minderjaehrig stichtag then [AnhoerungsArt.elternVolljaehrigesWahlkind] else []) ++
  [AnhoerungsArt.pflegeelternOderHeimleiter, AnhoerungsArt.jugendhilfetraeger]

/-! ## Hindernisse der Bewilligung -/

/-- Grund, aus dem die Bewilligung (im Modell) nicht erteilt werden kann. -/
inductive Hindernis where
  /-- § 191 Abs 1: Der Annehmende ist nicht entscheidungsfähig. -/
  | nichtEntscheidungsfaehig
  /-- § 193 Abs 1: unter 25. -/
  | unter25
  /-- § 193 Abs 2: nicht älter als das Wahlkind. -/
  | nichtAelterAlsWahlkind
  /-- § 191 Abs 3: Sorge für das Vermögen. -/
  | vermoegenssorge
  /-- § 191 Abs 2: Ein Ehegatte nimmt allein an, ohne Ausnahme. -/
  | ehegatteAllein
  /-- Lesart: Mehrere Annehmende ohne jede Paarbeziehung (der VfGH hat G247/2021 nur Lebensgefährten
      entschieden; zur Verbindung mit § 200 Abs 1 Z 3 siehe „Spannungen“). -/
  | mehrereOhnePaarbeziehung
  /-- § 194 Abs 1 Satz 1: Wohl oder Beziehung fehlt (minderjähriges Wahlkind). -/
  | wohlOderBeziehungFehlt
  /-- § 194 Abs 1 Satz 2: kein Nachweis eines engen Verhältnisses (volljähriges Wahlkind). -/
  | keinNachweisEngesVerhaeltnis
  /-- § 194 Abs 2: überwiegendes Anliegen eines leiblichen Kindes des Annehmenden. -/
  | anliegenLeiblichesKind
  /-- § 195: Die Zustimmung einer Person fehlt (ersetzbar oder nicht). -/
  | zustimmungFehlt (art : ZArt)
  deriving DecidableEq, Repr

/-- Die Lage der Annahme am Stichtag (Tag der gerichtlichen Beschlussfassung erster Instanz). -/
structure Lage where
  antrag : Antrag
  wahlkind : Wahlkind
  /-- Tag der gerichtlichen Beschlussfassung über die Bewilligung (erste Instanz): Auf ihn kommt es für
      die Voraussetzungen an (OGH 2 Ob 201/06g, 6 Ob 297/05b, RS0048768), nicht auf den Tag des
      Vertrags. -/
  stichtag : Datum
  zustimmungen : List Zustimmungsberechtigter := []
  /-- § 194 Abs 1 Satz 1: Die Annahme dient dem Wohl des minderjährigen Kindes und eine dem Verhältnis
      zwischen leiblichen Eltern und Kindern entsprechende Beziehung besteht oder soll hergestellt
      werden. Wertung. -/
  wohlUndBeziehung : Bool := false
  /-- § 194 Abs 1 Satz 2: Die Antragsteller haben ein enges Verhältnis nachgewiesen (volljähriges
      Wahlkind). Fünf Jahre Gemeinschaft sind nur ein Beispiel („insbesondere“). -/
  engesVerhaeltnisNachgewiesen : Bool := false
  /-- § 194 Abs 2: Ein überwiegendes Anliegen eines leiblichen Kindes steht entgegen. Wertung. -/
  anliegenLeiblichenKindes : Bool := false
  deriving DecidableEq, Repr

/-- Eine Bedingung als Liste: `[h]` oder `[]`. -/
def wenn (b : Bool) (h : Hindernis) : List Hindernis := if b then [h] else []

/-- Hindernisse in der Person eines Annehmenden (§ 191 Abs 1 und 3, § 193). -/
def Annehmender.hindernisse (a : Annehmender) (w : Wahlkind) (stichtag : Datum) : List Hindernis :=
  wenn (!a.entscheidungsfaehig) .nichtEntscheidungsfaehig ++
  wenn (!a.mindestalter stichtag) .unter25 ++
  wenn (!a.aelterAls w.geburt) .nichtAelterAlsWahlkind ++
  wenn a.vermoegenssorgeOffen .vermoegenssorge

/-- Hindernisse aus der Zahl und dem Familienstand der Annehmenden (§ 191 Abs 2). -/
def Antrag.eheHindernisse (a : Antrag) : List Hindernis :=
  match a.zweiter with
  | some _ => wenn (a.beziehung == .keine) .mehrereOhnePaarbeziehung
  | none => match a.ehe with
    | .ledig => []
    | .verheiratet ausnahme => wenn (!ausnahme.vorliegt) .ehegatteAllein

/-- Hindernisse aus § 194 (Wohl, Beziehung, Anliegen des leiblichen Kindes). -/
def Lage.beziehungsHindernisse (l : Lage) : List Hindernis :=
  (if l.wahlkind.minderjaehrig l.stichtag
   then wenn (!l.wohlUndBeziehung) .wohlOderBeziehungFehlt
   else wenn (!l.engesVerhaeltnisNachgewiesen) .keinNachweisEngesVerhaeltnis) ++
  wenn l.anliegenLeiblichenKindes .anliegenLeiblichesKind

/-- Fehlende Zustimmungen (§ 195). -/
def Lage.zustimmungsHindernisse (l : Lage) : List Hindernis :=
  (l.zustimmungen.filter (fun z => !z.stand.genuegt)).map (fun z => .zustimmungFehlt z.art)

/-- Alle Hindernisse im Modell (§§ 191 bis 195 ABGB). Leer heißt: Im Modell steht der Bewilligung
    nichts entgegen. -/
def Lage.hindernisse (l : Lage) : List Hindernis :=
  l.antrag.erster.hindernisse l.wahlkind l.stichtag ++
  (match l.antrag.zweiter with
   | some z => z.hindernisse l.wahlkind l.stichtag
   | none => []) ++
  l.antrag.eheHindernisse ++ l.beziehungsHindernisse ++ l.zustimmungsHindernisse

/-- Steht im Modell der Bewilligung nichts entgegen? -/
def Lage.bewilligbar (l : Lage) : Bool := l.hindernisse.isEmpty

/-! ## Sätze -/

/-- § 193 Abs 1: Wer am Stichtag das 25. Lebensjahr noch nicht vollendet hat, kann nicht
    bewilligt angenommen haben: `unter25` ist ein Hindernis, die Lage ist nicht bewilligbar. -/
theorem unter_25_nie_bewilligbar (l : Lage) (h : l.antrag.erster.mindestalter l.stichtag = false) :
    Hindernis.unter25 ∈ l.hindernisse ∧ l.bewilligbar = false := by
  have hm : Hindernis.unter25 ∈ l.hindernisse := by
    simp [Lage.hindernisse, Annehmender.hindernisse, wenn, h]
  refine ⟨hm, ?_⟩
  unfold Lage.bewilligbar
  cases hl : l.hindernisse with
  | nil => rw [hl] at hm; simp at hm
  | cons _ _ => rfl

/-- § 193 Abs 2: Ist der Annehmende nicht strikt früher geboren als das Wahlkind, ist die Lage nicht
    bewilligbar (auch nicht mit 25 oder mehr Jahren). -/
theorem nicht_aelter_nie_bewilligbar (l : Lage)
    (h : l.antrag.erster.aelterAls l.wahlkind.geburt = false) :
    Hindernis.nichtAelterAlsWahlkind ∈ l.hindernisse ∧ l.bewilligbar = false := by
  have hm : Hindernis.nichtAelterAlsWahlkind ∈ l.hindernisse := by
    simp [Lage.hindernisse, Annehmender.hindernisse, wenn, h]
  refine ⟨hm, ?_⟩
  unfold Lage.bewilligbar
  cases hl : l.hindernisse with
  | nil => rw [hl] at hm; simp at hm
  | cons _ _ => rfl

/-- Ein späterer Stichtag macht nie jünger: Wer am Stichtag `s1` das 25. Lebensjahr vollendet hat, hat
    es auch an jedem späteren Stichtag `s2` (`s1 ≤ s2`, kalendarisch). -/
theorem spaeter_nie_zu_jung (a : Annehmender) (s1 s2 : Datum) (h12 : Datum.le s1 s2 = true)
    (h : a.mindestalter s1 = true) : a.mindestalter s2 = true := by
  simp only [Annehmender.mindestalter, Datum.vollendetAmAnfang, Datum.le, Bool.or_eq_true,
    Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h h12 ⊢
  omega

/-- § 191 Abs 2: Ein verheirateter Annehmender, der allein annimmt, ohne dass eine der Ausnahmen
    vorliegt, ist nicht bewilligbar. -/
theorem einzelner_ehegatte_braucht_ausnahme (l : Lage) (hz : l.antrag.zweiter = none)
    (a : Ausnahme) (he : l.antrag.ehe = .verheiratet a) (hv : a.vorliegt = false) :
    Hindernis.ehegatteAllein ∈ l.hindernisse ∧ l.bewilligbar = false := by
  have hm : Hindernis.ehegatteAllein ∈ l.hindernisse := by
    simp [Lage.hindernisse, Antrag.eheHindernisse, hz, he, hv, wenn]
  refine ⟨hm, ?_⟩
  unfold Lage.bewilligbar
  cases hl : l.hindernisse with
  | nil => rw [hl] at hm; simp at hm
  | cons _ _ => rfl

/-- § 195 Abs 3: Verweigert ein Elternteil (oder eine andere Person aus Abs 1 Z 1 bis 3 und 5) die
    Zustimmung ohne gerechtfertigten Grund und ist nichts anderes eingetreten, ist die Zustimmung
    ersetzbar. -/
theorem verweigerung_ohne_grund_ersetzbar (z : Zustimmungsberechtigter) (hart : z.art.ersetzbar = true)
    (hz : z.zugestimmt = false) (hv : z.vertragAlsVertreterGeschlossen = false)
    (hae : (z.art.aeusserungRelevant && z.aeusserungDauerhaftUnfaehig) = false)
    (hau : (z.art.aufenthaltRelevant && decide (6 ≤ z.aufenthaltUnbekanntMonate)) = false)
    (hg : z.weigerungGerechtfertigt = false) (he : z.gerichtlichErsetzt = false) :
    z.stand = .ersetzbar := by
  simp [Zustimmungsberechtigter.stand, hart, hz, hv, hae, hau, hg, he]

/-- Das nicht entscheidungsfähige volljährige Wahlkind (Z 4) steht nicht in § 195 Abs 3: Fehlt seine
    Zustimmung (und entfällt das Recht nicht nach Abs 2), ist sie nicht ersetzbar. -/
theorem volljaehriges_wahlkind_nicht_ersetzbar (z : Zustimmungsberechtigter)
    (hart : z.art = .wahlkindVolljaehrig) (hz : z.zugestimmt = false)
    (hv : z.vertragAlsVertreterGeschlossen = false) (hae : z.aeusserungDauerhaftUnfaehig = false) :
    z.stand = .fehlt := by
  simp [Zustimmungsberechtigter.stand, hart, hz, hv, hae, ZArt.aeusserungRelevant,
    ZArt.aufenthaltRelevant, ZArt.ersetzbar]

/-- Hat die zustimmungsberechtigte Person den Annahmevertrag als gesetzlicher Vertreter des
    Wahlkindes geschlossen, so entfällt ihr Zustimmungsrecht (§ 195 Abs 2), wenn sie nicht ohnehin
    zugestimmt hat. -/
theorem vertrag_als_vertreter_entfaellt (z : Zustimmungsberechtigter)
    (hv : z.vertragAlsVertreterGeschlossen = true) :
    z.stand = .erteilt ∨ z.stand = .entfallen := by
  unfold Zustimmungsberechtigter.stand
  by_cases hz : z.zugestimmt = true <;> simp [hz, hv]

/-- Das Zustimmungsrecht entfällt auch, wenn der Aufenthalt der Person seit mindestens sechs Monaten
    unbekannt ist (Z 1 bis 3) und sie nicht zugestimmt hat. -/
theorem aufenthalt_unbekannt_entfaellt (z : Zustimmungsberechtigter) (hz : z.zugestimmt = false)
    (hv : z.vertragAlsVertreterGeschlossen = false) (hae : z.aeusserungDauerhaftUnfaehig = false)
    (hart : z.art.aufenthaltRelevant = true) (hm : 6 ≤ z.aufenthaltUnbekanntMonate) :
    z.stand = .entfallen := by
  simp [Zustimmungsberechtigter.stand, hz, hv, hae, hart, hm]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Tag des Vertrags in den Beispielen. -/
def heute : Datum := ⟨2026, 12, 5⟩

/-- Ein Annehmender, geboren 1990 (36 Jahre). -/
def stefan : Annehmender := { geburt := ⟨1990, 3, 12⟩ }

/-- Ein Wahlkind, geboren 2014 (12 Jahre, unmündig). -/
def jonas : Wahlkind := { geburt := ⟨2014, 6, 1⟩ }

/-- Eine vollständige, bewilligbare Lage: Stiefkindadoption, alle Zustimmungen erteilt oder
    entfallen, Wohl und Beziehung bejaht. -/
def lageOk : Lage :=
  { antrag := { erster := stefan, ehe := .verheiratet { leiblichesKindDesAnderen := true } }
    wahlkind := jonas
    stichtag := heute
    zustimmungen :=
      [ { art := .eltern, vertragAlsVertreterGeschlossen := true },  -- Mutter schließt als Vertreterin
        { art := .eltern, zugestimmt := true },                       -- leiblicher Vater
        { art := .gesetzlicherVertreter, vertragAlsVertreterGeschlossen := true } ]
    wohlUndBeziehung := true }

example : lageOk.bewilligbar = true := by decide
example : lageOk.hindernisse = [] := by decide

/-- Der leibliche Vater verweigert ohne gerechtfertigten Grund: nicht bewilligbar, aber ersetzbar. -/
example : ({ lageOk with
    zustimmungen := [ { art := .eltern, vertragAlsVertreterGeschlossen := true },
                      { art := .eltern } ] } : Lage).hindernisse = [.zustimmungFehlt .eltern] := by decide

example : ({ art := .eltern } : Zustimmungsberechtigter).stand = .ersetzbar := by decide
example : ({ art := .eltern, weigerungGerechtfertigt := true } : Zustimmungsberechtigter).stand = .fehlt := by
  decide
example : ({ art := .eltern, gerichtlichErsetzt := true } : Zustimmungsberechtigter).stand = .ersetzt := by
  decide
example : ({ art := .eltern, aufenthaltUnbekanntMonate := 7 } : Zustimmungsberechtigter).stand = .entfallen := by
  decide
example : ({ art := .wahlkindVolljaehrig } : Zustimmungsberechtigter).stand = .fehlt := by decide
example : ({ art := .eltern, zugestimmt := true } : Zustimmungsberechtigter).stand = .erteilt := by decide

/-- Alter: Mit 24 Jahren und 364 Tagen noch zu jung, am 25. Geburtstag nicht mehr. -/
example : (Annehmender.mindestalter { geburt := ⟨2001, 12, 6⟩ } heute) = false := by decide
example : (Annehmender.mindestalter { geburt := ⟨2001, 12, 5⟩ } heute) = true := by decide

/-- § 193 Abs 2: Geburtsgleich ist nicht älter. -/
example : (Annehmender.aelterAls { geburt := ⟨1990, 3, 12⟩ } ⟨1990, 3, 12⟩) = false := by decide
example : (Annehmender.aelterAls { geburt := ⟨1990, 3, 11⟩ } ⟨1990, 3, 12⟩) = true := by decide

/-- Ehe: allein, ohne Ausnahme; mit der Ausnahme des Aufenthalts (12 Monate). -/
example : (Ausnahme.vorliegt {}) = false := by decide
example : (Ausnahme.vorliegt { aufenthaltUnbekanntMonate := 12 }) = true := by decide
example : (Ausnahme.vorliegt { aufenthaltUnbekanntMonate := 11 }) = false := by decide
example : (Ausnahme.vorliegt { gemeinschaftAufgegebenMonate := 36 }) = true := by decide
example : (Ausnahme.vorliegt { anderer_nicht_imstande := true }) = true := by decide

example : ({ lageOk with antrag := { erster := stefan, ehe := .verheiratet {} } } : Lage).hindernisse =
    [.ehegatteAllein] := by decide

/-- Unter 25 und nicht älter als das Wahlkind. -/
example : ({ lageOk with antrag := { erster := { geburt := ⟨2014, 6, 1⟩ } } } : Lage).hindernisse =
    [.unter25, .nichtAelterAlsWahlkind] := by decide

/-- Zwei Annehmende ohne jede Paarbeziehung (Lesart: Hindernis). -/
def lageUnverheiratetZu2 : Lage :=
  { lageOk with antrag := { erster := stefan, zweiter := some stefan, beziehung := .keine } }

example : lageUnverheiratetZu2.hindernisse = [.mehrereOhnePaarbeziehung] := by decide

/-- Lebensgefährten, eingetragene Partner und Ehegatten nehmen gemeinsam an: kein Hindernis aus
    § 191 Abs 2 (VfGH G247/2021, Pkt 2.5.4 und 2.6; G119-120/2014). -/
def lageLebensgefaehrten : Lage :=
  { lageOk with antrag := { erster := stefan, zweiter := some stefan, beziehung := .lebensgefaehrten } }

example : lageLebensgefaehrten.hindernisse = [] := by decide
example : ({ lageLebensgefaehrten with antrag := { lageLebensgefaehrten.antrag with beziehung := .eingetragenePartner } } : Lage).hindernisse = [] := by decide
example : ({ lageLebensgefaehrten with antrag := { lageLebensgefaehrten.antrag with beziehung := .verheiratet } } : Lage).hindernisse = [] := by decide

/-- Wer schließt den Vertrag: das Kind mit 12 nicht, mit 15 schon (Vermutung bei Mündigen). -/
example : jonas.schliesst heute = .gesetzlicherVertreter := by decide
example : ({ geburt := ⟨2011, 6, 1⟩ } : Wahlkind).schliesst heute = .wahlkindSelbst := by decide
example : ({ geburt := ⟨2011, 6, 1⟩, entscheidungsfaehigFestgestellt := some false } : Wahlkind).schliesst heute =
    .gesetzlicherVertreter := by decide
example : ({ geburt := ⟨1990, 6, 1⟩ } : Wahlkind).schliesst heute = .wahlkindSelbst := by decide

/-- Einwilligung des Vertreters. -/
example : einwilligungVertreter true false = .erteilt ∧ einwilligungVertreter false false = .ersetzbar ∧
    einwilligungVertreter false true = .verweigertGerechtfertigt := by decide

/-- Anhörung: Beim 12-Jährigen das Kind selbst, beim Volljährigen die Eltern. -/
example : anhoerungsArten jonas heute =
    [.wahlkind, .pflegeelternOderHeimleiter, .jugendhilfetraeger] := by decide
example : anhoerungsArten ({ geburt := ⟨1990, 6, 1⟩ } : Wahlkind) heute =
    [.elternVolljaehrigesWahlkind, .pflegeelternOderHeimleiter, .jugendhilfetraeger] := by decide
example : ({ art := .wahlkind } : Anhoerung).recht = true := by decide
example : ({ art := .wahlkind, wohlGefaehrdet := true } : Anhoerung).recht = false := by decide
example : ({ art := .jugendhilfetraeger } : Anhoerung).recht = true := by decide
example : ({ art := .jugendhilfetraeger, unverhaeltnismaessigeSchwierigkeiten := true } : Anhoerung).recht = false := by
  decide

/-- Volljähriges Wahlkind ohne Nachweis des engen Verhältnisses. -/
def lageErwachsen : Lage :=
  { lageOk with wahlkind := { geburt := ⟨1990, 6, 1⟩ }, antrag := { erster := { geburt := ⟨1960, 1, 1⟩ } }, zustimmungen := [] }

example : lageErwachsen.hindernisse = [.keinNachweisEngesVerhaeltnis] := by decide
example : ({ lageErwachsen with engesVerhaeltnisNachgewiesen := true } : Lage).bewilligbar = true := by decide

/-- Anliegen eines leiblichen Kindes. -/
example : ({ lageOk with anliegenLeiblichenKindes := true } : Lage).hindernisse = [.anliegenLeiblichesKind] := by
  decide

end AustrianLawLean.ABGB.Adoption
